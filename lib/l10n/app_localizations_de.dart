// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'Kontopräferenzen';

  @override
  String get interfaceLanguage => 'Sprache der App-Oberfläche';

  @override
  String get systemLanguageDefault => 'Systemstandard';

  @override
  String get signIn => 'Anmelden';

  @override
  String get empty => 'leer';

  @override
  String connectingToServer(String serverName) {
    return 'Verbindung zu $serverName wird hergestellt';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Passwort';

  @override
  String get username => 'Benutzername';

  @override
  String get email => 'E-Mail';

  @override
  String get quickConnectInstruction =>
      'Geben Sie diesen Code an einem bereits angemeldeten Client ein:';

  @override
  String get waitingForAuthorization => 'Warte auf Autorisierung...';

  @override
  String get back => 'Zurück';

  @override
  String get serverUnavailable => 'Server nicht erreichbar';

  @override
  String get loginFailed => 'Anmeldung fehlgeschlagen';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Quick Connect nicht verfügbar: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Quick Connect nicht verfügbar ($status): $detail';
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
  String get whosWatching => 'Wer schaut?';

  @override
  String get addUser => 'Benutzer hinzufügen';

  @override
  String get selectServer => 'Server auswählen';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV Version $version';
  }

  @override
  String get savedServers => 'Gespeicherte Server';

  @override
  String get discoveredServers => 'Gefundene Server';

  @override
  String get noneFound => 'Es konnten keine Server automatisch gefunden werden';

  @override
  String get unableToConnectToServer => 'Verbindung zum Server fehlgeschlagen';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Server hinzufügen';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Server entfernen';

  @override
  String removeServerConfirmation(String serverName) {
    return '\"$serverName\" von den gespeicherten Servern entfernen?';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get remove => 'Entfernen';

  @override
  String get connectToServer => 'Mit Server verbinden';

  @override
  String get serverAddress => 'Serveradresse';

  @override
  String get serverAddressHint => 'https://dein-server.example.com';

  @override
  String get connect => 'Verbinden';

  @override
  String get secureStorageUnavailable => 'Sicherer Speicher nicht verfügbar';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV konnte nicht auf den Schlüsselbund Ihres Systems zugreifen. Sie können sich trotzdem anmelden, aber die sichere Speicherung des Anmeldetokens ist möglicherweise erst verfügbar, wenn der Schlüsselbund entsperrt wurde.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'App-Theme';

  @override
  String get detailScreenStyle => 'Layout der Mediendetails';

  @override
  String get detailScreenStyleSubtitle =>
      '„Klassisch“ ist das ursprüngliche zentrierte Moon TV-Layout.\n„Modern“ ist ein responsives, filmisches Layout.';

  @override
  String get detailScreenStyleMoonfin => 'Klassisch';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get expandedTabs => 'Erweiterte Tabs';

  @override
  String get expandedTabsSubtitle =>
      'Tab-Inhalte beim Wechseln zwischen den Tabs automatisch anzeigen. Deaktivieren, um jeden Tab manuell zu öffnen und zu schließen.';

  @override
  String get showTechnicalDetails => 'Technische Details anzeigen?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Codec-, Auflösungs- und Stream-Informationen in der Banner-Zusammenfassung anzeigen.';

  @override
  String get recommendationSystem => 'Empfehlungssystem';

  @override
  String get recommendationSystemSubtitle =>
      'Verwenden Sie den lokalen Bibliotheksalgorithmus „Moon TV Empfehlungen“ oder die Online-Ähnlichkeitswerte von TMDb. Hinweis: Für Online-Empfehlungen muss Entdecken eingerichtet sein.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Empfehlungen';

  @override
  String get recommendationSystemTmdb => 'TMDb Ähnlichkeit';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Altersfreigabe für Empfehlungen begrenzen?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Empfehlungen von Moon TV anhand der Altersfreigabe der empfohlenen Inhalte begrenzen';

  @override
  String get interfaceStyle => 'Darstellungsstil';

  @override
  String get interfaceStyleSubtitle =>
      '\"Automatisch\" passt sich an Ihr Gerät an. Wählen Sie Apple oder Material, um einen bestimmten Darstellungsstil festzulegen.';

  @override
  String get interfaceStyleAutomatic => 'Automatisch';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Layout der Benutzeroberfläche';

  @override
  String get interfaceLayoutSubtitle =>
      'Überschreibt das automatisch erkannte Layout, wenn Ihr Gerät falsch erkannt wurde. Starten Sie Moon TV neu, damit die Änderungen wirksam werden.';

  @override
  String get interfaceLayoutAutomatic => 'Automatisch';

  @override
  String get interfaceLayoutTv => 'Fernseher';

  @override
  String get interfaceLayoutDesktop => 'Desktop';

  @override
  String get interfaceLayoutPhone => 'Smartphone';

  @override
  String get glassQuality => 'Qualität des Glaseffekts';

  @override
  String get oledMode => 'OLED Modus';

  @override
  String get oledModeSubtitle =>
      'Tiefere Schwarztöne und sattere Grafiken. Besonders gut auf OLED-Displays.';

  @override
  String get oledModeSubtle => 'Dezent';

  @override
  String get oledModeVivid => 'Lebhaft';

  @override
  String get glassQualitySubtitle =>
      '\"Automatisch\" wählt den besten Glaseffekt für dieses Gerät. \"Voll\" verwendet starke Unschärfe, \"Verringert\" nutzt einen einfachen Glaseffekt und spart GPU-Leistung.';

  @override
  String get glassQualityAuto => 'Automatisch';

  @override
  String get glassQualityFull => 'Voll';

  @override
  String get glassQualityReduced => 'Verringert';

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
      'Passe das Design vollständig an und wähle zwischen einer an Apple oder Material angelehnten Oberfläche.';

  @override
  String get customThemeTitle => 'Benutzerdefiniertes Design';

  @override
  String get customThemeSubtitle =>
      'Benutzerdefinierte Designs verändern das Erscheinungsbild von Moon TV. Wählen Sie die Option, die am besten zu Ihrem Stil passt.';

  @override
  String get keyboardPreferSystemIme => 'Bevorzugen der Systemtastatur';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Nutze zur Texteingabe standardmäßig die Eingabemethode des Gerätes';

  @override
  String get controller => 'Controller-Einstellungen';

  @override
  String get gamepadNavigation => 'Steuerung mit Gamepad';

  @override
  String get gamepadNavigationDescription =>
      'Ermöglicht die Navigation und Auswahl von Elementen mit einem verbundenen Gamepad.';

  @override
  String get themeMoonfin => 'Klassisch';

  @override
  String get themeMoonfinSubtitle => 'Der ursprüngliche, schlichte Standard.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave-Stil mit magentafarbenem Leuchten, cyanfarbenem Text und stärkerem Chroma-Kontrast';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Liquid-Glass-Stil mit fließendem Übergang und Apple-mäßig blauem Akzent';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro-Pixelart-Stil mit kräftiger Palette, klobigen Rändern, harten Schlagschatten und Pixelschrift';

  @override
  String get embyConnectSignInSubtitle =>
      'Melde dich mit deinem Emby-Connect-Konto an';

  @override
  String get emailOrUsername => 'E-Mail oder Benutzername';

  @override
  String get selectAServer => 'Server auswählen';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get noLinkedServers =>
      'Keine Server mit diesem Emby-Connect-Konto verknüpft';

  @override
  String get invalidEmbyConnectCredentials =>
      'Ungültige Emby-Connect-Anmeldedaten';

  @override
  String get invalidEmbyConnectLogin =>
      'Ungültiger Emby-Connect-Benutzername oder Passwort';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server unterstützt keinen Emby-Connect-Austausch';

  @override
  String get embyConnectNetworkError =>
      'Netzwerkfehler beim Kontaktieren von Emby Connect oder dem ausgewählten Server';

  @override
  String get loadingLinkedServers => 'Lade verknüpfte Server...';

  @override
  String get connectingToServerEllipsis =>
      'Verbindung zum Server wird hergestellt...';

  @override
  String get noReachableAddress => 'Keine erreichbare Adresse angegeben';

  @override
  String get invalidServerExchangeResponse =>
      'Der Server hat eine ungültige Antwort zurückgegeben';

  @override
  String unableToConnectTo(String target) {
    return 'Es kann keine Verbindung zu $target hergestellt werden.';
  }

  @override
  String get exitApp => 'Moon TV beenden?';

  @override
  String get exitAppConfirmation => 'Möchtest du die App beenden?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Beenden';

  @override
  String get gameMenu => 'Menü';

  @override
  String get gamePaused => 'Pausiert';

  @override
  String get gameSaveState => 'Spielstand speichern';

  @override
  String get games => 'Spiele';

  @override
  String get gameLoadState => 'Spielstand laden';

  @override
  String get gameFastForward => 'Schnellvorlauf';

  @override
  String get gameEmulatorSettings => 'Emulator-Einstellungen';

  @override
  String get gameNoCoreOptions =>
      'Dieser Core bietet keine einstellbaren Optionen.';

  @override
  String get gameHoldToOpenMenu => 'Zum Öffnen des Menüs gedrückt halten';

  @override
  String get gamePlaybackUnsupported =>
      'Spiele werden auf diesem Gerät noch nicht unterstützt.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded =>
      'Keine Startseiten-Zeilen konnten geladen werden';

  @override
  String get noHomeRowsHint =>
      'Versuche, die Seite neu zu laden, oder verringere die Anzahl aktiver Bereiche.';

  @override
  String get retryHomeRows => 'Versuche, Startseiten-Zeilen erneut zu laden';

  @override
  String get guide => 'TV-Programminfo';

  @override
  String get recordings => 'Aufnahmen';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'TV-Zeitplan';

  @override
  String get noItemsFound => 'Keine Inhalte gefunden';

  @override
  String get home => 'Startseite';

  @override
  String get browseAll => 'Alles durchsuchen';

  @override
  String get genres => 'Genres';

  @override
  String get collectionPlaceholder => 'Sammlungsinhalte werden hier angezeigt';

  @override
  String get browseByLetter => 'Nach Alphabet durchsuchen';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Alphabetische Übersicht wird hier angezeigt';

  @override
  String get suggestions => 'Vorschläge';

  @override
  String get suggestionsPlaceholder =>
      'Vorgeschlagene Inhalte werden hier angezeigt';

  @override
  String get failedToLoadLibraries =>
      'Bibliotheken konnten nicht geladen werden';

  @override
  String get noLibrariesFound => 'Keine Bibliotheken gefunden';

  @override
  String get library => 'Bibliothek';

  @override
  String get displaySettings => 'Anzeigeeinstellungen';

  @override
  String get allGenres => 'Alle Genres';

  @override
  String get noGenresFound => 'Keine Genres gefunden';

  @override
  String failedToLoadFolderError(String error) {
    return 'Ordner konnte nicht geladen werden: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Dieser Ordner ist leer';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Inhalte',
      one: '1 Inhalt',
    );
    return '$_temp0';
  }

  @override
  String get failedToLoadFavorites => 'Favoriten konnten nicht geladen werden';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get noFavoritesYet => 'Noch keine Favoriten';

  @override
  String get favorites => 'Favoriten';

  @override
  String totalCountItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Inhalte',
      one: '1 Inhalt',
    );
    return '$_temp0';
  }

  @override
  String get continuing => 'Wird fortgesetzt';

  @override
  String get ended => 'Beendet';

  @override
  String get sortAndFilter => 'Sortieren & Filtern';

  @override
  String get sortBy => 'Sortieren nach';

  @override
  String get display => 'Anzeige';

  @override
  String get small => 'Klein';

  @override
  String get medium => 'Mittel';

  @override
  String get large => 'Groß';

  @override
  String get scrollDirection => 'Scrollrichtung';

  @override
  String get scrollDirectionVertical => 'Vertikal';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name – Genres';
  }

  @override
  String get views => 'Ansichten';

  @override
  String get albums => 'Alben';

  @override
  String get albumArtists => 'Alben-Interpreten';

  @override
  String get artists => 'Interpreten';

  @override
  String get bookmarks => 'Lesezeichen';

  @override
  String get noSavedBookmarks =>
      'Noch keine gespeicherten Lesezeichen für diesen Titel.';

  @override
  String get openBook => 'Buch öffnen';

  @override
  String get chapter => 'Kapitel';

  @override
  String get page => 'Seite';

  @override
  String get bookmark => 'Lesezeichen';

  @override
  String get justNow => 'Gerade eben';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten',
      one: '1 Minute',
    );
    return 'Vor $_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stunden',
      one: '1 Stunde',
    );
    return 'Vor $_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tagen',
      one: '1 Tag',
    );
    return 'Vor $_temp0';
  }

  @override
  String get discoverySubjects => 'Themen zum Entdecken';

  @override
  String get pickDiscoverySubjects =>
      'Wähle aus, welche Themen-Feeds in \"Entdecken\" angezeigt werden.';

  @override
  String get apply => 'Anwenden';

  @override
  String get openLink => 'Link öffnen';

  @override
  String get scanWithYourPhone => 'Scanne den QR-Code mit dem Smartphone';

  @override
  String get audiobookGenres => 'Hörbuch-Genres';

  @override
  String get pickAudiobookGenres =>
      'Wähle aus, welche Genres in \"Hörbücher entdecken\" angezeigt werden.';

  @override
  String get discoverAudiobooks => 'Hörbücher entdecken';

  @override
  String get librivoxDescription => 'Beliebte freie Hörbücher von LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count Titel';
  }

  @override
  String get scrollLeft => 'Nach links scrollen';

  @override
  String get scrollRight => 'Nach rechts scrollen';

  @override
  String get scrollToTop => 'Nach oben scrollen';

  @override
  String get couldNotLoadGenre =>
      'Dieses Genre konnte gerade nicht geladen werden.';

  @override
  String get continueReading => 'Weiterlesen';

  @override
  String get savedHighlights => 'Gespeicherte Markierungen';

  @override
  String get continueListening => 'Weiterhören';

  @override
  String get listen => 'Anhören';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get failedToLoadLibrary => 'Bibliothek konnte nicht geladen werden';

  @override
  String get popularNow => 'Aktuell beliebt';

  @override
  String get savedForLater => 'Für später vorgemerkt';

  @override
  String get topListens => 'Viel gehört';

  @override
  String get unreadDiscoveries => 'Ungelesene Entdeckungen';

  @override
  String get pickUpAgain => 'Wieder aufnehmen';

  @override
  String get bookHighlightsDescription =>
      'Deine Bücher mit Markierungen, Favoriten oder Lesefortschritt.';

  @override
  String get handPickedFromLibrary => 'Handverlesen aus deiner Bibliothek.';

  @override
  String get handPickedFromListeningQueue =>
      'Handverlesen aus deiner Hörwarteschlange.';

  @override
  String get booksWithHighlights =>
      'Bücher mit Markierungen, Favoriten oder Lesefortschritt.';

  @override
  String get jumpBackNarration =>
      'Setze das Anhören fort, ohne lange suchen zu müssen, wo.';

  @override
  String get unreadBooksReady =>
      'Ungelesene Bücher, verfügbar für die nächste ruhige Gelegenheit.';

  @override
  String get quickAccessFavorites =>
      'Schnellzugriff auf die Bücher, zu denen du immer wieder zurückkehrst.';

  @override
  String get searchAudiobooks => 'Hörbücher suchen';

  @override
  String get searchYourLibrary => 'Die Bibliothek durchsuchen';

  @override
  String get pickUpStory =>
      'Setze mit der Handlung fort, wo du zuletzt aufgehört hast';

  @override
  String get savedPlacesChapters =>
      'Deine gespeicherten Stellen und nicht beendete Kapitel';

  @override
  String authorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Autoren',
      one: '1 Autor',
    );
    return '$_temp0';
  }

  @override
  String genresCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Genres',
      one: '1 Genre',
    );
    return '$_temp0';
  }

  @override
  String percentCompleted(int percent) {
    return 'Zu $percent% beendet';
  }

  @override
  String get readyWhenYouAre => 'Bereit, wenn du es bist';

  @override
  String get details => 'Details';

  @override
  String get listeningRoom => 'Hörbücher';

  @override
  String get bookmarksAndProgress => 'Lesezeichen & Fortschritt';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count Titel für Durchsuchen mit Fokus aufs Lesen angeordnet.';
  }

  @override
  String get titles => 'Titel';

  @override
  String get allTitles => 'Alle Titel';

  @override
  String get authors => 'Autoren';

  @override
  String get browseByAuthor => 'Nach Autor durchsuchen';

  @override
  String get browseByGenre => 'Nach Genre durchsuchen';

  @override
  String get discover => 'Entdecken';

  @override
  String get trendingTitlesOpenLibrary =>
      'Aktuelle Titel nach Thema von Open Library.';

  @override
  String get noBookmarkedItems =>
      'Noch keine mit Lesezeichen versehenen Inhalte';

  @override
  String get nothingMatchesSection =>
      'Keine zu diesem Bereich passenden Inhalte gefunden; wechsle zu einen anderen Tab oder warte ggf. auf Synchronisierung der Bibliothek.';

  @override
  String noLabelFound(String label) {
    return 'Nichts ($label) gefunden';
  }

  @override
  String get folder => 'Ordner';

  @override
  String get filters => 'Filter';

  @override
  String get readingStatus => 'Lesestatus';

  @override
  String get playedStatus => 'Wiedergabestatus';

  @override
  String get readStatus => 'Gelesen';

  @override
  String get watched => 'Gesehen';

  @override
  String get unwatched => 'Ungesehen';

  @override
  String get seriesStatus => 'Serienstatus';

  @override
  String get allLibraries => 'Alle Bibliotheken';

  @override
  String get books => 'Bücher';

  @override
  String get latestBooks => 'Neueste Bücher';

  @override
  String get latestAudiobooks => 'Neueste Hörbücher';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher',
      one: '1 Buch',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Buch';

  @override
  String get bookFormatAudiobook => 'Hörbuch';

  @override
  String bookPercentRead(int percent) {
    return '$percent% gelesen';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Noch $time';
  }

  @override
  String get bookHeroRead => 'Lesen';

  @override
  String get bookHeroListen => 'Anhören';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Autor unbekannt';

  @override
  String get uncategorized => 'Nicht kategorisiert';

  @override
  String get overview => 'Übersicht';

  @override
  String get noLibrivoxDescription =>
      'Für diesen Titel ist keine Beschreibung von LibriVox verfügbar.';

  @override
  String get readers => 'Sprecher';

  @override
  String get openLinks => 'Links öffnen';

  @override
  String get librivoxPage => 'LibriVox-Seite';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS-Feed';

  @override
  String get downloadZip => 'ZIP-Datei herunterladen';

  @override
  String sectionCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Abschnitte',
      one: '1 Abschnitt',
    );
    return '$_temp0';
  }

  @override
  String get noOpenLibraryOverview =>
      'Für diesen Titel ist keine Übersicht von Open Library verfügbar.';

  @override
  String get subjects => 'Themen';

  @override
  String get all => 'Alle';

  @override
  String booksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bücher',
      one: '1 Buch',
    );
    return '$_temp0';
  }

  @override
  String get couldNotLoadSubject =>
      'Dieses Thema konnte gerade nicht geladen werden.';

  @override
  String get audiobookDetails => 'Hörbuch-Details';

  @override
  String authorsCountTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Autoren',
      one: '1 Autor',
    );
    return '$_temp0';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hörbücher',
      one: '1 Hörbuch',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Titelliste';

  @override
  String get itemListPlaceholder => 'Die Liste der Inhalte wird hier angezeigt';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Löschen';

  @override
  String get save => 'Speichern';

  @override
  String get moreLikeThis => 'Mehr ähnliche Inhalte';

  @override
  String get castAndCrew => 'Besetzung & Crew';

  @override
  String get collection => 'Sammlung';

  @override
  String get episodes => 'Episoden';

  @override
  String get seasons => 'Staffeln';

  @override
  String get chapters => 'Kapitel';

  @override
  String get features => 'Extras';

  @override
  String get movies => 'Filme';

  @override
  String get musicVideos => 'Musikvideos';

  @override
  String get series => 'Serien';

  @override
  String get other => 'Sonstige';

  @override
  String get discography => 'Diskografie';

  @override
  String get similarArtists => 'Ähnliche Interpreten';

  @override
  String get tableOfContents => 'Inhaltsverzeichnis';

  @override
  String get tracklist => 'Titelliste';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Biografie';

  @override
  String get authorDetails => 'Details zum Autor';

  @override
  String get noOverviewAvailable =>
      'Für diesen Titel ist keine Übersicht verfügbar.';

  @override
  String get noBiographyAvailable =>
      'Für diesen Autor ist keine Biografie verfügbar.';

  @override
  String get noBooksFound => 'Keine Bücher von diesem Autor gefunden.';

  @override
  String get unableToLoadAuthorDetails =>
      'Details zum Autor konnten nicht geladen werden.';

  @override
  String firstPublished(int year) {
    return 'Erstveröffentlichung: $year';
  }

  @override
  String published(int year) {
    return 'Veröffentlichung: $year';
  }

  @override
  String get publicationDateUnknown => 'Veröffentlichungsdatum unbekannt';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Staffeln',
      one: '1 Staffel',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Endet um $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Inhalte';

  @override
  String get extras => 'Extras';

  @override
  String get behindTheScenes => 'Hinter den Kulissen';

  @override
  String get deletedScenes => 'Gelöschte Szenen';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Interviews';

  @override
  String get scenes => 'Szenen';

  @override
  String get shorts => 'Kurzfilme';

  @override
  String timeRemaining(String time) {
    return 'Noch $time';
  }

  @override
  String endsIn(String time) {
    return 'verbleibend: $time';
  }

  @override
  String get view => 'Ansehen';

  @override
  String get resumeReading => 'Weiterlesen';

  @override
  String get read => 'Lesen';

  @override
  String resumeFrom(String position) {
    return 'Fortsetzen ab $position';
  }

  @override
  String get startOver => 'Am Anfang beginnen';

  @override
  String get restart => 'Neu starten';

  @override
  String get readOffline => 'Offline lesen';

  @override
  String get playOffline => 'Offline abspielen';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Untertitel';

  @override
  String get version => 'Version';

  @override
  String get cast => 'Übertragen auf';

  @override
  String get castMembers => 'Mitwirkende';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Durchgelesen';

  @override
  String get unread => 'Ungelesen';

  @override
  String get favorited => 'Favorisiert';

  @override
  String get favorite => 'Favorisieren';

  @override
  String get playlist => 'Wiedergabeliste';

  @override
  String get downloaded => 'Heruntergeladen';

  @override
  String get finalizingDownload => 'Fertigstellung…';

  @override
  String get queuedDownload => 'Warteschlange';

  @override
  String get downloadAll => 'Alle herunterladen';

  @override
  String get download => 'Herunterladen';

  @override
  String get deleteDownloaded => 'Heruntergeladene löschen';

  @override
  String get goToSeries => 'Zur gesamten Serie';

  @override
  String get editMetadata => 'Metadaten bearbeiten';

  @override
  String get less => 'Weniger anzeigen';

  @override
  String get more => 'Mehr anzeigen';

  @override
  String get deleteItem => 'Inhalt löschen';

  @override
  String get deletePlaylist => 'Wiedergabeliste löschen';

  @override
  String get deletePlaylistMessage =>
      'Diese Wiedergabeliste vom Server löschen?';

  @override
  String get deleteItemMessage => 'Diesen Inhalt vom Server löschen?';

  @override
  String get failedToDeletePlaylist =>
      'Wiedergabeliste konnte nicht gelöscht werden';

  @override
  String get failedToDeleteItem => 'Inhalt konnte nicht gelöscht werden';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Löschen fehlgeschlagen mit folgendem Fehler: $error';
  }

  @override
  String get renamePlaylist => 'Wiedergabeliste umbenennen';

  @override
  String get playlistName => 'Name der Wiedergabeliste';

  @override
  String get deleteDownloadedAlbum => 'Heruntergeladenes Album löschen';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Heruntergeladene Titel für Album \"$title\" löschen?';
  }

  @override
  String get downloadedTracksDeleted => 'Heruntergeladene Titel gelöscht';

  @override
  String get downloadedTracksDeleteFailed =>
      'Einige heruntergeladene Titel konnten nicht gelöscht werden';

  @override
  String get noTracksLoaded => 'Keine Titel geladen';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Keine $itemLabel für den Download geladen';
  }

  @override
  String downloadingTitle(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Inhalte',
      one: '1 Inhalt',
    );
    return '$title ($_temp0) wird heruntergeladen...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Soll \"$name\" wirklich vom Server gelöscht werden? Diese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String get itemDeleted => 'Inhalt gelöscht';

  @override
  String get noPlayableTrailerFound => 'Kein abspielbarer Trailer gefunden.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Buchformat nicht unterstützt: .$extension';
  }

  @override
  String get audioTrack => 'Audiospur';

  @override
  String get subtitleTrack => 'Untertitelspur';

  @override
  String get none => 'Keine';

  @override
  String get downloadSubtitlesLabel => 'Untertitel herunterladen...';

  @override
  String get searchOpenSubtitlesPlugin => 'Mit dem OpenSubtitles-Plugin suchen';

  @override
  String get downloadSubtitles => 'Untertitel herunterladen';

  @override
  String get searchingSubtitles => 'Suche nach passenden Untertiteln…';

  @override
  String get downloadingSubtitle => 'Lade passende Untertitel herunter…';

  @override
  String get selectedSubtitleInvalid =>
      'Die ausgewählten Untertitel sind ungültig.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Untertitel heruntergeladen und ausgewählt: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Untertitel wurden heruntergeladen. Bevor sie verfügbar sind, muss der Jellyfin-Server den Inhalt aktualisieren, was einen Moment dauern kann.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Für $language wurden keine Remote-Untertitel gefunden.';
  }

  @override
  String get selectVersion => 'Version auswählen';

  @override
  String versionNumber(int number) {
    return 'Version $number';
  }

  @override
  String get downloadAllQuality => 'Alle herunterladen — Qualität';

  @override
  String get downloadQuality => 'Downloadqualität';

  @override
  String get originalFileNoReencoding =>
      'Originaldatei, ohne Neu-/Transkodierung';

  @override
  String get originalFilesNoReencoding =>
      'Originaldateien, ohne Neu-/Transkodierung';

  @override
  String get noEpisodesLoaded => 'Keine Episoden geladen';

  @override
  String downloadingItem(String name, String quality) {
    return '$name (Qualität: $quality) wird heruntergeladen...';
  }

  @override
  String get deleteDownloadedFiles => 'Heruntergeladene Dateien löschen';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Lokale Dateien für $typeLabel löschen?\n\nDadurch wird Speicherplatz frei. Die Inhalte können bei Bedarf erneut heruntergeladen werden.';
  }

  @override
  String get downloadedFilesDeleted => 'Heruntergeladene Dateien gelöscht';

  @override
  String get failedToDeleteFiles => 'Dateien konnten nicht gelöscht werden';

  @override
  String get deleteFiles => 'Dateien löschen';

  @override
  String get director => 'REGIE';

  @override
  String get starring => 'Mit';

  @override
  String get directors => 'REGIE';

  @override
  String get writer => 'DREHBUCH';

  @override
  String get writers => 'DREHBUCH';

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count weitere';
  }

  @override
  String totalEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Episoden',
      one: '1 Episode',
    );
    return '$_temp0';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Episode $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Kapitel $number';
  }

  @override
  String trackCount(int count) {
    return '$count Titel';
  }

  @override
  String chapterCount(int count) {
    return '$count Kapitel';
  }

  @override
  String born(String date) {
    return 'Geboren: $date';
  }

  @override
  String died(String date) {
    return 'Verstorben: $date';
  }

  @override
  String age(int age) {
    return 'Alter: $age';
  }

  @override
  String get showLess => 'Weniger anzeigen';

  @override
  String get readMore => 'Mehr anzeigen';

  @override
  String get shuffle => 'Zufallswiedergabe';

  @override
  String get shuffleAll => 'Alle Zufällig wiedergeben';

  @override
  String get shuffleAllMusic => 'Alle Musik zufällig abspielen';

  @override
  String get carSignInPrompt =>
      'Melden Sie sich auf Ihrem Telefon bei Moon TV an';

  @override
  String get carServerUnreachable => 'Server nicht erreichbar';

  @override
  String downloadsCount(int count) {
    return '$count-mal heruntergeladen';
  }

  @override
  String get perfectMatch => 'Exakte Übereinstimmung';

  @override
  String get aiTranslated => 'KI unterstütze Übersetzung';

  @override
  String get machineTranslated => 'Maschinell übersetzt';

  @override
  String get hearingImpaired => 'Für Hörgeschädigte';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String channelsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kanäle',
      one: '1 Kanal',
    );
    return '$_temp0';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Remote-Untertitel $action erfordert die Jellyfin Untertitelverwaltungsberechtigung für diesen Benutzer.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return '„$action“ für Untertitel ist fehlgeschlagen: Dieser Titel wurde nicht gefunden.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Remote-Untertitel $action fehlgeschlagen: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return '„$action“ für Untertitel hat gerade nicht geklappt. Versuchen Sie es gleich noch einmal.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Remote-Untertitel $action fehlgeschlagen.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'alle heruntergeladenen Episoden für \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'alle heruntergeladenen Episoden in dieser Staffel';

  @override
  String get stillWatching => 'Noch da?';

  @override
  String get unableToLoadTrailerStream =>
      'Trailer-Stream konnte nicht geladen werden.';

  @override
  String get trailerTimedOut => 'Zeitüberschreitung beim Laden des Trailers.';

  @override
  String get playbackFailedForTrailer =>
      'Wiedergabe für diesen Trailer fehlgeschlagen.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Abspielen auf anderen Geräten ist während der Offline-Wiedergabe nicht verfügbar.';

  @override
  String castActionFailed(String label, String error) {
    return '$label Aktion fehlgeschlagen: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Lautstärke auf dem Wiedergabegerät konnte nicht eingestellt werden: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Steuerung';
  }

  @override
  String get deviceVolume => 'Gerätelautstärke';

  @override
  String get unavailable => 'Nicht verfügbar';

  @override
  String get syncPosition => 'Position synchronisieren';

  @override
  String stopCast(String label) {
    return '$label stoppen';
  }

  @override
  String get queueIsEmpty => 'Die Warteschlange ist leer';

  @override
  String trackNumber(int number) {
    return 'Titel $number';
  }

  @override
  String get remotePlayback => 'Remote-Wiedergabe';

  @override
  String get castingToGoogleCast => 'Abspielen über Google Cast';

  @override
  String get castingViaAirPlay => 'Abspielen über AirPlay';

  @override
  String get castingViaDlna => 'Abspielen über DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds Sekunde(n)';
  }

  @override
  String get longPressToUnlock => 'Zum Entsperren lange drücken';

  @override
  String get off => 'Aus';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automatisch';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbit/s';
  }

  @override
  String get bitrateOverride => 'manuell überschriebene Bitrate';

  @override
  String get audioDelay => 'Audioverzögerung';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Untertitelverzögerung';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get playbackInformation => 'Wiedergabeinformationen';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Wiedergabe';

  @override
  String get playMethod => 'Wiedergabemethode';

  @override
  String get directPlay => 'Direct Play';

  @override
  String get transcoding => 'Transkodierung';

  @override
  String get transcodeReasons => 'Gründe für Transkodierung';

  @override
  String get player => 'Player';

  @override
  String get container => 'Container';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Auflösung';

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
  String get videoBitrate => 'Video-Bitrate';

  @override
  String get track => 'Spur';

  @override
  String get channels => 'Kanäle';

  @override
  String get audioBitrate => 'Audio-Bitrate';

  @override
  String get sampleRate => 'Abtastrate';

  @override
  String get format => 'Format';

  @override
  String get type => 'Art';

  @override
  String get external => 'Extern';

  @override
  String get embedded => 'Eingebettet';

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
    return 'Sitzungsfehler ($protocol)';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Buchdetails konnten nicht geladen werden: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB-Darstellung in der App ist auf dieser Plattform noch nicht verfügbar.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Dieses Format (.$extension) kann noch nicht in-App dargestellt werden.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Eingebettete Darstellung von Dokumenten ist auf dieser Plattform nicht verfügbar.';

  @override
  String get couldNotOpenExternalViewer =>
      'Externes Anzeigeprogramm konnte nicht geöffnet werden.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Fehler beim Öffnen des In-App-Readers: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Lesezeichen wurde bereits unter $label gespeichert.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Lesezeichen hinzugefügt: $label';
  }

  @override
  String get noBookmarksYet =>
      'Noch keine Lesezeichen.\nTippe beim Lesen auf das Lesezeichen-Symbol, um deine Position zu speichern.';

  @override
  String get noTableOfContentsAvailable => 'Kein Inhaltsverzeichnis verfügbar';

  @override
  String pageLabel(int number) {
    return 'Seite $number';
  }

  @override
  String get position => 'Position';

  @override
  String get bookReader => 'Buch-Reader';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return 'Zu $percent% gelesen';
  }

  @override
  String get updating => 'Wird aktualisiert...';

  @override
  String get markUnread => 'Als ungelesen markieren';

  @override
  String get markAsRead => 'Als gelesen markieren';

  @override
  String get reloadReader => 'Reader neu laden';

  @override
  String get noPagesFound => 'Keine Seiten gefunden.';

  @override
  String get failedToDecodePageImage =>
      'Seitenbild konnte nicht dekodiert werden.';

  @override
  String resetZoom(String zoom) {
    return 'Zoom zurücksetzen (${zoom}x)';
  }

  @override
  String get singlePage => 'Einzelseite';

  @override
  String get twoPageSpread => 'Doppelseite';

  @override
  String get addBookmark => 'Lesezeichen hinzufügen';

  @override
  String get bookmarksEllipsis => 'Lesezeichen...';

  @override
  String get markedAsRead => 'Als gelesen markiert';

  @override
  String get markedAsUnread => 'Als ungelesen markiert';

  @override
  String failedToUpdateReadState(String error) {
    return 'Lesestatus konnte nicht aktualisiert werden: $error';
  }

  @override
  String get themeSystem => 'Theme: System';

  @override
  String get themeLight => 'Theme: Hell';

  @override
  String get themeDark => 'Theme: Dunkel';

  @override
  String get themeSepia => 'Theme: Sepia';

  @override
  String get invertColorsFixedLayout => 'Farben invertieren (festes Layout)';

  @override
  String get invertColorsPdf => 'Farben invertieren (PDF)';

  @override
  String get preparingInAppReader => 'In-App-Reader wird vorbereitet...';

  @override
  String get pdfDataNotAvailable => 'PDF-Daten nicht verfügbar.';

  @override
  String get readerFallbackModeActive => 'Reader-Fallbackmodus aktiv';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Auf dieser Plattform kann das Programm zur eingebetteten Dokumentenanzeige für $extension-Dateien nicht ausgeführt werden.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Verwenden Sie „Reader neu laden“, nachdem Sie zu einer unterstützten Plattform (Android, iOS oder macOS) gewechselt haben.';

  @override
  String get openExternally => 'Extern öffnen';

  @override
  String get noEpubChaptersFound => 'Keine EPUB-Kapitel gefunden.';

  @override
  String get readerNotReady => 'Reader nicht bereit.';

  @override
  String get seriesRecordings => 'Aufnahmen von TV-Serien';

  @override
  String get now => 'Jetzt';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Nachrichten';

  @override
  String get kids => 'Kinder';

  @override
  String get premiere => 'Premiere';

  @override
  String get guideTimeline => 'Programminfo-Zeitleiste';

  @override
  String failedToLoadGuide(String error) {
    return 'Programminfo konnte nicht geladen werden: $error';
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
  String get noChannelsFound => 'Keine TV-Kanäle gefunden';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'LIVE';

  @override
  String guideNextProgram(String time, String title) {
    return 'Danach: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Noch $minutes Min.';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Noch $hours Std.';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Noch $hours Std. $minutes Min.';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Aus Favoriten-Kanälen entfernt';

  @override
  String get addedToFavoriteChannels => 'Zu Favoriten-Kanälen hinzugefügt';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Favoriten-Kanal konnte nicht aktualisiert werden';

  @override
  String get unfavoriteChannel => 'Kanal aus Favoriten entfernen';

  @override
  String get favoriteChannel => 'Kanal zu Favoriten hinzufügen';

  @override
  String get record => 'Aufnehmen';

  @override
  String get cancelRecordingAction => 'Aufnahme abbrechen';

  @override
  String get programSetToRecord => 'Programm zur Aufnahme markiert';

  @override
  String get recordingCancelled => 'Aufnahme abgebrochen';

  @override
  String get unableToCreateRecording => 'Aufnahme kann nicht erstellt werden';

  @override
  String get recordSeries => 'Alle Folgen dieser Serie aufnehmen';

  @override
  String get seriesSetToRecord => 'Serienaufnahme wurde geplant';

  @override
  String get seriesRecordingCancelled => 'Serienaufnahme wurde abgebrochen';

  @override
  String get unableToCreateSeriesRecording => 'Serienaufnhame fehlgeschlagen';

  @override
  String get watch => 'Ansehen';

  @override
  String get close => 'Schließen';

  @override
  String failedToPlayChannel(String name) {
    return '$name konnte nicht abgespielt werden';
  }

  @override
  String get failedToLoadRecordings => 'Aufnahmen konnten nicht geladen werden';

  @override
  String get scheduledInNext24Hours => 'Für die nächsten 24 Stunden geplant';

  @override
  String get recentRecordings => 'Letzte Aufnahmen';

  @override
  String get tvSeries => 'TV-Serien';

  @override
  String get failedToLoadSchedule => 'Zeitplan konnte nicht geladen werden';

  @override
  String get noScheduledRecordings => 'Keine geplanten Aufnahmen';

  @override
  String get cancelRecording => 'Aufnahme abbrechen?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Geplante Aufnahme von \"$name\" abbrechen?';
  }

  @override
  String get no => 'Nein';

  @override
  String get yesCancel => 'Ja, abbrechen';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording =>
      'Aufnahme konnte nicht abgebrochen werden';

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
      'Aufnahmen von Serien konnten nicht geladen werden';

  @override
  String get noSeriesRecordings => 'Keine Aufnahmen von Serien';

  @override
  String get cancelSeriesRecording => 'Aufnahme der Serie abbrechen';

  @override
  String get cancelSeriesRecordingQuestion => 'Aufnahme der Serie abbrechen?';

  @override
  String stopRecordingName(String name) {
    return 'Aufnahme von \"$name\" beenden?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Aufnahme der Serie konnte nicht abgebrochen werden';

  @override
  String get searchThisLibrary => 'Bibliothek durchsuchen...';

  @override
  String get searchEllipsis => 'Suchen...';

  @override
  String noResultsForQuery(String query) {
    return 'Keine Suchergebnisse für \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Suche fehlgeschlagen: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Entdecken-Kontotyp';

  @override
  String get jellyfinAccount => 'Serverkonto';

  @override
  String get localAccount => 'Lokal';

  @override
  String get savedMedia => 'Gespeicherte Medien';

  @override
  String get tvShows => 'TV-Sendungen';

  @override
  String get music => 'Musik';

  @override
  String get musicAlbums => 'Musikalben';

  @override
  String get noMediaInFilter =>
      'Keine Medien entsprechend dieser Filterkriterien';

  @override
  String get noDownloadedMediaYet => 'Noch keine heruntergeladenen Medien';

  @override
  String get browseLibrary => 'Bibliothek durchsuchen';

  @override
  String get deleteDownload => 'Download löschen';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" und zugehörige Dateien entfernen?';
  }

  @override
  String tracksCount(int count) {
    return '$count Titel';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Album abspielen';

  @override
  String failedToLoadAlbum(String error) {
    return 'Album konnte nicht geladen werden: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Für $name wurden keine heruntergeladenen Titel gefunden.';
  }

  @override
  String get season => 'Staffel';

  @override
  String get errorLoadingEpisodes => 'Fehler beim Laden der Episoden';

  @override
  String get noDownloadedEpisodes => 'Keine heruntergeladenen Episoden';

  @override
  String get deleteEpisode => 'Episode löschen';

  @override
  String removeName(String name) {
    return '\"$name\" entfernen?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Episode $number';
  }

  @override
  String get seriesNotFound => 'Serie nicht gefunden';

  @override
  String get errorLoadingSeries => 'Fehler beim Laden der Serie';

  @override
  String get downloadedEpisodes => 'Heruntergeladene Episoden';

  @override
  String seasonNumber(int number) {
    return 'Staffel $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Sonderangebote';

  @override
  String get deleteSeason => 'Staffel löschen';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Alle heruntergeladenen Episoden in $season löschen?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Episoden',
      one: '1 Episode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Speicherverwaltung';

  @override
  String get storageBreakdown => 'Speicheraufschlüsselung';

  @override
  String get downloadedItems => 'Heruntergeladene Elemente';

  @override
  String get deleteAllDownloads => 'Alle Downloads löschen';

  @override
  String get deleteAllDownloadsWarning =>
      'Dadurch werden alle heruntergeladenen Mediendateien entfernt. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get deleteAll => 'Alle löschen';

  @override
  String get deleteSelected => 'Ausgewählte löschen';

  @override
  String deleteSelectedCount(int count) {
    return '$count heruntergeladene Elemente löschen?';
  }

  @override
  String get musicAndAudiobooks => 'Musik & Hörbücher';

  @override
  String get images => 'Bilder';

  @override
  String get database => 'Datenbank';

  @override
  String ofStorageLimit(String limit) {
    return 'von $limit Limit';
  }

  @override
  String get settings => 'Einstellungen';

  @override
  String get settingsSearchHint => 'Einstellungen durschsuchen';

  @override
  String get authentication => 'Authentifizierung';

  @override
  String get autoLoginServerManagement =>
      'Automatische Anmeldung, Serververwaltung';

  @override
  String get pinCode => 'PIN-Code';

  @override
  String get setUpPinCodeProtection => 'PIN-Code-Schutz einrichten';

  @override
  String get parentalControls => 'Jugendschutz';

  @override
  String get contentRatingRestrictions => 'Altersfreigabe-Einschränkungen';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, Auflösung, Verhalten';

  @override
  String get languageSizeAppearance => 'Sprache, Größe, Erscheinungsbild';

  @override
  String get qualityStorage => 'Qualität, Speicher';

  @override
  String get serverSyncAndPluginStatus =>
      'Serversynchronisierung und Plugin-Status';

  @override
  String get mediaRequestIntegration => 'Medienanfragen-Integration';

  @override
  String get switchServer => 'Server wechseln';

  @override
  String get signOut => 'Abmelden';

  @override
  String get versionLicenses => 'Version, Lizenzen';

  @override
  String get account => 'Konto';

  @override
  String get signInAndSecurity => 'Anmeldung und Sicherheit';

  @override
  String get administration => 'Verwaltung';

  @override
  String get serverSettingsUsersLibraries =>
      'Servereinstellungen, Benutzer, Bibliotheken';

  @override
  String get customization => 'Anpassung';

  @override
  String get themeAndLayout => 'Thema und Layout';

  @override
  String get videoAndSubtitles => 'Video und Untertitel';

  @override
  String get integrations => 'Integrationen';

  @override
  String get pluginAndRequests => 'Plugin und Anfragen';

  @override
  String get customizeAccountPlaybackInterface =>
      'Konto, Wiedergabe und Oberfläche anpassen';

  @override
  String optionsCount(int count) {
    return '$count Optionen';
  }

  @override
  String get themeAndAppearance => 'Thema & Erscheinungsbild';

  @override
  String get focusBorderColor => 'Fokusrahmenfarbe';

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
  String get watchedIndicators => 'Gesehen-Indikatoren';

  @override
  String get always => 'Immer';

  @override
  String get mixedRowsOnly =>
      'Nur bei gemischten Film- und Serienzeilen anzeigen';

  @override
  String get hideUnwatched => 'Nicht Gesehene ausblenden';

  @override
  String get episodesOnly => 'Nur Episoden';

  @override
  String get never => 'Nie';

  @override
  String get focusExpansionAnimation => 'Fokus-Vergrößerungsanimation';

  @override
  String get desktopUiScale => 'UI-Skalierung';

  @override
  String get scaleFocusedCards =>
      'Fokussierte oder überfahrene Karten und Kacheln vergrößern.';

  @override
  String get backgroundBackdrops => 'Hintergrundbilder';

  @override
  String get showBackdropImages =>
      'Hintergrundbilder hinter Inhalten anzeigen.';

  @override
  String get seriesThumbnails => 'Serien-Miniaturbilder';

  @override
  String get seriesThumbnailsDescription =>
      'Nur Episoden: Serienbilder verwenden, die zum Bildtyp jeder Reihe passen.';

  @override
  String get homeRowInfoOverlay => 'Startseiten-Info-Overlay';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Titel und Metadaten beim Durchstöbern der Startseite anzeigen';

  @override
  String get clockDisplay => 'Uhranzeige';

  @override
  String get inMenus => 'In Menüs';

  @override
  String get inVideo => 'Im Video';

  @override
  String get seasonalEffects => 'Saisonale Effekte';

  @override
  String get seasonalEffectsDescription =>
      'Visuelle Effekte und saisonale Dekorationen';

  @override
  String get snow => 'Schnee';

  @override
  String get fireworks => 'Feuerwerk';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Fallende Blätter';

  @override
  String get themeMusic => 'Titelmusik';

  @override
  String get playThemeMusicOnDetailPages =>
      'Titelmusik auf Detailseiten abspielen';

  @override
  String get themeMusicVolume => 'Titelmusik-Lautstärke';

  @override
  String get themeMusicSettingsSubtitle =>
      'Detailseiten, Startseiten-Zeilen und Lautstärke';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Titelmusik auf der Startseite';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Beim Durchstöbern der Startseite abspielen';

  @override
  String get loopThemeMusic => 'Titelmusik wiederholen';

  @override
  String get loopThemeMusicSubtitle =>
      'Den Titel wiederholen, statt ihn nur einmal abzuspielen';

  @override
  String get detailsBackgroundBlur => 'Detail-Hintergrundunschärfe';

  @override
  String get detailsBackgroundOpacity => 'Details-Hintergrunddeckkraft';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Hintergrundunschärfe beim Stöbern';

  @override
  String get maxStreamingBitrate => 'Maximale Streaming-Bitrate';

  @override
  String get maxResolution => 'Maximale Auflösung';

  @override
  String get playerZoomMode => 'Player-Zoommodus';

  @override
  String get settingsScrollWheelAction => 'Mausrad';

  @override
  String get settingsScrollWheelActionDescription =>
      'Legen Sie fest, was das Scrollen mit dem Mausrad über dem Video während der Wiedergabe bewirkt.';

  @override
  String get scrollWheelActionOff => 'Aus';

  @override
  String get scrollWheelActionSeek => 'Spulen (vor / zurück)';

  @override
  String get scrollWheelActionVolume => 'Lautstärke';

  @override
  String get playerTooltipVolume => 'Lautstärke';

  @override
  String get fit => 'Einpassen';

  @override
  String get autoCrop => 'Automatisch zuschneiden';

  @override
  String get stretch => 'Strecken';

  @override
  String get refreshRateSwitching => 'Bildwiederholrate-Umschaltung';

  @override
  String get manual => 'Manuell';

  @override
  String get autoDetect => 'Automatisch erkennen';

  @override
  String get scaleOnTv => 'Auf TV skalieren';

  @override
  String get scaleOnDevice => 'Auf Gerät skalieren';

  @override
  String get trickPlay => 'Vorschaubilder beim Scrollen';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Vorschaubilder beim Spulen anzeigen';

  @override
  String get trickplayDisplayStyleSingle => 'Einzelnes Vorschaubild';

  @override
  String get trickplayDisplayStyleStrip => 'Filmstreifen';

  @override
  String get trickplayModeFull => 'Vollbildvorschau';

  @override
  String get trickplaySettingsPreviewHint =>
      'Bewegen Sie den Schieberegler für eine interaktive Vorschau';

  @override
  String get trickplayPreviewScale => 'Größe der Suchvorschau';

  @override
  String get trickplayVerticalOffset => 'Abstand zur Suchleiste';

  @override
  String get trickplayFollowScrubPosition => 'Suchposition folgen';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Die Vorschau bewegt sich beim Verschieben entlang der Suchleiste, anstatt zentriert zu bleiben.';

  @override
  String get showDescriptionOnPause => 'Beschreibung bei Pause anzeigen';

  @override
  String get dimVideoShowOverview =>
      'Video abdunkeln und Übersichtstext bei Pause anzeigen';

  @override
  String get osdLockButton => 'OSD-Sperrtaste';

  @override
  String get osdLockButtonDescription =>
      'Sperrtaste anzeigen, die Touch-Eingaben blockiert, bis lange gedrückt wird';

  @override
  String get playerLockControls => 'Lock the controls';

  @override
  String get playerSwipeGestures => 'Lautstärke und Helligkeit Wischgesten';

  @override
  String get playerSwipeGesturesDescription =>
      'Auf der linken Seite des Players nach oben oder unten wischen, um die Helligkeit zu ändern, und auf der rechten Seite, um die Lautstärke anzupassen.';

  @override
  String get osdButtons => 'Bedienelemente des Players';

  @override
  String get osdButtonsDescription =>
      'Lege fest, welche Schaltflächen im Player angezeigt werden';

  @override
  String get osdButtonsSectionDescription =>
      'Die Wiedergabesteuerung wird immer angezeigt. Die übrigen Elemente können Sie frei festlegen. Jeder Gerätetyp verwendet eine eigene Liste.';

  @override
  String get detailButtons => 'Aktionsschaltflächen';

  @override
  String get detailButtonsDescription =>
      'Legen Sie fest, welche Aktionen auf der Detailseite verfügbar sind.';

  @override
  String get detailButtonsSectionDescription =>
      '\"Wiedergeben\" steht immer an erster Stelle und gesperrte Schaltflächen werden immer angezeigt. Die übrigen Aktionen können Sie frei festlegen. Jeder Gerätetyp verwendet eine eigene Liste.';

  @override
  String get moveUp => 'nach oben bewegen';

  @override
  String get moveDown => 'nach unten bewegen';

  @override
  String get buttonOrderHint =>
      'Verwenden Sie die Pfeile, um die Reihenfolge zu ändern. Mit einer Fernbedienung verschieben Sie die markierte Schaltfläche nach links oder rechts. Deaktivierte Schaltflächen werden unterhalb der übrigen angeordnet.';

  @override
  String get orientationLock => 'Ausrichtung sperren';

  @override
  String get fullscreen => 'Vollbild';

  @override
  String get audioBehavior => 'Audio-Verhalten';

  @override
  String get directStream => 'Direct Stream';

  @override
  String get downmixToStereo => 'Auf Stereo heruntermischen';

  @override
  String get defaultAudioLanguage => 'Standard-Audiosprache';

  @override
  String get fallbackAudioLanguage => 'Fallback-Audiosprache';

  @override
  String get preferDefaultAudioTrack => 'Standard-Audiospur bevorzugen';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Die Original-Audiospur der synchronisierten Fassung vorziehen.';

  @override
  String get preferAudioDescription => 'Audiodeskriptions-Spuren bevorzugen';

  @override
  String get preferAudioDescriptionDescription =>
      'Audiodeskriptions-Spuren gegenüber normalen Spuren bevorzugen.';

  @override
  String get transcodingAudio => 'Transkodierung (Audio)';

  @override
  String get directStreamRemux => 'Direct Stream (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transkodierung (Bitrate oder Auflösung)';

  @override
  String get transcodingVideoAndAudio => 'Transkodierung (Video & Audio)';

  @override
  String get transcodingVideo => 'Transkodierung (Video)';

  @override
  String get autoServerDefault => 'Automatisch (Serverstandard)';

  @override
  String get english => 'Englisch';

  @override
  String get spanish => 'Spanisch';

  @override
  String get french => 'Französisch';

  @override
  String get german => 'Deutsch';

  @override
  String get italian => 'Italienisch';

  @override
  String get portuguese => 'Portugiesisch';

  @override
  String get japanese => 'Japanisch';

  @override
  String get korean => 'Koreanisch';

  @override
  String get chinese => 'Chinesisch';

  @override
  String get russian => 'Russisch';

  @override
  String get arabic => 'Arabisch';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Niederländisch';

  @override
  String get swedish => 'Schwedisch';

  @override
  String get norwegian => 'Norwegisch';

  @override
  String get danish => 'Dänisch';

  @override
  String get finnish => 'Finnisch';

  @override
  String get polish => 'Polnisch';

  @override
  String get ac3Passthrough => 'AC3-Durchleitung';

  @override
  String get dtsPassthrough => 'DTS-Passthrough';

  @override
  String get trueHdSupport => 'TrueHD-Unterstützung';

  @override
  String get enableDtsPassthrough =>
      'Bitstream nur DTS-Audio an AVR; erfordert Empfängerunterstützung und DTS-Quellspur';

  @override
  String get settingsAudioFallbackCodec => 'Audio-Fallback-Codec';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Wählen Sie das Zielformat für die Transkodierung von Mehrkanal-Audio, wenn der Quellstream nicht direkt abgespielt oder durchgeleitet werden kann.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automatisch erkennen\n(Empfohlen)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Standard)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Nur Stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Effizient)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Verlustfrei)';

  @override
  String get settingsMaxAudioChannels => 'Maximale Audiokanäle';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Konfigurieren Sie die maximale Kanalzahl Ihres Audio-Setups. Alles mit mehr Kanälen wird heruntergemischt oder passend umgewandelt.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automatisch erkennen\n(Hardware-Standard)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadrofonie';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Erweitert)';

  @override
  String get settingsAudioCodecPassthrough => 'Codec-Passthrough';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Aktivieren Sie nur Formate, die Ihr AVR- oder HDMI-Empfänger unterstützt.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3-Passthrough';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS-Core-Passthrough';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA Passthrough';

  @override
  String get settingsAudioPassthroughMode => 'Durchreichen';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Wie komprimierter Surround Sound ihr Gerät erreicht.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'deaktiviert (auf diesem Gerät immer umwandeln)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Auto (an erkanntes Gerät anpassen)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'manuell (Formate unten auswählen)';

  @override
  String get settingsDownmixToStereoDescription =>
      'Mischt alle decodierten Audiosignale auf zwei Kanäle herunter.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream für E-AC-3 einschließlich Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitstream DTS-HD, einschließlich DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, einschließlich Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD-Passthrough';

  @override
  String get settingsDetectedAudioCapabilities => 'Erkannte Audiofunktionen';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Es ist noch kein Snapshot der Laufzeitfähigkeit verfügbar.';

  @override
  String get settingsAudioRouteLabel => 'Route';

  @override
  String get settingsAudioDecodeLabel => 'Dekodieren';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'HD-Audioroute';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Lautsprecher';

  @override
  String get settingsAudioRouteHeadphones => 'Kopfhörer';

  @override
  String settingsAudioPcmChannels(int count) {
    return '${count}ch PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnose';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Videopegel';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Videobereich';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Untertitel-Codec';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Zulässige Audio-Codecs';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS Audio-Codecs';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 Audio-Codecs';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'Audio-SPDIF-Passthrough';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Aktive Audioroute';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Route HD Audio-Unterstützung';

  @override
  String get nightMode => 'Nachtmodus';

  @override
  String get compressDynamicRange => 'Dynamikbereich komprimieren';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Erweitertes mpv';

  @override
  String get enableCustomMpvConf => 'Benutzerdefinierte mpv.conf aktivieren';

  @override
  String get applyMpvConfBeforePlayback =>
      'Eine benutzerdefinierte mpv.conf vor der Wiedergabe anwenden';

  @override
  String get unsafeAdvancedMpvOptions => 'Unsichere erweiterte mpv-Optionen';

  @override
  String get unsafeMpvOptionsDescription =>
      'Erweiterte mpv-Optionen zulassen. Kann das Wiedergabeverhalten beeinträchtigen.';

  @override
  String get hardwareDecoding => 'Hardware-Dekodierung';

  @override
  String get hardwareDecodingSubtitle =>
      'Kann die Leistung verbessern, kann aber auf einigen Geräten zu Wiedergabeproblemen führen.';

  @override
  String get nextUpAndQueuing => 'Als Nächstes & Warteschlange';

  @override
  String get nextUpDisplay => 'Nächstes-Verhalten';

  @override
  String get extended => 'Erweitert';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Nächstes-Timeout';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Medien-Warteschlange';

  @override
  String get autoQueueNextEpisodes => 'Nächste Episoden automatisch einreihen';

  @override
  String get stillWatchingPrompt => 'Noch-da-Abfrage';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Nach $episodes Episoden / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Fortsetzen & Überspringen';

  @override
  String get resumeRewind => 'Zurückspulen beim Fortsetzen';

  @override
  String get unpauseRewind => 'Unterbrechen Sie die Pause des Rücklaufs';

  @override
  String get fiveSeconds => '5 Sekunden';

  @override
  String get tenSeconds => '10 Sekunden';

  @override
  String get fifteenSeconds => '15 Sekunden';

  @override
  String get thirtySeconds => '30 Sekunden';

  @override
  String get skipBackLength => 'Rücksprunglänge';

  @override
  String get skipForwardLength => 'Vorsprunglänge';

  @override
  String get customMpvConfPath => 'Benutzerdefinierter mpv.conf-Pfad';

  @override
  String get notSetMpvConf =>
      'Nicht gesetzt. Moon TV versucht eine Standard-mpv.conf in App-/Datenordnern.';

  @override
  String get selectMpvConf => 'mpv.conf auswählen';

  @override
  String get pathToMpvConf => '/pfad/zu/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stileinstellungen (Größe, Farbe, Versatz) gelten für textbasierte Untertitel (SRT, VTT, TTML). ASS/SSA-Untertitel verwenden ihre eigene eingebettete Formatierung, es sei denn „ASS/SSA-Direktwiedergabe“ ist deaktiviert. Bitmap-Untertitel (PGS, DVB, VobSub) können nicht umformatiert werden.';

  @override
  String get defaultSubtitleLanguage => 'Standard-Untertitelsprache';

  @override
  String get defaultToNoSubtitles => 'Standardmäßig keine Untertitel';

  @override
  String get turnOffSubtitlesByDefault =>
      'Untertitel standardmäßig ausschalten';

  @override
  String get subtitleSize => 'Untertitelgröße';

  @override
  String get textFillColor => 'Textfüllfarbe';

  @override
  String get backgroundColor => 'Hintergrundfarbe';

  @override
  String get textStrokeColor => 'Textstrichfarbe';

  @override
  String get subtitleCustomization => 'Untertitelanpassung';

  @override
  String get subtitleCustomizationDescription =>
      'Passen Sie das Erscheinungsbild der Untertitel an';

  @override
  String get subtitleMode => 'Untertitelmodus';

  @override
  String get subtitleModeFlagged => 'Markiert';

  @override
  String get subtitleModeAlways => 'Immer';

  @override
  String get subtitleModeForeign => 'Fremdsprachig';

  @override
  String get subtitleModeForced => 'Erzwungen';

  @override
  String get subtitleModeFlaggedDescription =>
      'Spielt Spuren ab, die in den Metadaten der Mediendatei intern als „default“ oder „forced“ markiert sind.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Lädt und zeigt bei jedem Videostart automatisch Untertitel an.';

  @override
  String get subtitleModeForeignDescription =>
      'Schaltet Untertitel automatisch ein, wenn die Standard-Audiospur fremdsprachig ist.';

  @override
  String get subtitleModeForcedDescription =>
      'Lädt nur Untertitel, die ausdrücklich mit dem Flag „forced“ gekennzeichnet sind.';

  @override
  String get subtitleModeNoneDescription =>
      'Deaktiviert das automatische Laden von Untertiteln vollständig.';

  @override
  String get fallbackSubtitleLanguage => 'Fallback-Untertitelsprache';

  @override
  String get subtitleStream => 'Untertitelspur';

  @override
  String get subtitlePreviewText =>
      'Der schnelle Braunfuchs springt über den faulen Hund';

  @override
  String get verticalOffset => 'Vertikaler Versatz';

  @override
  String get pgsDirectPlay => 'PGS-Direktwiedergabe';

  @override
  String get directPlayPgsSubtitles => 'PGS-Untertitel direkt wiedergeben';

  @override
  String get assSsaDirectPlay => 'ASS/SSA-Direktwiedergabe';

  @override
  String get directPlayAssSsaSubtitles =>
      'ASS/SSA-Untertitel direkt wiedergeben';

  @override
  String get white => 'Weiß';

  @override
  String get black => 'Schwarz';

  @override
  String get yellow => 'Gelb';

  @override
  String get green => 'Grün';

  @override
  String get cyan => 'Cyan';

  @override
  String get red => 'Rot';

  @override
  String get transparent => 'Transparent';

  @override
  String get semiTransparentBlack => 'Halbtransparentes Schwarz';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Desktop';

  @override
  String get mobile => 'Mobil';

  @override
  String get tv => 'Fernseher';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile Profileinstellungen geladen.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile Profileinstellungen konnten nicht geladen werden.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Lokale Einstellungen mit dem Profil $profile synchronisiert.';
  }

  @override
  String get customizationProfile => 'Anpassungsprofil';

  @override
  String get customizationProfileDescription =>
      'Wähle das Profil zum Laden, Bearbeiten und Synchronisieren. Global gilt überall, sofern kein Geräteprofil es überschreibt. Der grüne Punkt markiert dein aktuelles Geräteprofil.';

  @override
  String get loadProfile => 'Profil laden';

  @override
  String get syncing => 'Synchronisiere...';

  @override
  String get syncToProfile => 'Zum Profil synchronisieren';

  @override
  String get resetProfile => 'Profil zurücksetzen';

  @override
  String resetProfileTitle(String profile) {
    return 'Profil $profile zurücksetzen?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Diese Aktion wird das Profil $profile vom Server entfernen und alle synchronisierten Einstellungen auf diesem Gerät auf Standard zurücksetzen.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Diese Aktion wird alle gespeicherten Profile vom Server löschen und die Einstellungen auf diesem Gerät auf Standard zurücksetzen.';

  @override
  String profileReset(String profile) {
    return 'Profil $profile wird auf Standard zurückgesetzt.';
  }

  @override
  String get resetRatingsTitle => 'Bewertungen zurücksetzen ?';

  @override
  String get resetRatingsDescription =>
      'Diese Aktion wird alle Bewertungen auf Standard zurücksetzen ebenso die Quellen und Reihenfolge.';

  @override
  String get ratingsReset => 'Bewertungen auf Standard zurücksetzen.';

  @override
  String failedToResetProfile(String profile) {
    return 'Profil $profile zurücksetzen fehlgeschlagen.';
  }

  @override
  String get profileSyncHidden => 'Profilsynchronisierung ausgeblendet';

  @override
  String get enablePluginSyncDescription =>
      'Aktiviere die Server-Plugin-Synchronisierung in den Plugin-Einstellungen, um hier Profilsteuerungen anzuzeigen.';

  @override
  String get quality => 'Qualität';

  @override
  String get defaultDownloadQuality => 'Standard-Downloadqualität';

  @override
  String get network => 'Netzwerk';

  @override
  String get wifiOnlyDownloads => 'Nur über WLAN herunterladen';

  @override
  String get tvOfflineDownloads => 'Offline-Downloads aktivieren';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Download-Optionen auf den Inhaltsseiten anzeigen';

  @override
  String get reportDownloadsActivity => 'Downloads auf dem Server anzeigen';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Der Server-Administrator kann Ihre transkodierten Downloads im Dashboard sehen';

  @override
  String get onlyDownloadOnWifi => 'Nur herunterladen, wenn mit WLAN verbunden';

  @override
  String get storage => 'Speicher';

  @override
  String get storageUsed => 'Genutzter Speicher';

  @override
  String get manage => 'Verwalten';

  @override
  String get calculating => 'Wird berechnet...';

  @override
  String get downloadLocation => 'Speicherort';

  @override
  String get defaultLabel => 'Standard';

  @override
  String get sdCard => 'SD Karte';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android erlaubt Moon TV auf diesem Gerät nur den Zugriff auf eigene Ordner. Da kein Wechselspeicher vorhanden ist, aktivieren Sie oben „Im Downloads-Ordner speichern“, damit auch andere Apps auf die Downloads zugreifen können.';

  @override
  String get saveToDownloadsFolder => 'Im Downloads-Ordner speichern';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/MoonTV, für andere Apps sichtbar';

  @override
  String get dangerZone => 'Gefahrenzone';

  @override
  String get clearAllDownloads => 'Alle Downloads löschen';

  @override
  String get original => 'Original';

  @override
  String get changeDownloadLocation => 'Speicherort ändern';

  @override
  String get changeDownloadLocationDescription =>
      'Neue Downloads werden im ausgewählten Ordner gespeichert. Bestehende Downloads verbleiben an ihrem aktuellen Speicherort und können in den Speichereinstellungen verwaltet werden.';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get cannotWriteToFolder =>
      'In den ausgewählten Ordner kann nicht geschrieben werden. Bitte wähle einen anderen Speicherort oder erteile Speicherberechtigungen.';

  @override
  String get saveToDownloadsFolderQuestion => 'Im Downloads-Ordner speichern?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Heruntergeladene Medien werden im Downloads/MoonTV-Ordner auf deinem Gerät gespeichert. Diese Dateien sind für andere Apps wie deine Galerie oder deinen Musikplayer sichtbar.\n\nBestehende Downloads verbleiben an ihrem aktuellen Speicherort.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transkodierung: Verbleibende Zeit nicht verfügbar';

  @override
  String get enable => 'Aktivieren';

  @override
  String get clearAllDownloadsWarning =>
      'Dadurch werden alle heruntergeladenen Medien gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get clearAll => 'Alle löschen';

  @override
  String get navigationStyle => 'Navigationsstil';

  @override
  String get topBar => 'Obere Leiste';

  @override
  String get leftSidebar => 'Linke Seitenleiste';

  @override
  String get showShuffleButton => 'Zufallswiedergabe-Schaltfläche anzeigen';

  @override
  String get showGenresButton => 'Genre-Schaltfläche anzeigen';

  @override
  String get showFavoritesButton => 'Favoriten-Schaltfläche anzeigen';

  @override
  String get showLibrariesInToolbar =>
      'Bibliotheken in der Symbolleiste anzeigen';

  @override
  String get navbarAlwaysExpanded =>
      'Beschriftungen der Navigationsleiste immer anzeigen';

  @override
  String get showSeerrButton => 'Entdecken-Schaltfläche anzeigen';

  @override
  String get navbarOpacity => 'Navigationsleisten-Transparenz';

  @override
  String get navbarColor => 'Navigationsleisten-Farbe';

  @override
  String get gray => 'Grau';

  @override
  String get darkBlue => 'Dunkelblau';

  @override
  String get purple => 'Lila';

  @override
  String get teal => 'Blaugrün';

  @override
  String get navy => 'Marineblau';

  @override
  String get charcoal => 'Anthrazit';

  @override
  String get brown => 'Braun';

  @override
  String get darkRed => 'Dunkelrot';

  @override
  String get darkGreen => 'Dunkelgrün';

  @override
  String get slate => 'Schiefergrau';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Bibliotheksanzeige';

  @override
  String get posterSize => 'Postergröße';

  @override
  String get extraLarge => 'Sehr groß';

  @override
  String get imageType => 'Bildtyp';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Miniaturansicht';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings =>
      'Pro-Bibliothek-Einstellungen überschreiben';

  @override
  String get applyImageTypeToAllLibraries =>
      'Bildtyp auf alle Bibliotheken anwenden';

  @override
  String get multiServerLibraries => 'Multi-Server-Bibliotheken';

  @override
  String get showLibrariesFromAllServers =>
      'Bibliotheken von allen verbundenen Servern anzeigen';

  @override
  String get mergeRecentRowsByType =>
      'Neue Inhalte nach Medientyp zusammenfassen';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Fasst separate Bibliotheken desselben Medientyps in den Startseitenzeilen „Kürzlich hinzugefügt“ und „Kürzlich veröffentlicht“ zusammen.';

  @override
  String get libraryView => 'Bibliotheks Ansicht';

  @override
  String get enableFolderView => 'Ordneransicht aktivieren';

  @override
  String get showFolderBrowsingOption => 'Ordner-Durchsuchen-Option anzeigen';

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
  String get groupItemsIntoCollections => 'Inhalte in Sammlungen gruppieren';

  @override
  String get hideCollectionAssociatedItems =>
      'Zu Sammlungen gehörende Bibliothekselemente beim Durchsuchen von Bibliotheken ausblenden';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Hinweis zur Bibliotheksgruppierung';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Um diese Einstellung zu nutzen, stellen Sie sicher, dass die Bibliothekseinstellungen „Filme in Sammlungen gruppieren“ und/oder „Serien in Sammlungen gruppieren“ in den Anzeigeeinstellungen Ihrer Bibliothek auf dem Server aktiviert sind.';

  @override
  String get libraryVisibility => 'Bibliothekssichtbarkeit';

  @override
  String get libraryVisibilityDescription =>
      'Schalten Sie die Sichtbarkeit der Startseite pro Bibliothek um. Starten Sie Moon TV neu, damit die Änderungen wirksam werden.';

  @override
  String get showInNavigation => 'In Navigation anzeigen';

  @override
  String get showInLatestMedia =>
      'In „Kürzlich hinzugefügt“ und „Kürzlich veröffentlicht“ anzeigen';

  @override
  String get sourceLibraries => 'Quellbibliotheken';

  @override
  String get unknown => 'Unbekannt';

  @override
  String get sourceCollections => 'Quellsammlungen';

  @override
  String get excludedGenres => 'Ausgeschlossene Genres';

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String itemsSelected(int count) {
    return '$count ausgewählt';
  }

  @override
  String get mediaBar => 'Medienleiste';

  @override
  String get mediaSources => 'Medienquellen';

  @override
  String get behavior => 'Verhalten';

  @override
  String get seconds => 'Sekunden';

  @override
  String get localPreviews => 'Lokale Vorschauen';

  @override
  String get localPreviewsDescription =>
      'Konfigurieren Sie Trailer-, Medien- und Audiovorschauen.';

  @override
  String get mediaBarMode => 'Stil der Medienleiste';

  @override
  String get mediaBarModeDescription =>
      'Wählen Sie zwischen verschiedenen Stilen für die Medienleiste oder schalten Sie die Medienleiste aus';

  @override
  String get mediaBarModeMoonfin => 'Klassisch';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Aus';

  @override
  String get mediaBarModeBookshelf => 'Bücherregal';

  @override
  String get mediaBarModeGallery => 'Gallerie';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Medienleiste aktivieren';

  @override
  String get showFeaturedContentSlideshow =>
      'Empfohlene Inhalte als Diashow auf der Startseite anzeigen';

  @override
  String get contentType => 'Inhaltstyp';

  @override
  String get mediaBarSourceType => 'Quelle';

  @override
  String get mediaBarSourceRandom => 'Zufall';

  @override
  String get moviesAndTvShows => 'Filme & TV-Sendungen';

  @override
  String get moviesOnly => 'Nur Filme';

  @override
  String get tvShowsOnly => 'Nur TV-Sendungen';

  @override
  String get itemCount => 'Anzahl der Elemente';

  @override
  String get noneSelected => 'Keine ausgewählt';

  @override
  String get noneExcluded => 'Keine ausgeschlossen';

  @override
  String get autoAdvance => 'Automatisch weiterschalten';

  @override
  String get autoAdvanceSlides =>
      'Automatisch zur nächsten Folie weiterschalten';

  @override
  String get autoAdvanceInterval =>
      'Intervall für automatisches Weiterschalten';

  @override
  String get trailerPreview => 'Trailervorschau';

  @override
  String get autoPlayTrailers =>
      'Trailer in der Medienleiste nach 3 Sekunden automatisch abspielen';

  @override
  String get trailerAudio => 'Trailer-Audio';

  @override
  String get enableTrailerAudio =>
      'Ton für Trailer in der Medienleiste aktivieren';

  @override
  String get trailerCaptions => 'Trailer Untertitel';

  @override
  String get trailerCaptionsDescription =>
      'Zeige Untertitel bei Youtube Trailern in der Media Leiste';

  @override
  String get episodePreview => 'Episodenvorschau';

  @override
  String get mediaPreview => 'Medienvorschau';

  @override
  String get episodePreviewDescription =>
      '30-Sekunden-Inline-Vorschau bei fokussierten, überfahrenen oder lange gedrückten Karten abspielen';

  @override
  String get mediaPreviewDescription =>
      'Spielen Sie eine 30-sekündige Inline-Vorschau auf fokussierten, schwebenden oder lange gedrückten Karten ab';

  @override
  String get previewAudio => 'Vorschau-Audio';

  @override
  String get enablePreviewAudio =>
      'Audiowiedergabe für Inhaltsvorschauen aktivieren';

  @override
  String get latestMedia => 'Kürzlich hinzugefügte Medien';

  @override
  String get recentlyReleased => 'Kürzlich veröffentlicht';

  @override
  String get recentlyReleasedSeriesType =>
      'Kürzlich veröffentlichte Serien sortieren nach';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sortiert die Startseitenzeile „Kürzlich veröffentlichte Serien“ nach Serie, der neuesten Staffel oder dem Ausstrahlungsdatum der neuesten Episode.';

  @override
  String get myMedia => 'Meine Medien';

  @override
  String get myMediaSmall => 'Meine Medien (Klein)';

  @override
  String get continueWatching => 'Weiterschauen';

  @override
  String get resumeAudio => 'Audio fortsetzen';

  @override
  String get resumeBooks => 'Bücher fortsetzen';

  @override
  String get activeRecordings => 'Aktive Aufnahmen';

  @override
  String get nextUp => 'Nächste Folge';

  @override
  String get playlists => 'Wiedergabelisten';

  @override
  String get liveTV => 'Live-TV';

  @override
  String get favoriteChannels => 'Favoriten Kanäle';

  @override
  String get homeSections => 'Startseiten-Bereiche';

  @override
  String get resetToDefaults => 'Auf Standard zurücksetzen';

  @override
  String get homeRowPosterSize => 'Startseiten-Postergröße';

  @override
  String get perRowImageTypeSelection => 'Bildtypauswahl pro Reihe';

  @override
  String get configureImageTypeForEachRow =>
      'Bildtyp für jede aktivierte Startseitenreihe konfigurieren';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Weiterschauen und Als Nächstes zusammenführen';

  @override
  String get combineBothRows =>
      'Beide Reihen in einen Startseitenbereich zusammenführen.';

  @override
  String get nextUpMaxDays => 'Maximale Tage in Als Nächstes';

  @override
  String get nextUpMaxDaysDescription =>
      'Wie lange eine Sendung in Als Nächstes angezeigt wird nachdem sie angesehen wurde.';

  @override
  String daysValue(int days) {
    return '$days Tage';
  }

  @override
  String get fullScreenRows => 'Erweiterte Startseiten-Zeilen';

  @override
  String get fullScreenRowsDescription =>
      'Startseite auf eine Zeile pro Bildschirm begrenzen.';

  @override
  String get homeRowsPadding => 'Innenabstand der Startseitenzeilen';

  @override
  String get homeRowsPaddingDescription =>
      'Passen Sie den Abstand zwischen den Zeilen auf der Startseite an.';

  @override
  String get perRowImageType => 'Bildtyp pro Reihe';

  @override
  String get perRowSettings => 'Einstellungen pro Reihe';

  @override
  String get autoLogin => 'Automatische Anmeldung';

  @override
  String get lastUser => 'Letzter Benutzer';

  @override
  String get currentUser => 'Aktueller Benutzer';

  @override
  String get alwaysAuthenticate => 'Immer authentifizieren';

  @override
  String get requirePasswordWithToken =>
      'Passwort auch mit gespeichertem Token anfordern';

  @override
  String get confirmExit => 'Beenden bestätigen';

  @override
  String get showConfirmationBeforeExiting =>
      'Bestätigung vor dem Beenden anzeigen';

  @override
  String get blockContentWithRatings =>
      'Inhalte mit folgenden Altersfreigaben blockieren:';

  @override
  String get noContentRatingsFound =>
      'Auf diesem Server wurden noch keine Altersfreigaben gefunden.';

  @override
  String get couldNotLoadServerRatings =>
      'Serverbewertungen konnten nicht geladen werden. Es werden nur gespeicherte Bewertungen angezeigt.';

  @override
  String get couldNotRefreshRatings =>
      'Bewertungen vom Server konnten nicht aktualisiert werden. Es werden gespeicherte Bewertungen angezeigt.';

  @override
  String get enablePinCode => 'PIN-Code aktivieren';

  @override
  String get requirePinToAccess =>
      'PIN für den Zugriff auf dein Konto erforderlich';

  @override
  String get changePin => 'PIN ändern';

  @override
  String get setNewPinCode => 'Neuen PIN-Code festlegen';

  @override
  String get removePin => 'PIN entfernen';

  @override
  String get removePinProtection => 'PIN-Code-Schutz entfernen';

  @override
  String get screensaver => 'Bildschirmschoner';

  @override
  String get inAppScreensaver => 'In-App-Bildschirmschoner';

  @override
  String get enableBuiltInScreensaver =>
      'Integrierten Bildschirmschoner aktivieren';

  @override
  String get mode => 'Modus';

  @override
  String get libraryArt => 'Bibliothekskunst';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Uhr';

  @override
  String get timeout => 'Zeitüberschreitung';

  @override
  String minutesShort(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get dimmingLevel => 'Abdunklungsstufe';

  @override
  String get maxAgeRating => 'Maximale Altersfreigabe';

  @override
  String get any => 'Beliebig';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Altersfreigabe erforderlich';

  @override
  String get onlyShowRatedContent => 'Nur bewertete Inhalte anzeigen';

  @override
  String get showClock => 'Uhr anzeigen';

  @override
  String get displayClockDuringScreensaver =>
      'Uhr während des Bildschirmschoners anzeigen';

  @override
  String get clockModeStatic => 'Statisch';

  @override
  String get clockModeBouncing => 'Springend';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Kritiker)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Publikum)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritisch';

  @override
  String get metacriticUser => 'Metacritic (Benutzer)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Briefkastend';

  @override
  String get myAnimeList => 'MeineAnimeListe';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Community-Bewertung';

  @override
  String get ratings => 'Bewertungen';

  @override
  String get additionalRatings => 'Zusätzliche Bewertungen';

  @override
  String get showMdbListAndTmdbRatings =>
      'MDBList- und TMDB-Bewertungen anzeigen';

  @override
  String get ratingLabels => 'Bewertungslabels';

  @override
  String get showLabelsNextToIcons =>
      'Labels neben Bewertungssymbolen anzeigen';

  @override
  String get ratingBadges => 'Bewertungsabzeichen';

  @override
  String get showDecorativeBadges =>
      'Dekorative Abzeichen hinter Bewertungen anzeigen';

  @override
  String get episodeRatings => 'Episodenbewertungen';

  @override
  String get showRatingsOnEpisodes =>
      'Bewertungen bei einzelnen Episoden anzeigen';

  @override
  String get ratingSources => 'Bewertungsquellen';

  @override
  String get ratingSourcesDescription =>
      'Bewertungsquellen aktivieren und neu anordnen, die in der App angezeigt werden';

  @override
  String get pluginLabel => 'Moonbase-Plugin';

  @override
  String get pluginDetected => 'Plugin erkannt';

  @override
  String get pluginNotDetected => 'Plugin nicht erkannt';

  @override
  String get pluginDetectedDescription =>
      'Server-Plugin erkannt. Synchronisierung wird beim ersten Fund automatisch aktiviert.';

  @override
  String get pluginNotDetectedDescription =>
      'Server-Plugin nicht erkannt. Lokale Einstellungen verwenden weiterhin gespeicherte Werte oder eingebaute Standards.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersion: $version';
  }

  @override
  String get availableServices => 'Verfügbare Dienste';

  @override
  String get serverPluginSync => 'Server-Plugin-Synchronisierung';

  @override
  String get syncSettingsWithPlugin =>
      'Einstellungen mit dem Server-Plugin synchronisieren';

  @override
  String get whatSyncControls => 'Was Synchronisierung steuert';

  @override
  String get syncControlsDescription =>
      'Synchronisierung steuert nur, ob Plugin-gestützte Einstellungen zum und vom Server übertragen werden. Profilauswahl und Profilsynchronisierungsaktionen befinden sich in den Anpassungseinstellungen, wenn Plugin-Sync aktiviert ist.';

  @override
  String get recentRequests => 'Letzte Anfragen';

  @override
  String get recentlyAdded => 'Kürzlich hinzugefügt';

  @override
  String get trending => 'Im Trend';

  @override
  String get popularMovies => 'Beliebte Filme';

  @override
  String get movieGenres => 'Film-Genres';

  @override
  String get upcomingMovies => 'Kommende Filme';

  @override
  String get studios => 'Studios';

  @override
  String get popularSeries => 'Beliebte Serien';

  @override
  String get seriesGenres => 'Serien-Genres';

  @override
  String get upcomingSeries => 'Kommende Serien';

  @override
  String get networks => 'Netzwerke';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres und Tags';

  @override
  String get seerrDiscoveryRows => 'Entdecken';

  @override
  String get yourWatchlist => 'Deine Watchlist';

  @override
  String get resetRowsToDefaults => 'Reihen auf Standard zurücksetzen';

  @override
  String get enableSeerr => 'Entdecken aktivieren';

  @override
  String get showSeerrInNavigation =>
      'Entdecken in der Navigation anzeigen (muss auf dem Server eingerichtet sein)';

  @override
  String get seerrUnavailable =>
      'Nicht verfügbar, da Entdecken auf dem Server deaktiviert ist.';

  @override
  String get nsfwFilter => 'NSFW-Filter';

  @override
  String get hideAdultContent =>
      'Inhalte für Erwachsene in Ergebnissen ausblenden';

  @override
  String get seerrNotificationsSection => 'Benachrichtigungen';

  @override
  String get seerrNotifyNewRequestsTitle =>
      'Benachrichtigungen zu neuen Anfragen';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Benachrichtigen, wenn jemand eine Anfrage stellt';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Anfrage-Updates';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Genehmigt, abgelehnt und zur Bibliothek hinzugefügt';

  @override
  String get seerrNotifyIssuesTitle => 'Problem-Updates';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Neue Probleme, Antworten und Lösungen';

  @override
  String get seerrNotifyNewMediaTitle => 'Neue Medien hinzugefügt';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Alles, was neu zur Bibliothek hinzugefügt wird';

  @override
  String loggedInAs(String username) {
    return 'Angemeldet als: $username';
  }

  @override
  String get discoverRows => 'Entdecken-Seite';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Wähle die Reihen aus, die auf der Entdecken-Seite angezeigt werden sollen. Zum Neuordnen ziehen. Deine Reihenfolge wird auf deine anderen Geräte übernommen.';

  @override
  String get discoverRowsDescription =>
      'Wähle die Reihen aus, die auf der Entdecken-Seite angezeigt werden sollen. Zum Neuordnen ziehen.';

  @override
  String get enabled => 'Aktiviert';

  @override
  String get hidden => 'Ausgeblendet';

  @override
  String get aboutTitle => 'Über';

  @override
  String versionValue(String version) {
    return 'Version $version';
  }

  @override
  String get openSourceLicenses => 'Open-Source-Lizenzen';

  @override
  String get sourceCode => 'Quellcode';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Jetzt nach Updates suchen';

  @override
  String get checksLatestDesktopRelease =>
      'Prüft die neueste Desktop-Version für diese Plattform';

  @override
  String get youAreUpToDate => 'Du bist auf dem neuesten Stand.';

  @override
  String get couldNotCheckForUpdates =>
      'Es konnte gerade nicht nach Updates gesucht werden.';

  @override
  String get noCompatibleUpdate =>
      'Kein kompatibles Update-Paket für diese Plattform gefunden.';

  @override
  String get updateChecksNotSupported =>
      'Update-Prüfungen werden auf dieser Plattform nicht unterstützt.';

  @override
  String get updateNotificationsDisabled =>
      'Update-Benachrichtigungen sind deaktiviert.';

  @override
  String get pleaseWaitBeforeChecking => 'Bitte warte, bevor du erneut prüfst.';

  @override
  String get latestUpdateAlreadyShown =>
      'Das neueste Update wurde bereits angezeigt.';

  @override
  String get updateAvailable => 'Update verfügbar.';

  @override
  String updateAvailableVersion(String version) {
    return 'Update verfügbar: v$version';
  }

  @override
  String get updateNotifications => 'Update-Benachrichtigungen';

  @override
  String get showWhenUpdatesAvailable =>
      'Anzeigen, wenn Updates verfügbar sind';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Verfügbar';
  }

  @override
  String get readReleaseNotes => 'Lesen Sie die Versionshinweise';

  @override
  String get downloadingUpdate => 'Update wird heruntergeladen...';

  @override
  String get updateDownloadFailed =>
      'Der Update-Download ist fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get openReleasesPage => 'Öffnen Sie die Seite „Veröffentlichungen“.';

  @override
  String get navigation => 'Navigation';

  @override
  String get watchedIndicatorsBackdrops =>
      'Gesehen-Indikatoren, Hintergrundbilder';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Fokusfarbe, Gesehen-Indikatoren, Hintergrundbilder';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navigationsleiste, Symbole, Erscheinungsbild';

  @override
  String get reorderToggleHomeRows =>
      'Ordnen Sie Bibliotheks- und externen Startseitenzeilen neu an oder blenden Sie sie ein und aus.';

  @override
  String get featuredContentAppearance =>
      'Empfohlene Inhalte, Erscheinungsbild';

  @override
  String get posterSizeImageTypeFolderView =>
      'Postergröße, Bildtyp, Ordneransicht';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB und Bewertungsquellen';

  @override
  String get storageLimit => 'Speicherlimit';

  @override
  String get noLimit => 'Kein Limit';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Bildcache-Limit';

  @override
  String get clearImageCache => 'Bildcache leeren';

  @override
  String get imageCacheCleared => 'Bildcache geleert';

  @override
  String get clear => 'Leeren';

  @override
  String get browse => 'Durchsuchen';

  @override
  String get seerr => 'Entdecken';

  @override
  String get noResults => 'Keine Ergebnisse';

  @override
  String get seerrAvailableStatus => 'Verfügbar';

  @override
  String get seerrRequestedStatus => 'Angefragt';

  @override
  String get seerrDownloading => 'Herunterladen';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Herunterladen · $done / $total';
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
    return 'Wird heruntergeladen · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Wird importiert';

  @override
  String itemsCount(int count) {
    return '$count Elemente';
  }

  @override
  String get seerrSettings => 'Entdecken-Einstellungen';

  @override
  String get requestMore => 'Mehr anfordern';

  @override
  String get requestMore4k => 'Weitere Staffeln in 4K anfordern';

  @override
  String get request => 'Anfordern';

  @override
  String get request4k => '4K Anfragen';

  @override
  String get requested4k => '4K angefragt';

  @override
  String get cancelRequest => 'Anfrage abbrechen';

  @override
  String get cancelRequest4k => '4K Anfrage abbrechen';

  @override
  String get playInMoonfin => 'In Moon TV abspielen';

  @override
  String requestedByName(String name) {
    return 'Angefordert von $name';
  }

  @override
  String get manageRequests => 'Anfragen verwalten';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'auf Watchlist';

  @override
  String get approve => 'Genehmigen';

  @override
  String get declineAction => 'Ablehnen';

  @override
  String get similar => 'Ähnlich';

  @override
  String get recommendations => 'Empfehlungen';

  @override
  String cancelRequestForTitle(String title) {
    return 'Anfrage für „$title“ abbrechen?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '$count Anfragen für „$title“ abbrechen?';
  }

  @override
  String get keep => 'Behalten';

  @override
  String get itemNotFoundInLibrary =>
      'Element nicht in deiner Moon TV-Bibliothek gefunden';

  @override
  String get errorSearchingLibrary => 'Fehler bei der Bibliothekssuche';

  @override
  String budgetAmount(String amount) {
    return 'Budget: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Umsatz: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Anfrage $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return '$type in 4K anfordern';
  }

  @override
  String get submitRequest => 'Anfrage absenden';

  @override
  String get allSeasons => 'Alle Staffeln';

  @override
  String get seerrSeriesContinuing =>
      'Laufende Serie · Zukünftige Staffeln können angefordert werden';

  @override
  String get advancedOptions => 'Erweiterte Optionen';

  @override
  String get noServiceServersConfigured => 'Keine Dienstserver konfiguriert';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Qualitätsprofil';

  @override
  String get rootFolder => 'Stammordner';

  @override
  String get showMore => 'Mehr anzeigen';

  @override
  String get appearances => 'Auftritte';

  @override
  String get crewSection => 'Crew';

  @override
  String ageValue(int age) {
    return 'Alter $age';
  }

  @override
  String get noRequests => 'Keine Anfragen';

  @override
  String get pendingStatus => 'Ausstehend';

  @override
  String get declinedStatus => 'Abgelehnt';

  @override
  String get partiallyAvailable => 'Teilweise verfügbar';

  @override
  String get downloadingStatus => 'Wird heruntergeladen';

  @override
  String get approvedStatus => 'Genehmigt';

  @override
  String get notRequestedStatus => 'Nicht angefordert';

  @override
  String get blocklistedStatus => 'Auf der Sperrliste';

  @override
  String get deletedStatus => 'Gelöscht';

  @override
  String get failedStatus => 'Fehlgeschlagen';

  @override
  String get processingStatus => 'In Bearbeitung';

  @override
  String modifiedByName(String name) {
    return 'Geändert von $name';
  }

  @override
  String get completedStatus => 'Abgeschlossen';

  @override
  String get requestErrorDuplicate => 'Dieser Titel wurde bereits angefragt';

  @override
  String get requestErrorQuota => 'Anfragelimit erreicht';

  @override
  String get requestErrorBlocklisted => 'Dieser Titel steht auf der Sperrliste';

  @override
  String get requestErrorNoSeasons => 'Keine Staffeln mehr zum Anfragen übrig';

  @override
  String get requestErrorPermission =>
      'Sie haben keine Berechtigung für diese Anfrage';

  @override
  String get seerrRequestsTitle => 'Anfragen';

  @override
  String get seerrIssuesTitle => 'Probleme';

  @override
  String get sortNewest => 'Neueste';

  @override
  String get sortLastModified => 'Zuletzt geändert';

  @override
  String get noIssues => 'Keine Probleme';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Noch $remaining von $limit Filmanfragen übrig';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Noch $remaining von $limit Staffelanfragen übrig';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Teil von $name';
  }

  @override
  String get viewCollection => 'Sammlung anzeigen';

  @override
  String get requestCollection => 'Sammlung anfragen';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total Filme · $available verfügbar';
  }

  @override
  String requestMoviesCount(int count) {
    return '$count Filme anfragen';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Anfrage $current von $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count Filme angefragt';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$ok von $total Filmen angefragt';
  }

  @override
  String get collectionAllRequested =>
      'Alle Filme sind bereits verfügbar oder angefragt';

  @override
  String get reportIssue => 'Problem melden';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get whatsWrong => 'Was ist das Problem?';

  @override
  String get allEpisodes => 'Alle Episoden';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Offen';

  @override
  String get resolvedStatus => 'Gelöst';

  @override
  String get resolveAction => 'Lösen';

  @override
  String get reopenAction => 'Wieder öffnen';

  @override
  String reportedByName(String name) {
    return 'Gemeldet von $name';
  }

  @override
  String commentsCount(int count) {
    return '$count Kommentare';
  }

  @override
  String get addComment => 'Kommentar hinzufügen';

  @override
  String get deleteIssueConfirm => 'Dieses Problem löschen?';

  @override
  String get submitReport => 'Meldung absenden';

  @override
  String get tmdbScore => 'TMDB-Score';

  @override
  String get releaseDateLabel => 'Veröffentlichungsdatum';

  @override
  String get firstAirDateLabel => 'Erstausstrahlungsdatum';

  @override
  String get revenueLabel => 'Einnahmen';

  @override
  String get runtimeLabel => 'Laufzeit';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get originalLanguageLabel => 'Originalsprache';

  @override
  String get seasonsLabel => 'Staffeln';

  @override
  String get episodesLabel => 'Episoden';

  @override
  String get access => 'Zugriff';

  @override
  String get add => 'Hinzufügen';

  @override
  String get address => 'Adresse';

  @override
  String get analytics => 'Analyse';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Inhalt';

  @override
  String get copy => 'Kopieren';

  @override
  String get create => 'Erstellen';

  @override
  String get disable => 'Deaktivieren';

  @override
  String get done => 'Fertig';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get encoding => 'Kodierung';

  @override
  String get error => 'Fehler';

  @override
  String get forward => 'Vorwärts';

  @override
  String get general => 'Allgemein';

  @override
  String get go => 'Los';

  @override
  String get install => 'Installieren';

  @override
  String get installed => 'Installiert';

  @override
  String get interval => 'Intervall';

  @override
  String get name => 'Name';

  @override
  String get networking => 'Netzwerk';

  @override
  String get next => 'Weiter';

  @override
  String get path => 'Pfad';

  @override
  String get paused => 'Angehalten';

  @override
  String get permissions => 'Berechtigungen';

  @override
  String get play => 'Abspielen';

  @override
  String get pause => 'Pause';

  @override
  String get processing => 'Verarbeitung';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Anbieter';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get remote => 'Fernbedienung';

  @override
  String get rename => 'Umbenennen';

  @override
  String get revoke => 'Widerrufen';

  @override
  String get role => 'Rolle';

  @override
  String get root => 'Stammverzeichnis';

  @override
  String get run => 'Ausführen';

  @override
  String get search => 'Suchen';

  @override
  String get select => 'Auswählen';

  @override
  String get send => 'Senden';

  @override
  String get sessions => 'Sitzungen';

  @override
  String get set => 'Festlegen';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Stoppen';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Zeit';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Deinstallieren';

  @override
  String get up => 'Hoch';

  @override
  String get update => 'Aktualisieren';

  @override
  String get upload => 'Hochladen';

  @override
  String get unmute => 'Stummschaltung aufheben';

  @override
  String get mute => 'Stummschalten';

  @override
  String get branding => 'Branding';

  @override
  String get adminDrawerDashboard => 'Übersicht';

  @override
  String get adminDrawerAnalytics => 'Analyse';

  @override
  String get adminDrawerSettings => 'Einstellungen';

  @override
  String get adminDrawerBranding => 'Branding';

  @override
  String get adminDrawerUsers => 'Benutzer';

  @override
  String get adminDrawerLibraries => 'Bibliotheken';

  @override
  String get adminDrawerDisplay => 'Anzeige';

  @override
  String get adminDrawerMetadata => 'Metadaten';

  @override
  String get adminDrawerNfo => 'NFO-Einstellungen';

  @override
  String get adminDrawerTranscoding => 'Transkodierung';

  @override
  String get adminDrawerResume => 'Fortsetzen';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Geräte';

  @override
  String get adminDrawerActivity => 'Aktivität';

  @override
  String get adminDrawerNetworking => 'Netzwerk';

  @override
  String get adminDrawerApiKeys => 'API-Schlüssel';

  @override
  String get adminDrawerBackups => 'Backups';

  @override
  String get adminDrawerLogs => 'Protokolle';

  @override
  String get adminDrawerScheduledTasks => 'Geplante Aufgaben';

  @override
  String get adminDrawerPlugins => 'Plugins';

  @override
  String get adminDrawerRepositories => 'Repositories';

  @override
  String get adminDrawerLiveTv => 'Live-TV';

  @override
  String get adminExitTooltip => 'Admin verlassen';

  @override
  String get adminDashboardLoadFailed =>
      'Dashboard konnte nicht geladen werden';

  @override
  String get adminMediaOverview => 'Medienübersicht';

  @override
  String get adminMediaTotalsError =>
      'Server-Medienstatistiken konnten nicht geladen werden.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Ein kurzer Überblick über die Inhalte auf diesem Server.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Plugin-Updates verfügbar: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Plugins, die einen Neustart erfordern: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Fehlgeschlagene geplante Aufgaben: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Aktuelle Warnungs-/Fehlereinträge: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Medienverteilung';

  @override
  String get analyticsVideoCodecs => 'Video-Codecs';

  @override
  String get analyticsAudioCodecs => 'Audio-Codecs';

  @override
  String get analyticsContainers => 'Container';

  @override
  String get analyticsTopGenres => 'Top-Genres';

  @override
  String get analyticsReleaseYears => 'Erscheinungsjahre';

  @override
  String get analyticsContentRatings => 'Altersfreigaben';

  @override
  String get analyticsRuntimeBuckets => 'Laufzeitgruppen';

  @override
  String get analyticsFileFormats => 'Dateiformate';

  @override
  String get analyticsNoData => 'Keine Daten verfügbar.';

  @override
  String get adminServerInfo => 'Serverinformationen';

  @override
  String get adminRestartPending => 'Neustart ausstehend';

  @override
  String get adminServerPaths => 'Serverpfade';

  @override
  String get adminServerActions => 'Serveraktionen';

  @override
  String get adminRestartServer => 'Server neu starten';

  @override
  String get adminShutdownServer => 'Server herunterfahren';

  @override
  String get adminScanLibraries => 'Bibliotheken scannen';

  @override
  String get adminLibraryScanStarted => 'Bibliotheksscan gestartet';

  @override
  String errorGeneric(String error) {
    return 'Fehler: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Server-Neustart wird durchgeführt';

  @override
  String get adminServerRebootMessage =>
      'Server-Neustart wird durchgeführt, bitte starte Moon TV neu';

  @override
  String get adminActiveSessions => 'Aktive Sitzungen';

  @override
  String get adminSessionsLoadFailed =>
      'Sitzungen konnten nicht geladen werden';

  @override
  String get adminNoActiveSessions => 'Keine aktiven Sitzungen';

  @override
  String get adminRecentActivity => 'Letzte Aktivität';

  @override
  String get adminNoRecentActivity => 'Keine aktuelle Aktivität';

  @override
  String adminCommandFailed(String error) {
    return 'Befehl fehlgeschlagen: $error';
  }

  @override
  String get adminSendMessage => 'Nachricht senden';

  @override
  String get adminMessageTextHint => 'Nachrichtentext';

  @override
  String get adminSetVolume => 'Lautstärke einstellen';

  @override
  String get sessionPrev => 'Zurück';

  @override
  String get sessionRewind => 'Zurückspulen';

  @override
  String get sessionForward => 'Vorspulen';

  @override
  String get sessionNext => 'Weiter';

  @override
  String get sessionVolumeDown => 'Leiser';

  @override
  String get sessionVolumeUp => 'Lauter';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Wird wiedergegeben';

  @override
  String get volume => 'Lautstärke';

  @override
  String get actions => 'Aktionen';

  @override
  String get videoCodec => 'Video-Codec';

  @override
  String get audioCodec => 'Audio-Codec';

  @override
  String get hwAccel => 'HW-Beschleunigung';

  @override
  String get completion => 'Abschluss';

  @override
  String get direct => 'Direkt';

  @override
  String get adminDisconnect => 'Trennen';

  @override
  String get failedToLoad => 'Laden fehlgeschlagen';

  @override
  String get adminClearDates => 'Daten löschen';

  @override
  String get adminActivitySeverityAll => 'Alle Schweregrade';

  @override
  String get adminActivityDateRange => 'Zeitraum';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Aktivitätsprotokoll konnte nicht geladen werden: $error';
  }

  @override
  String get adminNoActivityEntries => 'Keine Aktivitätseinträge';

  @override
  String get adminEditDeviceName => 'Gerätename bearbeiten';

  @override
  String get adminCustomName => 'Benutzerdefinierter Name';

  @override
  String get adminDeviceNameUpdated => 'Gerätename aktualisiert';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Gerät konnte nicht aktualisiert werden: $error';
  }

  @override
  String get adminDeleteDevice => 'Gerät löschen';

  @override
  String get adminDeviceDeleted => 'Gerät gelöscht';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Gerät konnte nicht gelöscht werden: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Gerät „$name“ entfernen? Der Benutzer muss sich auf diesem Gerät erneut anmelden.';
  }

  @override
  String get adminDeleteAllDevices => 'Alle Geräte löschen';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count Geräte entfernen? Betroffene Benutzer müssen sich erneut anmelden. Ihr aktuelles Gerät ist nicht betroffen.';
  }

  @override
  String get adminDevicesDeletedAll => 'Geräte entfernt';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Einige Geräte wurden entfernt; $count konnten nicht entfernt werden.';
  }

  @override
  String get adminDevicesLoadFailed => 'Geräte konnten nicht geladen werden';

  @override
  String get adminSearchDevices => 'Geräte suchen';

  @override
  String get adminThisDevice => 'Dieses Gerät';

  @override
  String get adminEditName => 'Name bearbeiten';

  @override
  String get adminLibrariesLoadFailed =>
      'Bibliotheken konnten nicht geladen werden';

  @override
  String get adminNoLibraries => 'Keine Bibliotheken konfiguriert';

  @override
  String get adminScanAllLibraries => 'Alle Bibliotheken scannen';

  @override
  String get adminAddLibrary => 'Bibliothek hinzufügen';

  @override
  String adminScanFailed(String error) {
    return 'Scan konnte nicht gestartet werden: $error';
  }

  @override
  String get adminRenameLibrary => 'Bibliothek umbenennen';

  @override
  String get adminNewName => 'Neuer Name';

  @override
  String adminLibraryRenamed(String name) {
    return 'Bibliothek umbenannt in „$name“';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Umbenennen fehlgeschlagen: $error';
  }

  @override
  String get adminDeleteLibrary => 'Bibliothek löschen';

  @override
  String adminLibraryDeleted(String name) {
    return 'Bibliothek „$name“ gelöscht';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Bibliothek konnte nicht gelöscht werden: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Pfad konnte nicht hinzugefügt werden: $error';
  }

  @override
  String get adminRemovePath => 'Pfad entfernen';

  @override
  String adminRemovePathConfirm(String path) {
    return '„$path“ aus dieser Bibliothek entfernen?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Pfad konnte nicht entfernt werden: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Bibliotheksoptionen gespeichert';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Optionen konnten nicht gespeichert werden: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Bibliothek konnte nicht geladen werden';

  @override
  String get adminNoMediaPaths => 'Keine Medienpfade konfiguriert';

  @override
  String get adminAddPath => 'Pfad hinzufügen';

  @override
  String get adminBrowseFilesystem => 'Server-Dateisystem durchsuchen:';

  @override
  String get adminSaveOptions => 'Optionen speichern';

  @override
  String get adminPreferredMetadataLanguage => 'Bevorzugte Metadatensprache';

  @override
  String get adminMetadataLanguageHint => 'z. B. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metadaten-Ländercode';

  @override
  String get adminMetadataCountryHint => 'z. B. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Pfade';

  @override
  String get adminLibraryTabOptions => 'Optionen';

  @override
  String get adminLibraryTabDownloaders => 'Downloader';

  @override
  String get adminLibMetadataSavers => 'Metadaten-Speicherer';

  @override
  String get adminLibSubtitleDownloaders => 'Untertitel-Downloader';

  @override
  String get adminLibLyricDownloaders => 'Liedtext-Downloader';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metadaten-Downloader: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Bildquellen: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Dieser Server bietet keine Downloader für diesen Bibliothekstyp.';

  @override
  String get adminLibrarySectionGeneral => 'Allgemein';

  @override
  String get adminLibrarySectionMetadata => 'Metadaten';

  @override
  String get adminLibrarySectionEmbedded => 'Eingebettete Informationen';

  @override
  String get adminLibrarySectionSubtitles => 'Untertitel';

  @override
  String get adminLibrarySectionImages => 'Bilder';

  @override
  String get adminLibrarySectionSeries => 'Serien';

  @override
  String get adminLibrarySectionMusic => 'Musik';

  @override
  String get adminLibrarySectionMovies => 'Filme';

  @override
  String get adminLibRealtimeMonitor => 'Echtzeitüberwachung aktivieren';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Dateiänderungen erkennen und automatisch verarbeiten.';

  @override
  String get adminLibArchiveMediaFiles => 'Archive als Mediendateien behandeln';

  @override
  String get adminLibEnablePhotos => 'Fotos anzeigen';

  @override
  String get adminLibSaveLocalMetadata =>
      'Bildmaterial in Medienordnern speichern';

  @override
  String get adminLibRefreshInterval => 'Automatische Metadatenaktualisierung';

  @override
  String get adminLibRefreshNever => 'Nie';

  @override
  String get adminLibDefault => 'Standard';

  @override
  String get adminLibDisplayTitle => 'Anzeige';

  @override
  String get adminLibDisplaySection => 'Bibliotheksanzeige';

  @override
  String get adminLibFolderView =>
      'Ordneransicht anzeigen, um einfache Medienordner darzustellen';

  @override
  String get adminLibSpecialsInSeasons =>
      'Specials in den Staffeln anzeigen, in denen sie ausgestrahlt wurden';

  @override
  String get adminLibGroupMovies => 'Filme in Sammlungen gruppieren';

  @override
  String get adminLibGroupShows => 'Serien in Sammlungen gruppieren';

  @override
  String get adminLibExternalSuggestions =>
      'Externe Inhalte in Vorschlägen anzeigen';

  @override
  String get adminLibDateAddedSection => 'Verhalten für Hinzufügedatum';

  @override
  String get adminLibDateAddedLabel => 'Hinzufügedatum verwenden von';

  @override
  String get adminLibDateAddedImport => 'Datum des Scans in die Bibliothek';

  @override
  String get adminLibDateAddedFile => 'Erstellungsdatum der Datei';

  @override
  String get adminLibMetadataTitle => 'Metadaten und Bilder';

  @override
  String get adminLibMetadataLangSection => 'Bevorzugte Metadatensprache';

  @override
  String get adminLibChaptersSection => 'Kapitel';

  @override
  String get adminLibDummyChapterDuration =>
      'Dauer von Platzhalter-Kapiteln (Sekunden)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Länge der Kapitel, die für Medien ohne Kapitel erzeugt werden. 0 deaktiviert die Funktion.';

  @override
  String get adminLibChapterImageResolution => 'Auflösung der Kapitelbilder';

  @override
  String get adminLibNfoTitle => 'NFO-Einstellungen';

  @override
  String get adminLibNfoHelp =>
      'NFO-Metadaten sind mit Kodi und ähnlichen Clients kompatibel. Die Einstellungen gelten für alle Bibliotheken, die NFO-Metadaten speichern.';

  @override
  String get adminLibKodiUser =>
      'Benutzer, dessen Wiedergabedaten in NFO-Dateien gespeichert werden';

  @override
  String get adminLibSaveImagePaths => 'Bildpfade in NFO-Dateien speichern';

  @override
  String get adminLibPathSubstitution =>
      'Pfadersetzung für NFO-Bildpfade aktivieren';

  @override
  String get adminLibExtraThumbs =>
      'Extrafanart-Bilder in einen Extrathumbs-Ordner kopieren';

  @override
  String get adminLibNone => 'Keine';

  @override
  String adminLibRefreshDays(int days) {
    return '$days Tage';
  }

  @override
  String get adminLibEmbeddedTitles => 'Eingebettete Titel verwenden';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Eingebettete Titel für Extras verwenden';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Eingebettete Episodeninformationen verwenden';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Eingebettete Untertitel zulassen';

  @override
  String get adminLibEmbeddedAllowAll => 'Alle zulassen';

  @override
  String get adminLibEmbeddedAllowText => 'Nur Text';

  @override
  String get adminLibEmbeddedAllowImage => 'Nur Bild';

  @override
  String get adminLibEmbeddedAllowNone => 'Keine';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Download überspringen, wenn eingebettete Untertitel vorhanden sind';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Download überspringen, wenn die Audiospur der Download-Sprache entspricht';

  @override
  String get adminLibRequirePerfectMatch =>
      'Exakte Untertitel-Übereinstimmung verlangen';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Untertitel in Medienordnern speichern';

  @override
  String get adminLibChapterImageExtraction => 'Kapitelbilder extrahieren';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Kapitelbilder während des Bibliotheksscans extrahieren';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay-Bildextraktion aktivieren';

  @override
  String get adminLibTrickplayDuringScan =>
      'Trickplay-Bilder während des Bibliotheksscans extrahieren';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay-Bilder in Medienordnern speichern';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Serien automatisch zusammenführen, die über mehrere Ordner verteilt sind';

  @override
  String get adminLibSeasonZeroName => 'Anzeigename für Staffel 0';

  @override
  String get adminLibLufsScan => 'LUFS-Scan für Audionormalisierung aktivieren';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Nicht-standardmäßigen Interpreten-Tag bevorzugen';

  @override
  String get adminLibAutoAddToCollection =>
      'Filme automatisch zu Sammlungen hinzufügen';

  @override
  String get adminLibraryNameRequired => 'Bibliotheksname ist erforderlich';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Bibliothek konnte nicht erstellt werden: $error';
  }

  @override
  String get adminLibraryName => 'Bibliotheksname';

  @override
  String get adminSelectedPaths => 'Ausgewählte Pfade:';

  @override
  String get adminNoPathsAdded =>
      'Keine Pfade hinzugefügt (kann später ergänzt werden)';

  @override
  String get adminCreateLibrary => 'Bibliothek erstellen';

  @override
  String get paths => 'Pfade:';

  @override
  String get adminDisableUser => 'Benutzer deaktivieren';

  @override
  String get adminEnableUser => 'Benutzer aktivieren';

  @override
  String adminDisableUserConfirm(String name) {
    return '$name deaktivieren? Sie können sich nicht anmelden.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '$name aktivieren? Sie können sich erneut anmelden.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Benutzer „$name“ deaktiviert';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Benutzer „$name“ aktiviert';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Benutzerrichtlinie konnte nicht aktualisiert werden: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Benutzer konnten nicht geladen werden';

  @override
  String get adminSearchUsers => 'Benutzer suchen';

  @override
  String get adminEditUser => 'Benutzer bearbeiten';

  @override
  String get adminAddUser => 'Benutzer hinzufügen';

  @override
  String adminUserCreateFailed(String error) {
    return 'Benutzer konnte nicht erstellt werden: $error';
  }

  @override
  String get adminCreateUser => 'Benutzer erstellen';

  @override
  String get adminPasswordOptional => 'Passwort (optional)';

  @override
  String get adminUsernameRequired => 'Benutzername darf nicht leer sein';

  @override
  String get adminNoProfileChanges => 'Keine Profiländerungen zu speichern';

  @override
  String get adminProfileSaved => 'Profil gespeichert';

  @override
  String adminSaveFailed(String error) {
    return 'Speichern fehlgeschlagen: $error';
  }

  @override
  String get adminPermissionsSaved => 'Berechtigungen gespeichert';

  @override
  String get adminPasswordsMismatch => 'Passwörter stimmen nicht überein';

  @override
  String adminFailed(String error) {
    return 'Fehlgeschlagen: $error';
  }

  @override
  String get adminUserLoadFailed => 'Benutzer konnte nicht geladen werden';

  @override
  String get adminBackToUsers => 'Zurück zu Benutzer';

  @override
  String get adminSaveProfile => 'Profil speichern';

  @override
  String get adminDeleteUser => 'Benutzer löschen';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Administratoren haben vollständigen Zugriff auf den Server. Mit Vorsicht vergeben.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Versteckter Benutzer';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get adminAllowMediaPlayback => 'Medienwiedergabe erlauben';

  @override
  String get adminAllowAudioTranscoding => 'Audio-Transkodierung erlauben';

  @override
  String get adminAllowVideoTranscoding => 'Video-Transkodierung erlauben';

  @override
  String get adminAllowRemuxing => 'Remuxing erlauben';

  @override
  String get adminForceRemoteTranscoding =>
      'Remote-Quell-Transkodierung erzwingen';

  @override
  String get adminAllowContentDeletion => 'Inhaltslöschung erlauben';

  @override
  String get adminAllowContentDownloading => 'Inhaltsdownload erlauben';

  @override
  String get adminAllowPublicSharing => 'Öffentliches Teilen erlauben';

  @override
  String get adminAllowRemoteControl =>
      'Fernsteuerung anderer Benutzer erlauben';

  @override
  String get adminAllowSharedDeviceControl =>
      'Gemeinsame Gerätesteuerung erlauben';

  @override
  String get adminAllowRemoteAccess => 'Fernzugriff erlauben';

  @override
  String get adminRemoteBitrateLimit => 'Remote-Client-Bitrate-Limit (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Leer lassen für kein Limit';

  @override
  String get adminMaxActiveSessions => 'Maximale aktive Sitzungen';

  @override
  String get adminAllowLiveTvAccess => 'Live-TV-Zugriff erlauben';

  @override
  String get adminAllowLiveTvManagement => 'Live-TV-Verwaltung erlauben';

  @override
  String get adminAllowCollectionManagement => 'Sammlungsverwaltung erlauben';

  @override
  String get adminAllowSubtitleManagement => 'Untertitelverwaltung erlauben';

  @override
  String get adminAllowLyricManagement => 'Liedtext-Verwaltung erlauben';

  @override
  String get adminSavePermissions => 'Berechtigungen speichern';

  @override
  String get adminEnableAllLibraryAccess =>
      'Zugriff auf alle Bibliotheken aktivieren';

  @override
  String get adminSaveAccess => 'Zugriff speichern';

  @override
  String get adminChangePassword => 'Passwort ändern';

  @override
  String get adminNewPassword => 'Neues Passwort';

  @override
  String get adminConfirmPassword => 'Passwort bestätigen';

  @override
  String get adminSetPassword => 'Passwort festlegen';

  @override
  String get adminResetPassword => 'Passwort zurücksetzen';

  @override
  String get adminPasswordReset => 'Passwort zurücksetzen';

  @override
  String get adminPasswordUpdated => 'Passwort aktualisiert';

  @override
  String get adminUserSettings => 'Benutzereinstellungen';

  @override
  String get adminLibraryAccess => 'Zugang zur Bibliothek';

  @override
  String get adminDeviceAndChannelAccess => 'Geräte- und Kanalzugriff';

  @override
  String get adminEnableAllDevices =>
      'Ermöglichen Sie den Zugriff auf alle Geräte';

  @override
  String get adminEnableAllChannels =>
      'Ermöglichen Sie den Zugriff auf alle Kanäle';

  @override
  String get adminParentalControl => 'Jugendschutz';

  @override
  String get adminMaxParentalRating => 'Maximal erlaubte Altersfreigabe';

  @override
  String get adminMaxParentalRatingHint =>
      'Inhalte mit einer höheren Freigabe werden für diesen Benutzer ausgeblendet.';

  @override
  String get adminParentalRatingNone => 'Keine';

  @override
  String get adminBlockUnratedItems =>
      'Inhalte ohne oder mit unbekannter Altersfreigabe blockieren';

  @override
  String get adminUnratedBook => 'Bücher';

  @override
  String get adminUnratedChannelContent => 'Kanäle';

  @override
  String get adminUnratedLiveTvChannel => 'Live-TV';

  @override
  String get adminUnratedMovie => 'Filme';

  @override
  String get adminUnratedMusic => 'Musik';

  @override
  String get adminUnratedTrailer => 'Trailer';

  @override
  String get adminUnratedSeries => 'Serien';

  @override
  String get adminAccessSchedules => 'Zugriffszeiten';

  @override
  String get adminAccessSchedulesHint =>
      'Zugriff nur während der unten festgelegten Zeiten erlauben. Ohne Zeitplan ist der Zugriff ganztägig erlaubt.';

  @override
  String get adminAddSchedule => 'Zeitplan hinzufügen';

  @override
  String get adminScheduleDay => 'Tag';

  @override
  String get adminScheduleStart => 'Beginn';

  @override
  String get adminScheduleEnd => 'Ende';

  @override
  String get adminDayEveryday => 'Täglich';

  @override
  String get adminDayWeekday => 'Wochentag';

  @override
  String get adminDayWeekend => 'Wochenende';

  @override
  String get adminDaySunday => 'Sonntag';

  @override
  String get adminDayMonday => 'Montag';

  @override
  String get adminDayTuesday => 'Dienstag';

  @override
  String get adminDayWednesday => 'Mittwoch';

  @override
  String get adminDayThursday => 'Donnerstag';

  @override
  String get adminDayFriday => 'Freitag';

  @override
  String get adminDaySaturday => 'Samstag';

  @override
  String get adminAllowedTags => 'Erlaubte Tags';

  @override
  String get adminAllowedTagsHint =>
      'Nur Inhalte mit diesen Tags werden angezeigt. Leer lassen, um alle zuzulassen.';

  @override
  String get adminBlockedTags => 'Blockierte Tags';

  @override
  String get adminBlockedTagsHint =>
      'Inhalte mit diesen Tags werden für diesen Benutzer ausgeblendet.';

  @override
  String get adminAddTag => 'Tag hinzufügen';

  @override
  String get adminEnabledDevices => 'Aktivierte Geräte';

  @override
  String get adminEnabledChannels => 'Aktivierte Kanäle';

  @override
  String get adminAuthProvider => 'Authentifizierungsanbieter';

  @override
  String get adminPasswordResetProvider =>
      'Anbieter zum Zurücksetzen des Passworts';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Maximale Fehlversuche bis zur Sperrung';

  @override
  String get adminLoginAttemptsHint =>
      '0 für den Standardwert, -1 deaktiviert die Sperrung.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-Zugriff';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Erstellen von und Beitreten zu Gruppen erlauben';

  @override
  String get adminSyncPlayJoin => 'Beitreten zu Gruppen erlauben';

  @override
  String get adminSyncPlayNone => 'Kein Zugriff';

  @override
  String get adminContentDeletionFolders => 'Löschen von Inhalten erlauben aus';

  @override
  String get adminResetPasswordWarning =>
      'Dadurch wird das Passwort entfernt. Der Benutzer kann sich ohne Passwort anmelden.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Der Server hat HTTP $status zurückgegeben.';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Sind Sie sicher, dass Sie $name löschen möchten?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Benutzer „$name“ gelöscht';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Benutzer konnte nicht gelöscht werden: $error';
  }

  @override
  String get adminCreateApiKey => 'API-Schlüssel erstellen';

  @override
  String get adminAppName => 'App-Name';

  @override
  String get adminApiKeyCreated => 'API-Schlüssel erstellt';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Schlüssel erfolgreich erstellt. Der Server hat das Token nicht zurückgegeben. Prüfe die Server-API-Schlüssel.';

  @override
  String get adminKeyCopied => 'Schlüssel in Zwischenablage kopiert';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Fehler beim Erstellen des Schlüssels: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Schlüssel-Token fehlt in der Serverantwort';

  @override
  String get adminRevokeApiKey => 'API-Schlüssel widerrufen';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Schlüssel für $name widerrufen?';
  }

  @override
  String get adminApiKeyRevoked => 'API-Schlüssel widerrufen';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Schlüssel konnte nicht widerrufen werden: $error';
  }

  @override
  String get adminApiKeysLoadFailed =>
      'API-Schlüssel konnten nicht geladen werden';

  @override
  String get adminApiKeysTitle => 'API-Schlüssel';

  @override
  String get adminCreateKey => 'Schlüssel erstellen';

  @override
  String get adminNoApiKeys => 'Keine API-Schlüssel gefunden';

  @override
  String get adminUnknownApp => 'Unbekannte App';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nErstellt: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Backup erstellen';

  @override
  String get adminBackupInclude =>
      'Wählen Sie aus, was in das Backup aufgenommen werden soll.';

  @override
  String get adminBackupDatabase => 'Datenbank';

  @override
  String get adminBackupDatabaseAlways => 'Immer enthalten';

  @override
  String get adminBackupMetadata => 'Metadaten';

  @override
  String get adminBackupSubtitles => 'Untertitel';

  @override
  String get adminBackupTrickplay => 'Trickplay-Bilder';

  @override
  String get adminCreatingBackup => 'Backup wird erstellt...';

  @override
  String get adminBackupCreated => 'Backup erfolgreich erstellt';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Backup konnte nicht erstellt werden: $error';
  }

  @override
  String get adminBackupPathMissing => 'Backup-Pfad fehlt in der Serverantwort';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Manifest konnte nicht geladen werden: $error';
  }

  @override
  String get adminConfirmRestore => 'Wiederherstellung bestätigen';

  @override
  String get adminRestoringBackup => 'Backup wird wiederhergestellt...';

  @override
  String adminRestoreFailed(String error) {
    return 'Sicherung konnte nicht wiederhergestellt werden: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Backups konnten nicht geladen werden';

  @override
  String get adminCreateBackup => 'Backup erstellen';

  @override
  String get adminNoBackups => 'Keine Backups gefunden';

  @override
  String get adminViewDetails => 'Details anzeigen';

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get adminLogsLoadFailed =>
      'Serverprotokolle konnten nicht geladen werden';

  @override
  String get adminNoLogFiles => 'Keine Protokolldateien gefunden';

  @override
  String get adminLogCopied => 'Protokoll in Zwischenablage kopiert';

  @override
  String get adminSaveLogFile => 'Protokolldatei speichern';

  @override
  String adminSavedTo(String path) {
    return 'Gespeichert unter $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Datei konnte nicht gespeichert werden: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName konnte nicht geladen werden';
  }

  @override
  String get adminSearchInLog => 'Im Protokoll suchen';

  @override
  String get adminNoMatchingLines => 'Keine übereinstimmenden Zeilen';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Aufgaben konnten nicht geladen werden: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Keine geplanten Aufgaben gefunden';

  @override
  String get adminNoTasksMatchFilter =>
      'Keine Aufgaben stimmen mit dem aktuellen Filter überein';

  @override
  String adminTaskStartFailed(String error) {
    return 'Aufgabe konnte nicht gestartet werden: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Aufgabe konnte nicht gestoppt werden: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Aufgabe konnte nicht geladen werden: $error';
  }

  @override
  String get adminRunNow => 'Jetzt ausführen';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Auslöser konnte nicht entfernt werden: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Auslöser konnte nicht hinzugefügt werden: $error';
  }

  @override
  String get adminLastExecution => 'Letzte Ausführung';

  @override
  String get adminTriggers => 'Auslöser';

  @override
  String get adminAddTrigger => 'Auslöser hinzufügen';

  @override
  String get adminNoTriggers => 'Keine Auslöser konfiguriert';

  @override
  String get adminTriggerType => 'Auslösertyp';

  @override
  String get adminTimeLimit => 'Zeitlimit (optional)';

  @override
  String get adminNoLimit => 'Kein Limit';

  @override
  String adminHours(String hours) {
    return '$hours Stunde(n)';
  }

  @override
  String get adminDayOfWeek => 'Wochentag';

  @override
  String get adminSearchPlugins => 'Plugins suchen...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Plugin konnte nicht umgeschaltet werden: $error';
  }

  @override
  String get adminUninstallPlugin => 'Plugin deinstallieren';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Sind Sie sicher, dass Sie „$name“ deinstallieren möchten?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Plugin konnte nicht deinstalliert werden: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Paket konnte nicht installiert werden: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Update konnte nicht installiert werden: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Plugins konnten nicht geladen werden: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Keine Plugins stimmen mit deiner Suche überein';

  @override
  String get adminNoPluginsInstalled => 'Keine Plugins installiert';

  @override
  String adminInstallUpdate(String version) {
    return 'Update installieren (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Katalog konnte nicht geladen werden: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Keine Pakete stimmen mit deiner Suche überein';

  @override
  String get adminNoPackagesAvailable => 'Keine Pakete verfügbar';

  @override
  String get adminExperimentalIntegration => 'Experimentelle Integration';

  @override
  String get adminExperimentalWarning =>
      'Plugin-Einstellungsintegration ist noch experimentell. Einige Einstellungsseiten werden möglicherweise nicht korrekt dargestellt.';

  @override
  String get continueAction => 'Fortfahren';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '„$name“ wird nach dem Neustart des Servers entfernt';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Deinstallation fehlgeschlagen: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Aktualisierung von „$name“ auf v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Einstellungen können nicht geöffnet werden: Auth-Token fehlt.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Plugin konnte nicht geladen werden: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin nicht gefunden';

  @override
  String adminPluginVersion(String version) {
    return 'Version $version';
  }

  @override
  String get adminEnablePlugin => 'Plugin aktivieren';

  @override
  String get adminPluginSettingsPage => 'Plugin-Einstellungsseite';

  @override
  String get adminRevisionHistory => 'Änderungshistorie';

  @override
  String get adminNoChangelog => 'Kein Änderungsprotokoll verfügbar.';

  @override
  String get adminRemoveRepository => 'Repository entfernen';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Sind Sie sicher, dass Sie „$name“ entfernen möchten?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Repositorys konnten nicht gespeichert werden: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Repositorys konnten nicht geladen werden: $error';
  }

  @override
  String get adminRepositoryNameHint => 'z. B. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'Repository-URL';

  @override
  String get adminAddEntry => 'Eintrag hinzufügen';

  @override
  String get adminInvalidUrl => 'Ungültige URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Plugin-Einstellungen können nicht geladen werden: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri konnte nicht geöffnet werden';
  }

  @override
  String get adminOpenInBrowser => 'Im Browser öffnen';

  @override
  String get adminOpenExternally => 'Extern öffnen';

  @override
  String get adminGeneralSettings => 'Allgemeine Einstellungen';

  @override
  String get adminServerName => 'Servername';

  @override
  String get adminPreferredMetadataCountry => 'Bevorzugtes Metadatenland';

  @override
  String get adminCachePath => 'Cache-Pfad';

  @override
  String get adminMetadataPath => 'Metadatenpfad';

  @override
  String get adminLibraryScanConcurrency => 'Bibliotheksscan-Parallelität';

  @override
  String get adminParallelImageEncodingLimit =>
      'Paralleles Bildkodierungslimit';

  @override
  String get adminSlowResponseThreshold =>
      'Schwellenwert für langsame Antwort (ms)';

  @override
  String get adminBrandingSaved => 'Branding-Einstellungen gespeichert';

  @override
  String get adminBrandingLoadFailed =>
      'Branding-Einstellungen konnten nicht geladen werden';

  @override
  String get adminLoginDisclaimer => 'Anmelde-Haftungsausschluss';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML, das unter dem Anmeldeformular angezeigt wird';

  @override
  String get adminCustomCss => 'Benutzerdefiniertes CSS';

  @override
  String get adminCustomCssHint =>
      'Benutzerdefiniertes CSS für das Web-Interface';

  @override
  String get adminEnableSplashScreen => 'Startbildschirm aktivieren';

  @override
  String get adminStreamingSaved => 'Streaming-Einstellungen gespeichert';

  @override
  String get adminStreamingLoadFailed =>
      'Streaming-Einstellungen konnten nicht geladen werden';

  @override
  String get adminStreamingDescription =>
      'Globale Streaming-Bitrate-Limits für Remote-Verbindungen festlegen.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Remote-Client-Bitrate-Limit (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Leer lassen oder 0 für unbegrenzt';

  @override
  String get adminPlaybackSaved => 'Wiedergabe-Einstellungen gespeichert';

  @override
  String get adminPlaybackLoadFailed =>
      'Wiedergabe-Einstellungen konnten nicht geladen werden';

  @override
  String get adminPlaybackTranscoding => 'Wiedergabe / Transkodierung';

  @override
  String get adminHardwareAcceleration => 'Hardwarebeschleunigung';

  @override
  String get adminVaapiDevice => 'VA-API-Gerät';

  @override
  String get adminEnableHardwareEncoding => 'Hardwarekodierung aktivieren';

  @override
  String get adminEnableHardwareDecoding =>
      'Hardwaredekodierung aktivieren für:';

  @override
  String get adminEncodingThreads => 'Kodierungsthreads';

  @override
  String get adminAutomatic => '0 = automatisch';

  @override
  String get adminTranscodingTempPath => 'Transkodierungs-Temporärpfad';

  @override
  String get adminEnableFallbackFont => 'Ersatzschriftart aktivieren';

  @override
  String get adminFallbackFontPath => 'Ersatzschriftart-Pfad';

  @override
  String get adminAllowSegmentDeletion => 'Segmentlöschung erlauben';

  @override
  String get adminSegmentKeepSeconds => 'Segmente behalten (Sekunden)';

  @override
  String get adminThrottleBuffering => 'Pufferung drosseln';

  @override
  String get adminTrickplaySaved => 'Trickplay-Einstellungen gespeichert';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay-Einstellungen konnten nicht geladen werden';

  @override
  String get adminEnableHardwareAcceleration =>
      'Hardwarebeschleunigung aktivieren';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Nur Schlüsselbild-Extraktion aktivieren';

  @override
  String get adminKeyFrameSubtitle => 'Schneller, aber geringere Genauigkeit';

  @override
  String get adminScanBehavior => 'Scanverhalten';

  @override
  String get adminProcessPriority => 'Prozesspriorität';

  @override
  String get adminImageSettings => 'Bildeinstellungen';

  @override
  String get adminIntervalMs => 'Intervall (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Wie oft Frames aufgenommen werden';

  @override
  String get adminWidthResolutions => 'Breitenauflösungen';

  @override
  String get adminTileWidth => 'Kachelbreite';

  @override
  String get adminTileHeight => 'Kachelhöhe';

  @override
  String get adminQualitySubtitle =>
      'Niedrigere Werte = bessere Qualität, größere Dateien';

  @override
  String get adminProcessThreads => 'Verarbeitungsthreads';

  @override
  String get adminResumeSaved => 'Fortsetzen-Einstellungen gespeichert';

  @override
  String get adminResumeLoadFailed =>
      'Fortsetzen-Einstellungen konnten nicht geladen werden';

  @override
  String get adminResumeDescription =>
      'Konfiguriere, wann Inhalte als teilweise oder vollständig wiedergegeben markiert werden.';

  @override
  String get adminMinResumePercentage => 'Mindest-Fortsetzungsprozentsatz';

  @override
  String get adminMinResumeSubtitle =>
      'Inhalte müssen über diesen Prozentsatz hinaus abgespielt werden, um den Fortschritt zu speichern';

  @override
  String get adminMaxResumePercentage => 'Maximaler Fortsetzungsprozentsatz';

  @override
  String get adminMaxResumeSubtitle =>
      'Inhalte gelten nach diesem Prozentsatz als vollständig wiedergegeben';

  @override
  String get adminMinResumeDuration => 'Mindest-Fortsetzungsdauer (Sekunden)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Kürzere Elemente sind nicht fortsetzbar';

  @override
  String get audiobooks => 'Hörbücher';

  @override
  String get adminMinAudiobookResume =>
      'Mindest-Hörbuch-Fortsetzungsprozentsatz';

  @override
  String get adminMaxAudiobookResume =>
      'Maximaler Hörbuch-Fortsetzungsprozentsatz';

  @override
  String get adminNetworkingSaved =>
      'Netzwerkeinstellungen gespeichert. Ein Serverneustart kann erforderlich sein.';

  @override
  String get adminNetworkingLoadFailed =>
      'Netzwerkeinstellungen konnten nicht geladen werden';

  @override
  String get adminNetworkingWarning =>
      'Änderungen an den Netzwerkeinstellungen können einen Serverneustart erfordern.';

  @override
  String get adminEnableRemoteAccess => 'Fernzugriff aktivieren';

  @override
  String get ports => 'Häfen';

  @override
  String get adminHttpPort => 'HTTP-Port';

  @override
  String get adminHttpsPort => 'HTTPS-Port';

  @override
  String get adminPublicHttpsPort => 'Öffentlicher HTTPS-Port';

  @override
  String get adminBaseUrl => 'Basis-URL';

  @override
  String get adminBaseUrlHint => 'z. B. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS aktivieren';

  @override
  String get adminLocalNetwork => 'Lokales Netzwerk';

  @override
  String get adminLocalNetworkAddresses => 'Lokale Netzwerkadressen';

  @override
  String get adminKnownProxies => 'Bekannte Proxys';

  @override
  String get adminRemoteIpFilter => 'Remote-IP-Filter';

  @override
  String get adminRemoteIpFilterEntries => 'Remote-IP-Filter';

  @override
  String get adminCertificatePath => 'Zertifikatspfad';

  @override
  String get whitelist => 'Whitelist';

  @override
  String get blacklist => 'Schwarze Liste';

  @override
  String get notSet => 'Nicht gesetzt';

  @override
  String get adminMetadataSaved => 'Metadaten gespeichert';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Metadaten konnten nicht geladen werden: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Metadaten konnten nicht gespeichert werden: $error';
  }

  @override
  String get adminRefreshMetadata => 'Metadaten aktualisieren';

  @override
  String get recursive => 'Rekursiv';

  @override
  String get adminReplaceAllMetadata => 'Alle Metadaten ersetzen';

  @override
  String get adminReplaceAllImages => 'Alle Bilder ersetzen';

  @override
  String get adminMetadataRefreshRequested =>
      'Metadatenaktualisierung angefordert';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Metadaten konnten nicht aktualisiert werden: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Keine Remote-Treffer gefunden';

  @override
  String get adminRemoteResults => 'Remote-Ergebnisse';

  @override
  String get adminRemoteMetadataApplied => 'Remote-Metadaten angewendet';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Remote-Suche fehlgeschlagen: $error';
  }

  @override
  String get adminUpdateContentType => 'Inhaltstyp aktualisieren';

  @override
  String get adminContentType => 'Inhaltstyp';

  @override
  String get adminContentTypeUpdated => 'Inhaltstyp aktualisiert';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Inhaltstyp konnte nicht aktualisiert werden: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Metadaten-Editor konnte nicht geladen werden';

  @override
  String get adminNoPeopleEntries => 'Keine Personeneinträge';

  @override
  String get adminNoExternalIds => 'Keine externen IDs verfügbar';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType Bild aktualisiert';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Bild konnte nicht heruntergeladen werden: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nicht unterstütztes Bildformat';

  @override
  String get adminImageReadFailed =>
      'Ausgewähltes Bild konnte nicht gelesen werden';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType Bild hochgeladen';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Bild konnte nicht hochgeladen werden: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType Bild löschen';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType Bild gelöscht';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Bild konnte nicht gelöscht werden: $error';
  }

  @override
  String get adminAllProviders => 'Alle Anbieter';

  @override
  String get adminNoRemoteImages => 'Keine Remote-Bilder gefunden';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Tuner-Erkennung fehlgeschlagen: $error';
  }

  @override
  String get adminAddTuner => 'Tuner hinzufügen';

  @override
  String get adminEditTuner => 'Tuner bearbeiten';

  @override
  String get adminTunerTypeM3u => 'M3U-Tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Datei oder URL';

  @override
  String get adminTunerIpAddress => 'IP-Adresse des Tuners';

  @override
  String get adminTunerFriendlyName => 'Anzeigename';

  @override
  String get adminTunerUserAgent => 'User-Agent';

  @override
  String get adminTunerCount => 'Limit gleichzeitiger Verbindungen';

  @override
  String get adminTunerCountHelp =>
      'Die maximale Anzahl an Streams, die der Tuner gleichzeitig zulässt. 0 bedeutet unbegrenzt.';

  @override
  String get adminTunerFallbackBitrate => 'Maximale Fallback-Streaming-Bitrate';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Nur Favoriten-Kanäle importieren';

  @override
  String get adminTunerAllowHwTranscoding => 'Hardware-Transkodierung erlauben';

  @override
  String get adminTunerAllowFmp4 => 'fMP4-Transkodierungscontainer erlauben';

  @override
  String get adminTunerAllowStreamSharing => 'Stream-Sharing erlauben';

  @override
  String get adminTunerEnableStreamLooping => 'Stream-Schleife aktivieren';

  @override
  String get adminTunerIgnoreDts => 'DTS ignorieren';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Eingabe mit nativer Bildrate lesen';

  @override
  String get adminEditProvider => 'Anbieter bearbeiten';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Datei oder URL';

  @override
  String get adminXmltvMoviePrefix => 'Film-Präfix';

  @override
  String get adminXmltvMovieCategories => 'Film-Kategorien';

  @override
  String get adminXmltvCategoriesHelp =>
      'Mehrere Kategorien mit einem senkrechten Strich trennen.';

  @override
  String get adminXmltvKidsCategories => 'Kinder-Kategorien';

  @override
  String get adminXmltvNewsCategories => 'Nachrichten-Kategorien';

  @override
  String get adminXmltvSportsCategories => 'Sport-Kategorien';

  @override
  String get adminSdUsername => 'Benutzername';

  @override
  String get adminSdPassword => 'Passwort';

  @override
  String get adminSdCountry => 'Land';

  @override
  String get adminSdCountrySelect => 'Land auswählen';

  @override
  String get adminSdPostalCode => 'Postleitzahl';

  @override
  String get adminSdGetListings => 'Programmlisten abrufen';

  @override
  String get adminSdListings => 'Programmlisten';

  @override
  String get adminEnableAllTuners => 'Alle Tuner aktivieren';

  @override
  String get adminTunerType => 'Tuner-Typ';

  @override
  String get adminTunerAdded => 'Tuner hinzugefügt';

  @override
  String adminTunerAddFailed(String error) {
    return 'Tuner konnte nicht hinzugefügt werden: $error';
  }

  @override
  String get adminAddGuideProvider => 'Programmführer-Anbieter hinzufügen';

  @override
  String get adminProviderType => 'Anbietertyp';

  @override
  String get adminProviderAdded => 'Anbieter hinzugefügt';

  @override
  String adminProviderAddFailed(String error) {
    return 'Anbieter konnte nicht hinzugefügt werden: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Tuner konnte nicht entfernt werden: $error';
  }

  @override
  String get adminTunerResetRequested => 'Tuner-Zurücksetzung angefordert';

  @override
  String adminTunerResetFailed(String error) {
    return 'Tuner konnte nicht zurückgesetzt werden: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Dieser Tuner-Typ unterstützt kein Zurücksetzen.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Anbieter konnte nicht entfernt werden: $error';
  }

  @override
  String get adminRecordingSettings => 'Aufnahme-Einstellungen';

  @override
  String get adminPrePadding => 'Vorlaufzeit (Minuten)';

  @override
  String get adminPostPadding => 'Nachlaufzeit (Minuten)';

  @override
  String get adminRecordingPath => 'Aufnahmepfad';

  @override
  String get adminSeriesRecordingPath => 'Serienaufnahmepfad';

  @override
  String get adminMovieRecordingPath => 'Aufnahmepfad für Filme';

  @override
  String get adminGuideDays => 'Tage mit Programmdaten';

  @override
  String get adminGuideDaysAuto => 'Automatisch';

  @override
  String adminGuideDaysValue(int days) {
    return '$days Tage';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Pfad zur Nachbearbeitungsanwendung';

  @override
  String get adminRecordingPostProcessorArgs =>
      'Argumente für die Nachbearbeitung';

  @override
  String get adminSaveRecordingNfo => 'NFO-Metadaten für Aufnahmen speichern';

  @override
  String get adminSaveRecordingImages => 'Bilder für Aufnahmen speichern';

  @override
  String get adminLiveTvSectionTiming => 'Zeitsteuerung';

  @override
  String get adminLiveTvSectionPaths => 'Aufnahmepfade';

  @override
  String get adminLiveTvSectionPostProcessing => 'Nachbearbeitung';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Programmdaten: $value';
  }

  @override
  String get adminRecordingSettingsSaved =>
      'Aufnahme-Einstellungen gespeichert';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Einstellungen konnten nicht gespeichert werden: $error';
  }

  @override
  String get adminSetChannelMappings => 'Kanalzuordnungen festlegen';

  @override
  String get adminMappingJson => 'Zuordnungs-JSON';

  @override
  String get adminMappingJsonHint => 'Beispiel: Mappings der JSON-Nutzlast';

  @override
  String get adminChannelMappingsUpdated => 'Kanalzuordnungen aktualisiert';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Zuordnungen konnten nicht aktualisiert werden: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Live-TV-Administration konnte nicht geladen werden';

  @override
  String get adminTunerDevices => 'Tuner-Geräte';

  @override
  String get adminNoTunerHosts => 'Keine Tuner-Hosts konfiguriert';

  @override
  String get adminGuideProviders => 'Programmführer-Anbieter';

  @override
  String get adminRefreshGuideData => 'Programmdaten aktualisieren';

  @override
  String get adminGuideRefreshStarted =>
      'Aktualisierung der Programmdaten gestartet';

  @override
  String get adminGuideRefreshUnavailable =>
      'Die Aufgabe zum Aktualisieren der Programmdaten ist auf diesem Server nicht verfügbar.';

  @override
  String get adminAddProvider => 'Anbieter hinzufügen';

  @override
  String get adminNoListingProviders => 'Keine Listing-Anbieter konfiguriert';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Aufnahmepfad: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Serienpfad: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Vorabfüllung: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Post-Padding: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Tuner-Erkennung';

  @override
  String get adminChannelMappings => 'Kanalzuordnungen';

  @override
  String get adminNoDiscoveredTuners => 'Noch keine erkannten Tuner';

  @override
  String get adminSettingsSaved => 'Einstellungen gespeichert';

  @override
  String get adminBackupsNotAvailable =>
      'Backups sind auf diesem Server-Build nicht verfügbar.';

  @override
  String get adminRestoreWarning1 =>
      'Die Wiederherstellung ersetzt ALLE aktuellen Serverdaten durch die Backup-Daten.';

  @override
  String get adminRestoreWarning2 =>
      'Aktuelle Servereinstellungen, Benutzer und Bibliotheksdaten werden überschrieben.';

  @override
  String get adminRestoreWarning3 =>
      'Der Server wird nach der Wiederherstellung neu gestartet.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Backup $name jetzt wiederherstellen?';
  }

  @override
  String get adminRestoreRequested =>
      'Wiederherstellung angefordert. Ein Serverneustart kann diese Sitzung trennen.';

  @override
  String get adminBackupsTitle => 'Backups';

  @override
  String get adminUnknownDate => 'Unbekanntes Datum';

  @override
  String get adminUnnamedBackup => 'Unbenanntes Backup';

  @override
  String get adminLiveTvNotAvailable =>
      'Live-TV-Administration ist auf diesem Server-Build nicht verfügbar.';

  @override
  String get adminLiveTvTitle => 'Live-TV-Administration';

  @override
  String get adminApply => 'Anwenden';

  @override
  String get adminNotSet => 'Nicht gesetzt';

  @override
  String get adminReset => 'Zurücksetzen';

  @override
  String get adminLogsTitle => 'Serverprotokolle';

  @override
  String get adminLogsNewestFirst => 'Neueste zuerst';

  @override
  String get adminLogsOldestFirst => 'Älteste zuerst';

  @override
  String get adminLogsJustNow => 'Gerade eben';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'Vor ${minutes}m';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'Vor ${hours}h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'Vor ${days}d';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName konnte nicht geladen werden';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count stimmt überein';
  }

  @override
  String get adminLogViewerNoMatches => 'Keine übereinstimmenden Zeilen';

  @override
  String get adminMetadataEditorTitle => 'Metadaten-Editor';

  @override
  String get adminMetadataIdentify => 'Identifizieren';

  @override
  String get adminMetadataType => 'Typ';

  @override
  String get adminMetadataDetails => 'Einzelheiten';

  @override
  String get adminMetadataExternalIds => 'Externe IDs';

  @override
  String get adminMetadataImages => 'Bilder';

  @override
  String get adminMetadataFieldTitle => 'Titel';

  @override
  String get adminMetadataFieldSortTitle => 'Sortiertitel';

  @override
  String get adminMetadataFieldOriginalTitle => 'Originaltitel';

  @override
  String get adminMetadataFieldPremiereDate => 'Premierendatum (JJJJ-MM-TT)';

  @override
  String get adminMetadataFieldEndDate => 'Enddatum (JJJJ-MM-TT)';

  @override
  String get adminMetadataFieldProductionYear => 'Produktionsjahr';

  @override
  String get adminMetadataFieldOfficialRating => 'Offizielle Bewertung';

  @override
  String get adminMetadataFieldCommunityRating => 'Community-Bewertung';

  @override
  String get adminMetadataFieldCriticRating => 'Kritikerbewertung';

  @override
  String get adminMetadataFieldCustomRating =>
      'Benutzerdefinierte Altersfreigabe';

  @override
  String get adminMetadataFieldTagline => 'Schlagzeile';

  @override
  String get adminMetadataFieldOverview => 'Übersicht';

  @override
  String get adminMetadataFieldDisplayOrder => 'Anzeigereihenfolge';

  @override
  String get adminMetadataDisplayOrderAired => 'Nach Ausstrahlung';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Ursprüngliches Ausstrahlungsdatum';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolute Reihenfolge';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD-Reihenfolge';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitale Reihenfolge';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Handlungsbogen';

  @override
  String get adminMetadataDisplayOrderProduction => 'Produktionsreihenfolge';

  @override
  String get adminMetadataDisplayOrderTv => 'TV-Reihenfolge';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternative Reihenfolge';

  @override
  String get adminMetadataDisplayOrderRegional => 'Regionale Reihenfolge';

  @override
  String get adminMetadataDisplayOrderAlternateDvd =>
      'Alternative DVD-Reihenfolge';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Änderungsdatum';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sortiername';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Veröffentlichungsdatum';

  @override
  String get adminMetadataSettings => 'Metadateneinstellungen';

  @override
  String get adminMetadataDownloadLanguage => 'Sprache für Metadaten-Downloads';

  @override
  String get adminMetadataCountryRegion => 'Land/Region';

  @override
  String get adminMetadataInheritHelp =>
      'Belassen Sie die Einstellung auf „Standard“, um die Einstellung des übergeordneten Elements oder des Serverstandards zu übernehmen.';

  @override
  String get adminMetadataField3DFormat => '3D-Format';

  @override
  String get adminMetadataPersonKindUnknown => 'Unbekannter Personentyp';

  @override
  String get adminMetadataPersonKindActor => 'Schauspieler';

  @override
  String get adminMetadataPersonKindDirector => 'Regisseur';

  @override
  String get adminMetadataPersonKindComposer => 'Komponist';

  @override
  String get adminMetadataPersonKindWriter => 'Drehbuchautor';

  @override
  String get adminMetadataPersonKindGuestStar => 'Gastdarsteller';

  @override
  String get adminMetadataPersonKindProducer => 'Produzent';

  @override
  String get adminMetadataPersonKindConductor => 'Dirigent';

  @override
  String get adminMetadataPersonKindLyricist => 'Texter';

  @override
  String get adminMetadataPersonKindArranger => 'Arrangeur';

  @override
  String get adminMetadataPersonKindEngineer => 'Toningenieur';

  @override
  String get adminMetadataPersonKindMixer => 'Tonmischer';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixer';

  @override
  String get adminMetadataPersonKindCreator => 'Schöpfer';

  @override
  String get adminMetadataPersonKindArtist => 'Künstler';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumkünstler';

  @override
  String get adminMetadataPersonKindAuthor => 'Autor';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustrator';

  @override
  String get adminMetadataPersonKindPenciller => 'Vorzeichner';

  @override
  String get adminMetadataPersonKindInker => 'Tuschezeichner';

  @override
  String get adminMetadataPersonKindColorist => 'Kolorist';

  @override
  String get adminMetadataPersonKindLetterer => 'Letterer';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Coverkünstler';

  @override
  String get adminMetadataPersonKindEditor => 'Redakteur';

  @override
  String get adminMetadataPersonKindTranslator => 'Übersetzer';

  @override
  String get adminMetadataPersonKindNarrator => 'Erzähler';

  @override
  String get adminMetadataAirDays => 'Ausstrahlungstage';

  @override
  String get adminMetadataLockItem =>
      'Dieses Element sperren, um zukünftige Metadatenänderungen zu verhindern';

  @override
  String get adminMetadataEnabledFields => 'Aktivierte Metadatenfelder';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Deaktivieren Sie ein Feld, um es zu sperren und zu verhindern, dass seine Daten geändert werden.';

  @override
  String get adminMetadataLockFieldName => 'Name';

  @override
  String get adminMetadataLockFieldOverview => 'Übersicht';

  @override
  String get adminMetadataLockFieldGenres => 'Genres';

  @override
  String get adminMetadataLockFieldOfficialRating =>
      'Offizielle Altersfreigabe';

  @override
  String get adminMetadataLockFieldCast => 'Besetzung';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Produktionsorte';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Geburtsort';

  @override
  String get adminMetadataLockFieldRuntime => 'Laufzeit';

  @override
  String get adminMetadataLockFieldStudios => 'Studios';

  @override
  String get adminMetadataLockFieldTags => 'Tags';

  @override
  String get adminMetadataGenres => 'Genres';

  @override
  String get adminMetadataTags => 'Schlagworte';

  @override
  String get adminMetadataStudios => 'Studios';

  @override
  String get adminMetadataPeople => 'Personen';

  @override
  String get adminMetadataAddGenre => 'Genre hinzufügen';

  @override
  String get adminMetadataAddTag => 'Tag hinzufügen';

  @override
  String get adminMetadataAddStudio => 'Studio hinzufügen';

  @override
  String get adminMetadataAddPerson => 'Person hinzufügen';

  @override
  String get adminMetadataEditPerson => 'Person bearbeiten';

  @override
  String get adminMetadataRole => 'Rolle';

  @override
  String get adminMetadataImagePrimary => 'Primär';

  @override
  String get adminMetadataImageBackdrop => 'Hintergrund';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Miniaturansicht';

  @override
  String get adminMetadataRecursive => 'Rekursiv';

  @override
  String get adminMetadataProvider => 'Anbieter';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType Bild aktualisiert';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType Bild hochgeladen';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType Bild gelöscht';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Bild konnte nicht heruntergeladen werden: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Ausgewähltes Bild konnte nicht gelesen werden';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Bild konnte nicht hochgeladen werden: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType Bild löschen';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Dadurch wird das aktuelle Bild vom Element entfernt.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Bild konnte nicht gelöscht werden: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Wählen Sie das Bild $imageType';
  }

  @override
  String get adminMetadataUpload => 'Hochladen';

  @override
  String get adminMetadataUpdate => 'Aktualisieren';

  @override
  String get adminMetadataRemoteImage => 'Remote-Bild';

  @override
  String get adminPluginsInstalled => 'Installiert';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktiv';

  @override
  String get adminPluginsRestart => 'Neustart';

  @override
  String get adminPluginsRestartRequired => 'Neustart erforderlich';

  @override
  String get adminPluginsNoSearchResults =>
      'Keine Plugins stimmen mit deiner Suche überein';

  @override
  String get adminPluginsNoneInstalled => 'Keine Plugins installiert';

  @override
  String get adminPluginsNoneActive => 'Keine aktiven Plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Für kein Plugin ist ein Serverneustart erforderlich.';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Update verfügbar: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Update verfügbar';

  @override
  String get adminPluginsPendingRemoval =>
      'Entfernung nach Neustart ausstehend';

  @override
  String get adminPluginsChangesPending => 'Änderungen erfordern Neustart';

  @override
  String get adminPluginsEnable => 'Aktivieren';

  @override
  String get adminPluginsDisable => 'Deaktivieren';

  @override
  String get adminPluginsInstallUpdate => 'Update installieren';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Update installieren (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Keine Pakete stimmen mit deiner Suche überein';

  @override
  String get adminPluginsCatalogEmpty => 'Keine Pakete verfügbar';

  @override
  String adminPluginsInstalling(String name) {
    return '„$name“ wird installiert...';
  }

  @override
  String get adminPluginDetailExperimental => 'Experimentelle Integration';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Plugin-Einstellungsintegration ist noch experimentell. Einige Felder oder Layouts werden möglicherweise noch nicht korrekt dargestellt.';

  @override
  String get adminPluginDetailToggle404 =>
      'Plugin konnte nicht umgeschaltet werden. Der Server konnte diese Plugin-Version nicht finden. Versuche die Plugins zu aktualisieren und dann erneut.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Plugin konnte nicht umgeschaltet werden. Bitte prüfe die Serverprotokolle für Details.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Einstellungen';
  }

  @override
  String get adminPluginDetailDetails => 'Einzelheiten';

  @override
  String get adminPluginDetailDeveloper => 'Entwickler';

  @override
  String get adminPluginDetailRepository => 'Repository';

  @override
  String get adminPluginDetailBundled => 'Mitgeliefert';

  @override
  String get adminPluginDetailEnablePlugin => 'Plugin aktivieren';

  @override
  String get adminPluginDetailRestartRequired =>
      'Ein Serverneustart ist erforderlich, damit die Änderungen wirksam werden.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Dieses Plugin wird nach dem Serverneustart entfernt.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Dieses Plugin hat eine Fehlfunktion und funktioniert möglicherweise nicht korrekt.';

  @override
  String get adminPluginDetailNotSupported =>
      'Dieses Plugin wird von der aktuellen Serverversion nicht unterstützt.';

  @override
  String get adminPluginDetailSuperseded =>
      'Dieses Plugin wurde durch eine neuere Version ersetzt.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Repositorys konnten nicht geladen werden: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Repository entfernen';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Sind Sie sicher, dass Sie „$name“ entfernen möchten?';
  }

  @override
  String get adminReposRemove => 'Entfernen';

  @override
  String adminReposSaveFailed(String error) {
    return 'Repositorys konnten nicht gespeichert werden: $error';
  }

  @override
  String get adminReposEmpty => 'Keine Repositories konfiguriert';

  @override
  String get adminReposEmptySubtitle =>
      'Füge ein Repository hinzu, um verfügbare Plugins zu durchsuchen';

  @override
  String get adminReposUnnamed => '(unbenannt)';

  @override
  String get adminReposEditTitle => 'Repository bearbeiten';

  @override
  String get adminReposAddTitle => 'Repository hinzufügen';

  @override
  String get adminReposUrl => 'Repository-URL';

  @override
  String get adminReposNameHint => 'z. B. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'Ungültige URL';

  @override
  String get adminGeneralSettingsTitle => 'Allgemeine Einstellungen';

  @override
  String get adminGeneralMetadataLanguage => 'Bevorzugte Metadatensprache';

  @override
  String get adminGeneralMetadataLanguageHint => 'z. B. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Bevorzugtes Metadatenland';

  @override
  String get adminGeneralMetadataCountryHint => 'z. B. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Bibliotheksscan-Parallelität';

  @override
  String get adminGeneralImageEncodingLimit => 'Paralleles Bildkodierungslimit';

  @override
  String get adminUnknownError => 'Unbekannter Fehler';

  @override
  String get adminBrowse => 'Durchsuchen';

  @override
  String get adminCloseBrowser => 'Browser schließen';

  @override
  String get adminNetworkingTitle => 'Netzwerk';

  @override
  String get adminNetworkingRestartWarning =>
      'Änderungen an den Netzwerkeinstellungen können einen Serverneustart erfordern.';

  @override
  String get adminNetworkingRemoteAccess => 'Fernzugriff aktivieren';

  @override
  String get adminNetworkingPorts => 'Häfen';

  @override
  String get adminNetworkingHttpPort => 'HTTP-Port';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS-Port';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS aktivieren';

  @override
  String get adminNetworkingLocalNetwork => 'Lokales Netzwerk';

  @override
  String get adminNetworkingLocalAddresses => 'Lokale Netzwerkadressen';

  @override
  String get adminNetworkingAddressHint => 'z. B. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Bekannte Proxys';

  @override
  String get adminNetworkingProxyHint => 'z. B. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Whitelist';

  @override
  String get adminNetworkingBlacklist => 'Schwarze Liste';

  @override
  String get adminNetworkingAddEntry => 'Eintrag hinzufügen';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBrandingLoginDisclaimer => 'Anmelde-Haftungsausschluss';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML, das unter dem Anmeldeformular angezeigt wird';

  @override
  String get adminBrandingCustomCss => 'Benutzerdefiniertes CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Benutzerdefiniertes CSS für das Web-Interface';

  @override
  String get adminBrandingEnableSplash => 'Startbildschirm aktivieren';

  @override
  String get adminBrandingSplashUpload => 'Bild hochladen';

  @override
  String get adminBrandingSplashUploaded => 'Startbildschirm aktualisiert';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Startbildschirm konnte nicht hochgeladen werden';

  @override
  String get adminBrandingSplashDeleted => 'Startbildschirm entfernt';

  @override
  String get adminBrandingNoSplash =>
      'Kein benutzerdefinierter Startbildschirm';

  @override
  String get adminPlaybackHwAccel => 'Hardwarebeschleunigung';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardwarebeschleunigung';

  @override
  String get adminPlaybackEnableHwEncoding => 'Hardwarekodierung aktivieren';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Hardwaredekodierung aktivieren für:';

  @override
  String get adminPlaybackQsvDevice => 'QSV-Gerät';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Erweiterten NVDEC-Decoder aktivieren';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Systemeigenen Hardware-Decoder bevorzugen';

  @override
  String get adminPlaybackColorDepth => 'Farbtiefe der Hardware-Dekodierung';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-Bit-HEVC-Dekodierung';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-Bit-VP9-Dekodierung';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC-RExt-8/10-Bit-Dekodierung';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC-RExt-12-Bit-Dekodierung';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardware-Kodierung';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC-Kodierung erlauben';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1-Kodierung erlauben';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel-Low-Power-H.264-Encoder aktivieren';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel-Low-Power-HEVC-Encoder aktivieren';

  @override
  String get adminPlaybackToneMapping => 'Tone-Mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Tone-Mapping aktivieren';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP-Tone-Mapping aktivieren';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox-Tone-Mapping aktivieren';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Tone-Mapping-Algorithmus';

  @override
  String get adminPlaybackTonemappingMode => 'Tone-Mapping-Modus';

  @override
  String get adminPlaybackTonemappingRange => 'Tone-Mapping-Bereich';

  @override
  String get adminPlaybackTonemappingDesat => 'Tone-Mapping-Entsättigung';

  @override
  String get adminPlaybackTonemappingPeak => 'Tone-Mapping-Spitzenwert';

  @override
  String get adminPlaybackTonemappingParam => 'Tone-Mapping-Parameter';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP-Tone-Mapping-Helligkeit';

  @override
  String get adminPlaybackVppTonemappingContrast => 'VPP-Tone-Mapping-Kontrast';

  @override
  String get adminPlaybackPresetsQuality => 'Presets & Qualität';

  @override
  String get adminPlaybackEncoderPreset => 'Encoder-Preset';

  @override
  String get adminPlaybackH264Crf => 'CRF für H.264-Kodierung';

  @override
  String get adminPlaybackH265Crf => 'CRF für H.265-(HEVC-)Kodierung';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Deinterlacing-Methode';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Bildrate beim Deinterlacing verdoppeln';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'VBR-Audiokodierung aktivieren';

  @override
  String get adminPlaybackDownmixBoost => 'Audio-Downmix-Verstärkung';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo-Downmix-Algorithmus';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Maximale Muxing-Warteschlangengröße';

  @override
  String get adminPlaybackAutoOption => 'Automatisch';

  @override
  String get adminPlaybackEncoding => 'Kodierung';

  @override
  String get adminPlaybackEncodingThreads => 'Kodierungsthreads';

  @override
  String get adminPlaybackFallbackFont => 'Ersatzschriftart aktivieren';

  @override
  String get adminPlaybackFallbackFontPath => 'Ersatzschriftart-Pfad';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Hörbücher';

  @override
  String get adminResumeMinAudiobookPct =>
      'Mindest-Hörbuch-Fortsetzungsprozentsatz';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Maximaler Hörbuch-Fortsetzungsprozentsatz';

  @override
  String get adminStreamingBitrateLimit => 'Remote-Client-Bitrate-Limit (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Leer lassen oder 0 für unbegrenzt';

  @override
  String get adminTrickplayHwAccel => 'Hardwarebeschleunigung aktivieren';

  @override
  String get adminTrickplayHwEncoding => 'Hardwarekodierung aktivieren';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Nur Schlüsselbild-Extraktion aktivieren';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Schneller, aber geringere Genauigkeit';

  @override
  String get adminTrickplayNonBlocking => 'Nicht-blockierend';

  @override
  String get adminTrickplayBlocking => 'Blockierend';

  @override
  String get adminTrickplayPriorityHigh => 'Hoch';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Überdurchschnittlich';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Unterdurchschnittlich';

  @override
  String get adminTrickplayPriorityIdle => 'Leerlauf';

  @override
  String get adminTrickplayImageSettings => 'Bildeinstellungen';

  @override
  String get adminTrickplayInterval => 'Intervall (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Wie oft Frames aufgenommen werden';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Kommagetrennte Pixelbreiten (z. B. 320)';

  @override
  String get adminTrickplayQuality => 'Qualität';

  @override
  String get adminTrickplayQScale => 'Qualitätsskala';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Niedrigere Werte = bessere Qualität, größere Dateien';

  @override
  String get adminTrickplayJpegQuality => 'JPEG-Qualität';

  @override
  String get adminTrickplayProcessing => 'Verarbeitung';

  @override
  String get adminTasksEmpty => 'Keine geplanten Aufgaben gefunden';

  @override
  String get adminTasksNoFilterMatch =>
      'Keine Aufgaben stimmen mit dem aktuellen Filter überein';

  @override
  String get adminTaskCancelling => 'Wird abgebrochen...';

  @override
  String get adminTaskRunning => 'Wird ausgeführt...';

  @override
  String get adminTaskNeverRun => 'Noch nie ausgeführt';

  @override
  String get adminTaskStop => 'Stoppen';

  @override
  String get adminRunningTasks => 'Laufende Aufgaben';

  @override
  String get adminTaskRun => 'Ausführen';

  @override
  String get adminTaskDetailLastExecution => 'Letzte Ausführung';

  @override
  String get adminTaskDetailStarted => 'Gestartet';

  @override
  String get adminTaskDetailEnded => 'Beendet';

  @override
  String get adminTaskDetailDuration => 'Dauer';

  @override
  String get adminTaskDetailErrorLabel => 'Fehler:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Täglich unter $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Jeder $day bei $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Alle $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Beim Anwendungsstart';

  @override
  String get adminTaskTriggerTypeDaily => 'Täglich';

  @override
  String get adminTaskTriggerTypeWeekly => 'Wöchentlich';

  @override
  String get adminTaskTriggerTypeInterval => 'Im Intervall';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervall';

  @override
  String get adminTaskTriggerEveryHour => 'Jede Stunde';

  @override
  String get adminTaskTriggerEvery6Hours => 'Alle 6 Stunden';

  @override
  String get adminTaskTriggerEvery12Hours => 'Alle 12 Stunden';

  @override
  String get adminTaskTriggerEvery24Hours => 'Alle 24 Stunden';

  @override
  String get adminTaskTriggerEvery2Days => 'Alle 2 Tage';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stunden',
      one: '1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Uhrzeit';

  @override
  String get adminTaskTriggerNoLimit => 'Kein Limit';

  @override
  String get adminActivityJustNow => 'Gerade eben';

  @override
  String get adminActivityLastHour => 'Letzte Stunde';

  @override
  String get adminActivityToday => 'Heute';

  @override
  String get adminActivityYesterday => 'Gestern';

  @override
  String get adminActivityOlder => 'Älter';

  @override
  String adminActivityDaysAgo(int days) {
    return 'Vor ${days}d';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'Vor ${hours}h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'Vor ${minutes}m';
  }

  @override
  String get adminActivityNow => 'jetzt';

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
    return '$day.$month.';
  }

  @override
  String get adminTrickplayDescription =>
      'Trickplay-Bildgenerierung für Vorschaubilder beim Spulen konfigurieren.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Öffentlicher HTTPS-Port';

  @override
  String get adminNetworkingBaseUrl => 'Basis-URL';

  @override
  String get adminNetworkingBaseUrlHint => 'z. B. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Öffentlicher HTTP-Port';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS erforderlich';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Alle Remote-Anfragen auf HTTPS umleiten. Ohne gültiges Serverzertifikat wirkungslos.';

  @override
  String get adminNetworkingCertPassword => 'Zertifikatspasswort';

  @override
  String get adminNetworkingIpSettings => 'IP-Einstellungen';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 aktivieren';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 aktivieren';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Automatisches Port-Mapping aktivieren';

  @override
  String get adminNetworkingLocalSubnets => 'LAN-Netzwerke';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Durch Komma oder Zeilenumbruch getrennte Liste von IP-Adressen oder CIDR-Subnetzen, die als lokales Netzwerk gelten.';

  @override
  String get adminNetworkingPublishedUris => 'Veröffentlichte Server-URIs';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Ein Subnetz oder eine Adresse einer veröffentlichten URL zuordnen, z. B. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Zertifikatspfad';

  @override
  String get adminNetworkingRemoteIpFilter => 'Remote-IP-Filter';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Remote-IP-Filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API-Gerät';

  @override
  String get adminPlaybackAutomatic => '0 = automatisch';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkodierungs-Temporärpfad';

  @override
  String get adminPlaybackSegmentDeletion => 'Segmentlöschung erlauben';

  @override
  String get adminPlaybackSegmentKeep => 'Segmente behalten (Sekunden)';

  @override
  String get adminPlaybackThrottleBuffering => 'Pufferung drosseln';

  @override
  String get adminPlaybackThrottleDelay => 'Drosselungsverzögerung (Sekunden)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Untertitel-Extraktion in Echtzeit erlauben';

  @override
  String get adminResumeMinPct => 'Mindest-Fortsetzungsprozentsatz';

  @override
  String get adminResumeMinPctSubtitle =>
      'Inhalte müssen über diesen Prozentsatz hinaus abgespielt werden, um den Fortschritt zu speichern';

  @override
  String get adminResumeMaxPct => 'Maximaler Fortsetzungsprozentsatz';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Inhalte gelten nach diesem Prozentsatz als vollständig wiedergegeben';

  @override
  String get adminResumeMinDuration => 'Mindest-Fortsetzungsdauer (Sekunden)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Kürzere Elemente sind nicht fortsetzbar';

  @override
  String get adminTrickplayScanBehavior => 'Scanverhalten';

  @override
  String get adminTrickplayProcessPriority => 'Prozesspriorität';

  @override
  String get adminTrickplayTileWidth => 'Kachelbreite';

  @override
  String get adminTrickplayTileHeight => 'Kachelhöhe';

  @override
  String get adminTrickplayProcessThreads => 'Verarbeitungsthreads';

  @override
  String get adminTrickplayWidthResolutions => 'Breitenauflösungen';

  @override
  String get adminMetadataDefault => 'Standard';

  @override
  String get adminMetadataContentTypeUpdated => 'Inhaltstyp aktualisiert';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Inhaltstyp konnte nicht aktualisiert werden: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Schwellenwert für langsame Antwort (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Warnungen bei langsamen Antworten aktivieren';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect aktivieren';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadaten';

  @override
  String get adminGeneralSectionPaths => 'Pfade';

  @override
  String get adminGeneralSectionPerformance => 'Leistung';

  @override
  String get adminGeneralCachePath => 'Cache-Pfad';

  @override
  String get adminGeneralMetadataPath => 'Metadatenpfad';

  @override
  String get adminGeneralServerName => 'Servername';

  @override
  String get adminGeneralDisplayLanguage => 'Bevorzugte Anzeigesprache';

  @override
  String get adminSettingsLoadFailed =>
      'Einstellungen konnten nicht geladen werden';

  @override
  String get adminDiscover => 'Entdecken';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Zuordnungen konnten nicht aktualisiert werden: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Zeitlimit: $duration';
  }

  @override
  String get folders => 'Ordner';

  @override
  String get libraries => 'Bibliotheken';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay deaktiviert';

  @override
  String get syncPlayDisabledMessage =>
      'Aktivieren Sie SyncPlay in den Einstellungen, um die synchronisierte Wiedergabe zu verwenden.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server nicht unterstützt';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay erfordert einen Jellyfin-Server. Der aktuelle Server unterstützt dies nicht.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay-Gruppe';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay-Gruppe';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# Teilnehmer',
      one: '# Teilnehmer',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Warten ignorieren';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Halten Sie die Gruppe nicht auf, während dieses Gerät puffert';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Fahren Sie lokal fort, ohne auf langsame Mitglieder zu warten';

  @override
  String get syncPlayRepeat => 'Wiederholen';

  @override
  String get syncPlayRepeatOne => 'Eins';

  @override
  String get syncPlayShuffleModeShuffled => 'Gemischt';

  @override
  String get syncPlayShuffleModeSorted => 'Sortiert';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Aktuelle Wiedergabewarteschlange synchronisieren';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Ersetzen Sie die Gruppenwarteschlange durch das, was lokal abgespielt wird';

  @override
  String get syncPlayLeaveGroup => 'Gruppe verlassen';

  @override
  String get syncPlayGroupQueue => 'Gruppenwarteschlange';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Artikel $index';
  }

  @override
  String get syncPlayPlayNow => 'Jetzt spielen';

  @override
  String get syncPlayCreateNewGroup => 'Erstellen Sie eine neue Gruppe';

  @override
  String get syncPlayGroupName => 'Gruppenname';

  @override
  String get syncPlayDefaultGroupName => 'Meine SyncPlay-Gruppe';

  @override
  String get syncPlayCreateGroup => 'Gruppe erstellen';

  @override
  String get syncPlayAvailableGroups => 'Verfügbare Gruppen';

  @override
  String get syncPlayNoGroupsAvailable => 'Keine Gruppen verfügbar';

  @override
  String get syncPlayJoinGroupQuestion => 'Der SyncPlay-Gruppe beitreten?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Der Beitritt zu einer SyncPlay-Gruppe kann Ihre aktuelle Wiedergabewarteschlange ersetzen. Weitermachen?';

  @override
  String get syncPlayJoin => 'Verbinden';

  @override
  String get syncPlayStateIdle => 'Leerlauf';

  @override
  String get syncPlayStateWaiting => 'Warten';

  @override
  String get syncPlayStatePaused => 'Angehalten';

  @override
  String get syncPlayStatePlaying => 'Spielen';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName ist der Gruppe SyncPlay beigetreten';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName hat die SyncPlay Gruppe verlassen';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-Zugriff verweigert';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Sie haben keinen Zugriff auf ein oder mehrere Elemente in dieser SyncPlay-Gruppe. Bitten Sie den Gruppenbesitzer, die Bibliotheksberechtigungen zu überprüfen oder eine andere Warteschlange auszuwählen.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synchronisierung der Wiedergabe mit $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Die Sprachsuche ist nicht verfügbar.';

  @override
  String get dolbyVisionDirectPlayFailedTitle =>
      'Dieses Video ist nicht gestartet';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Dieses Dolby Vision-Video ist auf diesem Gerät nicht gestartet. Mit einer für dieses Gerät erstellten Version erneut versuchen?';

  @override
  String get retryWithTranscode => 'Kompatible Version abspielen';

  @override
  String get dolbyVisionNotSupportedTitle =>
      'Dolby Vision wird nicht unterstützt';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Dieses Gerät kann Dolby Vision nicht direkt anzeigen. Spielen Sie es stattdessen in HDR10 ab oder spielen Sie eine für dieses Gerät erstellte Version ab.';

  @override
  String get rememberMyChoice => 'Erinnere dich an meine Wahl';

  @override
  String get playHdr10Fallback => 'Spielen Sie HDR10-Fallback';

  @override
  String get requestTranscode => 'Kompatible Version abspielen';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# Zeilen gefunden',
      one: '# Zeile gefunden',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Alle anzeigen';

  @override
  String get noItems => 'Keine Einträge';

  @override
  String get switchUser => 'Benutzer wechseln';

  @override
  String get remoteControl => 'Fernbedienung';

  @override
  String get mediaBarLoading => 'Medienleiste wird geladen...';

  @override
  String get mediaBarError => 'Medienleiste konnte nicht geladen werden';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Mit dem Internet verbunden, aber der aktuelle Server ist nicht erreichbar.';

  @override
  String get offlineNoInternet =>
      'Du bist offline. Nur heruntergeladene Inhalte sind verfügbar.';

  @override
  String get offlineFileNotAvailable => 'Datei nicht verfügbar';

  @override
  String get offlineSwitchServer => 'Server wechseln';

  @override
  String get offlineSavedMedia => 'Gespeicherte Medien';

  @override
  String get offlineBannerTitle => 'Du bist offline';

  @override
  String get offlineBannerSubtitle => 'Deine Downloads werden angezeigt';

  @override
  String get offlineBannerAction => 'Downloads';

  @override
  String get serverUnreachableBannerTitle => 'Server nicht erreichbar';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Wiedergabe aus Downloads, bis er wieder da ist';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Remote-Wiedergabe';

  @override
  String castControlFailed(String error) {
    return 'Umwandlungskontrolle fehlgeschlagen: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Steuerelemente';
  }

  @override
  String get castDeviceVolume => 'Gerätelautstärke';

  @override
  String get castVolumeUnavailable => 'Nicht verfügbar';

  @override
  String castStopKind(String kind) {
    return 'Stoppen Sie $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Untertitel';

  @override
  String get pinConfirmTitle => 'PIN bestätigen';

  @override
  String get pinSetTitle => 'PIN festlegen';

  @override
  String get pinEnterTitle => 'PIN eingeben';

  @override
  String get pinReenterToConfirm => 'Gib deine PIN zur Bestätigung erneut ein';

  @override
  String pinEnterNDigit(int length) {
    return 'Geben Sie eine $length-stellige PIN ein';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Geben Sie Ihre $length-stellige PIN ein';
  }

  @override
  String get pinIncorrect => 'Falsche PIN';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PINs stimmen nicht überein';

  @override
  String get pinForgot => 'PIN vergessen?';

  @override
  String get pinClear => 'Löschen';

  @override
  String get pinBackspace => 'Rücktaste';

  @override
  String get quickConnectAuthorized => 'Quick Connect-Anfrage autorisiert.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect-Code ist ungültig oder abgelaufen.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect wird auf diesem Server nicht unterstützt.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect-Code konnte nicht autorisiert werden.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect ist auf diesem Server deaktiviert.';

  @override
  String get quickConnectForbidden =>
      'Dein Konto kann diese Quick Connect-Anfrage nicht autorisieren.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect-Code wurde nicht gefunden. Versuche einen neuen Code.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect fehlgeschlagen: $message';
  }

  @override
  String get quickConnectEnterCode => 'Code eingeben';

  @override
  String get quickConnectAuthorize => 'Autorisieren';

  @override
  String remoteCommandFailed(String error) {
    return 'Befehl fehlgeschlagen: $error';
  }

  @override
  String get remoteControlTitle => 'Fernbedienung';

  @override
  String get remoteFailedToLoadSessions =>
      'Sitzungen konnten nicht geladen werden';

  @override
  String get remoteNoSessions => 'Keine steuerbaren Sitzungen';

  @override
  String get remoteStartPlayback =>
      'Wiedergabe auf einem anderen Gerät starten';

  @override
  String get unknownUser => 'Unbekannt';

  @override
  String get unknownItem => 'Unbekannt';

  @override
  String get remoteNothingPlaying =>
      'Auf dieser Sitzung wird nichts wiedergegeben';

  @override
  String get castingStarted => 'Streaming auf ausgewähltem Gerät gestartet';

  @override
  String castingFailed(String error) {
    return 'Casting konnte nicht gestartet werden: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'Keine Remote-Wiedergabegeräte verfügbar.';

  @override
  String get noRemoteDevicesIos =>
      'Keine Remote-Wiedergabegeräte verfügbar.\n\nAuf iOS sind AirPlay-Ziele im Simulator möglicherweise nicht verfügbar.';

  @override
  String get trackActionPlayNext => 'Als Nächstes abspielen';

  @override
  String get trackActionAddToQueue => 'Zur Warteschlange hinzufügen';

  @override
  String get trackActionAddToPlaylist => 'Zur Wiedergabeliste hinzufügen';

  @override
  String get trackActionCancelDownload => 'Download abbrechen';

  @override
  String get trackActionDeleteFromPlaylist => 'Aus Wiedergabeliste löschen';

  @override
  String get trackActionMoveUp => 'Nach oben';

  @override
  String get trackActionMoveDown => 'Nach unten';

  @override
  String get trackActionRemoveFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get trackActionAddToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get trackActionGoToAlbum => 'Zum Album';

  @override
  String get trackActionGoToArtist => 'Zum Interpreten';

  @override
  String trackActionDownloading(String name) {
    return '$name wird heruntergeladen...';
  }

  @override
  String get trackActionDeletedFile => 'Heruntergeladene Datei gelöscht';

  @override
  String get trackActionDeleteFileFailed =>
      'Heruntergeladene Datei konnte nicht gelöscht werden';

  @override
  String get shuffleBy => 'Zufallswiedergabe nach';

  @override
  String get shuffleSelectLibrary => 'Bibliothek auswählen';

  @override
  String get shuffleSelectGenre => 'Genre auswählen';

  @override
  String get shuffleLibrary => 'Bibliothek';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get shuffleNoLibraries => 'Keine kompatiblen Bibliotheken verfügbar.';

  @override
  String get shuffleNoGenres =>
      'Keine Genres für diesen Zufallswiedergabemodus gefunden.';

  @override
  String get posterDisplayTitle => 'Anzeige';

  @override
  String get posterImageType => 'Bildtyp';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Miniaturansicht';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed =>
      'Hinzufügen zur Wiedergabeliste fehlgeschlagen';

  @override
  String get playlistCreateFailed =>
      'Wiedergabeliste konnte nicht erstellt werden';

  @override
  String get playlistNew => 'Neue Wiedergabeliste';

  @override
  String get playlistCreate => 'Erstellen';

  @override
  String get playlistCreateNew => 'Neue Wiedergabeliste erstellen';

  @override
  String get playlistNoneFound => 'Keine Wiedergabelisten gefunden';

  @override
  String get addToPlaylist => 'Zur Wiedergabeliste hinzufügen';

  @override
  String get lyricsNotAvailable => 'Keine Liedtexte verfügbar';

  @override
  String get upNext => 'Als Nächstes';

  @override
  String get playNext => 'Als Nächstes abspielen';

  @override
  String get stillWatchingContent =>
      'Die Wiedergabe wurde angehalten. Schaust du noch?';

  @override
  String get stillWatchingStop => 'Stoppen';

  @override
  String get stillWatchingContinue => 'Fortsetzen';

  @override
  String skipSegment(String segment) {
    return 'Überspringen $segment';
  }

  @override
  String get liveTv => 'Live-TV';

  @override
  String get continueWatchingAndNextUp => 'Weiterschauen & Als Nächstes';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Herunterladen von $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName wird heruntergeladen';
  }

  @override
  String get nextEpisode => 'Nächste Episode';

  @override
  String get moreFromThisSeason => 'Mehr aus dieser Staffel';

  @override
  String get playerTooltipPlaybackSpeed => 'Wiedergabegeschwindigkeit';

  @override
  String get playerTooltipCastControls => 'Casting-Steuerung';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Vollbild aktivieren';

  @override
  String get playerTooltipExitFullscreen => 'Vollbild verlassen';

  @override
  String get playerTooltipFloatOnTop => 'Oben schweben';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Deaktivieren Sie den Schwimmer oben';

  @override
  String get playerTooltipLockLandscape => 'Landschaft sperren';

  @override
  String get playerTooltipUnlockOrientation => 'Drehung zulassen';

  @override
  String get playerTooltipPrevious => 'Vorheriges';

  @override
  String get playerTooltipSeekBack => 'Zurückspulen';

  @override
  String get playerTooltipSeekForward => 'Vorspulen';

  @override
  String get contextMenuMarkWatched => 'Als gesehen markieren';

  @override
  String get contextMenuMarkUnwatched => 'Als ungesehen markieren';

  @override
  String get contextMenuAddToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get contextMenuRemoveFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get contextMenuGoToSeries => 'Zur Serie gehen';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Aus „Weiterschauen“ ausblenden';

  @override
  String get contextMenuHideFromNextUp => 'Aus „Nächste Folge“ ausblenden';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Zu Sammlung hinzufügen';

  @override
  String get settingsAdministrationSubtitle =>
      'Greifen Sie auf das Serververwaltungsfenster zu';

  @override
  String get settingsAccountSecurity => 'Konto & Sicherheit';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Authentifizierung, PIN-Code und Kindersicherung';

  @override
  String get settingsPersonalization => 'Personalisierung';

  @override
  String get settingsPersonalizationSubtitle =>
      'Thema, Navigation, Startzeilen und Sichtbarkeit der Bibliothek';

  @override
  String get settingsDynamicContent => 'Dynamischer Inhalt';

  @override
  String get settingsDynamicContentSubtitle =>
      'Medienleiste und visuelle Overlays';

  @override
  String get settingsPlaybackSyncplay => 'Wiedergabe und SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Audio-/Videoeinstellungen, Untertitel, Downloads und SyncPlay-Steuerelemente';

  @override
  String get settingsIntegrationsSubtitle =>
      'Synchronisierung der Einstellungen, Entdecken, Bewertungen und mehr';

  @override
  String get settingsAboutSubtitle =>
      'App-Version, rechtliche Informationen und Credits';

  @override
  String get settingsAuthenticationSection => 'Authentifizierung';

  @override
  String get settingsSortServersBy => 'Server sortieren nach';

  @override
  String get settingsLastUsed => 'Zuletzt verwendet';

  @override
  String get settingsAlphabetical => 'Alphabetisch';

  @override
  String get settingsConnectionSection => 'Verbindungseinstellungen';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Selbstsignierte Zertifikate zulassen';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Servern mit selbstsignierten oder privaten CA-TLS-Zertifikaten vertrauen. Nur für Server aktivieren, die Sie selbst kontrollieren. Dies deaktiviert die Zertifikatsprüfung für alle Verbindungen.';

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
  String get settingsPrivacyAndSafetySection => 'Privatsphäre und Sicherheit';

  @override
  String get settingsBlockedRatings => 'Blockierte Bewertungen';

  @override
  String get settingsGeneralStyle => 'Allgemeiner Stil';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Themenakzente, Hintergründe, beobachtete Indikatoren und Themenmusik';

  @override
  String get settingsDetailsScreen => 'Detailseite';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Stil, Hintergrundunschärfe und Tab-Verhalten';

  @override
  String get settingsHomePage => 'Startseite';

  @override
  String get settingsHomePageSubtitle =>
      'Abschnitte, Bildtypen, Überlagerungen und Medienvorschauen';

  @override
  String get settingsLibrariesSubtitle =>
      'Sichtbarkeit der Bibliothek, Ordneransicht und Verhalten bei mehreren Servern';

  @override
  String get settingsTwentyFourHourClock => '24-Stunden-Uhr';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Verwenden Sie überall dort, wo die Uhr angezeigt wird, das 24-Stunden-Format.';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Zeigen Sie die Zufallsschaltfläche in der Navigationsleiste an.';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Zeigen Sie die Schaltfläche „Genres“ in der Navigationsleiste an.';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Zeigen Sie die Favoritenschaltfläche in der Navigationsleiste an.';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Zeigen Sie die Schaltfläche „Bibliotheken“ in der Navigationsleiste an.';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Entdecken-Schaltfläche in der Navigationsleiste anzeigen';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Textbeschriftungen in der oberen Navigationsleiste immer anzeigen.';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Schalten Sie die Sichtbarkeit der Startseite pro Bibliothek um. Starten Sie Moon TV neu, damit die Änderungen wirksam werden.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Medienleiste und lokale Vorschauen';

  @override
  String get settingsVisualOverlays => 'Visuelle Überlagerungen';

  @override
  String get settingsSeasonalSurprise => 'Saisonale Überraschung';

  @override
  String get settingsMetadataAndRatings => 'Metadaten und Bewertungen';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase ermöglicht serverseitige Integrationen, einschließlich zusätzlicher Bewertungsquellen, Anfragen über Entdecken und synchronisierter Einstellungen.';

  @override
  String get settingsOfflineDownloads => 'Offline-Downloads';

  @override
  String get useNativeEmulator => 'Native Emulator verwenden';

  @override
  String get useNativeEmulatorSubtitle =>
      'Spiele mit nativer Emulation statt mit dem EmulatorJS-Webplayer';

  @override
  String get emulatorCores => 'Emulatoren';

  @override
  String get emulatorCoresSubtitle =>
      'Lade Emulatoren herunter, um Spiele nativ auszuführen';

  @override
  String get emulatorCoresDescription =>
      'Wählen Sie aus, welche Emulatoren installiert werden sollen. Die Emulatoren werden vom libretro-Projekt bereitgestellt und ermöglichen es, Spiele nativ statt in einer Browseransicht auszuführen';

  @override
  String get emulatorCoreDownloading => 'Herunterladen';

  @override
  String get emulatorCoreUnavailable => 'Auf diesem Gerät nicht verfügbar';

  @override
  String get emulatorCoreDownloadFailed =>
      'Download des Emulators fehlgeschlagen.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system Einstellungen auf Standard zurücksetzen';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Einstellungen auf Standard zurückgesetzt.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Einstellungen konnten nicht zurückgesetzt werden. Verbindung überprüfen.';

  @override
  String get downloadedGames => 'Heruntergeladene Spiele';

  @override
  String get downloadedGamesSubtitle =>
      'Von Spieldateien belegten Speicherplatz freigeben';

  @override
  String get downloadedGamesDescription =>
      'Spiele werden vor der Wiedergabe auf dieses Gerät kopiert. Entfernen Sie abgeschlossene Spiele, um Speicherplatz freizugeben. Spielstände bleiben auf dem Server gespeichert und werden nicht gelöscht.';

  @override
  String get downloadedGamesEmpty => 'Es konnten keine Spiele gefunden werden.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count Spiele, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Alle entfernen';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Sind Sie sicher, dass $title gelöscht werden soll?';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Möchten Sie alle heruntergeladenen Spiele löschen möchten?';

  @override
  String get settingsHigh => 'Hoch';

  @override
  String get settingsLow => 'Niedrig';

  @override
  String get settingsCustomPath => 'Benutzerdefinierter Pfad';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Geben Sie den Pfad zum Download-Ordner ein';

  @override
  String get settingsConcurrentDownloads => 'Gleichzeitige Downloads';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maximale Anzahl von Elementen, die gleichzeitig heruntergeladen werden können.';

  @override
  String get settingsAppInfo => 'APP-INFO';

  @override
  String get settingsJoinDiscord => 'Treten Sie Discord bei';

  @override
  String get settingsJoinDiscordSubtitle => 'Chatten Sie mit der Community';

  @override
  String get settingsJoinTheDiscord => 'Treten Sie dem Discord bei';

  @override
  String get settingsSupportMoonfin => 'Unterstützen Sie Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Spenden Sie dem Entwickler einen Kaffee';

  @override
  String get settingsLegal => 'RECHTLICH';

  @override
  String get settingsLicenses => 'Lizenzen';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Hinweise zur Open-Source-Lizenz';

  @override
  String get settingsPrivacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Wie Moon TV mit Ihren Daten umgeht';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Suchen Sie nach Updates';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Suchen Sie nach der neuesten Moon TV-Version';

  @override
  String get settingsPoweredByFlutter => 'Unterstützt von Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# Lizenzhinweise',
      one: '# Lizenzhinweis',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter => 'Inhaltstypfilter mischen';

  @override
  String get settingsVideoPlaybackPreferences => 'Videowiedergabeeinstellungen';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Kernvideo-Engine und Streaming-Qualitätseinstellungen';

  @override
  String get settingsAudioPreferences => 'Audioeinstellungen';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Audiospuren, Verarbeitung und Passthrough-Optionen';

  @override
  String get settingsAutomationAndQueue => 'Automatisierung und Warteschlange';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatisierte Wiedergabe und Sequenzierung';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Downloadqualität, Speichergrenzen und Warteschlangengröße';

  @override
  String get settingsSyncplaySubtitle =>
      'Synchronisationslogik für Gruppensitzungen';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Spezielle Spielerfunktionen. Seien Sie vorsichtig, da einige Optionen zu Wiedergabeproblemen führen können';

  @override
  String get settingsSkipIntrosAndOutros => 'Intros und Outros überspringen?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segmente';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Countdown für Mediensegmente';

  @override
  String get settingsProgressBar => 'Fortschrittsbalken';

  @override
  String get settingsTimer => 'Timer';

  @override
  String get settingsBoth => 'Beide';

  @override
  String get settingsNone => 'Keine';

  @override
  String get settingsSkipButtonAutoHide =>
      'Schaltfläche zum Überspringen automatisch ausblenden';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Intro- und Outro-Überspringen-Schaltfläche nach einigen Sekunden automatisch ausblenden.';

  @override
  String get settingsPromptUser => 'Prompt-Benutzer';

  @override
  String get settingsSkip => 'Überspringen';

  @override
  String get settingsDoNothing => 'Nichts tun';

  @override
  String get settingsMaxBitrateDescription =>
      'Begrenzen Sie die Streaming-Bitrate. Alles darüber wird passend umgewandelt.';

  @override
  String get settingsMaxResolutionDescription =>
      'Begrenzen Sie die maximale Auflösung, die der Player anfordert. Alles mit höherer Auflösung wird auf diese Auflösung umgewandelt.';

  @override
  String get settingsPlayerZoomDescription =>
      'Wie das Video skaliert werden soll, damit es auf den Bildschirm passt.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Wiedergabe-Engine (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Wählen Sie die Standard-Wiedergabe-Engine auf Android TV-Geräten. Änderungen gelten für die nächste Wiedergabesitzung.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (empfohlen)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (alt)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision-Fallback';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Verhalten für Dolby Vision-Titel auf Geräten ohne Dolby Vision-Dekodierung.';

  @override
  String get settingsAskEachTime => 'Fragen Sie jedes Mal';

  @override
  String get settingsPreferHdr10Fallback => 'Bevorzugen Sie HDR10-Fallback';

  @override
  String get settingsPreferServerTranscode => 'Kompatible Version bevorzugen';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profil 7 Direktes Spielen';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Steuert, ob Dolby Vision-Profil 7-Enhancement-Layer-Streams direkt abgespielt werden sollen.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Aktiviert';

  @override
  String get settingsDisabledPreferTranscode => 'Deaktiviert';

  @override
  String get settingsResumeRewindDescription =>
      'Wie viele Sekunden sollten zurückgespult werden, wenn die Wiedergabe fortgesetzt wird (von „Weiter ansehen“ oder einer Medienelementseite)?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Wie viele Sekunden soll beim Fortsetzen der Wiedergabe nach Drücken der Pause-Taste zurückgespult werden?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Wie viele Sekunden soll nach dem Drücken der Rückspultaste zurückgesprungen werden?';

  @override
  String get settingsOneSecond => '1 Sekunde';

  @override
  String get settingsThreeSeconds => '3 Sekunden';

  @override
  String get settingsFortyFiveSeconds => '45 Sekunden';

  @override
  String get settingsSixtySeconds => '60 Sekunden';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Wie viele Sekunden soll nach dem Drücken der Schnellvorlauftaste vorwärts gesprungen werden?';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 zum externen Decoder';

  @override
  String get settingsCinemaMode => 'Kinomodus';

  @override
  String get settingsCinemaModeSubtitle =>
      'Spielen Sie Trailer/Prerolls vor einem Hauptfeature ab';

  @override
  String get settingsCinemaModeEpisodes =>
      'Kinomodus auch für Folgen aktivieren';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Auch Vorschauvideos vor Folgen abspielen';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended zeigt eine vollständige Karte mit Episoden-Artwork und Beschreibung. Minimal zeigt ein kompaktes Countdown-Overlay. Deaktiviert blendet die Eingabeaufforderung vollständig aus.';

  @override
  String get settingsShort => 'Kurz';

  @override
  String get settingsLong => 'Lang';

  @override
  String get settingsVeryLong => 'Sehr lang';

  @override
  String get settingsVideoStartDelay => 'Videostartverzögerung';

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
  String get settingsLiveTvDirect => 'Live-TV Direct';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Aktivieren Sie die direkte Wiedergabe für Live-TV';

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
  String get settingsOpenGroups => 'Offene Gruppen';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Erstellen Sie SyncPlay-Gruppen, treten Sie ihnen bei oder verwalten Sie sie';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay aktiviert';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Aktivieren Sie Gruppenüberwachungsfunktionen';

  @override
  String get settingsSyncplayButton => 'SyncPlay-Taste';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Zeigen Sie die SyncPlay-Schaltfläche in der Navigationsleiste an.';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Erweiterte Korrektur';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Aktivieren Sie eine fein abgestimmte Synchronisierungslogik';

  @override
  String get settingsSyncplaySyncCorrection => 'Synchronisierungskorrektur';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Passen Sie die Wiedergabe automatisch an, um synchron zu bleiben';

  @override
  String get settingsSyncplaySpeedToSync =>
      'Geschwindigkeit zur Synchronisierung';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Verwenden Sie zum Synchronisieren die Anpassung der Wiedergabegeschwindigkeit';

  @override
  String get settingsSyncplaySkipToSync => 'Springe zu „Synchronisieren“.';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Verwenden Sie die Option zum Synchronisieren';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Mindestgeschwindigkeitsverzögerung';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Höchstgeschwindigkeitsverzögerung';

  @override
  String get settingsSyncplaySpeedDuration => 'Geschwindigkeitsdauer';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimale Sprungverzögerung';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Zusätzlicher Offset';

  @override
  String get onNow => 'Im Jetzt';

  @override
  String get collections => 'Sammlungen';

  @override
  String get lastPlayed => 'Zuletzt gespielt';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Neu in $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Kürzlich erschienen: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Nächste Episode automatisch abspielen';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Spielen Sie automatisch die nächste Episode ab, wenn verfügbar.';

  @override
  String get skipSilenceTitle => 'Überspringen Sie die Stille';

  @override
  String get skipSilenceSubtitle =>
      'Stumme Audiosegmente automatisch überspringen, wenn dies vom Stream unterstützt wird.';

  @override
  String get allowExternalAudioEffectsTitle => 'Externe Audioeffekte zulassen';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Erlauben Sie Equalizer- und Effekt-Apps (z. B. Wavelet), sich an Media3 Wiedergabesitzungen anzuhängen.';

  @override
  String get disableTunnelingTitle => 'Tunneling deaktivieren';

  @override
  String get disableTunnelingSubtitle =>
      'Nicht getunnelte Wiedergabe erzwingen. Nützlich bei Geräten mit Tunnel-Audio-/Video-Diskontinuitäten.';

  @override
  String get enableTunnelingTitle => 'Tunneling aktivieren';

  @override
  String get enableTunnelingSubtitle =>
      'Erweitert. Leitet Audio und Video über einen gekoppelten Hardware-Pfad. Standardmäßig aus, da es auf manchen Geräten zu Audio-/Videoaussetzern führt.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision Profil 7 immer als HRD10 abspielen';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Dolby Vision P7 nicht konvertieren, sondern als HDR10-kompatibles HEVC ausgeben. Verwenden Sie diese Option, wenn konvertierte Streams fehlerhaft aussehen.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Verwenden Sie eingebettete Untertitelstile';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Wenden Sie Farben, Schriftarten und Positionierung an, die in die Untertitelspur eingebettet sind. Deaktivieren Sie die Option, um stattdessen Ihre Einstellungen für den Untertitelstil zu verwenden.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Verwenden Sie die Schriftgrößen für eingebettete Untertitel';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Wenden Sie Hinweise zur Schriftgröße an, die in die Untertitelspur eingebettet sind. Deaktivieren Sie die Verwendung der Untertitelgröße aus Ihren Stileinstellungen.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Mediendetails anzeigen';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Details des ausgewählten Elements oben auf Bibliotheksseiten anzeigen.';

  @override
  String get hideBackdropsInLibraries =>
      'Hintergrundbilder beim Durchsuchen ausblenden?';

  @override
  String get useDetailedSubHeadings =>
      'Verwenden Sie detaillierte Unterüberschriften';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Detaillierte oder minimale Unterzeile auf Bibliotheksseiten anzeigen.';

  @override
  String get savedThemesDeleteDialogTitle => 'Gespeichertes Theme löschen?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '„$themeName“ aus diesem Gerätecache entfernen?';
  }

  @override
  String get themeStore => 'Theme-Store';

  @override
  String get themeStoreSubtitle =>
      'Community-Themes durchstöbern und speichern.';

  @override
  String get themeStoreDescription =>
      'Speichern Sie ein Theme, um es wie Ihre anderen gespeicherten Themes zu verwenden.';

  @override
  String get themeStoreEmpty => 'Derzeit sind keine Themes verfügbar.';

  @override
  String get themeStoreLoadFailed =>
      'Der Theme-Store konnte nicht geladen werden. Prüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get themeStoreSave => 'Speichern';

  @override
  String get themeStoreSaveAndApply => 'Speichern & anwenden';

  @override
  String get themeStoreSaved => 'Gespeichert';

  @override
  String get themeStoreInvalidMessage =>
      'Dieses Theme konnte nicht geladen werden.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '„$themeName“ gespeichert.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '„$themeName“ wurde von diesem Gerät gelöscht.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '„$themeName“ konnte nicht gelöscht werden.';
  }

  @override
  String get savedThemesTitle => 'Gespeicherte Themen';

  @override
  String get savedThemesDescription =>
      'Dies sind Themes, die vom aktuellen Server heruntergeladen wurden. Beim Löschen wird nur diese lokale Kopie entfernt.';

  @override
  String get savedThemesEmpty =>
      'Für diesen Server wurden keine gespeicherten Themes gefunden.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Derzeit aktiv';
  }

  @override
  String get savedThemesDeleteTooltip => 'Gespeichertes Thema löschen';

  @override
  String get savedThemesManageSubtitle =>
      'Auf dieses Gerät heruntergeladene Themes verwalten';

  @override
  String get themeEditor => 'Theme-Editor';

  @override
  String get themeEditorSubtitle =>
      'Öffnen Sie den Moonfin Theme-Editor in Ihrem Browser';

  @override
  String get homeScreen => 'Startbildschirm';

  @override
  String get bottomBar => 'Untere Leiste';

  @override
  String get homeRowsStyleClassic => 'Klassiker';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsSection => 'Home-Reihen';

  @override
  String get homeRowDisplay => 'Anzeige der Home-Zeilen';

  @override
  String get homeRowSections => 'Home-Zeilen-Abschnitte';

  @override
  String get homeRowToggles => 'Home-Zeilen-Schalter';

  @override
  String get homeRowTogglesSubtitle =>
      'Bibliotheksbasierte Kategorien der Home-Zeilen aktivieren oder deaktivieren';

  @override
  String get homeRowTogglesDescription =>
      'Aktivieren Sie die folgenden Schalter, um die Zeilen in den Home-Abschnitten anzuzeigen.';

  @override
  String get rowsType => 'Zeilentyp';

  @override
  String get rowsTypeDescription =>
      'Classic behält den Bildtyp und die Informationsüberlagerung pro Zeile bei. Modern verwendet Hochformat-zu-Hintergrund-Reihen.';

  @override
  String get sortOrder => 'Sortierreihenfolge';

  @override
  String get ascending => 'Aufsteigend';

  @override
  String get descending => 'Absteigend';

  @override
  String get displayFavoritesRows => 'Favoritenzeilen anzeigen';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Zeigen Sie Lieblingsfilme, -serien und andere Lieblingszeilen in den Home-Bereichen an.';

  @override
  String get favoritesRowSorting => 'Sortierung der Favoritenzeilen';

  @override
  String get favoritesRowSortingDescription =>
      'Sortieren Sie die Favoritenzeilen nach Hinzufügungsdatum, Veröffentlichungsdatum, alphabetisch und mehr.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Favoritenzeilen auf- oder absteigend sortieren.';

  @override
  String get displayCollectionsRows => 'Sammlungszeilen anzeigen';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Sammlungszeilen in Home-Abschnitten anzeigen.';

  @override
  String get collectionsRowSorting => 'Sortierung der Sammlungszeilen';

  @override
  String get collectionsRowSortingDescription =>
      'Sortieren Sie die Sammlungszeilen nach Hinzufügungsdatum, Veröffentlichungsdatum, alphabetisch und mehr.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sammlungen auf- oder absteigend sortieren.';

  @override
  String get collectionsRowShowEpisodes => 'Einzelne Folgen anzeigen';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Serien aufklappen und einzelne Folgen anzeigen.';

  @override
  String get displayGenresRows => 'Genrezeilen anzeigen';

  @override
  String get displayGenresRowsSubtitle =>
      'Zeigen Sie Genrezeilen in den Home-Abschnitten an.';

  @override
  String get genresRowSorting => 'Zeilensortierung nach Genres';

  @override
  String get genresRowSortingDescription =>
      'Sortieren Sie die Genrezeilen nach Hinzufügungsdatum, Veröffentlichungsdatum, alphabetisch und mehr.';

  @override
  String get genresRowSortOrderDescription =>
      'Genre auf- oder absteigend sortieren.';

  @override
  String get genresRowItems => 'Zeilenelemente „Genres“.';

  @override
  String get genresRowItemsDescription =>
      'Zeigen Sie Filme, Serien oder beides in den Genrezeilen an.';

  @override
  String get displayStudiosRows => 'Studiozeile anzeigen';

  @override
  String get displayStudiosRowsSubtitle =>
      'Studiozeile auf der Startseite anzeigen.';

  @override
  String get studiosRowSorting => 'Studiosortierung';

  @override
  String get studiosRowSortingDescription =>
      'Studiozeile nach Name, Aktualität und mehr sortieren.';

  @override
  String get studiosRowSortOrderDescription =>
      'Auf- oder absteigend sortieren.';

  @override
  String get selectStudiosToInclude =>
      'Studios auswählen, die eingeschlossen werden sollen';

  @override
  String get selectStudiosToIncludeDescription =>
      'Studios für die Startseitenzeile auswählen.';

  @override
  String get selectAllStudios => 'Alle auswählen';

  @override
  String get deselectAllStudios => 'Alle abwählen';

  @override
  String get tvStudiosFilter => 'Serienstudios';

  @override
  String get movieStudiosFilter => 'Filmstudios';

  @override
  String get selectedStudiosFilter => 'Ausgewählte Studios';

  @override
  String get unselectedStudiosFilter => 'Nicht ausgewählte Studios';

  @override
  String get filtersHeader => 'Filter';

  @override
  String get showHeader => 'Anzeigen';

  @override
  String get displayPlaylistsRows => 'Wiedergabelisten-Zeilen anzeigen';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Wiedergabelisten-Zeilen in Home-Abschnitten anzeigen.';

  @override
  String get playlistsRowSorting => 'Sortierung der Wiedergabelisten-Zeilen';

  @override
  String get playlistsRowSortingDescription =>
      'Wiedergabelisten-Zeilen nach Hinzufügungsdatum, Veröffentlichungsdatum, alphabetisch und mehr sortieren.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Wiedergabelistenzeilen auf- oder absteigend sortieren.';

  @override
  String get playlistsRowShowEpisodes => 'Einzelne Folgen anzeigen';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Serien aufklappen und Folgen einzeln anzeigen';

  @override
  String get displayAudioRows => 'Audio-Zeilen anzeigen';

  @override
  String get displayAudioRowsSubtitle =>
      'Audio-Zeilen in Home-Abschnitten anzeigen.';

  @override
  String get audioRowsSorting => 'Sortierung der Audio-Zeilen';

  @override
  String get audioRowsSortingDescription =>
      'Audio-Zeilen nach Hinzufügungsdatum, Veröffentlichungsdatum, alphabetisch und mehr sortieren.';

  @override
  String get audioRowsSortOrderDescription =>
      'Audioszeilen auf- oder absteigend sortieren.';

  @override
  String get audioPlaylists => 'Audio-Wiedergabelisten';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get layout => 'Layout';

  @override
  String get theme => 'Theme';

  @override
  String get keyboard => 'Tastatur';

  @override
  String get navButtons => 'Schaltflächen';

  @override
  String get rendering => 'Rendering';

  @override
  String get mpvConfiguration => 'MPV-Konfiguration';

  @override
  String get cardSize => 'Kartengröße';

  @override
  String get externalPlayerApp => 'Externe Player-App';

  @override
  String get externalPlayerAppDescription =>
      'Externen Player festlegen, um die Wiedergabe per langem Drücken zu aktivieren';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'App-Auswahl anzeigen, wenn die Wiedergabe beginnt.';

  @override
  String get loadingInstalledPlayers => 'Installierte Player werden geladen...';

  @override
  String get connection => 'Verbindung';

  @override
  String get audioTranscodeTarget => 'Audio-Transkodierungsziel';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Wird auf diesem Gerät unterstützt';

  @override
  String get notSupportedOnThisDevice => 'Auf diesem Gerät nicht unterstützt';

  @override
  String get mediaPlayerBehavior => 'Verhalten des Mediaplayers';

  @override
  String get playbackEnhancements => 'Verbesserungen bei der Wiedergabe';

  @override
  String get alwaysOn => 'Immer an.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Ersetzen Sie Skip Outro durch Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Zeigen Sie das Next Up-Overlay anstelle der Schaltfläche „Outro überspringen“ an.';

  @override
  String get playerRouting => 'Spielerrouting';

  @override
  String get preferSoftwareDecoders => 'Bevorzugen Sie Software-Decoder';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Verwenden Sie FFmpeg (Audio) und libgav1 (AV1) vor Hardware-Decodern. Deaktivieren, wenn HDMI-Audio-Passthrough unterbrochen wird.';

  @override
  String get useExternalPlayer => 'Verwenden Sie einen externen Player';

  @override
  String get useExternalPlayerSubtitle =>
      'Öffnen Sie die Videowiedergabe in Ihrer ausgewählten externen App auf Android TV.';

  @override
  String get automaticQueuing => 'Automatische Warteschlange';

  @override
  String get preferSdhSubtitles => 'Bevorzugen Sie SDH-Untertitel';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Priorisieren Sie SDH/CC-Untertitelspuren bei der automatischen Auswahl.';

  @override
  String get webDiagnostics => 'Webdiagnose';

  @override
  String get webDiagnosticsTitle => 'Moon TV Webdiagnose';

  @override
  String get webDiagnosticsIntro =>
      'Verwenden Sie diese Seite, um Browser-Konnektivitätsprobleme (CORS, gemischte Inhalte und Erkennungseinstellungen) zu diagnostizieren.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Fehler bei gemischten Inhalten erkannt';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Preflight-Fehler erkannt';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV hat eine HTTPS-Seite erkannt, die versucht, eine HTTP-Server-URL aufzurufen. Browser blockieren diese Anfrage, bevor sie Ihren Server erreicht.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV hat einen Anforderungsfehler auf Browserebene erkannt, der häufig durch fehlende CORS- oder Preflight-Header auf dem Medienserver verursacht wird.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Ziel-URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detail: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Aktueller Laufzeitkontext';

  @override
  String get webDiagnosticsOrigin => 'Herkunft';

  @override
  String get webDiagnosticsScheme => 'Schema';

  @override
  String get webDiagnosticsPluginMode => 'Plugin-Modus';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-Scan';

  @override
  String get webDiagnosticsForcedServerUrl => 'Erzwungene Server-URL';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Standardserver-URL';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Discovery-Proxy-URL';

  @override
  String get notConfigured => 'nicht konfiguriert';

  @override
  String get webDiagnosticsMixedContent => 'Gemischter Inhalt';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Diese Seite wird über HTTPS geladen, aber eine oder mehrere konfigurierte URLs sind HTTP. Browser blockieren den Aufruf von HTTP-APIs durch HTTPS-Seiten.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Fix: Stellen Sie Ihren Medienserver oder Proxy-Endpunkt über HTTPS bereit oder laden Sie Moon TV über HTTP nur in vertrauenswürdigen lokalen Netzwerken.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'In den aktuellen Laufzeiteinstellungen wurde keine offensichtliche Mixed-Content-Konfiguration erkannt.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS-Checkliste';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Erlauben Sie den Browser-Ursprung in Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Fügen Sie Autorisierung, X-Emby-Autorisierung und X-Emby-Token in Access-Control-Allow-Header ein.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Content-Range- und Accept-Ranges für Streaming- und Suchverhalten verfügbar machen.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Geben Sie 204 an OPTIONS Preflight-Anfragen zurück.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Beispiel-Header-Snippet (Nginx-Stil)';

  @override
  String get note => 'Notiz';

  @override
  String get webDiagnosticsNonWebNote =>
      'Diese Diagnoseroute ist für Webbuilds gedacht. Wenn Sie dies auf einer anderen Plattform sehen, gelten diese Überprüfungen möglicherweise nicht.';

  @override
  String get backToServerSelect => 'Zurück zur Serverauswahl';

  @override
  String get signOutAllUsers => 'Melden Sie alle Benutzer ab';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Die Mikrofonberechtigung wird dauerhaft verweigert. Aktivieren Sie es in den Systemeinstellungen.';

  @override
  String get voiceSearchPermissionRequired =>
      'Für die Sprachsuche ist eine Mikrofonberechtigung erforderlich.';

  @override
  String get voiceSearchNoMatch =>
      'Habe das nicht verstanden. Versuchen Sie es erneut.';

  @override
  String get voiceSearchNoSpeechDetected => 'Keine Sprache erkannt.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofonfehler.';

  @override
  String get voiceSearchNeedsInternet => 'Sprachsuche braucht Internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Der Sprachdienst ist ausgelastet. Versuchen Sie es erneut.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Die Mikrofonberechtigung wird dauerhaft verweigert.';

  @override
  String get microphonePermissionDenied =>
      'Die Mikrofonberechtigung wurde verweigert.';

  @override
  String get speechRecognitionUnavailable =>
      'Die Spracherkennung ist auf diesem Gerät nicht verfügbar.';

  @override
  String get openIosRoutePicker => 'Öffnen Sie die iOS-Routenauswahl';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay Routenauswahl ist auf diesem Gerät nicht verfügbar.';

  @override
  String get videos => 'Videos';

  @override
  String get trailers => 'Trailer';

  @override
  String get programs => 'Programme';

  @override
  String get songs => 'Lieder';

  @override
  String get photoAlbums => 'Fotoalben';

  @override
  String get photos => 'Fotos';

  @override
  String get people => 'Menschen';

  @override
  String get recentlyReleasedEpisodes => 'Kürzlich veröffentlichte Episoden';

  @override
  String get watchAgain => 'Nochmal ansehen';

  @override
  String get guestAppearances => 'Gastauftritte';

  @override
  String get appearancesSeerr => 'Auftritte';

  @override
  String get crewContributionsSeerr => 'Crew-Beiträge';

  @override
  String get watchWithGroup => 'Mit der Gruppe ansehen';

  @override
  String get errors => 'Fehler';

  @override
  String get warnings => 'Warnungen';

  @override
  String get disk => 'Speicherauslastung';

  @override
  String get openInBrowser => 'Im Browser öffnen';

  @override
  String get embeddedBrowserNotAvailable =>
      'Ein eingebetteter Browser ist auf dieser Plattform nicht verfügbar.';

  @override
  String get adminRestartServerConfirmation =>
      'Sind Sie sicher, dass Sie den Server neu starten möchten?';

  @override
  String get adminShutdownServerConfirmation =>
      'Sind Sie sicher, dass Sie den Server herunterfahren möchten? Sie müssen es manuell neu starten.';

  @override
  String get internal => 'Intern';

  @override
  String get idle => 'Leerlauf';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Keine Benutzer gefunden';

  @override
  String get adminNoUsersMatchSearch =>
      'Keine Benutzer entsprechen Ihrer Suche';

  @override
  String get adminNoDevicesFound => 'Keine Geräte gefunden';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Kein Gerät entspricht den aktuellen Filtern';

  @override
  String get passwordSet => 'Passwort festgelegt';

  @override
  String get noPasswordConfigured => 'Kein Passwort konfiguriert';

  @override
  String get remoteAccess => 'Fernzugriff';

  @override
  String get localOnly => 'Nur lokal';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Die Medienanalyse konnte nicht geladen werden';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Kombinierte Analyse aller Medienbibliotheken.';

  @override
  String get analyticsTopArtists => 'Top-Künstler';

  @override
  String get analyticsTopAuthors => 'Top-Autoren';

  @override
  String get analyticsTopContributors => 'Top-Mitwirkende';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bibliotheken',
      one: '1 Bibliothek',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Für diese Auswahl sind noch keine indizierten Mediensummen verfügbar.';

  @override
  String get analyticsLibraryDetails => 'Details zur Bibliothek';

  @override
  String get analyticsLibraryBreakdown => 'Aufschlüsselung der Bibliothek';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Es sind keine Bibliotheken verfügbar.';

  @override
  String get adminServerAdministrationTitle => 'Serveradministration';

  @override
  String get adminServerPathData => 'Daten';

  @override
  String get adminServerPathImageCache => 'Bildcache';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Protokolle';

  @override
  String get adminServerPathMetadata => 'Metadaten';

  @override
  String get adminServerPathTranscode => 'Transkodierungscache';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Von diesem Server wurden keine Serverpfade zurückgegeben.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% verwendet';
  }

  @override
  String get userActivity => 'Benutzeraktivität';

  @override
  String get systemEvents => 'Systemereignisse';

  @override
  String get needsAttention => 'Braucht Aufmerksamkeit';

  @override
  String get adminDrawerSectionServer => 'Server';

  @override
  String get adminDrawerSectionPlayback => 'Wiedergabe';

  @override
  String get adminDrawerSectionDevices => 'Geräte';

  @override
  String get adminDrawerSectionAdvanced => 'Fortschrittlich';

  @override
  String get adminDrawerSectionPlugins => 'Plugins';

  @override
  String get adminDrawerSectionLiveTv => 'Live-TV';

  @override
  String get homeVideos => 'Heimvideos';

  @override
  String get mixedContent => 'Gemischter Inhalt';

  @override
  String get homeVideosAndPhotos => 'Heimvideos und Fotos';

  @override
  String get mixedMoviesAndShows => 'Gemischte Filme und Shows';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Keine Aufnahmen gefunden';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Keine Bildseiten im .$extension Archiv gefunden.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Eingebetteter Renderer fehlgeschlagen ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-Renderer fehlgeschlagen ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Fehlende lokale Datei für Leser: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status beim Öffnen von Buchdaten von $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Kein lesbarer Buchendpunkt verfügbar';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nicht unterstütztes Comic-Archivformat: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Das CBR-Extraktions-Plugin ist auf dieser Plattform nicht verfügbar.';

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
      'Das Extrahieren des .cbr-Archivs ist fehlgeschlagen.';

  @override
  String get cb7ExtractionUnavailable =>
      'Die CB7-Extraktion ist auf dieser Plattform nicht verfügbar.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Das CB7-Extraktions-Plugin ist auf dieser Plattform nicht verfügbar.';

  @override
  String get closeGenrePanel => 'Schließen Sie das Genre-Panel';

  @override
  String get loadingShuffle => 'Zufallswiedergabe wird geladen...';

  @override
  String get libraryShuffleLabel => 'BIBLIOTHEK MISCHEN';

  @override
  String get randomShuffleLabel => 'ZUFÄLLIG MISCHEN';

  @override
  String get genresShuffleLabel => 'GENRES MISCHEN';

  @override
  String get autoHdrSwitching => 'Automatische HDR-Umschaltung';

  @override
  String get autoHdrSwitchingDescription =>
      'Aktivieren Sie HDR automatisch für die HDR-Videowiedergabe und stellen Sie den Anzeigemodus beim Beenden wieder her.';

  @override
  String get whenFullscreen => 'Im Vollbildmodus';

  @override
  String get changeArtwork => 'Bildmaterial ändern';

  @override
  String get missing => 'Fehlt';

  @override
  String get transcodingLimits => 'Transkodierungsgrenzen';

  @override
  String get clearAllArtworkButton => 'Gesamtes Bildmaterial löschen?';

  @override
  String get clearAllArtworkWarning =>
      'Möchten Sie wirklich das gesamte heruntergeladene Bildmaterial löschen?';

  @override
  String get confirmClear => 'Löschen bestätigen';

  @override
  String confirmClearMessage(String itemType) {
    return 'Möchten Sie Folgendes wirklich löschen: $itemType?';
  }

  @override
  String get uploadButton => 'Hochladen?';

  @override
  String get resolutionLabel => 'Auflösung: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Nur Bildmaterial in der Oberflächensprache anzeigen';

  @override
  String get confirmClearAll => 'Alles löschen bestätigen';

  @override
  String get imageUploadSuccess => 'Bild erfolgreich hochgeladen!';

  @override
  String imageUploadFailed(String error) {
    return 'Bild konnte nicht hochgeladen werden: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Bild konnte nicht festgelegt werden: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Bild konnte nicht gelöscht werden: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Bildmaterial konnte nicht vollständig gelöscht werden: $error';
  }

  @override
  String get yes => 'Ja';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Hintergrundbilder';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Vorschaubild';

  @override
  String get artCategory => 'Artwork';

  @override
  String get discArtCategory => 'Disc-Artwork';

  @override
  String get screenshotCategory => 'Screenshot';

  @override
  String get boxCoverCategory => 'Box-Cover';

  @override
  String get boxRearCoverCategory => 'Box-Rückseite';

  @override
  String get menuArtCategory => 'Menü-Artwork';

  @override
  String get confirmItemPoster => 'Poster';

  @override
  String get confirmItemBackdrop => 'Hintergrundbild';

  @override
  String get confirmItemBanner => 'Banner';

  @override
  String get confirmItemLogo => 'Logo';

  @override
  String get confirmItemThumbnail => 'Vorschaubild';

  @override
  String get confirmItemArt => 'Artwork';

  @override
  String get confirmItemDiscArt => 'Disc-Artwork';

  @override
  String get confirmItemScreenshot => 'Screenshot';

  @override
  String get confirmItemBoxCover => 'Box-Cover';

  @override
  String get confirmItemBoxRearCover => 'Box-Rückseite';

  @override
  String get confirmItemMenuArt => 'Menü-Artwork';

  @override
  String get resolutionAll => 'Alle';

  @override
  String get resolutionHigh => 'Hoch (1080p+)';

  @override
  String get resolutionMedium => 'Mittel (720p)';

  @override
  String get resolutionLow => 'Niedrig (<720p)';

  @override
  String get sources => 'Quellen';

  @override
  String get audiobookChapters => 'Kapitel';

  @override
  String get audiobookBookmarks => 'Lesezeichen';

  @override
  String get audiobookNotes => 'Notizen';

  @override
  String get audiobookQueue => 'Warteschlange';

  @override
  String get audiobookTimeline => 'Zeitleiste';

  @override
  String get audiobookTimelineEmpty => 'Zeitleiste ist leer';

  @override
  String get audiobookFocusedTimeline => 'Fokussierte Zeitleiste';

  @override
  String get audiobookExportBookmarks => 'Lesezeichen exportieren';

  @override
  String get audiobookExportNotes => 'Notizen exportieren';

  @override
  String get audiobookExportAll => 'Alle exportieren';

  @override
  String audiobookExportSuccess(String path) {
    return 'Exportiert nach $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Liedtext';

  @override
  String get audiobookAddBookmark => 'Lesezeichen hinzufügen';

  @override
  String get audiobookAddNote => 'Notiz hinzufügen';

  @override
  String get audiobookEditNote => 'Notiz bearbeiten';

  @override
  String get audiobookNoteHint => 'Notiz zu dieser Stelle schreiben';

  @override
  String get audiobookSleepTimer => 'Sleeptimer';

  @override
  String get audiobookSleepOff => 'Aus';

  @override
  String get audiobookSleepEndOfChapter => 'Kapitelende';

  @override
  String get audiobookSleepCustom => 'Benutzerdefiniert';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Noch $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Min.',
      one: '1 Min.',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Wiedergabegeschwindigkeit';

  @override
  String get audiobookRemainingTime => 'Verbleibend';

  @override
  String get audiobookElapsedTime => 'Vergangen';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds s zurück';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds s vor';
  }

  @override
  String get audiobookPreviousChapter => 'Vorheriges Kapitel';

  @override
  String get audiobookNextChapter => 'Nächstes Kapitel';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Kapitel $current von $total';
  }

  @override
  String get audiobookNoChapters => 'Keine Kapitel';

  @override
  String get audiobookNoBookmarks => 'Noch keine Lesezeichen';

  @override
  String get audiobookNoNotes => 'Noch keine Notizen';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Lesezeichen bei $position hinzugefügt';
  }

  @override
  String get audiobookSpeedReset => 'Auf 1.0x zurücksetzen';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Speichern';

  @override
  String get audiobookCancel => 'Abbrechen';

  @override
  String get audiobookDelete => 'Löschen';

  @override
  String get subtitlePreferences => 'Untertitel-Einstellungen';

  @override
  String get subtitlePreferencesDescription =>
      'Untertitelmodi, Standardsprachen, Erscheinungsbild und Rendering-Optionen ändern.';

  @override
  String get subtitleRendering => 'Untertitel-Rendering';

  @override
  String get displayOptions => 'Anzeigeoptionen';

  @override
  String get releaseDateAscending => 'Veröffentlichungsdatum (aufsteigend)';

  @override
  String get releaseDateDescending => 'Veröffentlichungsdatum (absteigend)';

  @override
  String get groupContributions => 'Beiträge gruppieren';

  @override
  String get groupMultipleRoles => 'Mehrere Rollen gruppieren';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Warnung: Schreibzugriff auf Bibliothek';

  @override
  String get libraryWriteAccessHowToFix => 'So beheben Sie das Problem:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Erteilen Sie dem Jellyfin-Dienstbenutzer (z. B. jellyfin oder Docker PUID/PGID) Schreibrechte für die Ordner Ihrer Medienbibliothek auf dem Server.\n\n2. Oder öffnen Sie Ihr Jellyfin-Dashboard -> Bibliotheken, bearbeiten Sie diese Bibliothek und deaktivieren Sie „Bildmaterial in Medienordnern speichern“, um Bildmaterial in der internen Datenbank von Jellyfin abzulegen.';

  @override
  String get dismiss => 'Verwerfen';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Ihre Bibliothek „$libraryName“ ist so konfiguriert, dass Bildmaterial direkt in den Medienordnern gespeichert wird („Bildmaterial in Medienordnern speichern“ ist aktiviert). Jellyfin hat den Schreibzugriff getestet und hat keine Berechtigung, Dateien in dieses Verzeichnis zu schreiben:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin konnte das Bildmaterial offenbar nicht aktualisieren. Ihre Bibliothek ist so konfiguriert, dass Bildmaterial direkt in den Medienordnern gespeichert wird („Bildmaterial in Medienordnern speichern“ ist aktiviert). Dieser Fehler tritt typischerweise auf, wenn der Jellyfin-Serverprozess keine Berechtigung hat, Dateien in Ihre Medienverzeichnisse zu schreiben.';

  @override
  String get externalLists => 'Externe Listen';

  @override
  String get replay => 'Erneut abspielen';

  @override
  String get fileInformation => 'Dateiinformationen';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Größe: $size  •  Format: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Alle ($count) Audiospuren anzeigen';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Alle ($count) Untertitelspuren anzeigen';
  }

  @override
  String get checkingDirectPlay => 'Direct Play-Fähigkeit wird geprüft...';

  @override
  String get directPlayCapabilityLabel => 'Direct Play-Fähigkeit: ';

  @override
  String get forced => 'Erzwungen';

  @override
  String get transcodeContainerNotSupported =>
      'Das Containerformat wird vom Player nicht unterstützt.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Der Video-Codec wird nicht unterstützt.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Der Audio-Codec wird nicht unterstützt.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Das Untertitelformat wird nicht unterstützt (muss eingebrannt werden).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Das Audioprofil wird nicht unterstützt.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Das Videoprofil wird nicht unterstützt.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Das Video-Level wird nicht unterstützt.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Die Videoauflösung wird von diesem Gerät nicht unterstützt.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Die Video-Bittiefe wird nicht unterstützt.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Die Video-Bildrate wird nicht unterstützt.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Die Dateibitrate überschreitet das Streaming-Limit des Players.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Die Videobitrate überschreitet das Streaming-Limit.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Die Audiobitrate überschreitet das Streaming-Limit.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Die Anzahl der Audiokanäle wird nicht unterstützt.';

  @override
  String get sortAlphabetical => 'Alphabetisch';

  @override
  String get sortReleaseAscending => 'Erscheinungsreihenfolge (aufsteigend)';

  @override
  String get sortReleaseDescending => 'Erscheinungsreihenfolge (absteigend)';

  @override
  String get sortCustomDragDrop => 'Benutzerdefiniert (Drag-and-Drop)';

  @override
  String get playlistSortOptions => 'Sortieroptionen für Wiedergabelisten';

  @override
  String get resetSort => 'Sortierung zurücksetzen';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode erneut ansehen';
  }

  @override
  String get rewatchPlaylist => 'Wiedergabeliste erneut ansehen';

  @override
  String get noSubtitlesFound => 'Keine Untertitel gefunden.';

  @override
  String get adminControls => 'Admin-Steuerung';

  @override
  String get impellerRendering => 'Rendering-Engine (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller ist Flutters moderner GPU-Renderer für flüssigere Animationen und weniger Ruckeln. Auf manchen TV-Boxen und älteren GPUs kann er Grafikfehler oder ein schwarzes Bild verursachen; schalten Sie ihn dann aus. „Automatisch“ wählt die beste Standardeinstellung für Ihr Gerät. Starten Sie Moon TV neu, um die Änderung anzuwenden.';

  @override
  String get impellerAuto => 'Automatisch';

  @override
  String get impellerOn => 'Ein';

  @override
  String get impellerOff => 'Aus';

  @override
  String get impellerRestartTitle => 'Neustart erforderlich';

  @override
  String get impellerRestartMessage =>
      'Moon TV muss neu gestartet werden, um die Rendering-Engine zu ändern. Schließen Sie die App jetzt und öffnen Sie sie erneut, um die Änderung anzuwenden.';

  @override
  String get impellerCloseNow => 'App jetzt schließen';

  @override
  String get adminRefreshLibrary => 'Bibliothek aktualisieren';

  @override
  String get adminRefreshAllLibraries => 'Alle Bibliotheken aktualisieren';

  @override
  String get adminRepoSortDateOldest => 'Hinzugefügt am (älteste zuerst)';

  @override
  String get adminRepoSortDateNewest => 'Hinzugefügt am (neueste zuerst)';

  @override
  String get adminRepoSortNameAsc => 'Alphabetisch (A bis Z)';

  @override
  String get adminRepoSortNameDesc => 'Alphabetisch (Z bis A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Server-Analysen werden geladen... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Wie Quelle';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 Filme';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 Serien';

  @override
  String get imdbMostPopularMovies => 'IMDb Beliebteste Filme';

  @override
  String get imdbMostPopularTvShows => 'IMDb Beliebteste Serien';

  @override
  String get imdbLowestRatedMovies => 'IMDb Am schlechtesten bewertete Filme';

  @override
  String get imdbTopEnglishMovies => 'IMDb Bestbewertete englische Filme';

  @override
  String get addToWatchlist => 'Zur Merkliste hinzufügen';

  @override
  String get removeFromWatchlist => 'Aus Merkliste entfernen';

  @override
  String get watchlistUpdateFailed =>
      'Merkliste konnte nicht aktualisiert werden';

  @override
  String get adminSearchParameters => 'Suchkriterien';

  @override
  String get adminCurrentMetadata => 'Aktuelle Metadaten';

  @override
  String get adminLabelYear => 'Erscheinungsjahr';

  @override
  String get adminLabelImdbId => 'IMDb-Kennung';

  @override
  String get adminLabelTmdbMovieId => 'TheMovieDb-Kennung';

  @override
  String get adminLabelTmdbBoxSetId => 'TheMovieDb-Sammlungskennung';

  @override
  String get adminLabelTvdbBoxSetId => 'TheTVDB-Sammlungskennung';

  @override
  String get adminLabelTvdbId => 'TheTVDB-Kennung (Nummerisch)';

  @override
  String get adminLabelTvdbSlug => 'TheTVDB-Kennung (URL-Kürzel)';

  @override
  String get adminReplaceImages => 'Vorhandene Bilder ersetzen';

  @override
  String get adminBackToSearch => 'Zur Suche zurück';

  @override
  String get grouping => 'Gruppierungsoptionen';

  @override
  String get groupByType => 'Wiedergabelisten nach Medientyp gruppieren';

  @override
  String get playlistTypes => 'Wiedergabelistenkategorien filtern';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeAudio => 'Audio- und Musik';

  @override
  String get playlistTypeAudiobook => 'Hörbucher';

  @override
  String get playlistTypeBook => 'Bücher';

  @override
  String get playlistTypePhoto => 'Bilder';

  @override
  String get playlistTypeMixed => 'Gemischte Medien';

  @override
  String get videoPlaylistsSection => 'Videowiedergabelisten';

  @override
  String get audioPlaylistsSection => 'Audio- und Musikwiedergabelisten';

  @override
  String get audiobookPlaylistsSection => 'Hörbuch-Wiedergabelisten';

  @override
  String get bookPlaylistsSection => 'Buch-Wiedergabelisten';

  @override
  String get photoPlaylistsSection => 'Foto-Wiedergabelisten';

  @override
  String get mixedPlaylistsSection => 'Gemischte Wiedergabelisten';

  @override
  String get playbackTimeDisplay => 'Fortschrittsanzeige';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Legt fest, welche Zeitangabe am Fortschrittsbalken angezeigt wird.';

  @override
  String get playbackTimeTotal => 'Gesamtlaufzeit';

  @override
  String get playbackTimeRemaining => 'Verbleibende Wiedergabezeit';

  @override
  String get playbackTimeEndsAt => 'Wiedergabe endet um';

  @override
  String get playbackTimeElapsed => 'Wiedergabezeit';

  @override
  String get playbackTimeVideoSection => 'Videowiedergabe';

  @override
  String get playbackTimeMusicSection => 'Musikwiedergabe';

  @override
  String get playbackTimeSlotDescription =>
      'Festlegen was angezeigt oder versteckt werden soll.';

  @override
  String get playbackTimeAboveBarLeft =>
      'Zeitangabe links über dem Fortschrittsbalken';

  @override
  String get playbackTimeAboveBarCenter =>
      'Zeitangabe mittig über dem Fortschrittsbalken';

  @override
  String get playbackTimeAboveBarRight =>
      'Zeitangabe rechts über dem Fortschrittsbalken';

  @override
  String get playbackTimeBelowBarLeft =>
      'Zeitangabe links unter dem Fortschrittsbalken';

  @override
  String get playbackTimeBelowBarCenter =>
      'Zeitangabe mittig unter dem Fortschrittsbalken';

  @override
  String get playbackTimeBelowBarRight =>
      'Zeitangabe rechts unter dem Fortschrittsbalken';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Legt fest, welche Zeitangabe neben dem Fortschrittsbalken angezeigt wird.';

  @override
  String get groupByTitle => 'Gruppieren nach';

  @override
  String get groupByDecade => 'Jahrzehnt';

  @override
  String get groupByParentalRating => 'Altersfreigabe';

  @override
  String get groupByStudio => 'Filmstudio';

  @override
  String get showAlphabeticalFilters => 'Alphabetische Sortierung anzeigen';

  @override
  String get personalRatingStyle => 'Bewertungsstil';

  @override
  String get personalRatingThumbs => 'Gefällt mir / Gefällt mir nicht';

  @override
  String get personalRatingStars => '5 Sterne System';

  @override
  String get personalRatingNumeric => 'Numerische Bewertung von 1 bis 10';

  @override
  String get rate => 'Bewertung abgeben';

  @override
  String get like => 'Gefällt mir';

  @override
  String get dislike => 'Gefällt mir nicht';

  @override
  String get personalRatingClear => 'Bewertung entfernen';

  @override
  String get personalRatingRated => 'Bewertet';

  @override
  String get personalRatingMine => 'Deine Bewertung';

  @override
  String get personalRatingSaveFailed =>
      'Bewertung konnte nicht gespeichert werden';

  @override
  String get increase => 'Bewertung erhöhen';

  @override
  String get decrease => 'Bewertung verringern';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Begonnen, aber nicht abgeschlossen';

  @override
  String get filterUnreleased => 'Noch nicht ausgestrahlt';

  @override
  String get filterTrailers => 'Mit Trailer';

  @override
  String get filterExtras => 'Mit Extras';

  @override
  String get filterThemeSongs => 'Mit Titelsong';

  @override
  String get filterThemeVideos => 'Mit Themenvideo';

  @override
  String get source => 'Quelle';

  @override
  String get years => 'Jahre';

  @override
  String get audioLanguage => 'Audiosprachen';

  @override
  String get subtitleLanguage => 'Untertitelsprachen';

  @override
  String get clearFilters => 'Alle Filter zurücksetzen';

  @override
  String get seerrShortcutsRow => 'Durchsuchen';

  @override
  String get seerrReleased => 'Veröffentlicht';

  @override
  String get seerrMinRating => 'Mindestbewertung auf TMDB';

  @override
  String get seerrMinVotes => 'Mindestanzahl der TMDB-Bewertungen';

  @override
  String get seerrOriginalLanguage => 'Originalsprache';

  @override
  String get seerrRuntime => 'Laufzeit';

  @override
  String get subtitleHdrSeparate => 'Separaten HDR-Stil verwenden';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Weiß ist in HDR deutlich heller als in SDR. Ein gedämpfterer Stil verhindert daher störendes Blenden.';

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
  String get scrollSensitivity => 'Mausrad-Empfindlichkeit';

  @override
  String get scrollSensitivitySubtitle =>
      'Legt fest, wie weit ein Mausradschritt scrollt.';

  @override
  String get mediaDetailsAndSpoilers =>
      'Mediendetails und Spoilereinstellungen';

  @override
  String get openTrailersExternally => 'Trailer in externer App öffnen';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailer werden in der YouTube-App oder im Browser statt im integrierten Player geöffnet.';

  @override
  String get hideDetailsMediaDescription =>
      'Medienbeschreibung auf der Detailseite ausblenden';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Blendet die Beschreibung des Films oder der Episode aus.';

  @override
  String get detailUseSeriesThumbnails =>
      'Serienvorschaubilder auf der Detailseite verwenden';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Alle Vorschaubilder auf der klassischen Detailseite durch das Serienvorschaubild ersetzen';

  @override
  String get hideHomeMediaDescription =>
      'Medienbeschreibung auf der Startseite ausblenden';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Blendet die Beschreibung des Films oder der Episode auf der Startseite aus.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Weiterschauen und Als Nächstes';

  @override
  String get setupSkip => 'Einrichtung überspringen';

  @override
  String get setupNavbarQuestion =>
      'Wo soll sich die Navigationsleiste befinden?';

  @override
  String get setupMediaBarQuestion =>
      'Wie soll der obere Bereich Ihrer Startseite aussehen?';

  @override
  String get setupHomeRowsQuestion => 'Wie sollen Ihre Inhaltszeilen aussehen?';

  @override
  String get setupDetailQuestion =>
      'Wie sollen Filme und Serien beim Öffnen dargestellt werden?';

  @override
  String get setupTourQuestion =>
      'Alles eingerichtet – prima, jetzt kann’s losgehen!';

  @override
  String get setupStyleClassic => 'Klassisches Darstellung';

  @override
  String get setupStyleModern => 'Moderne Darstellung';

  @override
  String get setupRowsClassicHint =>
      'Kompakte Darstellung mit mehr gleichzeitig sichtbaren Zeilen.';

  @override
  String get setupRowsModernHint => 'Größere Karten mit Titeln darunter.';

  @override
  String get setupDetailClassicHint =>
      'Alles zentriert in einer einzigen Spalte.';

  @override
  String get setupDetailModernHint =>
      'Großzügige Filmdarstellung mit Tabs für Besetzung und Extras.';

  @override
  String get setupPickALook => 'Wähle ein Farbschema';

  @override
  String get setupTourMoreHeader => 'Weitere Optionen in den Einstellungen';

  @override
  String get setupTourBulletRequests => 'Anfragen für Filme und Serien';

  @override
  String get setupTourBulletSyncPlay => 'Gemeinsam mit anderen schauen';

  @override
  String get setupTourBulletThemes => 'Benutzerdefinierte Designs';

  @override
  String get setupTourBulletDownloads => 'Offline-Wiedergabe';

  @override
  String get setupTourBulletMore => 'Und vieles mehr';

  @override
  String get runSetupAgain => 'Einrichtungsassistent erneut starten';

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
  String get serverMessages => 'Nachrichten vom Serveradministrator';

  @override
  String get serverMessagesEmpty => 'Keine Nachrichten vom Server';

  @override
  String get serverMessagesMarkAllRead => 'Alle als gelesen markieren';

  @override
  String get serverMessagesShowButton => 'Nachrichten-Schaltfläche anzeigen';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Fügt dem Menü eine Schaltfläche für Nachrichten vom Serveradministrator hinzu.';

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
