// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'Preferenze dell\'account';

  @override
  String get interfaceLanguage => 'Lingua dell’interfaccia';

  @override
  String get systemLanguageDefault => 'Predefinito di sistema';

  @override
  String get signIn => 'Accedi';

  @override
  String get empty => 'Vuoto';

  @override
  String connectingToServer(String serverName) {
    return 'Connessione a $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Password';

  @override
  String get username => 'Nome utente';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Inserisci questo codice nella dashboard web del tuo server:';

  @override
  String get waitingForAuthorization => 'In attesa di autorizzazione…';

  @override
  String get back => 'Indietro';

  @override
  String get serverUnavailable => 'Server non disponibile';

  @override
  String get loginFailed => 'Accesso fallito';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect non disponibile: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect non disponibile ($status): $detail';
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
  String get whosWatching => 'Chi sta guardando?';

  @override
  String get addUser => 'Aggiungi Utente';

  @override
  String get selectServer => 'Seleziona Server';

  @override
  String appVersionFooter(String version) {
    return 'Versione Moon TV $version';
  }

  @override
  String get savedServers => 'Server Salvati';

  @override
  String get discoveredServers => 'Server Trovati';

  @override
  String get noneFound => 'Nessuno trovato';

  @override
  String get unableToConnectToServer => 'Impossibile connettersi al server';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Aggiungi Server';

  @override
  String get embyConnect => 'Emby Connetti';

  @override
  String get removeServer => 'Rimuovi Server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Rimuovere \"$serverName\" dai tuoi server?';
  }

  @override
  String get cancel => 'Annulla';

  @override
  String get remove => 'Rimuovi';

  @override
  String get connectToServer => 'Connetti al Server';

  @override
  String get serverAddress => 'Indirizzo Server';

  @override
  String get serverAddressHint => 'https://tuo-server.esempio.com';

  @override
  String get connect => 'Connetti';

  @override
  String get secureStorageUnavailable => 'Archiviazione Sicura Non Disponibile';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV non è riuscito ad accedere al portachiavi di sistema. L\'accesso può continuare, ma l\'archiviazione sicura dei token potrebbe non essere disponibile fino allo sblocco del portachiavi.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema dell\'app';

  @override
  String get detailScreenStyle => 'Stile schermata dettagli';

  @override
  String get detailScreenStyleSubtitle =>
      'Classica utilizza il layout Moon TV originale con contenuti centrati. Moderna offre un layout cinematografico e adattivo.';

  @override
  String get detailScreenStyleMoonfin => 'Classica';

  @override
  String get detailScreenStyleModern => 'Moderna';

  @override
  String get expandedTabs => 'Schede Espanse';

  @override
  String get expandedTabsSubtitle =>
      'Mostra automaticamente il contenuto delle schede durante la navigazione. Disattiva per aprire e chiudere ogni scheda manualmente.';

  @override
  String get showTechnicalDetails => 'Mostrare i Dettagli Tecnici?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Mostra informazioni su codec, risoluzione e stream nel riepilogo del banner';

  @override
  String get recommendationSystem => 'Sistema di raccomandazione';

  @override
  String get recommendationSystemSubtitle =>
      'Usa l\'algoritmo locale di Suggerimenti Moon TV oppure le metriche di similarità online di TMDb. Nota: le raccomandazioni online richiedono che Scopri sia configurato.';

  @override
  String get recommendationSystemMoonfin => 'Suggerimenti Moon TV';

  @override
  String get recommendationSystemTmdb => 'Similarità TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Applicare il limite di classificazione per età?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limita i suggerimenti di Suggerimenti Moon TV in base alla classificazione per età del contenuto selezionato';

  @override
  String get interfaceStyle => 'Stile dell\'interfaccia';

  @override
  String get interfaceStyleSubtitle =>
      'Automatico adatta l\'aspetto dell\'app al tuo dispositivo. Scegli Apple o Material per utilizzare uno stile specifico.';

  @override
  String get interfaceStyleAutomatic => 'Automatico';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Layout Interfaccia';

  @override
  String get interfaceLayoutSubtitle =>
      'Sovrascrivi il layout rilevato quando il dispositivo viene identificato in modo errato. Riavvia Moon TV per applicare le modifiche.';

  @override
  String get interfaceLayoutAutomatic => 'Automatico';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Telefono';

  @override
  String get glassQuality => 'Qualità dell\'effetto vetro';

  @override
  String get oledMode => 'Modalità OLED';

  @override
  String get oledModeSubtitle =>
      'Neri più profondi e colori delle copertine più ricchi. Ottimizzato per schermi OLED.';

  @override
  String get oledModeSubtle => 'Leggera';

  @override
  String get oledModeVivid => 'Intensa';

  @override
  String get glassQualitySubtitle =>
      'Automatico seleziona l\'effetto vetro più adatto al dispositivo. Completo utilizza la sfocatura reale per la migliore resa visiva. Ridotto usa un effetto più leggero per ridurre il consumo della GPU.';

  @override
  String get glassQualityAuto => 'Automatico';

  @override
  String get glassQualityFull => 'Completo';

  @override
  String get glassQualityReduced => 'Ridotto';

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
      'Passa da Moonfin a Neon Pulse senza riavviare l\'app.';

  @override
  String get customThemeTitle => 'Tema personalizzato';

  @override
  String get customThemeSubtitle =>
      'I temi personalizzati modificano l\'aspetto di Moon TV. Scegli quello più adatto al tuo stile.';

  @override
  String get keyboardPreferSystemIme => 'Preferisci la tastiera di sistema';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Utilizza la tastiera predefinita del dispositivo per l\'inserimento del testo';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Classico';

  @override
  String get themeMoonfinSubtitle =>
      'L’aspetto predefinito originale e pulito.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Stile Synthwave con bagliore magenta, testo ciano e contrasto cromato più forte';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Stile liquid glass con sfondo sfumato dinamico, superfici satinate e accento blu Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Stile retrò pixel art con una palette dai colori decisi, bordi marcati, ombre nette e un carattere pixelato';

  @override
  String get embyConnectSignInSubtitle =>
      'Accedi con il tuo account Emby Connect';

  @override
  String get emailOrUsername => 'Email o Nome utente';

  @override
  String get selectAServer => 'Seleziona un Server';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get noLinkedServers =>
      'Nessun server collegato a questo account Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Credenziali Emby Connect non valide';

  @override
  String get invalidEmbyConnectLogin =>
      'Nome utente o password Emby Connect non validi';

  @override
  String get embyConnectExchangeNotSupported =>
      'Il server non supporta lo scambio Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Errore di rete durante il contatto con Emby Connect o il server selezionato';

  @override
  String get loadingLinkedServers => 'Caricamento server collegati…';

  @override
  String get connectingToServerEllipsis => 'Connessione al server…';

  @override
  String get noReachableAddress => 'Nessun indirizzo raggiungibile fornito';

  @override
  String get invalidServerExchangeResponse =>
      'Risposta non valida dall\'endpoint di scambio del server';

  @override
  String unableToConnectTo(String target) {
    return 'Impossibile connettersi a $target';
  }

  @override
  String get exitApp => 'Uscire da Moon TV?';

  @override
  String get exitAppConfirmation => 'Sei sicuro di voler uscire?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Esci';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'In pausa';

  @override
  String get gameSaveState => 'Salva stato';

  @override
  String get games => 'Giochi';

  @override
  String get gameLoadState => 'Carica stato';

  @override
  String get gameFastForward => 'Avanzamento rapido';

  @override
  String get gameEmulatorSettings => 'Impostazioni dell\'emulatore';

  @override
  String get gameNoCoreOptions =>
      'Questo core non dispone di opzioni configurabili.';

  @override
  String get gameHoldToOpenMenu => 'Tieni premuto per aprire il menu';

  @override
  String get gamePlaybackUnsupported =>
      'La riproduzione del gioco non è ancora supportata su questo dispositivo.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Impossibile caricare le righe della home';

  @override
  String get noHomeRowsHint =>
      'Prova ad aggiornare o a ridurre le sezioni home attive.';

  @override
  String get retryHomeRows => 'Ricarica Righe Home';

  @override
  String get guide => 'Guida';

  @override
  String get recordings => 'Registrazioni';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Programmazione';

  @override
  String get noItemsFound => 'Nessun elemento trovato';

  @override
  String get home => 'Home';

  @override
  String get browseAll => 'Sfoglia Tutto';

  @override
  String get genres => 'Generi';

  @override
  String get collectionPlaceholder =>
      'Gli elementi della collezione appariranno qui';

  @override
  String get browseByLetter => 'Sfoglia per Lettera';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'La navigazione alfabetica apparirà qui';

  @override
  String get suggestions => 'Suggerimenti';

  @override
  String get suggestionsPlaceholder => 'Gli elementi suggeriti appariranno qui';

  @override
  String get failedToLoadLibraries => 'Impossibile caricare le librerie';

  @override
  String get noLibrariesFound => 'Nessuna libreria trovata';

  @override
  String get library => 'Libreria';

  @override
  String get displaySettings => 'Impostazioni Visualizzazione';

  @override
  String get allGenres => 'Tutti i Generi';

  @override
  String get noGenresFound => 'Nessun genere trovato';

  @override
  String failedToLoadFolderError(String error) {
    return 'Impossibile caricare la cartella: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Questa cartella è vuota';

  @override
  String itemCountLabel(int count) {
    return '$count elementi';
  }

  @override
  String get failedToLoadFavorites => 'Impossibile caricare i preferiti';

  @override
  String get retry => 'Riprova';

  @override
  String get noFavoritesYet => 'Nessun preferito ancora';

  @override
  String get favorites => 'Preferiti';

  @override
  String totalCountItems(int count) {
    return '$count Elementi';
  }

  @override
  String get continuing => 'In corso';

  @override
  String get ended => 'Terminata';

  @override
  String get sortAndFilter => 'Ordina e Filtra';

  @override
  String get sortBy => 'Ordina per';

  @override
  String get display => 'Visualizzazione';

  @override
  String get small => 'Piccolo';

  @override
  String get medium => 'Medio';

  @override
  String get large => 'Grande';

  @override
  String get scrollDirection => 'Direzione di Scorrimento';

  @override
  String get scrollDirectionVertical => 'Verticale';

  @override
  String get scrollDirectionHorizontal => 'Orizzontale';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Generi';
  }

  @override
  String get views => 'Viste';

  @override
  String get albums => 'Album';

  @override
  String get albumArtists => 'Artisti Album';

  @override
  String get artists => 'Artisti';

  @override
  String get bookmarks => 'Segnalibri';

  @override
  String get noSavedBookmarks => 'Nessun segnalibro salvato per questo titolo.';

  @override
  String get openBook => 'Apri Libro';

  @override
  String get chapter => 'Capitolo';

  @override
  String get page => 'Pagina';

  @override
  String get bookmark => 'Segnalibro';

  @override
  String get justNow => 'Proprio ora';

  @override
  String minutesAgo(int count) {
    return '$count min fa';
  }

  @override
  String hoursAgo(int count) {
    return '$count h fa';
  }

  @override
  String daysAgo(int count) {
    return '$count g fa';
  }

  @override
  String get discoverySubjects => 'Argomenti Scoperta';

  @override
  String get pickDiscoverySubjects =>
      'Scegli quali feed di argomenti mostrare in Scopri.';

  @override
  String get apply => 'Applica';

  @override
  String get openLink => 'Apri collegamento';

  @override
  String get scanWithYourPhone => 'Scansiona con il tuo telefono';

  @override
  String get audiobookGenres => 'Generi Audiolibri';

  @override
  String get pickAudiobookGenres =>
      'Scegli quali generi mostrare in Scopri Audiolibri.';

  @override
  String get discoverAudiobooks => 'Scopri Audiolibri';

  @override
  String get librivoxDescription =>
      'Titoli popolari di dominio pubblico da LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count titoli';
  }

  @override
  String get scrollLeft => 'Scorri a sinistra';

  @override
  String get scrollRight => 'Scorri a destra';

  @override
  String get scrollToTop => 'Torna in cima';

  @override
  String get couldNotLoadGenre =>
      'Impossibile caricare questo genere al momento.';

  @override
  String get continueReading => 'Continua a Leggere';

  @override
  String get savedHighlights => 'Evidenziazioni Salvate';

  @override
  String get continueListening => 'Continua ad Ascoltare';

  @override
  String get listen => 'Ascolta';

  @override
  String get resume => 'Riprendi';

  @override
  String get failedToLoadLibrary => 'Impossibile caricare la libreria';

  @override
  String get popularNow => 'Popolari Ora';

  @override
  String get savedForLater => 'Salvati per Dopo';

  @override
  String get topListens => 'Più Ascoltati';

  @override
  String get unreadDiscoveries => 'Scoperte Non Lette';

  @override
  String get pickUpAgain => 'Riprendi';

  @override
  String get bookHighlightsDescription =>
      'I tuoi libri con evidenziazioni, preferiti o progressi di lettura.';

  @override
  String get handPickedFromLibrary => 'Selezionati dalla tua libreria.';

  @override
  String get handPickedFromListeningQueue =>
      'Selezionati dalla tua coda di ascolto.';

  @override
  String get booksWithHighlights =>
      'Libri con evidenziazioni, preferiti o progressi di lettura.';

  @override
  String get jumpBackNarration =>
      'Torna alla narrazione senza cercare il punto.';

  @override
  String get unreadBooksReady =>
      'Libri non letti pronti per la prossima ora tranquilla.';

  @override
  String get quickAccessFavorites =>
      'Accesso rapido ai libri a cui torni sempre.';

  @override
  String get searchAudiobooks => 'Cerca audiolibri';

  @override
  String get searchYourLibrary => 'Cerca nella tua libreria';

  @override
  String get pickUpStory => 'Riprendi la storia da dove l\'avevi lasciata';

  @override
  String get savedPlacesChapters =>
      'I tuoi punti salvati e capitoli non finiti';

  @override
  String authorsCount(int count) {
    return '$count autori';
  }

  @override
  String genresCount(int count) {
    return '$count generi';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% completato';
  }

  @override
  String get readyWhenYouAre => 'Pronto quando lo sei tu';

  @override
  String get details => 'Dettagli';

  @override
  String get listeningRoom => 'Sala d\'Ascolto';

  @override
  String get bookmarksAndProgress => 'Segnalibri e Progressi';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titoli organizzati per una navigazione all\'insegna della lettura.';
  }

  @override
  String get titles => 'Titoli';

  @override
  String get allTitles => 'Tutti i Titoli';

  @override
  String get authors => 'Autori';

  @override
  String get browseByAuthor => 'Sfoglia per Autore';

  @override
  String get browseByGenre => 'Sfoglia per Genere';

  @override
  String get discover => 'Scopri';

  @override
  String get trendingTitlesOpenLibrary =>
      'Titoli di tendenza per argomento da Open Library.';

  @override
  String get noBookmarkedItems => 'Nessun elemento nei segnalibri';

  @override
  String get nothingMatchesSection =>
      'Nessun risultato per questa sezione. Prova un\'altra scheda o torna dopo la sincronizzazione della libreria.';

  @override
  String noLabelFound(String label) {
    return 'Nessun $label trovato';
  }

  @override
  String get folder => 'Cartella';

  @override
  String get filters => 'Filtri';

  @override
  String get readingStatus => 'Stato Lettura';

  @override
  String get playedStatus => 'Stato Riproduzione';

  @override
  String get readStatus => 'Letto';

  @override
  String get watched => 'Visto';

  @override
  String get unwatched => 'Non visto';

  @override
  String get seriesStatus => 'Stato Serie';

  @override
  String get allLibraries => 'Tutte le Librerie';

  @override
  String get books => 'Libri';

  @override
  String get latestBooks => 'Ultimi Libri';

  @override
  String get latestAudiobooks => 'Ultimi Audiolibri';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libri',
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
    return '$percent% letto';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time rimanenti';
  }

  @override
  String get bookHeroRead => 'Leggi';

  @override
  String get bookHeroListen => 'Ascolta';

  @override
  String get author => 'Autore';

  @override
  String get unknownAuthor => 'Autore Sconosciuto';

  @override
  String get uncategorized => 'Non categorizzato';

  @override
  String get overview => 'Panoramica';

  @override
  String get noLibrivoxDescription =>
      'Nessuna descrizione fornita da LibriVox per questo titolo.';

  @override
  String get readers => 'Lettori';

  @override
  String get openLinks => 'Apri Link';

  @override
  String get librivoxPage => 'Pagina LibriVox';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'Feed RSS';

  @override
  String get downloadZip => 'Scarica Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count sezioni';
  }

  @override
  String get noOpenLibraryOverview =>
      'Nessuna panoramica disponibile da Open Library per questo titolo.';

  @override
  String get subjects => 'Argomenti';

  @override
  String get all => 'Tutto';

  @override
  String booksCount(int count) {
    return '$count libri';
  }

  @override
  String get couldNotLoadSubject =>
      'Impossibile caricare questo argomento al momento.';

  @override
  String get audiobookDetails => 'Dettagli Audiolibro';

  @override
  String authorsCountTitle(int count) {
    return '$count Autori';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiolibri',
      one: '1 audiolibro',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Lista Tracce';

  @override
  String get itemListPlaceholder => 'La lista elementi apparirà qui';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Elimina';

  @override
  String get save => 'Salva';

  @override
  String get moreLikeThis => 'Titoli Simili';

  @override
  String get castAndCrew => 'Cast e Troupe';

  @override
  String get collection => 'Collezione';

  @override
  String get episodes => 'Episodi';

  @override
  String get seasons => 'Stagioni';

  @override
  String get chapters => 'Capitoli';

  @override
  String get features => 'Contenuti';

  @override
  String get movies => 'Film';

  @override
  String get musicVideos => 'Video Musicali';

  @override
  String get series => 'Serie';

  @override
  String get other => 'Altro';

  @override
  String get discography => 'Discografia';

  @override
  String get similarArtists => 'Artisti Simili';

  @override
  String get tableOfContents => 'Indice';

  @override
  String get tracklist => 'Lista Tracce';

  @override
  String discNumber(int number) {
    return 'Disco $number';
  }

  @override
  String get biography => 'Biografia';

  @override
  String get authorDetails => 'Dettagli Autore';

  @override
  String get noOverviewAvailable =>
      'Nessuna panoramica disponibile per questo titolo.';

  @override
  String get noBiographyAvailable =>
      'Nessuna biografia disponibile per questo autore.';

  @override
  String get noBooksFound => 'Nessun libro trovato per questo autore.';

  @override
  String get unableToLoadAuthorDetails =>
      'Impossibile caricare i dettagli dell\'autore al momento.';

  @override
  String firstPublished(int year) {
    return 'Prima pubblicazione $year';
  }

  @override
  String published(int year) {
    return 'Pubblicato nel $year';
  }

  @override
  String get publicationDateUnknown => 'Data di pubblicazione sconosciuta';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stagioni',
      one: '1 Stagione',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Termina alle $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Elementi';

  @override
  String get extras => 'Contenuti extra';

  @override
  String get behindTheScenes => 'Dietro le quinte';

  @override
  String get deletedScenes => 'Scene eliminate';

  @override
  String get featurettes => 'Contenuti speciali';

  @override
  String get interviews => 'Interviste';

  @override
  String get scenes => 'Scene';

  @override
  String get shorts => 'Cortometraggi';

  @override
  String timeRemaining(String time) {
    return '$time rimanenti';
  }

  @override
  String endsIn(String time) {
    return 'Termina tra $time';
  }

  @override
  String get view => 'Visualizza';

  @override
  String get resumeReading => 'Riprendi Lettura';

  @override
  String get read => 'Leggi';

  @override
  String resumeFrom(String position) {
    return 'Riprendi da $position';
  }

  @override
  String get startOver => 'Ricomincia';

  @override
  String get restart => 'Riavvia';

  @override
  String get readOffline => 'Leggi Offline';

  @override
  String get playOffline => 'Riproduci Offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Sottotitoli';

  @override
  String get version => 'Versione';

  @override
  String get cast => 'Trasmetti';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Completato';

  @override
  String get unread => 'Non letto';

  @override
  String get favorited => 'Nei Preferiti';

  @override
  String get favorite => 'Preferito';

  @override
  String get playlist => 'Playlist';

  @override
  String get downloaded => 'Scaricato';

  @override
  String get finalizingDownload => 'Finalizzazione…';

  @override
  String get queuedDownload => 'In coda';

  @override
  String get downloadAll => 'Scarica Tutto';

  @override
  String get download => 'Scarica';

  @override
  String get deleteDownloaded => 'Elimina Scaricato';

  @override
  String get goToSeries => 'Vai alla Serie';

  @override
  String get editMetadata => 'Modifica Metadati';

  @override
  String get less => 'Meno';

  @override
  String get more => 'Altro';

  @override
  String get deleteItem => 'Elimina Elemento';

  @override
  String get deletePlaylist => 'Elimina Playlist';

  @override
  String get deletePlaylistMessage => 'Eliminare questa playlist dal server?';

  @override
  String get deleteItemMessage => 'Eliminare questo elemento dal server?';

  @override
  String get failedToDeletePlaylist => 'Impossibile eliminare la playlist';

  @override
  String get failedToDeleteItem => 'Impossibile eliminare l\'elemento';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'L’operazione di eliminazione non è riuscita con il seguente errore: $error';
  }

  @override
  String get renamePlaylist => 'Rinomina Playlist';

  @override
  String get playlistName => 'Nome playlist';

  @override
  String get deleteDownloadedAlbum => 'Elimina Album Scaricato';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Eliminare le tracce scaricate di \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Tracce scaricate eliminate';

  @override
  String get downloadedTracksDeleteFailed =>
      'Alcune tracce scaricate non possono essere eliminate';

  @override
  String get noTracksLoaded => 'Nessuna traccia caricata';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Nessun $itemLabel caricato';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Download di $title ($count elementi) in corso…';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Sei sicuro di voler eliminare \"$name\" dal server? Questa operazione non può essere annullata.';
  }

  @override
  String get itemDeleted => 'Elemento eliminato';

  @override
  String get noPlayableTrailerFound => 'Nessun trailer riproducibile trovato.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Formato del libro non supportato: $extension';
  }

  @override
  String get audioTrack => 'Traccia Audio';

  @override
  String get subtitleTrack => 'Traccia Sottotitoli';

  @override
  String get none => 'Nessuno';

  @override
  String get downloadSubtitlesLabel => 'Scarica sottotitoli…';

  @override
  String get searchOpenSubtitlesPlugin => 'Cerca con il plugin OpenSubtitles';

  @override
  String get downloadSubtitles => 'Scarica Sottotitoli';

  @override
  String get searchingSubtitles => 'Ricerca sottotitoli…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid =>
      'Il sottotitolo selezionato non è valido.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Sottotitolo scaricato e selezionato: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Sottotitolo scaricato. Potrebbe volerci un momento prima che appaia mentre Jellyfin aggiorna l\'elemento.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nessun sottotitolo remoto trovato per $language.';
  }

  @override
  String get selectVersion => 'Seleziona Versione';

  @override
  String versionNumber(int number) {
    return 'Versione $number';
  }

  @override
  String get downloadAllQuality => 'Scarica Tutto — Qualità';

  @override
  String get downloadQuality => 'Qualità Download';

  @override
  String get originalFileNoReencoding => 'File originale, nessuna ri-codifica';

  @override
  String get originalFilesNoReencoding => 'File originali, nessuna ri-codifica';

  @override
  String get noEpisodesLoaded => 'Nessun episodio caricato';

  @override
  String downloadingItem(String name, String quality) {
    return 'Download di $name ($quality) in corso…';
  }

  @override
  String get deleteDownloadedFiles => 'Elimina File Scaricati';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Eliminare i file locali di $typeLabel?\n\nQuesto libererà spazio di archiviazione. Potrai scaricarli nuovamente in seguito.';
  }

  @override
  String get downloadedFilesDeleted => 'File scaricati eliminati';

  @override
  String get failedToDeleteFiles => 'Impossibile eliminare i file';

  @override
  String get deleteFiles => 'Elimina File';

  @override
  String get director => 'REGISTA';

  @override
  String get starring => 'CON';

  @override
  String get directors => 'REGISTI';

  @override
  String get writer => 'SCENEGGIATORE';

  @override
  String get writers => 'SCENEGGIATORI';

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count altri';
  }

  @override
  String totalEpisodes(int count) {
    return '$count episodi';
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
    return 'Capitolo $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tracce',
      one: '1 traccia',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capitoli',
      one: '1 capitolo',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Nato il $date';
  }

  @override
  String died(String date) {
    return 'Morto il $date';
  }

  @override
  String age(int age) {
    return 'Età: $age';
  }

  @override
  String get showLess => 'Mostra Meno';

  @override
  String get readMore => 'Leggi Tutto';

  @override
  String get shuffle => 'Casuale';

  @override
  String get shuffleAll => 'Riproduci Tutto in Casuale';

  @override
  String get shuffleAllMusic => 'Riproduci tutta la musica in ordine casuale';

  @override
  String get carSignInPrompt => 'Accedi a Moon TV dal tuo telefono';

  @override
  String get carServerUnreachable => 'Impossibile raggiungere il tuo server';

  @override
  String downloadsCount(int count) {
    return '$count download';
  }

  @override
  String get perfectMatch => 'Corrispondenza perfetta';

  @override
  String get aiTranslated => 'Tradotto dall\' IA';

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
    return 'L\'operazione sui sottotitoli remoti ($action) richiede il permesso di gestione dei sottotitoli di Jellyfin per questo utente.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Operazione sui sottotitoli ($action) non riuscita: questo titolo non è stato trovato.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Operazione sui sottotitoli remoti ($action) non riuscita: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Operazione sui sottotitoli ($action) non riuscita al momento. Riprova tra poco.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Impossibile $action i sottotitoli remoti.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'tutti gli episodi scaricati di \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'tutti gli episodi scaricati di questa stagione';

  @override
  String get stillWatching => 'Stai ancora guardando?';

  @override
  String get unableToLoadTrailerStream =>
      'Impossibile caricare lo stream del trailer.';

  @override
  String get trailerTimedOut => 'Timeout durante il caricamento del trailer.';

  @override
  String get playbackFailedForTrailer =>
      'Riproduzione fallita per questo trailer.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Il casting non è disponibile durante la riproduzione offline.';

  @override
  String castActionFailed(String label, String error) {
    return 'Operazione \"$label\" non riuscita: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Impossibile impostare il volume del dispositivo Cast: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Controlli di $label';
  }

  @override
  String get deviceVolume => 'Volume Dispositivo';

  @override
  String get unavailable => 'Non disponibile';

  @override
  String get syncPosition => 'Sincronizza Posizione';

  @override
  String stopCast(String label) {
    return 'Interrompi $label';
  }

  @override
  String get queueIsEmpty => 'La coda è vuota';

  @override
  String trackNumber(int number) {
    return 'Traccia $number';
  }

  @override
  String get remotePlayback => 'Riproduzione Remota';

  @override
  String get castingToGoogleCast => 'Trasmissione su Google Cast';

  @override
  String get castingViaAirPlay => 'Trasmissione via AirPlay';

  @override
  String get castingViaDlna => 'Trasmissione via DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds secondi';
  }

  @override
  String get longPressToUnlock => 'Premi a lungo per sbloccare';

  @override
  String get off => 'Disattivati';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automatico';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Override bitrate';

  @override
  String get audioDelay => 'Ritardo Audio';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Ritardo Sottotitoli';

  @override
  String get reset => 'Ripristina';

  @override
  String get playbackInformation => 'Informazioni Riproduzione';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Riproduzione';

  @override
  String get playMethod => 'Metodo Riproduzione';

  @override
  String get directPlay => 'Riproduzione Diretta';

  @override
  String get transcoding => 'Transcodifica';

  @override
  String get transcodeReasons => 'Motivi Transcodifica';

  @override
  String get player => 'Lettore';

  @override
  String get container => 'Contenitore';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Risoluzione';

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
  String get videoBitrate => 'Bitrate Video';

  @override
  String get track => 'Traccia';

  @override
  String get channels => 'Canali';

  @override
  String get audioBitrate => 'Bitrate Audio';

  @override
  String get sampleRate => 'Frequenza di Campionamento';

  @override
  String get format => 'Formato';

  @override
  String get type => 'Tipo';

  @override
  String get external => 'Esterno';

  @override
  String get embedded => 'Incorporato';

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
    return 'Errore sessione $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Impossibile caricare i dettagli del libro: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'La visualizzazione EPUB nell\'app non è ancora disponibile su questa piattaforma.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Questo formato (.$extension) non può ancora essere visualizzato nell\'app.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'La visualizzazione di documenti incorporati non è disponibile su questa piattaforma.';

  @override
  String get couldNotOpenExternalViewer =>
      'Impossibile aprire il visualizzatore esterno.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Impossibile aprire il lettore integrato: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Segnalibro già salvato a $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Segnalibro aggiunto: $label';
  }

  @override
  String get noBookmarksYet =>
      'Nessun segnalibro ancora.\nTocca l\'icona del segnalibro durante la lettura per salvare la tua posizione.';

  @override
  String get noTableOfContentsAvailable => 'Indice non disponibile';

  @override
  String pageLabel(int number) {
    return 'Pagina $number';
  }

  @override
  String get position => 'Posizione';

  @override
  String get bookReader => 'Lettore di Libri';

  @override
  String formatExtension(String extension) {
    return 'Formato: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% letto';
  }

  @override
  String get updating => 'Aggiornamento…';

  @override
  String get markUnread => 'Segna come Non Letto';

  @override
  String get markAsRead => 'Segna come Letto';

  @override
  String get reloadReader => 'Ricarica Lettore';

  @override
  String get noPagesFound => 'Nessuna pagina trovata.';

  @override
  String get failedToDecodePageImage =>
      'Impossibile decodificare l\'immagine della pagina.';

  @override
  String resetZoom(String zoom) {
    return 'Reimposta Zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Pagina Singola';

  @override
  String get twoPageSpread => 'Doppia Pagina';

  @override
  String get addBookmark => 'Aggiungi Segnalibro';

  @override
  String get bookmarksEllipsis => 'Segnalibri…';

  @override
  String get markedAsRead => 'Segnato come letto';

  @override
  String get markedAsUnread => 'Segnato come non letto';

  @override
  String failedToUpdateReadState(String error) {
    return 'Impossibile aggiornare lo stato di lettura: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistema';

  @override
  String get themeLight => 'Tema: Chiaro';

  @override
  String get themeDark => 'Tema: Scuro';

  @override
  String get themeSepia => 'Tema: Seppia';

  @override
  String get invertColorsFixedLayout => 'Inverti Colori (layout fisso)';

  @override
  String get invertColorsPdf => 'Inverti Colori (PDF)';

  @override
  String get preparingInAppReader => 'Preparazione del lettore integrato…';

  @override
  String get pdfDataNotAvailable => 'Dati PDF non disponibili.';

  @override
  String get readerFallbackModeActive => 'Modalità lettore di riserva attiva';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Questa piattaforma non supporta il motore di visualizzazione integrato per i file $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Usa Ricarica Lettore dopo il passaggio a una piattaforma supportata (Android, iOS, macOS).';

  @override
  String get openExternally => 'Apri Esternamente';

  @override
  String get noEpubChaptersFound => 'Nessun capitolo EPUB trovato.';

  @override
  String get readerNotReady => 'Lettore non pronto.';

  @override
  String get seriesRecordings => 'Registrazioni Serie';

  @override
  String get now => 'Ora';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Notizie';

  @override
  String get kids => 'Bambini';

  @override
  String get premiere => 'Prima Visione';

  @override
  String get guideTimeline => 'Timeline Guida';

  @override
  String failedToLoadGuide(String error) {
    return 'Impossibile caricare la guida: $error';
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
  String get noChannelsFound => 'Nessun canale trovato';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'IN ONDA';

  @override
  String guideNextProgram(String time, String title) {
    return 'Prossimo: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Mancano $minutes min';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Mancano $hours ore';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Mancano $hours ore e $minutes min';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Rimosso dai canali preferiti';

  @override
  String get addedToFavoriteChannels => 'Aggiunto ai canali preferiti';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Impossibile aggiornare il canale preferito';

  @override
  String get unfavoriteChannel => 'Rimuovi Canale dai Preferiti';

  @override
  String get favoriteChannel => 'Canale Preferito';

  @override
  String get record => 'Registra';

  @override
  String get cancelRecordingAction => 'Annulla registrazione';

  @override
  String get programSetToRecord => 'Programma impostato per la registrazione';

  @override
  String get recordingCancelled => 'Registrazione annullata';

  @override
  String get unableToCreateRecording => 'Impossibile creare la registrazione';

  @override
  String get recordSeries => 'Registra Serie';

  @override
  String get seriesSetToRecord => 'Serie impostata per la registrazione';

  @override
  String get seriesRecordingCancelled => 'Registrazione serie annullata';

  @override
  String get unableToCreateSeriesRecording =>
      'Impossibile creare la registrazione della serie';

  @override
  String get watch => 'Guarda';

  @override
  String get close => 'Chiudi';

  @override
  String failedToPlayChannel(String name) {
    return 'Impossibile riprodurre $name';
  }

  @override
  String get failedToLoadRecordings => 'Impossibile caricare le registrazioni';

  @override
  String get scheduledInNext24Hours => 'Programmati nelle Prossime 24 Ore';

  @override
  String get recentRecordings => 'Registrazioni Recenti';

  @override
  String get tvSeries => 'Serie TV';

  @override
  String get failedToLoadSchedule => 'Impossibile caricare la programmazione';

  @override
  String get noScheduledRecordings => 'Nessuna registrazione programmata';

  @override
  String get cancelRecording => 'Annullare la Registrazione?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Annullare la registrazione programmata di \"$name\"?';
  }

  @override
  String get no => 'No';

  @override
  String get yesCancel => 'Sì, Annulla';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording =>
      'Impossibile annullare la registrazione';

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
      'Impossibile caricare le registrazioni delle serie';

  @override
  String get noSeriesRecordings => 'Nessuna registrazione di serie';

  @override
  String get cancelSeriesRecording => 'Annulla Registrazione Serie';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Annullare la Registrazione Serie?';

  @override
  String stopRecordingName(String name) {
    return 'Interrompere la registrazione di \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Impossibile annullare la registrazione della serie';

  @override
  String get searchThisLibrary => 'Cerca in questa libreria…';

  @override
  String get searchEllipsis => 'Cerca…';

  @override
  String noResultsForQuery(String query) {
    return 'Nessun risultato per \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Ricerca non riuscita: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Tipo di account Scopri';

  @override
  String get jellyfinAccount => 'Account del server';

  @override
  String get localAccount => 'Locale';

  @override
  String get savedMedia => 'Media Salvati';

  @override
  String get tvShows => 'Serie TV';

  @override
  String get music => 'Musica';

  @override
  String get musicAlbums => 'Album Musicali';

  @override
  String get noMediaInFilter => 'Nessun media in questo filtro';

  @override
  String get noDownloadedMediaYet => 'Nessun media scaricato ancora';

  @override
  String get browseLibrary => 'Sfoglia Libreria';

  @override
  String get deleteDownload => 'Elimina Download';

  @override
  String removeItemAndFiles(String name) {
    return 'Rimuovere \"$name\" e i relativi file?';
  }

  @override
  String tracksCount(int count) {
    return '$count tracce';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Riproduci Album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Impossibile caricare l\'album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Nessuna traccia scaricata trovata per $name.';
  }

  @override
  String get season => 'Stagione';

  @override
  String get errorLoadingEpisodes => 'Errore nel caricamento degli episodi';

  @override
  String get noDownloadedEpisodes => 'Nessun episodio scaricato';

  @override
  String get deleteEpisode => 'Elimina Episodio';

  @override
  String removeName(String name) {
    return 'Rimuovere \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Episodio $number';
  }

  @override
  String get seriesNotFound => 'Serie non trovata';

  @override
  String get errorLoadingSeries => 'Errore nel caricamento della serie';

  @override
  String get downloadedEpisodes => 'Episodi Scaricati';

  @override
  String seasonNumber(int number) {
    return 'Stagione $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Speciali';

  @override
  String get deleteSeason => 'Elimina Stagione';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Eliminare tutti gli episodi scaricati in $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodi',
      one: '1 episodio',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Gestione Archiviazione';

  @override
  String get storageBreakdown => 'Dettaglio Archiviazione';

  @override
  String get downloadedItems => 'Elementi Scaricati';

  @override
  String get deleteAllDownloads => 'Elimina Tutti i Download';

  @override
  String get deleteAllDownloadsWarning =>
      'Questo rimuoverà tutti i file media scaricati e non può essere annullato.';

  @override
  String get deleteAll => 'Elimina Tutto';

  @override
  String get deleteSelected => 'Elimina Selezionati';

  @override
  String deleteSelectedCount(int count) {
    return 'Eliminare $count elementi scaricati?';
  }

  @override
  String get musicAndAudiobooks => 'Musica e Audiolibri';

  @override
  String get images => 'Immagini';

  @override
  String get database => 'Database';

  @override
  String ofStorageLimit(String limit) {
    return 'di $limit totali';
  }

  @override
  String get settings => 'Impostazioni';

  @override
  String get settingsSearchHint => 'Cerca nelle impostazioni';

  @override
  String get authentication => 'Autenticazione';

  @override
  String get autoLoginServerManagement => 'Accesso automatico, gestione server';

  @override
  String get pinCode => 'Codice PIN';

  @override
  String get setUpPinCodeProtection => 'Imposta la protezione con codice PIN';

  @override
  String get parentalControls => 'Controllo Genitori';

  @override
  String get contentRatingRestrictions =>
      'Restrizioni classificazione contenuti';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, risoluzione, comportamento';

  @override
  String get languageSizeAppearance => 'Lingua, dimensione, aspetto';

  @override
  String get qualityStorage => 'Qualità, archiviazione';

  @override
  String get serverSyncAndPluginStatus =>
      'Sincronizzazione server e stato plugin';

  @override
  String get mediaRequestIntegration => 'Integrazione richieste media';

  @override
  String get switchServer => 'Cambia Server';

  @override
  String get signOut => 'Esci';

  @override
  String get versionLicenses => 'Versione, licenze';

  @override
  String get account => 'Account';

  @override
  String get signInAndSecurity => 'Accesso e sicurezza';

  @override
  String get administration => 'Amministrazione';

  @override
  String get serverSettingsUsersLibraries =>
      'Impostazioni server, utenti, librerie';

  @override
  String get customization => 'Personalizzazione';

  @override
  String get themeAndLayout => 'Tema e layout';

  @override
  String get videoAndSubtitles => 'Video e sottotitoli';

  @override
  String get integrations => 'Integrazioni';

  @override
  String get pluginAndRequests => 'Plugin e richieste';

  @override
  String get customizeAccountPlaybackInterface =>
      'Personalizza account, riproduzione e comportamento interfaccia';

  @override
  String optionsCount(int count) {
    return '$count opzioni';
  }

  @override
  String get themeAndAppearance => 'Tema e Aspetto';

  @override
  String get focusBorderColor => 'Colore Bordo Focus';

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
  String get watchedIndicators => 'Indicatori Visti';

  @override
  String get always => 'Sempre';

  @override
  String get mixedRowsOnly => 'Solo righe miste';

  @override
  String get hideUnwatched => 'Nascondi Non Visti';

  @override
  String get episodesOnly => 'Solo Episodi';

  @override
  String get never => 'Mai';

  @override
  String get focusExpansionAnimation => 'Animazione Espansione Focus';

  @override
  String get desktopUiScale => 'Scala dell\'interfaccia utente desktop';

  @override
  String get scaleFocusedCards =>
      'Ingrandisci le schede e i riquadri in focus o hover';

  @override
  String get backgroundBackdrops => 'Sfondi';

  @override
  String get showBackdropImages =>
      'Mostra immagini di sfondo dietro i contenuti';

  @override
  String get seriesThumbnails => 'Miniature Serie';

  @override
  String get seriesThumbnailsDescription =>
      'Solo episodi: usa le immagini della serie corrispondenti al tipo di immagine di ogni riga.';

  @override
  String get homeRowInfoOverlay => 'Overlay Info Righe Home';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Mostra titolo e metadati durante la navigazione delle righe home';

  @override
  String get clockDisplay => 'Visualizzazione Orologio';

  @override
  String get inMenus => 'Nei Menu';

  @override
  String get inVideo => 'Nel Video';

  @override
  String get seasonalEffects => 'Effetti Stagionali';

  @override
  String get seasonalEffectsDescription =>
      'Effetti visivi e decorazioni stagionali';

  @override
  String get snow => 'Neve';

  @override
  String get fireworks => 'Fuochi d\'Artificio';

  @override
  String get confetti => 'Coriandoli';

  @override
  String get fallingLeaves => 'Foglie Cadenti';

  @override
  String get themeMusic => 'Musica Tema';

  @override
  String get playThemeMusicOnDetailPages =>
      'Riproduci musica tema nelle pagine di dettaglio';

  @override
  String get themeMusicVolume => 'Volume Musica Tema';

  @override
  String get themeMusicSettingsSubtitle =>
      'Pagine di dettaglio, righe home e volume';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Musica Tema nelle Righe Home';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Riproduci durante la navigazione della schermata home';

  @override
  String get loopThemeMusic => 'Ripeti Musica Tema';

  @override
  String get loopThemeMusicSubtitle =>
      'Ripeti la traccia invece di riprodurla una sola volta';

  @override
  String get detailsBackgroundBlur => 'Sfocatura Sfondo Dettagli';

  @override
  String get detailsBackgroundOpacity => 'Opacità dello sfondo Dettagli';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Sfocatura Sfondo Navigazione';

  @override
  String get maxStreamingBitrate => 'Bitrate Massimo Streaming';

  @override
  String get maxResolution => 'Risoluzione Massima';

  @override
  String get playerZoomMode => 'Modalità Zoom Lettore';

  @override
  String get settingsScrollWheelAction => 'Rotella del mouse';

  @override
  String get settingsScrollWheelActionDescription =>
      'Scegli cosa fa la rotella del mouse quando la usi sul video durante la riproduzione.';

  @override
  String get scrollWheelActionOff => 'Disattivato';

  @override
  String get scrollWheelActionSeek => 'Ricerca (avanti / indietro)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Adatta';

  @override
  String get autoCrop => 'Ritaglio Automatico';

  @override
  String get stretch => 'Estendi';

  @override
  String get refreshRateSwitching => 'Cambio Frequenza Aggiornamento';

  @override
  String get manual => 'Manuale';

  @override
  String get autoDetect => 'Rilevamento Automatico';

  @override
  String get scaleOnTv => 'Scala su TV';

  @override
  String get scaleOnDevice => 'Scala su Dispositivo';

  @override
  String get trickPlay => 'Trickplay';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Mostra miniature di anteprima durante lo scorrimento';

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
  String get showDescriptionOnPause => 'Mostra Descrizione in Pausa';

  @override
  String get dimVideoShowOverview =>
      'Oscura il video e mostra il testo della panoramica in pausa';

  @override
  String get osdLockButton => 'Pulsante Blocco OSD';

  @override
  String get osdLockButtonDescription =>
      'Mostra un pulsante di blocco che blocca l\'input touch fino alla pressione prolungata';

  @override
  String get playerLockControls => 'Lock the controls';

  @override
  String get playerSwipeGestures => 'Swipe Volume e Luminosità';

  @override
  String get playerSwipeGesturesDescription =>
      'Scorri verso l\'alto o il basso sul player per modificare la luminosità a sinistra e il volume a destra';

  @override
  String get osdButtons => 'Pulsanti del Lettore';

  @override
  String get osdButtonsDescription =>
      'Scegli quali pulsanti mostrare nel lettore';

  @override
  String get osdButtonsSectionDescription =>
      'I controlli di riproduzione sono sempre visibili. Tutto il resto dipende da te e ogni tipo di dispositivo mantiene il proprio elenco.';

  @override
  String get detailButtons => 'Pulsanti Azione';

  @override
  String get detailButtonsDescription =>
      'Scegli quali pulsanti mostrare nella schermata dei dettagli';

  @override
  String get detailButtonsSectionDescription =>
      'Riproduci è sempre il primo e i pulsanti bloccati sono sempre visibili. Tutto il resto dipende da te e ogni tipo di dispositivo mantiene il proprio elenco.';

  @override
  String get moveUp => 'Sposta Su';

  @override
  String get moveDown => 'Sposta Giù';

  @override
  String get buttonOrderHint =>
      'Usa le frecce per cambiare l\'ordine. Con un telecomando, sinistra e destra spostano il pulsante evidenziato. Se ne disattivi uno, questo finisce in fondo all\'elenco.';

  @override
  String get orientationLock => 'Blocco Orientamento';

  @override
  String get fullscreen => 'Schermo Intero';

  @override
  String get audioBehavior => 'Comportamento Audio';

  @override
  String get directStream => 'Stream Diretto';

  @override
  String get downmixToStereo => 'Downmix a Stereo';

  @override
  String get defaultAudioLanguage => 'Lingua Audio Predefinita';

  @override
  String get fallbackAudioLanguage => 'Lingua audio alternativa';

  @override
  String get preferDefaultAudioTrack =>
      'Preferisci la traccia audio predefinita';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Preferisci la traccia audio originale rispetto al doppiaggio localizzato.';

  @override
  String get preferAudioDescription =>
      'Preferisci le tracce di descrizione audio';

  @override
  String get preferAudioDescriptionDescription =>
      'Preferisci le tracce di descrizione audio rispetto alle tracce normali.';

  @override
  String get transcodingAudio => 'Transcodifica (audio)';

  @override
  String get directStreamRemux => 'Stream Diretto (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transcodifica (Bitrate o Risoluzione)';

  @override
  String get transcodingVideoAndAudio => 'Transcodifica (Video e Audio)';

  @override
  String get transcodingVideo => 'Transcodifica (Video)';

  @override
  String get autoServerDefault => 'Automatico (Predefinito Server)';

  @override
  String get english => 'Inglese';

  @override
  String get spanish => 'Spagnolo';

  @override
  String get french => 'Francese';

  @override
  String get german => 'Tedesco';

  @override
  String get italian => 'Italiano';

  @override
  String get portuguese => 'Portoghese';

  @override
  String get japanese => 'Giapponese';

  @override
  String get korean => 'Coreano';

  @override
  String get chinese => 'Cinese';

  @override
  String get russian => 'Russo';

  @override
  String get arabic => 'Arabo';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Olandese';

  @override
  String get swedish => 'Svedese';

  @override
  String get norwegian => 'Norvegese';

  @override
  String get danish => 'Danese';

  @override
  String get finnish => 'Finlandese';

  @override
  String get polish => 'Polacco';

  @override
  String get ac3Passthrough => 'Passthrough AC3';

  @override
  String get dtsPassthrough => 'Passaggio DTS';

  @override
  String get trueHdSupport => 'Supporto TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Solo audio DTS bitstream su AVR; richiede il supporto del ricevitore e la traccia sorgente DTS';

  @override
  String get settingsAudioFallbackCodec => 'Codec audio alternativo';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Seleziona il formato di destinazione per la transcodifica dell\'audio multicanale quando il flusso sorgente non può essere riprodotto direttamente o inviato tramite passthrough.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Rilevamento automatico\n(Consigliato)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Predefinito)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Solo Stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efficiente)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Senza perdita)';

  @override
  String get settingsMaxAudioChannels => 'Numero massimo di canali audio';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Configura il numero massimo di canali del tuo impianto audio. Il contenuto con più canali verrà mixato su meno canali o convertito per adattarsi.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Rilevamento automatico\n(Predefinito hardware)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadrifonico';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Avanzate)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough Codec';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Abilita solo i formati supportati dal tuo AVR o dispositivo HDMI.';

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
      'Come l\'audio surround compresso raggiunge la tua TV o il tuo ricevitore.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Disattivato (decodifica sempre su questo dispositivo)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automatico (in base al supporto rilevato del dispositivo)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manuale (scegli i formati qui sotto)';

  @override
  String get settingsDownmixToStereoDescription =>
      'Converti tutto l\'audio decodificato su due canali.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Invia in bitstream E-AC-3, incluso Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Invia in bitstream DTS-HD, incluso DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Invia in bitstream TrueHD, incluso Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Passthrough TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Capacità Audio Rilevate';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Nessuna istantanea delle capacità di runtime ancora disponibile.';

  @override
  String get settingsAudioRouteLabel => 'Percorso';

  @override
  String get settingsAudioDecodeLabel => 'Decodifica';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Percorso audio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Altoparlante';

  @override
  String get settingsAudioRouteHeadphones => 'Cuffie';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnostica';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Livello Video';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Gamma Video';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Codec Sottotitoli';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Codec Audio Consentiti';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Codec Audio HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Codec Audio HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'passthrough audio-spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'Percorso Audio Attivo';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Supporto Audio HD del Percorso';

  @override
  String get nightMode => 'Modalità Notturna';

  @override
  String get compressDynamicRange => 'Comprimi gamma dinamica';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'mpv Avanzato';

  @override
  String get enableCustomMpvConf => 'Abilita mpv.conf Personalizzato';

  @override
  String get applyMpvConfBeforePlayback =>
      'Applica un mpv.conf specificato dall\'utente prima dell\'inizio della riproduzione';

  @override
  String get unsafeAdvancedMpvOptions => 'Opzioni mpv Avanzate Non Sicure';

  @override
  String get unsafeMpvOptionsDescription =>
      'Consenti un set più ampio di opzioni mpv. Potrebbe compromettere il comportamento della riproduzione.';

  @override
  String get hardwareDecoding => 'Decodifica hardware';

  @override
  String get hardwareDecodingSubtitle =>
      'Può migliorare le prestazioni ma può causare problemi di riproduzione su alcuni dispositivi.';

  @override
  String get nextUpAndQueuing => 'Prossimo e Coda';

  @override
  String get nextUpDisplay => 'Comportamento Prossimo';

  @override
  String get extended => 'Esteso';

  @override
  String get minimal => 'Minimale';

  @override
  String get nextUpTimeout => 'Timeout Prossimo';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Coda Media';

  @override
  String get autoQueueNextEpisodes =>
      'Accoda automaticamente i prossimi episodi';

  @override
  String get stillWatchingPrompt => 'Prompt Stai Ancora Guardando';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Dopo $episodes episodi / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Riprendi e Salta';

  @override
  String get resumeRewind => 'Riavvolgimento Ripresa';

  @override
  String get unpauseRewind => 'Riattiva la pausa e riavvolgi';

  @override
  String get fiveSeconds => '5 secondi';

  @override
  String get tenSeconds => '10 secondi';

  @override
  String get fifteenSeconds => '15 secondi';

  @override
  String get thirtySeconds => '30 secondi';

  @override
  String get skipBackLength => 'Durata Salto Indietro';

  @override
  String get skipForwardLength => 'Durata Salto Avanti';

  @override
  String get customMpvConfPath => 'Percorso mpv.conf Personalizzato';

  @override
  String get notSetMpvConf =>
      'Non impostato. Moon TV cercherà un mpv.conf predefinito nelle cartelle app/dati.';

  @override
  String get selectMpvConf => 'Seleziona mpv.conf';

  @override
  String get pathToMpvConf => '/percorso/a/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Le impostazioni di stile (dimensione, colore, offset) si applicano ai sottotitoli testuali (SRT, VTT, TTML). I sottotitoli ASS/SSA usano il proprio stile incorporato a meno che \"Riproduzione Diretta ASS/SSA\" non sia disattivata. I sottotitoli bitmap (PGS, DVB, VobSub) non possono essere personalizzati.';

  @override
  String get defaultSubtitleLanguage => 'Lingua Sottotitoli Predefinita';

  @override
  String get defaultToNoSubtitles => 'Nessun Sottotitolo Predefinito';

  @override
  String get turnOffSubtitlesByDefault =>
      'Disattiva i sottotitoli per impostazione predefinita';

  @override
  String get subtitleSize => 'Dimensione Sottotitoli';

  @override
  String get textFillColor => 'Colore riempimento testo';

  @override
  String get backgroundColor => 'Colore Sfondo';

  @override
  String get textStrokeColor => 'Colore del tratto del testo';

  @override
  String get subtitleCustomization => 'Personalizzazione dei sottotitoli';

  @override
  String get subtitleCustomizationDescription =>
      'Personalizza l\'aspetto dei sottotitoli';

  @override
  String get subtitleMode => 'Modalità Sottotitoli';

  @override
  String get subtitleModeFlagged => 'Contrassegnati';

  @override
  String get subtitleModeAlways => 'Sempre';

  @override
  String get subtitleModeForeign => 'Stranieri';

  @override
  String get subtitleModeForced => 'Forzati';

  @override
  String get subtitleModeFlaggedDescription =>
      'Riproduce le tracce contrassegnate come \"default\" o \"forced\" nei metadati del file media.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Carica e mostra automaticamente i sottotitoli ogni volta che inizia un video.';

  @override
  String get subtitleModeForeignDescription =>
      'Attiva automaticamente i sottotitoli se la traccia audio predefinita è in una lingua straniera.';

  @override
  String get subtitleModeForcedDescription =>
      'Carica solo i sottotitoli contrassegnati esplicitamente con il flag di metadati forced.';

  @override
  String get subtitleModeNoneDescription =>
      'Disabilita completamente il caricamento automatico dei sottotitoli.';

  @override
  String get fallbackSubtitleLanguage => 'Lingua Sottotitoli di Riserva';

  @override
  String get subtitleStream => 'Stream Sottotitoli';

  @override
  String get subtitlePreviewText =>
      'La veloce volpe marrone salta sopra il cane pigro';

  @override
  String get verticalOffset => 'Offset Verticale';

  @override
  String get pgsDirectPlay => 'Riproduzione Diretta PGS';

  @override
  String get directPlayPgsSubtitles => 'Riproduzione diretta sottotitoli PGS';

  @override
  String get assSsaDirectPlay => 'Riproduzione Diretta ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Riproduzione diretta sottotitoli ASS/SSA';

  @override
  String get white => 'Bianco';

  @override
  String get black => 'Nero';

  @override
  String get yellow => 'Giallo';

  @override
  String get green => 'Verde';

  @override
  String get cyan => 'Ciano';

  @override
  String get red => 'Rosso';

  @override
  String get transparent => 'Trasparente';

  @override
  String get semiTransparentBlack => 'Nero Semi-trasparente';

  @override
  String get global => 'Globale';

  @override
  String get desktop => 'Desktop';

  @override
  String get mobile => 'Mobile';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Impostazioni del profilo $profile caricate.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Impossibile caricare le impostazioni del profilo $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Impostazioni locali sincronizzate con il profilo $profile.';
  }

  @override
  String get customizationProfile => 'Profilo Personalizzazione';

  @override
  String get customizationProfileDescription =>
      'Scegli il profilo da caricare, modificare e sincronizzare. Globale si applica ovunque a meno che un profilo dispositivo non lo sovrascriva. Il punto verde indica il profilo del tuo dispositivo attuale.';

  @override
  String get loadProfile => 'Carica Profilo';

  @override
  String get syncing => 'Sincronizzazione…';

  @override
  String get syncToProfile => 'Sincronizza con Profilo';

  @override
  String get resetProfile => 'Ripristina Profilo';

  @override
  String resetProfileTitle(String profile) {
    return 'Ripristinare $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Questa operazione elimina il profilo $profile dal server e riporta tutte le impostazioni sincronizzate di questo dispositivo ai valori predefiniti.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Questa operazione elimina tutti i profili salvati sul server e riporta tutte le impostazioni sincronizzate di questo dispositivo ai valori predefiniti.';

  @override
  String profileReset(String profile) {
    return 'Profilo $profile ripristinato ai valori predefiniti.';
  }

  @override
  String get resetRatingsTitle => 'Ripristinare le valutazioni?';

  @override
  String get resetRatingsDescription =>
      'Questa operazione riporta tutte le impostazioni delle valutazioni ai valori predefiniti, comprese le fonti mostrate e il loro ordine.';

  @override
  String get ratingsReset => 'Valutazioni ripristinate ai valori predefiniti.';

  @override
  String failedToResetProfile(String profile) {
    return 'Impossibile ripristinare il profilo $profile.';
  }

  @override
  String get profileSyncHidden => 'Sincronizzazione Profilo Nascosta';

  @override
  String get enablePluginSyncDescription =>
      'Abilita la Sincronizzazione Plugin Server nelle impostazioni Plugin per mostrare i controlli del profilo qui.';

  @override
  String get quality => 'Qualità';

  @override
  String get defaultDownloadQuality => 'Qualità Download Predefinita';

  @override
  String get network => 'Rete';

  @override
  String get wifiOnlyDownloads => 'Download Solo WiFi';

  @override
  String get tvOfflineDownloads => 'Abilita download offline';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Mostra le azioni di download nelle pagine degli elementi';

  @override
  String get reportDownloadsActivity => 'Mostra i download sul server';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Consenti all\'amministratore del server di vedere i tuoi download transcodificati nella dashboard';

  @override
  String get onlyDownloadOnWifi => 'Scarica solo quando connesso al WiFi';

  @override
  String get storage => 'Archiviazione';

  @override
  String get storageUsed => 'Spazio Utilizzato';

  @override
  String get manage => 'Gestisci';

  @override
  String get calculating => 'Calcolo in corso…';

  @override
  String get downloadLocation => 'Posizione Download';

  @override
  String get defaultLabel => 'Predefinito';

  @override
  String get sdCard => 'Scheda SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android consente a Moon TV di scrivere solo nelle cartelle di sua proprietà e questo dispositivo non ha memorie rimovibili. Attiva \"Salva nella cartella Download\" qui sopra per mantenere i download in una posizione raggiungibile dalle altre app.';

  @override
  String get saveToDownloadsFolder => 'Salva nella cartella Download';

  @override
  String get downloadsVisibleToOtherApps =>
      'Download/MoonTV, visibile ad altre app';

  @override
  String get dangerZone => 'Zona Pericolosa';

  @override
  String get clearAllDownloads => 'Cancella Tutti i Download';

  @override
  String get original => 'Originale';

  @override
  String get changeDownloadLocation => 'Cambia Posizione Download';

  @override
  String get changeDownloadLocationDescription =>
      'I nuovi download verranno salvati nella cartella selezionata. I download esistenti rimarranno nella loro posizione attuale e possono essere gestiti dalle impostazioni di Archiviazione.';

  @override
  String get confirm => 'Conferma';

  @override
  String get cannotWriteToFolder =>
      'Impossibile scrivere nella cartella selezionata. Scegli un\'altra posizione o concedi i permessi di archiviazione.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Salvare nella cartella Download?';

  @override
  String get saveToDownloadsFolderDescription =>
      'I media scaricati verranno salvati in Download/MoonTV sul tuo dispositivo. Questi file saranno visibili ad altre app come la galleria o il lettore musicale.\n\nI download esistenti rimarranno nella loro posizione attuale.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcodifica: tempo rimanente non disponibile';

  @override
  String get enable => 'Abilita';

  @override
  String get clearAllDownloadsWarning =>
      'Questo eliminerà tutti i media scaricati e non può essere annullato.';

  @override
  String get clearAll => 'Cancella Tutto';

  @override
  String get navigationStyle => 'Stile Navigazione';

  @override
  String get topBar => 'Barra Superiore';

  @override
  String get leftSidebar => 'Barra Laterale Sinistra';

  @override
  String get showShuffleButton => 'Mostra Pulsante Casuale';

  @override
  String get showGenresButton => 'Mostra Pulsante Generi';

  @override
  String get showFavoritesButton => 'Mostra Pulsante Preferiti';

  @override
  String get showLibrariesInToolbar => 'Mostra Librerie nella Barra Strumenti';

  @override
  String get navbarAlwaysExpanded =>
      'Espandi Sempre le Etichette della Barra di Navigazione';

  @override
  String get showSeerrButton => 'Mostra Pulsante Scopri';

  @override
  String get navbarOpacity => 'Opacità Barra Navigazione';

  @override
  String get navbarColor => 'Colore Barra Navigazione';

  @override
  String get gray => 'Grigio';

  @override
  String get darkBlue => 'Blu Scuro';

  @override
  String get purple => 'Viola';

  @override
  String get teal => 'Verde Acqua';

  @override
  String get navy => 'Blu Navy';

  @override
  String get charcoal => 'Antracite';

  @override
  String get brown => 'Marrone';

  @override
  String get darkRed => 'Rosso Scuro';

  @override
  String get darkGreen => 'Verde Scuro';

  @override
  String get slate => 'Ardesia';

  @override
  String get indigo => 'Indaco';

  @override
  String get libraryDisplay => 'Visualizzazione Libreria';

  @override
  String get posterSize => 'Dimensione Poster';

  @override
  String get extraLarge => 'Extra Grande';

  @override
  String get imageType => 'Tipo Immagine';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Miniatura';

  @override
  String get bannerLabel => 'Stendardo';

  @override
  String get overridePerLibrarySettings =>
      'Sovrascrivi Impostazioni per Libreria';

  @override
  String get applyImageTypeToAllLibraries =>
      'Applica tipo immagine a tutte le librerie';

  @override
  String get multiServerLibraries => 'Librerie Multi-Server';

  @override
  String get showLibrariesFromAllServers =>
      'Mostra librerie da tutti i server connessi';

  @override
  String get mergeRecentRowsByType => 'Unisci Righe Recenti per Tipo';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combina le librerie separate dello stesso tipo nelle righe home Aggiunti di Recente e Usciti di Recente.';

  @override
  String get libraryView => 'Vista Libreria';

  @override
  String get enableFolderView => 'Abilita Visualizzazione Cartelle';

  @override
  String get showFolderBrowsingOption =>
      'Mostra opzione di navigazione cartelle';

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
  String get groupItemsIntoCollections => 'Raggruppa Elementi in Collezioni';

  @override
  String get hideCollectionAssociatedItems =>
      'Nascondi gli elementi della libreria associati a una collezione durante la navigazione';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Avviso sul Raggruppamento della Libreria';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Per usare questa impostazione, assicurati che le impostazioni della libreria \"Raggruppa i film in collezioni\" e/o \"Raggruppa le serie in collezioni\" siano abilitate nelle impostazioni di Visualizzazione della tua libreria sul server.';

  @override
  String get libraryVisibility => 'Visibilità Libreria';

  @override
  String get libraryVisibilityDescription =>
      'Attiva/disattiva la visibilità della home page per libreria. Riavvia Moon TV affinché le modifiche abbiano effetto.';

  @override
  String get showInNavigation => 'Mostra nella navigazione';

  @override
  String get showInLatestMedia =>
      'Mostra nei contenuti aggiunti/rilasciati di recente';

  @override
  String get sourceLibraries => 'Librerie Sorgente';

  @override
  String get unknown => 'Sconosciuto';

  @override
  String get sourceCollections => 'Collezioni Sorgente';

  @override
  String get excludedGenres => 'Generi Esclusi';

  @override
  String get selectAll => 'Seleziona Tutto';

  @override
  String itemsSelected(int count) {
    return '$count selezionati';
  }

  @override
  String get mediaBar => 'Barra Media';

  @override
  String get mediaSources => 'Fonti multimediali';

  @override
  String get behavior => 'Comportamento';

  @override
  String get seconds => 'secondi';

  @override
  String get localPreviews => 'Anteprime locali';

  @override
  String get localPreviewsDescription =>
      'Configura trailer, contenuti multimediali e anteprime audio.';

  @override
  String get mediaBarMode => 'Stile della barra media';

  @override
  String get mediaBarModeDescription =>
      'Scegli tra diversi stili della barra multimediale oppure disattiva la barra multimediale';

  @override
  String get mediaBarModeMoonfin => 'Classico';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Disattivata';

  @override
  String get mediaBarModeBookshelf => 'Scaffale';

  @override
  String get mediaBarModeGallery => 'Galleria';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Abilita Barra Media';

  @override
  String get showFeaturedContentSlideshow =>
      'Mostra presentazione contenuti in evidenza nella home';

  @override
  String get contentType => 'Tipo Contenuto';

  @override
  String get mediaBarSourceType => 'Fonte';

  @override
  String get mediaBarSourceRandom => 'Casuale';

  @override
  String get moviesAndTvShows => 'Film e Serie TV';

  @override
  String get moviesOnly => 'Solo Film';

  @override
  String get tvShowsOnly => 'Solo Serie TV';

  @override
  String get itemCount => 'Numero Elementi';

  @override
  String get noneSelected => 'Nessuno selezionato';

  @override
  String get noneExcluded => 'Nessuno escluso';

  @override
  String get autoAdvance => 'Avanzamento Automatico';

  @override
  String get autoAdvanceSlides => 'Avanza automaticamente alla prossima slide';

  @override
  String get autoAdvanceInterval => 'Intervallo Avanzamento Automatico';

  @override
  String get trailerPreview => 'Anteprima Trailer';

  @override
  String get autoPlayTrailers =>
      'Riproduci automaticamente i trailer nella barra media dopo 3 secondi';

  @override
  String get trailerAudio => 'Audio Trailer';

  @override
  String get enableTrailerAudio =>
      'Abilita l\'audio dei trailer nella barra media';

  @override
  String get trailerCaptions => 'Sottotitoli dei Trailer';

  @override
  String get trailerCaptionsDescription =>
      'Mostra i sottotitoli sui trailer di YouTube nella barra media';

  @override
  String get episodePreview => 'Anteprima Episodio';

  @override
  String get mediaPreview => 'Anteprima multimediale';

  @override
  String get episodePreviewDescription =>
      'Riproduci un\'anteprima in linea di 30 secondi sulle schede in focus, hover o pressione prolungata';

  @override
  String get mediaPreviewDescription =>
      'Riproduci un’anteprima integrata di 30 secondi sulle schede selezionate, al passaggio del mouse o dopo una pressione prolungata';

  @override
  String get previewAudio => 'Audio Anteprima';

  @override
  String get enablePreviewAudio =>
      'Abilita l’audio per le anteprime dei contenuti multimediali';

  @override
  String get latestMedia => 'Media aggiunti di recente';

  @override
  String get recentlyReleased => 'Usciti di Recente';

  @override
  String get recentlyReleasedSeriesType => 'Ordina Serie Uscite di Recente per';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Ordina le righe Home Serie Uscite di Recente per serie, ultima stagione o data di trasmissione dell\'ultimo episodio';

  @override
  String get myMedia => 'I Miei Media';

  @override
  String get myMediaSmall => 'I Miei Media (Piccolo)';

  @override
  String get continueWatching => 'Continua a Guardare';

  @override
  String get resumeAudio => 'Riprendi Audio';

  @override
  String get resumeBooks => 'Riprendi Libri';

  @override
  String get activeRecordings => 'Registrazioni Attive';

  @override
  String get nextUp => 'Prossimo';

  @override
  String get playlists => 'Playlist';

  @override
  String get liveTV => 'TV Live';

  @override
  String get favoriteChannels => 'Canali Preferiti';

  @override
  String get homeSections => 'Sezioni Home';

  @override
  String get resetToDefaults => 'Ripristina predefiniti';

  @override
  String get homeRowPosterSize => 'Dimensione Poster Righe Home';

  @override
  String get perRowImageTypeSelection => 'Selezione Tipo Immagine per Riga';

  @override
  String get configureImageTypeForEachRow =>
      'Configura il tipo di immagine per ogni riga home abilitata';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Unisci Continua a Guardare e Prossimo';

  @override
  String get combineBothRows =>
      'Combina entrambe le righe in un\'unica sezione home';

  @override
  String get nextUpMaxDays => 'Giorni massimi in Prossimo';

  @override
  String get nextUpMaxDaysDescription =>
      'Per quanto tempo una serie resta in Prossimo dopo l\'ultima visione';

  @override
  String daysValue(int days) {
    return '$days giorni';
  }

  @override
  String get fullScreenRows => 'Righe Home Espanse';

  @override
  String get fullScreenRowsDescription =>
      'Limita le righe home a 1 per schermata';

  @override
  String get homeRowsPadding => 'Margine interno della riga Home';

  @override
  String get homeRowsPaddingDescription =>
      'Personalizza il margine interno tra le righe della Home';

  @override
  String get perRowImageType => 'Tipo Immagine per Riga';

  @override
  String get perRowSettings => 'Impostazioni per Riga';

  @override
  String get autoLogin => 'Accesso Automatico';

  @override
  String get lastUser => 'Ultimo Utente';

  @override
  String get currentUser => 'Utente Attuale';

  @override
  String get alwaysAuthenticate => 'Autentica Sempre';

  @override
  String get requirePasswordWithToken =>
      'Richiedi password anche con token salvato';

  @override
  String get confirmExit => 'Conferma Uscita';

  @override
  String get showConfirmationBeforeExiting => 'Mostra conferma prima di uscire';

  @override
  String get blockContentWithRatings =>
      'Blocca contenuti con le seguenti classificazioni:';

  @override
  String get noContentRatingsFound =>
      'Nessuna classificazione dei contenuti trovata su questo server.';

  @override
  String get couldNotLoadServerRatings =>
      'Impossibile caricare le classificazioni del server. Vengono mostrate solo le classificazioni salvate.';

  @override
  String get couldNotRefreshRatings =>
      'Impossibile aggiornare le classificazioni dal server. Vengono mostrate le classificazioni salvate.';

  @override
  String get enablePinCode => 'Abilita Codice PIN';

  @override
  String get requirePinToAccess =>
      'Richiedi un PIN per accedere al tuo account';

  @override
  String get changePin => 'Cambia PIN';

  @override
  String get setNewPinCode => 'Imposta un nuovo codice PIN';

  @override
  String get removePin => 'Rimuovi PIN';

  @override
  String get removePinProtection => 'Rimuovi protezione codice PIN';

  @override
  String get screensaver => 'Salvaschermo';

  @override
  String get inAppScreensaver => 'Screensaver in App';

  @override
  String get enableBuiltInScreensaver => 'Abilita lo screensaver integrato';

  @override
  String get mode => 'Modalità';

  @override
  String get libraryArt => 'Arte Libreria';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Orologio';

  @override
  String get timeout => 'Timeout';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Livello Oscuramento';

  @override
  String get maxAgeRating => 'Classificazione Età Massima';

  @override
  String get any => 'Qualsiasi';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Richiedi Classificazione Età';

  @override
  String get onlyShowRatedContent => 'Mostra solo contenuti classificati';

  @override
  String get showClock => 'Mostra Orologio';

  @override
  String get displayClockDuringScreensaver =>
      'Mostra l\'orologio durante lo screensaver';

  @override
  String get clockModeStatic => 'Statico';

  @override
  String get clockModeBouncing => 'Rimbalzante';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Critici)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Pubblico)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (Utenti)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Valutazione Comunità';

  @override
  String get ratings => 'Valutazioni';

  @override
  String get additionalRatings => 'Valutazioni Aggiuntive';

  @override
  String get showMdbListAndTmdbRatings => 'Mostra valutazioni MDBList e TMDB';

  @override
  String get ratingLabels => 'Etichette Valutazione';

  @override
  String get showLabelsNextToIcons =>
      'Mostra etichette accanto alle icone di valutazione';

  @override
  String get ratingBadges => 'Badge Valutazione';

  @override
  String get showDecorativeBadges =>
      'Mostra badge decorativi dietro le valutazioni';

  @override
  String get episodeRatings => 'Valutazioni Episodi';

  @override
  String get showRatingsOnEpisodes => 'Mostra valutazioni sui singoli episodi';

  @override
  String get ratingSources => 'Fonti Valutazione';

  @override
  String get ratingSourcesDescription =>
      'Abilita e riordina le fonti di valutazione mostrate nell\'app';

  @override
  String get pluginLabel => 'Plugin Moonbase';

  @override
  String get pluginDetected => 'Plugin Rilevato';

  @override
  String get pluginNotDetected => 'Plugin Non Rilevato';

  @override
  String get pluginDetectedDescription =>
      'Plugin server rilevato. La sincronizzazione è abilitata automaticamente la prima volta che il plugin viene trovato.';

  @override
  String get pluginNotDetectedDescription =>
      'Plugin server attualmente non rilevato. Le impostazioni locali utilizzano ancora i valori salvati o i predefiniti integrati.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersione: $version';
  }

  @override
  String get availableServices => 'Servizi Disponibili';

  @override
  String get serverPluginSync => 'Sincronizzazione Plugin Server';

  @override
  String get syncSettingsWithPlugin =>
      'Sincronizza impostazioni con il plugin server';

  @override
  String get whatSyncControls => 'Cosa controlla la sincronizzazione';

  @override
  String get syncControlsDescription =>
      'La sincronizzazione controlla solo se le impostazioni supportate dal plugin vengono inviate e ricevute dal server. La selezione del profilo e le azioni di sincronizzazione del profilo sono nelle impostazioni di Personalizzazione quando la sincronizzazione del plugin è abilitata.';

  @override
  String get recentRequests => 'Richieste Recenti';

  @override
  String get recentlyAdded => 'Aggiunti di Recente';

  @override
  String get trending => 'Di Tendenza';

  @override
  String get popularMovies => 'Film Popolari';

  @override
  String get movieGenres => 'Generi Film';

  @override
  String get upcomingMovies => 'Film in Arrivo';

  @override
  String get studios => 'Studi';

  @override
  String get popularSeries => 'Serie Popolari';

  @override
  String get seriesGenres => 'Generi Serie';

  @override
  String get upcomingSeries => 'Serie in Arrivo';

  @override
  String get networks => 'Reti';

  @override
  String get tags => 'Tag';

  @override
  String get genresAndTags => 'Generi e Tag';

  @override
  String get seerrDiscoveryRows => 'Scopri';

  @override
  String get yourWatchlist => 'La tua Watchlist';

  @override
  String get resetRowsToDefaults => 'Ripristina righe predefinite';

  @override
  String get enableSeerr => 'Abilita Scopri';

  @override
  String get showSeerrInNavigation =>
      'Mostra Scopri nella navigazione (va configurato sul server)';

  @override
  String get seerrUnavailable =>
      'Non disponibile perché Scopri è disabilitato sul server.';

  @override
  String get nsfwFilter => 'Filtro NSFW';

  @override
  String get hideAdultContent => 'Nascondi contenuti per adulti nei risultati';

  @override
  String get seerrNotificationsSection => 'Notifiche';

  @override
  String get seerrNotifyNewRequestsTitle => 'Notifiche nuove richieste';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Avvisami quando qualcuno invia una richiesta';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Aggiornamenti richieste';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Approvate, rifiutate e aggiunte alla tua libreria';

  @override
  String get seerrNotifyIssuesTitle => 'Aggiornamenti segnalazioni';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Nuove segnalazioni, risposte e risoluzioni';

  @override
  String get seerrNotifyNewMediaTitle => 'Nuovi contenuti aggiunti';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Qualsiasi novità aggiunta alla libreria';

  @override
  String loggedInAs(String username) {
    return 'Accesso effettuato come: $username';
  }

  @override
  String get discoverRows => 'Pagina Scopri';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Scegli le righe da mostrare nella pagina Scopri. Trascina per riordinare. Il tuo ordine ti segue sugli altri dispositivi.';

  @override
  String get discoverRowsDescription =>
      'Scegli le righe da mostrare nella pagina Scopri. Trascina per riordinare.';

  @override
  String get enabled => 'Attivato';

  @override
  String get hidden => 'Nascosto';

  @override
  String get aboutTitle => 'Informazioni';

  @override
  String versionValue(String version) {
    return 'Versione $version';
  }

  @override
  String get openSourceLicenses => 'Licenze Open Source';

  @override
  String get sourceCode => 'Codice Sorgente';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Controlla Aggiornamenti Ora';

  @override
  String get checksLatestDesktopRelease =>
      'Controlla l\'ultima versione desktop per questa piattaforma';

  @override
  String get youAreUpToDate => 'Sei aggiornato.';

  @override
  String get couldNotCheckForUpdates =>
      'Impossibile controllare gli aggiornamenti al momento.';

  @override
  String get noCompatibleUpdate =>
      'Nessun pacchetto di aggiornamento compatibile trovato per questa piattaforma.';

  @override
  String get updateChecksNotSupported =>
      'Il controllo aggiornamenti non è supportato su questa piattaforma.';

  @override
  String get updateNotificationsDisabled =>
      'Le notifiche di aggiornamento sono disabilitate.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Attendi prima di controllare di nuovo.';

  @override
  String get latestUpdateAlreadyShown =>
      'L\'ultimo aggiornamento è già stato mostrato.';

  @override
  String get updateAvailable => 'Aggiornamento disponibile.';

  @override
  String updateAvailableVersion(String version) {
    return 'Aggiornamento disponibile: v$version';
  }

  @override
  String get updateNotifications => 'Notifiche Aggiornamento';

  @override
  String get showWhenUpdatesAvailable =>
      'Mostra quando sono disponibili aggiornamenti';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Disponibile';
  }

  @override
  String get readReleaseNotes => 'Leggi le note di rilascio';

  @override
  String get downloadingUpdate => 'Download dell\'aggiornamento in corso…';

  @override
  String get updateDownloadFailed =>
      'Download dell\'aggiornamento non riuscito. Per favore riprova.';

  @override
  String get openReleasesPage => 'Apri la pagina delle versioni';

  @override
  String get navigation => 'Navigazione';

  @override
  String get watchedIndicatorsBackdrops => 'Indicatori visti, sfondi';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Colore focus, indicatori visti, sfondi';

  @override
  String get navbarStyleToolbarAppearance =>
      'Stile barra navigazione, pulsanti barra strumenti, aspetto';

  @override
  String get reorderToggleHomeRows =>
      'Riordina e attiva/disattiva sia le righe Home delle librerie che quelle basate su fonti esterne';

  @override
  String get featuredContentAppearance => 'Contenuti in evidenza, aspetto';

  @override
  String get posterSizeImageTypeFolderView =>
      'Dimensione poster, tipo immagine, visualizzazione cartelle';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB e fonti di valutazione';

  @override
  String get storageLimit => 'Limite Archiviazione';

  @override
  String get noLimit => 'Nessun limite';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Limite cache immagini';

  @override
  String get clearImageCache => 'Svuota cache immagini';

  @override
  String get imageCacheCleared => 'Cache immagini svuotata';

  @override
  String get clear => 'Cancella';

  @override
  String get browse => 'Sfoglia';

  @override
  String get seerr => 'Scopri';

  @override
  String get noResults => 'Nessun risultato';

  @override
  String get seerrAvailableStatus => 'Disponibile';

  @override
  String get seerrRequestedStatus => 'Richiesto';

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
    return 'Scaricamento · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importazione';

  @override
  String itemsCount(int count) {
    return '$count Elementi';
  }

  @override
  String get seerrSettings => 'Impostazioni Scopri';

  @override
  String get requestMore => 'Richiedi Altro';

  @override
  String get requestMore4k => 'Richiedi Altro in 4K';

  @override
  String get request => 'Richiedi';

  @override
  String get request4k => 'Richiedi 4K';

  @override
  String get requested4k => '4K Richiesto';

  @override
  String get cancelRequest => 'Annulla Richiesta';

  @override
  String get cancelRequest4k => 'Annulla Richiesta 4K';

  @override
  String get playInMoonfin => 'Riproduci in Moon TV';

  @override
  String requestedByName(String name) {
    return 'Richiesto da $name';
  }

  @override
  String get manageRequests => 'Gestisci Richieste';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'Nella Watchlist';

  @override
  String get approve => 'Approva';

  @override
  String get declineAction => 'Rifiuta';

  @override
  String get similar => 'Simili';

  @override
  String get recommendations => 'Raccomandazioni';

  @override
  String cancelRequestForTitle(String title) {
    return 'Annullare la richiesta per \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Annullare $count richieste per \"$title\"?';
  }

  @override
  String get keep => 'Mantieni';

  @override
  String get itemNotFoundInLibrary =>
      'Elemento non trovato nella tua libreria Moon TV';

  @override
  String get errorSearchingLibrary => 'Errore nella ricerca della libreria';

  @override
  String budgetAmount(String amount) {
    return 'Budget: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Incassi: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Richiedi $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Richiedi $type in 4K';
  }

  @override
  String get submitRequest => 'Invia Richiesta';

  @override
  String get allSeasons => 'Tutte le Stagioni';

  @override
  String get seerrSeriesContinuing =>
      'Serie in corso · Le stagioni future potranno essere richieste';

  @override
  String get advancedOptions => 'Opzioni Avanzate';

  @override
  String get noServiceServersConfigured =>
      'Nessun server di servizio configurato';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Profilo Qualità';

  @override
  String get rootFolder => 'Cartella Principale';

  @override
  String get showMore => 'Mostra Altro';

  @override
  String get appearances => 'Filmografia';

  @override
  String get crewSection => 'Troupe';

  @override
  String ageValue(int age) {
    return '$age anni';
  }

  @override
  String get noRequests => 'Nessuna richiesta';

  @override
  String get pendingStatus => 'In attesa';

  @override
  String get declinedStatus => 'Rifiutato';

  @override
  String get partiallyAvailable => 'Parzialmente Disponibile';

  @override
  String get downloadingStatus => 'In download';

  @override
  String get approvedStatus => 'Approvato';

  @override
  String get notRequestedStatus => 'Non richiesto';

  @override
  String get blocklistedStatus => 'Bloccato';

  @override
  String get deletedStatus => 'Eliminato';

  @override
  String get failedStatus => 'Non riuscita';

  @override
  String get processingStatus => 'In elaborazione';

  @override
  String modifiedByName(String name) {
    return 'Modificato da $name';
  }

  @override
  String get completedStatus => 'Completata';

  @override
  String get requestErrorDuplicate => 'Questo titolo è già stato richiesto';

  @override
  String get requestErrorQuota => 'Limite di richieste raggiunto';

  @override
  String get requestErrorBlocklisted => 'Questo titolo è nella lista bloccati';

  @override
  String get requestErrorNoSeasons => 'Nessuna stagione rimasta da richiedere';

  @override
  String get requestErrorPermission =>
      'Non hai il permesso di effettuare questa richiesta';

  @override
  String get seerrRequestsTitle => 'Richieste';

  @override
  String get seerrIssuesTitle => 'Segnalazioni';

  @override
  String get sortNewest => 'Più recenti';

  @override
  String get sortLastModified => 'Ultima modifica';

  @override
  String get noIssues => 'Nessuna segnalazione';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining di $limit richieste di film rimanenti';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining di $limit richieste di stagioni rimanenti';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Parte di $name';
  }

  @override
  String get viewCollection => 'Vedi Collezione';

  @override
  String get requestCollection => 'Richiedi Collezione';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total film · $available disponibili';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Richiedi $count film';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Richiesta $current di $total…';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Richiesti $count film';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Richiesti $ok di $total film';
  }

  @override
  String get collectionAllRequested =>
      'Tutti i film sono già disponibili o richiesti';

  @override
  String get reportIssue => 'Segnala Problema';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get whatsWrong => 'Qual è il problema?';

  @override
  String get allEpisodes => 'Tutti gli Episodi';

  @override
  String get episode => 'Episodio';

  @override
  String get openStatus => 'Aperta';

  @override
  String get resolvedStatus => 'Risolta';

  @override
  String get resolveAction => 'Risolvi';

  @override
  String get reopenAction => 'Riapri';

  @override
  String reportedByName(String name) {
    return 'Segnalato da $name';
  }

  @override
  String commentsCount(int count) {
    return '$count commenti';
  }

  @override
  String get addComment => 'Aggiungi un commento';

  @override
  String get deleteIssueConfirm => 'Eliminare questa segnalazione?';

  @override
  String get submitReport => 'Invia Segnalazione';

  @override
  String get tmdbScore => 'Punteggio TMDB';

  @override
  String get releaseDateLabel => 'Data di rilascio';

  @override
  String get firstAirDateLabel => 'Prima data in onda';

  @override
  String get revenueLabel => 'Incassi';

  @override
  String get runtimeLabel => 'Durata';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get originalLanguageLabel => 'Lingua originale';

  @override
  String get seasonsLabel => 'Stagioni';

  @override
  String get episodesLabel => 'Episodi';

  @override
  String get access => 'Accesso';

  @override
  String get add => 'Aggiungi';

  @override
  String get address => 'Indirizzo';

  @override
  String get analytics => 'Analisi';

  @override
  String get catalog => 'Catalogo';

  @override
  String get content => 'Contenuto';

  @override
  String get copy => 'Copia';

  @override
  String get create => 'Crea';

  @override
  String get disable => 'Disabilita';

  @override
  String get done => 'Fatto';

  @override
  String get edit => 'Modifica';

  @override
  String get encoding => 'Codifica';

  @override
  String get error => 'Errore';

  @override
  String get forward => 'Avanti';

  @override
  String get general => 'Generale';

  @override
  String get go => 'Vai';

  @override
  String get install => 'Installa';

  @override
  String get installed => 'Installato';

  @override
  String get interval => 'Intervallo';

  @override
  String get name => 'Nome';

  @override
  String get networking => 'Rete';

  @override
  String get next => 'Successivo';

  @override
  String get path => 'Percorso';

  @override
  String get paused => 'In pausa';

  @override
  String get permissions => 'Permessi';

  @override
  String get play => 'Riproduci';

  @override
  String get pause => 'Pausa';

  @override
  String get processing => 'Elaborazione';

  @override
  String get profile => 'Profilo';

  @override
  String get provider => 'Fornitore';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get remote => 'Remoto';

  @override
  String get rename => 'Rinomina';

  @override
  String get revoke => 'Revoca';

  @override
  String get role => 'Ruolo';

  @override
  String get root => 'Radice';

  @override
  String get run => 'Esegui';

  @override
  String get search => 'Cerca';

  @override
  String get select => 'Seleziona';

  @override
  String get send => 'Invia';

  @override
  String get sessions => 'Sessioni';

  @override
  String get set => 'Imposta';

  @override
  String get status => 'Stato';

  @override
  String get stop => 'Interrompi';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Ora';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Disinstalla';

  @override
  String get up => 'Su';

  @override
  String get update => 'Aggiorna';

  @override
  String get upload => 'Carica';

  @override
  String get unmute => 'Riattiva Audio';

  @override
  String get mute => 'Silenzia';

  @override
  String get branding => 'Marchio';

  @override
  String get adminDrawerDashboard => 'Pannello di controllo';

  @override
  String get adminDrawerAnalytics => 'Analisi';

  @override
  String get adminDrawerSettings => 'Impostazioni';

  @override
  String get adminDrawerBranding => 'Marchio';

  @override
  String get adminDrawerUsers => 'Utenti';

  @override
  String get adminDrawerLibraries => 'Librerie';

  @override
  String get adminDrawerDisplay => 'Visualizzazione';

  @override
  String get adminDrawerMetadata => 'Metadati';

  @override
  String get adminDrawerNfo => 'Impostazioni NFO';

  @override
  String get adminDrawerTranscoding => 'Transcodifica';

  @override
  String get adminDrawerResume => 'Riprendi';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Dispositivi';

  @override
  String get adminDrawerActivity => 'Attività';

  @override
  String get adminDrawerNetworking => 'Rete';

  @override
  String get adminDrawerApiKeys => 'Chiavi API';

  @override
  String get adminDrawerBackups => 'Backup';

  @override
  String get adminDrawerLogs => 'Log';

  @override
  String get adminDrawerScheduledTasks => 'Attività Pianificate';

  @override
  String get adminDrawerPlugins => 'Plugin';

  @override
  String get adminDrawerRepositories => 'Repository';

  @override
  String get adminDrawerLiveTv => 'TV Live';

  @override
  String get adminExitTooltip => 'Esci dall\'Amministrazione';

  @override
  String get adminDashboardLoadFailed => 'Impossibile caricare la dashboard';

  @override
  String get adminMediaOverview => 'Panoramica Media';

  @override
  String get adminMediaTotalsError =>
      'Impossibile caricare i totali media del server.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Una panoramica rapida su quanti contenuti ci sono su questo server.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Aggiornamenti plugin disponibili: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Plugin che richiedono il riavvio: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Attività pianificate non riuscite: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Voci recenti di avviso/errore: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribuzione Media';

  @override
  String get analyticsVideoCodecs => 'Codec Video';

  @override
  String get analyticsAudioCodecs => 'Codec Audio';

  @override
  String get analyticsContainers => 'Contenitori';

  @override
  String get analyticsTopGenres => 'Generi Principali';

  @override
  String get analyticsReleaseYears => 'Anni di Uscita';

  @override
  String get analyticsContentRatings => 'Classificazioni Contenuti';

  @override
  String get analyticsRuntimeBuckets => 'Fasce Durata';

  @override
  String get analyticsFileFormats => 'Formati File';

  @override
  String get analyticsNoData => 'Nessun Dato Disponibile.';

  @override
  String get adminServerInfo => 'Info Server';

  @override
  String get adminRestartPending => 'Riavvio in Attesa';

  @override
  String get adminServerPaths => 'Percorsi Server';

  @override
  String get adminServerActions => 'Azioni Server';

  @override
  String get adminRestartServer => 'Riavvia Server';

  @override
  String get adminShutdownServer => 'Spegni Server';

  @override
  String get adminScanLibraries => 'Scansiona Librerie';

  @override
  String get adminLibraryScanStarted => 'Scansione libreria avviata';

  @override
  String errorGeneric(String error) {
    return 'Errore: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Riavvio server in corso';

  @override
  String get adminServerRebootMessage =>
      'Riavvio server in corso, riavvia Moon TV';

  @override
  String get adminActiveSessions => 'Sessioni Attive';

  @override
  String get adminSessionsLoadFailed => 'Impossibile caricare le sessioni';

  @override
  String get adminNoActiveSessions => 'Nessuna sessione attiva';

  @override
  String get adminRecentActivity => 'Attività Recente';

  @override
  String get adminNoRecentActivity => 'Nessuna attività recente';

  @override
  String adminCommandFailed(String error) {
    return 'Comando non riuscito: $error';
  }

  @override
  String get adminSendMessage => 'Invia Messaggio';

  @override
  String get adminMessageTextHint => 'Testo del messaggio';

  @override
  String get adminSetVolume => 'Imposta Volume';

  @override
  String get sessionPrev => 'Precedente';

  @override
  String get sessionRewind => 'Riavvolgi';

  @override
  String get sessionForward => 'Avanti veloce';

  @override
  String get sessionNext => 'Successivo';

  @override
  String get sessionVolumeDown => 'Vol –';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'In Riproduzione';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Azioni';

  @override
  String get videoCodec => 'Codec Video';

  @override
  String get audioCodec => 'Codec Audio';

  @override
  String get hwAccel => 'Accel. HW';

  @override
  String get completion => 'Completamento';

  @override
  String get direct => 'Diretto';

  @override
  String get adminDisconnect => 'Disconnetti';

  @override
  String get failedToLoad => 'Impossibile caricare';

  @override
  String get adminClearDates => 'Cancella date';

  @override
  String get adminActivitySeverityAll => 'Tutte le gravità';

  @override
  String get adminActivityDateRange => 'Intervallo di date';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Impossibile caricare il registro attività: $error';
  }

  @override
  String get adminNoActivityEntries => 'Nessuna voce di attività';

  @override
  String get adminEditDeviceName => 'Modifica Nome Dispositivo';

  @override
  String get adminCustomName => 'Nome Personalizzato';

  @override
  String get adminDeviceNameUpdated => 'Nome dispositivo aggiornato';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Impossibile aggiornare il dispositivo: $error';
  }

  @override
  String get adminDeleteDevice => 'Elimina Dispositivo';

  @override
  String get adminDeviceDeleted => 'Dispositivo eliminato';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Impossibile eliminare il dispositivo: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Rimuovere il dispositivo \'$name\'? L\'utente dovrà accedere di nuovo su questo dispositivo.';
  }

  @override
  String get adminDeleteAllDevices => 'Elimina tutti i dispositivi';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Rimuovere $count dispositivi? Gli utenti interessati dovranno accedere di nuovo. Il tuo dispositivo attuale non è interessato.';
  }

  @override
  String get adminDevicesDeletedAll => 'Dispositivi rimossi';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Alcuni dispositivi rimossi; $count non è stato possibile rimuoverli.';
  }

  @override
  String get adminDevicesLoadFailed => 'Impossibile caricare i dispositivi';

  @override
  String get adminSearchDevices => 'Cerca dispositivi';

  @override
  String get adminThisDevice => 'Questo Dispositivo';

  @override
  String get adminEditName => 'Modifica Nome';

  @override
  String get adminLibrariesLoadFailed => 'Impossibile caricare le librerie';

  @override
  String get adminNoLibraries => 'Nessuna libreria configurata';

  @override
  String get adminScanAllLibraries => 'Scansiona Tutte le Librerie';

  @override
  String get adminAddLibrary => 'Aggiungi Libreria';

  @override
  String adminScanFailed(String error) {
    return 'Impossibile avviare la scansione: $error';
  }

  @override
  String get adminRenameLibrary => 'Rinomina Libreria';

  @override
  String get adminNewName => 'Nuovo nome';

  @override
  String adminLibraryRenamed(String name) {
    return 'Libreria rinominata in \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Impossibile rinominare: $error';
  }

  @override
  String get adminDeleteLibrary => 'Elimina Libreria';

  @override
  String adminLibraryDeleted(String name) {
    return 'Libreria \"$name\" eliminata';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Impossibile eliminare la libreria: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Impossibile aggiungere il percorso: $error';
  }

  @override
  String get adminRemovePath => 'Rimuovi Percorso';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Rimuovere \"$path\" da questa libreria?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Impossibile rimuovere il percorso: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Opzioni libreria salvate';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Impossibile salvare le opzioni: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Impossibile caricare la libreria';

  @override
  String get adminNoMediaPaths => 'Nessun percorso media configurato';

  @override
  String get adminAddPath => 'Aggiungi Percorso';

  @override
  String get adminBrowseFilesystem => 'Sfoglia il filesystem del server:';

  @override
  String get adminSaveOptions => 'Salva Opzioni';

  @override
  String get adminPreferredMetadataLanguage => 'Lingua metadati preferita';

  @override
  String get adminMetadataLanguageHint => 'es. it, en, de';

  @override
  String get adminMetadataCountryCode => 'Codice paese metadati';

  @override
  String get adminMetadataCountryHint => 'es. IT, US, DE';

  @override
  String get adminLibraryTabPaths => 'Percorsi';

  @override
  String get adminLibraryTabOptions => 'Opzioni';

  @override
  String get adminLibraryTabDownloaders => 'Downloader';

  @override
  String get adminLibMetadataSavers => 'Salvataggio metadati';

  @override
  String get adminLibSubtitleDownloaders => 'Downloader sottotitoli';

  @override
  String get adminLibLyricDownloaders => 'Downloader testi';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Downloader metadati: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Fonti immagini: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Questo server non espone downloader per questo tipo di libreria.';

  @override
  String get adminLibrarySectionGeneral => 'Generale';

  @override
  String get adminLibrarySectionMetadata => 'Metadati';

  @override
  String get adminLibrarySectionEmbedded => 'Info Incorporate';

  @override
  String get adminLibrarySectionSubtitles => 'Sottotitoli';

  @override
  String get adminLibrarySectionImages => 'Immagini';

  @override
  String get adminLibrarySectionSeries => 'Serie';

  @override
  String get adminLibrarySectionMusic => 'Musica';

  @override
  String get adminLibrarySectionMovies => 'Film';

  @override
  String get adminLibRealtimeMonitor =>
      'Abilita il monitoraggio in tempo reale';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Rileva le modifiche ai file e le elabora automaticamente.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Tratta gli archivi come file multimediali';

  @override
  String get adminLibEnablePhotos => 'Mostra le foto';

  @override
  String get adminLibSaveLocalMetadata =>
      'Salva le immagini nelle cartelle dei media';

  @override
  String get adminLibRefreshInterval => 'Aggiornamento automatico dei metadati';

  @override
  String get adminLibRefreshNever => 'Mai';

  @override
  String get adminLibDefault => 'Predefinito';

  @override
  String get adminLibDisplayTitle => 'Visualizzazione';

  @override
  String get adminLibDisplaySection => 'Visualizzazione libreria';

  @override
  String get adminLibFolderView =>
      'Mostra una vista cartelle per le cartelle multimediali semplici';

  @override
  String get adminLibSpecialsInSeasons =>
      'Mostra gli speciali nelle stagioni in cui sono andati in onda';

  @override
  String get adminLibGroupMovies => 'Raggruppa i film in collezioni';

  @override
  String get adminLibGroupShows => 'Raggruppa le serie in collezioni';

  @override
  String get adminLibExternalSuggestions =>
      'Mostra contenuti esterni nei suggerimenti';

  @override
  String get adminLibDateAddedSection => 'Comportamento data di aggiunta';

  @override
  String get adminLibDateAddedLabel => 'Usa la data di aggiunta da';

  @override
  String get adminLibDateAddedImport => 'Data di scansione nella libreria';

  @override
  String get adminLibDateAddedFile => 'Data di creazione del file';

  @override
  String get adminLibMetadataTitle => 'Metadati e Immagini';

  @override
  String get adminLibMetadataLangSection => 'Lingua preferita dei metadati';

  @override
  String get adminLibChaptersSection => 'Capitoli';

  @override
  String get adminLibDummyChapterDuration =>
      'Durata capitoli fittizi (secondi)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Durata dei capitoli generati per i media che non ne hanno. Imposta 0 per disabilitare.';

  @override
  String get adminLibChapterImageResolution => 'Risoluzione immagini capitoli';

  @override
  String get adminLibNfoTitle => 'Impostazioni NFO';

  @override
  String get adminLibNfoHelp =>
      'I metadati NFO sono compatibili con Kodi e client simili. Le impostazioni si applicano a tutte le librerie che salvano metadati NFO.';

  @override
  String get adminLibKodiUser =>
      'Utente per cui memorizzare i dati di visione nei file NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Salva i percorsi delle immagini nei file NFO';

  @override
  String get adminLibPathSubstitution =>
      'Abilita la sostituzione dei percorsi per le immagini NFO';

  @override
  String get adminLibExtraThumbs =>
      'Copia le immagini extrafanart in una cartella extrathumbs';

  @override
  String get adminLibNone => 'Nessuno';

  @override
  String adminLibRefreshDays(int days) {
    return '$days giorni';
  }

  @override
  String get adminLibEmbeddedTitles => 'Usa i titoli incorporati';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Usa i titoli incorporati per gli extra';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Usa le informazioni episodio incorporate';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Consenti i sottotitoli incorporati';

  @override
  String get adminLibEmbeddedAllowAll => 'Consenti tutti';

  @override
  String get adminLibEmbeddedAllowText => 'Solo testo';

  @override
  String get adminLibEmbeddedAllowImage => 'Solo immagine';

  @override
  String get adminLibEmbeddedAllowNone => 'Nessuno';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Salta il download se sono presenti sottotitoli incorporati';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Salta il download se la traccia audio corrisponde alla lingua di download';

  @override
  String get adminLibRequirePerfectMatch =>
      'Richiedi una corrispondenza perfetta dei sottotitoli';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Salva i sottotitoli nelle cartelle dei media';

  @override
  String get adminLibChapterImageExtraction =>
      'Estrai le immagini dei capitoli';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Estrai le immagini dei capitoli durante la scansione della libreria';

  @override
  String get adminLibTrickplayExtraction =>
      'Abilita l\'estrazione delle immagini trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Estrai le immagini trickplay durante la scansione della libreria';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Salva le immagini trickplay nelle cartelle dei media';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Unisci automaticamente le serie distribuite su più cartelle';

  @override
  String get adminLibSeasonZeroName => 'Nome visualizzato della stagione zero';

  @override
  String get adminLibLufsScan =>
      'Abilita la scansione LUFS per la normalizzazione audio';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Preferisci il tag artists non standard';

  @override
  String get adminLibAutoAddToCollection =>
      'Aggiungi automaticamente i film alle collezioni';

  @override
  String get adminLibraryNameRequired =>
      'Il nome della libreria è obbligatorio';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Impossibile creare la libreria: $error';
  }

  @override
  String get adminLibraryName => 'Nome Libreria';

  @override
  String get adminSelectedPaths => 'Percorsi Selezionati:';

  @override
  String get adminNoPathsAdded =>
      'Nessun percorso aggiunto (possono essere aggiunti in seguito)';

  @override
  String get adminCreateLibrary => 'Crea Libreria';

  @override
  String get paths => 'Percorsi:';

  @override
  String get adminDisableUser => 'Disabilita Utente';

  @override
  String get adminEnableUser => 'Abilita Utente';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Disabilitare $name? Non potrà più accedere.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Abilitare $name? Potrà accedere di nuovo.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Utente \"$name\" disabilitato';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Utente \"$name\" abilitato';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Impossibile aggiornare la policy utente: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Impossibile caricare gli utenti';

  @override
  String get adminSearchUsers => 'Cerca utenti';

  @override
  String get adminEditUser => 'Modifica Utente';

  @override
  String get adminAddUser => 'Aggiungi Utente';

  @override
  String adminUserCreateFailed(String error) {
    return 'Impossibile creare l\'utente: $error';
  }

  @override
  String get adminCreateUser => 'Crea Utente';

  @override
  String get adminPasswordOptional => 'Password (opzionale)';

  @override
  String get adminUsernameRequired => 'Il nome utente non può essere vuoto';

  @override
  String get adminNoProfileChanges => 'Nessuna modifica al profilo da salvare';

  @override
  String get adminProfileSaved => 'Profilo salvato';

  @override
  String adminSaveFailed(String error) {
    return 'Impossibile salvare: $error';
  }

  @override
  String get adminPermissionsSaved => 'Permessi salvati';

  @override
  String get adminPasswordsMismatch => 'Le password non corrispondono';

  @override
  String adminFailed(String error) {
    return 'Non riuscito: $error';
  }

  @override
  String get adminUserLoadFailed => 'Impossibile caricare l\'utente';

  @override
  String get adminBackToUsers => 'Torna agli Utenti';

  @override
  String get adminSaveProfile => 'Salva Profilo';

  @override
  String get adminDeleteUser => 'Elimina Utente';

  @override
  String get admin => 'Amministrazione';

  @override
  String get adminFullAccessWarning =>
      'Gli amministratori hanno accesso completo al server. Concedi con cautela.';

  @override
  String get administrator => 'Amministratore';

  @override
  String get adminHiddenUser => 'Utente nascosto';

  @override
  String get disabled => 'Disattivato';

  @override
  String get adminAllowMediaPlayback => 'Consenti riproduzione media';

  @override
  String get adminAllowAudioTranscoding => 'Consenti transcodifica audio';

  @override
  String get adminAllowVideoTranscoding => 'Consenti transcodifica video';

  @override
  String get adminAllowRemuxing => 'Consenti remuxing';

  @override
  String get adminForceRemoteTranscoding =>
      'Forza transcodifica sorgente remota';

  @override
  String get adminAllowContentDeletion => 'Consenti eliminazione contenuti';

  @override
  String get adminAllowContentDownloading => 'Consenti download contenuti';

  @override
  String get adminAllowPublicSharing => 'Consenti condivisione pubblica';

  @override
  String get adminAllowRemoteControl =>
      'Consenti controllo remoto di altri utenti';

  @override
  String get adminAllowSharedDeviceControl =>
      'Consenti controllo dispositivo condiviso';

  @override
  String get adminAllowRemoteAccess => 'Consenti accesso remoto';

  @override
  String get adminRemoteBitrateLimit => 'Limite bitrate client remoto (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Lascia vuoto per nessun limite';

  @override
  String get adminMaxActiveSessions => 'Sessioni attive massime';

  @override
  String get adminAllowLiveTvAccess => 'Consenti accesso TV Live';

  @override
  String get adminAllowLiveTvManagement => 'Consenti gestione TV Live';

  @override
  String get adminAllowCollectionManagement => 'Consenti gestione collezioni';

  @override
  String get adminAllowSubtitleManagement => 'Consenti gestione sottotitoli';

  @override
  String get adminAllowLyricManagement => 'Consenti gestione testi';

  @override
  String get adminSavePermissions => 'Salva Permessi';

  @override
  String get adminEnableAllLibraryAccess =>
      'Abilita accesso a tutte le librerie';

  @override
  String get adminSaveAccess => 'Salva Accesso';

  @override
  String get adminChangePassword => 'Cambia Password';

  @override
  String get adminNewPassword => 'Nuova Password';

  @override
  String get adminConfirmPassword => 'Conferma Password';

  @override
  String get adminSetPassword => 'Imposta Password';

  @override
  String get adminResetPassword => 'Reimposta Password';

  @override
  String get adminPasswordReset => 'Reimpostazione della password';

  @override
  String get adminPasswordUpdated => 'Password aggiornata';

  @override
  String get adminUserSettings => 'Impostazioni utente';

  @override
  String get adminLibraryAccess => 'Accesso alla biblioteca';

  @override
  String get adminDeviceAndChannelAccess =>
      'Accesso al dispositivo e al canale';

  @override
  String get adminEnableAllDevices =>
      'Abilita l\'accesso a tutti i dispositivi';

  @override
  String get adminEnableAllChannels => 'Abilita l\'accesso a tutti i canali';

  @override
  String get adminParentalControl => 'Controllo Parentale';

  @override
  String get adminMaxParentalRating =>
      'Classificazione parentale massima consentita';

  @override
  String get adminMaxParentalRatingHint =>
      'I contenuti con una classificazione superiore saranno nascosti a questo utente.';

  @override
  String get adminParentalRatingNone => 'Nessuna';

  @override
  String get adminBlockUnratedItems =>
      'Blocca gli elementi senza classificazione o con classificazione non riconosciuta';

  @override
  String get adminUnratedBook => 'Libri';

  @override
  String get adminUnratedChannelContent => 'Canali';

  @override
  String get adminUnratedLiveTvChannel => 'TV Live';

  @override
  String get adminUnratedMovie => 'Film';

  @override
  String get adminUnratedMusic => 'Musica';

  @override
  String get adminUnratedTrailer => 'Trailer';

  @override
  String get adminUnratedSeries => 'Serie';

  @override
  String get adminAccessSchedules => 'Orari di Accesso';

  @override
  String get adminAccessSchedulesHint =>
      'Consenti l\'accesso solo durante gli orari pianificati qui sotto. Se non è impostato alcun orario, l\'accesso è consentito tutto il giorno.';

  @override
  String get adminAddSchedule => 'Aggiungi Orario';

  @override
  String get adminScheduleDay => 'Giorno';

  @override
  String get adminScheduleStart => 'Inizio';

  @override
  String get adminScheduleEnd => 'Fine';

  @override
  String get adminDayEveryday => 'Ogni giorno';

  @override
  String get adminDayWeekday => 'Giorni feriali';

  @override
  String get adminDayWeekend => 'Fine settimana';

  @override
  String get adminDaySunday => 'Domenica';

  @override
  String get adminDayMonday => 'Lunedì';

  @override
  String get adminDayTuesday => 'Martedì';

  @override
  String get adminDayWednesday => 'Mercoledì';

  @override
  String get adminDayThursday => 'Giovedì';

  @override
  String get adminDayFriday => 'Venerdì';

  @override
  String get adminDaySaturday => 'Sabato';

  @override
  String get adminAllowedTags => 'Tag consentiti';

  @override
  String get adminAllowedTagsHint =>
      'Vengono mostrati solo i contenuti con questi tag. Lascia vuoto per consentire tutto.';

  @override
  String get adminBlockedTags => 'Tag bloccati';

  @override
  String get adminBlockedTagsHint =>
      'I contenuti con questi tag sono nascosti a questo utente.';

  @override
  String get adminAddTag => 'Aggiungi tag';

  @override
  String get adminEnabledDevices => 'Dispositivi abilitati';

  @override
  String get adminEnabledChannels => 'Canali abilitati';

  @override
  String get adminAuthProvider => 'Provider di autenticazione';

  @override
  String get adminPasswordResetProvider =>
      'Provider di reimpostazione password';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Numero massimo di tentativi di accesso falliti prima del blocco';

  @override
  String get adminLoginAttemptsHint =>
      'Imposta 0 per il valore predefinito, o -1 per disabilitare il blocco.';

  @override
  String get adminSyncPlayAccess => 'Accesso SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Consenti di creare gruppi e di unirsi';

  @override
  String get adminSyncPlayJoin => 'Consenti di unirsi ai gruppi';

  @override
  String get adminSyncPlayNone => 'Nessun accesso';

  @override
  String get adminContentDeletionFolders =>
      'Consenti l\'eliminazione dei contenuti da';

  @override
  String get adminResetPasswordWarning =>
      'Ciò rimuoverà la password. L\'utente potrà accedere senza password.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Il server ha restituito HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Sei sicuro di voler eliminare $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Utente \"$name\" eliminato';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Impossibile eliminare l\'utente: $error';
  }

  @override
  String get adminCreateApiKey => 'Crea Chiave API';

  @override
  String get adminAppName => 'Nome app';

  @override
  String get adminApiKeyCreated => 'Chiave API Creata';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Chiave creata con successo. Il server non ha restituito il token. Controlla le chiavi API del server.';

  @override
  String get adminKeyCopied => 'Chiave copiata negli appunti';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Impossibile creare la chiave: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Token chiave mancante nella risposta del server';

  @override
  String get adminRevokeApiKey => 'Revoca Chiave API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Revocare la chiave per $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Chiave API revocata';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Impossibile revocare la chiave: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Impossibile caricare le chiavi API';

  @override
  String get adminApiKeysTitle => 'Chiavi API';

  @override
  String get adminCreateKey => 'Crea Chiave';

  @override
  String get adminNoApiKeys => 'Nessuna chiave API trovata';

  @override
  String get adminUnknownApp => 'Applicazione sconosciuta';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nCreato: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Crea Backup';

  @override
  String get adminBackupInclude => 'Scegli cosa includere nel backup.';

  @override
  String get adminBackupDatabase => 'Database';

  @override
  String get adminBackupDatabaseAlways => 'Sempre incluso';

  @override
  String get adminBackupMetadata => 'Metadati';

  @override
  String get adminBackupSubtitles => 'Sottotitoli';

  @override
  String get adminBackupTrickplay => 'Immagini trickplay';

  @override
  String get adminCreatingBackup => 'Creazione backup…';

  @override
  String get adminBackupCreated => 'Backup creato con successo';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Impossibile creare il backup: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Percorso backup mancante nella risposta del server';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesto: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Impossibile caricare il manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Conferma Ripristino';

  @override
  String get adminRestoringBackup => 'Ripristino backup…';

  @override
  String adminRestoreFailed(String error) {
    return 'Impossibile ripristinare il backup: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Impossibile caricare i backup';

  @override
  String get adminCreateBackup => 'Crea Backup';

  @override
  String get adminNoBackups => 'Nessun backup trovato';

  @override
  String get adminViewDetails => 'Visualizza Dettagli';

  @override
  String get restore => 'Ripristina';

  @override
  String get adminLogsLoadFailed => 'Impossibile caricare i log del server';

  @override
  String get adminNoLogFiles => 'Nessun file di log trovato';

  @override
  String get adminLogCopied => 'Log copiato negli appunti';

  @override
  String get adminSaveLogFile => 'Salva file log';

  @override
  String adminSavedTo(String path) {
    return 'Salvato in $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Impossibile salvare il file: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Impossibile caricare $fileName';
  }

  @override
  String get adminSearchInLog => 'Cerca nel log';

  @override
  String get adminNoMatchingLines => 'Nessuna riga corrispondente';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Impossibile caricare le attività: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nessuna attività pianificata trovata';

  @override
  String get adminNoTasksMatchFilter =>
      'Nessuna attività corrisponde al filtro attuale';

  @override
  String adminTaskStartFailed(String error) {
    return 'Impossibile avviare l\'attività: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Impossibile fermare l\'attività: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Impossibile caricare l\'attività: $error';
  }

  @override
  String get adminRunNow => 'Esegui Ora';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Impossibile rimuovere il trigger: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Impossibile aggiungere il trigger: $error';
  }

  @override
  String get adminLastExecution => 'Ultima Esecuzione';

  @override
  String get adminTriggers => 'Trigger';

  @override
  String get adminAddTrigger => 'Aggiungi Trigger';

  @override
  String get adminNoTriggers => 'Nessun trigger configurato';

  @override
  String get adminTriggerType => 'Tipo Trigger';

  @override
  String get adminTimeLimit => 'Limite di tempo (opzionale)';

  @override
  String get adminNoLimit => 'Nessun limite';

  @override
  String adminHours(String hours) {
    return '$hours ora/e';
  }

  @override
  String get adminDayOfWeek => 'Giorno della settimana';

  @override
  String get adminSearchPlugins => 'Cerca plugin…';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Impossibile attivare/disattivare il plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'Disinstalla Plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Sei sicuro di voler disinstallare \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Impossibile disinstallare il plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Impossibile installare il pacchetto: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Impossibile installare l\'aggiornamento: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Impossibile caricare i plugin: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Nessun plugin corrisponde alla ricerca';

  @override
  String get adminNoPluginsInstalled => 'Nessun plugin installato';

  @override
  String adminInstallUpdate(String version) {
    return 'Installa aggiornamento (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Impossibile caricare il catalogo: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Nessun pacchetto corrisponde alla ricerca';

  @override
  String get adminNoPackagesAvailable => 'Nessun pacchetto disponibile';

  @override
  String get adminExperimentalIntegration => 'Integrazione Sperimentale';

  @override
  String get adminExperimentalWarning =>
      'L\'integrazione delle impostazioni dei plugin è ancora sperimentale. Alcune pagine di impostazioni potrebbero non essere visualizzate correttamente.';

  @override
  String get continueAction => 'Continua';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" verrà rimosso dopo il riavvio del server';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Impossibile disinstallare: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Aggiornamento di \"$name\" alla v$version…';
  }

  @override
  String get adminMissingAuthToken =>
      'Impossibile aprire le impostazioni: token di autenticazione mancante.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Impossibile caricare il plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin non trovato';

  @override
  String adminPluginVersion(String version) {
    return 'Versione $version';
  }

  @override
  String get adminEnablePlugin => 'Abilita Plugin';

  @override
  String get adminPluginSettingsPage => 'Pagina impostazioni plugin';

  @override
  String get adminRevisionHistory => 'Cronologia Revisioni';

  @override
  String get adminNoChangelog => 'Nessun changelog disponibile.';

  @override
  String get adminRemoveRepository => 'Rimuovi Repository';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Sei sicuro di voler rimuovere \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Impossibile salvare i repository: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Impossibile caricare i repository: $error';
  }

  @override
  String get adminRepositoryNameHint => 'es. Jellyfin Stabile';

  @override
  String get adminRepositoryUrl => 'URL Repository';

  @override
  String get adminAddEntry => 'Aggiungi voce';

  @override
  String get adminInvalidUrl => 'URL non valido';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Impossibile caricare le impostazioni del plugin: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Impossibile aprire $uri';
  }

  @override
  String get adminOpenInBrowser => 'Apri nel Browser';

  @override
  String get adminOpenExternally => 'Apri esternamente';

  @override
  String get adminGeneralSettings => 'Impostazioni Generali';

  @override
  String get adminServerName => 'Nome server';

  @override
  String get adminPreferredMetadataCountry => 'Paese metadati preferito';

  @override
  String get adminCachePath => 'Percorso cache';

  @override
  String get adminMetadataPath => 'Percorso metadati';

  @override
  String get adminLibraryScanConcurrency => 'Concorrenza scansione libreria';

  @override
  String get adminParallelImageEncodingLimit =>
      'Limite codifica immagini parallela';

  @override
  String get adminSlowResponseThreshold => 'Soglia risposta lenta (ms)';

  @override
  String get adminBrandingSaved => 'Impostazioni branding salvate';

  @override
  String get adminBrandingLoadFailed =>
      'Impossibile caricare le impostazioni di branding';

  @override
  String get adminLoginDisclaimer => 'Disclaimer accesso';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML visualizzato sotto il modulo di accesso';

  @override
  String get adminCustomCss => 'CSS Personalizzato';

  @override
  String get adminCustomCssHint =>
      'CSS personalizzato applicato all\'interfaccia web';

  @override
  String get adminEnableSplashScreen => 'Abilita schermata di avvio';

  @override
  String get adminStreamingSaved => 'Impostazioni streaming salvate';

  @override
  String get adminStreamingLoadFailed =>
      'Impossibile caricare le impostazioni di streaming';

  @override
  String get adminStreamingDescription =>
      'Imposta limiti globali di bitrate streaming per connessioni remote.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Limite bitrate client remoto (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Lascia vuoto o 0 per illimitato';

  @override
  String get adminPlaybackSaved => 'Impostazioni riproduzione salvate';

  @override
  String get adminPlaybackLoadFailed =>
      'Impossibile caricare le impostazioni di riproduzione';

  @override
  String get adminPlaybackTranscoding => 'Riproduzione / Transcodifica';

  @override
  String get adminHardwareAcceleration => 'Accelerazione hardware';

  @override
  String get adminVaapiDevice => 'Dispositivo VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Abilita codifica hardware';

  @override
  String get adminEnableHardwareDecoding => 'Abilita decodifica hardware per:';

  @override
  String get adminEncodingThreads => 'Thread di codifica';

  @override
  String get adminAutomatic => '0 = automatico';

  @override
  String get adminTranscodingTempPath => 'Percorso temporaneo transcodifica';

  @override
  String get adminEnableFallbackFont => 'Abilita font di riserva';

  @override
  String get adminFallbackFontPath => 'Percorso font di riserva';

  @override
  String get adminAllowSegmentDeletion => 'Consenti eliminazione segmenti';

  @override
  String get adminSegmentKeepSeconds => 'Mantenimento segmenti (secondi)';

  @override
  String get adminThrottleBuffering => 'Limitazione buffering';

  @override
  String get adminTrickplaySaved => 'Impostazioni trickplay salvate';

  @override
  String get adminTrickplayLoadFailed =>
      'Impossibile caricare le impostazioni trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Abilita accelerazione hardware';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Abilita estrazione solo fotogrammi chiave';

  @override
  String get adminKeyFrameSubtitle => 'Più veloce ma meno preciso';

  @override
  String get adminScanBehavior => 'Comportamento scansione';

  @override
  String get adminProcessPriority => 'Priorità processo';

  @override
  String get adminImageSettings => 'Impostazioni Immagine';

  @override
  String get adminIntervalMs => 'Intervallo (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Frequenza di cattura dei fotogrammi';

  @override
  String get adminWidthResolutions => 'Risoluzioni larghezza';

  @override
  String get adminTileWidth => 'Larghezza tile';

  @override
  String get adminTileHeight => 'Altezza tile';

  @override
  String get adminQualitySubtitle =>
      'Valori più bassi = qualità migliore, file più grandi';

  @override
  String get adminProcessThreads => 'Thread di processo';

  @override
  String get adminResumeSaved => 'Impostazioni ripresa salvate';

  @override
  String get adminResumeLoadFailed =>
      'Impossibile caricare le impostazioni di ripresa';

  @override
  String get adminResumeDescription =>
      'Configura quando i contenuti devono essere contrassegnati come parzialmente riprodotti o completamente riprodotti.';

  @override
  String get adminMinResumePercentage => 'Percentuale minima di ripresa';

  @override
  String get adminMinResumeSubtitle =>
      'I contenuti devono essere riprodotti oltre questa percentuale per salvare i progressi';

  @override
  String get adminMaxResumePercentage => 'Percentuale massima di ripresa';

  @override
  String get adminMaxResumeSubtitle =>
      'I contenuti sono considerati completamente riprodotti dopo questa percentuale';

  @override
  String get adminMinResumeDuration => 'Durata minima di ripresa (secondi)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Gli elementi più brevi di questo non sono riprendibili';

  @override
  String get audiobooks => 'Audiolibri';

  @override
  String get adminMinAudiobookResume => 'Percentuale minima ripresa audiolibri';

  @override
  String get adminMaxAudiobookResume =>
      'Percentuale massima ripresa audiolibri';

  @override
  String get adminNetworkingSaved =>
      'Impostazioni di rete salvate. Potrebbe essere necessario un riavvio del server.';

  @override
  String get adminNetworkingLoadFailed =>
      'Impossibile caricare le impostazioni di rete';

  @override
  String get adminNetworkingWarning =>
      'Le modifiche alle impostazioni di rete potrebbero richiedere un riavvio del server.';

  @override
  String get adminEnableRemoteAccess => 'Abilita accesso remoto';

  @override
  String get ports => 'Porte';

  @override
  String get adminHttpPort => 'Porta HTTP';

  @override
  String get adminHttpsPort => 'Porta HTTPS';

  @override
  String get adminPublicHttpsPort => 'Porta HTTPS pubblica';

  @override
  String get adminBaseUrl => 'URL Base';

  @override
  String get adminBaseUrlHint => 'es. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Abilita HTTPS';

  @override
  String get adminLocalNetwork => 'Rete Locale';

  @override
  String get adminLocalNetworkAddresses => 'Indirizzi rete locale';

  @override
  String get adminKnownProxies => 'Proxy conosciuti';

  @override
  String get adminRemoteIpFilter => 'Filtro IP Remoto';

  @override
  String get adminRemoteIpFilterEntries => 'Filtro IP remoto';

  @override
  String get adminCertificatePath => 'Percorso certificato';

  @override
  String get whitelist => 'Lista bianca';

  @override
  String get blacklist => 'Lista nera';

  @override
  String get notSet => 'Non impostato';

  @override
  String get adminMetadataSaved => 'Metadati salvati';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Impossibile caricare i metadati: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Impossibile salvare i metadati: $error';
  }

  @override
  String get adminRefreshMetadata => 'Aggiorna Metadati';

  @override
  String get recursive => 'Ricorsivo';

  @override
  String get adminReplaceAllMetadata => 'Sostituisci tutti i metadati';

  @override
  String get adminReplaceAllImages => 'Sostituisci tutte le immagini';

  @override
  String get adminMetadataRefreshRequested =>
      'Aggiornamento metadati richiesto';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Impossibile aggiornare i metadati: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nessuna corrispondenza remota trovata';

  @override
  String get adminRemoteResults => 'Risultati Remoti';

  @override
  String get adminRemoteMetadataApplied => 'Metadati remoti applicati';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Ricerca remota non riuscita: $error';
  }

  @override
  String get adminUpdateContentType => 'Aggiorna Tipo Contenuto';

  @override
  String get adminContentType => 'Tipo contenuto';

  @override
  String get adminContentTypeUpdated => 'Tipo contenuto aggiornato';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Impossibile aggiornare il tipo di contenuto: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Impossibile caricare l\'editor metadati';

  @override
  String get adminNoPeopleEntries => 'Nessuna voce persone';

  @override
  String get adminNoExternalIds => 'Nessun ID esterno disponibile';

  @override
  String adminImageUpdated(String imageType) {
    return 'Immagine $imageType aggiornata';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Impossibile scaricare l\'immagine: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Formato immagine non supportato';

  @override
  String get adminImageReadFailed =>
      'Impossibile leggere l\'immagine selezionata';

  @override
  String adminImageUploaded(String imageType) {
    return 'Immagine $imageType caricata';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Impossibile caricare l\'immagine: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Elimina immagine $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Immagine $imageType eliminata';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Impossibile eliminare l\'immagine: $error';
  }

  @override
  String get adminAllProviders => 'Tutti i provider';

  @override
  String get adminNoRemoteImages => 'Nessuna immagine remota trovata';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Rilevamento tuner non riuscito: $error';
  }

  @override
  String get adminAddTuner => 'Aggiungi Tuner';

  @override
  String get adminEditTuner => 'Modifica Tuner';

  @override
  String get adminTunerTypeM3u => 'Tuner M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'File o URL';

  @override
  String get adminTunerIpAddress => 'Indirizzo IP del tuner';

  @override
  String get adminTunerFriendlyName => 'Nome descrittivo';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Limite di connessioni simultanee';

  @override
  String get adminTunerCountHelp =>
      'Il numero massimo di stream consentiti contemporaneamente dal tuner. Imposta 0 per illimitati.';

  @override
  String get adminTunerFallbackBitrate =>
      'Bitrate massimo di streaming di riserva';

  @override
  String get adminTunerImportFavoritesOnly => 'Importa solo i canali preferiti';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Consenti la transcodifica hardware';

  @override
  String get adminTunerAllowFmp4 =>
      'Consenti il contenitore di transcodifica fMP4';

  @override
  String get adminTunerAllowStreamSharing =>
      'Consenti la condivisione dello stream';

  @override
  String get adminTunerEnableStreamLooping => 'Abilita il looping dello stream';

  @override
  String get adminTunerIgnoreDts => 'Ignora DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Leggi l\'input al frame rate nativo';

  @override
  String get adminEditProvider => 'Modifica Provider';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'File o URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefisso film';

  @override
  String get adminXmltvMovieCategories => 'Categorie film';

  @override
  String get adminXmltvCategoriesHelp =>
      'Separa più categorie con una barra verticale.';

  @override
  String get adminXmltvKidsCategories => 'Categorie per bambini';

  @override
  String get adminXmltvNewsCategories => 'Categorie notizie';

  @override
  String get adminXmltvSportsCategories => 'Categorie sport';

  @override
  String get adminSdUsername => 'Nome utente';

  @override
  String get adminSdPassword => 'Password';

  @override
  String get adminSdCountry => 'Paese';

  @override
  String get adminSdCountrySelect => 'Seleziona un paese';

  @override
  String get adminSdPostalCode => 'Codice postale';

  @override
  String get adminSdGetListings => 'Ottieni palinsesti';

  @override
  String get adminSdListings => 'Palinsesti';

  @override
  String get adminEnableAllTuners => 'Abilita tutti i tuner';

  @override
  String get adminTunerType => 'Tipo Tuner';

  @override
  String get adminTunerAdded => 'Tuner aggiunto';

  @override
  String adminTunerAddFailed(String error) {
    return 'Impossibile aggiungere il tuner: $error';
  }

  @override
  String get adminAddGuideProvider => 'Aggiungi Provider Guida';

  @override
  String get adminProviderType => 'Tipo Provider';

  @override
  String get adminProviderAdded => 'Provider aggiunto';

  @override
  String adminProviderAddFailed(String error) {
    return 'Impossibile aggiungere il provider: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Impossibile rimuovere il tuner: $error';
  }

  @override
  String get adminTunerResetRequested => 'Reset tuner richiesto';

  @override
  String adminTunerResetFailed(String error) {
    return 'Impossibile reimpostare il tuner: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Questo tipo di tuner non supporta il reset.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Impossibile rimuovere il provider: $error';
  }

  @override
  String get adminRecordingSettings => 'Impostazioni Registrazione';

  @override
  String get adminPrePadding => 'Pre-padding (minuti)';

  @override
  String get adminPostPadding => 'Post-padding (minuti)';

  @override
  String get adminRecordingPath => 'Percorso registrazione';

  @override
  String get adminSeriesRecordingPath => 'Percorso registrazione serie';

  @override
  String get adminMovieRecordingPath => 'Percorso registrazione film';

  @override
  String get adminGuideDays => 'Giorni di dati della guida';

  @override
  String get adminGuideDaysAuto => 'Automatico';

  @override
  String adminGuideDaysValue(int days) {
    return '$days giorni';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Percorso applicazione di post-elaborazione';

  @override
  String get adminRecordingPostProcessorArgs => 'Argomenti del post-processore';

  @override
  String get adminSaveRecordingNfo =>
      'Salva i metadati NFO delle registrazioni';

  @override
  String get adminSaveRecordingImages =>
      'Salva le immagini delle registrazioni';

  @override
  String get adminLiveTvSectionTiming => 'Tempistiche';

  @override
  String get adminLiveTvSectionPaths => 'Percorsi di registrazione';

  @override
  String get adminLiveTvSectionPostProcessing => 'Post-elaborazione';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Dati della guida: $value';
  }

  @override
  String get adminRecordingSettingsSaved =>
      'Impostazioni registrazione salvate';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Impossibile salvare le impostazioni: $error';
  }

  @override
  String get adminSetChannelMappings => 'Imposta Mappature Canali';

  @override
  String get adminMappingJson => 'JSON Mappatura';

  @override
  String get adminMappingJsonHint => 'Esempio: mappature del payload JSON';

  @override
  String get adminChannelMappingsUpdated => 'Mappature canali aggiornate';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Impossibile aggiornare le mappature: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Impossibile caricare l\'amministrazione TV Live';

  @override
  String get adminTunerDevices => 'Dispositivi Tuner';

  @override
  String get adminNoTunerHosts => 'Nessun host tuner configurato';

  @override
  String get adminGuideProviders => 'Provider Guida';

  @override
  String get adminRefreshGuideData => 'Aggiorna Dati Guida';

  @override
  String get adminGuideRefreshStarted =>
      'Aggiornamento dei dati della guida avviato';

  @override
  String get adminGuideRefreshUnavailable =>
      'L\'attività di aggiornamento della guida non è disponibile su questo server.';

  @override
  String get adminAddProvider => 'Aggiungi Provider';

  @override
  String get adminNoListingProviders =>
      'Nessun provider di elenchi configurato';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Percorso registrazione: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Percorso serie: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Margine iniziale: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Margine finale: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Scoperta Tuner';

  @override
  String get adminChannelMappings => 'Mappature Canali';

  @override
  String get adminNoDiscoveredTuners => 'Nessun tuner scoperto ancora';

  @override
  String get adminSettingsSaved => 'Impostazioni salvate';

  @override
  String get adminBackupsNotAvailable =>
      'I backup non sono disponibili in questa build del server.';

  @override
  String get adminRestoreWarning1 =>
      'Il ripristino sostituirà TUTTI i dati attuali del server con i dati del backup.';

  @override
  String get adminRestoreWarning2 =>
      'Le impostazioni del server, gli utenti e i dati delle librerie attuali verranno sovrascritti.';

  @override
  String get adminRestoreWarning3 =>
      'Il server si riavvierà dopo il ripristino.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Ripristinare ora il backup $name?';
  }

  @override
  String get adminRestoreRequested =>
      'Ripristino richiesto. Il riavvio del server potrebbe disconnettere questa sessione.';

  @override
  String get adminBackupsTitle => 'Backup';

  @override
  String get adminUnknownDate => 'Data sconosciuta';

  @override
  String get adminUnnamedBackup => 'Backup Senza Nome';

  @override
  String get adminLiveTvNotAvailable =>
      'L\'amministrazione TV Live non è disponibile in questa build del server.';

  @override
  String get adminLiveTvTitle => 'Amministrazione TV Live';

  @override
  String get adminApply => 'Applica';

  @override
  String get adminNotSet => 'Non impostato';

  @override
  String get adminReset => 'Ripristina';

  @override
  String get adminLogsTitle => 'Log del Server';

  @override
  String get adminLogsNewestFirst => 'Più Recenti';

  @override
  String get adminLogsOldestFirst => 'Più Vecchi';

  @override
  String get adminLogsJustNow => 'Proprio ora';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes min fa';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours h fa';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days g fa';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Impossibile caricare $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count corrispondenze';
  }

  @override
  String get adminLogViewerNoMatches => 'Nessuna riga corrispondente';

  @override
  String get adminMetadataEditorTitle => 'Editor Metadati';

  @override
  String get adminMetadataIdentify => 'Identifica';

  @override
  String get adminMetadataType => 'Tipo';

  @override
  String get adminMetadataDetails => 'Dettagli';

  @override
  String get adminMetadataExternalIds => 'ID Esterni';

  @override
  String get adminMetadataImages => 'Immagini';

  @override
  String get adminMetadataFieldTitle => 'Titolo';

  @override
  String get adminMetadataFieldSortTitle => 'Titolo ordinamento';

  @override
  String get adminMetadataFieldOriginalTitle => 'Titolo originale';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Data prima visione (AAAA-MM-GG)';

  @override
  String get adminMetadataFieldEndDate => 'Data fine (AAAA-MM-GG)';

  @override
  String get adminMetadataFieldProductionYear => 'Anno di produzione';

  @override
  String get adminMetadataFieldOfficialRating => 'Classificazione ufficiale';

  @override
  String get adminMetadataFieldCommunityRating => 'Valutazione comunità';

  @override
  String get adminMetadataFieldCriticRating => 'Valutazione critica';

  @override
  String get adminMetadataFieldCustomRating => 'Classificazione personalizzata';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Panoramica';

  @override
  String get adminMetadataFieldDisplayOrder => 'Ordine di visualizzazione';

  @override
  String get adminMetadataDisplayOrderAired => 'Trasmesso';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Data di trasmissione originale';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Assoluto';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitale';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Arco narrativo';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produzione';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternativo';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regionale';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD alternativo';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Data modifica';

  @override
  String get adminMetadataDisplayOrderSortName => 'Nome ordinamento';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Data di uscita';

  @override
  String get adminMetadataSettings => 'Impostazioni Metadati';

  @override
  String get adminMetadataDownloadLanguage => 'Lingua di download preferita';

  @override
  String get adminMetadataCountryRegion => 'Paese/Regione';

  @override
  String get adminMetadataInheritHelp =>
      'Lascia su Predefinito per ereditare l\'impostazione da un elemento superiore, o dal valore predefinito del server.';

  @override
  String get adminMetadataField3DFormat => 'Formato 3D';

  @override
  String get adminMetadataPersonKindUnknown => 'Sconosciuto';

  @override
  String get adminMetadataPersonKindActor => 'Attore';

  @override
  String get adminMetadataPersonKindDirector => 'Regista';

  @override
  String get adminMetadataPersonKindComposer => 'Compositore';

  @override
  String get adminMetadataPersonKindWriter => 'Sceneggiatore';

  @override
  String get adminMetadataPersonKindGuestStar => 'Guest star';

  @override
  String get adminMetadataPersonKindProducer => 'Produttore';

  @override
  String get adminMetadataPersonKindConductor => 'Direttore d\'orchestra';

  @override
  String get adminMetadataPersonKindLyricist => 'Paroliere';

  @override
  String get adminMetadataPersonKindArranger => 'Arrangiatore';

  @override
  String get adminMetadataPersonKindEngineer => 'Fonico';

  @override
  String get adminMetadataPersonKindMixer => 'Mixer';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixer';

  @override
  String get adminMetadataPersonKindCreator => 'Creatore';

  @override
  String get adminMetadataPersonKindArtist => 'Artista';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Artista dell\'album';

  @override
  String get adminMetadataPersonKindAuthor => 'Autore';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustratore';

  @override
  String get adminMetadataPersonKindPenciller => 'Disegnatore';

  @override
  String get adminMetadataPersonKindInker => 'Inchiostratore';

  @override
  String get adminMetadataPersonKindColorist => 'Colorista';

  @override
  String get adminMetadataPersonKindLetterer => 'Letterista';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Autore copertina';

  @override
  String get adminMetadataPersonKindEditor => 'Redattore';

  @override
  String get adminMetadataPersonKindTranslator => 'Traduttore';

  @override
  String get adminMetadataPersonKindNarrator => 'Narratore';

  @override
  String get adminMetadataAirDays => 'Giorni di trasmissione';

  @override
  String get adminMetadataLockItem =>
      'Blocca questo elemento per impedire future modifiche ai metadati';

  @override
  String get adminMetadataEnabledFields => 'Campi Abilitati';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Deseleziona un campo per bloccarlo e impedire la modifica dei suoi dati.';

  @override
  String get adminMetadataLockFieldName => 'Nome';

  @override
  String get adminMetadataLockFieldOverview => 'Panoramica';

  @override
  String get adminMetadataLockFieldGenres => 'Generi';

  @override
  String get adminMetadataLockFieldOfficialRating =>
      'Classificazione ufficiale';

  @override
  String get adminMetadataLockFieldCast => 'Persone';

  @override
  String get adminMetadataLockFieldProductionLocations =>
      'Luoghi di produzione';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Luogo di nascita';

  @override
  String get adminMetadataLockFieldRuntime => 'Durata';

  @override
  String get adminMetadataLockFieldStudios => 'Studi';

  @override
  String get adminMetadataLockFieldTags => 'Tag';

  @override
  String get adminMetadataGenres => 'Generi';

  @override
  String get adminMetadataTags => 'Tag';

  @override
  String get adminMetadataStudios => 'Studi';

  @override
  String get adminMetadataPeople => 'Persone';

  @override
  String get adminMetadataAddGenre => 'Aggiungi genere';

  @override
  String get adminMetadataAddTag => 'Aggiungi tag';

  @override
  String get adminMetadataAddStudio => 'Aggiungi studio';

  @override
  String get adminMetadataAddPerson => 'Aggiungi Persona';

  @override
  String get adminMetadataEditPerson => 'Modifica Persona';

  @override
  String get adminMetadataRole => 'Ruolo';

  @override
  String get adminMetadataImagePrimary => 'Principale';

  @override
  String get adminMetadataImageBackdrop => 'Sfondo';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Stendardo';

  @override
  String get adminMetadataImageThumb => 'Miniatura';

  @override
  String get adminMetadataRecursive => 'Ricorsivo';

  @override
  String get adminMetadataProvider => 'Fornitore';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Immagine $imageType aggiornata';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Immagine $imageType caricata';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Immagine $imageType eliminata';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Impossibile scaricare l\'immagine: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Impossibile leggere l\'immagine selezionata';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Impossibile caricare l\'immagine: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Elimina immagine $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Questo rimuoverà l\'immagine corrente dall\'elemento.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Impossibile eliminare l\'immagine: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Scegli immagine $imageType';
  }

  @override
  String get adminMetadataUpload => 'Carica';

  @override
  String get adminMetadataUpdate => 'Aggiorna';

  @override
  String get adminMetadataRemoteImage => 'Immagine remota';

  @override
  String get adminPluginsInstalled => 'Installati';

  @override
  String get adminPluginsCatalog => 'Catalogo';

  @override
  String get adminPluginsActive => 'Attivi';

  @override
  String get adminPluginsRestart => 'Riavvio';

  @override
  String get adminPluginsRestartRequired => 'Riavvio richiesto';

  @override
  String get adminPluginsNoSearchResults =>
      'Nessun plugin corrisponde alla ricerca';

  @override
  String get adminPluginsNoneInstalled => 'Nessun plugin installato';

  @override
  String get adminPluginsNoneActive => 'Nessun plugin attivo';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Nessun plugin richiede un riavvio del server';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Aggiornamento disponibile: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Aggiornamento disponibile';

  @override
  String get adminPluginsPendingRemoval =>
      'Rimozione in attesa dopo il riavvio';

  @override
  String get adminPluginsChangesPending => 'Modifiche in attesa di riavvio';

  @override
  String get adminPluginsEnable => 'Abilita';

  @override
  String get adminPluginsDisable => 'Disabilita';

  @override
  String get adminPluginsInstallUpdate => 'Installa aggiornamento';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Installa aggiornamento (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Nessun pacchetto corrisponde alla ricerca';

  @override
  String get adminPluginsCatalogEmpty => 'Nessun pacchetto disponibile';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" è in fase di installazione…';
  }

  @override
  String get adminPluginDetailExperimental => 'Integrazione Sperimentale';

  @override
  String get adminPluginDetailExperimentalContent =>
      'L\'integrazione delle impostazioni dei plugin è ancora sperimentale. Alcuni campi o layout potrebbero non essere visualizzati correttamente.';

  @override
  String get adminPluginDetailToggle404 =>
      'Impossibile attivare/disattivare il plugin. Il server non ha trovato questa versione del plugin. Prova ad aggiornare i plugin, poi riprova.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Impossibile attivare/disattivare il plugin. Controlla i log del server per i dettagli.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Impostazioni $name';
  }

  @override
  String get adminPluginDetailDetails => 'Dettagli';

  @override
  String get adminPluginDetailDeveloper => 'Sviluppatore';

  @override
  String get adminPluginDetailRepository => 'Repository';

  @override
  String get adminPluginDetailBundled => 'Incluso';

  @override
  String get adminPluginDetailEnablePlugin => 'Abilita Plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'È necessario un riavvio del server per rendere effettive le modifiche.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Questo plugin verrà rimosso dopo il riavvio del server.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Questo plugin ha avuto un malfunzionamento e potrebbe non funzionare correttamente.';

  @override
  String get adminPluginDetailNotSupported =>
      'Questo plugin non è supportato dalla versione corrente del server.';

  @override
  String get adminPluginDetailSuperseded =>
      'Questo plugin è stato sostituito da una versione più recente.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Impossibile caricare i repository: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Rimuovi Repository';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Sei sicuro di voler rimuovere \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Rimuovi';

  @override
  String adminReposSaveFailed(String error) {
    return 'Impossibile salvare i repository: $error';
  }

  @override
  String get adminReposEmpty => 'Nessun repository configurato';

  @override
  String get adminReposEmptySubtitle =>
      'Aggiungi un repository per sfogliare i plugin disponibili';

  @override
  String get adminReposUnnamed => '(senza nome)';

  @override
  String get adminReposEditTitle => 'Modifica Repository';

  @override
  String get adminReposAddTitle => 'Aggiungi Repository';

  @override
  String get adminReposUrl => 'URL Repository';

  @override
  String get adminReposNameHint => 'es. Jellyfin Stabile';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL non valido';

  @override
  String get adminGeneralSettingsTitle => 'Impostazioni Generali';

  @override
  String get adminGeneralMetadataLanguage => 'Lingua metadati preferita';

  @override
  String get adminGeneralMetadataLanguageHint => 'es. it, en, de';

  @override
  String get adminGeneralMetadataCountry => 'Paese metadati preferito';

  @override
  String get adminGeneralMetadataCountryHint => 'es. IT, US, DE';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Concorrenza scansione libreria';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Limite codifica immagini parallela';

  @override
  String get adminUnknownError => 'Errore sconosciuto';

  @override
  String get adminBrowse => 'Sfoglia';

  @override
  String get adminCloseBrowser => 'Chiudi browser';

  @override
  String get adminNetworkingTitle => 'Rete';

  @override
  String get adminNetworkingRestartWarning =>
      'Le modifiche alle impostazioni di rete potrebbero richiedere un riavvio del server.';

  @override
  String get adminNetworkingRemoteAccess => 'Abilita accesso remoto';

  @override
  String get adminNetworkingPorts => 'Porte';

  @override
  String get adminNetworkingHttpPort => 'Porta HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Porta HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Abilita HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Rete Locale';

  @override
  String get adminNetworkingLocalAddresses => 'Indirizzi rete locale';

  @override
  String get adminNetworkingAddressHint => 'es. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Proxy conosciuti';

  @override
  String get adminNetworkingProxyHint => 'es. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Lista bianca';

  @override
  String get adminNetworkingBlacklist => 'Lista nera';

  @override
  String get adminNetworkingAddEntry => 'Aggiungi voce';

  @override
  String get adminBrandingTitle => 'Marchio';

  @override
  String get adminBrandingLoginDisclaimer => 'Disclaimer accesso';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML visualizzato sotto il modulo di accesso';

  @override
  String get adminBrandingCustomCss => 'CSS Personalizzato';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS personalizzato applicato all\'interfaccia web';

  @override
  String get adminBrandingEnableSplash => 'Abilita schermata di avvio';

  @override
  String get adminBrandingSplashUpload => 'Carica immagine';

  @override
  String get adminBrandingSplashUploaded => 'Splashscreen aggiornata';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Impossibile caricare la splashscreen';

  @override
  String get adminBrandingSplashDeleted => 'Splashscreen rimossa';

  @override
  String get adminBrandingNoSplash => 'Nessuna splashscreen personalizzata';

  @override
  String get adminPlaybackHwAccel => 'Accelerazione Hardware';

  @override
  String get adminPlaybackHwAccelLabel => 'Accelerazione hardware';

  @override
  String get adminPlaybackEnableHwEncoding => 'Abilita codifica hardware';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Abilita decodifica hardware per:';

  @override
  String get adminPlaybackQsvDevice => 'Dispositivo QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Abilita il decoder NVDEC avanzato';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Preferisci il decoder hardware nativo di sistema';

  @override
  String get adminPlaybackColorDepth =>
      'Profondità colore della decodifica hardware';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Decodifica HEVC a 10 bit';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Decodifica VP9 a 10 bit';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Decodifica HEVC RExt a 8/10 bit';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Decodifica HEVC RExt a 12 bit';

  @override
  String get adminPlaybackHwEncodingSection => 'Codifica hardware';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Consenti la codifica HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Consenti la codifica AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Abilita il codificatore Intel H.264 a basso consumo';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Abilita il codificatore Intel HEVC a basso consumo';

  @override
  String get adminPlaybackToneMapping => 'Tone Mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Abilita il tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Abilita il tone mapping VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Abilita il tone mapping VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritmo di tone mapping';

  @override
  String get adminPlaybackTonemappingMode => 'Modalità di tone mapping';

  @override
  String get adminPlaybackTonemappingRange => 'Intervallo di tone mapping';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturazione del tone mapping';

  @override
  String get adminPlaybackTonemappingPeak => 'Picco del tone mapping';

  @override
  String get adminPlaybackTonemappingParam => 'Parametro del tone mapping';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Luminosità del tone mapping VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Contrasto del tone mapping VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Preset e Qualità';

  @override
  String get adminPlaybackEncoderPreset => 'Preset del codificatore';

  @override
  String get adminPlaybackH264Crf => 'CRF di codifica H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF di codifica H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metodo di deinterlacciamento';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Raddoppia il frame rate durante il deinterlacciamento';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Abilita la codifica audio VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Guadagno del downmix audio';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritmo di downmix stereo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Dimensione massima della coda di muxing';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Codifica';

  @override
  String get adminPlaybackEncodingThreads => 'Thread di codifica';

  @override
  String get adminPlaybackFallbackFont => 'Abilita font di riserva';

  @override
  String get adminPlaybackFallbackFontPath => 'Percorso font di riserva';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audiolibri';

  @override
  String get adminResumeMinAudiobookPct =>
      'Percentuale minima ripresa audiolibri';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Percentuale massima ripresa audiolibri';

  @override
  String get adminStreamingBitrateLimit =>
      'Limite bitrate client remoto (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Lascia vuoto o 0 per illimitato';

  @override
  String get adminTrickplayHwAccel => 'Abilita accelerazione hardware';

  @override
  String get adminTrickplayHwEncoding => 'Abilita codifica hardware';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Abilita estrazione solo fotogrammi chiave';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Più veloce ma meno preciso';

  @override
  String get adminTrickplayNonBlocking => 'Non bloccante';

  @override
  String get adminTrickplayBlocking => 'Bloccante';

  @override
  String get adminTrickplayPriorityHigh => 'Alta';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Sopra il Normale';

  @override
  String get adminTrickplayPriorityNormal => 'Normale';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Sotto il Normale';

  @override
  String get adminTrickplayPriorityIdle => 'Inattivo';

  @override
  String get adminTrickplayImageSettings => 'Impostazioni Immagine';

  @override
  String get adminTrickplayInterval => 'Intervallo (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Frequenza di cattura dei fotogrammi';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Larghezze in pixel separate da virgola (es. 320)';

  @override
  String get adminTrickplayQuality => 'Qualità';

  @override
  String get adminTrickplayQScale => 'Scala qualità';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Valori più bassi = qualità migliore, file più grandi';

  @override
  String get adminTrickplayJpegQuality => 'Qualità JPEG';

  @override
  String get adminTrickplayProcessing => 'Elaborazione';

  @override
  String get adminTasksEmpty => 'Nessuna attività pianificata trovata';

  @override
  String get adminTasksNoFilterMatch =>
      'Nessuna attività corrisponde al filtro attuale';

  @override
  String get adminTaskCancelling => 'Annullamento…';

  @override
  String get adminTaskRunning => 'In esecuzione…';

  @override
  String get adminTaskNeverRun => 'Mai eseguita';

  @override
  String get adminTaskStop => 'Interrompi';

  @override
  String get adminRunningTasks => 'Attività in Esecuzione';

  @override
  String get adminTaskRun => 'Esegui';

  @override
  String get adminTaskDetailLastExecution => 'Ultima Esecuzione';

  @override
  String get adminTaskDetailStarted => 'Iniziata';

  @override
  String get adminTaskDetailEnded => 'Terminata';

  @override
  String get adminTaskDetailDuration => 'Durata';

  @override
  String get adminTaskDetailErrorLabel => 'Errore:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Ogni giorno alle $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Ogni $day alle $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Ogni $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'All\'avvio dell\'applicazione';

  @override
  String get adminTaskTriggerTypeDaily => 'Giornaliero';

  @override
  String get adminTaskTriggerTypeWeekly => 'Settimanale';

  @override
  String get adminTaskTriggerTypeInterval => 'A intervalli';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervallo';

  @override
  String get adminTaskTriggerEveryHour => 'Ogni ora';

  @override
  String get adminTaskTriggerEvery6Hours => 'Ogni 6 ore';

  @override
  String get adminTaskTriggerEvery12Hours => 'Ogni 12 ore';

  @override
  String get adminTaskTriggerEvery24Hours => 'Ogni 24 ore';

  @override
  String get adminTaskTriggerEvery2Days => 'Ogni 2 giorni';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ore',
      one: '1 ora',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Orario';

  @override
  String get adminTaskTriggerNoLimit => 'Nessun limite';

  @override
  String get adminActivityJustNow => 'Proprio ora';

  @override
  String get adminActivityLastHour => 'Ultima ora';

  @override
  String get adminActivityToday => 'Oggi';

  @override
  String get adminActivityYesterday => 'Ieri';

  @override
  String get adminActivityOlder => 'Più vecchie';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days g fa';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours h fa';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes min fa';
  }

  @override
  String get adminActivityNow => 'ora';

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
    return '$days g';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Configura la generazione di immagini trickplay per le miniature di anteprima durante lo scorrimento.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Porta HTTPS pubblica';

  @override
  String get adminNetworkingBaseUrl => 'URL Base';

  @override
  String get adminNetworkingBaseUrlHint => 'es. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Porta HTTP pubblica';

  @override
  String get adminNetworkingRequireHttps => 'Richiedi HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Reindirizza tutte le richieste remote a HTTPS. Non ha effetto se il server non ha un certificato valido.';

  @override
  String get adminNetworkingCertPassword => 'Password del certificato';

  @override
  String get adminNetworkingIpSettings => 'Impostazioni IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Abilita IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Abilita IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Abilita la mappatura automatica delle porte';

  @override
  String get adminNetworkingLocalSubnets => 'Reti LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Elenco di indirizzi IP o subnet CIDR, separati da virgole o a capo, da considerare come rete locale.';

  @override
  String get adminNetworkingPublishedUris => 'URI del server pubblicati';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Associa una subnet o un indirizzo a un URL pubblicato, es. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Percorso certificato';

  @override
  String get adminNetworkingRemoteIpFilter => 'Filtro IP Remoto';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filtro IP remoto';

  @override
  String get adminPlaybackVaapiDevice => 'Dispositivo VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = automatico';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Percorso temporaneo transcodifica';

  @override
  String get adminPlaybackSegmentDeletion => 'Consenti eliminazione segmenti';

  @override
  String get adminPlaybackSegmentKeep => 'Mantenimento segmenti (secondi)';

  @override
  String get adminPlaybackThrottleBuffering => 'Limitazione buffering';

  @override
  String get adminPlaybackThrottleDelay => 'Ritardo di throttling (secondi)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Consenti l\'estrazione dei sottotitoli al volo';

  @override
  String get adminResumeMinPct => 'Percentuale minima di ripresa';

  @override
  String get adminResumeMinPctSubtitle =>
      'I contenuti devono essere riprodotti oltre questa percentuale per salvare i progressi';

  @override
  String get adminResumeMaxPct => 'Percentuale massima di ripresa';

  @override
  String get adminResumeMaxPctSubtitle =>
      'I contenuti sono considerati completamente riprodotti dopo questa percentuale';

  @override
  String get adminResumeMinDuration => 'Durata minima di ripresa (secondi)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Gli elementi più brevi di questo non sono riprendibili';

  @override
  String get adminTrickplayScanBehavior => 'Comportamento scansione';

  @override
  String get adminTrickplayProcessPriority => 'Priorità processo';

  @override
  String get adminTrickplayTileWidth => 'Larghezza tile';

  @override
  String get adminTrickplayTileHeight => 'Altezza tile';

  @override
  String get adminTrickplayProcessThreads => 'Thread di processo';

  @override
  String get adminTrickplayWidthResolutions => 'Risoluzioni larghezza';

  @override
  String get adminMetadataDefault => 'Predefinito';

  @override
  String get adminMetadataContentTypeUpdated => 'Tipo contenuto aggiornato';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Impossibile aggiornare il tipo di contenuto: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Soglia risposta lenta (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Abilita gli avvisi di risposta lenta';

  @override
  String get adminGeneralQuickConnect => 'Abilita Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadati';

  @override
  String get adminGeneralSectionPaths => 'Percorsi';

  @override
  String get adminGeneralSectionPerformance => 'Prestazioni';

  @override
  String get adminGeneralCachePath => 'Percorso cache';

  @override
  String get adminGeneralMetadataPath => 'Percorso metadati';

  @override
  String get adminGeneralServerName => 'Nome server';

  @override
  String get adminGeneralDisplayLanguage =>
      'Lingua di visualizzazione preferita';

  @override
  String get adminSettingsLoadFailed => 'Impossibile caricare le impostazioni';

  @override
  String get adminDiscover => 'Scopri';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Impossibile aggiornare le mappature: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Limite di tempo: $duration';
  }

  @override
  String get folders => 'Cartelle';

  @override
  String get libraries => 'Librerie';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay disabilitato';

  @override
  String get syncPlayDisabledMessage =>
      'Abilita SyncPlay in Impostazioni per utilizzare la riproduzione sincronizzata.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server non supportato';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay richiede un server Jellyfin. Il server attuale non lo supporta.';

  @override
  String get syncPlayGroupFallbackName => 'Gruppo SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Gruppo SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# partecipanti',
      one: '# partecipante',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ignora l\'attesa';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Non trattenere il gruppo mentre questo dispositivo effettua il buffering';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Continua localmente senza aspettare i membri lenti';

  @override
  String get syncPlayRepeat => 'Ripeti';

  @override
  String get syncPlayRepeatOne => 'Uno';

  @override
  String get syncPlayShuffleModeShuffled => 'Casuale';

  @override
  String get syncPlayShuffleModeSorted => 'Ordinato';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sincronizza la coda di riproduzione corrente';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Sostituisci la coda del gruppo con ciò che viene riprodotto localmente';

  @override
  String get syncPlayLeaveGroup => 'Lascia il gruppo';

  @override
  String get syncPlayGroupQueue => 'Coda di gruppo';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Elemento $index';
  }

  @override
  String get syncPlayPlayNow => 'Riproduci ora';

  @override
  String get syncPlayCreateNewGroup => 'Crea un nuovo gruppo';

  @override
  String get syncPlayGroupName => 'Nome del gruppo';

  @override
  String get syncPlayDefaultGroupName => 'Il mio gruppo SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Crea gruppo';

  @override
  String get syncPlayAvailableGroups => 'Gruppi disponibili';

  @override
  String get syncPlayNoGroupsAvailable => 'Nessun gruppo disponibile';

  @override
  String get syncPlayJoinGroupQuestion => 'Partecipare al gruppo SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'L\'adesione a un gruppo SyncPlay potrebbe sostituire la coda di riproduzione corrente. Continuare?';

  @override
  String get syncPlayJoin => 'Unisciti';

  @override
  String get syncPlayStateIdle => 'Inattivo';

  @override
  String get syncPlayStateWaiting => 'In attesa';

  @override
  String get syncPlayStatePaused => 'In pausa';

  @override
  String get syncPlayStatePlaying => 'In riproduzione';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName si è unito al gruppo SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName ha lasciato il gruppo SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay accesso negato';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Non hai accesso a uno o più elementi in questo gruppo SyncPlay. Chiedi al proprietario del gruppo di verificare le autorizzazioni della libreria o di scegliere una coda diversa.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sincronizzazione della riproduzione con $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'La ricerca vocale non è disponibile.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Impossibile avviare questo video';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Questo video Dolby Vision non si è avviato su questo dispositivo. Riprovare con una versione adatta a questo dispositivo?';

  @override
  String get retryWithTranscode => 'Riproduci versione compatibile';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Non supportato';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Questo dispositivo non può mostrare direttamente il Dolby Vision. Riproducilo in HDR10 oppure riproduci una versione adatta a questo dispositivo.';

  @override
  String get rememberMyChoice => 'Ricorda la mia scelta';

  @override
  String get playHdr10Fallback => 'Riproduci HDR10 riserva';

  @override
  String get requestTranscode => 'Riproduci versione compatibile';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# righe rilevate',
      one: '# riga rilevata',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Vedi Tutto';

  @override
  String get noItems => 'Nessun elemento';

  @override
  String get switchUser => 'Cambia Utente';

  @override
  String get remoteControl => 'Controllo Remoto';

  @override
  String get mediaBarLoading => 'Caricamento barra media…';

  @override
  String get mediaBarError => 'Impossibile caricare la barra media';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Connesso a Internet, ma il server attuale non è disponibile.';

  @override
  String get offlineNoInternet =>
      'Sei offline. Solo i contenuti scaricati sono disponibili.';

  @override
  String get offlineFileNotAvailable => 'File non disponibile';

  @override
  String get offlineSwitchServer => 'Cambia Server';

  @override
  String get offlineSavedMedia => 'Media Salvati';

  @override
  String get offlineBannerTitle => 'Sei offline';

  @override
  String get offlineBannerSubtitle => 'Vengono mostrati i tuoi download';

  @override
  String get offlineBannerAction => 'Download';

  @override
  String get serverUnreachableBannerTitle =>
      'Impossibile raggiungere il tuo server';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Riproduzione dai download finché non torna disponibile';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Riproduzione Remota';

  @override
  String castControlFailed(String error) {
    return 'Controllo Cast non riuscito: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Controlli di $kind';
  }

  @override
  String get castDeviceVolume => 'Volume Dispositivo';

  @override
  String get castVolumeUnavailable => 'Non disponibile';

  @override
  String castStopKind(String kind) {
    return 'Interrompi $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Sottotitoli';

  @override
  String get pinConfirmTitle => 'Conferma PIN';

  @override
  String get pinSetTitle => 'Imposta PIN';

  @override
  String get pinEnterTitle => 'Inserisci PIN';

  @override
  String get pinReenterToConfirm => 'Reinserisci il PIN per confermare';

  @override
  String pinEnterNDigit(int length) {
    return 'Inserisci un PIN di $length cifre';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Inserisci il tuo PIN di $length cifre';
  }

  @override
  String get pinIncorrect => 'PIN errato';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'I PIN non corrispondono';

  @override
  String get pinForgot => 'PIN dimenticato?';

  @override
  String get pinClear => 'Cancella';

  @override
  String get pinBackspace => 'Cancella carattere';

  @override
  String get quickConnectAuthorized => 'Richiesta Quick Connect autorizzata.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Il codice Quick Connect non è valido o è scaduto.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect non è supportato su questo server.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Impossibile autorizzare il codice Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect è disabilitato su questo server.';

  @override
  String get quickConnectForbidden =>
      'Il tuo account non può autorizzare questa richiesta Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Codice Quick Connect non trovato. Prova un nuovo codice.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect non riuscito: $message';
  }

  @override
  String get quickConnectEnterCode => 'Inserisci codice';

  @override
  String get quickConnectAuthorize => 'Autorizza';

  @override
  String remoteCommandFailed(String error) {
    return 'Comando non riuscito: $error';
  }

  @override
  String get remoteControlTitle => 'Controllo Remoto';

  @override
  String get remoteFailedToLoadSessions => 'Impossibile caricare le sessioni';

  @override
  String get remoteNoSessions => 'Nessuna sessione controllabile';

  @override
  String get remoteStartPlayback =>
      'Avvia la riproduzione su un altro dispositivo';

  @override
  String get unknownUser => 'Sconosciuto';

  @override
  String get unknownItem => 'Sconosciuto';

  @override
  String get remoteNothingPlaying => 'Nulla in riproduzione su questa sessione';

  @override
  String get castingStarted =>
      'Trasmissione avviata sul dispositivo selezionato';

  @override
  String castingFailed(String error) {
    return 'Impossibile avviare la trasmissione: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Nessun dispositivo di riproduzione remota disponibile.';

  @override
  String get noRemoteDevicesIos =>
      'Nessun dispositivo di riproduzione remota disponibile.\n\nSu iOS, i dispositivi AirPlay potrebbero non essere disponibili nel simulatore.';

  @override
  String get trackActionPlayNext => 'Riproduci Dopo';

  @override
  String get trackActionAddToQueue => 'Aggiungi alla Coda';

  @override
  String get trackActionAddToPlaylist => 'Aggiungi alla Playlist';

  @override
  String get trackActionCancelDownload => 'Annulla Download';

  @override
  String get trackActionDeleteFromPlaylist => 'Elimina dalla Playlist';

  @override
  String get trackActionMoveUp => 'Sposta Su';

  @override
  String get trackActionMoveDown => 'Sposta Giù';

  @override
  String get trackActionRemoveFromFavorites => 'Rimuovi dai Preferiti';

  @override
  String get trackActionAddToFavorites => 'Aggiungi ai Preferiti';

  @override
  String get trackActionGoToAlbum => 'Vai all\'Album';

  @override
  String get trackActionGoToArtist => 'Vai all\'Artista';

  @override
  String trackActionDownloading(String name) {
    return 'Download di $name in corso…';
  }

  @override
  String get trackActionDeletedFile => 'File scaricato eliminato';

  @override
  String get trackActionDeleteFileFailed =>
      'Impossibile eliminare il file scaricato';

  @override
  String get shuffleBy => 'Casuale per';

  @override
  String get shuffleSelectLibrary => 'Seleziona Libreria';

  @override
  String get shuffleSelectGenre => 'Seleziona Genere';

  @override
  String get shuffleLibrary => 'Libreria';

  @override
  String get shuffleGenre => 'Genere';

  @override
  String get shuffleNoLibraries => 'Nessuna libreria compatibile disponibile.';

  @override
  String get shuffleNoGenres =>
      'Nessun genere trovato per questa modalità casuale.';

  @override
  String get posterDisplayTitle => 'Visualizzazione';

  @override
  String get posterImageType => 'Tipo Immagine';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Miniatura';

  @override
  String get imageTypeBanner => 'Stendardo';

  @override
  String get playlistAddFailed => 'Impossibile aggiungere alla playlist';

  @override
  String get playlistCreateFailed => 'Impossibile creare la playlist';

  @override
  String get playlistNew => 'Nuova Playlist';

  @override
  String get playlistCreate => 'Crea';

  @override
  String get playlistCreateNew => 'Crea Nuova Playlist';

  @override
  String get playlistNoneFound => 'Nessuna playlist trovata';

  @override
  String get addToPlaylist => 'Aggiungi alla Playlist';

  @override
  String get lyricsNotAvailable => 'Nessun testo disponibile';

  @override
  String get upNext => 'Prossimo';

  @override
  String get playNext => 'Riproduci Dopo';

  @override
  String get stillWatchingContent =>
      'La riproduzione è stata messa in pausa. Stai ancora guardando?';

  @override
  String get stillWatchingStop => 'Interrompi';

  @override
  String get stillWatchingContinue => 'Continua';

  @override
  String skipSegment(String segment) {
    return 'Salta $segment';
  }

  @override
  String get liveTv => 'TV Live';

  @override
  String get continueWatchingAndNextUp => 'Continua a Guardare e Prossimo';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Download $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Download di $fileName';
  }

  @override
  String get nextEpisode => 'Prossimo Episodio';

  @override
  String get moreFromThisSeason => 'Altro da Questa Stagione';

  @override
  String get playerTooltipPlaybackSpeed => 'Velocità di riproduzione';

  @override
  String get playerTooltipCastControls => 'Controlli cast';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Entra a schermo intero';

  @override
  String get playerTooltipExitFullscreen => 'Esci da schermo intero';

  @override
  String get playerTooltipFloatOnTop => 'Galleggia sopra';

  @override
  String get playerTooltipExitFloatOnTop => 'Disabilita il float in alto';

  @override
  String get playerTooltipLockLandscape => 'Blocca il paesaggio';

  @override
  String get playerTooltipUnlockOrientation => 'Consenti rotazione';

  @override
  String get playerTooltipPrevious => 'Precedente';

  @override
  String get playerTooltipSeekBack => 'Riavvolgi';

  @override
  String get playerTooltipSeekForward => 'Avanti veloce';

  @override
  String get contextMenuMarkWatched => 'Segna come visto';

  @override
  String get contextMenuMarkUnwatched => 'Segna come non visto';

  @override
  String get contextMenuAddToFavorites => 'Aggiungi ai preferiti';

  @override
  String get contextMenuRemoveFromFavorites => 'Rimuovi dai preferiti';

  @override
  String get contextMenuGoToSeries => 'Vai alla serie';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Nascondi da Continua a Guardare';

  @override
  String get contextMenuHideFromNextUp => 'Nascondi da Prossimo';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Aggiungi alla Collezione';

  @override
  String get settingsAdministrationSubtitle =>
      'Accedi al pannello di amministrazione del server';

  @override
  String get settingsAccountSecurity => 'Conto e sicurezza';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Autenticazione, codice PIN e controllo genitori';

  @override
  String get settingsPersonalization => 'Personalizzazione';

  @override
  String get settingsPersonalizationSubtitle =>
      'Tema, navigazione, righe home e visibilità della libreria';

  @override
  String get settingsDynamicContent => 'Contenuto dinamico';

  @override
  String get settingsDynamicContentSubtitle =>
      'Barra multimediale e sovrapposizioni visive';

  @override
  String get settingsPlaybackSyncplay => 'Riproduzione e SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Impostazioni audio/video, sottotitoli, download e controlli SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Sincronizzazione delle impostazioni, Scopri, valutazioni e altro ancora';

  @override
  String get settingsAboutSubtitle =>
      'Versione dell\'app, informazioni legali e crediti';

  @override
  String get settingsAuthenticationSection => 'AUTENTICAZIONE';

  @override
  String get settingsSortServersBy => 'Ordina server per';

  @override
  String get settingsLastUsed => 'Ultimo utilizzo';

  @override
  String get settingsAlphabetical => 'Alfabetico';

  @override
  String get settingsConnectionSection => 'CONNESSIONE';

  @override
  String get settingsAllowSelfSignedCerts => 'Consenti certificati autofirmati';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Considera attendibili i server che usano certificati TLS autofirmati o con CA privata. Abilita solo per i server che controlli. Questo disattiva la convalida dei certificati per tutte le connessioni.';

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
  String get settingsPrivacyAndSafetySection => 'PRIVACY E SICUREZZA';

  @override
  String get settingsBlockedRatings => 'Valutazioni bloccate';

  @override
  String get settingsGeneralStyle => 'Stile generale';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Accenti del tema, sfondi e indicatori di visualizzazione già guardati';

  @override
  String get settingsDetailsScreen => 'Schermata Dettagli';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Stile, sfocatura dello sfondo e comportamento delle schede';

  @override
  String get settingsHomePage => 'Pagina iniziale';

  @override
  String get settingsHomePageSubtitle =>
      'Sezioni, tipi di immagine, sovrapposizioni e anteprime multimediali';

  @override
  String get settingsLibrariesSubtitle =>
      'Visibilità della libreria, visualizzazione delle cartelle e comportamento multi-server';

  @override
  String get settingsTwentyFourHourClock => 'Orologio 24 ore';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Utilizza la formattazione dell\'ora a 24 ore ovunque venga visualizzato l\'orologio';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Mostra il pulsante di riproduzione casuale nella barra di navigazione';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Mostra il pulsante dei generi nella barra di navigazione';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Mostra il pulsante dei preferiti nella barra di navigazione';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Mostra il pulsante delle librerie nella barra di navigazione';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Mostra il pulsante Scopri nella barra di navigazione';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Mostra sempre le etichette di testo nella barra di navigazione superiore';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Attiva/disattiva la visibilità della home page per libreria. Riavvia Moon TV affinché le modifiche abbiano effetto.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Barra multimediale e anteprime locali';

  @override
  String get settingsVisualOverlays => 'Sovrapposizioni visive';

  @override
  String get settingsSeasonalSurprise => 'Sorpresa stagionale';

  @override
  String get settingsMetadataAndRatings => 'Metadati e valutazioni';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase alimenta le integrazioni lato server, incluse fonti di valutazione aggiuntive, richieste tramite Scopri e preferenze sincronizzate.';

  @override
  String get settingsOfflineDownloads => 'Download offline';

  @override
  String get useNativeEmulator => 'Emulazione nativa';

  @override
  String get useNativeEmulatorSubtitle =>
      'Riproduci i giochi con core nativi invece del lettore web EmulatorJS';

  @override
  String get emulatorCores => 'Core dell’emulatore';

  @override
  String get emulatorCoresSubtitle =>
      'Scarica i sistemi per giocare ai giochi in modalità nativa';

  @override
  String get emulatorCoresDescription =>
      'Scegli quali sistemi installare. I core sono forniti dal progetto libretro e consentono di eseguire i giochi in modalità nativa invece che in una vista del browser.';

  @override
  String get emulatorCoreDownloading => 'Download in corso';

  @override
  String get emulatorCoreUnavailable =>
      'Non disponibile per questo dispositivo';

  @override
  String get emulatorCoreDownloadFailed =>
      'Impossibile scaricare il core. Controlla la connessione e riprova.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Ripristina impostazioni predefinite di $system';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Impostazioni ripristinate ai valori predefiniti.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Impossibile ripristinare le impostazioni. Controlla la connessione e riprova.';

  @override
  String get downloadedGames => 'Giochi scaricati';

  @override
  String get downloadedGamesSubtitle =>
      'Libera lo spazio occupato dai file dei giochi';

  @override
  String get downloadedGamesDescription =>
      'I giochi vengono copiati su questo dispositivo prima di essere riprodotti. Rimuovi quelli che hai finito per liberare spazio. I salvataggi vengono mantenuti sul server e non vengono eliminati.';

  @override
  String get downloadedGamesEmpty =>
      'Nessun gioco è stato ancora scaricato su questo dispositivo.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count giochi, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Rimuovi tutto';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Rimuovere $title da questo dispositivo? Verrà scaricato di nuovo la prossima volta che lo riproduci.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Rimuovere tutti i giochi scaricati da questo dispositivo? Verranno scaricati di nuovo la prossima volta che li riproduci.';

  @override
  String get settingsHigh => 'Alto';

  @override
  String get settingsLow => 'Basso';

  @override
  String get settingsCustomPath => 'Percorso personalizzato';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Inserisci il percorso della cartella di download';

  @override
  String get settingsConcurrentDownloads => 'Download simultanei';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Numero massimo di elementi da scaricare contemporaneamente.';

  @override
  String get settingsAppInfo => 'INFORMAZIONI SULL\'APP';

  @override
  String get settingsJoinDiscord => 'Unisciti a Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Chatta con la comunità';

  @override
  String get settingsJoinTheDiscord => 'Unisciti al Discord';

  @override
  String get settingsSupportMoonfin => 'Supporto Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Offri un caffè allo sviluppatore';

  @override
  String get settingsLegal => 'LEGALE';

  @override
  String get settingsLicenses => 'Licenze';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Avvisi sulla licenza open source';

  @override
  String get settingsPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Come Moon TV gestisce i tuoi dati';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Controlla gli aggiornamenti';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Controlla la versione più recente Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Alimentato da Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# avvisi di licenza',
      one: '# avviso di licenza',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Filtro del tipo di contenuto casuale';

  @override
  String get settingsVideoPlaybackPreferences =>
      'Preferenze di riproduzione video';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Motore video principale e impostazioni della qualità dello streaming';

  @override
  String get settingsAudioPreferences => 'Preferenze audio';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Tracce audio, elaborazione e opzioni passthrough';

  @override
  String get settingsAutomationAndQueue => 'Automazione e coda';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Riproduzione e sequenziamento automatizzati';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Qualità del download, limiti di archiviazione e dimensioni della coda';

  @override
  String get settingsSyncplaySubtitle =>
      'Logica di sincronizzazione per sessioni di gruppo';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Funzionalità del giocatore specializzato. Utilizzare con cautela poiché alcune opzioni potrebbero causare problemi di riproduzione';

  @override
  String get settingsSkipIntrosAndOutros => 'Saltare intro e outro?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segmenti $segment';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Conto alla Rovescia Segmenti Media';

  @override
  String get settingsProgressBar => 'Barra di Avanzamento';

  @override
  String get settingsTimer => 'Timer';

  @override
  String get settingsBoth => 'Entrambi';

  @override
  String get settingsNone => 'Nessuno';

  @override
  String get settingsSkipButtonAutoHide =>
      'Nascondi Automaticamente il Pulsante Salta';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Nascondi automaticamente il pulsante per saltare intro e finale dopo qualche secondo.';

  @override
  String get settingsPromptUser => 'Richiedi all\'utente';

  @override
  String get settingsSkip => 'Salta';

  @override
  String get settingsDoNothing => 'Non fare nulla';

  @override
  String get settingsMaxBitrateDescription =>
      'Limita il bitrate dello streaming. Il contenuto al di sopra di questa soglia verrà convertito per adattarsi.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limita la risoluzione massima richiesta dal lettore. Il contenuto a risoluzione più alta verrà convertito a questa risoluzione.';

  @override
  String get settingsPlayerZoomDescription =>
      'Come ridimensionare il video per adattarlo allo schermo.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Motore di riproduzione (TV Android)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Scegli il motore di riproduzione predefinito sui dispositivi Android TV. Le modifiche si applicano alla successiva sessione di riproduzione.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (consigliato)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (precedente)';

  @override
  String get settingsDolbyVisionFallback => 'Fallback Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Comportamento dei titoli Dolby Vision su dispositivi senza decodifica Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Chiedi ogni volta';

  @override
  String get settingsPreferHdr10Fallback => 'Preferisci HDR10 fallback';

  @override
  String get settingsPreferServerTranscode =>
      'Preferisci una versione compatibile';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profilo 7 Riproduzione diretta';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Controlla se i flussi del livello di miglioramento Dolby Vision profilo 7 devono dirigere la riproduzione.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automatico (AFTKRT abilitato)';

  @override
  String get settingsEnabledOnThisDevice => 'Abilitato su questo dispositivo';

  @override
  String get settingsDisabledPreferTranscode =>
      'Disabilitato (preferisci la transcodifica)';

  @override
  String get settingsResumeRewindDescription =>
      'Quando si riprende la riproduzione (da Continua a guardare o dalla pagina di un elemento multimediale), quanti secondi devono essere riavvolti?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Quando si riprende la riproduzione dopo aver premuto il pulsante di pausa, quanti secondi devono essere riavvolti?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Quanti secondi tornare indietro dopo aver premuto il pulsante di riavvolgimento.';

  @override
  String get settingsOneSecond => '1 secondo';

  @override
  String get settingsThreeSeconds => '3 secondi';

  @override
  String get settingsFortyFiveSeconds => '45 secondi';

  @override
  String get settingsSixtySeconds => '60 secondi';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Quanti secondi per saltare in avanti dopo aver premuto il pulsante di avanzamento veloce.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 a decoder esterno';

  @override
  String get settingsCinemaMode => 'Modalità cinema';

  @override
  String get settingsCinemaModeSubtitle =>
      'Riproduci trailer/preroll prima di un film principale';

  @override
  String get settingsCinemaModeEpisodes => 'Modalità cinema per gli episodi';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Riproduci i preroll anche prima degli episodi TV';

  @override
  String get settingsNextUpDisplayDescription =>
      'Esteso mostra una scheda completa con grafica e descrizione dell\'episodio. Minimal mostra una sovrapposizione compatta del conto alla rovescia. Disabilitato nasconde completamente il prompt.';

  @override
  String get settingsShort => 'Corto';

  @override
  String get settingsLong => 'Lungo';

  @override
  String get settingsVeryLong => 'Molto lungo';

  @override
  String get settingsVideoStartDelay => 'Ritardo avvio video';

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
  String get settingsLiveTvDirect => 'Diretta TV in diretta';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Abilita la riproduzione diretta per la TV in diretta';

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
  String get settingsOpenGroups => 'Gruppi aperti';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Crea, unisciti o gestisci gruppi SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Abilitato';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Abilita le funzionalità di visione di gruppo';

  @override
  String get settingsSyncplayButton => 'Pulsante SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Mostra il pulsante SyncPlay sulla barra di navigazione';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Correzione avanzata';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Abilita la logica di sincronizzazione a grana fine';

  @override
  String get settingsSyncplaySyncCorrection =>
      'Correzione della sincronizzazione';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Regola automaticamente la riproduzione per rimanere sincronizzata';

  @override
  String get settingsSyncplaySpeedToSync => 'Velocità per sincronizzare';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Utilizzare la regolazione della velocità di riproduzione per sincronizzare';

  @override
  String get settingsSyncplaySkipToSync => 'Salta per sincronizzare';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Utilizza la ricerca per sincronizzare';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Ritardo di velocità minima';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Ritardo velocità massima';

  @override
  String get settingsSyncplaySpeedDuration => 'Durata della velocità';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Ritardo minimo di salto';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Offset extra';

  @override
  String get onNow => 'Adesso';

  @override
  String get collections => 'Collezioni';

  @override
  String get lastPlayed => 'Ultima riproduzione';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return '$libraryName aggiunti di recente';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName - Usciti di Recente';
  }

  @override
  String get autoplayNextEpisode =>
      'Riproduci Automaticamente l\'Episodio Successivo';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Riproduci automaticamente l\'episodio successivo quando disponibile.';

  @override
  String get skipSilenceTitle => 'Salta i silenzi';

  @override
  String get skipSilenceSubtitle =>
      'Salta automaticamente i segmenti audio silenziosi quando lo stream lo supporta.';

  @override
  String get allowExternalAudioEffectsTitle => 'Consenti effetti audio esterni';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Consenti alle app di equalizzazione ed effetti (es. Wavelet) di collegarsi alle sessioni di riproduzione Media3.';

  @override
  String get disableTunnelingTitle => 'Disabilita il tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Forza la riproduzione senza tunneling. Utile sui dispositivi con discontinuità audio/video dovute al tunneling.';

  @override
  String get enableTunnelingTitle => 'Abilita il tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Avanzato. Instrada audio e video attraverso un percorso hardware accoppiato. Disattivato per impostazione predefinita perché causa interruzioni audio/video su alcuni dispositivi.';

  @override
  String get mapDolbyVisionP7Title =>
      'Converti il profilo Dolby Vision 7 in HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Riproduci gli stream Dolby Vision profilo 7 come HEVC compatibile con HDR10 sui dispositivi senza Dolby Vision.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Usa gli stili incorporati dei sottotitoli';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Applica colori, caratteri e posizionamento incorporati nella traccia dei sottotitoli. Disattiva per usare invece le tue preferenze di stile.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Usa le dimensioni del carattere incorporate nei sottotitoli';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Applica le indicazioni di dimensione del carattere incorporate nella traccia dei sottotitoli. Disattiva per usare la dimensione definita nelle tue preferenze di stile.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Mostra Dettagli Media';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Mostra i dettagli dell\'elemento selezionato in cima alle pagine della Libreria.';

  @override
  String get hideBackdropsInLibraries =>
      'Nascondere gli Sfondi durante la Navigazione?';

  @override
  String get useDetailedSubHeadings => 'Usa Sottotitoli Dettagliati';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Mostra una sottoriga dettagliata o minimale nelle pagine della Libreria.';

  @override
  String get savedThemesDeleteDialogTitle => 'Eliminare il tema salvato?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Rimuovere \"$themeName\" dalla cache di questo dispositivo?';
  }

  @override
  String get themeStore => 'Store dei Temi';

  @override
  String get themeStoreSubtitle => 'Sfoglia e salva i temi della community';

  @override
  String get themeStoreDescription =>
      'Salva un tema per usarlo come gli altri temi salvati.';

  @override
  String get themeStoreEmpty => 'Al momento non è disponibile alcun tema.';

  @override
  String get themeStoreLoadFailed =>
      'Impossibile caricare lo Store dei Temi. Controlla la connessione e riprova.';

  @override
  String get themeStoreSave => 'Salva';

  @override
  String get themeStoreSaveAndApply => 'Salva e applica';

  @override
  String get themeStoreSaved => 'Salvato';

  @override
  String get themeStoreInvalidMessage => 'Impossibile caricare questo tema.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" salvato.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" eliminato da questo dispositivo.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Impossibile eliminare \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Temi salvati';

  @override
  String get savedThemesDescription =>
      'Questi sono i temi scaricati dal server attuale. L\'eliminazione rimuove solo questa copia locale.';

  @override
  String get savedThemesEmpty =>
      'Nessun tema salvato trovato per questo server.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Attualmente attivo';
  }

  @override
  String get savedThemesDeleteTooltip => 'Elimina tema salvato';

  @override
  String get savedThemesManageSubtitle =>
      'Gestisci i temi scaricati su questo dispositivo';

  @override
  String get themeEditor => 'Editor Temi';

  @override
  String get themeEditorSubtitle =>
      'Apri l\'Editor Temi di Moonfin nel browser';

  @override
  String get homeScreen => 'Schermata Home';

  @override
  String get bottomBar => 'Barra Inferiore';

  @override
  String get homeRowsStyleClassic => 'Classico';

  @override
  String get homeRowsStyleModern => 'Moderno';

  @override
  String get homeRowsSection => 'Righe Home';

  @override
  String get homeRowDisplay => 'Visualizzazione Righe Home';

  @override
  String get homeRowSections => 'Sezioni Righe Home';

  @override
  String get homeRowToggles => 'Interruttori Righe Home';

  @override
  String get homeRowTogglesSubtitle =>
      'Abilita o disabilita le categorie di righe home basate sulle librerie';

  @override
  String get homeRowTogglesDescription =>
      'Abilita i seguenti interruttori per mostrare le righe nelle Sezioni Home.';

  @override
  String get rowsType => 'Tipo di Riga';

  @override
  String get rowsTypeDescription =>
      'Classico mantiene il tipo di immagine per riga e l\'overlay informativo. Moderno usa righe da verticale a sfondo.';

  @override
  String get sortOrder => 'Ordine';

  @override
  String get ascending => 'Crescente';

  @override
  String get descending => 'Decrescente';

  @override
  String get displayFavoritesRows => 'Mostra Righe Preferiti';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Mostra Film Preferiti, Serie e altre righe di preferiti nelle Sezioni Home.';

  @override
  String get favoritesRowSorting => 'Ordinamento Righe Preferiti';

  @override
  String get favoritesRowSortingDescription =>
      'Ordina le righe Preferiti per data di aggiunta, data di uscita, alfabeticamente e altro.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Ordina le righe Preferiti in ordine crescente o decrescente.';

  @override
  String get displayCollectionsRows => 'Mostra Righe Collezioni';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Mostra le righe Collezioni nelle Sezioni Home.';

  @override
  String get collectionsRowSorting => 'Ordinamento Righe Collezioni';

  @override
  String get collectionsRowSortingDescription =>
      'Ordina le righe Collezioni per data di aggiunta, data di uscita, alfabeticamente e altro.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Ordina le righe Collezioni in ordine crescente o decrescente.';

  @override
  String get collectionsRowShowEpisodes => 'Mostra Singoli Episodi';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Espandi le serie TV per mostrare ogni episodio separatamente.';

  @override
  String get displayGenresRows => 'Mostra Righe Generi';

  @override
  String get displayGenresRowsSubtitle =>
      'Mostra le righe Generi nelle Sezioni Home.';

  @override
  String get genresRowSorting => 'Ordinamento Righe Generi';

  @override
  String get genresRowSortingDescription =>
      'Ordina le righe Generi per data di aggiunta, data di uscita, alfabeticamente e altro.';

  @override
  String get genresRowSortOrderDescription =>
      'Ordina le righe Generi in ordine crescente o decrescente.';

  @override
  String get genresRowItems => 'Elementi Righe Generi';

  @override
  String get genresRowItemsDescription =>
      'Mostra Film, Serie o entrambi nelle righe Generi.';

  @override
  String get displayStudiosRows => 'Mostra Riga Studi';

  @override
  String get displayStudiosRowsSubtitle =>
      'Mostra la riga Studi nelle Sezioni Home.';

  @override
  String get studiosRowSorting => 'Ordinamento Riga Studi';

  @override
  String get studiosRowSortingDescription =>
      'Ordina la riga Studi per nome, aggiunti di recente e altro.';

  @override
  String get studiosRowSortOrderDescription =>
      'Scegli l\'ordine crescente o decrescente.';

  @override
  String get selectStudiosToInclude => 'Seleziona gli Studi da Includere';

  @override
  String get selectStudiosToIncludeDescription =>
      'Seleziona quali studi includere nella riga home.';

  @override
  String get selectAllStudios => 'Seleziona Tutto';

  @override
  String get deselectAllStudios => 'Deseleziona Tutto';

  @override
  String get tvStudiosFilter => 'Studi TV';

  @override
  String get movieStudiosFilter => 'Studi Cinematografici';

  @override
  String get selectedStudiosFilter => 'Studi Selezionati';

  @override
  String get unselectedStudiosFilter => 'Studi Non Selezionati';

  @override
  String get filtersHeader => 'Filtri';

  @override
  String get showHeader => 'Mostra';

  @override
  String get displayPlaylistsRows => 'Mostra Righe Playlist';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Mostra le righe Playlist nelle Sezioni Home.';

  @override
  String get playlistsRowSorting => 'Ordinamento Righe Playlist';

  @override
  String get playlistsRowSortingDescription =>
      'Ordina le righe Playlist per data di aggiunta, data di uscita, alfabeticamente e altro.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Ordina le righe Playlist in ordine crescente o decrescente.';

  @override
  String get playlistsRowShowEpisodes => 'Mostra Singoli Episodi';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Espandi le serie TV per mostrare ogni episodio separatamente.';

  @override
  String get displayAudioRows => 'Mostra Righe Audio';

  @override
  String get displayAudioRowsSubtitle =>
      'Mostra le righe Audio nelle Sezioni Home.';

  @override
  String get audioRowsSorting => 'Ordinamento righe Audio';

  @override
  String get audioRowsSortingDescription =>
      'Ordina le righe Audio per data di aggiunta, data di uscita, alfabeticamente e altro.';

  @override
  String get audioRowsSortOrderDescription =>
      'Ordina le righe Audio in ordine crescente o decrescente.';

  @override
  String get audioPlaylists => 'Playlist Audio';

  @override
  String get appearance => 'Aspetto';

  @override
  String get layout => 'Layout';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tastiera';

  @override
  String get navButtons => 'Pulsanti';

  @override
  String get rendering => 'Rendering';

  @override
  String get mpvConfiguration => 'Configurazione MPV';

  @override
  String get cardSize => 'Dimensione Schede Righe Home';

  @override
  String get externalPlayerApp => 'App lettore esterno';

  @override
  String get externalPlayerAppDescription =>
      'Imposta un lettore esterno per abilitare la riproduzione con pressione prolungata';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Mostra il selettore di app all\'avvio della riproduzione.';

  @override
  String get loadingInstalledPlayers => 'Caricamento dei lettori installati…';

  @override
  String get connection => 'Connessione';

  @override
  String get audioTranscodeTarget => 'Destinazione Transcodifica Audio';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Supportato su questo dispositivo';

  @override
  String get notSupportedOnThisDevice => 'Non supportato su questo dispositivo';

  @override
  String get mediaPlayerBehavior => 'Comportamento del Lettore Media';

  @override
  String get playbackEnhancements => 'Miglioramenti della Riproduzione';

  @override
  String get alwaysOn => 'Sempre attivo.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Sostituisci Salta Finale con la Schermata Prossimo';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Mostra l\'overlay Prossimo invece del pulsante Salta Finale.';

  @override
  String get playerRouting => 'Instradamento del Lettore';

  @override
  String get preferSoftwareDecoders => 'Preferisci i decoder software';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Usa FFmpeg (audio) e libgav1 (AV1) prima dei decoder hardware. Disattiva se il passthrough audio HDMI non funziona.';

  @override
  String get useExternalPlayer => 'Usa sempre il lettore esterno';

  @override
  String get useExternalPlayerSubtitle =>
      'Apri la riproduzione video nell\'app esterna selezionata su Android TV.';

  @override
  String get automaticQueuing => 'Accodamento Automatico';

  @override
  String get preferSdhSubtitles => 'Preferisci i sottotitoli SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Dai priorità alle tracce di sottotitoli SDH/CC nella selezione automatica.';

  @override
  String get webDiagnostics => 'Diagnostica web';

  @override
  String get webDiagnosticsTitle => 'Diagnostica Web di Moon TV';

  @override
  String get webDiagnosticsIntro =>
      'Usa questa pagina per diagnosticare i problemi di connettività del browser (CORS, contenuti misti e impostazioni di rilevamento).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Rilevato Errore di Contenuto Misto';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Rilevato Errore CORS/Preflight';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV ha rilevato una pagina HTTPS che tenta di chiamare un URL server HTTP. I browser bloccano questa richiesta prima che raggiunga il tuo server.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV ha rilevato un errore di richiesta a livello di browser, comunemente causato da intestazioni CORS o preflight mancanti sul media server.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL di destinazione: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Dettaglio: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Contesto di Runtime Attuale';

  @override
  String get webDiagnosticsOrigin => 'Origine';

  @override
  String get webDiagnosticsScheme => 'Schema';

  @override
  String get webDiagnosticsPluginMode => 'Modalità Plugin';

  @override
  String get webDiagnosticsWebRtcScan => 'Scansione WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL Server Forzato';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL Server Predefinito';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL Proxy di Rilevamento';

  @override
  String get notConfigured => 'non configurato';

  @override
  String get webDiagnosticsMixedContent => 'Contenuto Misto';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Questa pagina è caricata via HTTPS, ma uno o più URL configurati sono HTTP. I browser impediscono alle pagine HTTPS di chiamare API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Soluzione: pubblica il tuo media server o l\'endpoint proxy via HTTPS, oppure carica Moon TV via HTTP solo su reti locali attendibili.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Nessuna configurazione evidente di contenuto misto rilevata dalle impostazioni di runtime attuali.';

  @override
  String get webDiagnosticsCorsChecklist => 'Checklist CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Consenti l\'origine del browser in Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Includi Authorization, X-Emby-Authorization e X-Emby-Token in Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Esponi Content-Range e Accept-Ranges per lo streaming e la ricerca.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Rispondi con 204 alle richieste preflight OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Esempio di Intestazioni (stile nginx)';

  @override
  String get note => 'Nota';

  @override
  String get webDiagnosticsNonWebNote =>
      'Questa pagina di diagnostica è pensata per le build web. Se la stai vedendo su un\'altra piattaforma, questi controlli potrebbero non essere pertinenti.';

  @override
  String get backToServerSelect => 'Torna alla Selezione Server';

  @override
  String get signOutAllUsers => 'Disconnetti Tutti gli Utenti';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'L\'autorizzazione al microfono è stata negata definitivamente. Abilitala nelle impostazioni di sistema.';

  @override
  String get voiceSearchPermissionRequired =>
      'L\'autorizzazione al microfono è necessaria per la ricerca vocale.';

  @override
  String get voiceSearchNoMatch => 'Non ho capito. Riprova.';

  @override
  String get voiceSearchNoSpeechDetected => 'Nessuna voce rilevata.';

  @override
  String get voiceSearchMicrophoneError => 'Errore del microfono.';

  @override
  String get voiceSearchNeedsInternet =>
      'La ricerca vocale richiede una connessione a Internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Il servizio vocale è occupato. Riprova.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'L\'autorizzazione al microfono è stata negata definitivamente.';

  @override
  String get microphonePermissionDenied =>
      'L\'autorizzazione al microfono è stata negata.';

  @override
  String get speechRecognitionUnavailable =>
      'Il riconoscimento vocale non è disponibile su questo dispositivo.';

  @override
  String get openIosRoutePicker => 'Apri il selettore di uscita iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Il selettore AirPlay non è disponibile su questo dispositivo.';

  @override
  String get videos => 'Video';

  @override
  String get trailers => 'Trailer';

  @override
  String get programs => 'Programmi';

  @override
  String get songs => 'Brani';

  @override
  String get photoAlbums => 'Album Fotografici';

  @override
  String get photos => 'Foto';

  @override
  String get people => 'Persone';

  @override
  String get recentlyReleasedEpisodes => 'Episodi Usciti di Recente';

  @override
  String get watchAgain => 'Guarda di Nuovo';

  @override
  String get guestAppearances => 'Partecipazioni Speciali';

  @override
  String get appearancesSeerr => 'Filmografia';

  @override
  String get crewContributionsSeerr => 'Contributi Troupe';

  @override
  String get watchWithGroup => 'Guarda con il gruppo';

  @override
  String get errors => 'Errori';

  @override
  String get warnings => 'Avvisi';

  @override
  String get disk => 'Disco';

  @override
  String get openInBrowser => 'Apri nel Browser';

  @override
  String get embeddedBrowserNotAvailable =>
      'Il browser integrato non è disponibile su questa piattaforma.';

  @override
  String get adminRestartServerConfirmation =>
      'Sei sicuro di voler riavviare il server?';

  @override
  String get adminShutdownServerConfirmation =>
      'Sei sicuro di voler spegnere il server? Dovrai riavviarlo manualmente.';

  @override
  String get internal => 'Interno';

  @override
  String get idle => 'Inattivo';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nessun utente trovato';

  @override
  String get adminNoUsersMatchSearch =>
      'Nessun utente corrisponde alla ricerca';

  @override
  String get adminNoDevicesFound => 'Nessun dispositivo trovato';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Nessun dispositivo corrisponde ai filtri attuali';

  @override
  String get passwordSet => 'Password impostata';

  @override
  String get noPasswordConfigured => 'Nessuna password configurata';

  @override
  String get remoteAccess => 'Accesso Remoto';

  @override
  String get localOnly => 'Solo Locale';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Impossibile caricare le statistiche dei media';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Statistiche combinate di tutte le librerie multimediali.';

  @override
  String get analyticsTopArtists => 'Artisti Principali';

  @override
  String get analyticsTopAuthors => 'Autori Principali';

  @override
  String get analyticsTopContributors => 'Collaboratori Principali';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Librerie',
      one: '1 Libreria',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Nessun totale di media indicizzati disponibile per questa selezione.';

  @override
  String get analyticsLibraryDetails => 'Dettagli Libreria';

  @override
  String get analyticsLibraryBreakdown => 'Ripartizione per Libreria';

  @override
  String get analyticsNoLibrariesAvailable => 'Nessuna libreria disponibile.';

  @override
  String get adminServerAdministrationTitle => 'Amministrazione Server';

  @override
  String get adminServerPathData => 'Dati';

  @override
  String get adminServerPathImageCache => 'Cache Immagini';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Registri';

  @override
  String get adminServerPathMetadata => 'Metadati';

  @override
  String get adminServerPathTranscode => 'Transcodifica';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Nessun percorso restituito da questo server.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% usato';
  }

  @override
  String get userActivity => 'Attività Utente';

  @override
  String get systemEvents => 'Eventi di Sistema';

  @override
  String get needsAttention => 'Richiede Attenzione';

  @override
  String get adminDrawerSectionServer => 'Server';

  @override
  String get adminDrawerSectionPlayback => 'Riproduzione';

  @override
  String get adminDrawerSectionDevices => 'Dispositivi';

  @override
  String get adminDrawerSectionAdvanced => 'Avanzate';

  @override
  String get adminDrawerSectionPlugins => 'Plugin';

  @override
  String get adminDrawerSectionLiveTv => 'TV Live';

  @override
  String get homeVideos => 'Video Personali';

  @override
  String get mixedContent => 'Contenuti Misti';

  @override
  String get homeVideosAndPhotos => 'Video Personali e Foto';

  @override
  String get mixedMoviesAndShows => 'Film e Serie Misti';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nessuna registrazione trovata';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Nessuna pagina immagine trovata nell\'archivio .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Renderer integrato non riuscito ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Renderer EPUB non riuscito ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'File locale mancante per il lettore: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status durante l\'apertura dei dati del libro da $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nessun endpoint di lettura disponibile per il libro';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Formato di archivio fumetti non supportato: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Il plugin di estrazione CBR non è disponibile su questa piattaforma.';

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
      'Impossibile estrarre l\'archivio .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'L\'estrazione CB7 non è disponibile su questa piattaforma.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Il plugin di estrazione CB7 non è disponibile su questa piattaforma.';

  @override
  String get closeGenrePanel => 'Chiudi il pannello dei generi';

  @override
  String get loadingShuffle => 'Caricamento riproduzione casuale…';

  @override
  String get libraryShuffleLabel => 'CASUALE DALLA LIBRERIA';

  @override
  String get randomShuffleLabel => 'CASUALE';

  @override
  String get genresShuffleLabel => 'CASUALE PER GENERE';

  @override
  String get autoHdrSwitching => 'Cambio HDR Automatico';

  @override
  String get autoHdrSwitchingDescription =>
      'Attiva automaticamente l\'HDR per la riproduzione di video HDR e ripristina la modalità di visualizzazione all\'uscita.';

  @override
  String get whenFullscreen => 'A schermo intero';

  @override
  String get changeArtwork => 'Cambia Immagine';

  @override
  String get missing => 'Mancante';

  @override
  String get transcodingLimits => 'Limiti di Transcodifica';

  @override
  String get clearAllArtworkButton => 'Cancellare tutte le immagini?';

  @override
  String get clearAllArtworkWarning =>
      'Sei sicuro di voler cancellare tutte le immagini scaricate?';

  @override
  String get confirmClear => 'Conferma Cancellazione';

  @override
  String confirmClearMessage(String itemType) {
    return 'Sei sicuro di voler cancellare questo $itemType?';
  }

  @override
  String get uploadButton => 'Caricare?';

  @override
  String get resolutionLabel => 'Risoluzione: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Mostra solo le immagini nella lingua dell\'interfaccia';

  @override
  String get confirmClearAll => 'Conferma Cancella Tutto';

  @override
  String get imageUploadSuccess => 'Immagine caricata con successo!';

  @override
  String imageUploadFailed(String error) {
    return 'Impossibile caricare l\'immagine: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Impossibile impostare l\'immagine: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Impossibile eliminare l\'immagine: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Impossibile cancellare tutte le immagini: $error';
  }

  @override
  String get yes => 'Sì';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Sfondi';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniatura';

  @override
  String get artCategory => 'Illustrazione';

  @override
  String get discArtCategory => 'Immagine Disco';

  @override
  String get screenshotCategory => 'Screenshot';

  @override
  String get boxCoverCategory => 'Copertina';

  @override
  String get boxRearCoverCategory => 'Retro Copertina';

  @override
  String get menuArtCategory => 'Immagine Menu';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'sfondo';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniatura';

  @override
  String get confirmItemArt => 'illustrazione';

  @override
  String get confirmItemDiscArt => 'immagine disco';

  @override
  String get confirmItemScreenshot => 'screenshot';

  @override
  String get confirmItemBoxCover => 'copertina';

  @override
  String get confirmItemBoxRearCover => 'retro copertina';

  @override
  String get confirmItemMenuArt => 'immagine menu';

  @override
  String get resolutionAll => 'Tutte';

  @override
  String get resolutionHigh => 'Alta (1080p+)';

  @override
  String get resolutionMedium => 'Media (720p)';

  @override
  String get resolutionLow => 'Bassa (<720p)';

  @override
  String get sources => 'Fonti';

  @override
  String get audiobookChapters => 'Capitoli';

  @override
  String get audiobookBookmarks => 'Segnalibri';

  @override
  String get audiobookNotes => 'Note';

  @override
  String get audiobookQueue => 'Coda';

  @override
  String get audiobookTimeline => 'Timeline';

  @override
  String get audiobookTimelineEmpty => 'La timeline è vuota';

  @override
  String get audiobookFocusedTimeline => 'Timeline Focalizzata';

  @override
  String get audiobookExportBookmarks => 'Esporta Segnalibri';

  @override
  String get audiobookExportNotes => 'Esporta Note';

  @override
  String get audiobookExportAll => 'Esporta Tutto';

  @override
  String audiobookExportSuccess(String path) {
    return 'Esportato in $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Esportazione non riuscita: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Testi';

  @override
  String get audiobookAddBookmark => 'Aggiungi segnalibro';

  @override
  String get audiobookAddNote => 'Aggiungi nota';

  @override
  String get audiobookEditNote => 'Modifica nota';

  @override
  String get audiobookNoteHint => 'Scrivi una nota per questo momento';

  @override
  String get audiobookSleepTimer => 'Timer di spegnimento';

  @override
  String get audiobookSleepOff => 'Disattivato';

  @override
  String get audiobookSleepEndOfChapter => 'Fine del capitolo';

  @override
  String get audiobookSleepCustom => 'Personalizzato';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining rimanenti';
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
  String get audiobookPlaybackSpeed => 'Velocità di riproduzione';

  @override
  String get audiobookRemainingTime => 'Rimanente';

  @override
  String get audiobookElapsedTime => 'Trascorso';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Indietro ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Avanti ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Capitolo precedente';

  @override
  String get audiobookNextChapter => 'Capitolo successivo';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Capitolo $current di $total';
  }

  @override
  String get audiobookNoChapters => 'Nessun capitolo';

  @override
  String get audiobookNoBookmarks => 'Nessun segnalibro';

  @override
  String get audiobookNoNotes => 'Nessuna nota';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Segnalibro aggiunto a $position';
  }

  @override
  String get audiobookSpeedReset => 'Reimposta a 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Salva';

  @override
  String get audiobookCancel => 'Annulla';

  @override
  String get audiobookDelete => 'Elimina';

  @override
  String get subtitlePreferences => 'Preferenze Sottotitoli';

  @override
  String get subtitlePreferencesDescription =>
      'Modifica le modalità dei sottotitoli, le lingue predefinite, l\'aspetto e le opzioni di rendering.';

  @override
  String get subtitleRendering => 'Rendering Sottotitoli';

  @override
  String get displayOptions => 'Opzioni di Visualizzazione';

  @override
  String get releaseDateAscending => 'Data di Uscita (Crescente)';

  @override
  String get releaseDateDescending => 'Data di Uscita (Decrescente)';

  @override
  String get groupContributions => 'Raggruppa Contributi';

  @override
  String get groupMultipleRoles => 'Raggruppa più ruoli';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Avviso di Accesso in Scrittura alla Libreria';

  @override
  String get libraryWriteAccessHowToFix => 'Come risolvere:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Concedi i permessi di scrittura all\'utente del servizio Jellyfin (es. jellyfin o PUID/PGID di Docker) sulle cartelle della tua libreria multimediale sul server.\n\n2. Oppure, vai nella Dashboard di Jellyfin -> Librerie, modifica questa libreria e disattiva \'Salva le immagini nelle cartelle dei media\' per archiviare le immagini nel database interno di Jellyfin.';

  @override
  String get dismiss => 'Ignora';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'La tua libreria \'$libraryName\' è configurata per salvare le immagini direttamente nelle cartelle dei media (\'Salva le immagini nelle cartelle dei media\' è attivo). Tuttavia, Jellyfin ha verificato l\'accesso in scrittura e non ha il permesso di scrivere file in questa directory:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Sembra che Jellyfin non sia riuscito ad aggiornare l\'immagine. La tua libreria è configurata per salvare le immagini direttamente nelle cartelle dei media (\'Salva le immagini nelle cartelle dei media\' è attivo). Questo errore si verifica in genere quando il processo del server Jellyfin non ha il permesso di scrivere file nelle tue directory multimediali.';

  @override
  String get externalLists => 'Liste Esterne';

  @override
  String get replay => 'Riproduci di Nuovo';

  @override
  String get fileInformation => 'Informazioni File';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Dimensione: $size  •  Formato: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Mostra Tutte le ($count) Tracce Audio';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Mostra Tutte le ($count) Tracce Sottotitoli';
  }

  @override
  String get checkingDirectPlay =>
      'Verifica della capacità di Riproduzione Diretta…';

  @override
  String get directPlayCapabilityLabel => 'Capacità di Riproduzione Diretta: ';

  @override
  String get forced => 'Forzato';

  @override
  String get transcodeContainerNotSupported =>
      'Il formato del contenitore non è supportato dal lettore.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Il codec video non è supportato.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Il codec audio non è supportato.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Il formato dei sottotitoli non è supportato (richiede l\'incisione).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Il profilo audio non è supportato.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Il profilo video non è supportato.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Il livello video non è supportato.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'La risoluzione video non è supportata da questo dispositivo.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'La profondità di bit del video non è supportata.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Il frame rate del video non è supportato.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Il bitrate del file supera il limite di streaming del lettore.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Il bitrate video supera il limite di streaming.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Il bitrate audio supera il limite di streaming.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Il numero di canali audio non è supportato.';

  @override
  String get sortAlphabetical => 'Alfabetico';

  @override
  String get sortReleaseAscending => 'Ordine di Uscita (Crescente)';

  @override
  String get sortReleaseDescending => 'Ordine di Uscita (Decrescente)';

  @override
  String get sortCustomDragDrop => 'Personalizzato (Trascina e Rilascia)';

  @override
  String get playlistSortOptions => 'Opzioni Ordinamento Playlist';

  @override
  String get resetSort => 'Ripristina Ordinamento';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Rivedi S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Rivedi Playlist';

  @override
  String get noSubtitlesFound => 'Nessun sottotitolo trovato.';

  @override
  String get adminControls => 'Controlli Amministratore';

  @override
  String get impellerRendering => 'Motore di rendering (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller è il moderno renderer GPU di Flutter, per animazioni più fluide e meno scatti. Su alcuni TV box e GPU datate può causare glitch o video nero; in tal caso disattivalo. Automatico sceglie l\'impostazione migliore per il tuo dispositivo. Riavvia Moon TV per applicare la modifica.';

  @override
  String get impellerAuto => 'Automatico';

  @override
  String get impellerOn => 'Attivo';

  @override
  String get impellerOff => 'Disattivo';

  @override
  String get impellerRestartTitle => 'Riavvio necessario';

  @override
  String get impellerRestartMessage =>
      'Moon TV deve riavviarsi per cambiare il motore di rendering. Chiudi l\'app ora, poi riaprila per applicare la modifica.';

  @override
  String get impellerCloseNow => 'Chiudi l\'app ora';

  @override
  String get adminRefreshLibrary => 'Aggiorna Libreria';

  @override
  String get adminRefreshAllLibraries => 'Aggiorna Tutte le Librerie';

  @override
  String get adminRepoSortDateOldest =>
      'Data di Aggiunta (Prima i Meno Recenti)';

  @override
  String get adminRepoSortDateNewest =>
      'Data di Aggiunta (Prima i Più Recenti)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetico (dalla A alla Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetico (dalla Z alla A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Caricamento delle statistiche del server... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Come la sorgente';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 Film';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 Serie TV';

  @override
  String get imdbMostPopularMovies => 'Film Più Popolari su IMDb';

  @override
  String get imdbMostPopularTvShows => 'Serie TV Più Popolari su IMDb';

  @override
  String get imdbLowestRatedMovies => 'Film con Voto Più Basso su IMDb';

  @override
  String get imdbTopEnglishMovies => 'Migliori Film in Inglese su IMDb';

  @override
  String get addToWatchlist => 'Aggiungi alla Watchlist';

  @override
  String get removeFromWatchlist => 'Rimuovi dalla Watchlist';

  @override
  String get watchlistUpdateFailed => 'Impossibile aggiornare la watchlist';

  @override
  String get adminSearchParameters => 'Parametri di Ricerca';

  @override
  String get adminCurrentMetadata => 'Metadati Attuali';

  @override
  String get adminLabelYear => 'Anno';

  @override
  String get adminLabelImdbId => 'ID IMDb';

  @override
  String get adminLabelTmdbMovieId => 'ID film TheMovieDb';

  @override
  String get adminLabelTmdbBoxSetId => 'ID collezione TheMovieDb';

  @override
  String get adminLabelTvdbBoxSetId => 'ID collezione TheTVDB';

  @override
  String get adminLabelTvdbId => 'ID numerico TheTVDB';

  @override
  String get adminLabelTvdbSlug => 'ID slug film TheTVDB';

  @override
  String get adminReplaceImages => 'Sostituisci le immagini esistenti';

  @override
  String get adminBackToSearch => 'Torna ai criteri di ricerca';

  @override
  String get grouping => 'Raggruppamento';

  @override
  String get groupByType => 'Raggruppa per Tipo';

  @override
  String get playlistTypes => 'Tipi di Playlist';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeAudio => 'Audio (Musica)';

  @override
  String get playlistTypeAudiobook => 'Audiolibro';

  @override
  String get playlistTypeBook => 'Libro';

  @override
  String get playlistTypePhoto => 'Foto';

  @override
  String get playlistTypeMixed => 'Miste';

  @override
  String get videoPlaylistsSection => 'Playlist Video';

  @override
  String get audioPlaylistsSection => 'Playlist Audio';

  @override
  String get audiobookPlaylistsSection => 'Playlist Audiolibri';

  @override
  String get bookPlaylistsSection => 'Playlist Libri';

  @override
  String get photoPlaylistsSection => 'Playlist Foto';

  @override
  String get mixedPlaylistsSection => 'Playlist Miste';

  @override
  String get playbackTimeDisplay => 'Orari sulla Barra di Avanzamento';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Scegli quali indicazioni di tempo mostrare attorno alla barra di avanzamento.';

  @override
  String get playbackTimeTotal => 'Durata totale';

  @override
  String get playbackTimeRemaining => 'Tempo rimanente';

  @override
  String get playbackTimeEndsAt => 'Ora di fine';

  @override
  String get playbackTimeElapsed => 'Tempo trascorso';

  @override
  String get playbackTimeVideoSection => 'Lettore Video';

  @override
  String get playbackTimeMusicSection => 'Lettore Musicale';

  @override
  String get playbackTimeSlotDescription =>
      'Scegli cosa mostrare qui, oppure nascondilo.';

  @override
  String get playbackTimeAboveBarLeft => 'Sopra la barra, a sinistra';

  @override
  String get playbackTimeAboveBarCenter => 'Sopra la barra, al centro';

  @override
  String get playbackTimeAboveBarRight => 'Sopra la barra, a destra';

  @override
  String get playbackTimeBelowBarLeft => 'Sotto la barra, a sinistra';

  @override
  String get playbackTimeBelowBarCenter => 'Sotto la barra, al centro';

  @override
  String get playbackTimeBelowBarRight => 'Sotto la barra, a destra';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Scegli cosa mostrare a destra della barra di avanzamento della musica.';

  @override
  String get groupByTitle => 'Raggruppa per';

  @override
  String get groupByDecade => 'Decennio (Anno)';

  @override
  String get groupByParentalRating => 'Classificazione per Età';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Mostra Alfabeto';

  @override
  String get personalRatingStyle => 'Stile della valutazione personale';

  @override
  String get personalRatingThumbs => 'Mi piace / Non mi piace';

  @override
  String get personalRatingStars => '5 stelle';

  @override
  String get personalRatingNumeric => 'Punteggio numerico su 10';

  @override
  String get rate => 'Valuta';

  @override
  String get like => 'Mi piace';

  @override
  String get dislike => 'Non mi piace';

  @override
  String get personalRatingClear => 'Rimuovi valutazione';

  @override
  String get personalRatingRated => 'Valutato';

  @override
  String get personalRatingMine => 'La Mia Valutazione';

  @override
  String get personalRatingSaveFailed => 'Impossibile salvare la valutazione';

  @override
  String get increase => 'Aumenta';

  @override
  String get decrease => 'Diminuisci';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'In Corso';

  @override
  String get filterUnreleased => 'Non Ancora Uscito';

  @override
  String get filterTrailers => 'Trailer';

  @override
  String get filterExtras => 'Contenuti Extra';

  @override
  String get filterThemeSongs => 'Sigle Musicali';

  @override
  String get filterThemeVideos => 'Video Sigla';

  @override
  String get source => 'Fonte';

  @override
  String get years => 'Anni';

  @override
  String get audioLanguage => 'Lingua Audio';

  @override
  String get subtitleLanguage => 'Lingua Sottotitoli';

  @override
  String get clearFilters => 'Cancella Filtri';

  @override
  String get seerrShortcutsRow => 'Sfoglia';

  @override
  String get seerrReleased => 'Uscita';

  @override
  String get seerrMinRating => 'Valutazione Minima';

  @override
  String get seerrMinVotes => 'Voti Minimi';

  @override
  String get seerrOriginalLanguage => 'Lingua Originale';

  @override
  String get seerrRuntime => 'Durata';

  @override
  String get subtitleHdrSeparate => 'Stile HDR Separato';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Il bianco è molto più luminoso in HDR che in SDR, quindi uno stile più tenue qui evita l\'abbagliamento';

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
  String get scrollSensitivity => 'Sensibilità Scorrimento';

  @override
  String get scrollSensitivitySubtitle =>
      'Quanto scorre un singolo scatto della rotella del mouse';

  @override
  String get mediaDetailsAndSpoilers => 'Dettagli Media e Spoiler';

  @override
  String get openTrailersExternally => 'Apri i Trailer in un\'App Esterna';

  @override
  String get openTrailersExternallySubtitle =>
      'I trailer si aprono nell\'app YouTube o nel browser invece che nel player integrato';

  @override
  String get hideDetailsMediaDescription =>
      'Nascondi Descrizione Media nella Pagina Dettagli';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Nasconde il testo descrittivo del film o dell\'episodio.';

  @override
  String get detailUseSeriesThumbnails =>
      'Usa Miniature Serie nella Pagina Dettagli';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Sostituisce tutte le miniature nella pagina dettagli Classica con la miniatura della serie';

  @override
  String get hideHomeMediaDescription =>
      'Nascondi Descrizione Media nella Home';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Nasconde il testo descrittivo del film o dell\'episodio.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Continua a Guardare e Prossimo';

  @override
  String get setupSkip => 'Salta configurazione';

  @override
  String get setupNavbarQuestion => 'Dove deve trovarsi la navigazione?';

  @override
  String get setupMediaBarQuestion =>
      'Come deve apparire la parte superiore della tua Home?';

  @override
  String get setupHomeRowsQuestion => 'Come devono apparire le tue righe?';

  @override
  String get setupDetailQuestion =>
      'Come deve apparire un film o una serie quando lo apri?';

  @override
  String get setupTourQuestion =>
      'Tutto pronto. Ecco cos\'altro c\'è qui dentro.';

  @override
  String get setupStyleClassic => 'Classico';

  @override
  String get setupStyleModern => 'Moderno';

  @override
  String get setupRowsClassicHint =>
      'Compatto. Più righe a schermo contemporaneamente.';

  @override
  String get setupRowsModernHint => 'Schede più grandi con i titoli sotto.';

  @override
  String get setupDetailClassicHint => 'Tutto centrato in un unico blocco.';

  @override
  String get setupDetailModernHint =>
      'Cinematico, con schede per cast e contenuti extra.';

  @override
  String get setupPickALook => 'Scegli uno stile';

  @override
  String get setupTourMoreHeader =>
      'C\'è altro ad aspettarti nelle Impostazioni';

  @override
  String get setupTourBulletRequests => 'Richieste di film e serie';

  @override
  String get setupTourBulletSyncPlay => 'Serate di visione SyncPlay';

  @override
  String get setupTourBulletThemes => 'Temi personalizzati';

  @override
  String get setupTourBulletDownloads => 'Download offline';

  @override
  String get setupTourBulletMore => 'E molto altro ancora';

  @override
  String get runSetupAgain => 'Esegui di nuovo la configurazione';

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
