// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'POSTAVKE RAČUNA';

  @override
  String get interfaceLanguage => 'Jezik sučelja';

  @override
  String get systemLanguageDefault => 'Zadano sustavom';

  @override
  String get signIn => 'Prijavite se';

  @override
  String get empty => 'Prazno';

  @override
  String connectingToServer(String serverName) {
    return 'Povezivanje s poslužiteljem $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Lozinka';

  @override
  String get username => 'Korisničko ime';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Unesite ovaj kod na web nadzornu ploču vašeg poslužitelja:';

  @override
  String get waitingForAuthorization => 'Čeka se autorizacija...';

  @override
  String get back => 'Natrag';

  @override
  String get serverUnavailable => 'Poslužitelj je nedostupan';

  @override
  String get loginFailed => 'Prijava nije uspjela';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect nije dostupan: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect nije dostupan ($status): $detail';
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
  String get whosWatching => 'Tko gleda?';

  @override
  String get addUser => 'Dodaj korisnika';

  @override
  String get selectServer => 'Odaberite poslužitelj';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV verzija $version';
  }

  @override
  String get savedServers => 'Spremljeni poslužitelji';

  @override
  String get discoveredServers => 'Otkriveni poslužitelji';

  @override
  String get noneFound => 'Nijedan nije pronađen';

  @override
  String get unableToConnectToServer => 'Nije moguće spojiti se na poslužitelj';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Dodaj poslužitelj';

  @override
  String get embyConnect => 'Emby Povežite se';

  @override
  String get removeServer => 'Ukloni poslužitelj';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Ukloniti „$serverName” s popisa poslužitelja?';
  }

  @override
  String get cancel => 'Otkazati';

  @override
  String get remove => 'Ukloni';

  @override
  String get connectToServer => 'Spojite se na poslužitelj';

  @override
  String get serverAddress => 'Adresa poslužitelja';

  @override
  String get serverAddressHint => 'https://vaš-poslužitelj.primjer.com';

  @override
  String get connect => 'Poveži se';

  @override
  String get secureStorageUnavailable => 'Sigurna pohrana nije dostupna';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV nije mogao pristupiti privjesku za ključeve vašeg sustava. Prijava se može nastaviti, ali sigurna pohrana tokena može biti nedostupna dok se privjesak za ključeve ne otključa.';

  @override
  String get ok => 'U REDU';

  @override
  String get settingsAppearanceTheme => 'Tema aplikacije';

  @override
  String get detailScreenStyle => 'Stil zaslona s detaljima';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasični je izvorni centrirani Moon TV raspored. Moderni je responzivni filmski raspored.';

  @override
  String get detailScreenStyleMoonfin => 'Klasični';

  @override
  String get detailScreenStyleModern => 'Moderni';

  @override
  String get expandedTabs => 'Proširene kartice';

  @override
  String get expandedTabsSubtitle =>
      'Automatski prikazuj sadržaj kartice dok pregledavate kartice. Isključite za ručno otvaranje i zatvaranje svake kartice.';

  @override
  String get showTechnicalDetails => 'Prikazati tehničke detalje?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Prikaži kodek, razlučivost i podatke o streamu u sažetku na banneru';

  @override
  String get recommendationSystem => 'Sustav preporuka';

  @override
  String get recommendationSystemSubtitle =>
      'Koristite algoritam lokalne biblioteke Moon TV Recommends ili mrežne TMDb metrike sličnosti. Napomena: mrežne preporuke zahtijevaju da je odjeljak „Otkriti” postavljen.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'TMDb sličnost';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Primijeniti ograničenje dobne ocjene?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Ograniči prijedloge značajke Moon TV Recommends prema dobnoj ocjeni odabranog sadržaja';

  @override
  String get interfaceStyle => 'Stil sučelja';

  @override
  String get interfaceStyleSubtitle =>
      'Automatski se prilagođava vašem uređaju. Odaberite Apple ili Material za željeni izgled.';

  @override
  String get interfaceStyleAutomatic => 'Automatski';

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
  String get glassQuality => 'Kvaliteta stakla';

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
      'Automatski odabire najbolji efekt stakla za ovaj uređaj. Puna nameće stvarno zamućenje, a Smanjena koristi lagano staklo koje štedi GPU.';

  @override
  String get glassQualityAuto => 'Automatski';

  @override
  String get glassQualityFull => 'Puna';

  @override
  String get glassQualityReduced => 'Smanjena';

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
      'Prebacite se između Moonfin i Neon Pulse bez ponovnog pokretanja aplikacije';

  @override
  String get customThemeTitle => 'Prilagođena tema';

  @override
  String get customThemeSubtitle =>
      'Prilagođene teme mijenjaju vizualne elemente u cijelom Moon TV. Odaberite jednu od ovih opcija koja odgovara vašem stilu.';

  @override
  String get keyboardPreferSystemIme => 'Preferiraj sistemsku tipkovnicu';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Za unos teksta zadano koristi način unosa vašeg uređaja';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Klasični';

  @override
  String get themeMoonfinSubtitle => 'Izvorni čisti zadani izgled.';

  @override
  String get themeNeonPulse => 'Neonski puls';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave stil s magenta sjajem, cijan tekstom i jačim kromiranim kontrastom';

  @override
  String get themeGlass => 'Staklo';

  @override
  String get themeGlassSubtitle =>
      'Stil tekućeg stakla s pomičnom gradijentnom pozadinom, matiranim površinama i Apple-plavim naglaskom';

  @override
  String get theme8BitHero => '8-bitni heroj';

  @override
  String get theme8BitHeroSubtitle =>
      'Retro pixel-art stil s izraženom paletom, blokovskim rubovima, oštrim sjenama i pikselnim fontom';

  @override
  String get embyConnectSignInSubtitle =>
      'Prijavite se svojim Emby Connect računom';

  @override
  String get emailOrUsername => 'Email ili korisničko ime';

  @override
  String get selectAServer => 'Odaberite poslužitelj';

  @override
  String get tryAgain => 'Pokušajte ponovno';

  @override
  String get noLinkedServers =>
      'Nema poslužitelja povezanih s ovim Emby Connect računom';

  @override
  String get invalidEmbyConnectCredentials =>
      'Nevažeće vjerodajnice za Emby Connect';

  @override
  String get invalidEmbyConnectLogin =>
      'Nevažeće korisničko ime ili lozinka za Emby Connect';

  @override
  String get embyConnectExchangeNotSupported =>
      'Poslužitelj ne podržava Emby Connect razmjenu';

  @override
  String get embyConnectNetworkError =>
      'Mrežna pogreška prilikom kontaktiranja Emby Connecta ili odabranog poslužitelja';

  @override
  String get loadingLinkedServers => 'Učitavanje povezanih poslužitelja...';

  @override
  String get connectingToServerEllipsis => 'Spajanje na poslužitelj...';

  @override
  String get noReachableAddress => 'Nije navedena dostupna adresa';

  @override
  String get invalidServerExchangeResponse =>
      'Nevažeći odgovor krajnje točke razmjene poslužitelja';

  @override
  String unableToConnectTo(String target) {
    return 'Povezivanje s $target nije uspjelo';
  }

  @override
  String get exitApp => 'Napustiti Moon TV?';

  @override
  String get exitAppConfirmation => 'Jeste li sigurni da želite izaći?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Izlaz';

  @override
  String get gameMenu => 'Izbornik';

  @override
  String get gamePaused => 'Pauzirano';

  @override
  String get gameSaveState => 'Spremi stanje';

  @override
  String get games => 'Igre';

  @override
  String get gameLoadState => 'Učitaj stanje';

  @override
  String get gameFastForward => 'Ubrzano naprijed';

  @override
  String get gameEmulatorSettings => 'Postavke emulatora';

  @override
  String get gameNoCoreOptions => 'Ova jezgra nema podesivih opcija.';

  @override
  String get gameHoldToOpenMenu => 'Držite za otvaranje izbornika';

  @override
  String get gamePlaybackUnsupported =>
      'Pokretanje igara još nije podržano na ovom uređaju.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Nije moguće učitati nijedan početni redak';

  @override
  String get noHomeRowsHint =>
      'Pokušajte osvježiti ili smanjiti aktivne početne odjeljke.';

  @override
  String get retryHomeRows => 'Ponovo pokušajte s početnim redovima';

  @override
  String get guide => 'Vodič';

  @override
  String get recordings => 'Snimke';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Raspored';

  @override
  String get noItemsFound => 'Nema pronađenih stavki';

  @override
  String get home => 'Početna';

  @override
  String get browseAll => 'Pregledaj sve';

  @override
  String get genres => 'Žanrovi';

  @override
  String get collectionPlaceholder => 'Ovdje će se pojaviti stavke zbirke';

  @override
  String get browseByLetter => 'Pregledaj po slovu';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Ovdje će se pojaviti abecedno pretraživanje';

  @override
  String get suggestions => 'Prijedlozi';

  @override
  String get suggestionsPlaceholder => 'Ovdje će se pojaviti predložene stavke';

  @override
  String get failedToLoadLibraries => 'Učitavanje biblioteka nije uspjelo';

  @override
  String get noLibrariesFound => 'Nisu pronađene knjižnice';

  @override
  String get library => 'Biblioteka';

  @override
  String get displaySettings => 'Postavke zaslona';

  @override
  String get allGenres => 'Svi žanrovi';

  @override
  String get noGenresFound => 'Nema pronađenih žanrova';

  @override
  String failedToLoadFolderError(String error) {
    return 'Učitavanje mape nije uspjelo: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ova mapa je prazna';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
    );
    return '$_temp0';
  }

  @override
  String get failedToLoadFavorites => 'Učitavanje favorita nije uspjelo';

  @override
  String get retry => 'Pokušaj ponovo';

  @override
  String get noFavoritesYet => 'Još nema favorita';

  @override
  String get favorites => 'Favoriti';

  @override
  String totalCountItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
    );
    return '$_temp0';
  }

  @override
  String get continuing => 'Nastavljajući';

  @override
  String get ended => 'Završeno';

  @override
  String get sortAndFilter => 'Poredaj i filtriraj';

  @override
  String get sortBy => 'Poredaj po';

  @override
  String get display => 'Prikaz';

  @override
  String get small => 'Mali';

  @override
  String get medium => 'srednje';

  @override
  String get large => 'velika';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — žanrovi';
  }

  @override
  String get views => 'Pogledi';

  @override
  String get albums => 'Albumi';

  @override
  String get albumArtists => 'Izvođači albuma';

  @override
  String get artists => 'Izvođači';

  @override
  String get bookmarks => 'Knjižne oznake';

  @override
  String get noSavedBookmarks => 'Još nema spremljenih oznaka za ovaj naslov.';

  @override
  String get openBook => 'Otvorena knjiga';

  @override
  String get chapter => 'Poglavlje';

  @override
  String get page => 'Stranica';

  @override
  String get bookmark => 'Knjižna oznaka';

  @override
  String get justNow => 'Upravo sada';

  @override
  String minutesAgo(int count) {
    return 'prije $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'prije $count h';
  }

  @override
  String daysAgo(int count) {
    return 'prije $count d';
  }

  @override
  String get discoverySubjects => 'Predmeti otkrića';

  @override
  String get pickDiscoverySubjects =>
      'Odaberite koji će se feedovi tema prikazati u Discoveru.';

  @override
  String get apply => 'Primijeni';

  @override
  String get openLink => 'Otvori vezu';

  @override
  String get scanWithYourPhone => 'Skenirajte svojim telefonom';

  @override
  String get audiobookGenres => 'Žanrovi audio knjiga';

  @override
  String get pickAudiobookGenres =>
      'Odaberite žanrove za prikaz u Discoveru audioknjiga.';

  @override
  String get discoverAudiobooks => 'Otkrijte audio knjige';

  @override
  String get librivoxDescription =>
      'Popularni naslovi javne domene iz LibriVox.';

  @override
  String titlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naslova',
      few: '$count naslova',
      one: '$count naslov',
    );
    return '$_temp0';
  }

  @override
  String get scrollLeft => 'Pomaknite se lijevo';

  @override
  String get scrollRight => 'Pomaknite se desno';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Trenutačno nije moguće učitati ovaj žanr.';

  @override
  String get continueReading => 'Nastavite čitati';

  @override
  String get savedHighlights => 'Spremljene istaknute stavke';

  @override
  String get continueListening => 'Nastavite sa slušanjem';

  @override
  String get listen => 'Slušati';

  @override
  String get resume => 'Nastavi';

  @override
  String get failedToLoadLibrary => 'Učitavanje biblioteke nije uspjelo';

  @override
  String get popularNow => 'Popularno sada';

  @override
  String get savedForLater => 'Sačuvano za kasnije';

  @override
  String get topListens => 'Najbolja slušanja';

  @override
  String get unreadDiscoveries => 'Nepročitana otkrića';

  @override
  String get pickUpAgain => 'Javi se ponovno';

  @override
  String get bookHighlightsDescription =>
      'Vaše knjige s istaknutim točkama, favoritima ili napretkom čitanja.';

  @override
  String get handPickedFromLibrary => 'Ručno odabrano iz vaše knjižnice.';

  @override
  String get handPickedFromListeningQueue =>
      'Ručno odabrano iz vašeg reda slušanja.';

  @override
  String get booksWithHighlights =>
      'Knjige s istaknutim točkama, favoritima ili napretkom čitanja.';

  @override
  String get jumpBackNarration =>
      'Vratite se u naraciju bez traženja svog mjesta.';

  @override
  String get unreadBooksReady =>
      'Nepročitane knjige spremne za sljedeći mirni sat.';

  @override
  String get quickAccessFavorites =>
      'Brzi pristup knjigama kojima se stalno vraćate.';

  @override
  String get searchAudiobooks => 'Pretraživanje audioknjiga';

  @override
  String get searchYourLibrary => 'Pretražite svoju knjižnicu';

  @override
  String get pickUpStory => 'Nastavite priču tamo gdje ste stali';

  @override
  String get savedPlacesChapters =>
      'Vaša spremljena mjesta i nedovršena poglavlja';

  @override
  String authorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autora',
      few: '$count autora',
      one: '$count autor',
    );
    return '$_temp0';
  }

  @override
  String genresCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count žanrova',
      few: '$count žanra',
      one: '$count žanr',
    );
    return '$_temp0';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% dovršeno';
  }

  @override
  String get readyWhenYouAre => 'Spreman kad i ti';

  @override
  String get details => 'pojedinosti';

  @override
  String get listeningRoom => 'Slušaonica';

  @override
  String get bookmarksAndProgress => 'Oznake i napredak';

  @override
  String titlesArrangedForBrowsing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count naslova raspoređeno za pregledavanje s naglaskom na čitanju.',
      few:
          '$count naslova raspoređena za pregledavanje s naglaskom na čitanju.',
      one: '$count naslov raspoređen za pregledavanje s naglaskom na čitanju.',
    );
    return '$_temp0';
  }

  @override
  String get titles => 'Naslovi';

  @override
  String get allTitles => 'Svi naslovi';

  @override
  String get authors => 'Autori';

  @override
  String get browseByAuthor => 'Pregledaj po autoru';

  @override
  String get browseByGenre => 'Pregledaj po žanru';

  @override
  String get discover => 'Otkriti';

  @override
  String get trendingTitlesOpenLibrary =>
      'Naslovi u trendu po predmetu iz Open Library.';

  @override
  String get noBookmarkedItems => 'Još nema označenih stavki';

  @override
  String get nothingMatchesSection =>
      'Još ništa ne odgovara ovom odjeljku. Pokušajte s drugom karticom ili se vratite nakon završetka sinkronizacije knjižnice.';

  @override
  String noLabelFound(String label) {
    return 'Nema rezultata za $label';
  }

  @override
  String get folder => 'Mapa';

  @override
  String get filters => 'Filteri';

  @override
  String get readingStatus => 'Status čitanja';

  @override
  String get playedStatus => 'Igrano stanje';

  @override
  String get readStatus => 'čitati';

  @override
  String get watched => 'Gledano';

  @override
  String get unwatched => 'Negledano';

  @override
  String get seriesStatus => 'Status serije';

  @override
  String get allLibraries => 'Sve knjižnice';

  @override
  String get books => 'knjige';

  @override
  String get latestBooks => 'Najnovije knjige';

  @override
  String get latestAudiobooks => 'Najnovije audioknjige';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knjiga',
      few: '$count knjige',
      one: '$count knjiga',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Knjiga';

  @override
  String get bookFormatAudiobook => 'Audioknjiga';

  @override
  String bookPercentRead(int percent) {
    return '$percent% pročitano';
  }

  @override
  String bookTimeLeft(String time) {
    return 'još $time';
  }

  @override
  String get bookHeroRead => 'Čitaj';

  @override
  String get bookHeroListen => 'Slušaj';

  @override
  String get author => 'Autor';

  @override
  String get unknownAuthor => 'Nepoznati autor';

  @override
  String get uncategorized => 'Nekategorizirano';

  @override
  String get overview => 'Pregled';

  @override
  String get noLibrivoxDescription => 'LibriVox još nema opisa za ovaj naslov.';

  @override
  String get readers => 'Čitatelji';

  @override
  String get openLinks => 'Otvori veze';

  @override
  String get librivoxPage => 'LibriVox Stranica';

  @override
  String get internetArchive => 'Internetska arhiva';

  @override
  String get rssFeed => 'RSS feed';

  @override
  String get downloadZip => 'Preuzmite Zip';

  @override
  String sectionCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odjeljaka',
      few: '$count odjeljka',
      one: '$count odjeljak',
    );
    return '$_temp0';
  }

  @override
  String get noOpenLibraryOverview =>
      'Za ovaj naslov još nema dostupnog pregleda iz Open Library.';

  @override
  String get subjects => 'Predmeti';

  @override
  String get all => 'Sve';

  @override
  String booksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count knjiga',
      few: '$count knjige',
      one: '$count knjiga',
    );
    return '$_temp0';
  }

  @override
  String get couldNotLoadSubject => 'Trenutačno ne mogu učitati ovu temu.';

  @override
  String get audiobookDetails => 'Pojedinosti o audioknjigi';

  @override
  String authorsCountTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autora',
      few: '$count autora',
      one: '$count autor',
    );
    return '$_temp0';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audioknjiga',
      few: '$count audioknjige',
      one: '$count audioknjiga',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Popis pjesama';

  @override
  String get itemListPlaceholder => 'Ovdje će se pojaviti popis stavki';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Izbriši';

  @override
  String get save => 'Spremi';

  @override
  String get moreLikeThis => 'Više poput ovoga';

  @override
  String get castAndCrew => 'Glumci i ekipa';

  @override
  String get collection => 'Kolekcija';

  @override
  String get episodes => 'Epizode';

  @override
  String get seasons => 'Sezone';

  @override
  String get chapters => 'poglavlja';

  @override
  String get features => 'Značajke';

  @override
  String get movies => 'Filmovi';

  @override
  String get musicVideos => 'Glazbeni spotovi';

  @override
  String get series => 'Serije';

  @override
  String get other => 'ostalo';

  @override
  String get discography => 'Diskografija';

  @override
  String get similarArtists => 'Slični umjetnici';

  @override
  String get tableOfContents => 'Sadržaj';

  @override
  String get tracklist => 'Popis pjesama';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Biografija';

  @override
  String get authorDetails => 'Podaci o autoru';

  @override
  String get noOverviewAvailable =>
      'Još nema dostupnog pregleda za ovaj naslov.';

  @override
  String get noBiographyAvailable => 'Nema dostupne biografije ovog autora.';

  @override
  String get noBooksFound => 'Nema pronađenih knjiga za ovog autora.';

  @override
  String get unableToLoadAuthorDetails =>
      'Trenutačno nije moguće učitati podatke o autoru.';

  @override
  String firstPublished(int year) {
    return 'Prvi put objavljeno $year.';
  }

  @override
  String published(int year) {
    return 'Objavljeno $year.';
  }

  @override
  String get publicationDateUnknown => 'Datum objave nepoznat';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sezona',
      few: '$count sezone',
      one: '$count sezona',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Završava u $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Stavke';

  @override
  String get extras => 'Dodaci';

  @override
  String get behindTheScenes => 'Iza scene';

  @override
  String get deletedScenes => 'Izbrisane scene';

  @override
  String get featurettes => 'Kratki prilozi';

  @override
  String get interviews => 'Intervjui';

  @override
  String get scenes => 'Scene';

  @override
  String get shorts => 'Kratki filmovi';

  @override
  String timeRemaining(String time) {
    return 'još $time';
  }

  @override
  String endsIn(String time) {
    return 'Završava za $time';
  }

  @override
  String get view => 'Pogled';

  @override
  String get resumeReading => 'Nastavite s čitanjem';

  @override
  String get read => 'čitati';

  @override
  String resumeFrom(String position) {
    return 'Nastavi od $position';
  }

  @override
  String get startOver => 'Počni ispočetka';

  @override
  String get restart => 'Ponovno pokretanje';

  @override
  String get readOffline => 'Čitajte izvan mreže';

  @override
  String get playOffline => 'Igrajte izvan mreže';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'titlovi';

  @override
  String get version => 'Verzija';

  @override
  String get cast => 'Prenesi';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Najava';

  @override
  String get finished => 'Gotovo';

  @override
  String get unread => 'Nepročitano';

  @override
  String get favorited => 'Omiljeno';

  @override
  String get favorite => 'omiljena';

  @override
  String get playlist => 'Popis pjesama';

  @override
  String get downloaded => 'Preuzeto';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Preuzmi sve';

  @override
  String get download => 'preuzimanje';

  @override
  String get deleteDownloaded => 'Izbriši preuzeto';

  @override
  String get goToSeries => 'Idite na Serije';

  @override
  String get editMetadata => 'Uredi metapodatke';

  @override
  String get less => 'Manje';

  @override
  String get more => 'Više';

  @override
  String get deleteItem => 'Izbriši stavku';

  @override
  String get deletePlaylist => 'Izbriši popis za reprodukciju';

  @override
  String get deletePlaylistMessage =>
      'Izbrisati ovaj popis za reprodukciju s poslužitelja?';

  @override
  String get deleteItemMessage => 'Izbrisati ovu stavku s poslužitelja?';

  @override
  String get failedToDeletePlaylist =>
      'Brisanje popisa za reprodukciju nije uspjelo';

  @override
  String get failedToDeleteItem => 'Brisanje stavke nije uspjelo';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Preimenuj popis pjesama';

  @override
  String get playlistName => 'Naziv popisa za reprodukciju';

  @override
  String get deleteDownloadedAlbum => 'Izbriši preuzeti album';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Izbrisati preuzete pjesme za „$title”?';
  }

  @override
  String get downloadedTracksDeleted => 'Preuzete pjesme izbrisane';

  @override
  String get downloadedTracksDeleteFailed =>
      'Neke preuzete pjesme nije bilo moguće izbrisati';

  @override
  String get noTracksLoaded => 'Nisu učitane staze';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Nema učitanih stavki: $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Preuzimanje: $title ($count stavki)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Jeste li sigurni da želite izbrisati „$name” s poslužitelja? Ova se radnja ne može poništiti.';
  }

  @override
  String get itemDeleted => 'Stavka izbrisana';

  @override
  String get noPlayableTrailerFound => 'Nije pronađena najava za reprodukciju.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Nepodržani format knjige: .$extension';
  }

  @override
  String get audioTrack => 'Audio zapis';

  @override
  String get subtitleTrack => 'Zapis titlova';

  @override
  String get none => 'Ništa';

  @override
  String get downloadSubtitlesLabel => 'Preuzmi titlove...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Pretražujte pomoću dodatka OpenSubtitles';

  @override
  String get downloadSubtitles => 'Preuzmite titlove';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Odabrani podnaslov je nevažeći.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Titl preuzet i odabran: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Podnaslov je preuzet. Može proći neko vrijeme da se pojavi dok Jellyfin ne osvježi stavku.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Nisu pronađeni mrežni titlovi za $language.';
  }

  @override
  String get selectVersion => 'Odaberite verziju';

  @override
  String versionNumber(int number) {
    return 'Verzija $number';
  }

  @override
  String get downloadAllQuality => 'Preuzmite sve — kvaliteta';

  @override
  String get downloadQuality => 'Kvaliteta preuzimanja';

  @override
  String get originalFileNoReencoding =>
      'Izvorna datoteka, bez ponovnog kodiranja';

  @override
  String get originalFilesNoReencoding =>
      'Izvorne datoteke, bez ponovnog kodiranja';

  @override
  String get noEpisodesLoaded => 'Nema učitanih epizoda';

  @override
  String downloadingItem(String name, String quality) {
    return 'Preuzimanje: $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Brisanje preuzetih datoteka';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Izbrisati lokalne datoteke za $typeLabel?\n\nTime ćete osloboditi prostor za pohranu. Možete ih ponovno preuzeti kasnije.';
  }

  @override
  String get downloadedFilesDeleted => 'Preuzete datoteke izbrisane';

  @override
  String get failedToDeleteFiles => 'Brisanje datoteka nije uspjelo';

  @override
  String get deleteFiles => 'Brisanje datoteka';

  @override
  String get director => 'DIREKTOR';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'REDATELJI';

  @override
  String get writer => 'SCENARIST';

  @override
  String get writers => 'SCENARISTI';

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count više';
  }

  @override
  String totalEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizoda',
      few: '$count epizode',
      one: '$count epizoda',
    );
    return '$_temp0';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Epizoda $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Poglavlje $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pjesama',
      few: '$count pjesme',
      one: '$count pjesma',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poglavlja',
      few: '$count poglavlja',
      one: '$count poglavlje',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Rođenje: $date';
  }

  @override
  String died(String date) {
    return 'Smrt: $date';
  }

  @override
  String age(int age) {
    return 'Dob: $age';
  }

  @override
  String get showLess => 'Prikaži manje';

  @override
  String get readMore => 'Pročitajte više';

  @override
  String get shuffle => 'Nasumično';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Nasumično pusti svu glazbu';

  @override
  String get carSignInPrompt => 'Prijavite se u Moon TV na telefonu';

  @override
  String get carServerUnreachable => 'Poslužitelj nije dostupan';

  @override
  String downloadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preuzimanja',
      few: '$count preuzimanja',
      one: '$count preuzimanje',
    );
    return '$_temp0';
  }

  @override
  String get perfectMatch => 'Savršen spoj';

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
    return '$count kan.';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Radnja „$action” za mrežne titlove zahtijeva Jellyfin dopuštenje za upravljanje titlovima za ovog korisnika.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Radnja „$action” za titlove nije uspjela: ovaj videozapis nije pronađen.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Radnja „$action” za mrežne titlove nije uspjela: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Radnja „$action” za titlove trenutačno nije uspjela. Pokušajte ponovno za trenutak.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Radnja „$action” za mrežne titlove nije uspjela.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'sve preuzete epizode za „$name”';
  }

  @override
  String get deleteSeasonFiles => 'sve preuzete epizode u ovoj sezoni';

  @override
  String get stillWatching => 'Još uvijek gledate?';

  @override
  String get unableToLoadTrailerStream => 'Nije moguće učitati stream najave.';

  @override
  String get trailerTimedOut => 'Najava je istekla tijekom učitavanja.';

  @override
  String get playbackFailedForTrailer =>
      'Reprodukcija ove najave nije uspjela.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Emitiranje nije dostupno tijekom izvanmrežne reprodukcije.';

  @override
  String castActionFailed(String label, String error) {
    return 'Radnja „$label” nije uspjela: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Postavljanje glasnoće za Cast nije uspjelo: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Kontrole – $label';
  }

  @override
  String get deviceVolume => 'Glasnoća uređaja';

  @override
  String get unavailable => 'Nedostupan';

  @override
  String get syncPosition => 'Položaj sinkronizacije';

  @override
  String stopCast(String label) {
    return 'Zaustavi $label';
  }

  @override
  String get queueIsEmpty => 'Red čekanja je prazan';

  @override
  String trackNumber(int number) {
    return 'Pjesma $number';
  }

  @override
  String get remotePlayback => 'Udaljena reprodukcija';

  @override
  String get castingToGoogleCast => 'Emitiranje na Google Cast';

  @override
  String get castingViaAirPlay => 'Emitiranje putem AirPlay';

  @override
  String get castingViaDlna => 'Emitiranje putem DLNA';

  @override
  String secondsCount(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundi',
      few: '$seconds sekunde',
      one: '$seconds sekunda',
    );
    return '$_temp0';
  }

  @override
  String get longPressToUnlock => 'Dugo pritisnite za otključavanje';

  @override
  String get off => 'Isključeno';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automatski';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Nadjačavanje brzine prijenosa';

  @override
  String get audioDelay => 'Kašnjenje zvuka';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Odgoda titla';

  @override
  String get reset => 'Resetiraj';

  @override
  String get playbackInformation => 'Informacije o reprodukciji';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Reprodukcija';

  @override
  String get playMethod => 'Metoda igranja';

  @override
  String get directPlay => 'Izravna igra';

  @override
  String get transcoding => 'Transkodiranje';

  @override
  String get transcodeReasons => 'Razlozi transkodiranja';

  @override
  String get player => 'Player';

  @override
  String get container => 'Kontejner';

  @override
  String get bitrate => 'Brzina prijenosa';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Rezolucija';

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
  String get codec => 'kodek';

  @override
  String get videoBitrate => 'Brzina prijenosa videozapisa';

  @override
  String get track => 'Zapis';

  @override
  String get channels => 'Kanali';

  @override
  String get audioBitrate => 'Brzina prijenosa zvuka';

  @override
  String get sampleRate => 'Brzina uzorkovanja';

  @override
  String get format => 'Format';

  @override
  String get type => 'Tip';

  @override
  String get external => 'Vanjski';

  @override
  String get embedded => 'Ugrađen';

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
    return 'Greška $protocol sesije';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Učitavanje podataka o knjizi nije uspjelo: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB renderiranje u aplikaciji još nije dostupno na ovoj platformi.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ovaj format (.$extension) još se ne može prikazati u aplikaciji.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Ugrađeno iscrtavanje dokumenata nije dostupno na ovoj platformi.';

  @override
  String get couldNotOpenExternalViewer =>
      'Nije moguće otvoriti vanjski preglednik.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Otvaranje čitača u aplikaciji nije uspjelo: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Oznaka je već spremljena na $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Oznaka dodana: $label';
  }

  @override
  String get noBookmarksYet =>
      'Još nema oznaka.\nDodirnite ikonu oznake dok čitate da biste spremili svoju poziciju.';

  @override
  String get noTableOfContentsAvailable => 'Nema dostupnog sadržaja';

  @override
  String pageLabel(int number) {
    return 'Stranica $number';
  }

  @override
  String get position => 'Položaj';

  @override
  String get bookReader => 'Čitač knjiga';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% pročitano';
  }

  @override
  String get updating => 'Ažuriranje...';

  @override
  String get markUnread => 'Označi kao nepročitano';

  @override
  String get markAsRead => 'Označi kao pročitano';

  @override
  String get reloadReader => 'Ponovno učitaj čitač';

  @override
  String get noPagesFound => 'Nema pronađenih stranica.';

  @override
  String get failedToDecodePageImage =>
      'Dekodiranje slike stranice nije uspjelo.';

  @override
  String resetZoom(String zoom) {
    return 'Poništi zumiranje (${zoom}x)';
  }

  @override
  String get singlePage => 'Jedna stranica';

  @override
  String get twoPageSpread => 'Spread na dvije stranice';

  @override
  String get addBookmark => 'Dodaj oznaku';

  @override
  String get bookmarksEllipsis => 'Oznake...';

  @override
  String get markedAsRead => 'Označeno kao pročitano';

  @override
  String get markedAsUnread => 'Označeno kao nepročitano';

  @override
  String failedToUpdateReadState(String error) {
    return 'Ažuriranje statusa čitanja nije uspjelo: $error';
  }

  @override
  String get themeSystem => 'Tema: Sustav';

  @override
  String get themeLight => 'Tema: Svjetlo';

  @override
  String get themeDark => 'Tema: tamno';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Invertiraj boje (fiksni izgled)';

  @override
  String get invertColorsPdf => 'Invertiraj boje (PDF)';

  @override
  String get preparingInAppReader => 'Priprema čitača unutar aplikacije...';

  @override
  String get pdfDataNotAvailable => 'PDF podaci nisu dostupni.';

  @override
  String get readerFallbackModeActive => 'Aktivan rezervni način čitača';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Ova platforma ne može pokrenuti ugrađeni mehanizam za dokumente za $extension datoteke.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Upotrijebite Reload Reader nakon prebacivanja na podržanu ciljnu platformu (Android, iOS, macOS).';

  @override
  String get openExternally => 'Otvoreno izvana';

  @override
  String get noEpubChaptersFound => 'Nema pronađenih EPUB poglavlja.';

  @override
  String get readerNotReady => 'Čitatelj nije spreman.';

  @override
  String get seriesRecordings => 'Snimke serije';

  @override
  String get now => 'Sada';

  @override
  String get sports => 'Sportski';

  @override
  String get news => 'Vijesti';

  @override
  String get kids => 'djeca';

  @override
  String get premiere => 'Premijera';

  @override
  String get guideTimeline => 'Vremenska crta vodiča';

  @override
  String failedToLoadGuide(String error) {
    return 'Učitavanje TV vodiča nije uspjelo: $error';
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
  String get noChannelsFound => 'Nema pronađenih kanala';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'ŽIVJETI';

  @override
  String guideNextProgram(String time, String title) {
    return 'Sljedeće: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'još $minutes min';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'još $hours h';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'još $hours h $minutes min';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Uklonjeno s omiljenih kanala';

  @override
  String get addedToFavoriteChannels => 'Dodano omiljenim kanalima';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Ažuriranje omiljenog kanala nije uspjelo';

  @override
  String get unfavoriteChannel => 'Neomiljeni kanal';

  @override
  String get favoriteChannel => 'Omiljeni kanal';

  @override
  String get record => 'Snimi';

  @override
  String get cancelRecordingAction => 'Otkaži snimanje';

  @override
  String get programSetToRecord => 'Emisija je zakazana za snimanje';

  @override
  String get recordingCancelled => 'Snimanje je otkazano';

  @override
  String get unableToCreateRecording => 'Nije moguće stvoriti snimku';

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
  String get watch => 'Gledaj';

  @override
  String get close => 'Zatvori';

  @override
  String failedToPlayChannel(String name) {
    return 'Reprodukcija kanala $name nije uspjela';
  }

  @override
  String get failedToLoadRecordings => 'Učitavanje snimaka nije uspjelo';

  @override
  String get scheduledInNext24Hours => 'Zakazano za sljedeća 24 sata';

  @override
  String get recentRecordings => 'Nedavne snimke';

  @override
  String get tvSeries => 'TV serija';

  @override
  String get failedToLoadSchedule => 'Učitavanje rasporeda nije uspjelo';

  @override
  String get noScheduledRecordings => 'Nema zakazanih snimanja';

  @override
  String get cancelRecording => 'Otkazati snimanje?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Otkazati zakazano snimanje emisije „$name”?';
  }

  @override
  String get no => 'Ne';

  @override
  String get yesCancel => 'Da, odustani';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Otkazivanje snimanja nije uspjelo';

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
      'Učitavanje snimaka serije nije uspjelo';

  @override
  String get noSeriesRecordings => 'Nema snimanja serije';

  @override
  String get cancelSeriesRecording => 'Otkaži snimanje serije';

  @override
  String get cancelSeriesRecordingQuestion => 'Otkazati snimanje serije?';

  @override
  String stopRecordingName(String name) {
    return 'Zaustaviti snimanje serije „$name”?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Otkazivanje snimanja serije nije uspjelo';

  @override
  String get searchThisLibrary => 'Pretraži ovu knjižnicu...';

  @override
  String get searchEllipsis => 'Pretraživanje...';

  @override
  String noResultsForQuery(String query) {
    return 'Nema rezultata za „$query”';
  }

  @override
  String searchFailedError(String error) {
    return 'Pretraživanje nije uspjelo: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Vrsta računa za „Otkriti”';

  @override
  String get jellyfinAccount => 'Račun poslužitelja';

  @override
  String get localAccount => 'Lokalno';

  @override
  String get savedMedia => 'Spremljeni mediji';

  @override
  String get tvShows => 'TV emisije';

  @override
  String get music => 'Glazba';

  @override
  String get musicAlbums => 'Glazbeni albumi';

  @override
  String get noMediaInFilter => 'Nema medija u ovom filtru';

  @override
  String get noDownloadedMediaYet => 'Još nema preuzetih medija';

  @override
  String get browseLibrary => 'Pregledajte biblioteku';

  @override
  String get deleteDownload => 'Izbriši preuzimanje';

  @override
  String removeItemAndFiles(String name) {
    return 'Ukloniti „$name” i pripadajuće datoteke?';
  }

  @override
  String tracksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pjesama',
      few: '$count pjesme',
      one: '$count pjesma',
    );
    return '$_temp0';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Reproduciraj album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Učitavanje albuma nije uspjelo: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Nema preuzetih pjesama za $name.';
  }

  @override
  String get season => 'Sezona';

  @override
  String get errorLoadingEpisodes => 'Pogreška pri učitavanju epizoda';

  @override
  String get noDownloadedEpisodes => 'Nema preuzetih epizoda';

  @override
  String get deleteEpisode => 'Izbriši epizodu';

  @override
  String removeName(String name) {
    return 'Ukloniti „$name”?';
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
    return 'Epizoda $number';
  }

  @override
  String get seriesNotFound => 'Serija nije pronađena';

  @override
  String get errorLoadingSeries => 'Pogreška pri učitavanju serije';

  @override
  String get downloadedEpisodes => 'Preuzete epizode';

  @override
  String seasonNumber(int number) {
    return 'Sezona $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Posebne ponude';

  @override
  String get deleteSeason => 'Izbriši sezonu';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Izbrisati sve preuzete epizode u $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count epizoda',
      few: '$count epizode',
      one: '$count epizoda',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Upravljanje pohranom';

  @override
  String get storageBreakdown => 'Raspad pohrane';

  @override
  String get downloadedItems => 'Preuzete stavke';

  @override
  String get deleteAllDownloads => 'Izbriši sva preuzimanja';

  @override
  String get deleteAllDownloadsWarning =>
      'Ovo će ukloniti sve preuzete medijske datoteke i ne može se poništiti.';

  @override
  String get deleteAll => 'Obriši sve';

  @override
  String get deleteSelected => 'Izbriši odabrano';

  @override
  String deleteSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izbrisati $count preuzetih stavki?',
      few: 'Izbrisati $count preuzete stavke?',
      one: 'Izbrisati $count preuzetu stavku?',
    );
    return '$_temp0';
  }

  @override
  String get musicAndAudiobooks => 'Glazba i audio knjige';

  @override
  String get images => 'Slike';

  @override
  String get database => 'Baza podataka';

  @override
  String ofStorageLimit(String limit) {
    return 'od ograničenja $limit';
  }

  @override
  String get settings => 'postavke';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autentifikacija';

  @override
  String get autoLoginServerManagement =>
      'Automatska prijava, upravljanje poslužiteljem';

  @override
  String get pinCode => 'PIN kod';

  @override
  String get setUpPinCodeProtection => 'Postavite zaštitu PIN kodom';

  @override
  String get parentalControls => 'Roditeljski nadzor';

  @override
  String get contentRatingRestrictions => 'Ograničenja ocjenjivanja sadržaja';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, rezolucija, ponašanje';

  @override
  String get languageSizeAppearance => 'Jezik, veličina, izgled';

  @override
  String get qualityStorage => 'Kvaliteta, skladištenje';

  @override
  String get serverSyncAndPluginStatus =>
      'Sinkronizacija poslužitelja i status dodatka';

  @override
  String get mediaRequestIntegration => 'Integracija medijskih zahtjeva';

  @override
  String get switchServer => 'Promjena poslužitelja';

  @override
  String get signOut => 'Odjavi se';

  @override
  String get versionLicenses => 'Verzija, licence';

  @override
  String get account => 'Račun';

  @override
  String get signInAndSecurity => 'Prijava i sigurnost';

  @override
  String get administration => 'administracija';

  @override
  String get serverSettingsUsersLibraries =>
      'Postavke poslužitelja, korisnici, biblioteke';

  @override
  String get customization => 'Prilagodba';

  @override
  String get themeAndLayout => 'Tema i izgled';

  @override
  String get videoAndSubtitles => 'Video i titlovi';

  @override
  String get integrations => 'Integracije';

  @override
  String get pluginAndRequests => 'Dodatak i zahtjevi';

  @override
  String get customizeAccountPlaybackInterface =>
      'Prilagodite račun, reprodukciju i ponašanje sučelja';

  @override
  String optionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opcija',
      few: '$count opcije',
      one: '$count opcija',
    );
    return '$_temp0';
  }

  @override
  String get themeAndAppearance => 'Tema i izgled';

  @override
  String get focusBorderColor => 'Boja obruba fokusa';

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
  String get watchedIndicators => 'Gledani indikatori';

  @override
  String get always => 'Uvijek';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Sakrij negledano';

  @override
  String get episodesOnly => 'Samo epizode';

  @override
  String get never => 'Nikada';

  @override
  String get focusExpansionAnimation => 'Animacija proširenja fokusa';

  @override
  String get desktopUiScale => 'Mjerilo korisničkog sučelja stolnog računala';

  @override
  String get scaleFocusedCards =>
      'Skalirajte fokusirane ili lebdeće kartice i pločice';

  @override
  String get backgroundBackdrops => 'Pozadinske pozadine';

  @override
  String get showBackdropImages => 'Prikaži slike pozadine iza sadržaja';

  @override
  String get seriesThumbnails => 'Sličice serije';

  @override
  String get seriesThumbnailsDescription =>
      'Samo epizode: koristite sliku serije koja odgovara vrsti slike svakog retka';

  @override
  String get homeRowInfoOverlay => 'Prekrivanje informacija o početnom redu';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Prikaži naslov i metapodatke prilikom pregledavanja početnih redaka';

  @override
  String get clockDisplay => 'Prikaz sata';

  @override
  String get inMenus => 'U izbornicima';

  @override
  String get inVideo => 'U videu';

  @override
  String get seasonalEffects => 'Sezonski učinci';

  @override
  String get seasonalEffectsDescription => 'Vizualni efekti i sezonski ukrasi';

  @override
  String get snow => 'Snijeg';

  @override
  String get fireworks => 'Vatromet';

  @override
  String get confetti => 'Konfete';

  @override
  String get fallingLeaves => 'Padajuće lišće';

  @override
  String get themeMusic => 'Tematska glazba';

  @override
  String get playThemeMusicOnDetailPages =>
      'Pustite tematsku glazbu na stranicama s detaljima';

  @override
  String get themeMusicVolume => 'Glasnoća tematske glazbe';

  @override
  String get themeMusicSettingsSubtitle =>
      'Stranice s detaljima, redovi na početnom zaslonu i glasnoća';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Glazbena tema na Home Rows';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Igrajte dok pregledavate početni zaslon';

  @override
  String get loopThemeMusic => 'Ponavljaj tematsku glazbu';

  @override
  String get loopThemeMusicSubtitle =>
      'Ponavljaj pjesmu umjesto jednokratne reprodukcije';

  @override
  String get detailsBackgroundBlur => 'Zamućenje pozadine detalja';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Pregledavanje zamućenja pozadine';

  @override
  String get maxStreamingBitrate => 'Maksimalna brzina prijenosa';

  @override
  String get maxResolution => 'Maksimalna razlučivost';

  @override
  String get playerZoomMode => 'Način zumiranja igrača';

  @override
  String get settingsScrollWheelAction => 'Kotačić miša';

  @override
  String get settingsScrollWheelActionDescription =>
      'Odaberite što radi pomicanje kotačića miša preko videa tijekom reprodukcije.';

  @override
  String get scrollWheelActionOff => 'Isključeno';

  @override
  String get scrollWheelActionSeek => 'Premotavanje (naprijed / natrag)';

  @override
  String get scrollWheelActionVolume => 'Glasnoća';

  @override
  String get playerTooltipVolume => 'Glasnoća';

  @override
  String get fit => 'Fit';

  @override
  String get autoCrop => 'Automatsko obrezivanje';

  @override
  String get stretch => 'Istegnite se';

  @override
  String get refreshRateSwitching => 'Promjena brzine osvježavanja';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Skala na TV-u';

  @override
  String get scaleOnDevice => 'Mjerilo na uređaju';

  @override
  String get trickPlay => 'Igra trikova';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Prikaži sličice pregleda prilikom traženja';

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
  String get showDescriptionOnPause => 'Prikaži opis na pauzi';

  @override
  String get dimVideoShowOverview =>
      'Zatamnite video i prikažite tekst pregleda dok je pauziran';

  @override
  String get osdLockButton => 'Gumb za zaključavanje OSD-a';

  @override
  String get osdLockButtonDescription =>
      'Prikaži gumb za zaključavanje koji blokira unos dodirom dok se ne pritisne dugo';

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
  String get audioBehavior => 'Ponašanje zvuka';

  @override
  String get directStream => 'Izravni tok';

  @override
  String get downmixToStereo => 'Smanjivanje u stereo';

  @override
  String get defaultAudioLanguage => 'Zadani audio jezik';

  @override
  String get fallbackAudioLanguage => 'Rezervni jezik zvuka';

  @override
  String get preferDefaultAudioTrack => 'Preferiraj zadani audiozapis';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Preferiraj izvorni audiozapis umjesto lokalizirane sinkronizacije.';

  @override
  String get preferAudioDescription => 'Preferiraj zapise s audiodeskripcijom';

  @override
  String get preferAudioDescriptionDescription =>
      'Preferiraj zapise s audiodeskripcijom umjesto uobičajenih zapisa.';

  @override
  String get transcodingAudio => 'Transkodiranje (zvuk)';

  @override
  String get directStreamRemux => 'Izravni stream (remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transkodiranje (brzina prijenosa ili razlučivost)';

  @override
  String get transcodingVideoAndAudio => 'Transkodiranje (video i zvuk)';

  @override
  String get transcodingVideo => 'Transkodiranje (video)';

  @override
  String get autoServerDefault => 'Automatski (zadano za poslužitelj)';

  @override
  String get english => 'engleski';

  @override
  String get spanish => 'španjolski';

  @override
  String get french => 'francuski';

  @override
  String get german => 'njemački';

  @override
  String get italian => 'talijanski';

  @override
  String get portuguese => 'portugalski';

  @override
  String get japanese => 'japanski';

  @override
  String get korean => 'korejski';

  @override
  String get chinese => 'kineski';

  @override
  String get russian => 'ruski';

  @override
  String get arabic => 'arapski';

  @override
  String get hindi => 'hindski';

  @override
  String get dutch => 'nizozemski';

  @override
  String get swedish => 'švedski';

  @override
  String get norwegian => 'norveški';

  @override
  String get danish => 'danski';

  @override
  String get finnish => 'finski';

  @override
  String get polish => 'Polirati';

  @override
  String get ac3Passthrough => 'AC3 prolaz';

  @override
  String get dtsPassthrough => 'DTS prolaz';

  @override
  String get trueHdSupport => 'Podrška za TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream DTS audio samo na AVR; zahtijeva podršku prijemnika i DTS izvorni trag';

  @override
  String get settingsAudioFallbackCodec => 'Rezervni audiokodek';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Odaberite ciljni format za transkodiranje višekanalnog zvuka kada se izvorni stream ne može izravno reproducirati ni proslijediti.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automatsko otkrivanje\n(preporučeno)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(zadano)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(samo stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(učinkovit)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(bez gubitaka)';

  @override
  String get settingsMaxAudioChannels => 'Najveći broj audiokanala';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Postavite najveći broj kanala vaše audiokonfiguracije. Zvuk s više kanala bit će smiješan na manje kanala ili pretvoren kako bi odgovarao.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automatsko otkrivanje\n(zadano hardverom)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 kvadrofonija';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (napredno)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough kodeka';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Omogućite samo formate koje podržava vaš AVR ili HDMI uređaj.';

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
  String get settingsDetectedAudioCapabilities => 'Otkrivene audiomogućnosti';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Snimka mogućnosti tijekom izvođenja još nije dostupna.';

  @override
  String get settingsAudioRouteLabel => 'Ruta';

  @override
  String get settingsAudioDecodeLabel => 'Dekodiranje';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'HD audioruta';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Zvučnik';

  @override
  String get settingsAudioRouteHeadphones => 'Slušalice';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Dijagnostika';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Video razina';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Video raspon';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Kodek titlova';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Dopušteni audiokodeci';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS audiokodeci';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 audiokodeci';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif passthrough';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Aktivna audioruta';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Podrška rute za HD zvuk';

  @override
  String get nightMode => 'Noćni način rada';

  @override
  String get compressDynamicRange => 'Sažimanje dinamičkog raspona';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Napredno mpv';

  @override
  String get enableCustomMpvConf => 'Omogući prilagođeni mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Prije početka reprodukcije primijenite korisnički naveden mpv.conf';

  @override
  String get unsafeAdvancedMpvOptions => 'Nesigurne napredne mpv opcije';

  @override
  String get unsafeMpvOptionsDescription =>
      'Dopusti širi skup opcija mpv. Može prekinuti reprodukciju.';

  @override
  String get hardwareDecoding => 'Hardversko dekodiranje';

  @override
  String get hardwareDecodingSubtitle =>
      'Može poboljšati performanse, ali može uzrokovati probleme s reprodukcijom na nekim uređajima.';

  @override
  String get nextUpAndQueuing => 'Sljedeće i čekanje';

  @override
  String get nextUpDisplay => 'Sljedeći zaslon';

  @override
  String get extended => 'Prošireno';

  @override
  String get minimal => 'Minimalno';

  @override
  String get nextUpTimeout => 'Sljedeće Istek';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Red čekanja medija';

  @override
  String get autoQueueNextEpisodes =>
      'Automatsko stavljanje sljedećih epizoda u red čekanja';

  @override
  String get stillWatchingPrompt => 'Još uvijek gledam upit';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Nakon $episodes epizoda / $hours h';
  }

  @override
  String get resumeAndSkip => 'Nastavi i preskoči';

  @override
  String get resumeRewind => 'Nastavi premotavanje unatrag';

  @override
  String get unpauseRewind => 'Poništavanje pauze premotavanje unatrag';

  @override
  String get fiveSeconds => '5 sekundi';

  @override
  String get tenSeconds => '10 sekundi';

  @override
  String get fifteenSeconds => '15 sekundi';

  @override
  String get thirtySeconds => '30 sekundi';

  @override
  String get skipBackLength => 'Duljina premotavanja unatrag';

  @override
  String get skipForwardLength => 'Duljina preskakanja unaprijed';

  @override
  String get customMpvConfPath => 'Prilagođeni mpv.conf put';

  @override
  String get notSetMpvConf =>
      'Nije postavljeno. Moon TV će pokušati sa zadanim mpv.conf u mapama app/data.';

  @override
  String get selectMpvConf => 'Odaberite mpv.conf';

  @override
  String get pathToMpvConf => '/putanja/do/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Postavke stila (veličina, boja, pomak) primjenjuju se na tekstualne titlove (SRT, VTT, TTML). ASS/SSA titlovi koriste vlastiti ugrađeni stil osim ako je \"ASS/SSA Direct Play\" isključen. Bitmap titlovi (PGS, DVB, VobSub) ne mogu se mijenjati.';

  @override
  String get defaultSubtitleLanguage => 'Zadani jezik titlova';

  @override
  String get defaultToNoSubtitles => 'Zadano je Bez titlova';

  @override
  String get turnOffSubtitlesByDefault =>
      'Isključite titlove prema zadanim postavkama';

  @override
  String get subtitleSize => 'Veličina podnaslova';

  @override
  String get textFillColor => 'Boja ispune teksta';

  @override
  String get backgroundColor => 'Boja pozadine';

  @override
  String get textStrokeColor => 'Boja poteza teksta';

  @override
  String get subtitleCustomization => 'Prilagodba titlova';

  @override
  String get subtitleCustomizationDescription =>
      'Prilagodite izgled podnaslova';

  @override
  String get subtitleMode => 'Način titlova';

  @override
  String get subtitleModeFlagged => 'Označeni';

  @override
  String get subtitleModeAlways => 'Uvijek';

  @override
  String get subtitleModeForeign => 'Strani jezik';

  @override
  String get subtitleModeForced => 'Prisilni';

  @override
  String get subtitleModeFlaggedDescription =>
      'Reproducira zapise koji su u metapodacima medijske datoteke označeni kao „default” ili „forced”.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Automatski učitava i prikazuje titlove svaki put kad video započne.';

  @override
  String get subtitleModeForeignDescription =>
      'Automatski uključuje titlove ako je zadani audiozapis na stranom jeziku.';

  @override
  String get subtitleModeForcedDescription =>
      'Učitava samo titlove izričito označene oznakom „forced” u metapodacima.';

  @override
  String get subtitleModeNoneDescription =>
      'Potpuno onemogućuje automatsko učitavanje titlova.';

  @override
  String get fallbackSubtitleLanguage => 'Rezervni jezik titlova';

  @override
  String get subtitleStream => 'Stream titlova';

  @override
  String get subtitlePreviewText => 'Brza smeđa lisica preskače lijenog psa';

  @override
  String get verticalOffset => 'Vertikalni pomak';

  @override
  String get pgsDirectPlay => 'PGS izravna igra';

  @override
  String get directPlayPgsSubtitles => 'Izravna reprodukcija PGS titlova';

  @override
  String get assSsaDirectPlay => 'ASS/SSA izravna igra';

  @override
  String get directPlayAssSsaSubtitles =>
      'Izravna reprodukcija ASS/SSA titlova';

  @override
  String get white => 'Bijela';

  @override
  String get black => 'Crna';

  @override
  String get yellow => 'Žuta boja';

  @override
  String get green => 'zelena';

  @override
  String get cyan => 'cijan';

  @override
  String get red => 'crvena';

  @override
  String get transparent => 'Transparentan';

  @override
  String get semiTransparentBlack => 'Poluprozirna crna';

  @override
  String get global => 'Globalno';

  @override
  String get desktop => 'Radna površina';

  @override
  String get mobile => 'Mobilni';

  @override
  String get tv => 'televizor';

  @override
  String loadedProfileSettings(String profile) {
    return 'Učitane su postavke profila $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Učitavanje postavki profila $profile nije uspjelo.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Lokalne postavke sinkronizirane su s profilom $profile.';
  }

  @override
  String get customizationProfile => 'Profil prilagodbe';

  @override
  String get customizationProfileDescription =>
      'Odaberite profil za učitavanje, uređivanje i sinkronizaciju. Globalno se primjenjuje posvuda osim ako ga profil uređaja ne poništi. Zelena točka označava vaš trenutni profil uređaja.';

  @override
  String get loadProfile => 'Učitaj profil';

  @override
  String get syncing => 'Sinkronizacija...';

  @override
  String get syncToProfile => 'Sinkronizacija s profilom';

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
  String get profileSyncHidden => 'Sinkronizacija profila skrivena';

  @override
  String get enablePluginSyncDescription =>
      'Omogućite sinkronizaciju dodatka poslužitelja u postavkama dodatka da biste ovdje prikazali kontrole profila.';

  @override
  String get quality => 'Kvaliteta';

  @override
  String get defaultDownloadQuality => 'Zadana kvaliteta preuzimanja';

  @override
  String get network => 'Mreža';

  @override
  String get wifiOnlyDownloads => 'Preuzimanja samo za WiFi';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Prikaži preuzimanja na poslužitelju';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Dopustite administratoru poslužitelja da na nadzornoj ploči vidi vaša transkodirana preuzimanja';

  @override
  String get onlyDownloadOnWifi => 'Preuzimajte samo kada ste povezani na WiFi';

  @override
  String get storage => 'Skladištenje';

  @override
  String get storageUsed => 'Korištena pohrana';

  @override
  String get manage => 'Upravljati';

  @override
  String get calculating => 'Izračunavanje...';

  @override
  String get downloadLocation => 'Lokacija preuzimanja';

  @override
  String get defaultLabel => 'Zadano';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Spremi u mapu Preuzimanja';

  @override
  String get downloadsVisibleToOtherApps =>
      'Preuzimanja/MoonTV, vidljivo drugim aplikacijama';

  @override
  String get dangerZone => 'Opasna zona';

  @override
  String get clearAllDownloads => 'Obriši sva preuzimanja';

  @override
  String get original => 'Izvornik';

  @override
  String get changeDownloadLocation => 'Promjena lokacije preuzimanja';

  @override
  String get changeDownloadLocationDescription =>
      'Nova preuzimanja bit će spremljena u odabranu mapu. Postojeća preuzimanja ostat će na svojoj trenutnoj lokaciji i njima se može upravljati u postavkama pohrane.';

  @override
  String get confirm => 'Potvrdi';

  @override
  String get cannotWriteToFolder =>
      'Nije moguće pisati u odabranu mapu. Odaberite drugu lokaciju ili dajte dozvole za pohranu.';

  @override
  String get saveToDownloadsFolderQuestion => 'Spremiti u mapu Preuzimanja?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Preuzeti mediji bit će spremljeni u Preuzimanja/MoonTV na vašem uređaju. Ove će datoteke biti vidljive drugim aplikacijama poput vaše galerije ili glazbenog playera.\n\nPostojeća preuzimanja ostat će na svojoj trenutnoj lokaciji.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Omogućiti';

  @override
  String get clearAllDownloadsWarning =>
      'Ovo će izbrisati sve preuzete medije i ne može se poništiti.';

  @override
  String get clearAll => 'Obriši sve';

  @override
  String get navigationStyle => 'Stil navigacije';

  @override
  String get topBar => 'Gornja traka';

  @override
  String get leftSidebar => 'Lijeva bočna traka';

  @override
  String get showShuffleButton => 'Prikaži gumb za nasumičnu reprodukciju';

  @override
  String get showGenresButton => 'Prikaži gumb Žanrovi';

  @override
  String get showFavoritesButton => 'Prikaži gumb Favoriti';

  @override
  String get showLibrariesInToolbar => 'Prikaži biblioteke na alatnoj traci';

  @override
  String get navbarAlwaysExpanded =>
      'Uvijek proširi natpise navigacijske trake';

  @override
  String get showSeerrButton => 'Prikaži gumb „Otkriti”';

  @override
  String get navbarOpacity => 'Neprozirnost navigacijske trake';

  @override
  String get navbarColor => 'Boja navigacijske trake';

  @override
  String get gray => 'Sivo';

  @override
  String get darkBlue => 'Tamnoplava';

  @override
  String get purple => 'Ljubičasta';

  @override
  String get teal => 'Tirkizna';

  @override
  String get navy => 'Mornarica';

  @override
  String get charcoal => 'Drveni ugljen';

  @override
  String get brown => 'Smeđa';

  @override
  String get darkRed => 'Tamno crvena';

  @override
  String get darkGreen => 'Tamno zelena';

  @override
  String get slate => 'Škriljevac';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Prikaz knjižnice';

  @override
  String get posterSize => 'Veličina postera';

  @override
  String get extraLarge => 'Iznimno velik';

  @override
  String get imageType => 'Vrsta slike';

  @override
  String get posterLabel => 'Plakat';

  @override
  String get thumbnailLabel => 'Sličica';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings => 'Nadjačaj postavke po knjižnici';

  @override
  String get applyImageTypeToAllLibraries =>
      'Primijeni vrstu slike na sve biblioteke';

  @override
  String get multiServerLibraries => 'Knjižnice s više poslužitelja';

  @override
  String get showLibrariesFromAllServers =>
      'Prikaži biblioteke sa svih povezanih poslužitelja';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Omogući prikaz mape';

  @override
  String get showFolderBrowsingOption => 'Prikaži opciju pregledavanja mape';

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
  String get groupItemsIntoCollections => 'Grupiraj stavke u kolekcije';

  @override
  String get hideCollectionAssociatedItems =>
      'Sakrij stavke biblioteke povezane s kolekcijom pri pregledavanju biblioteka';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Obavijest o grupiranju biblioteke';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Da biste koristili ovu postavku, provjerite jesu li postavke biblioteke „Grupiraj filmove u kolekcije” i/ili „Grupiraj serije u kolekcije” omogućene u postavkama prikaza vaše biblioteke na poslužitelju.';

  @override
  String get libraryVisibility => 'Vidljivost knjižnice';

  @override
  String get libraryVisibilityDescription =>
      'Promjena vidljivosti početne stranice po knjižnici. Ponovno pokrenite Moon TV kako bi promjene stupile na snagu.';

  @override
  String get showInNavigation => 'Prikaži u navigaciji';

  @override
  String get showInLatestMedia => 'Prikaži u najnovijim medijima';

  @override
  String get sourceLibraries => 'Knjižnice izvora';

  @override
  String get unknown => 'Nepoznato';

  @override
  String get sourceCollections => 'Zbirke izvora';

  @override
  String get excludedGenres => 'Isključeni žanrovi';

  @override
  String get selectAll => 'Odaberite sve';

  @override
  String itemsSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odabrano',
      few: '$count odabrane',
      one: '$count odabrana',
    );
    return '$_temp0';
  }

  @override
  String get mediaBar => 'Medijska traka';

  @override
  String get mediaSources => 'Medijski izvori';

  @override
  String get behavior => 'Ponašanje';

  @override
  String get seconds => 'sekundi';

  @override
  String get localPreviews => 'Lokalni pregledi';

  @override
  String get localPreviewsDescription =>
      'Konfigurirajte najavu, medije i audio preglede.';

  @override
  String get mediaBarMode => 'Stil medijske trake';

  @override
  String get mediaBarModeDescription =>
      'Odaberite između različitih stilova medijske trake ili isključite medijsku traku';

  @override
  String get mediaBarModeMoonfin => 'Klasični';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Isključeno';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Omogući medijsku traku';

  @override
  String get showFeaturedContentSlideshow =>
      'Prikaži slajdove istaknutog sadržaja na početnoj stranici';

  @override
  String get contentType => 'Vrsta sadržaja';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Filmovi i TV emisije';

  @override
  String get moviesOnly => 'Samo filmovi';

  @override
  String get tvShowsOnly => 'Samo TV emisije';

  @override
  String get itemCount => 'Broj stavki';

  @override
  String get noneSelected => 'Ništa odabrano';

  @override
  String get noneExcluded => 'Ništa nije isključeno';

  @override
  String get autoAdvance => 'Automatski unaprijed';

  @override
  String get autoAdvanceSlides => 'Automatski prijeđi na sljedeći slajd';

  @override
  String get autoAdvanceInterval => 'Automatski interval unaprijed';

  @override
  String get trailerPreview => 'Pregled najave';

  @override
  String get autoPlayTrailers =>
      'Automatski reproduciraj najave na medijskoj traci nakon 3 sekunde';

  @override
  String get trailerAudio => 'Zvuk najava';

  @override
  String get enableTrailerAudio => 'Omogući zvuk za najave u medijskoj traci';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Pregled epizode';

  @override
  String get mediaPreview => 'Pregled medija';

  @override
  String get episodePreviewDescription =>
      'Reproducirajte umetnuti pregled od 30 sekundi na fokusiranim karticama, karticama koje lebde ili su dugo pritisnute';

  @override
  String get mediaPreviewDescription =>
      'Reproducirajte umetnuti pregled od 30 sekundi na fokusiranim karticama, karticama koje lebde ili su dugo pritisnute';

  @override
  String get previewAudio => 'Audio pregled';

  @override
  String get enablePreviewAudio => 'Omogući zvuk za najavu i preglede epizoda';

  @override
  String get latestMedia => 'Najnoviji mediji';

  @override
  String get recentlyReleased => 'Nedavno objavljeno';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Moji mediji';

  @override
  String get myMediaSmall => 'Moji mediji (mali)';

  @override
  String get continueWatching => 'Nastavite s gledanjem';

  @override
  String get resumeAudio => 'Nastavi zvuk';

  @override
  String get resumeBooks => 'Životopis Knjige';

  @override
  String get activeRecordings => 'Aktivne snimke';

  @override
  String get nextUp => 'Sljedeći';

  @override
  String get playlists => 'Popisi pjesama';

  @override
  String get liveTV => 'TV uživo';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Početna Odjeljci';

  @override
  String get resetToDefaults => 'Vrati na zadane postavke';

  @override
  String get homeRowPosterSize => 'Veličina plakata u kućnom redu';

  @override
  String get perRowImageTypeSelection => 'Odabir vrste slike po redu';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurirajte vrstu slike za svaki omogućeni početni red';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Spoji Nastavi gledati i Sljedeće';

  @override
  String get combineBothRows =>
      'Kombinirajte oba reda u jedan početni odjeljak';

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
  String get fullScreenRows => 'Prošireni redovi početnog zaslona';

  @override
  String get fullScreenRowsDescription => 'Ograniči na 1 red po zaslonu';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Vrsta slike po redu';

  @override
  String get perRowSettings => 'Postavke po retku';

  @override
  String get autoLogin => 'Automatska prijava';

  @override
  String get lastUser => 'Zadnji korisnik';

  @override
  String get currentUser => 'Trenutni korisnik';

  @override
  String get alwaysAuthenticate => 'Uvijek provjeri autentičnost';

  @override
  String get requirePasswordWithToken =>
      'Zahtijeva lozinku čak i s pohranjenim tokenom';

  @override
  String get confirmExit => 'Potvrdite Izlaz';

  @override
  String get showConfirmationBeforeExiting => 'Prikaži potvrdu prije izlaska';

  @override
  String get blockContentWithRatings =>
      'Blokiraj sadržaj sa sljedećim ocjenama:';

  @override
  String get noContentRatingsFound =>
      'Na ovom poslužitelju još nisu pronađene ocjene sadržaja.';

  @override
  String get couldNotLoadServerRatings =>
      'Nije moguće učitati ocjene poslužitelja. Prikazuju se samo spremljene ocjene.';

  @override
  String get couldNotRefreshRatings =>
      'Nije moguće osvježiti ocjene s poslužitelja. Prikaz spremljenih ocjena.';

  @override
  String get enablePinCode => 'Omogući PIN kod';

  @override
  String get requirePinToAccess => 'Zahtijevaj PIN za pristup svom računu';

  @override
  String get changePin => 'Promjena PIN-a';

  @override
  String get setNewPinCode => 'Postavite novi PIN kod';

  @override
  String get removePin => 'Ukloni PIN';

  @override
  String get removePinProtection => 'Uklonite zaštitu PIN kodom';

  @override
  String get screensaver => 'Čuvar zaslona';

  @override
  String get inAppScreensaver => 'Čuvar zaslona unutar aplikacije';

  @override
  String get enableBuiltInScreensaver => 'Omogućite ugrađeni čuvar zaslona';

  @override
  String get mode => 'Način';

  @override
  String get libraryArt => 'Knjižnica čl';

  @override
  String get logo => 'Logotip';

  @override
  String get clock => 'Sat';

  @override
  String get timeout => 'Istek vremena';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Razina zatamnjenja';

  @override
  String get maxAgeRating => 'Maksimalna dobna ocjena';

  @override
  String get any => 'Bilo koje';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Zahtijeva dobnu ocjenu';

  @override
  String get onlyShowRatedContent => 'Prikaži samo ocijenjeni sadržaj';

  @override
  String get showClock => 'Prikaži sat';

  @override
  String get displayClockDuringScreensaver =>
      'Prikaz sata tijekom čuvara zaslona';

  @override
  String get clockModeStatic => 'Statični';

  @override
  String get clockModeBouncing => 'Odbijajući';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Kritičari)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (publika)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakritičan';

  @override
  String get metacriticUser => 'Metacritic (korisnik)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Ocjena zajednice';

  @override
  String get ratings => 'Ocjene';

  @override
  String get additionalRatings => 'Dodatne ocjene';

  @override
  String get showMdbListAndTmdbRatings => 'Prikaži MDBList i TMDB ocjene';

  @override
  String get ratingLabels => 'Oznake ocjena';

  @override
  String get showLabelsNextToIcons => 'Prikaži oznake pored ikona ocjenjivanja';

  @override
  String get ratingBadges => 'Oznake ocjena';

  @override
  String get showDecorativeBadges => 'Prikaži ukrasne značke iza ocjena';

  @override
  String get episodeRatings => 'Ocjene epizoda';

  @override
  String get showRatingsOnEpisodes => 'Prikaži ocjene pojedinačnih epizoda';

  @override
  String get ratingSources => 'Izvori ocjena';

  @override
  String get ratingSourcesDescription =>
      'Omogućite i promijenite redoslijed izvora ocjenjivanja prikazanih u cijeloj aplikaciji';

  @override
  String get pluginLabel => 'Moonbase dodatak';

  @override
  String get pluginDetected => 'Dodatak otkriven';

  @override
  String get pluginNotDetected => 'Dodatak nije otkriven';

  @override
  String get pluginDetectedDescription =>
      'Otkriven je dodatak poslužitelja. Sinkronizacija se automatski uključuje prvi put kada se dodatak pronađe.';

  @override
  String get pluginNotDetectedDescription =>
      'Dodatak poslužitelja trenutno nije otkriven. Lokalne postavke i dalje koriste svoje spremljene vrijednosti ili ugrađene zadane postavke.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVerzija: $version';
  }

  @override
  String get availableServices => 'Dostupne usluge';

  @override
  String get serverPluginSync => 'Sinkronizacija dodataka poslužitelja';

  @override
  String get syncSettingsWithPlugin =>
      'Sinkronizirajte postavke s dodatkom poslužitelja';

  @override
  String get whatSyncControls => 'Koje kontrole sinkronizacije';

  @override
  String get syncControlsDescription =>
      'Sinkronizacija samo kontrolira hoće li se postavke podržane dodatkom gurnuti na poslužitelj i povući s njega. Radnje odabira profila i sinkronizacije profila nalaze se u postavkama prilagodbe kada je omogućena sinkronizacija dodataka.';

  @override
  String get recentRequests => 'Nedavni zahtjevi';

  @override
  String get recentlyAdded => 'Nedavno dodano';

  @override
  String get trending => 'U trendu';

  @override
  String get popularMovies => 'Popularni filmovi';

  @override
  String get movieGenres => 'Filmski žanrovi';

  @override
  String get upcomingMovies => 'Nadolazeći filmovi';

  @override
  String get studios => 'Studiji';

  @override
  String get popularSeries => 'Popularna serija';

  @override
  String get seriesGenres => 'Žanrovi serije';

  @override
  String get upcomingSeries => 'Nadolazeće serije';

  @override
  String get networks => 'mreže';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Otkriti';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Vrati retke na zadane vrijednosti';

  @override
  String get enableSeerr => 'Omogući „Otkriti”';

  @override
  String get showSeerrInNavigation =>
      'Prikaži „Otkriti” u navigaciji (treba postaviti na poslužitelju)';

  @override
  String get seerrUnavailable =>
      'Nije dostupno jer je odjeljak „Otkriti” isključen na poslužitelju.';

  @override
  String get nsfwFilter => 'NSFW filter';

  @override
  String get hideAdultContent => 'Sakrij sadržaj za odrasle u rezultatima';

  @override
  String get seerrNotificationsSection => 'Obavijesti';

  @override
  String get seerrNotifyNewRequestsTitle => 'Obavijesti o novim zahtjevima';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Obavijesti me kad netko pošalje zahtjev';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Ažuriranja zahtjeva';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Odobreno, odbijeno i dodano u vašu biblioteku';

  @override
  String get seerrNotifyIssuesTitle => 'Ažuriranja problema';

  @override
  String get seerrNotifyIssuesSubtitle => 'Novi problemi, odgovori i rješenja';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Prijavljeni ste kao: $username';
  }

  @override
  String get discoverRows => 'Stranica „Otkriti”';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Odaberite retke koji se prikazuju na stranici „Otkriti”. Povucite za promjenu redoslijeda. Vaš redoslijed prati vas i na drugim uređajima.';

  @override
  String get discoverRowsDescription =>
      'Odaberite retke koji se prikazuju na stranici „Otkriti”. Povucite za promjenu redoslijeda.';

  @override
  String get enabled => 'Omogućeno';

  @override
  String get hidden => 'Skriven';

  @override
  String get aboutTitle => 'Oko';

  @override
  String versionValue(String version) {
    return 'Verzija $version';
  }

  @override
  String get openSourceLicenses => 'Licence otvorenog koda';

  @override
  String get sourceCode => 'Izvorni kod';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Provjerite sada ažuriranja';

  @override
  String get checksLatestDesktopRelease =>
      'Provjerava najnovije izdanje za stolna računala za ovu platformu';

  @override
  String get youAreUpToDate => 'U toku ste.';

  @override
  String get couldNotCheckForUpdates =>
      'Trenutno ne mogu provjeriti ima li ažuriranja.';

  @override
  String get noCompatibleUpdate =>
      'Za ovu platformu nije pronađen kompatibilan paket ažuriranja.';

  @override
  String get updateChecksNotSupported =>
      'Provjere ažuriranja nisu podržane na ovoj platformi.';

  @override
  String get updateNotificationsDisabled =>
      'Obavijesti o ažuriranju su onemogućene.';

  @override
  String get pleaseWaitBeforeChecking => 'Pričekajte prije ponovne provjere.';

  @override
  String get latestUpdateAlreadyShown =>
      'Najnovije ažuriranje već je prikazano.';

  @override
  String get updateAvailable => 'Ažuriranje dostupno.';

  @override
  String updateAvailableVersion(String version) {
    return 'Dostupno ažuriranje: v$version';
  }

  @override
  String get updateNotifications => 'Obavijesti o ažuriranju';

  @override
  String get showWhenUpdatesAvailable => 'Prikaži kada su dostupna ažuriranja';

  @override
  String updateAvailableTitle(String version) {
    return 'Dostupna verzija v$version';
  }

  @override
  String get readReleaseNotes => 'Pročitajte napomene o izdanju';

  @override
  String get downloadingUpdate => 'Preuzimanje ažuriranja...';

  @override
  String get updateDownloadFailed =>
      'Preuzimanje ažuriranja nije uspjelo. Molimo pokušajte ponovo.';

  @override
  String get openReleasesPage => 'Otvori stranicu s izdanjima';

  @override
  String get navigation => 'Navigacija';

  @override
  String get watchedIndicatorsBackdrops => 'Gledani indikatori, kulise';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Boja fokusa, indikatori praćenja, pozadine';

  @override
  String get navbarStyleToolbarAppearance =>
      'Stil navigacijske trake, gumbi alatne trake, izgled';

  @override
  String get reorderToggleHomeRows =>
      'Promjena redoslijeda i prebacivanje početnih redaka';

  @override
  String get featuredContentAppearance => 'Istaknuti sadržaj, izgled';

  @override
  String get posterSizeImageTypeFolderView =>
      'Veličina postera, vrsta slike, prikaz mape';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB i izvori ocjena';

  @override
  String get storageLimit => 'Ograničenje pohrane';

  @override
  String get noLimit => 'Bez ograničenja';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Ograničenje predmemorije slika';

  @override
  String get clearImageCache => 'Očisti predmemoriju slika';

  @override
  String get imageCacheCleared => 'Predmemorija slika je očišćena';

  @override
  String get clear => 'Očisti';

  @override
  String get browse => 'Pregledaj';

  @override
  String get seerr => 'Otkriti';

  @override
  String get noResults => 'Nema rezultata';

  @override
  String get seerrAvailableStatus => 'na raspolaganju';

  @override
  String get seerrRequestedStatus => 'Zatraženo';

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
    return 'Preuzimanje · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Uvoz';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      few: '$count stavke',
      one: '$count stavka',
    );
    return '$_temp0';
  }

  @override
  String get seerrSettings => 'Postavke za „Otkriti”';

  @override
  String get requestMore => 'Zatražite više';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Zahtjev';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Otkaži zahtjev';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Igrajte u Moon TV';

  @override
  String requestedByName(String name) {
    return 'Zatražio/la: $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Odobriti';

  @override
  String get declineAction => 'Pad';

  @override
  String get similar => 'Sličan';

  @override
  String get recommendations => 'Preporuke';

  @override
  String cancelRequestForTitle(String title) {
    return 'Otkazati zahtjev za „$title”?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Otkazati $count zahtjeva za „$title”?',
      few: 'Otkazati $count zahtjeva za „$title”?',
      one: 'Otkazati $count zahtjev za „$title”?',
    );
    return '$_temp0';
  }

  @override
  String get keep => 'Zadržati';

  @override
  String get itemNotFoundInLibrary =>
      'Stavka nije pronađena u vašoj biblioteci Moon TV';

  @override
  String get errorSearchingLibrary => 'Pogreška pri pretraživanju knjižnice';

  @override
  String budgetAmount(String amount) {
    return 'Proračun: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Prihod: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Zatraži $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Pošalji zahtjev';

  @override
  String get allSeasons => 'Sva godišnja doba';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Napredne opcije';

  @override
  String get noServiceServersConfigured =>
      'Nema konfiguriranih poslužitelja usluga';

  @override
  String get server => 'poslužitelj';

  @override
  String get qualityProfile => 'Profil kvalitete';

  @override
  String get rootFolder => 'Korijenska mapa';

  @override
  String get showMore => 'Prikaži više';

  @override
  String get appearances => 'Filmografija';

  @override
  String get crewSection => 'Posada';

  @override
  String ageValue(int age) {
    return 'dob $age';
  }

  @override
  String get noRequests => 'Nema zahtjeva';

  @override
  String get pendingStatus => 'Na čekanju';

  @override
  String get declinedStatus => 'Odbijeno';

  @override
  String get partiallyAvailable => 'Djelomično dostupno';

  @override
  String get downloadingStatus => 'Preuzimanje';

  @override
  String get approvedStatus => 'Odobreno';

  @override
  String get notRequestedStatus => 'Nije traženo';

  @override
  String get blocklistedStatus => 'Na popisu blokiranih';

  @override
  String get deletedStatus => 'Izbrisano';

  @override
  String get failedStatus => 'Neuspješno';

  @override
  String get processingStatus => 'U obradi';

  @override
  String modifiedByName(String name) {
    return 'Izmijenio/la: $name';
  }

  @override
  String get completedStatus => 'Dovršeno';

  @override
  String get requestErrorDuplicate => 'Ovaj je naslov već zatražen';

  @override
  String get requestErrorQuota => 'Dosegnuto je ograničenje zahtjeva';

  @override
  String get requestErrorBlocklisted => 'Ovaj je naslov na popisu blokiranih';

  @override
  String get requestErrorNoSeasons => 'Nema više sezona koje se mogu zatražiti';

  @override
  String get requestErrorPermission =>
      'Nemate dopuštenje za slanje ovog zahtjeva';

  @override
  String get seerrRequestsTitle => 'Zahtjevi';

  @override
  String get seerrIssuesTitle => 'Problemi';

  @override
  String get sortNewest => 'Najnovije';

  @override
  String get sortLastModified => 'Zadnje izmijenjeno';

  @override
  String get noIssues => 'Nema problema';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Preostalo $remaining od $limit zahtjeva za filmove';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Preostalo $remaining od $limit zahtjeva za sezone';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Dio kolekcije $name';
  }

  @override
  String get viewCollection => 'Prikaži kolekciju';

  @override
  String get requestCollection => 'Zatraži kolekciju';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total filmova · $available dostupno';
  }

  @override
  String requestMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zatraži $count filmova',
      few: 'Zatraži $count filma',
      one: 'Zatraži $count film',
    );
    return '$_temp0';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Slanje zahtjeva $current od $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zatraženo $count filmova',
      few: 'Zatražena $count filma',
      one: 'Zatražen $count film',
    );
    return '$_temp0';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Zatraženo $ok od $total filmova';
  }

  @override
  String get collectionAllRequested =>
      'Svi su filmovi već dostupni ili zatraženi';

  @override
  String get reportIssue => 'Prijavi problem';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Zvuk';

  @override
  String get whatsWrong => 'Što nije u redu?';

  @override
  String get allEpisodes => 'Sve epizode';

  @override
  String get episode => 'Epizoda';

  @override
  String get openStatus => 'Otvoreno';

  @override
  String get resolvedStatus => 'Riješeno';

  @override
  String get resolveAction => 'Riješi';

  @override
  String get reopenAction => 'Ponovno otvori';

  @override
  String reportedByName(String name) {
    return 'Prijavio/la: $name';
  }

  @override
  String commentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komentara',
      few: '$count komentara',
      one: '$count komentar',
    );
    return '$_temp0';
  }

  @override
  String get addComment => 'Dodajte komentar';

  @override
  String get deleteIssueConfirm => 'Izbrisati ovaj problem?';

  @override
  String get submitReport => 'Pošalji prijavu';

  @override
  String get tmdbScore => 'TMDB rezultat';

  @override
  String get releaseDateLabel => 'Datum izlaska';

  @override
  String get firstAirDateLabel => 'Prvi datum emitiranja';

  @override
  String get revenueLabel => 'Prihod';

  @override
  String get runtimeLabel => 'Trajanje';

  @override
  String get budgetLabel => 'Proračun';

  @override
  String get originalLanguageLabel => 'Izvorni jezik';

  @override
  String get seasonsLabel => 'Sezone';

  @override
  String get episodesLabel => 'Epizode';

  @override
  String get access => 'Pristup';

  @override
  String get add => 'Dodaj';

  @override
  String get address => 'Adresa';

  @override
  String get analytics => 'Analitika';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Sadržaj';

  @override
  String get copy => 'Kopirati';

  @override
  String get create => 'Stvoriti';

  @override
  String get disable => 'Onemogući';

  @override
  String get done => 'Gotovo';

  @override
  String get edit => 'Uredi';

  @override
  String get encoding => 'Kodiranje';

  @override
  String get error => 'Greška';

  @override
  String get forward => 'Naprijed';

  @override
  String get general => 'Općenito';

  @override
  String get go => 'Ići';

  @override
  String get install => 'Instalirati';

  @override
  String get installed => 'instalirano';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Ime';

  @override
  String get networking => 'umrežavanje';

  @override
  String get next => 'Dalje';

  @override
  String get path => 'Put';

  @override
  String get paused => 'Pauzirano';

  @override
  String get permissions => 'Dozvole';

  @override
  String get play => 'Reproduciraj';

  @override
  String get pause => 'Pauza';

  @override
  String get processing => 'Obrada';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Davatelj';

  @override
  String get refresh => 'Osvježiti';

  @override
  String get remote => 'Udaljeno';

  @override
  String get rename => 'Preimenovati';

  @override
  String get revoke => 'Opozvati';

  @override
  String get role => 'Uloga';

  @override
  String get root => 'Korijen';

  @override
  String get run => 'Trčanje';

  @override
  String get search => 'Pretraži';

  @override
  String get select => 'Odaberite';

  @override
  String get send => 'Poslati';

  @override
  String get sessions => 'Sjednice';

  @override
  String get set => 'Set';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Zaustavi';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Vrijeme';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Deinstaliraj';

  @override
  String get up => 'Gore';

  @override
  String get update => 'Ažurirati';

  @override
  String get upload => 'Prijenos';

  @override
  String get unmute => 'Uključi zvuk';

  @override
  String get mute => 'Isključi zvuk';

  @override
  String get branding => 'Brendiranje';

  @override
  String get adminDrawerDashboard => 'Nadzorna ploča';

  @override
  String get adminDrawerAnalytics => 'Analitika';

  @override
  String get adminDrawerSettings => 'postavke';

  @override
  String get adminDrawerBranding => 'Brendiranje';

  @override
  String get adminDrawerUsers => 'Korisnici';

  @override
  String get adminDrawerLibraries => 'Biblioteke';

  @override
  String get adminDrawerDisplay => 'Prikaz';

  @override
  String get adminDrawerMetadata => 'Metapodaci';

  @override
  String get adminDrawerNfo => 'NFO postavke';

  @override
  String get adminDrawerTranscoding => 'Transkodiranje';

  @override
  String get adminDrawerResume => 'Nastavi';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Uređaji';

  @override
  String get adminDrawerActivity => 'Aktivnost';

  @override
  String get adminDrawerNetworking => 'umrežavanje';

  @override
  String get adminDrawerApiKeys => 'API ključevi';

  @override
  String get adminDrawerBackups => 'Sigurnosne kopije';

  @override
  String get adminDrawerLogs => 'Dnevnici';

  @override
  String get adminDrawerScheduledTasks => 'Planirani zadaci';

  @override
  String get adminDrawerPlugins => 'Dodaci';

  @override
  String get adminDrawerRepositories => 'Spremišta';

  @override
  String get adminDrawerLiveTv => 'TV uživo';

  @override
  String get adminExitTooltip => 'Izlaz iz administratora';

  @override
  String get adminDashboardLoadFailed =>
      'Učitavanje nadzorne ploče nije uspjelo';

  @override
  String get adminMediaOverview => 'Pregled medija';

  @override
  String get adminMediaTotalsError =>
      'Nije moguće učitati ukupne medije poslužitelja.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Brzo čitanje o tome koliko sadržaja ima na ovom poslužitelju.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Dostupna ažuriranja dodataka: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Dodaci koji zahtijevaju ponovno pokretanje: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Neuspjeli zakazani zadaci: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Nedavna upozorenja/greške: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribucija medija';

  @override
  String get analyticsVideoCodecs => 'Video kodeci';

  @override
  String get analyticsAudioCodecs => 'Audio kodeci';

  @override
  String get analyticsContainers => 'Kontejneri';

  @override
  String get analyticsTopGenres => 'Najbolji žanrovi';

  @override
  String get analyticsReleaseYears => 'Godine izdanja';

  @override
  String get analyticsContentRatings => 'Ocjene sadržaja';

  @override
  String get analyticsRuntimeBuckets => 'Kante za vrijeme izvođenja';

  @override
  String get analyticsFileFormats => 'Formati datoteka';

  @override
  String get analyticsNoData => 'Nema dostupnih podataka.';

  @override
  String get adminServerInfo => 'Informacije o poslužitelju';

  @override
  String get adminRestartPending => 'Ponovno pokretanje na čekanju';

  @override
  String get adminServerPaths => 'Putovi poslužitelja';

  @override
  String get adminServerActions => 'Akcije poslužitelja';

  @override
  String get adminRestartServer => 'Ponovno pokrenite poslužitelj';

  @override
  String get adminShutdownServer => 'Isključi poslužitelj';

  @override
  String get adminScanLibraries => 'Skenirajte knjižnice';

  @override
  String get adminLibraryScanStarted => 'Počelo je skeniranje knjižnice';

  @override
  String errorGeneric(String error) {
    return 'Greška: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Ponovno pokretanje poslužitelja u tijeku';

  @override
  String get adminServerRebootMessage =>
      'Ponovno pokretanje poslužitelja u tijeku, ponovno pokrenite Moon TV';

  @override
  String get adminActiveSessions => 'Aktivne sesije';

  @override
  String get adminSessionsLoadFailed => 'Učitavanje sesija nije uspjelo';

  @override
  String get adminNoActiveSessions => 'Nema aktivnih sesija';

  @override
  String get adminRecentActivity => 'Nedavna aktivnost';

  @override
  String get adminNoRecentActivity => 'Nema nedavnih aktivnosti';

  @override
  String adminCommandFailed(String error) {
    return 'Naredba nije uspjela: $error';
  }

  @override
  String get adminSendMessage => 'Pošalji poruku';

  @override
  String get adminMessageTextHint => 'Tekst poruke';

  @override
  String get adminSetVolume => 'Postavite glasnoću';

  @override
  String get sessionPrev => 'Pret';

  @override
  String get sessionRewind => 'Premotati';

  @override
  String get sessionForward => 'Naprijed';

  @override
  String get sessionNext => 'Sljedeće';

  @override
  String get sessionVolumeDown => 'svezak –';

  @override
  String get sessionVolumeUp => 'Gl. +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Sada svira';

  @override
  String get volume => 'Glasnoća';

  @override
  String get actions => 'Radnje';

  @override
  String get videoCodec => 'Video kodek';

  @override
  String get audioCodec => 'Audio kodek';

  @override
  String get hwAccel => 'HW ubrzanje';

  @override
  String get completion => 'Završetak';

  @override
  String get direct => 'Izravno';

  @override
  String get adminDisconnect => 'Prekini vezu';

  @override
  String get failedToLoad => 'Učitavanje nije uspjelo';

  @override
  String get adminClearDates => 'Jasni datumi';

  @override
  String get adminActivitySeverityAll => 'Sve razine ozbiljnosti';

  @override
  String get adminActivityDateRange => 'Raspon datuma';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Učitavanje zapisnika aktivnosti nije uspjelo: $error';
  }

  @override
  String get adminNoActivityEntries => 'Nema unosa aktivnosti';

  @override
  String get adminEditDeviceName => 'Uredi naziv uređaja';

  @override
  String get adminCustomName => 'Prilagođeno ime';

  @override
  String get adminDeviceNameUpdated => 'Naziv uređaja ažuriran';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Ažuriranje uređaja nije uspjelo: $error';
  }

  @override
  String get adminDeleteDevice => 'Izbriši uređaj';

  @override
  String get adminDeviceDeleted => 'Uređaj izbrisan';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Brisanje uređaja nije uspjelo: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Ukloniti uređaj „$name”? Korisnik će se morati ponovno prijaviti na ovom uređaju.';
  }

  @override
  String get adminDeleteAllDevices => 'Izbriši sve uređaje';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ukloniti $count uređaja? Zahvaćeni korisnici morat će se ponovno prijaviti. Vaš trenutni uređaj nije zahvaćen.',
      few:
          'Ukloniti $count uređaja? Zahvaćeni korisnici morat će se ponovno prijaviti. Vaš trenutni uređaj nije zahvaćen.',
      one:
          'Ukloniti $count uređaj? Zahvaćeni korisnici morat će se ponovno prijaviti. Vaš trenutni uređaj nije zahvaćen.',
    );
    return '$_temp0';
  }

  @override
  String get adminDevicesDeletedAll => 'Uređaji su uklonjeni';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Neki su uređaji uklonjeni; $count nije bilo moguće ukloniti.';
  }

  @override
  String get adminDevicesLoadFailed => 'Učitavanje uređaja nije uspjelo';

  @override
  String get adminSearchDevices => 'Pretražite uređaje';

  @override
  String get adminThisDevice => 'Ovaj uređaj';

  @override
  String get adminEditName => 'Uredi ime';

  @override
  String get adminLibrariesLoadFailed => 'Učitavanje biblioteka nije uspjelo';

  @override
  String get adminNoLibraries => 'Nema konfiguriranih biblioteka';

  @override
  String get adminScanAllLibraries => 'Skeniraj sve biblioteke';

  @override
  String get adminAddLibrary => 'Dodaj biblioteku';

  @override
  String adminScanFailed(String error) {
    return 'Pokretanje skeniranja nije uspjelo: $error';
  }

  @override
  String get adminRenameLibrary => 'Preimenuj biblioteku';

  @override
  String get adminNewName => 'Novo ime';

  @override
  String adminLibraryRenamed(String name) {
    return 'Biblioteka je preimenovana u „$name”';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Preimenovanje nije uspjelo: $error';
  }

  @override
  String get adminDeleteLibrary => 'Izbriši biblioteku';

  @override
  String adminLibraryDeleted(String name) {
    return 'Biblioteka „$name” je izbrisana';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Brisanje biblioteke nije uspjelo: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Dodavanje putanje nije uspjelo: $error';
  }

  @override
  String get adminRemovePath => 'Ukloni put';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Ukloniti „$path” iz ove biblioteke?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Uklanjanje putanje nije uspjelo: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Opcije biblioteke spremljene';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Spremanje opcija nije uspjelo: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Učitavanje biblioteke nije uspjelo';

  @override
  String get adminNoMediaPaths => 'Nisu konfigurirane staze medija';

  @override
  String get adminAddPath => 'Dodaj put';

  @override
  String get adminBrowseFilesystem =>
      'Pregledaj datotečni sustav poslužitelja:';

  @override
  String get adminSaveOptions => 'Spremi opcije';

  @override
  String get adminPreferredMetadataLanguage => 'Preferirani jezik metapodataka';

  @override
  String get adminMetadataLanguageHint => 'npr. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Šifra države metapodataka';

  @override
  String get adminMetadataCountryHint => 'npr. SAD, Njemačka, Francuska';

  @override
  String get adminLibraryTabPaths => 'Putanje';

  @override
  String get adminLibraryTabOptions => 'Opcije';

  @override
  String get adminLibraryTabDownloaders => 'Preuzimatelji';

  @override
  String get adminLibMetadataSavers => 'Spremanje metapodataka';

  @override
  String get adminLibSubtitleDownloaders => 'Preuzimatelji titlova';

  @override
  String get adminLibLyricDownloaders => 'Preuzimatelji tekstova pjesama';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Preuzimatelji metapodataka: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Dohvaćanje slika: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ovaj poslužitelj ne nudi preuzimatelje za ovu vrstu biblioteke.';

  @override
  String get adminLibrarySectionGeneral => 'Općenito';

  @override
  String get adminLibrarySectionMetadata => 'Metapodaci';

  @override
  String get adminLibrarySectionEmbedded => 'Ugrađeni podaci';

  @override
  String get adminLibrarySectionSubtitles => 'Titlovi';

  @override
  String get adminLibrarySectionImages => 'Slike';

  @override
  String get adminLibrarySectionSeries => 'Serije';

  @override
  String get adminLibrarySectionMusic => 'Glazba';

  @override
  String get adminLibrarySectionMovies => 'Filmovi';

  @override
  String get adminLibRealtimeMonitor => 'Omogući nadzor u stvarnom vremenu';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Otkrij promjene datoteka i automatski ih obradi.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Tretiraj arhive kao medijske datoteke';

  @override
  String get adminLibEnablePhotos => 'Prikaži fotografije';

  @override
  String get adminLibSaveLocalMetadata => 'Spremi grafiku u medijske mape';

  @override
  String get adminLibRefreshInterval => 'Automatsko osvježavanje metapodataka';

  @override
  String get adminLibRefreshNever => 'Nikad';

  @override
  String get adminLibDefault => 'Zadano';

  @override
  String get adminLibDisplayTitle => 'Prikaz';

  @override
  String get adminLibDisplaySection => 'Prikaz biblioteke';

  @override
  String get adminLibFolderView =>
      'Prikaži prikaz mapa za obične medijske mape';

  @override
  String get adminLibSpecialsInSeasons =>
      'Prikaži specijalne epizode unutar sezona u kojima su emitirane';

  @override
  String get adminLibGroupMovies => 'Grupiraj filmove u kolekcije';

  @override
  String get adminLibGroupShows => 'Grupiraj serije u kolekcije';

  @override
  String get adminLibExternalSuggestions =>
      'Prikaži vanjski sadržaj u prijedlozima';

  @override
  String get adminLibDateAddedSection => 'Ponašanje datuma dodavanja';

  @override
  String get adminLibDateAddedLabel => 'Koristi datum dodavanja iz';

  @override
  String get adminLibDateAddedImport => 'Datum skeniranja u biblioteku';

  @override
  String get adminLibDateAddedFile => 'Datum stvaranja datoteke';

  @override
  String get adminLibMetadataTitle => 'Metapodaci i slike';

  @override
  String get adminLibMetadataLangSection => 'Željeni jezik metapodataka';

  @override
  String get adminLibChaptersSection => 'Poglavlja';

  @override
  String get adminLibDummyChapterDuration =>
      'Trajanje zamjenskog poglavlja (sekunde)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Duljina poglavlja koja se generiraju za medije bez njih. Postavite na 0 za onemogućivanje.';

  @override
  String get adminLibChapterImageResolution => 'Razlučivost slike poglavlja';

  @override
  String get adminLibNfoTitle => 'NFO postavke';

  @override
  String get adminLibNfoHelp =>
      'NFO metapodaci kompatibilni su s Kodijem i sličnim klijentima. Postavke se primjenjuju na sve biblioteke koje spremaju NFO metapodatke.';

  @override
  String get adminLibKodiUser =>
      'Korisnik čiji se podaci o gledanju spremaju u NFO datoteke';

  @override
  String get adminLibSaveImagePaths => 'Spremi putanje slika u NFO datoteke';

  @override
  String get adminLibPathSubstitution =>
      'Omogući zamjenu putanja za putanje slika u NFO datotekama';

  @override
  String get adminLibExtraThumbs =>
      'Kopiraj extrafanart slike u mapu extrathumbs';

  @override
  String get adminLibNone => 'Ništa';

  @override
  String adminLibRefreshDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dana',
      few: '$days dana',
      one: '$days dan',
    );
    return '$_temp0';
  }

  @override
  String get adminLibEmbeddedTitles => 'Koristi ugrađene naslove';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Koristi ugrađene naslove za dodatke';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Koristi ugrađene podatke o epizodama';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Dopusti ugrađene titlove';

  @override
  String get adminLibEmbeddedAllowAll => 'Dopusti sve';

  @override
  String get adminLibEmbeddedAllowText => 'Samo tekst';

  @override
  String get adminLibEmbeddedAllowImage => 'Samo slika';

  @override
  String get adminLibEmbeddedAllowNone => 'Ništa';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Preskoči preuzimanje ako postoje ugrađeni titlovi';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Preskoči preuzimanje ako se audiozapis podudara s jezikom preuzimanja';

  @override
  String get adminLibRequirePerfectMatch =>
      'Zahtijevaj savršeno podudaranje titlova';

  @override
  String get adminLibSaveSubtitlesWithMedia => 'Spremi titlove u medijske mape';

  @override
  String get adminLibChapterImageExtraction => 'Izdvoji slike poglavlja';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Izdvoji slike poglavlja tijekom skeniranja biblioteke';

  @override
  String get adminLibTrickplayExtraction =>
      'Omogući izdvajanje trickplay slika';

  @override
  String get adminLibTrickplayDuringScan =>
      'Izdvoji trickplay slike tijekom skeniranja biblioteke';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Spremi trickplay slike u medijske mape';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Automatski spoji serije raspoređene u više mapa';

  @override
  String get adminLibSeasonZeroName => 'Prikazani naziv sezone nula';

  @override
  String get adminLibLufsScan =>
      'Omogući LUFS skeniranje za normalizaciju zvuka';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Preferiraj nestandardnu oznaku izvođača';

  @override
  String get adminLibAutoAddToCollection =>
      'Automatski dodaj filmove u kolekcije';

  @override
  String get adminLibraryNameRequired => 'Potreban je naziv biblioteke';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Stvaranje biblioteke nije uspjelo: $error';
  }

  @override
  String get adminLibraryName => 'Naziv knjižnice';

  @override
  String get adminSelectedPaths => 'Odabrane staze:';

  @override
  String get adminNoPathsAdded => 'Nisu dodane staze (mogu se dodati kasnije)';

  @override
  String get adminCreateLibrary => 'Stvori biblioteku';

  @override
  String get paths => 'Putovi:';

  @override
  String get adminDisableUser => 'Onemogući korisnika';

  @override
  String get adminEnableUser => 'Omogući korisnika';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Onemogućiti korisnika $name? Neće se moći prijaviti.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Omogućiti korisnika $name? Moći će se ponovno prijaviti.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Korisnik „$name” je onemogućen';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Korisnik „$name” je omogućen';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Ažuriranje pravila korisnika nije uspjelo: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Učitavanje korisnika nije uspjelo';

  @override
  String get adminSearchUsers => 'Pretražite korisnike';

  @override
  String get adminEditUser => 'Uredi korisnika';

  @override
  String get adminAddUser => 'Dodaj korisnika';

  @override
  String adminUserCreateFailed(String error) {
    return 'Stvaranje korisnika nije uspjelo: $error';
  }

  @override
  String get adminCreateUser => 'Stvori korisnika';

  @override
  String get adminPasswordOptional => 'Lozinka (nije obavezno)';

  @override
  String get adminUsernameRequired => 'Korisničko ime ne može biti prazno';

  @override
  String get adminNoProfileChanges => 'Nema promjena profila za spremanje';

  @override
  String get adminProfileSaved => 'Profil je spremljen';

  @override
  String adminSaveFailed(String error) {
    return 'Spremanje nije uspjelo: $error';
  }

  @override
  String get adminPermissionsSaved => 'Dopuštenja su spremljena';

  @override
  String get adminPasswordsMismatch => 'Lozinke se ne podudaraju';

  @override
  String adminFailed(String error) {
    return 'Neuspješno: $error';
  }

  @override
  String get adminUserLoadFailed => 'Učitavanje korisnika nije uspjelo';

  @override
  String get adminBackToUsers => 'Povratak na korisnike';

  @override
  String get adminSaveProfile => 'Spremi profil';

  @override
  String get adminDeleteUser => 'Izbriši korisnika';

  @override
  String get admin => 'Administrator';

  @override
  String get adminFullAccessWarning =>
      'Administratori imaju potpuni pristup poslužitelju. Dajte s oprezom.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Skriveni korisnik';

  @override
  String get disabled => 'Onemogućeno';

  @override
  String get adminAllowMediaPlayback => 'Dopusti reprodukciju medija';

  @override
  String get adminAllowAudioTranscoding => 'Dopusti audio transkodiranje';

  @override
  String get adminAllowVideoTranscoding => 'Dopusti video transkodiranje';

  @override
  String get adminAllowRemuxing => 'Dopusti ponovno muksiranje';

  @override
  String get adminForceRemoteTranscoding =>
      'Prisilno transkodiranje udaljenog izvora';

  @override
  String get adminAllowContentDeletion => 'Dopusti brisanje sadržaja';

  @override
  String get adminAllowContentDownloading => 'Dopusti preuzimanje sadržaja';

  @override
  String get adminAllowPublicSharing => 'Dopusti javno dijeljenje';

  @override
  String get adminAllowRemoteControl =>
      'Dopusti daljinsko upravljanje drugim korisnicima';

  @override
  String get adminAllowSharedDeviceControl =>
      'Dopusti dijeljenu kontrolu uređaja';

  @override
  String get adminAllowRemoteAccess => 'Dopusti daljinski pristup';

  @override
  String get adminRemoteBitrateLimit =>
      'Ograničenje brzine prijenosa udaljenog klijenta (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Ostavite prazno ako nema ograničenja';

  @override
  String get adminMaxActiveSessions => 'Maks. aktivne sesije';

  @override
  String get adminAllowLiveTvAccess => 'Dopusti pristup TV-u uživo';

  @override
  String get adminAllowLiveTvManagement => 'Dopusti upravljanje TV-om uživo';

  @override
  String get adminAllowCollectionManagement => 'Dopusti upravljanje zbirkom';

  @override
  String get adminAllowSubtitleManagement => 'Dopusti upravljanje titlovima';

  @override
  String get adminAllowLyricManagement => 'Dopusti upravljanje stihovima';

  @override
  String get adminSavePermissions => 'Spremi dopuštenja';

  @override
  String get adminEnableAllLibraryAccess => 'Omogući pristup svim knjižnicama';

  @override
  String get adminSaveAccess => 'Spremi pristup';

  @override
  String get adminChangePassword => 'Promjena lozinke';

  @override
  String get adminNewPassword => 'Nova lozinka';

  @override
  String get adminConfirmPassword => 'Potvrdite lozinku';

  @override
  String get adminSetPassword => 'Postavi lozinku';

  @override
  String get adminResetPassword => 'Ponovno postavljanje lozinke';

  @override
  String get adminPasswordReset => 'Ponovno postavljanje lozinke';

  @override
  String get adminPasswordUpdated => 'Lozinka ažurirana';

  @override
  String get adminUserSettings => 'Korisničke postavke';

  @override
  String get adminLibraryAccess => 'Pristup knjižnici';

  @override
  String get adminDeviceAndChannelAccess => 'Pristup uređaju i kanalu';

  @override
  String get adminEnableAllDevices => 'Omogućite pristup svim uređajima';

  @override
  String get adminEnableAllChannels => 'Omogući pristup svim kanalima';

  @override
  String get adminParentalControl => 'Roditeljski nadzor';

  @override
  String get adminMaxParentalRating => 'Najviša dopuštena dobna ocjena';

  @override
  String get adminMaxParentalRatingHint =>
      'Sadržaj s višom ocjenom bit će skriven ovom korisniku.';

  @override
  String get adminParentalRatingNone => 'Ništa';

  @override
  String get adminBlockUnratedItems =>
      'Blokiraj stavke bez ocjene ili s neprepoznatom ocjenom';

  @override
  String get adminUnratedBook => 'Knjige';

  @override
  String get adminUnratedChannelContent => 'Kanali';

  @override
  String get adminUnratedLiveTvChannel => 'TV uživo';

  @override
  String get adminUnratedMovie => 'Filmovi';

  @override
  String get adminUnratedMusic => 'Glazba';

  @override
  String get adminUnratedTrailer => 'Najave';

  @override
  String get adminUnratedSeries => 'Serije';

  @override
  String get adminAccessSchedules => 'Rasporedi pristupa';

  @override
  String get adminAccessSchedulesHint =>
      'Dopusti pristup samo tijekom dolje navedenih termina. Ako raspored nije postavljen, pristup je dopušten cijeli dan.';

  @override
  String get adminAddSchedule => 'Dodaj raspored';

  @override
  String get adminScheduleDay => 'Dan';

  @override
  String get adminScheduleStart => 'Početak';

  @override
  String get adminScheduleEnd => 'Kraj';

  @override
  String get adminDayEveryday => 'Svaki dan';

  @override
  String get adminDayWeekday => 'Radni dan';

  @override
  String get adminDayWeekend => 'Vikend';

  @override
  String get adminDaySunday => 'Nedjelja';

  @override
  String get adminDayMonday => 'Ponedjeljak';

  @override
  String get adminDayTuesday => 'Utorak';

  @override
  String get adminDayWednesday => 'Srijeda';

  @override
  String get adminDayThursday => 'Četvrtak';

  @override
  String get adminDayFriday => 'Petak';

  @override
  String get adminDaySaturday => 'Subota';

  @override
  String get adminAllowedTags => 'Dopuštene oznake';

  @override
  String get adminAllowedTagsHint =>
      'Prikazuje se samo sadržaj s ovim oznakama. Ostavite prazno za dopuštanje svega.';

  @override
  String get adminBlockedTags => 'Blokirane oznake';

  @override
  String get adminBlockedTagsHint =>
      'Sadržaj s ovim oznakama skriven je ovom korisniku.';

  @override
  String get adminAddTag => 'Dodaj oznaku';

  @override
  String get adminEnabledDevices => 'Omogućeni uređaji';

  @override
  String get adminEnabledChannels => 'Omogućeni kanali';

  @override
  String get adminAuthProvider => 'Pružatelj autentifikacije';

  @override
  String get adminPasswordResetProvider => 'Pružatelj poništavanja lozinke';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Najveći broj neuspjelih pokušaja prijave prije zaključavanja';

  @override
  String get adminLoginAttemptsHint =>
      'Postavite na 0 za zadano ili -1 za onemogućivanje zaključavanja.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay pristup';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Dopusti stvaranje grupa i pridruživanje grupama';

  @override
  String get adminSyncPlayJoin => 'Dopusti pridruživanje grupama';

  @override
  String get adminSyncPlayNone => 'Bez pristupa';

  @override
  String get adminContentDeletionFolders => 'Dopusti brisanje sadržaja iz';

  @override
  String get adminResetPasswordWarning =>
      'Ovo će ukloniti lozinku. Korisnik će se moći prijaviti bez lozinke.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Poslužitelj je vratio HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Jeste li sigurni da želite izbrisati korisnika $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Korisnik „$name” je izbrisan';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Brisanje korisnika nije uspjelo: $error';
  }

  @override
  String get adminCreateApiKey => 'Stvorite API ključ';

  @override
  String get adminAppName => 'Naziv aplikacije';

  @override
  String get adminApiKeyCreated => 'API ključ stvoren';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Ključ je uspješno kreiran. Poslužitelj nije vratio token. Provjerite API ključeve poslužitelja.';

  @override
  String get adminKeyCopied => 'Ključ je kopiran u međuspremnik';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Stvaranje ključa nije uspjelo: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Token ključa nedostaje u odgovoru poslužitelja';

  @override
  String get adminRevokeApiKey => 'Opozovi API ključ';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Opozvati ključ za $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API ključ opozvan';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Opoziv ključa nije uspio: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Učitavanje API ključeva nije uspjelo';

  @override
  String get adminApiKeysTitle => 'API ključevi';

  @override
  String get adminCreateKey => 'Kreiraj ključ';

  @override
  String get adminNoApiKeys => 'Nema pronađenih API ključeva';

  @override
  String get adminUnknownApp => 'Nepoznata aplikacija';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nStvoreno: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Stvori sigurnosnu kopiju';

  @override
  String get adminBackupInclude =>
      'Odaberite što će biti uključeno u sigurnosnu kopiju.';

  @override
  String get adminBackupDatabase => 'Baza podataka';

  @override
  String get adminBackupDatabaseAlways => 'Uvijek uključeno';

  @override
  String get adminBackupMetadata => 'Metapodaci';

  @override
  String get adminBackupSubtitles => 'Titlovi';

  @override
  String get adminBackupTrickplay => 'Trickplay slike';

  @override
  String get adminCreatingBackup => 'Izrada sigurnosne kopije...';

  @override
  String get adminBackupCreated => 'Sigurnosna kopija je uspješno stvorena';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Stvaranje sigurnosne kopije nije uspjelo: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Puta rezervne kopije nedostaje u odgovoru poslužitelja';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Učitavanje manifesta nije uspjelo: $error';
  }

  @override
  String get adminConfirmRestore => 'Potvrdite vraćanje';

  @override
  String get adminRestoringBackup => 'Vraćanje sigurnosne kopije...';

  @override
  String adminRestoreFailed(String error) {
    return 'Vraćanje sigurnosne kopije nije uspjelo: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'Učitavanje sigurnosnih kopija nije uspjelo';

  @override
  String get adminCreateBackup => 'Napravi sigurnosnu kopiju';

  @override
  String get adminNoBackups => 'Nisu pronađene sigurnosne kopije';

  @override
  String get adminViewDetails => 'Prikaži pojedinosti';

  @override
  String get restore => 'Vratiti';

  @override
  String get adminLogsLoadFailed =>
      'Nije uspjelo učitavanje zapisnika poslužitelja';

  @override
  String get adminNoLogFiles => 'Nisu pronađene datoteke dnevnika';

  @override
  String get adminLogCopied => 'Dnevnik kopiran u međuspremnik';

  @override
  String get adminSaveLogFile => 'Spremi datoteku dnevnika';

  @override
  String adminSavedTo(String path) {
    return 'Spremljeno u $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Spremanje datoteke nije uspjelo: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Učitavanje datoteke $fileName nije uspjelo';
  }

  @override
  String get adminSearchInLog => 'Traži u dnevniku';

  @override
  String get adminNoMatchingLines => 'Nema odgovarajućih linija';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Učitavanje zadataka nije uspjelo: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Nisu pronađeni zakazani zadaci';

  @override
  String get adminNoTasksMatchFilter =>
      'Nijedan zadatak ne odgovara trenutnom filtru';

  @override
  String adminTaskStartFailed(String error) {
    return 'Pokretanje zadatka nije uspjelo: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Zaustavljanje zadatka nije uspjelo: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Učitavanje zadatka nije uspjelo: $error';
  }

  @override
  String get adminRunNow => 'Trči sada';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Uklanjanje okidača nije uspjelo: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Dodavanje okidača nije uspjelo: $error';
  }

  @override
  String get adminLastExecution => 'Posljednja egzekucija';

  @override
  String get adminTriggers => 'Okidači';

  @override
  String get adminAddTrigger => 'Dodaj okidač';

  @override
  String get adminNoTriggers => 'Nema konfiguriranih okidača';

  @override
  String get adminTriggerType => 'Vrsta okidača';

  @override
  String get adminTimeLimit => 'Vremensko ograničenje (nije obavezno)';

  @override
  String get adminNoLimit => 'Bez ograničenja';

  @override
  String adminHours(String hours) {
    return '$hours h';
  }

  @override
  String get adminDayOfWeek => 'Dan u tjednu';

  @override
  String get adminSearchPlugins => 'Pretraži dodatke...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Promjena stanja dodatka nije uspjela: $error';
  }

  @override
  String get adminUninstallPlugin => 'Deinstaliraj dodatak';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Jeste li sigurni da želite deinstalirati „$name”?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Deinstalacija dodatka nije uspjela: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Instalacija paketa nije uspjela: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Instalacija ažuriranja nije uspjela: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Učitavanje dodataka nije uspjelo: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Nijedan dodatak ne odgovara vašem pretraživanju';

  @override
  String get adminNoPluginsInstalled => 'Nema instaliranih dodataka';

  @override
  String adminInstallUpdate(String version) {
    return 'Instaliraj ažuriranje (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Učitavanje kataloga nije uspjelo: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Nijedan paket ne odgovara vašoj pretrazi';

  @override
  String get adminNoPackagesAvailable => 'Nema dostupnih paketa';

  @override
  String get adminExperimentalIntegration => 'Eksperimentalna integracija';

  @override
  String get adminExperimentalWarning =>
      'Integracija postavki dodataka još uvijek je eksperimentalna. Neke stranice postavki možda se neće ispravno prikazati.';

  @override
  String get continueAction => 'Nastaviti';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '„$name” bit će uklonjen nakon ponovnog pokretanja poslužitelja';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Deinstalacija nije uspjela: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Ažuriranje „$name” na v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Nije moguće otvoriti postavke: nedostaje token autentifikacije.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Učitavanje dodatka nije uspjelo: $error';
  }

  @override
  String get adminPluginNotFound => 'Dodatak nije pronađen';

  @override
  String adminPluginVersion(String version) {
    return 'Verzija $version';
  }

  @override
  String get adminEnablePlugin => 'Omogući dodatak';

  @override
  String get adminPluginSettingsPage => 'Stranica postavki dodatka';

  @override
  String get adminRevisionHistory => 'Povijest revizija';

  @override
  String get adminNoChangelog => 'Nema dostupnog dnevnika promjena.';

  @override
  String get adminRemoveRepository => 'Ukloni spremište';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Jeste li sigurni da želite ukloniti „$name”?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Spremanje repozitorija nije uspjelo: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Učitavanje repozitorija nije uspjelo: $error';
  }

  @override
  String get adminRepositoryNameHint => 'npr. Jellyfin Stabilan';

  @override
  String get adminRepositoryUrl => 'URL spremišta';

  @override
  String get adminAddEntry => 'Dodaj unos';

  @override
  String get adminInvalidUrl => 'Nevažeći URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Nije moguće učitati postavke dodatka: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Nije moguće otvoriti $uri';
  }

  @override
  String get adminOpenInBrowser => 'Otvori u pregledniku';

  @override
  String get adminOpenExternally => 'Otvoren izvana';

  @override
  String get adminGeneralSettings => 'Opće postavke';

  @override
  String get adminServerName => 'Naziv poslužitelja';

  @override
  String get adminPreferredMetadataCountry => 'Preferirana zemlja metapodataka';

  @override
  String get adminCachePath => 'Put predmemorije';

  @override
  String get adminMetadataPath => 'Put metapodataka';

  @override
  String get adminLibraryScanConcurrency =>
      'Konkurentnost skeniranja knjižnice';

  @override
  String get adminParallelImageEncodingLimit =>
      'Ograničenje paralelnog kodiranja slike';

  @override
  String get adminSlowResponseThreshold => 'Prag sporog odgovora (ms)';

  @override
  String get adminBrandingSaved => 'Postavke robne marke spremljene';

  @override
  String get adminBrandingLoadFailed =>
      'Učitavanje postavki marke nije uspjelo';

  @override
  String get adminLoginDisclaimer => 'Odricanje od odgovornosti za prijavu';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML prikazan ispod obrasca za prijavu';

  @override
  String get adminCustomCss => 'Prilagođeni CSS';

  @override
  String get adminCustomCssHint => 'Prilagođeni CSS primijenjen na web sučelje';

  @override
  String get adminEnableSplashScreen => 'Omogući početni zaslon';

  @override
  String get adminStreamingSaved => 'Postavke strujanja spremljene';

  @override
  String get adminStreamingLoadFailed =>
      'Učitavanje postavki strujanja nije uspjelo';

  @override
  String get adminStreamingDescription =>
      'Postavite globalna ograničenja brzine protoka za udaljene veze.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Ograničenje brzine prijenosa udaljenog klijenta (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Ostavite prazno ili 0 za neograničeno';

  @override
  String get adminPlaybackSaved => 'Postavke reprodukcije spremljene';

  @override
  String get adminPlaybackLoadFailed =>
      'Učitavanje postavki reprodukcije nije uspjelo';

  @override
  String get adminPlaybackTranscoding => 'Reprodukcija / Transkodiranje';

  @override
  String get adminHardwareAcceleration => 'Hardversko ubrzanje';

  @override
  String get adminVaapiDevice => 'VA-API uređaj';

  @override
  String get adminEnableHardwareEncoding => 'Omogući hardversko kodiranje';

  @override
  String get adminEnableHardwareDecoding =>
      'Omogući hardversko dekodiranje za:';

  @override
  String get adminEncodingThreads => 'Kodiranje niti';

  @override
  String get adminAutomatic => '0 = automatski';

  @override
  String get adminTranscodingTempPath => 'Privremeni put transkodiranja';

  @override
  String get adminEnableFallbackFont => 'Omogući rezervni font';

  @override
  String get adminFallbackFontPath => 'Putanja zamjenskog fonta';

  @override
  String get adminAllowSegmentDeletion => 'Dopusti brisanje segmenta';

  @override
  String get adminSegmentKeepSeconds => 'Zadržavanje segmenta (sekunde)';

  @override
  String get adminThrottleBuffering => 'Prigušni međuspremnik';

  @override
  String get adminTrickplaySaved => 'Postavke Trickplaya spremljene';

  @override
  String get adminTrickplayLoadFailed =>
      'Učitavanje postavki trickplaya nije uspjelo';

  @override
  String get adminEnableHardwareAcceleration => 'Omogući hardversko ubrzanje';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Omogući ekstrakciju samo ključnih okvira';

  @override
  String get adminKeyFrameSubtitle => 'Brže, ali niže točnosti';

  @override
  String get adminScanBehavior => 'Ponašanje skeniranja';

  @override
  String get adminProcessPriority => 'Prioritet procesa';

  @override
  String get adminImageSettings => 'Postavke slike';

  @override
  String get adminIntervalMs => 'Interval (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Koliko često snimati okvire';

  @override
  String get adminWidthResolutions => 'Razlučivost širine';

  @override
  String get adminTileWidth => 'Širina pločice';

  @override
  String get adminTileHeight => 'Visina pločice';

  @override
  String get adminQualitySubtitle =>
      'Niže vrijednosti = bolja kvaliteta, veće datoteke';

  @override
  String get adminProcessThreads => 'Procesne niti';

  @override
  String get adminResumeSaved => 'Postavke za nastavak spremljene';

  @override
  String get adminResumeLoadFailed =>
      'Učitavanje postavki za nastavak nije uspjelo';

  @override
  String get adminResumeDescription =>
      'Konfigurirajte kada sadržaj treba biti označen kao djelomično reproduciran ili potpuno reproduciran.';

  @override
  String get adminMinResumePercentage => 'Minimalni postotak životopisa';

  @override
  String get adminMinResumeSubtitle =>
      'Sadržaj se mora reproducirati iznad ovog postotka da bi se sačuvao napredak';

  @override
  String get adminMaxResumePercentage => 'Maksimalni postotak životopisa';

  @override
  String get adminMaxResumeSubtitle =>
      'Nakon tog postotka sadržaj se smatra potpuno reproduciranim';

  @override
  String get adminMinResumeDuration => 'Minimalno trajanje nastavka (sekunde)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Stavke kraće od ovoga ne mogu se nastaviti';

  @override
  String get audiobooks => 'audio knjige';

  @override
  String get adminMinAudiobookResume =>
      'Minimalni postotak nastavka audioknjige';

  @override
  String get adminMaxAudiobookResume =>
      'Maksimalni postotak nastavka audioknjige';

  @override
  String get adminNetworkingSaved =>
      'Postavke mreže su spremljene. Možda će biti potrebno ponovno pokretanje poslužitelja.';

  @override
  String get adminNetworkingLoadFailed =>
      'Učitavanje mrežnih postavki nije uspjelo';

  @override
  String get adminNetworkingWarning =>
      'Promjene mrežnih postavki mogu zahtijevati ponovno pokretanje poslužitelja.';

  @override
  String get adminEnableRemoteAccess => 'Omogući daljinski pristup';

  @override
  String get ports => 'luke';

  @override
  String get adminHttpPort => 'HTTP priključak';

  @override
  String get adminHttpsPort => 'HTTPS priključak';

  @override
  String get adminPublicHttpsPort => 'Javni HTTPS priključak';

  @override
  String get adminBaseUrl => 'Osnovni URL';

  @override
  String get adminBaseUrlHint => 'npr. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Omogući HTTPS';

  @override
  String get adminLocalNetwork => 'Lokalna mreža';

  @override
  String get adminLocalNetworkAddresses => 'Adrese lokalne mreže';

  @override
  String get adminKnownProxies => 'Poznati proxyji';

  @override
  String get adminRemoteIpFilter => 'Udaljeni IP filtar';

  @override
  String get adminRemoteIpFilterEntries => 'Udaljeni IP filter';

  @override
  String get adminCertificatePath => 'Put potvrde';

  @override
  String get whitelist => 'Bijela lista';

  @override
  String get blacklist => 'Crna lista';

  @override
  String get notSet => 'Nije postavljeno';

  @override
  String get adminMetadataSaved => 'Metapodaci spremljeni';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Učitavanje metapodataka nije uspjelo: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Spremanje metapodataka nije uspjelo: $error';
  }

  @override
  String get adminRefreshMetadata => 'Osvježi metapodatke';

  @override
  String get recursive => 'Rekurzivno';

  @override
  String get adminReplaceAllMetadata => 'Zamijeni sve metapodatke';

  @override
  String get adminReplaceAllImages => 'Zamijeni sve slike';

  @override
  String get adminMetadataRefreshRequested =>
      'Zatraženo je osvježavanje metapodataka';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Osvježavanje metapodataka nije uspjelo: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Nije pronađeno udaljeno podudaranje';

  @override
  String get adminRemoteResults => 'Rezultati na daljinu';

  @override
  String get adminRemoteMetadataApplied => 'Primijenjeni udaljeni metapodaci';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Udaljeno pretraživanje nije uspjelo: $error';
  }

  @override
  String get adminUpdateContentType => 'Ažuriraj vrstu sadržaja';

  @override
  String get adminContentType => 'Vrsta sadržaja';

  @override
  String get adminContentTypeUpdated => 'Vrsta sadržaja ažurirana';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Ažuriranje vrste sadržaja nije uspjelo: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Učitavanje uređivača metapodataka nije uspjelo';

  @override
  String get adminNoPeopleEntries => 'Nema unosa ljudi';

  @override
  String get adminNoExternalIds => 'Nema dostupnih vanjskih ID-ova';

  @override
  String adminImageUpdated(String imageType) {
    return 'Slika $imageType je ažurirana';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Preuzimanje slike nije uspjelo: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Nepodržani format slike';

  @override
  String get adminImageReadFailed => 'Čitanje odabrane slike nije uspjelo';

  @override
  String adminImageUploaded(String imageType) {
    return 'Slika $imageType je prenesena';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Prijenos slike nije uspio: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Izbriši sliku $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Slika $imageType je izbrisana';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Brisanje slike nije uspjelo: $error';
  }

  @override
  String get adminAllProviders => 'Svi pružatelji usluga';

  @override
  String get adminNoRemoteImages => 'Nije pronađena udaljena slika';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Otkrivanje tunera nije uspjelo: $error';
  }

  @override
  String get adminAddTuner => 'Dodaj tuner';

  @override
  String get adminEditTuner => 'Uredi tuner';

  @override
  String get adminTunerTypeM3u => 'M3U tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Datoteka ili URL';

  @override
  String get adminTunerIpAddress => 'IP adresa tunera';

  @override
  String get adminTunerFriendlyName => 'Prikazani naziv';

  @override
  String get adminTunerUserAgent => 'Korisnički agent';

  @override
  String get adminTunerCount => 'Ograničenje istodobnih veza';

  @override
  String get adminTunerCountHelp =>
      'Najveći broj streamova koje tuner dopušta istodobno. Postavite na 0 za neograničeno.';

  @override
  String get adminTunerFallbackBitrate =>
      'Rezervna najveća brzina prijenosa streama';

  @override
  String get adminTunerImportFavoritesOnly => 'Uvezi samo omiljene kanale';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Dopusti hardversko transkodiranje';

  @override
  String get adminTunerAllowFmp4 => 'Dopusti fMP4 kontejner za transkodiranje';

  @override
  String get adminTunerAllowStreamSharing => 'Dopusti dijeljenje streama';

  @override
  String get adminTunerEnableStreamLooping => 'Omogući ponavljanje streama';

  @override
  String get adminTunerIgnoreDts => 'Zanemari DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Čitaj ulaz pri izvornoj brzini kadrova';

  @override
  String get adminEditProvider => 'Uredi pružatelja';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Datoteka ili URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefiks filma';

  @override
  String get adminXmltvMovieCategories => 'Kategorije filmova';

  @override
  String get adminXmltvCategoriesHelp =>
      'Više kategorija odvojite okomitom crtom.';

  @override
  String get adminXmltvKidsCategories => 'Kategorije za djecu';

  @override
  String get adminXmltvNewsCategories => 'Kategorije vijesti';

  @override
  String get adminXmltvSportsCategories => 'Kategorije sporta';

  @override
  String get adminSdUsername => 'Korisničko ime';

  @override
  String get adminSdPassword => 'Lozinka';

  @override
  String get adminSdCountry => 'Država';

  @override
  String get adminSdCountrySelect => 'Odaberite državu';

  @override
  String get adminSdPostalCode => 'Poštanski broj';

  @override
  String get adminSdGetListings => 'Dohvati programski raspored';

  @override
  String get adminSdListings => 'Programski raspored';

  @override
  String get adminEnableAllTuners => 'Omogući sve tunere';

  @override
  String get adminTunerType => 'Vrsta tunera';

  @override
  String get adminTunerAdded => 'Tuner dodan';

  @override
  String adminTunerAddFailed(String error) {
    return 'Dodavanje tunera nije uspjelo: $error';
  }

  @override
  String get adminAddGuideProvider => 'Dodaj pružatelja vodiča';

  @override
  String get adminProviderType => 'Vrsta pružatelja usluga';

  @override
  String get adminProviderAdded => 'Pružatelj je dodan';

  @override
  String adminProviderAddFailed(String error) {
    return 'Dodavanje pružatelja nije uspjelo: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Uklanjanje tunera nije uspjelo: $error';
  }

  @override
  String get adminTunerResetRequested => 'Zatraženo resetiranje tunera';

  @override
  String adminTunerResetFailed(String error) {
    return 'Poništavanje tunera nije uspjelo: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Ova vrsta tunera ne podržava poništavanje.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Uklanjanje pružatelja nije uspjelo: $error';
  }

  @override
  String get adminRecordingSettings => 'Postavke snimanja';

  @override
  String get adminPrePadding => 'Prethodno punjenje (minute)';

  @override
  String get adminPostPadding => 'Post-padding (minute)';

  @override
  String get adminRecordingPath => 'Putanja snimanja';

  @override
  String get adminSeriesRecordingPath => 'Put snimanja serije';

  @override
  String get adminMovieRecordingPath => 'Putanja za snimanje filmova';

  @override
  String get adminGuideDays => 'Broj dana podataka TV vodiča';

  @override
  String get adminGuideDaysAuto => 'Automatski';

  @override
  String adminGuideDaysValue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dana',
      few: '$days dana',
      one: '$days dan',
    );
    return '$_temp0';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Putanja aplikacije za naknadnu obradu';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumenti za naknadnu obradu';

  @override
  String get adminSaveRecordingNfo => 'Spremi NFO metapodatke snimke';

  @override
  String get adminSaveRecordingImages => 'Spremi slike snimke';

  @override
  String get adminLiveTvSectionTiming => 'Vremenske postavke';

  @override
  String get adminLiveTvSectionPaths => 'Putanje snimanja';

  @override
  String get adminLiveTvSectionPostProcessing => 'Naknadna obrada';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Podaci TV vodiča: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Postavke snimanja su spremljene';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Spremanje postavki nije uspjelo: $error';
  }

  @override
  String get adminSetChannelMappings => 'Postavite preslikavanja kanala';

  @override
  String get adminMappingJson => 'Mapiranje JSON';

  @override
  String get adminMappingJsonHint => 'Primjer: preslikavanje JSON nosivosti';

  @override
  String get adminChannelMappingsUpdated => 'Ažurirana mapiranja kanala';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Ažuriranje mapiranja nije uspjelo: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Nije uspjelo učitavanje administracije TV-a uživo';

  @override
  String get adminTunerDevices => 'Tuner uređaji';

  @override
  String get adminNoTunerHosts => 'Nema konfiguriranih hostova tunera';

  @override
  String get adminGuideProviders => 'Pružatelji vodiča';

  @override
  String get adminRefreshGuideData => 'Osvježi podatke TV vodiča';

  @override
  String get adminGuideRefreshStarted =>
      'Osvježavanje podataka TV vodiča je pokrenuto';

  @override
  String get adminGuideRefreshUnavailable =>
      'Zadatak osvježavanja TV vodiča nije dostupan na ovom poslužitelju.';

  @override
  String get adminAddProvider => 'Dodaj davatelja usluga';

  @override
  String get adminNoListingProviders => 'Nema konfiguriranih pružatelja popisa';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Putanja snimanja: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Putanja serija: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Dodatak prije: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Dodatak poslije: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Otkrivanje tunera';

  @override
  String get adminChannelMappings => 'Preslikavanja kanala';

  @override
  String get adminNoDiscoveredTuners => 'Još nema otkrivenih tunera';

  @override
  String get adminSettingsSaved => 'Postavke su spremljene';

  @override
  String get adminBackupsNotAvailable =>
      'Sigurnosne kopije nisu dostupne na ovoj verziji poslužitelja.';

  @override
  String get adminRestoreWarning1 =>
      'Vraćanje će zamijeniti SVE trenutne podatke poslužitelja s podacima sigurnosne kopije.';

  @override
  String get adminRestoreWarning2 =>
      'Trenutačne postavke poslužitelja, korisnici i podaci knjižnice bit će prebrisani.';

  @override
  String get adminRestoreWarning3 =>
      'Poslužitelj će se ponovno pokrenuti nakon obnove.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Vratiti sigurnosnu kopiju $name sada?';
  }

  @override
  String get adminRestoreRequested =>
      'Zatraženo vraćanje. Ponovno pokretanje poslužitelja može prekinuti ovu sesiju.';

  @override
  String get adminBackupsTitle => 'Sigurnosne kopije';

  @override
  String get adminUnknownDate => 'Nepoznat datum';

  @override
  String get adminUnnamedBackup => 'Neimenovana sigurnosna kopija';

  @override
  String get adminLiveTvNotAvailable =>
      'Administracija TV-a uživo nije dostupna na ovoj verziji poslužitelja.';

  @override
  String get adminLiveTvTitle => 'TV administracija uživo';

  @override
  String get adminApply => 'Primijeni';

  @override
  String get adminNotSet => 'Nije postavljeno';

  @override
  String get adminReset => 'Resetiraj';

  @override
  String get adminLogsTitle => 'Dnevnici poslužitelja';

  @override
  String get adminLogsNewestFirst => 'Prvo najnovije';

  @override
  String get adminLogsOldestFirst => 'Prvo najstariji';

  @override
  String get adminLogsJustNow => 'Upravo sada';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'prije $minutes min';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return 'prije $hours h';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return 'prije $days d';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Učitavanje datoteke $fileName nije uspjelo';
  }

  @override
  String adminLogViewerMatches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podudaranja',
      few: '$count podudaranja',
      one: '$count podudaranje',
    );
    return '$_temp0';
  }

  @override
  String get adminLogViewerNoMatches => 'Nema odgovarajućih linija';

  @override
  String get adminMetadataEditorTitle => 'Uređivač metapodataka';

  @override
  String get adminMetadataIdentify => 'Identificiraj';

  @override
  String get adminMetadataType => 'Tip';

  @override
  String get adminMetadataDetails => 'pojedinosti';

  @override
  String get adminMetadataExternalIds => 'Vanjski ID-ovi';

  @override
  String get adminMetadataImages => 'Slike';

  @override
  String get adminMetadataFieldTitle => 'Naslov';

  @override
  String get adminMetadataFieldSortTitle => 'Naslov sortiranja';

  @override
  String get adminMetadataFieldOriginalTitle => 'Izvorni naslov';

  @override
  String get adminMetadataFieldPremiereDate => 'Datum premijere (GGGG-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Datum završetka (GGGG-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Godina proizvodnje';

  @override
  String get adminMetadataFieldOfficialRating => 'Službena ocjena';

  @override
  String get adminMetadataFieldCommunityRating => 'Ocjena zajednice';

  @override
  String get adminMetadataFieldCriticRating => 'Ocjena kritičara';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Pregled';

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
  String get adminMetadataGenres => 'Žanrovi';

  @override
  String get adminMetadataTags => 'oznake';

  @override
  String get adminMetadataStudios => 'Studiji';

  @override
  String get adminMetadataPeople => 'Ljudi';

  @override
  String get adminMetadataAddGenre => 'Dodajte žanr';

  @override
  String get adminMetadataAddTag => 'Dodaj oznaku';

  @override
  String get adminMetadataAddStudio => 'Dodaj studio';

  @override
  String get adminMetadataAddPerson => 'Dodaj osobu';

  @override
  String get adminMetadataEditPerson => 'Uredi osobu';

  @override
  String get adminMetadataRole => 'Uloga';

  @override
  String get adminMetadataImagePrimary => 'Primarni';

  @override
  String get adminMetadataImageBackdrop => 'Pozadina';

  @override
  String get adminMetadataImageLogo => 'Logotip';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Palac';

  @override
  String get adminMetadataRecursive => 'Rekurzivno';

  @override
  String get adminMetadataProvider => 'Davatelj';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Slika $imageType je ažurirana';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Slika $imageType je prenesena';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Slika $imageType je izbrisana';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Preuzimanje slike nije uspjelo: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Čitanje odabrane slike nije uspjelo';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Prijenos slike nije uspio: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Izbriši sliku $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Ovo uklanja trenutnu sliku iz stavke.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Brisanje slike nije uspjelo: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Odaberite sliku $imageType';
  }

  @override
  String get adminMetadataUpload => 'Prenesi';

  @override
  String get adminMetadataUpdate => 'Ažurirati';

  @override
  String get adminMetadataRemoteImage => 'Udaljena slika';

  @override
  String get adminPluginsInstalled => 'instalirano';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktivan';

  @override
  String get adminPluginsRestart => 'Ponovno pokretanje';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Nijedan dodatak ne odgovara vašem pretraživanju';

  @override
  String get adminPluginsNoneInstalled => 'Nema instaliranih dodataka';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Dostupno ažuriranje: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Ažuriranje dostupno';

  @override
  String get adminPluginsPendingRemoval =>
      'Čeka se uklanjanje nakon ponovnog pokretanja';

  @override
  String get adminPluginsChangesPending => 'Promjene čekaju ponovno pokretanje';

  @override
  String get adminPluginsEnable => 'Omogućiti';

  @override
  String get adminPluginsDisable => 'Onemogući';

  @override
  String get adminPluginsInstallUpdate => 'Instalirajte ažuriranje';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instaliraj ažuriranje (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Nijedan paket ne odgovara vašoj pretrazi';

  @override
  String get adminPluginsCatalogEmpty => 'Nema dostupnih paketa';

  @override
  String adminPluginsInstalling(String name) {
    return '„$name” se instalira...';
  }

  @override
  String get adminPluginDetailExperimental => 'Eksperimentalna integracija';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integracija postavki dodataka još uvijek je eksperimentalna. Neka polja ili izgledi možda se još ne prikazuju ispravno.';

  @override
  String get adminPluginDetailToggle404 =>
      'Promjena dodatka nije uspjela. Poslužitelj nije mogao pronaći ovu verziju dodatka. Pokušajte osvježiti dodatke, a zatim pokušajte ponovno.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Promjena dodatka nije uspjela. Za detalje provjerite zapisnike poslužitelja.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Postavke – $name';
  }

  @override
  String get adminPluginDetailDetails => 'pojedinosti';

  @override
  String get adminPluginDetailDeveloper => 'Razvojni programer';

  @override
  String get adminPluginDetailRepository => 'Spremište';

  @override
  String get adminPluginDetailBundled => 'U paketu';

  @override
  String get adminPluginDetailEnablePlugin => 'Omogući dodatak';

  @override
  String get adminPluginDetailRestartRequired =>
      'Potrebno je ponovno pokretanje poslužitelja kako bi promjene stupile na snagu.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Ovaj će dodatak biti uklonjen nakon ponovnog pokretanja poslužitelja.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ovaj dodatak je neispravan i možda neće raditi ispravno.';

  @override
  String get adminPluginDetailNotSupported =>
      'Trenutna verzija poslužitelja ne podržava ovaj dodatak.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ovaj dodatak je zamijenjen novijom verzijom.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Učitavanje repozitorija nije uspjelo: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Ukloni spremište';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Jeste li sigurni da želite ukloniti „$name”?';
  }

  @override
  String get adminReposRemove => 'Ukloni';

  @override
  String adminReposSaveFailed(String error) {
    return 'Spremanje repozitorija nije uspjelo: $error';
  }

  @override
  String get adminReposEmpty => 'Nema konfiguriranih spremišta';

  @override
  String get adminReposEmptySubtitle =>
      'Dodajte spremište za pregledavanje dostupnih dodataka';

  @override
  String get adminReposUnnamed => '(neimenovano)';

  @override
  String get adminReposEditTitle => 'Uredi spremište';

  @override
  String get adminReposAddTitle => 'Dodaj spremište';

  @override
  String get adminReposUrl => 'URL spremišta';

  @override
  String get adminReposNameHint => 'npr. Jellyfin Stabilan';

  @override
  String get adminPluginSettingsInvalidUrl => 'Nevažeći URL';

  @override
  String get adminGeneralSettingsTitle => 'Opće postavke';

  @override
  String get adminGeneralMetadataLanguage => 'Preferirani jezik metapodataka';

  @override
  String get adminGeneralMetadataLanguageHint => 'npr. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Preferirana zemlja metapodataka';

  @override
  String get adminGeneralMetadataCountryHint => 'npr. SAD, Njemačka, Francuska';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Konkurentnost skeniranja knjižnice';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Ograničenje paralelnog kodiranja slike';

  @override
  String get adminUnknownError => 'Nepoznata greška';

  @override
  String get adminBrowse => 'Pregledaj';

  @override
  String get adminCloseBrowser => 'Zatvori preglednik';

  @override
  String get adminNetworkingTitle => 'umrežavanje';

  @override
  String get adminNetworkingRestartWarning =>
      'Promjene mrežnih postavki mogu zahtijevati ponovno pokretanje poslužitelja.';

  @override
  String get adminNetworkingRemoteAccess => 'Omogući daljinski pristup';

  @override
  String get adminNetworkingPorts => 'luke';

  @override
  String get adminNetworkingHttpPort => 'HTTP priključak';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS priključak';

  @override
  String get adminNetworkingEnableHttps => 'Omogući HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Lokalna mreža';

  @override
  String get adminNetworkingLocalAddresses => 'Adrese lokalne mreže';

  @override
  String get adminNetworkingAddressHint => 'npr. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Poznati proxyji';

  @override
  String get adminNetworkingProxyHint => 'npr. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Bijela lista';

  @override
  String get adminNetworkingBlacklist => 'Crna lista';

  @override
  String get adminNetworkingAddEntry => 'Dodaj unos';

  @override
  String get adminBrandingTitle => 'Brendiranje';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Odricanje od odgovornosti za prijavu';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML prikazan ispod obrasca za prijavu';

  @override
  String get adminBrandingCustomCss => 'Prilagođeni CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Prilagođeni CSS primijenjen na web sučelje';

  @override
  String get adminBrandingEnableSplash => 'Omogući početni zaslon';

  @override
  String get adminBrandingSplashUpload => 'Prenesi sliku';

  @override
  String get adminBrandingSplashUploaded => 'Uvodni zaslon je ažuriran';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Prijenos uvodnog zaslona nije uspio';

  @override
  String get adminBrandingSplashDeleted => 'Uvodni zaslon je uklonjen';

  @override
  String get adminBrandingNoSplash => 'Nema prilagođenog uvodnog zaslona';

  @override
  String get adminPlaybackHwAccel => 'Hardversko ubrzanje';

  @override
  String get adminPlaybackHwAccelLabel => 'Hardversko ubrzanje';

  @override
  String get adminPlaybackEnableHwEncoding => 'Omogući hardversko kodiranje';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Omogući hardversko dekodiranje za:';

  @override
  String get adminPlaybackQsvDevice => 'QSV uređaj';

  @override
  String get adminPlaybackEnhancedNvdec => 'Omogući poboljšani NVDEC dekoder';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Preferiraj izvorni hardverski dekoder sustava';

  @override
  String get adminPlaybackColorDepth => 'Dubina boje hardverskog dekodiranja';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bitno HEVC dekodiranje';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bitno VP9 dekodiranje';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bitno dekodiranje';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'HEVC RExt 12-bitno dekodiranje';

  @override
  String get adminPlaybackHwEncodingSection => 'Hardversko kodiranje';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Dopusti HEVC kodiranje';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Dopusti AV1 kodiranje';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Omogući Intel H.264 koder niske potrošnje';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Omogući Intel HEVC koder niske potrošnje';

  @override
  String get adminPlaybackToneMapping => 'Mapiranje tonova';

  @override
  String get adminPlaybackEnableTonemapping => 'Omogući mapiranje tonova';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Omogući VPP mapiranje tonova';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Omogući VideoToolbox mapiranje tonova';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritam mapiranja tonova';

  @override
  String get adminPlaybackTonemappingMode => 'Način mapiranja tonova';

  @override
  String get adminPlaybackTonemappingRange => 'Raspon mapiranja tonova';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturacija mapiranja tonova';

  @override
  String get adminPlaybackTonemappingPeak =>
      'Vršna vrijednost mapiranja tonova';

  @override
  String get adminPlaybackTonemappingParam => 'Parametar mapiranja tonova';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Svjetlina VPP mapiranja tonova';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Kontrast VPP mapiranja tonova';

  @override
  String get adminPlaybackPresetsQuality => 'Predlošci i kvaliteta';

  @override
  String get adminPlaybackEncoderPreset => 'Predložak kodera';

  @override
  String get adminPlaybackH264Crf => 'CRF za H.264 kodiranje';

  @override
  String get adminPlaybackH265Crf => 'CRF za H.265 (HEVC) kodiranje';

  @override
  String get adminPlaybackDeinterlaceMethod =>
      'Metoda uklanjanja isprepletenosti';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Udvostruči brzinu kadrova pri uklanjanju isprepletenosti';

  @override
  String get adminPlaybackAudioSection => 'Zvuk';

  @override
  String get adminPlaybackEnableAudioVbr => 'Omogući VBR kodiranje zvuka';

  @override
  String get adminPlaybackDownmixBoost => 'Pojačanje downmiksa zvuka';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritam stereo downmiksa';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Najveća veličina reda za muxanje';

  @override
  String get adminPlaybackAutoOption => 'Automatski';

  @override
  String get adminPlaybackEncoding => 'Kodiranje';

  @override
  String get adminPlaybackEncodingThreads => 'Kodiranje niti';

  @override
  String get adminPlaybackFallbackFont => 'Omogući rezervni font';

  @override
  String get adminPlaybackFallbackFontPath => 'Putanja zamjenskog fonta';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'audio knjige';

  @override
  String get adminResumeMinAudiobookPct =>
      'Minimalni postotak nastavka audioknjige';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Maksimalni postotak nastavka audioknjige';

  @override
  String get adminStreamingBitrateLimit =>
      'Ograničenje brzine prijenosa udaljenog klijenta (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Ostavite prazno ili 0 za neograničeno';

  @override
  String get adminTrickplayHwAccel => 'Omogući hardversko ubrzanje';

  @override
  String get adminTrickplayHwEncoding => 'Omogući hardversko kodiranje';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Omogući ekstrakciju samo ključnih okvira';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle => 'Brže, ali niže točnosti';

  @override
  String get adminTrickplayNonBlocking => 'Neblokiranje';

  @override
  String get adminTrickplayBlocking => 'Blokiranje';

  @override
  String get adminTrickplayPriorityHigh => 'visoko';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Iznad normale';

  @override
  String get adminTrickplayPriorityNormal => 'Normalan';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Ispod normale';

  @override
  String get adminTrickplayPriorityIdle => 'besposlen';

  @override
  String get adminTrickplayImageSettings => 'Postavke slike';

  @override
  String get adminTrickplayInterval => 'Interval (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Koliko često snimati okvire';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Širine piksela odvojene zarezima (npr. 320)';

  @override
  String get adminTrickplayQuality => 'Kvaliteta';

  @override
  String get adminTrickplayQScale => 'Ljestvica kvalitete';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Niže vrijednosti = bolja kvaliteta, veće datoteke';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kvaliteta';

  @override
  String get adminTrickplayProcessing => 'Obrada';

  @override
  String get adminTasksEmpty => 'Nisu pronađeni zakazani zadaci';

  @override
  String get adminTasksNoFilterMatch =>
      'Nijedan zadatak ne odgovara trenutnom filtru';

  @override
  String get adminTaskCancelling => 'Otkazivanje...';

  @override
  String get adminTaskRunning => 'Trčanje...';

  @override
  String get adminTaskNeverRun => 'Nikad ne trči';

  @override
  String get adminTaskStop => 'Zaustavi';

  @override
  String get adminRunningTasks => 'Zadaci u tijeku';

  @override
  String get adminTaskRun => 'Trčanje';

  @override
  String get adminTaskDetailLastExecution => 'Posljednja egzekucija';

  @override
  String get adminTaskDetailStarted => 'Započelo';

  @override
  String get adminTaskDetailEnded => 'Završeno';

  @override
  String get adminTaskDetailDuration => 'Trajanje';

  @override
  String get adminTaskDetailErrorLabel => 'Greška:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Svaki dan u $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Svaki $day u $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Svakih $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Prilikom pokretanja aplikacije';

  @override
  String get adminTaskTriggerTypeDaily => 'Dnevno';

  @override
  String get adminTaskTriggerTypeWeekly => 'Tjedni';

  @override
  String get adminTaskTriggerTypeInterval => 'U intervalu';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Svaki sat';

  @override
  String get adminTaskTriggerEvery6Hours => 'Svakih 6 sati';

  @override
  String get adminTaskTriggerEvery12Hours => 'Svakih 12 sati';

  @override
  String get adminTaskTriggerEvery24Hours => 'Svaka 24 sata';

  @override
  String get adminTaskTriggerEvery2Days => 'Svaka 2 dana';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sati',
      few: '$count sata',
      one: '$count sat',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Vrijeme';

  @override
  String get adminTaskTriggerNoLimit => 'Bez ograničenja';

  @override
  String get adminActivityJustNow => 'Upravo sada';

  @override
  String get adminActivityLastHour => 'Zadnji sat';

  @override
  String get adminActivityToday => 'Danas';

  @override
  String get adminActivityYesterday => 'Jučer';

  @override
  String get adminActivityOlder => 'Starije';

  @override
  String adminActivityDaysAgo(int days) {
    return 'prije $days d';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return 'prije $hours h';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'prije $minutes min';
  }

  @override
  String get adminActivityNow => 'sada';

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
    return '$day.$month.';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigurirajte generiranje trickplay slike za pretpregled sličica pretraživanja.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Javni HTTPS priključak';

  @override
  String get adminNetworkingBaseUrl => 'Osnovni URL';

  @override
  String get adminNetworkingBaseUrlHint => 'npr. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Javni HTTP port';

  @override
  String get adminNetworkingRequireHttps => 'Zahtijevaj HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Preusmjeri sve udaljene zahtjeve na HTTPS. Nema učinka ako poslužitelj nema valjani certifikat.';

  @override
  String get adminNetworkingCertPassword => 'Lozinka certifikata';

  @override
  String get adminNetworkingIpSettings => 'IP postavke';

  @override
  String get adminNetworkingEnableIpv4 => 'Omogući IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Omogući IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Omogući automatsko mapiranje portova';

  @override
  String get adminNetworkingLocalSubnets => 'LAN mreže';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Popis IP adresa ili CIDR podmreža koje se smatraju dijelom lokalne mreže, odvojenih zarezom ili novim redom.';

  @override
  String get adminNetworkingPublishedUris => 'Objavljeni URI-ji poslužitelja';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Mapirajte podmrežu ili adresu na objavljeni URL, npr. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Put potvrde';

  @override
  String get adminNetworkingRemoteIpFilter => 'Udaljeni IP filtar';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Udaljeni IP filter';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API uređaj';

  @override
  String get adminPlaybackAutomatic => '0 = automatski';

  @override
  String get adminPlaybackTranscodeTempPath => 'Privremeni put transkodiranja';

  @override
  String get adminPlaybackSegmentDeletion => 'Dopusti brisanje segmenta';

  @override
  String get adminPlaybackSegmentKeep => 'Zadržavanje segmenta (sekunde)';

  @override
  String get adminPlaybackThrottleBuffering => 'Prigušni međuspremnik';

  @override
  String get adminPlaybackThrottleDelay => 'Odgoda ograničavanja (sekunde)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Dopusti izdvajanje titlova u hodu';

  @override
  String get adminResumeMinPct => 'Minimalni postotak životopisa';

  @override
  String get adminResumeMinPctSubtitle =>
      'Sadržaj se mora reproducirati iznad ovog postotka da bi se sačuvao napredak';

  @override
  String get adminResumeMaxPct => 'Maksimalni postotak životopisa';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Nakon tog postotka sadržaj se smatra potpuno reproduciranim';

  @override
  String get adminResumeMinDuration => 'Minimalno trajanje nastavka (sekunde)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Stavke kraće od ovoga ne mogu se nastaviti';

  @override
  String get adminTrickplayScanBehavior => 'Ponašanje skeniranja';

  @override
  String get adminTrickplayProcessPriority => 'Prioritet procesa';

  @override
  String get adminTrickplayTileWidth => 'Širina pločice';

  @override
  String get adminTrickplayTileHeight => 'Visina pločice';

  @override
  String get adminTrickplayProcessThreads => 'Procesne niti';

  @override
  String get adminTrickplayWidthResolutions => 'Razlučivost širine';

  @override
  String get adminMetadataDefault => 'Zadano';

  @override
  String get adminMetadataContentTypeUpdated => 'Vrsta sadržaja ažurirana';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Ažuriranje vrste sadržaja nije uspjelo: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Prag sporog odgovora (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Omogući upozorenja o sporim odgovorima';

  @override
  String get adminGeneralQuickConnect => 'Omogući Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Poslužitelj';

  @override
  String get adminGeneralSectionMetadata => 'Metapodaci';

  @override
  String get adminGeneralSectionPaths => 'Putanje';

  @override
  String get adminGeneralSectionPerformance => 'Performanse';

  @override
  String get adminGeneralCachePath => 'Put predmemorije';

  @override
  String get adminGeneralMetadataPath => 'Put metapodataka';

  @override
  String get adminGeneralServerName => 'Naziv poslužitelja';

  @override
  String get adminGeneralDisplayLanguage => 'Željeni jezik prikaza';

  @override
  String get adminSettingsLoadFailed => 'Učitavanje postavki nije uspjelo';

  @override
  String get adminDiscover => 'Otkriti';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Ažuriranje mapiranja nije uspjelo: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Vremensko ograničenje: $duration';
  }

  @override
  String get folders => 'mape';

  @override
  String get libraries => 'Biblioteke';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay onemogućeno';

  @override
  String get syncPlayDisabledMessage =>
      'Omogućite SyncPlay u postavkama za korištenje sinkronizirane reprodukcije.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Poslužitelj nije podržan';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay zahtijeva Jellyfin poslužitelj. Trenutačni poslužitelj to ne podržava.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Grupa';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay grupa';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# sudionika',
      few: '# sudionika',
      one: '# sudionik',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Zanemarite čekanje';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Nemojte zadržavati grupu dok ovaj uređaj radi međuspremnik';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Nastavite lokalno bez čekanja sporih članova';

  @override
  String get syncPlayRepeat => 'Ponoviti';

  @override
  String get syncPlayRepeatOne => 'Jedan';

  @override
  String get syncPlayShuffleModeShuffled => 'Promiješano';

  @override
  String get syncPlayShuffleModeSorted => 'Poredano';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sinkroniziraj trenutni red čekanja za reprodukciju';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Zamijenite grupni red čekanja onim što se reproducira lokalno';

  @override
  String get syncPlayLeaveGroup => 'Napusti grupu';

  @override
  String get syncPlayGroupQueue => 'Skupni red';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Stavka $index';
  }

  @override
  String get syncPlayPlayNow => 'Igrajte sada';

  @override
  String get syncPlayCreateNewGroup => 'Stvorite novu grupu';

  @override
  String get syncPlayGroupName => 'Naziv grupe';

  @override
  String get syncPlayDefaultGroupName => 'Moja SyncPlay grupa';

  @override
  String get syncPlayCreateGroup => 'Stvori grupu';

  @override
  String get syncPlayAvailableGroups => 'Dostupne grupe';

  @override
  String get syncPlayNoGroupsAvailable => 'Nema dostupnih grupa';

  @override
  String get syncPlayJoinGroupQuestion => 'Pridružite se grupi SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Pridruživanje grupi SyncPlay može zamijeniti vaš trenutni red reprodukcije. Nastaviti?';

  @override
  String get syncPlayJoin => 'Pridruži se';

  @override
  String get syncPlayStateIdle => 'besposlen';

  @override
  String get syncPlayStateWaiting => 'Čekanje';

  @override
  String get syncPlayStatePaused => 'Pauzirano';

  @override
  String get syncPlayStatePlaying => 'Igranje';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName se pridružio/la SyncPlay grupi';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName je napustio/la SyncPlay grupu';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay pristup odbijen';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Nemate pristup jednoj ili više stavki u ovoj SyncPlay grupi. Zamolite vlasnika grupe da potvrdi dopuštenja knjižnice ili odabere drugi red čekanja.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Sinkronizacija reprodukcije s grupom $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Glasovno pretraživanje nije dostupno.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Videozapis se nije pokrenuo';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Ovaj Dolby Vision videozapis nije se pokrenuo na ovom uređaju. Pokušati ponovno s verzijom izrađenom za ovaj uređaj?';

  @override
  String get retryWithTranscode => 'Reproduciraj kompatibilnu verziju';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Nije podržano';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Ovaj uređaj ne može izravno prikazati Dolby Vision. Reproducirajte videozapis u HDR10 ili reproducirajte verziju izrađenu za ovaj uređaj.';

  @override
  String get rememberMyChoice => 'Upamti moj izbor';

  @override
  String get playHdr10Fallback => 'Igrajte HDR10 zamjenu';

  @override
  String get requestTranscode => 'Reproduciraj kompatibilnu verziju';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# redova otkriveno',
      few: '# reda otkrivena',
      one: '# red otkriven',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Vidi sve';

  @override
  String get noItems => 'Nema predmeta';

  @override
  String get switchUser => 'Promjena korisnika';

  @override
  String get remoteControl => 'Daljinski upravljač';

  @override
  String get mediaBarLoading => 'Učitavanje medijske trake...';

  @override
  String get mediaBarError => 'Medijska traka nije se uspjela učitati';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Povezan na internet, ali trenutni poslužitelj nije dostupan.';

  @override
  String get offlineNoInternet =>
      'Vi ste izvan mreže. Dostupan je samo preuzeti sadržaj.';

  @override
  String get offlineFileNotAvailable => 'Datoteka nije dostupna';

  @override
  String get offlineSwitchServer => 'Promjena poslužitelja';

  @override
  String get offlineSavedMedia => 'Spremljeni mediji';

  @override
  String get offlineBannerTitle => 'Izvan mreže ste';

  @override
  String get offlineBannerSubtitle => 'Prikazuju se vaša preuzimanja';

  @override
  String get offlineBannerAction => 'Preuzimanja';

  @override
  String get serverUnreachableBannerTitle => 'Poslužitelj nije dostupan';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Reprodukcija iz preuzimanja dok se ne vrati';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Udaljena reprodukcija';

  @override
  String castControlFailed(String error) {
    return 'Cast kontrola nije uspjela: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Kontrole – $kind';
  }

  @override
  String get castDeviceVolume => 'Glasnoća uređaja';

  @override
  String get castVolumeUnavailable => 'Nedostupan';

  @override
  String castStopKind(String kind) {
    return 'Zaustavi $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'titlovi';

  @override
  String get pinConfirmTitle => 'Potvrdite PIN';

  @override
  String get pinSetTitle => 'Postavite PIN';

  @override
  String get pinEnterTitle => 'Unesite PIN';

  @override
  String get pinReenterToConfirm => 'Ponovno unesite svoj PIN za potvrdu';

  @override
  String pinEnterNDigit(int length) {
    return 'Unesite $length-znamenkasti PIN';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Unesite svoj $length-znamenkasti PIN';
  }

  @override
  String get pinIncorrect => 'Netočan PIN';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN-ovi se ne podudaraju';

  @override
  String get pinForgot => 'Zaboravili ste PIN?';

  @override
  String get pinClear => 'Očisti';

  @override
  String get pinBackspace => 'Brisanje';

  @override
  String get quickConnectAuthorized => 'Zahtjev za Quick Connect je odobren.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect kôd nije valjan ili je istekao.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect nije podržan na ovom poslužitelju.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Autorizacija Quick Connect koda nije uspjela.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect je onemogućen na ovom poslužitelju.';

  @override
  String get quickConnectForbidden =>
      'Vaš račun ne može odobriti ovaj Quick Connect zahtjev.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect kôd nije pronađen. Pokušajte s novim kodom.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect nije uspio: $message';
  }

  @override
  String get quickConnectEnterCode => 'Unesite šifru';

  @override
  String get quickConnectAuthorize => 'Ovlastiti';

  @override
  String remoteCommandFailed(String error) {
    return 'Naredba nije uspjela: $error';
  }

  @override
  String get remoteControlTitle => 'Daljinski upravljač';

  @override
  String get remoteFailedToLoadSessions => 'Učitavanje sesija nije uspjelo';

  @override
  String get remoteNoSessions => 'Nema kontroliranih sesija';

  @override
  String get remoteStartPlayback => 'Pokrenite reprodukciju na drugom uređaju';

  @override
  String get unknownUser => 'Nepoznato';

  @override
  String get unknownItem => 'Nepoznato';

  @override
  String get remoteNothingPlaying => 'Ništa se ne reproducira na ovoj sesiji';

  @override
  String get castingStarted => 'Emitiranje je započelo na odabranom uređaju';

  @override
  String castingFailed(String error) {
    return 'Pokretanje Casta nije uspjelo: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Nema dostupnih daljinskih uređaja za reprodukciju.';

  @override
  String get noRemoteDevicesIos =>
      'Nema dostupnih daljinskih uređaja za reprodukciju.\n\nNa iOS-u ciljevi AirPlay mogu biti nedostupni u simulatoru.';

  @override
  String get trackActionPlayNext => 'Igraj dalje';

  @override
  String get trackActionAddToQueue => 'Dodaj u red čekanja';

  @override
  String get trackActionAddToPlaylist => 'Dodaj na popis za reprodukciju';

  @override
  String get trackActionCancelDownload => 'Odustani od preuzimanja';

  @override
  String get trackActionDeleteFromPlaylist =>
      'Izbriši s popisa za reprodukciju';

  @override
  String get trackActionMoveUp => 'Pomakni se gore';

  @override
  String get trackActionMoveDown => 'Pomakni dolje';

  @override
  String get trackActionRemoveFromFavorites => 'Ukloni iz Favorita';

  @override
  String get trackActionAddToFavorites => 'Dodaj u favorite';

  @override
  String get trackActionGoToAlbum => 'Idite na Album';

  @override
  String get trackActionGoToArtist => 'Idite na Umjetnik';

  @override
  String trackActionDownloading(String name) {
    return 'Preuzimanje: $name...';
  }

  @override
  String get trackActionDeletedFile => 'Izbrisana preuzeta datoteka';

  @override
  String get trackActionDeleteFileFailed =>
      'Nije moguće izbrisati preuzetu datoteku';

  @override
  String get shuffleBy => 'Nasumično po';

  @override
  String get shuffleSelectLibrary => 'Odaberite Knjižnica';

  @override
  String get shuffleSelectGenre => 'Odaberite žanr';

  @override
  String get shuffleLibrary => 'Biblioteka';

  @override
  String get shuffleGenre => 'Žanr';

  @override
  String get shuffleNoLibraries => 'Nema dostupnih kompatibilnih biblioteka.';

  @override
  String get shuffleNoGenres =>
      'Nema pronađenih žanrova za ovaj način nasumične reprodukcije.';

  @override
  String get posterDisplayTitle => 'Prikaz';

  @override
  String get posterImageType => 'Vrsta slike';

  @override
  String get imageTypePoster => 'Plakat';

  @override
  String get imageTypeThumbnail => 'Sličica';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed =>
      'Dodavanje na popis za reprodukciju nije uspjelo';

  @override
  String get playlistCreateFailed =>
      'Izrada popisa za reprodukciju nije uspjela';

  @override
  String get playlistNew => 'Novi popis za reprodukciju';

  @override
  String get playlistCreate => 'Stvoriti';

  @override
  String get playlistCreateNew => 'Stvori novi popis za reprodukciju';

  @override
  String get playlistNoneFound => 'Nema pronađenih popisa za reprodukciju';

  @override
  String get addToPlaylist => 'Dodaj na popis za reprodukciju';

  @override
  String get lyricsNotAvailable => 'Nema dostupnih pjesama';

  @override
  String get upNext => 'Sljedeće';

  @override
  String get playNext => 'Igraj dalje';

  @override
  String get stillWatchingContent => 'Reprodukcija je pauzirana. Još gledaš?';

  @override
  String get stillWatchingStop => 'Zaustavi';

  @override
  String get stillWatchingContinue => 'Nastaviti';

  @override
  String skipSegment(String segment) {
    return 'Preskoči $segment';
  }

  @override
  String get liveTv => 'TV uživo';

  @override
  String get continueWatchingAndNextUp => 'Nastavite s gledanjem i sljedeće';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Preuzimanje $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Preuzimanje: $fileName';
  }

  @override
  String get nextEpisode => 'Sljedeća epizoda';

  @override
  String get moreFromThisSeason => 'Više iz ove sezone';

  @override
  String get playerTooltipPlaybackSpeed => 'Brzina reprodukcije';

  @override
  String get playerTooltipCastControls => 'Kontrole cast';

  @override
  String get playerTooltipPlaybackQuality => 'Brzina prijenosa';

  @override
  String get playerTooltipEnterFullscreen => 'Otvori cijeli zaslon';

  @override
  String get playerTooltipExitFullscreen => 'Izađi iz cijelog zaslona';

  @override
  String get playerTooltipFloatOnTop => 'Lebdi na vrhu';

  @override
  String get playerTooltipExitFloatOnTop => 'Onemogući plutanje na vrhu';

  @override
  String get playerTooltipLockLandscape => 'Zaključaj pejzaž';

  @override
  String get playerTooltipUnlockOrientation => 'Dopusti rotaciju';

  @override
  String get playerTooltipPrevious => 'Prethodno';

  @override
  String get playerTooltipSeekBack => 'Traži natrag';

  @override
  String get playerTooltipSeekForward => 'Traži naprijed';

  @override
  String get contextMenuMarkWatched => 'Označi kao gledano';

  @override
  String get contextMenuMarkUnwatched => 'Označi kao negledano';

  @override
  String get contextMenuAddToFavorites => 'Dodaj u favorite';

  @override
  String get contextMenuRemoveFromFavorites => 'Ukloni iz Favorita';

  @override
  String get contextMenuGoToSeries => 'Idite na Serije';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Sakrij iz odjeljka „Nastavite s gledanjem”';

  @override
  String get contextMenuHideFromNextUp => 'Sakrij iz odjeljka „Sljedeći”';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Dodaj u kolekciju';

  @override
  String get settingsAdministrationSubtitle =>
      'Pristupite administracijskoj ploči poslužitelja';

  @override
  String get settingsAccountSecurity => 'Račun i sigurnost';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Autentifikacija, PIN kod i roditeljski nadzor';

  @override
  String get settingsPersonalization => 'Personalizacija';

  @override
  String get settingsPersonalizationSubtitle =>
      'Tema, navigacija, početni redovi i vidljivost knjižnice';

  @override
  String get settingsDynamicContent => 'Dinamički sadržaj';

  @override
  String get settingsDynamicContentSubtitle =>
      'Medijska traka i vizualni slojevi';

  @override
  String get settingsPlaybackSyncplay => 'Reprodukcija i SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Audio/video postavke, titlovi, preuzimanja i SyncPlay kontrole';

  @override
  String get settingsIntegrationsSubtitle =>
      'Sinkronizacija postavki, „Otkriti”, ocjene i više';

  @override
  String get settingsAboutSubtitle =>
      'Verzija aplikacije, pravne informacije i krediti';

  @override
  String get settingsAuthenticationSection => 'AVENTIFIKACIJA';

  @override
  String get settingsSortServersBy => 'Poredaj poslužitelje po';

  @override
  String get settingsLastUsed => 'Zadnje korišteno';

  @override
  String get settingsAlphabetical => 'Abecedno';

  @override
  String get settingsConnectionSection => 'VEZA';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Dopusti samopotpisane certifikate';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Vjeruj poslužiteljima koji koriste samopotpisane certifikate ili certifikate privatnog CA-a. Omogućite samo za poslužitelje koje kontrolirate. Ovime se onemogućuje provjera certifikata za sve veze.';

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
  String get settingsPrivacyAndSafetySection => 'PRIVATNOST I SIGURNOST';

  @override
  String get settingsBlockedRatings => 'Blokirane ocjene';

  @override
  String get settingsGeneralStyle => 'Opći stil';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Tematski naglasci, pozadine, indikatori praćenja i tematska glazba';

  @override
  String get settingsDetailsScreen => 'Zaslon s detaljima';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Stil, zamućenje pozadine i ponašanje kartica';

  @override
  String get settingsHomePage => 'Početna stranica';

  @override
  String get settingsHomePageSubtitle =>
      'Sekcije, vrste slika, preklapanja i pregledi medija';

  @override
  String get settingsLibrariesSubtitle =>
      'Vidljivost knjižnice, prikaz mape i ponašanje na više poslužitelja';

  @override
  String get settingsTwentyFourHourClock => '24-satni sat';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Koristite 24-satno formatiranje vremena gdje god se prikazuje sat';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Prikaži gumb za nasumično odabiranje na navigacijskoj traci';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Prikaži gumb žanrova u navigacijskoj traci';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Prikaži gumb favorita na navigacijskoj traci';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Prikaži gumb knjižnica na navigacijskoj traci';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Prikaži gumb „Otkriti” u navigacijskoj traci';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Uvijek prikaži tekstualne natpise u gornjoj navigacijskoj traci';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Promjena vidljivosti početne stranice po knjižnici. Ponovno pokrenite Moon TV kako bi promjene stupile na snagu.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Medijska traka i lokalni pregledi';

  @override
  String get settingsVisualOverlays => 'Vizualni slojevi';

  @override
  String get settingsSeasonalSurprise => 'Sezonsko iznenađenje';

  @override
  String get settingsMetadataAndRatings => 'Metapodaci i ocjene';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase omogućuje integracije na strani poslužitelja uključujući dodatne izvore ocjenjivanja, zahtjeve putem „Otkriti” i sinkronizirane postavke.';

  @override
  String get settingsOfflineDownloads => 'Izvanmrežna preuzimanja';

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
  String get settingsHigh => 'visoko';

  @override
  String get settingsLow => 'Niska';

  @override
  String get settingsCustomPath => 'Prilagođeni put';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Unesite putanju mape za preuzimanje';

  @override
  String get settingsConcurrentDownloads => 'Istodobna preuzimanja';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Maksimalan broj stavki za preuzimanje odjednom.';

  @override
  String get settingsAppInfo => 'INFORMACIJE O APLIKACIJI';

  @override
  String get settingsJoinDiscord => 'Pridružite se Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Razgovarajte sa zajednicom';

  @override
  String get settingsJoinTheDiscord => 'Pridružite se Discord';

  @override
  String get settingsSupportMoonfin => 'Podrška Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Počastite razvojnog programera kavom';

  @override
  String get settingsLegal => 'PRAVNO';

  @override
  String get settingsLicenses => 'Licence';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Obavijesti o licenci otvorenog koda';

  @override
  String get settingsPrivacyPolicy => 'Politika privatnosti';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kako Moon TV rukuje vašim podacima';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Provjerite ima li ažuriranja';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Provjerite najnovije izdanje Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Pokreće Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# licencnih obavijesti',
      few: '# licencne obavijesti',
      one: '# licencna obavijest',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Nasumično filtar vrste sadržaja';

  @override
  String get settingsVideoPlaybackPreferences => 'Postavke video reprodukcije';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Osnovni video mehanizam i postavke kvalitete strujanja';

  @override
  String get settingsAudioPreferences => 'Postavke zvuka';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Audio zapisi, obrada i opcije prolaza';

  @override
  String get settingsAutomationAndQueue => 'Automatizacija i čekanje';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automatizirana reprodukcija i sekvenciranje';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Kvaliteta preuzimanja, ograničenja pohrane i veličina čekanja';

  @override
  String get settingsSyncplaySubtitle =>
      'Logika sinkronizacije za grupne sesije';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Specijalizirane značajke igrača. Koristite s oprezom jer neke opcije mogu uzrokovati probleme s reprodukcijom';

  @override
  String get settingsSkipIntrosAndOutros => 'Preskočiti Intros i Outros?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Odbrojavanje medijskog segmenta';

  @override
  String get settingsProgressBar => 'Traka napretka';

  @override
  String get settingsTimer => 'Odbrojavanje';

  @override
  String get settingsBoth => 'Oba';

  @override
  String get settingsNone => 'Ništa';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Brzi korisnik';

  @override
  String get settingsSkip => 'Preskočiti';

  @override
  String get settingsDoNothing => 'Ne čini ništa';

  @override
  String get settingsMaxBitrateDescription =>
      'Ograničite brzinu protoka. Sve iznad toga bit će pretvoreno kako bi odgovaralo.';

  @override
  String get settingsMaxResolutionDescription =>
      'Ograničite maksimalnu rezoluciju koju će reproduktor zahtijevati. Sve oštrije bit će pretvoreno na tu rezoluciju.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kako bi video trebao biti skaliran da odgovara zaslonu.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Mehanizam za reprodukciju (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Odaberite zadani mehanizam za reprodukciju na Android TV uređajima. Promjene se primjenjuju na sljedeću sesiju reprodukcije.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (preporučeno)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (nasljeđe)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Zamjena';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Ponašanje za Dolby Vision naslove na uređajima bez Dolby Vision dekodiranja.';

  @override
  String get settingsAskEachTime => 'Pitajte svaki put';

  @override
  String get settingsPreferHdr10Fallback => 'Radije HDR10 rezervni';

  @override
  String get settingsPreferServerTranscode => 'Preferiraj kompatibilnu verziju';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profil 7 Izravna igra';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Kontrolira hoće li Dolby Vision streamovi sloja poboljšanja profila 7 usmjeravati reprodukciju.';

  @override
  String get settingsAutoAftkrtEnabled => 'Automatski (AFTKRT omogućen)';

  @override
  String get settingsEnabledOnThisDevice => 'Omogućeno na ovom uređaju';

  @override
  String get settingsDisabledPreferTranscode =>
      'Onemogućeno (radije transkodiranje)';

  @override
  String get settingsResumeRewindDescription =>
      'Prilikom nastavka reprodukcije (od Nastavi gledanja ili stranice s medijskom stavkom), koliko sekundi treba premotati unatrag?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kada nastavljate reprodukciju nakon pritiska na gumb za pauzu, koliko sekundi treba premotati unatrag?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Koliko sekundi za skok unatrag nakon pritiska tipke za premotavanje unatrag.';

  @override
  String get settingsOneSecond => '1 sekunda';

  @override
  String get settingsThreeSeconds => '3 sekunde';

  @override
  String get settingsFortyFiveSeconds => '45 sekundi';

  @override
  String get settingsSixtySeconds => '60 sekundi';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Za koliko sekundi skočiti unaprijed nakon pritiska na gumb za brzo premotavanje.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 na vanjski dekoder';

  @override
  String get settingsCinemaMode => 'Kino način';

  @override
  String get settingsCinemaModeSubtitle =>
      'Reproducirajte najave/prijave prije glavne značajke';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Prošireno prikazuje punu karticu sa slikom i opisom epizode. Minimalno prikazuje kompaktni sloj odbrojavanja. Onemogućeno u potpunosti skriva upit.';

  @override
  String get settingsShort => 'Kratak';

  @override
  String get settingsLong => 'dugo';

  @override
  String get settingsVeryLong => 'Vrlo dugo';

  @override
  String get settingsVideoStartDelay => 'Odgoda početka videa';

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
  String get settingsLiveTvDirect => 'TV uživo uživo';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Omogućite izravnu reprodukciju za TV uživo';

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
  String get settingsOpenGroups => 'Otvori Grupe';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Stvorite, pridružite se ili upravljajte SyncPlay grupama';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Omogućeno';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Omogući značajke grupnog gledanja';

  @override
  String get settingsSyncplayButton => 'SyncPlay Gumb';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Prikaži gumb SyncPlay na navigacijskoj traci';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Napredna korekcija';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Omogući preciznu logiku sinkronizacije';

  @override
  String get settingsSyncplaySyncCorrection => 'Ispravak sinkronizacije';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Automatski prilagodi reprodukciju kako bi ostala sinkronizirana';

  @override
  String get settingsSyncplaySpeedToSync => 'Brzina sinkronizacije';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Koristite podešavanje brzine reprodukcije za sinkronizaciju';

  @override
  String get settingsSyncplaySkipToSync => 'Preskoči na sinkronizaciju';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Koristite traženje za sinkronizaciju';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimalna brzina kašnjenja';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Odgoda maksimalne brzine';

  @override
  String get settingsSyncplaySpeedDuration => 'Brzina Trajanje';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Minimalno kašnjenje preskakanja';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Dodatni pomak';

  @override
  String get onNow => 'Sada uključeno';

  @override
  String get collections => 'Zbirke';

  @override
  String get lastPlayed => 'Zadnje igrano';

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
    return 'Nedavno objavljeno – $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Automatski pusti sljedeću epizodu';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Automatski pusti sljedeću epizodu kada je dostupna.';

  @override
  String get skipSilenceTitle => 'Preskoči tišinu';

  @override
  String get skipSilenceSubtitle =>
      'Automatski preskoči tihe dijelove zvuka kada ih stream podržava.';

  @override
  String get allowExternalAudioEffectsTitle => 'Dopusti vanjske zvučne efekte';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Dopusti aplikacijama za ekvilizaciju i efekte (npr. Wavelet) povezivanje s Media3 sesijama reprodukcije.';

  @override
  String get disableTunnelingTitle => 'Onemogući tuneliranje';

  @override
  String get disableTunnelingSubtitle =>
      'Prisili reprodukciju bez tuneliranja. Korisno na uređajima s prekidima zvuka/videa pri tuneliranju.';

  @override
  String get enableTunnelingTitle => 'Omogući tuneliranje';

  @override
  String get enableTunnelingSubtitle =>
      'Napredno. Usmjerava zvuk i video kroz povezani hardverski put. Zadano isključeno jer na nekim uređajima uzrokuje ispadanje zvuka/videa.';

  @override
  String get mapDolbyVisionP7Title => 'Mapiraj Dolby Vision profil 7 u HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Reproduciraj Dolby Vision profil 7 streamove kao HDR10-kompatibilni HEVC na uređajima bez DV-a.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Koristi ugrađene stilove titlova';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Primijeni boje, fontove i položaj ugrađene u zapis titlova. Isključite kako biste umjesto toga koristili vlastite postavke stila titlova.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Koristi ugrađene veličine fonta titlova';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Primijeni preporuke veličine fonta ugrađene u zapis titlova. Isključite kako biste koristili veličinu titlova iz vlastitih postavki stila.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Prikaži detalje medija';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Prikaži detalje odabrane stavke na vrhu stranica biblioteke.';

  @override
  String get hideBackdropsInLibraries =>
      'Sakriti pozadinske slike pri pregledavanju?';

  @override
  String get useDetailedSubHeadings => 'Koristi detaljne podnaslove';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Prikaži detaljan ili minimalan podred na stranicama biblioteke.';

  @override
  String get savedThemesDeleteDialogTitle => 'Izbrisati spremljenu temu?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Ukloniti „$themeName” iz predmemorije ovog uređaja?';
  }

  @override
  String get themeStore => 'Trgovina tema';

  @override
  String get themeStoreSubtitle => 'Pregledajte i spremite teme zajednice';

  @override
  String get themeStoreDescription =>
      'Spremite temu kako biste je koristili kao i ostale spremljene teme.';

  @override
  String get themeStoreEmpty => 'Trenutno nema dostupnih tema.';

  @override
  String get themeStoreLoadFailed =>
      'Učitavanje Trgovine tema nije uspjelo. Provjerite vezu i pokušajte ponovno.';

  @override
  String get themeStoreSave => 'Spremi';

  @override
  String get themeStoreSaveAndApply => 'Spremi i primijeni';

  @override
  String get themeStoreSaved => 'Spremljeno';

  @override
  String get themeStoreInvalidMessage => 'Ovu temu nije bilo moguće učitati.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Spremljeno: „$themeName”.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '„$themeName” je izbrisana s ovog uređaja.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Nije moguće izbrisati „$themeName”.';
  }

  @override
  String get savedThemesTitle => 'Spremljene teme';

  @override
  String get savedThemesDescription =>
      'Ovo su teme preuzete s trenutnog poslužitelja. Brisanjem se uklanja samo ova lokalna kopija.';

  @override
  String get savedThemesEmpty =>
      'Za ovaj poslužitelj nisu pronađene spremljene teme.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Trenutno aktivna';
  }

  @override
  String get savedThemesDeleteTooltip => 'Izbriši spremljenu temu';

  @override
  String get savedThemesManageSubtitle =>
      'Upravljajte temama preuzetima na ovaj uređaj';

  @override
  String get themeEditor => 'Uređivač tema';

  @override
  String get themeEditorSubtitle =>
      'Otvorite Moonfin Uređivač tema u pregledniku';

  @override
  String get homeScreen => 'Početni zaslon';

  @override
  String get bottomBar => 'Donja traka';

  @override
  String get homeRowsStyleClassic => 'Klasični';

  @override
  String get homeRowsStyleModern => 'Moderni';

  @override
  String get homeRowsSection => 'Redovi početnog zaslona';

  @override
  String get homeRowDisplay => 'Prikaz redova početnog zaslona';

  @override
  String get homeRowSections => 'Odjeljci redova početnog zaslona';

  @override
  String get homeRowToggles => 'Preklopnici redova početnog zaslona';

  @override
  String get homeRowTogglesSubtitle =>
      'Omogućite ili onemogućite kategorije redova početnog zaslona temeljene na biblioteci';

  @override
  String get homeRowTogglesDescription =>
      'Omogućite sljedeće preklopnike za prikaz redova u odjeljcima početnog zaslona.';

  @override
  String get rowsType => 'Rows Type';

  @override
  String get rowsTypeDescription =>
      'Klasični zadržava vrstu slike po redu i informacijski sloj. Moderni koristi redove od portreta do pozadinske slike.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Prikaži redove favorita';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Prikaži omiljene filmove, serije i ostale redove favorita u odjeljcima početnog zaslona.';

  @override
  String get favoritesRowSorting => 'Sortiranje redova favorita';

  @override
  String get favoritesRowSortingDescription =>
      'Sortirajte redove favorita prema datumu dodavanja, datumu izlaska, abecedno i više.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Prikaži redove kolekcija';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Prikaži redove kolekcija u odjeljcima početnog zaslona.';

  @override
  String get collectionsRowSorting => 'Sortiranje redova kolekcija';

  @override
  String get collectionsRowSortingDescription =>
      'Sortirajte redove kolekcija prema datumu dodavanja, datumu izlaska, abecedno i više.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Prikaži redove žanrova';

  @override
  String get displayGenresRowsSubtitle =>
      'Prikaži redove žanrova u odjeljcima početnog zaslona.';

  @override
  String get genresRowSorting => 'Sortiranje redova žanrova';

  @override
  String get genresRowSortingDescription =>
      'Sortirajte redove žanrova prema datumu dodavanja, datumu izlaska, abecedno i više.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Stavke redova žanrova';

  @override
  String get genresRowItemsDescription =>
      'Prikaži filmove, serije ili oboje u redovima žanrova.';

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
  String get displayPlaylistsRows => 'Prikaži redove popisa za reprodukciju';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Prikaži redove popisa za reprodukciju u odjeljcima početnog zaslona.';

  @override
  String get playlistsRowSorting => 'Sortiranje redova popisa za reprodukciju';

  @override
  String get playlistsRowSortingDescription =>
      'Sortirajte redove popisa za reprodukciju prema datumu dodavanja, datumu izlaska, abecedno i više.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Prikaži audioredove';

  @override
  String get displayAudioRowsSubtitle =>
      'Prikaži audioredove u odjeljcima početnog zaslona.';

  @override
  String get audioRowsSorting => 'Sortiranje audioredova';

  @override
  String get audioRowsSortingDescription =>
      'Sortirajte audioredove prema datumu dodavanja, datumu izlaska, abecedno i više.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Audiopopisi za reprodukciju';

  @override
  String get appearance => 'Izgled';

  @override
  String get layout => 'Raspored';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Tipkovnica';

  @override
  String get navButtons => 'Gumbi';

  @override
  String get rendering => 'Prikazivanje';

  @override
  String get mpvConfiguration => 'MPV konfiguracija';

  @override
  String get cardSize => 'Card Size';

  @override
  String get externalPlayerApp => 'Vanjska aplikacija za reprodukciju';

  @override
  String get externalPlayerAppDescription =>
      'Postavite vanjski reproduktor za omogućavanje opcije reprodukcije dugim pritiskom';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Prikaži odabir aplikacije pri pokretanju reprodukcije.';

  @override
  String get loadingInstalledPlayers =>
      'Učitavanje instaliranih reproduktora...';

  @override
  String get connection => 'Veza';

  @override
  String get audioTranscodeTarget => 'Ciljni format transkodiranja zvuka';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Podržano na ovom uređaju';

  @override
  String get notSupportedOnThisDevice => 'Nije podržano na ovom uređaju';

  @override
  String get mediaPlayerBehavior => 'Ponašanje medijskog reproduktora';

  @override
  String get playbackEnhancements => 'Poboljšanja reprodukcije';

  @override
  String get alwaysOn => 'Uvijek uključeno.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Zamijeni preskakanje odjavne špice prikazom „Sljedeći”';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Prikaži sloj „Sljedeći” umjesto gumba za preskakanje odjavne špice.';

  @override
  String get playerRouting => 'Usmjeravanje reproduktora';

  @override
  String get preferSoftwareDecoders => 'Preferiraj softverske dekodere';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Koristi FFmpeg (zvuk) i libgav1 (AV1) prije hardverskih dekodera. Isključite ako HDMI audio passthrough prestane raditi.';

  @override
  String get useExternalPlayer => 'Use external player';

  @override
  String get useExternalPlayerSubtitle =>
      'Otvori reprodukciju videa u odabranoj vanjskoj aplikaciji na Android TV-u.';

  @override
  String get automaticQueuing => 'Automatsko dodavanje u red';

  @override
  String get preferSdhSubtitles => 'Preferiraj SDH titlove';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Daj prednost SDH/CC zapisima titlova pri automatskom odabiru.';

  @override
  String get webDiagnostics => 'Web dijagnostika';

  @override
  String get webDiagnosticsTitle => 'Moon TV web dijagnostika';

  @override
  String get webDiagnosticsIntro =>
      'Koristite ovu stranicu za dijagnostiku problema s povezivanjem preglednika (CORS, miješani sadržaj i postavke otkrivanja).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Otkriven kvar zbog miješanog sadržaja';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Otkriven kvar CORS-a/preflight zahtjeva';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV je otkrio da HTTPS stranica pokušava pozvati HTTP URL poslužitelja. Preglednici blokiraju taj zahtjev prije nego što dođe do vašeg poslužitelja.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV je otkrio kvar zahtjeva na razini preglednika koji obično uzrokuju nedostajuća CORS ili preflight zaglavlja na medijskom poslužitelju.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Ciljni URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detalji: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Trenutni kontekst izvođenja';

  @override
  String get webDiagnosticsOrigin => 'Izvor';

  @override
  String get webDiagnosticsScheme => 'Shema';

  @override
  String get webDiagnosticsPluginMode => 'Način dodatka';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC skeniranje';

  @override
  String get webDiagnosticsForcedServerUrl => 'Prisilni URL poslužitelja';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Zadani URL poslužitelja';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL proxyja za otkrivanje';

  @override
  String get notConfigured => 'nije konfigurirano';

  @override
  String get webDiagnosticsMixedContent => 'Miješani sadržaj';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Ova se stranica učitava putem HTTPS-a, ali je jedan ili više konfiguriranih URL-ova HTTP. Preglednici blokiraju HTTPS stranicama pozivanje HTTP API-ja.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Rješenje: poslužite svoj medijski poslužitelj ili proxy krajnju točku putem HTTPS-a ili učitajte Moon TV putem HTTP-a samo na pouzdanim lokalnim mrežama.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Iz trenutnih postavki izvođenja nije otkrivena očita konfiguracija miješanog sadržaja.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS kontrolni popis';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Dopustite izvor preglednika u Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Uključite Authorization, X-Emby-Authorization i X-Emby-Token u Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Izložite Content-Range i Accept-Ranges za streaming i premotavanje.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Vratite 204 na OPTIONS preflight zahtjeve.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Primjer isječka zaglavlja (nginx stil)';

  @override
  String get note => 'Napomena';

  @override
  String get webDiagnosticsNonWebNote =>
      'Ova je dijagnostička ruta namijenjena web verzijama. Ako ovo vidite na drugoj platformi, ove se provjere možda ne primjenjuju.';

  @override
  String get backToServerSelect => 'Natrag na odabir poslužitelja';

  @override
  String get signOutAllUsers => 'Odjavi sve korisnike';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Dopuštenje za mikrofon trajno je odbijeno. Omogućite ga u postavkama sustava.';

  @override
  String get voiceSearchPermissionRequired =>
      'Za glasovno pretraživanje potrebno je dopuštenje za mikrofon.';

  @override
  String get voiceSearchNoMatch => 'Nismo to uhvatili. Pokušajte ponovno.';

  @override
  String get voiceSearchNoSpeechDetected => 'Govor nije otkriven.';

  @override
  String get voiceSearchMicrophoneError => 'Greška mikrofona.';

  @override
  String get voiceSearchNeedsInternet =>
      'Glasovno pretraživanje zahtijeva internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Glasovna usluga je zauzeta. Pokušajte ponovno.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Dopuštenje za mikrofon trajno je odbijeno.';

  @override
  String get microphonePermissionDenied =>
      'Dopuštenje za mikrofon je odbijeno.';

  @override
  String get speechRecognitionUnavailable =>
      'Prepoznavanje govora nije dostupno na ovom uređaju.';

  @override
  String get openIosRoutePicker => 'Otvori iOS odabir izlaza';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay odabir izlaza nije dostupan na ovom uređaju.';

  @override
  String get videos => 'Videozapisi';

  @override
  String get trailers => 'Najave';

  @override
  String get programs => 'Emisije';

  @override
  String get songs => 'Pjesme';

  @override
  String get photoAlbums => 'Foto albumi';

  @override
  String get photos => 'Fotografije';

  @override
  String get people => 'Osobe';

  @override
  String get recentlyReleasedEpisodes => 'Nedavno objavljene epizode';

  @override
  String get watchAgain => 'Pogledajte ponovno';

  @override
  String get guestAppearances => 'Gostujuće uloge';

  @override
  String get appearancesSeerr => 'Filmografija';

  @override
  String get crewContributionsSeerr => 'Doprinosi ekipe';

  @override
  String get watchWithGroup => 'Gledaj s grupom';

  @override
  String get errors => 'Greške';

  @override
  String get warnings => 'Upozorenja';

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Otvori u pregledniku';

  @override
  String get embeddedBrowserNotAvailable =>
      'Ugrađeni preglednik nije dostupan na ovoj platformi.';

  @override
  String get adminRestartServerConfirmation =>
      'Jeste li sigurni da želite ponovno pokrenuti poslužitelj?';

  @override
  String get adminShutdownServerConfirmation =>
      'Jeste li sigurni da želite isključiti poslužitelj? Morat ćete ga ručno ponovno pokrenuti.';

  @override
  String get internal => 'Interno';

  @override
  String get idle => 'Neaktivno';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Nema pronađenih korisnika';

  @override
  String get adminNoUsersMatchSearch =>
      'Nijedan korisnik ne odgovara pretraživanju';

  @override
  String get adminNoDevicesFound => 'Nema pronađenih uređaja';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Nijedan uređaj ne odgovara trenutnim filtrima';

  @override
  String get passwordSet => 'Lozinka je postavljena';

  @override
  String get noPasswordConfigured => 'Lozinka nije konfigurirana';

  @override
  String get remoteAccess => 'Udaljeni pristup';

  @override
  String get localOnly => 'Samo lokalno';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Učitavanje medijske analitike nije uspjelo';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Objedinjena analitika svih medijskih biblioteka.';

  @override
  String get analyticsTopArtists => 'Najbolji izvođači';

  @override
  String get analyticsTopAuthors => 'Najbolji autori';

  @override
  String get analyticsTopContributors => 'Najveći doprinositelji';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biblioteka',
      few: '$count biblioteke',
      one: '$count biblioteka',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Za ovaj odabir još nisu dostupni ukupni iznosi indeksiranih medija.';

  @override
  String get analyticsLibraryDetails => 'Detalji biblioteke';

  @override
  String get analyticsLibraryBreakdown => 'Raščlamba biblioteke';

  @override
  String get analyticsNoLibrariesAvailable => 'Nema dostupnih biblioteka.';

  @override
  String get adminServerAdministrationTitle => 'Administracija poslužitelja';

  @override
  String get adminServerPathData => 'Podaci';

  @override
  String get adminServerPathImageCache => 'Predmemorija slika';

  @override
  String get adminServerPathCache => 'Predmemorija';

  @override
  String get adminServerPathLogs => 'Zapisnici';

  @override
  String get adminServerPathMetadata => 'Metapodaci';

  @override
  String get adminServerPathTranscode => 'Transkodiranje';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Ovaj poslužitelj nije vratio nijednu putanju.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% iskorišteno';
  }

  @override
  String get userActivity => 'Aktivnost korisnika';

  @override
  String get systemEvents => 'Događaji sustava';

  @override
  String get needsAttention => 'Zahtijeva pozornost';

  @override
  String get adminDrawerSectionServer => 'Poslužitelj';

  @override
  String get adminDrawerSectionPlayback => 'Reprodukcija';

  @override
  String get adminDrawerSectionDevices => 'Uređaji';

  @override
  String get adminDrawerSectionAdvanced => 'Napredno';

  @override
  String get adminDrawerSectionPlugins => 'Dodaci';

  @override
  String get adminDrawerSectionLiveTv => 'TV uživo';

  @override
  String get homeVideos => 'Kućni videozapisi';

  @override
  String get mixedContent => 'Miješani sadržaj';

  @override
  String get homeVideosAndPhotos => 'Kućni videozapisi i fotografije';

  @override
  String get mixedMoviesAndShows => 'Miješani filmovi i serije';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Nema pronađenih snimki';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'U .$extension arhivi nisu pronađene stranice sa slikama.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Ugrađeni prikazivač nije uspio ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB prikazivač nije uspio ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Nedostaje lokalna datoteka za čitač: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status pri otvaranju podataka knjige s $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Nema dostupne krajnje točke za čitanje knjige';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Nepodržani format arhive stripa: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Dodatak za izdvajanje CBR-a nije dostupan na ovoj platformi.';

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
      'Izdvajanje .cbr arhive nije uspjelo.';

  @override
  String get cb7ExtractionUnavailable =>
      'Izdvajanje CB7-a nije dostupno na ovoj platformi.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Dodatak za izdvajanje CB7-a nije dostupan na ovoj platformi.';

  @override
  String get closeGenrePanel => 'Zatvori ploču žanrova';

  @override
  String get loadingShuffle => 'Učitavanje nasumične reprodukcije...';

  @override
  String get libraryShuffleLabel => 'NASUMIČNO IZ BIBLIOTEKE';

  @override
  String get randomShuffleLabel => 'NASUMIČNI ODABIR';

  @override
  String get genresShuffleLabel => 'NASUMIČNO PO ŽANROVIMA';

  @override
  String get autoHdrSwitching => 'Automatsko prebacivanje na HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Automatski omogući HDR za reprodukciju HDR videa i vrati način prikaza pri izlasku.';

  @override
  String get whenFullscreen => 'U cijelom zaslonu';

  @override
  String get changeArtwork => 'Promijeni grafiku';

  @override
  String get missing => 'Nedostaje';

  @override
  String get transcodingLimits => 'Ograničenja transkodiranja';

  @override
  String get clearAllArtworkButton => 'Očistiti svu grafiku?';

  @override
  String get clearAllArtworkWarning =>
      'Jeste li sigurni da želite očistiti svu preuzetu grafiku?';

  @override
  String get confirmClear => 'Potvrdi čišćenje';

  @override
  String confirmClearMessage(String itemType) {
    return 'Jeste li sigurni da želite očistiti ovo: $itemType?';
  }

  @override
  String get uploadButton => 'Prenijeti?';

  @override
  String get resolutionLabel => 'Razlučivost: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Prikaži samo grafiku na jeziku sučelja';

  @override
  String get confirmClearAll => 'Potvrdi čišćenje svega';

  @override
  String get imageUploadSuccess => 'Slika je uspješno prenesena!';

  @override
  String imageUploadFailed(String error) {
    return 'Prijenos slike nije uspio: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Postavljanje slike nije uspjelo: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Brisanje slike nije uspjelo: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Čišćenje sve grafike nije uspjelo: $error';
  }

  @override
  String get yes => 'Da';

  @override
  String get posterCategory => 'Plakat';

  @override
  String get backdropsCategory => 'Pozadinske slike';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logotip';

  @override
  String get thumbnailCategory => 'Minijatura';

  @override
  String get artCategory => 'Grafika';

  @override
  String get discArtCategory => 'Grafika diska';

  @override
  String get screenshotCategory => 'Snimka zaslona';

  @override
  String get boxCoverCategory => 'Prednja strana kutije';

  @override
  String get boxRearCoverCategory => 'Stražnja strana kutije';

  @override
  String get menuArtCategory => 'Grafika izbornika';

  @override
  String get confirmItemPoster => 'plakat';

  @override
  String get confirmItemBackdrop => 'pozadinska slika';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logotip';

  @override
  String get confirmItemThumbnail => 'minijatura';

  @override
  String get confirmItemArt => 'grafika';

  @override
  String get confirmItemDiscArt => 'grafika diska';

  @override
  String get confirmItemScreenshot => 'snimka zaslona';

  @override
  String get confirmItemBoxCover => 'prednja strana kutije';

  @override
  String get confirmItemBoxRearCover => 'stražnja strana kutije';

  @override
  String get confirmItemMenuArt => 'grafika izbornika';

  @override
  String get resolutionAll => 'Sve';

  @override
  String get resolutionHigh => 'Visoka (1080p+)';

  @override
  String get resolutionMedium => 'Srednja (720p)';

  @override
  String get resolutionLow => 'Niska (<720p)';

  @override
  String get sources => 'Izvori';

  @override
  String get audiobookChapters => 'Poglavlja';

  @override
  String get audiobookBookmarks => 'Oznake';

  @override
  String get audiobookNotes => 'Bilješke';

  @override
  String get audiobookQueue => 'Red';

  @override
  String get audiobookTimeline => 'Vremenska crta';

  @override
  String get audiobookTimelineEmpty => 'Vremenska crta je prazna';

  @override
  String get audiobookFocusedTimeline => 'Fokusirana vremenska crta';

  @override
  String get audiobookExportBookmarks => 'Izvezi oznake';

  @override
  String get audiobookExportNotes => 'Izvezi bilješke';

  @override
  String get audiobookExportAll => 'Izvezi sve';

  @override
  String audiobookExportSuccess(String path) {
    return 'Izvezeno u $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Izvoz nije uspio: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Tekst';

  @override
  String get audiobookAddBookmark => 'Dodaj oznaku';

  @override
  String get audiobookAddNote => 'Dodaj bilješku';

  @override
  String get audiobookEditNote => 'Uredi bilješku';

  @override
  String get audiobookNoteHint => 'Napišite bilješku za ovaj trenutak';

  @override
  String get audiobookSleepTimer => 'Mjerač vremena za spavanje';

  @override
  String get audiobookSleepOff => 'Isključeno';

  @override
  String get audiobookSleepEndOfChapter => 'Kraj poglavlja';

  @override
  String get audiobookSleepCustom => 'Prilagođeno';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'još $remaining';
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
  String get audiobookPlaybackSpeed => 'Brzina reprodukcije';

  @override
  String get audiobookRemainingTime => 'Preostalo';

  @override
  String get audiobookElapsedTime => 'Proteklo';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Natrag $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Naprijed $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Prethodno poglavlje';

  @override
  String get audiobookNextChapter => 'Sljedeće poglavlje';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Poglavlje $current od $total';
  }

  @override
  String get audiobookNoChapters => 'Nema poglavlja';

  @override
  String get audiobookNoBookmarks => 'Još nema oznaka';

  @override
  String get audiobookNoNotes => 'Još nema bilježaka';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Oznaka dodana na $position';
  }

  @override
  String get audiobookSpeedReset => 'Vrati na 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Spremi';

  @override
  String get audiobookCancel => 'Odustani';

  @override
  String get audiobookDelete => 'Izbriši';

  @override
  String get subtitlePreferences => 'Postavke titlova';

  @override
  String get subtitlePreferencesDescription =>
      'Promijenite načine titlova, zadane jezike, izgled i opcije prikaza.';

  @override
  String get subtitleRendering => 'Prikaz titlova';

  @override
  String get displayOptions => 'Opcije prikaza';

  @override
  String get releaseDateAscending => 'Datum izlaska (uzlazno)';

  @override
  String get releaseDateDescending => 'Datum izlaska (silazno)';

  @override
  String get groupContributions => 'Grupiranje doprinosa';

  @override
  String get groupMultipleRoles => 'Grupiraj više uloga';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Upozorenje o pristupu za pisanje u biblioteku';

  @override
  String get libraryWriteAccessHowToFix => 'Kako to riješiti:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Dodijelite dopuštenja za pisanje korisniku Jellyfin usluge (npr. jellyfin ili Docker PUID/PGID) za mape vaše medijske biblioteke na poslužitelju.\n\n2. Ili idite na Jellyfin nadzornu ploču -> Biblioteke, uredite ovu biblioteku i onemogućite „Spremi grafiku u medijske mape” kako bi se grafika pohranila u Jellyfinovu internu bazu podataka.';

  @override
  String get dismiss => 'Odbaci';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Vaša biblioteka „$libraryName” konfigurirana je za spremanje grafike izravno u medijske mape (uključena je opcija „Spremi grafiku u medijske mape”). Međutim, Jellyfin je testirao pristup za pisanje i nema dopuštenje za pisanje datoteka u ovaj direktorij:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Čini se da Jellyfin nije uspio ažurirati grafiku. Vaša je biblioteka konfigurirana za spremanje grafike izravno u medijske mape (uključena je opcija „Spremi grafiku u medijske mape”). Ova se greška obično javlja kada proces Jellyfin poslužitelja nema dopuštenje za pisanje datoteka u vaše medijske direktorije.';

  @override
  String get externalLists => 'Vanjski popisi';

  @override
  String get replay => 'Ponovi';

  @override
  String get fileInformation => 'Podaci o datoteci';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Veličina: $size  •  Format: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Prikaži sve audiozapise ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Prikaži sve titlove ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Provjera mogućnosti izravne reprodukcije...';

  @override
  String get directPlayCapabilityLabel => 'Mogućnost izravne reprodukcije: ';

  @override
  String get forced => 'Prisilni';

  @override
  String get transcodeContainerNotSupported =>
      'Reproduktor ne podržava format kontejnera.';

  @override
  String get transcodeVideoCodecNotSupported => 'Video kodek nije podržan.';

  @override
  String get transcodeAudioCodecNotSupported => 'Audiokodek nije podržan.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Format titlova nije podržan (zahtijeva utiskivanje).';

  @override
  String get transcodeAudioProfileNotSupported => 'Audioprofil nije podržan.';

  @override
  String get transcodeVideoProfileNotSupported => 'Videoprofil nije podržan.';

  @override
  String get transcodeVideoLevelNotSupported => 'Video razina nije podržana.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Ovaj uređaj ne podržava razlučivost videa.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Dubina boje videa nije podržana.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Brzina kadrova videa nije podržana.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Brzina prijenosa datoteke premašuje ograničenje streaminga reproduktora.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Brzina prijenosa videa premašuje ograničenje streaminga.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Brzina prijenosa zvuka premašuje ograničenje streaminga.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Broj audiokanala nije podržan.';

  @override
  String get sortAlphabetical => 'Abecedno';

  @override
  String get sortReleaseAscending => 'Redoslijed izlaska (uzlazno)';

  @override
  String get sortReleaseDescending => 'Redoslijed izlaska (silazno)';

  @override
  String get sortCustomDragDrop => 'Prilagođeno (povuci i ispusti)';

  @override
  String get playlistSortOptions => 'Opcije sortiranja popisa za reprodukciju';

  @override
  String get resetSort => 'Poništi sortiranje';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Ponovno pogledaj S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Ponovno pogledaj popis za reprodukciju';

  @override
  String get noSubtitlesFound => 'Nisu pronađeni titlovi.';

  @override
  String get adminControls => 'Administratorske kontrole';

  @override
  String get impellerRendering => 'Mehanizam prikaza (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller je Flutterov moderni GPU prikazivač za glađe animacije i manje zastajkivanja. Na nekim TV uređajima i starijim GPU-ovima može uzrokovati smetnje ili crni video; isključite ga ako to primijetite. Automatski odabire najbolju postavku za vaš uređaj. Ponovno pokrenite Moon TV za primjenu.';

  @override
  String get impellerAuto => 'Automatski';

  @override
  String get impellerOn => 'Uključeno';

  @override
  String get impellerOff => 'Isključeno';

  @override
  String get impellerRestartTitle => 'Potrebno je ponovno pokretanje';

  @override
  String get impellerRestartMessage =>
      'Moon TV se mora ponovno pokrenuti za promjenu mehanizma prikaza. Zatvorite aplikaciju sada, a zatim je ponovno otvorite za primjenu.';

  @override
  String get impellerCloseNow => 'Zatvori aplikaciju sada';

  @override
  String get adminRefreshLibrary => 'Osvježi biblioteku';

  @override
  String get adminRefreshAllLibraries => 'Osvježi sve biblioteke';

  @override
  String get adminRepoSortDateOldest => 'Datum dodavanja (najstarije prvo)';

  @override
  String get adminRepoSortDateNewest => 'Datum dodavanja (najnovije prvo)';

  @override
  String get adminRepoSortNameAsc => 'Abecedno (A – Ž)';

  @override
  String get adminRepoSortNameDesc => 'Abecedno (Ž – A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Učitavanje analitike poslužitelja... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Kao izvor';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 filmova';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 TV serija';

  @override
  String get imdbMostPopularMovies => 'IMDb najpopularniji filmovi';

  @override
  String get imdbMostPopularTvShows => 'IMDb najpopularnije TV serije';

  @override
  String get imdbLowestRatedMovies => 'IMDb najlošije ocijenjeni filmovi';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb najbolje ocijenjeni engleski filmovi';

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
