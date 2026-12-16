// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'TILIN ASETUKSET';

  @override
  String get interfaceLanguage => 'Käyttöliittymän kieli';

  @override
  String get systemLanguageDefault => 'Oletuskieli';

  @override
  String get signIn => 'Kirjaudu sisään';

  @override
  String get empty => 'Tyhjä';

  @override
  String connectingToServer(String serverName) {
    return 'Yhdistetään kohteeseen $serverName';
  }

  @override
  String get quickConnect => 'Pikayhdistys';

  @override
  String get password => 'Salasana';

  @override
  String get username => 'Käyttäjätunnus';

  @override
  String get email => 'Sähköposti';

  @override
  String get quickConnectInstruction =>
      'Syötä tämä koodi palvelimesi web-hallintapaneeliin:';

  @override
  String get waitingForAuthorization => 'Odotetaan valtuutusta…';

  @override
  String get back => 'Takaisin';

  @override
  String get serverUnavailable => 'Palvelin ei ole käytettävissä';

  @override
  String get loginFailed => 'Kirjautuminen epäonnistui';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Pikayhdistys ei käytettävissä: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Pikayhdistys ei käytettävissä ($status): $detail';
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
  String get whosWatching => 'Kuka katselee?';

  @override
  String get addUser => 'Lisää käyttäjä';

  @override
  String get selectServer => 'Valitse Palvelin';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV versio $version';
  }

  @override
  String get savedServers => 'Tallennetut palvelimet';

  @override
  String get discoveredServers => 'Löydetyt palvelimet';

  @override
  String get noneFound => 'Ei löytynyt';

  @override
  String get unableToConnectToServer =>
      'Ei voida muodostaa yhteyttä palvelimeen';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Lisää palvelin';

  @override
  String get embyConnect => 'Yhdistä Emby';

  @override
  String get removeServer => 'Poista palvelin';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Poistetaanko \"$serverName\" palvelimiltasi?';
  }

  @override
  String get cancel => 'Keskeytä';

  @override
  String get remove => 'Poista';

  @override
  String get connectToServer => 'Yhdistä palvelimeen';

  @override
  String get serverAddress => 'Palvelimen osoite';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Yhdistä';

  @override
  String get secureStorageUnavailable =>
      'Suojattu tallennustila ei ole käytettävissä';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV ei voinut käyttää järjestelmän avainketjua . Kirjautuminen voi jatkua, mutta suojattu tunnuksen tallennus ei välttämättä ole käytettävissä, ennen kuin avainketju on avattu.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Sovelluksen Teema';

  @override
  String get detailScreenStyle => 'Tietonäkymän Tyyli';

  @override
  String get detailScreenStyleSubtitle =>
      'Klassinen on alkuperäinen keskitetty Moon TV-asettelu. Moderni on mukautuva, elokuvamainen asettelu.';

  @override
  String get detailScreenStyleMoonfin => 'Klassinen';

  @override
  String get detailScreenStyleModern => 'Moderni';

  @override
  String get expandedTabs => 'Laajennetut välilehdet';

  @override
  String get expandedTabsSubtitle =>
      'Näytä välilehden sisältö automaattisesti välilehtiä selatessasi. Poista käytöstä, jos haluat avata ja sulkea jokaisen välilehden itse.';

  @override
  String get showTechnicalDetails => 'Näytetäänkö tekniset tiedot?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Näytä koodekki-, tarkkuus- ja suoratoistotiedot bannerin yhteenvedossa';

  @override
  String get recommendationSystem => 'Suositusjärjestelmä';

  @override
  String get recommendationSystemSubtitle =>
      'Käytä paikalliseen kirjastoon perustuvaa Moon TV suositukset -algoritmia tai TMDb:n verkossa toimivia samankaltaisuusmittareita. Huomaa: verkkosuositukset edellyttävät, että Tutustu on määritetty.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV suositukset';

  @override
  String get recommendationSystemTmdb => 'TMDb-samankaltaisuus';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Rajoitetaanko ikärajan mukaan?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Rajoita Moon TV suosittelee -ehdotuksia kohdemedian ikärajan mukaan';

  @override
  String get interfaceStyle => 'Käyttöliittymätyyli';

  @override
  String get interfaceStyleSubtitle =>
      'Automaattinen mukautuu laitteeseesi. Valitse Apple tai Material pakottaaksesi tietyn ulkoasun.';

  @override
  String get interfaceStyleAutomatic => 'Automaattinen';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Käyttöliittymän ulkoasu';

  @override
  String get interfaceLayoutSubtitle =>
      'Ohita havaittu asettelu, jos laitteen tiedot on luettu virheellisesti. Käynnistä Moon TV uudelleen, jotta muutokset astuvat voimaan.';

  @override
  String get interfaceLayoutAutomatic => 'Automaattinen';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Työpöytä';

  @override
  String get interfaceLayoutPhone => 'Puhelin';

  @override
  String get glassQuality => 'Lasin laatu';

  @override
  String get oledMode => 'OLED-tila';

  @override
  String get oledModeSubtitle =>
      'Syventää mustia sävyjä ja tuo lisää syvyyttä. Toimii parhaiten OLED-näytöillä.';

  @override
  String get oledModeSubtle => 'Hienovarainen';

  @override
  String get oledModeVivid => 'Elävä';

  @override
  String get glassQualitySubtitle =>
      'Auto valitsee laitteelle parhaiten sopivan lasiefektin. Asetus ”Full” tuottaa voimakkaan sumennuksen; asetus ”Reduced” käyttää kevyttä lasiefektiä, joka säästää GPU:n tehoa.';

  @override
  String get glassQualityAuto => 'Automaattinen';

  @override
  String get glassQualityFull => 'Täysi';

  @override
  String get glassQualityReduced => 'Kevennetty';

  @override
  String get performanceMode => 'Suorituskyky';

  @override
  String get performanceModeSubtitle =>
      'Toiminto mittaa laitteen resurssit automaattisesti ja rajoittaa toimintoja laitteissa, joissa on vähän muistia. Näin muistiin tallennetaan vähemmän kuvia ja videot tallennetaan still-kuvina. Muutos astuu voimaan seuraavalla käynnistyskerralla.';

  @override
  String get performanceModeAuto => 'Auto';

  @override
  String get performanceModeStandard => 'Vakio';

  @override
  String get performanceModeReduced => 'Rajoitettu';

  @override
  String get trailerPreviewHeldBack =>
      'Pois päältä, koska tämän laitteen suorituskyky on asetettu tilaan Rajoitettu';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Ota käyttöön täysin mukautettu teema ja vaihda Apple- tai Material-tyylisen käyttöliittymän välillä.';

  @override
  String get customThemeTitle => 'Mukautettu teema';

  @override
  String get customThemeSubtitle =>
      'Mukautetut teemat muuttavat Moon TV ulkoasua kauttaaltaan. Valitse tyyliisi sopiva vaihtoehto.';

  @override
  String get keyboardPreferSystemIme => 'Suosi järjestelmän näppäimistöä';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Käytä oletusarvoisesti laitteesi syöttötapaa tekstin syöttämiseen';

  @override
  String get controller => 'Ohjain';

  @override
  String get gamepadNavigation => 'Ohjainlaitteen avulla liikkuminen';

  @override
  String get gamepadNavigationDescription =>
      'Annetaan liitetyn peliohjaimen siirtää kohdistusta ja valita kohteita';

  @override
  String get themeMoonfin => 'Klassinen';

  @override
  String get themeMoonfinSubtitle => 'Alkuperäinen selkeä oletus.';

  @override
  String get themeNeonPulse => 'Neon pulssi';

  @override
  String get themeNeonPulseSubtitle =>
      'Synthwave-tyyli magenta hehkulla, syaanilla tekstillä ja vahvemmalla kromikontrastilla';

  @override
  String get themeGlass => 'Lasi';

  @override
  String get themeGlassSubtitle =>
      'Liquid-glass tyyli, jossa on liukuva liukuväritausta, jäämaiset pinnat ja Applen sininen korostusväri';

  @override
  String get theme8BitHero => '8-bittinen sankari';

  @override
  String get theme8BitHeroSubtitle =>
      'Retrohenkinen pikselitaidetyyli, jossa on karkea väripaletti, kulmikkaat reunat, terävät varjot ja pikselifontti';

  @override
  String get embyConnectSignInSubtitle =>
      'Kirjaudu sisään Emby Connect -tililläsi';

  @override
  String get emailOrUsername => 'Sähköposti tai käyttäjätunnus';

  @override
  String get selectAServer => 'Valitse palvelin';

  @override
  String get tryAgain => 'Yritä uudelleen';

  @override
  String get noLinkedServers =>
      'Tähän Emby Connect -tiliin ei ole linkitetty palvelimia';

  @override
  String get invalidEmbyConnectCredentials =>
      'Virheelliset Emby Connect -tunnistetiedot';

  @override
  String get invalidEmbyConnectLogin =>
      'Virheellinen Emby Connect -käyttäjätunnus tai salasana';

  @override
  String get embyConnectExchangeNotSupported =>
      'Palvelin ei tue Emby Connect -vaihtoa';

  @override
  String get embyConnectNetworkError =>
      'Verkkovirhe otettaessa yhteyttä Emby Connectiin tai valittuun palvelimeen';

  @override
  String get loadingLinkedServers => 'Ladataan linkitettyjä palvelimia...';

  @override
  String get connectingToServerEllipsis => 'Yhdistetään palvelimeen…';

  @override
  String get noReachableAddress => 'Yhteysosoitetta ei ole annettu';

  @override
  String get invalidServerExchangeResponse =>
      'Virheellinen vastaus palvelimen vaihdon päätepisteestä';

  @override
  String unableToConnectTo(String target) {
    return 'Ei voida muodostaa yhteyttä $target';
  }

  @override
  String get exitApp => 'Poistutko Moon TV?';

  @override
  String get exitAppConfirmation => 'Haluatko varmasti poistua?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Poistu';

  @override
  String get gameMenu => 'Valikko';

  @override
  String get gamePaused => 'Tauolla';

  @override
  String get gameSaveState => 'Tallenna tila';

  @override
  String get games => 'Pelit';

  @override
  String get gameLoadState => 'Lataa tila';

  @override
  String get gameFastForward => 'Pikakelaus';

  @override
  String get gameEmulatorSettings => 'Emulaattorin asetukset';

  @override
  String get gameNoCoreOptions =>
      'Tässä ytimessä ei ole säädettäviä asetuksia.';

  @override
  String get gameHoldToOpenMenu => 'Avaa valikko pitämällä painettuna';

  @override
  String get gamePlaybackUnsupported =>
      'Pelaamista ei vielä tueta tällä laitteella.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Kotirivejä ei voitu ladata';

  @override
  String get noHomeRowsHint =>
      'Yritä päivittää tai vähentää aktiivisia kotiosioita.';

  @override
  String get retryHomeRows => 'Yritä kotirivejä uudelleen';

  @override
  String get guide => 'Opas';

  @override
  String get recordings => 'Tallenteet';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Ajoittaa';

  @override
  String get noItemsFound => 'Kohteita ei löytynyt';

  @override
  String get home => 'Koti';

  @override
  String get browseAll => 'Selaa kaikkia';

  @override
  String get genres => 'Genret';

  @override
  String get collectionPlaceholder => 'Kokoelman kohteet näkyvät täällä';

  @override
  String get browseByLetter => 'Selaa kirjeen mukaan';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Aakkosellinen selaus tulee näkyviin tähän';

  @override
  String get suggestions => 'ehdotuksia';

  @override
  String get suggestionsPlaceholder => 'Ehdotetut kohteet näkyvät täällä';

  @override
  String get failedToLoadLibraries => 'Kirjastojen lataaminen epäonnistui';

  @override
  String get noLibrariesFound => 'Kirjastoja ei löytynyt';

  @override
  String get library => 'Kirjasto';

  @override
  String get displaySettings => 'Näyttöasetukset';

  @override
  String get allGenres => 'Kaikki genret';

  @override
  String get noGenresFound => 'Genrejä ei löytynyt';

  @override
  String failedToLoadFolderError(String error) {
    return 'Kansion lataaminen epäonnistui: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Tämä kansio on tyhjä';

  @override
  String itemCountLabel(int count) {
    return '$count kohteita';
  }

  @override
  String get failedToLoadFavorites => 'Suosikkien lataaminen epäonnistui';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get noFavoritesYet => 'Ei vielä suosikkeja';

  @override
  String get favorites => 'Suosikit';

  @override
  String totalCountItems(int count) {
    return '$count Kohteet';
  }

  @override
  String get continuing => 'Jatkuu';

  @override
  String get ended => 'Päättynyt';

  @override
  String get sortAndFilter => 'Lajittele & Suodata';

  @override
  String get sortBy => 'Lajitteluperuste';

  @override
  String get display => 'Näyttö';

  @override
  String get small => 'Pieni';

  @override
  String get medium => 'Keskikokoinen';

  @override
  String get large => 'Suuri';

  @override
  String get scrollDirection => 'Vierityssuunta';

  @override
  String get scrollDirectionVertical => 'Pystysuora';

  @override
  String get scrollDirectionHorizontal => 'Vaakasuora';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genret';
  }

  @override
  String get views => 'Näkymät';

  @override
  String get albums => 'Albumit';

  @override
  String get albumArtists => 'Albumin artistit';

  @override
  String get artists => 'Artistit';

  @override
  String get bookmarks => 'Kirjanmerkit';

  @override
  String get noSavedBookmarks =>
      'Tälle nimikkeelle ei ole vielä tallennettuja kirjanmerkkejä.';

  @override
  String get openBook => 'Avaa Kirja';

  @override
  String get chapter => 'Luku';

  @override
  String get page => 'Sivu';

  @override
  String get bookmark => 'Kirjanmerkki';

  @override
  String get justNow => 'Juuri nyt';

  @override
  String minutesAgo(int count) {
    return '${count}min sitten';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h sitten';
  }

  @override
  String daysAgo(int count) {
    return '${count}d sitten';
  }

  @override
  String get discoverySubjects => 'Löytöaiheet';

  @override
  String get pickDiscoverySubjects =>
      'Valitse Discoverissa näytettävät aihesyötteet.';

  @override
  String get apply => 'Käytä';

  @override
  String get openLink => 'Avaa linkki';

  @override
  String get scanWithYourPhone => 'Skannaa puhelimellasi';

  @override
  String get audiobookGenres => 'Äänikirjan tyylilajit';

  @override
  String get pickAudiobookGenres =>
      'Valitse äänikirja Discoverissa näytettävät tyylilajit.';

  @override
  String get discoverAudiobooks => 'Tutustu äänikirjoihin';

  @override
  String get librivoxDescription =>
      'LibriVoxin suosittuja julkisia nimikkeitä.';

  @override
  String titlesCount(int count) {
    return '$count nimikkeet';
  }

  @override
  String get scrollLeft => 'Vieritä vasen';

  @override
  String get scrollRight => 'Vieritä oikea';

  @override
  String get scrollToTop => 'Vieritä sivun alkuun';

  @override
  String get couldNotLoadGenre => 'Tätä genreä ei voitu ladata juuri nyt.';

  @override
  String get continueReading => 'Jatka lukemista';

  @override
  String get savedHighlights => 'Tallennetut kohokohdat';

  @override
  String get continueListening => 'Jatka kuuntelua';

  @override
  String get listen => 'Kuunnella';

  @override
  String get resume => 'Jatka';

  @override
  String get failedToLoadLibrary => 'Kirjaston lataaminen epäonnistui';

  @override
  String get popularNow => 'Suosittu nyt';

  @override
  String get savedForLater => 'Tallennettu myöhempää käyttöä varten';

  @override
  String get topListens => 'Kuunnelluimmat';

  @override
  String get unreadDiscoveries => 'Lukemattomat löydöt';

  @override
  String get pickUpAgain => 'Poimi uudelleen';

  @override
  String get bookHighlightsDescription =>
      'Kirjasi kohokohdista, suosikeista tai lukemisen edistymisestä.';

  @override
  String get handPickedFromLibrary => 'Käsin poimittu kirjastostasi.';

  @override
  String get handPickedFromListeningQueue =>
      'Käsin poimittu kuuntelujonostasi.';

  @override
  String get booksWithHighlights =>
      'Kirjat, joissa on kohokohtia, suosikkeja tai lukemisen edistymistä.';

  @override
  String get jumpBackNarration =>
      'Hyppää takaisin selostukseen etsimättä paikkaasi.';

  @override
  String get unreadBooksReady =>
      'Lukemattomat kirjat valmiina seuraavaa hiljaista tuntia varten.';

  @override
  String get quickAccessFavorites =>
      'Nopea pääsy kirjoihin, joihin palaat jatkuvasti.';

  @override
  String get searchAudiobooks => 'Etsi äänikirjoja';

  @override
  String get searchYourLibrary => 'Hae kirjastostasi';

  @override
  String get pickUpStory => 'Jatka tarina siitä mihin jäit';

  @override
  String get savedPlacesChapters => 'Tallennetut paikat ja keskeneräiset luvut';

  @override
  String authorsCount(int count) {
    return '$count kirjoittajat';
  }

  @override
  String genresCount(int count) {
    return '$count genrejä';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% valmis';
  }

  @override
  String get readyWhenYouAre => 'Valmiina kun olet';

  @override
  String get details => 'Tekniset tiedot';

  @override
  String get listeningRoom => 'Kuuntelutila';

  @override
  String get bookmarksAndProgress => 'Kirjanmerkit & Edistyminen';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count otsikot on järjestetty niin, että niitä on helppo selata.';
  }

  @override
  String get titles => 'Otsikot';

  @override
  String get allTitles => 'Kaikki nimikkeet';

  @override
  String get authors => 'Kirjoittaja';

  @override
  String get browseByAuthor => 'Selaa kirjoittajien mukaan';

  @override
  String get browseByGenre => 'Selaa tyylilajin mukaan';

  @override
  String get discover => 'Tutustu';

  @override
  String get trendingTitlesOpenLibrary =>
      'Open Libraryn suosittuja teoksia aiheittain.';

  @override
  String get noBookmarkedItems => 'Ei vielä merkittyjä kohteita';

  @override
  String get nothingMatchesSection =>
      'Tälle jaksolle ei ole vielä löydetty vastaavuutta. Kokeile toista välilehteä tai palaa takaisin, kun kirjaston synkronointi on valmis.';

  @override
  String noLabelFound(String label) {
    return '$label ei löytynyt';
  }

  @override
  String get folder => 'Kansio';

  @override
  String get filters => 'Suodattimet';

  @override
  String get readingStatus => 'Lukutilanne';

  @override
  String get playedStatus => 'Pelitilanne';

  @override
  String get readStatus => 'Lue';

  @override
  String get watched => 'Katsotut';

  @override
  String get unwatched => 'Katsomaton';

  @override
  String get seriesStatus => 'Sarjan tila';

  @override
  String get allLibraries => 'Kaikki kirjastot';

  @override
  String get books => 'Kirjat';

  @override
  String get latestBooks => 'Uusimmat kirjat';

  @override
  String get latestAudiobooks => 'Uusimmat äänikirjat';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kirjaa',
      one: '1 kirja',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Kirja';

  @override
  String get bookFormatAudiobook => 'Äänikirja';

  @override
  String bookPercentRead(int percent) {
    return '$percent % luettu';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time jäljellä';
  }

  @override
  String get bookHeroRead => 'Lue';

  @override
  String get bookHeroListen => 'Kuuntele';

  @override
  String get author => 'Tekijä';

  @override
  String get unknownAuthor => 'Tuntematon tekijä';

  @override
  String get uncategorized => 'Luokittelematon';

  @override
  String get overview => 'Yleiskatsaus';

  @override
  String get noLibrivoxDescription =>
      'LibriVox ei ole vielä toimittanut kuvausta tälle nimikkeelle.';

  @override
  String get readers => 'Lukijat';

  @override
  String get openLinks => 'Avaa Linkit';

  @override
  String get librivoxPage => 'LibriVox-sivu';

  @override
  String get internetArchive => 'Internet-arkisto';

  @override
  String get rssFeed => 'RSS-syöte';

  @override
  String get downloadZip => 'Lataa Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count osiot';
  }

  @override
  String get noOpenLibraryOverview =>
      'Open Library ei ole vielä saatavilla yleiskatsausta tälle nimikkeelle.';

  @override
  String get subjects => 'Aiheet';

  @override
  String get all => 'Kaikki';

  @override
  String booksCount(int count) {
    return '$count kirjat';
  }

  @override
  String get couldNotLoadSubject => 'Tätä aihetta ei voitu ladata juuri nyt.';

  @override
  String get audiobookDetails => 'Äänikirjan tiedot';

  @override
  String authorsCountTitle(int count) {
    return '$count Tekijät';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count äänikirjaa',
      one: '1 äänikirja',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Kappaleluettelo';

  @override
  String get itemListPlaceholder => 'Tuoteluettelo tulee näkyviin tähän';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Poista';

  @override
  String get save => 'Tallenna';

  @override
  String get moreLikeThis => 'Lisää tällaista';

  @override
  String get castAndCrew => 'Näyttelijät & tuotantoryhmä';

  @override
  String get collection => 'Kokoelma';

  @override
  String get episodes => 'Jaksot';

  @override
  String get seasons => 'Kaudet';

  @override
  String get chapters => 'Luvut';

  @override
  String get features => 'Ominaisuudet';

  @override
  String get movies => 'Elokuvat';

  @override
  String get musicVideos => 'Musiikkivideot';

  @override
  String get series => 'Sarjat';

  @override
  String get other => 'Muut';

  @override
  String get discography => 'Diskografia';

  @override
  String get similarArtists => 'Samankaltaisia artisteja';

  @override
  String get tableOfContents => 'Sisällysluettelo';

  @override
  String get tracklist => 'Kappalelista';

  @override
  String discNumber(int number) {
    return 'Levy $number';
  }

  @override
  String get biography => 'Elämäkerta';

  @override
  String get authorDetails => 'Tekijän tiedot';

  @override
  String get noOverviewAvailable =>
      'Tästä otsikosta ei ole vielä saatavilla yleiskatsausta.';

  @override
  String get noBiographyAvailable =>
      'Tämän kirjoittajan elämäkertaa ei ole saatavilla.';

  @override
  String get noBooksFound => 'Tälle kirjailijalle ei löytynyt kirjoja.';

  @override
  String get unableToLoadAuthorDetails =>
      'Tekijän tietoja ei voi ladata juuri nyt.';

  @override
  String firstPublished(int year) {
    return 'Ensimmäinen julkaistu $year';
  }

  @override
  String published(int year) {
    return 'Julkaistu $year';
  }

  @override
  String get publicationDateUnknown => 'Julkaisupäivä tuntematon';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kautta',
      one: '1 kausi',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Päättyy $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Kohteet';

  @override
  String get extras => 'Lisämateriaali';

  @override
  String get behindTheScenes => 'Kulissien takana';

  @override
  String get deletedScenes => 'Poistetut kohtaukset';

  @override
  String get featurettes => 'Lyhytdokumentit';

  @override
  String get interviews => 'Haastattelut';

  @override
  String get scenes => 'Kohtaukset';

  @override
  String get shorts => 'Lyhytelokuvat';

  @override
  String timeRemaining(String time) {
    return '$time jäljellä';
  }

  @override
  String endsIn(String time) {
    return 'Päättyy $time kuluttua';
  }

  @override
  String get view => 'Näytä';

  @override
  String get resumeReading => 'Jatka lukemista';

  @override
  String get read => 'Lukea';

  @override
  String resumeFrom(String position) {
    return 'Jatka kohdasta $position';
  }

  @override
  String get startOver => 'Aloita alusta';

  @override
  String get restart => 'Aloita Alusta';

  @override
  String get readOffline => 'Lue offline';

  @override
  String get playOffline => 'Pelaa offline';

  @override
  String get audio => 'Ääni';

  @override
  String get subtitles => 'Tekstitykset';

  @override
  String get version => 'Versio';

  @override
  String get cast => 'Peilaus';

  @override
  String get castMembers => 'Näyttelijät';

  @override
  String get trailer => 'Traileri';

  @override
  String get finished => 'Valmis';

  @override
  String get unread => 'Lukematon';

  @override
  String get favorited => 'Suosikit';

  @override
  String get favorite => 'Suosikki';

  @override
  String get playlist => 'Soittolista';

  @override
  String get downloaded => 'Ladattu';

  @override
  String get finalizingDownload => 'Viimeistellään…';

  @override
  String get queuedDownload => 'Jonossa';

  @override
  String get downloadAll => 'Lataa kaikki';

  @override
  String get download => 'Lataa';

  @override
  String get deleteDownloaded => 'Poista ladatut';

  @override
  String get goToSeries => 'Avaa sarja';

  @override
  String get editMetadata => 'Muokkaa metatietoja';

  @override
  String get less => 'Vähemmän';

  @override
  String get more => 'Lisää';

  @override
  String get deleteItem => 'Poista kohde';

  @override
  String get deletePlaylist => 'Poista soittolista';

  @override
  String get deletePlaylistMessage =>
      'Poistetaanko tämä soittolista palvelimelta?';

  @override
  String get deleteItemMessage => 'Poistetaanko tämä kohde palvelimelta?';

  @override
  String get failedToDeletePlaylist => 'Soittolistan poistaminen epäonnistui';

  @override
  String get failedToDeleteItem => 'Kohteen poistaminen epäonnistui';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Poistotoiminto epäonnistui seuraavan virheen vuoksi: $error';
  }

  @override
  String get renamePlaylist => 'Nimeä soittolista uudelleen';

  @override
  String get playlistName => 'Soittolistan nimi';

  @override
  String get deleteDownloadedAlbum => 'Poista ladattu albumi';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Poistetaanko $title ladatut kappaleet?';
  }

  @override
  String get downloadedTracksDeleted => 'Ladatut kappaleet poistettu';

  @override
  String get downloadedTracksDeleteFailed =>
      'Joitakin ladattuja raitoja ei voitu poistaa';

  @override
  String get noTracksLoaded => 'Ei ladattuja raitoja';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Ei $itemLabel ladattu';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Ladataan $title ($count kohteita)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Haluatko varmasti poistaa \"$name\" palvelimelta? Tätä toimintoa ei voi kumota.';
  }

  @override
  String get itemDeleted => 'Kohde poistettu';

  @override
  String get noPlayableTrailerFound => 'Toistettavaa traileria ei löytynyt.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Kirjamuotoa ei tueta: .$extension';
  }

  @override
  String get audioTrack => 'Ääniraita';

  @override
  String get subtitleTrack => 'Tekstitysraita';

  @override
  String get none => 'Ei mitään';

  @override
  String get downloadSubtitlesLabel => 'Lataa tekstitykset...';

  @override
  String get searchOpenSubtitlesPlugin => 'Hae OpenSubtitles-laajennuksella';

  @override
  String get downloadSubtitles => 'Lataa tekstitykset';

  @override
  String get searchingSubtitles => 'Etsitään tekstityksiä…';

  @override
  String get downloadingSubtitle => 'Lataa tekstitys…';

  @override
  String get selectedSubtitleInvalid => 'Valittu tekstitys on virheellinen.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Tekstitys ladattu ja valittu: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Tekstitys ladattu. Saattaa kestää hetken, ennen kuin Jellyfin päivittää kohteen.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Etätekstitystä ei löytynyt haulle $language.';
  }

  @override
  String get selectVersion => 'Valitse Versio';

  @override
  String versionNumber(int number) {
    return 'Versio $number';
  }

  @override
  String get downloadAllQuality => 'Lataa kaikki – Laatu';

  @override
  String get downloadQuality => 'Lataa laatu';

  @override
  String get originalFileNoReencoding =>
      'Alkuperäinen tiedosto, ei uudelleenkoodausta';

  @override
  String get originalFilesNoReencoding =>
      'Alkuperäiset tiedostot, ei uudelleenkoodausta';

  @override
  String get noEpisodesLoaded => 'Ei ladattuja jaksoja';

  @override
  String downloadingItem(String name, String quality) {
    return 'Ladataan $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Poista ladatut tiedostot';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Poistetaanko paikalliset tiedostot $typeLabel?\n\nTämä vapauttaa tallennustilaa. Voit ladata uudelleen myöhemmin.';
  }

  @override
  String get downloadedFilesDeleted => 'Ladatut tiedostot poistettu';

  @override
  String get failedToDeleteFiles => 'Tiedostojen poistaminen epäonnistui';

  @override
  String get deleteFiles => 'Poista tiedostot';

  @override
  String get director => 'OHJAAJA';

  @override
  String get starring => 'PÄÄOSASSA';

  @override
  String get directors => 'OHJAUS';

  @override
  String get writer => 'KÄSIKIRJOITUS';

  @override
  String get writers => 'KÄSIKIRJOITTAJAT';

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count lisää';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Jaksot';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Jakso $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Luku $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kappaletta',
      one: '1 kappale',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lukua',
      one: '1 luku',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Syntynyt $date';
  }

  @override
  String died(String date) {
    return 'Kuollut $date';
  }

  @override
  String age(int age) {
    return 'Ikä $age';
  }

  @override
  String get showLess => 'Näytä vähemmän';

  @override
  String get readMore => 'Lue lisää';

  @override
  String get shuffle => 'Sekoita';

  @override
  String get shuffleAll => 'Sekoita kaikki';

  @override
  String get shuffleAllMusic => 'Soita kaikki musiikki satunnaisesti';

  @override
  String get carSignInPrompt => 'Kirjaudu Moon TV puhelimellasi';

  @override
  String get carServerUnreachable => 'Palvelimeen ei saada yhteyttä';

  @override
  String downloadsCount(int count) {
    return '$count lataukset';
  }

  @override
  String get perfectMatch => 'Täydellinen ottelu';

  @override
  String get aiTranslated => 'Tekoälyn kääntämä';

  @override
  String get machineTranslated => 'Koneellisesti käännetty';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String channelsCount(int count) {
    return '$count ch';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Etätekstitys $action vaatii Jellyfin tekstityksen hallintaoikeudet tälle käyttäjälle.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Tekstitysten toiminto \"$action\" epäonnistui: tätä nimikettä ei löytynyt.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Etätekstitys $action epäonnistui: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Tekstitysten toiminto \"$action\" ei onnistunut juuri nyt. Yritä hetken päästä uudelleen.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return '$action etätekstitys epäonnistui.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'kaikki ladatut jaksot \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'kaikki ladatut jaksot tällä kaudella';

  @override
  String get stillWatching => 'Katsotko edelleen?';

  @override
  String get unableToLoadTrailerStream => 'Trailerivirtaa ei voi ladata.';

  @override
  String get trailerTimedOut => 'Traileri aikakatkaistiin latauksen aikana.';

  @override
  String get playbackFailedForTrailer => 'Tämän trailerin toisto epäonnistui.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Suoratoisto ei ole käytettävissä offline-toiston aikana.';

  @override
  String castActionFailed(String label, String error) {
    return '$label toiminto epäonnistui: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Suoratoiston äänenvoimakkuuden asettaminen epäonnistui: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Ohjaimet';
  }

  @override
  String get deviceVolume => 'Laitteen äänenvoimakkuus';

  @override
  String get unavailable => 'Ei saatavilla';

  @override
  String get syncPosition => 'Synkronointipaikka';

  @override
  String stopCast(String label) {
    return 'Pysäytä $label';
  }

  @override
  String get queueIsEmpty => 'Jono on tyhjä';

  @override
  String trackNumber(int number) {
    return 'Seuraa $number';
  }

  @override
  String get remotePlayback => 'Kaukotoisto';

  @override
  String get castingToGoogleCast => 'Lähetetään Google Castiin';

  @override
  String get castingViaAirPlay => 'Suoratoisto AirPlayn kautta';

  @override
  String get castingViaDlna => 'Suoratoisto DLNA:n kautta';

  @override
  String secondsCount(int seconds) {
    return '$seconds sekuntia';
  }

  @override
  String get longPressToUnlock => 'Avaa lukitus painamalla pitkään';

  @override
  String get off => 'Pois';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Automaattinen';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Bittinopeuden ohitus';

  @override
  String get audioDelay => 'Äänen viive';

  @override
  String delayMinusMs(int value) {
    return '-$value ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+$value ms';
  }

  @override
  String get subtitleDelay => 'Tekstityksen viive';

  @override
  String get reset => 'Nollaa';

  @override
  String get playbackInformation => 'Toistotiedot';

  @override
  String get showMpvStats => 'Näytä mpv-tilastot (Shift+I)';

  @override
  String get hideMpvStats => 'Piilota mpv-tilastot (Shift+I)';

  @override
  String get playback => 'Toisto';

  @override
  String get playMethod => 'Pelitapa';

  @override
  String get directPlay => 'Suoratoisto';

  @override
  String get transcoding => 'Transkoodaus';

  @override
  String get transcodeReasons => 'Transkoodauksen syyt';

  @override
  String get player => 'Soitin';

  @override
  String get container => 'Säiliö';

  @override
  String get bitrate => 'Bittinopeus';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resoluutio';

  @override
  String get hdr => 'HDR';

  @override
  String get hdrOutput => 'HDR-lähtö';

  @override
  String hdrOutputActive(String format) {
    return 'Aktiivinen — $format';
  }

  @override
  String get hdrOutputActiveTonemapped =>
      'Aktiivinen — sävykartoitus SDR:ään tälle näytölle';

  @override
  String get hdrOutputDisplayNotHdr =>
      'Ei käytössä — näyttö ei ole HDR-tilassa';

  @override
  String get hdrOutputContentSdr => 'Ei käytössä — sisältö on SDR-muodossa';

  @override
  String get hdrOutputDisabled =>
      'Ei käytössä — poistettu käytöstä asetuksissa';

  @override
  String get hdrOutputFailed =>
      'Ei aktiivinen — käynnistystä ei voitu suorittaa, käytetään oletuspolkua';

  @override
  String get nativeHdrOutput => 'Natiivi HDR-lähtö';

  @override
  String get nativeHdrOutputDescription =>
      'Lähettää HDR-videon näytölle muokkaamattomana sen sijaan, että se muunnettaisiin SDR-muotoon. Käytetään vain silloin, kun näyttö on jo HDR-tilassa ja sisältö on HDR-muotoista.';

  @override
  String get codec => 'Koodekki';

  @override
  String get videoBitrate => 'Videon bittinopeus';

  @override
  String get track => 'Raita';

  @override
  String get channels => 'Kanavat';

  @override
  String get audioBitrate => 'Äänen bittinopeus';

  @override
  String get sampleRate => 'Näytetaajuus';

  @override
  String get format => 'Muoto';

  @override
  String get type => 'Tyyppi';

  @override
  String get external => 'Ulkoinen';

  @override
  String get embedded => 'Upotettu';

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
    return '$protocol istuntovirhe';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Kirjan tietojen lataaminen epäonnistui: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'EPUB-renderöinti sovelluksen sisällä ei ole vielä saatavilla tällä alustalla.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Tätä muotoa (.$extension) ei voi vielä renderöidä sovelluksen sisällä.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Upotettu asiakirjojen renderöinti ei ole käytettävissä tällä alustalla.';

  @override
  String get couldNotOpenExternalViewer =>
      'Ulkoista katseluohjelmaa ei voitu avata.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Sovelluksen sisäisen lukijan avaaminen epäonnistui: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Kirjanmerkki on jo tallennettu osoitteeseen $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Kirjanmerkki lisätty: $label';
  }

  @override
  String get noBookmarksYet =>
      'Ei vielä kirjanmerkkejä.\nTallenna sijaintisi napauttamalla kirjanmerkkikuvaketta lukiessasi.';

  @override
  String get noTableOfContentsAvailable =>
      'Sisällysluetteloa ei ole saatavilla';

  @override
  String pageLabel(int number) {
    return 'Sivu $number';
  }

  @override
  String get position => 'asema';

  @override
  String get bookReader => 'Kirjan lukija';

  @override
  String formatExtension(String extension) {
    return 'Muoto: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% luettu';
  }

  @override
  String get updating => 'Päivitetään...';

  @override
  String get markUnread => 'Merkitse lukemattomaksi';

  @override
  String get markAsRead => 'Merkitse luetuksi';

  @override
  String get reloadReader => 'Lataa Reader uudelleen';

  @override
  String get noPagesFound => 'Sivuja ei löytynyt.';

  @override
  String get failedToDecodePageImage => 'Sivun kuvan purkaminen epäonnistui.';

  @override
  String resetZoom(String zoom) {
    return 'Palauta zoomaus (${zoom}x)';
  }

  @override
  String get singlePage => 'Yksi sivu';

  @override
  String get twoPageSpread => 'Kaksisivuinen levitys';

  @override
  String get addBookmark => 'Lisää kirjanmerkki';

  @override
  String get bookmarksEllipsis => 'Kirjanmerkit...';

  @override
  String get markedAsRead => 'Merkitty luetuksi';

  @override
  String get markedAsUnread => 'Merkitty lukemattomaksi';

  @override
  String failedToUpdateReadState(String error) {
    return 'Lukutilan päivittäminen epäonnistui: $error';
  }

  @override
  String get themeSystem => 'Teema: Järjestelmä';

  @override
  String get themeLight => 'Teema: Valo';

  @override
  String get themeDark => 'Teema: Tumma';

  @override
  String get themeSepia => 'Teema: Seepia';

  @override
  String get invertColorsFixedLayout => 'Käänteiset värit (kiinteä asettelu)';

  @override
  String get invertColorsPdf => 'Käänteiset värit (PDF)';

  @override
  String get preparingInAppReader =>
      'Valmistellaan sovelluksen sisäistä lukijaa...';

  @override
  String get pdfDataNotAvailable => 'PDF-tietoja ei ole saatavilla.';

  @override
  String get readerFallbackModeActive => 'Lukijan varatila aktiivinen';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Tämä alusta ei voi isännöidä $extension-tiedostojen upotettua asiakirjamoottoria.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Käytä Reload Readeria vaihdettuasi tuettuun alustakohteeseen (Android, iOS, macOS).';

  @override
  String get openExternally => 'Avaa ulkoisesti';

  @override
  String get noEpubChaptersFound => 'EPUB-lukuja ei löytynyt.';

  @override
  String get readerNotReady => 'Lukija ei ole valmis.';

  @override
  String get seriesRecordings => 'Sarjan tallenteet';

  @override
  String get now => 'Nyt';

  @override
  String get sports => 'Urheilu';

  @override
  String get news => 'Uutiset';

  @override
  String get kids => 'Lapset';

  @override
  String get premiere => 'Ensiesitys';

  @override
  String get guideTimeline => 'Opas aikajana';

  @override
  String failedToLoadGuide(String error) {
    return 'Ohjeen lataus epäonnistui: $error';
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
  String get noChannelsFound => 'Kanavia ei löytynyt';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'LIVE';

  @override
  String guideNextProgram(String time, String title) {
    return 'Seuraavaksi: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes min jäljellä';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours t jäljellä';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours t $minutes min jäljellä';
  }

  @override
  String get movie => 'Elokuva';

  @override
  String get removedFromFavoriteChannels => 'Poistettu suosikkikanavilta';

  @override
  String get addedToFavoriteChannels => 'Lisätty suosikkikanaville';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Suosikkikanavan päivittäminen epäonnistui';

  @override
  String get unfavoriteChannel => 'Suosikki kanava';

  @override
  String get favoriteChannel => 'Suosikki kanava';

  @override
  String get record => 'Tallenna';

  @override
  String get cancelRecordingAction => 'Keskeytä tallennus';

  @override
  String get programSetToRecord => 'Ohjelma asetettu tallentamaan';

  @override
  String get recordingCancelled => 'Tallennus peruutettu';

  @override
  String get unableToCreateRecording => 'Tallennusta ei voi luoda';

  @override
  String get recordSeries => 'Tallenna Sarja';

  @override
  String get seriesSetToRecord => 'Sarja on valmis tallennettavaksi';

  @override
  String get seriesRecordingCancelled => 'Sarjan tallennus peruutettu';

  @override
  String get unableToCreateSeriesRecording => 'Sarjatallennusta ei voitu luoda';

  @override
  String get watch => 'Katso';

  @override
  String get close => 'Sulje';

  @override
  String failedToPlayChannel(String name) {
    return 'Toistaminen epäonnistui $name';
  }

  @override
  String get failedToLoadRecordings => 'Tallenteiden lataaminen epäonnistui';

  @override
  String get scheduledInNext24Hours => 'Suunniteltu seuraavan 24 tunnin aikana';

  @override
  String get recentRecordings => 'Viimeaikaiset tallenteet';

  @override
  String get tvSeries => 'TV-sarja';

  @override
  String get failedToLoadSchedule => 'Aikataulun lataaminen epäonnistui';

  @override
  String get noScheduledRecordings => 'Ei ajoitettuja tallennuksia';

  @override
  String get cancelRecording => 'Keskeytä  tallennus?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Keskeytä  \"$name\" ajoitettu nauhoitus?';
  }

  @override
  String get no => 'Ei';

  @override
  String get yesCancel => 'Kyllä, keskeytä';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Tallennuksen keskeytys  epäonnistui';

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
      'Sarjan tallenteiden lataaminen epäonnistui';

  @override
  String get noSeriesRecordings => 'Ei sarjan tallenteita';

  @override
  String get cancelSeriesRecording => 'Peruuta sarjan tallennus';

  @override
  String get cancelSeriesRecordingQuestion => 'Perutaanko sarjan tallennus?';

  @override
  String stopRecordingName(String name) {
    return 'Lopetetaanko $name tallennus?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Sarjan tallennuksen peruuttaminen epäonnistui';

  @override
  String get searchThisLibrary => 'Hae tästä kirjastosta...';

  @override
  String get searchEllipsis => 'Haku...';

  @override
  String noResultsForQuery(String query) {
    return 'Ei tuloksia haulle \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Haku epäonnistui: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Tutustu-tilin tyyppi';

  @override
  String get jellyfinAccount => 'Palvelintili';

  @override
  String get localAccount => 'Paikallinen';

  @override
  String get savedMedia => 'Tallennettu media';

  @override
  String get tvShows => 'TV-ohjelmat';

  @override
  String get music => 'Musiikki';

  @override
  String get musicAlbums => 'Musiikki-albumit';

  @override
  String get noMediaInFilter => 'Tässä suodattimessa ei ole mediaa';

  @override
  String get noDownloadedMediaYet => 'Ei vielä ladattua mediaa';

  @override
  String get browseLibrary => 'Selaa kirjastoa';

  @override
  String get deleteDownload => 'Poista lataus';

  @override
  String removeItemAndFiles(String name) {
    return 'Poistetaanko \"$name\" ja sen tiedostot?';
  }

  @override
  String tracksCount(int count) {
    return '$count kappaleita';
  }

  @override
  String get album => 'Albumi';

  @override
  String get playAlbum => 'Toista albumi';

  @override
  String failedToLoadAlbum(String error) {
    return 'Albumin lataaminen epäonnistui: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Ei ladattuja raitoja haulle $name.';
  }

  @override
  String get season => 'Kausi';

  @override
  String get errorLoadingEpisodes => 'Virhe ladattaessa jaksoja';

  @override
  String get noDownloadedEpisodes => 'Ei ladattuja jaksoja';

  @override
  String get deleteEpisode => 'Poista jakso';

  @override
  String removeName(String name) {
    return 'Poistetaanko \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'K$season J$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Jakso $number';
  }

  @override
  String get seriesNotFound => 'Sarjaa ei löydy';

  @override
  String get errorLoadingSeries => 'Virhe ladattaessa sarjaa';

  @override
  String get downloadedEpisodes => 'Ladatut jaksot';

  @override
  String seasonNumber(int number) {
    return 'Kausi $number';
  }

  @override
  String seasonChip(int number) {
    return 'K$number';
  }

  @override
  String get specials => 'Erikoistarjoukset';

  @override
  String get deleteSeason => 'Poista kausi';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Poistetaanko kaikki ladatut jaksot $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaksoa',
      one: '1 jakso',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Tallennuksen hallinta';

  @override
  String get storageBreakdown => 'Varastoinnin erittely';

  @override
  String get downloadedItems => 'Ladatut kohteet';

  @override
  String get deleteAllDownloads => 'Poista kaikki lataukset';

  @override
  String get deleteAllDownloadsWarning =>
      'Tämä poistaa kaikki ladatut mediatiedostot, eikä sitä voi kumota.';

  @override
  String get deleteAll => 'Poista kaikki';

  @override
  String get deleteSelected => 'Poista valitut';

  @override
  String deleteSelectedCount(int count) {
    return 'Poistetaanko $count ladatut kohteet?';
  }

  @override
  String get musicAndAudiobooks => 'Musiikki ja äänikirjat';

  @override
  String get images => 'Kuvat';

  @override
  String get database => 'Tietokanta';

  @override
  String ofStorageLimit(String limit) {
    return '$limit-rajoituksesta';
  }

  @override
  String get settings => 'Asetukset';

  @override
  String get settingsSearchHint => 'Hakuasetukset';

  @override
  String get authentication => 'Todennus';

  @override
  String get autoLoginServerManagement =>
      'Automaattinen sisäänkirjautuminen, palvelimen hallinta';

  @override
  String get pinCode => 'PIN koodi';

  @override
  String get setUpPinCodeProtection => 'Aseta PIN-koodisuojaus';

  @override
  String get parentalControls => 'Lapsilukko';

  @override
  String get contentRatingRestrictions => 'Sisällön ikärajoitukset';

  @override
  String get bitRateResolutionBehavior =>
      'Bittinopeus, resoluutio, käyttäytyminen';

  @override
  String get languageSizeAppearance => 'Kieli, koko, ulkonäkö';

  @override
  String get qualityStorage => 'Laatu, tallennus';

  @override
  String get serverSyncAndPluginStatus =>
      'Palvelimen synkronointi ja laajennuksen tila';

  @override
  String get mediaRequestIntegration => 'Mediapyyntöjen integrointi';

  @override
  String get switchServer => 'Vaihda palvelinta';

  @override
  String get signOut => 'Kirjaudu ulos';

  @override
  String get versionLicenses => 'Versio, lisenssit';

  @override
  String get account => 'Tili';

  @override
  String get signInAndSecurity => 'Sisäänkirjautuminen ja suojaus';

  @override
  String get administration => 'Ylläpito';

  @override
  String get serverSettingsUsersLibraries =>
      'Palvelinasetukset, käyttäjät, kirjastot';

  @override
  String get customization => 'Kustomointi';

  @override
  String get themeAndLayout => 'Teema ja asettelu';

  @override
  String get videoAndSubtitles => 'Video ja tekstitykset';

  @override
  String get integrations => 'Integraatiot';

  @override
  String get pluginAndRequests => 'Plugin ja pyynnöt';

  @override
  String get customizeAccountPlaybackInterface =>
      'Mukauta tiliä, toistoa ja käyttöliittymän toimintaa';

  @override
  String optionsCount(int count) {
    return '$count vaihtoehdot';
  }

  @override
  String get themeAndAppearance => 'Teema ja ulkoasu';

  @override
  String get focusBorderColor => 'Keskitä reunaväri';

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
  String get watchedIndicators => 'Katsotut indikaattorit';

  @override
  String get always => 'Aina';

  @override
  String get mixedRowsOnly => 'Vain sekarivit';

  @override
  String get hideUnwatched => 'Piilota katsomattomat';

  @override
  String get episodesOnly => 'Vain jaksot';

  @override
  String get never => 'Ei koskaan';

  @override
  String get focusExpansionAnimation => 'Focus Expansion Animaatio';

  @override
  String get desktopUiScale => 'Työpöytäkäyttöliittymän asteikko';

  @override
  String get scaleFocusedCards =>
      'Skaalaa kohdennettuja tai leijuvia kortteja ja laattoja';

  @override
  String get backgroundBackdrops => 'Tausta taustat';

  @override
  String get showBackdropImages => 'Näytä taustakuvat sisällön takana';

  @override
  String get seriesThumbnails => 'Sarjan pikkukuvat';

  @override
  String get seriesThumbnailsDescription =>
      'Televisiosarjojen kohdalla käytä sarjan pääkuvaa jakson pikkukuvan sijaan.';

  @override
  String get homeRowInfoOverlay => 'Kotirivin tiedot peittokuva';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Näytä otsikko ja metatiedot, kun selaat kotirivejä';

  @override
  String get clockDisplay => 'Kellon näyttö';

  @override
  String get inMenus => 'Valikoissa';

  @override
  String get inVideo => 'Videossa';

  @override
  String get seasonalEffects => 'Kausivaikutuksia';

  @override
  String get seasonalEffectsDescription =>
      'Visuaalisia tehosteita ja vuodenaikojen koristeita';

  @override
  String get snow => 'Lumi';

  @override
  String get fireworks => 'Ilotulitus';

  @override
  String get confetti => 'Konfetti';

  @override
  String get fallingLeaves => 'Putoavia lehtiä';

  @override
  String get themeMusic => 'Teema Musiikki';

  @override
  String get playThemeMusicOnDetailPages =>
      'Toista teemamusiikkia tietosivuilla';

  @override
  String get themeMusicVolume => 'Teema Musiikki Volume';

  @override
  String get themeMusicSettingsSubtitle =>
      'Tietosivut, aloitusnäytön rivit ja äänenvoimakkuus';

  @override
  String percentValue(int value) {
    return '$value %';
  }

  @override
  String get themeMusicOnHomeRows => 'Teemamusiikki kotiriveillä';

  @override
  String get playWhenBrowsingHomeScreen => 'Toista aloitusnäyttöä selatessasi';

  @override
  String get loopThemeMusic => 'Toista tunnusmusiikkia jatkuvasti';

  @override
  String get loopThemeMusicSubtitle =>
      'Toista kappaletta jatkuvasti kertatoiston sijaan';

  @override
  String get detailsBackgroundBlur => 'Tiedot taustan sumennus';

  @override
  String get detailsBackgroundOpacity => 'Tiedot Taustan läpikuultavuus';

  @override
  String pixelValue(int value) {
    return '$value px';
  }

  @override
  String get browsingBackgroundBlur => 'Selailun taustan sumennus';

  @override
  String get maxStreamingBitrate => 'Suurin suoratoiston bittinopeus';

  @override
  String get maxResolution => 'Max resoluutio';

  @override
  String get playerZoomMode => 'Soittimen zoomaustila';

  @override
  String get settingsScrollWheelAction => 'Hiiren rulla';

  @override
  String get settingsScrollWheelActionDescription =>
      'Valitse, mitä hiiren rullan pyörittäminen videon päällä tekee toiston aikana.';

  @override
  String get scrollWheelActionOff => 'Pois';

  @override
  String get scrollWheelActionSeek => 'Kelaus (eteen / taakse)';

  @override
  String get scrollWheelActionVolume => 'Äänenvoimakkuus';

  @override
  String get playerTooltipVolume => 'Äänenvoimakkuus';

  @override
  String get fit => 'Sopiva';

  @override
  String get autoCrop => 'Automaattinen rajaus';

  @override
  String get stretch => 'Venytä';

  @override
  String get refreshRateSwitching => 'Virkistystaajuuden vaihto';

  @override
  String get manual => 'Käyttöopas';

  @override
  String get autoDetect => 'Automaattinen tunnistus';

  @override
  String get scaleOnTv => 'Skaalaa televisiossa';

  @override
  String get scaleOnDevice => 'Skaalaa laitteessa';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Näytä esikatselupikkukuvat etsiessäsi';

  @override
  String get trickplayDisplayStyleSingle => 'Yksi pikkukuva';

  @override
  String get trickplayDisplayStyleStrip => 'Filmikaistale';

  @override
  String get trickplayModeFull => 'Koko näyttö';

  @override
  String get trickplaySettingsPreviewHint =>
      'Vedä liukusäädintä nähdäksesi esikatselun liu’uttamisesta';

  @override
  String get trickplayPreviewScale => 'Esikatselukoko';

  @override
  String get trickplayVerticalOffset => 'Etäisyys hakupalkista';

  @override
  String get trickplayFollowScrubPosition => 'Seuraa Scrub Kohtaa';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Esikatsele hakupalkilla, kun liu’utat, sen sijaan että ne pysyisivät keskellä';

  @override
  String get showDescriptionOnPause => 'Näytä kuvaus tauon aikana';

  @override
  String get dimVideoShowOverview =>
      'Himmennä video ja näytä yleiskatsausteksti tauon aikana';

  @override
  String get osdLockButton => 'OSD-lukituspainike';

  @override
  String get osdLockButtonDescription =>
      'Näytä lukituspainike, joka estää kosketussyötön, kunnes sitä painetaan pitkään';

  @override
  String get playerLockControls => 'Lock the controls';

  @override
  String get playerSwipeGestures =>
      'Äänenvoimakkuuden ja kirkkauden pyyhkäisyt';

  @override
  String get playerSwipeGesturesDescription =>
      'Liu’uta soittimen ylä- tai alaosaa säätääksesi kirkkautta vasemmalla ja äänenvoimakkuutta oikealla';

  @override
  String get osdButtons => 'Soittimen painikkeet';

  @override
  String get osdButtonsDescription =>
      'Valitse, mitkä painikkeet soittimessa näytetään';

  @override
  String get osdButtonsSectionDescription =>
      'Toistotoiminnot ovat aina näkyvissä. Kaikki alla oleva on sinun valintasi, ja jokaisella laitteella on oma luettelonsa.';

  @override
  String get detailButtons => 'Toimintopainikkeet';

  @override
  String get detailButtonsDescription =>
      'Valitse, mitkä painikkeet näkyvät tietonäytössä';

  @override
  String get detailButtonsSectionDescription =>
      'Toisto on aina etusijalla, ja lukitut painikkeet näkyvät aina. Kaikki muu on sinun päätettävissäsi, ja jokaisella laitteella on oma luettelonsa.';

  @override
  String get moveUp => 'Siirry ylöspäin';

  @override
  String get moveDown => 'Siirry alaspäin';

  @override
  String get buttonOrderHint =>
      'Vaihda järjestystä nuolinäppäimillä. Kaukosäätimellä vasen ja oikea nuoli siirtävät korostettua painiketta. Kun poistat jonkin painikkeen valinnasta, se siirtyy muiden alle.';

  @override
  String get orientationLock => 'Suuntalukitus';

  @override
  String get fullscreen => 'Koko näyttö';

  @override
  String get audioBehavior => 'Äänen käyttäytyminen';

  @override
  String get directStream => 'Suora stream';

  @override
  String get downmixToStereo => 'Alasmiksaus stereoihin';

  @override
  String get defaultAudioLanguage => 'Äänen oletuskieli';

  @override
  String get fallbackAudioLanguage => 'Varaäänen kieli';

  @override
  String get preferDefaultAudioTrack => 'Suosi oletusääniraitaa';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Suosi alkuperäistä ääniraitaa dubatun sijaan.';

  @override
  String get preferAudioDescription => 'Suosi kuvailutulkkausraitoja';

  @override
  String get preferAudioDescriptionDescription =>
      'Suosi kuvailutulkkausraitoja tavallisten raitojen sijaan.';

  @override
  String get transcodingAudio => 'Transkoodaus (ääni)';

  @override
  String get directStreamRemux => 'Suora suoratoisto (remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transkoodaus (bittinopeus tai tarkkuus)';

  @override
  String get transcodingVideoAndAudio => 'Transkoodaus (video ja ääni)';

  @override
  String get transcodingVideo => 'Transkoodaus (video)';

  @override
  String get autoServerDefault => 'Automaattinen (palvelinoletus)';

  @override
  String get english => 'englanti';

  @override
  String get spanish => 'espanja';

  @override
  String get french => 'ranskalainen';

  @override
  String get german => 'saksaksi';

  @override
  String get italian => 'italialainen';

  @override
  String get portuguese => 'portugali';

  @override
  String get japanese => 'japanilainen';

  @override
  String get korean => 'korealainen';

  @override
  String get chinese => 'kiinalainen';

  @override
  String get russian => 'venäjäksi';

  @override
  String get arabic => 'arabia';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'hollantilainen';

  @override
  String get swedish => 'ruotsinkielinen';

  @override
  String get norwegian => 'norjalainen';

  @override
  String get danish => 'tanskalainen';

  @override
  String get finnish => 'suomalainen';

  @override
  String get polish => 'Kiillottaa';

  @override
  String get ac3Passthrough => 'AC3-läpivienti';

  @override
  String get dtsPassthrough => 'DTS-läpivienti';

  @override
  String get trueHdSupport => 'TrueHD-tuki';

  @override
  String get enableDtsPassthrough =>
      'Bittivirta DTS-ääni vain AVR:lle; vaatii vastaanottimen tuen ja DTS-lähderaidan';

  @override
  String get settingsAudioFallbackCodec => 'Audion varakoodekki';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Valitse kohdemuoto, johon monikanavaääni transkoodataan, kun lähdevirtaa ei voi toistaa suoraan tai viedä läpi.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Automaattinen tunnistus\n(suositus)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(oletus)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(vain stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(tehokas)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(häviötön)';

  @override
  String get settingsMaxAudioChannels => 'Äänikanavien enimmäismäärä';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Määritä äänilaitteistosi kanavien enimmäismäärä. Sisältö, jossa on enemmän kanavia, alasmiksataan tai muunnetaan sopivaksi.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Automaattinen tunnistus\n(laitteiston oletus)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 tilaääni';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 nelikanavaääni';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 tilaääni';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 tilaääni';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 tilaääni';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 tilaääni';

  @override
  String get settingsAudioPassthroughAdvanced => 'Läpivienti (edistynyt)';

  @override
  String get settingsAudioCodecPassthrough => 'Koodekin läpivienti';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Ota käyttöön vain muodot, joita AVR- tai HDMI-allas tukee.';

  @override
  String get settingsAudioEac3Passthrough => 'EAC3-läpivienti';

  @override
  String get settingsAudioDtsCorePassthrough => 'DTS Core -läpivienti';

  @override
  String get settingsAudioDtsHdPassthrough => 'DTS-HD MA -läpivienti';

  @override
  String get settingsAudioPassthroughMode => 'Läpivienti';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Miten pakattu surround-ääni välittyy televisioon tai vahvistimeen.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Pois käytöstä (dekoodaa aina tällä laitteella)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Automaattinen (tunnistettujen laitteiden tuki)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Käyttöopas (valitse alla olevista tiedostomuodoista)';

  @override
  String get settingsDownmixToStereoDescription =>
      'Sekoita kaikki dekoodattu ääni kahdeksi kanavaksi.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, mukaan lukien Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Bitstream DTS-HD, mukaan lukien DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, mukaan lukien Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'TrueHD-läpivienti';

  @override
  String get settingsDetectedAudioCapabilities => 'Havaitut ääniominaisuudet';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Ajonaikaisten ominaisuuksien tilannekuvaa ei ole vielä saatavilla.';

  @override
  String get settingsAudioRouteLabel => 'Reitti';

  @override
  String get settingsAudioDecodeLabel => 'Dekoodaa';

  @override
  String get settingsAudioPassthroughLabel => 'Läpivienti';

  @override
  String get settingsAudioHdRoute => 'HD-äänen reitti';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Kaiutin';

  @override
  String get settingsAudioRouteHeadphones => 'Kuulokkeet';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kan. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnostiikka';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Videon taso';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Videoalue';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Tekstityksen koodekki';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Sallitut äänikoodekit';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS -äänikoodekit';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 -äänikoodekit';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif-läpivienti';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute =>
      'Aktiivinen äänireitti';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Reitin HD-äänituki';

  @override
  String get nightMode => 'Yötila';

  @override
  String get compressDynamicRange => 'Pakkaa dynaaminen alue';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Kehittynyt mpv';

  @override
  String get enableCustomMpvConf => 'Ota mukautettu mpv.conf käyttöön';

  @override
  String get applyMpvConfBeforePlayback =>
      'Käytä käyttäjän määrittämää mpv.conf-tiedostoa ennen toiston alkamista';

  @override
  String get unsafeAdvancedMpvOptions => 'Vaaralliset mpv-lisäasetukset';

  @override
  String get unsafeMpvOptionsDescription =>
      'Salli laajempi joukko mpv-vaihtoehtoja. Saattaa häiritä toistokäyttäytymistä.';

  @override
  String get hardwareDecoding => 'Laitteiston dekoodaus';

  @override
  String get hardwareDecodingSubtitle =>
      'Saattaa parantaa suorituskykyä, mutta voi aiheuttaa toistoongelmia joissakin laitteissa.';

  @override
  String get nextUpAndQueuing => 'Seuraavana ja jonossa';

  @override
  String get nextUpDisplay => 'Seuraava näyttö';

  @override
  String get extended => 'Laajennettu';

  @override
  String get minimal => 'Minimaalinen';

  @override
  String get nextUpTimeout => 'Seuraava aikakatkaisu';

  @override
  String secondsValue(int value) {
    return '$value s';
  }

  @override
  String get mediaQueuing => 'Median jonotus';

  @override
  String get autoQueueNextEpisodes =>
      'Aseta seuraavat jaksot automaattisesti jonoon';

  @override
  String get stillWatchingPrompt => 'Katsotaan edelleen kehotetta';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes jaksojen jälkeen / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Jatka & Ohita';

  @override
  String get resumeRewind => 'Jatka taaksepäinkelausta';

  @override
  String get unpauseRewind => 'Keskeytä kelaus taaksepäin';

  @override
  String get fiveSeconds => '5 sekuntia';

  @override
  String get tenSeconds => '10 sekuntia';

  @override
  String get fifteenSeconds => '15 sekuntia';

  @override
  String get thirtySeconds => '30 sekuntia';

  @override
  String get skipBackLength => 'Ohita takaosan pituus';

  @override
  String get skipForwardLength => 'Ohita pituus eteenpäin';

  @override
  String get customMpvConfPath => 'Mukautettu mpv.conf-polku';

  @override
  String get notSetMpvConf =>
      'Ei asetettu. Moon TV yrittää oletusarvoista mpv.conf-tiedostoa app/data-kansioissa.';

  @override
  String get selectMpvConf => 'Valitse mpv.conf';

  @override
  String get pathToMpvConf => '/polku/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Tyyliasetukset (koko, väri, offset) koskevat tekstipohjaisia tekstityksiä (SRT, VTT, TTML). ASS/SSA-tekstitykset käyttävät omaa upotettua tyyliään, ellei \"ASS/SSA Direct Play\" ole poistettu käytöstä. Bittikarttatekstitystä (PGS, DVB, VobSub) ei voi muokata uudelleen.';

  @override
  String get defaultSubtitleLanguage => 'Tekstityksen oletuskieli';

  @override
  String get defaultToNoSubtitles => 'Oletuksena Ei tekstityksiä';

  @override
  String get turnOffSubtitlesByDefault =>
      'Poista tekstitykset oletusarvoisesti käytöstä';

  @override
  String get subtitleSize => 'Tekstityksen koko';

  @override
  String get textFillColor => 'Tekstin täyttöväri';

  @override
  String get backgroundColor => 'Taustaväri';

  @override
  String get textStrokeColor => 'Tekstin viivan väri';

  @override
  String get subtitleCustomization => 'Tekstityksen mukauttaminen';

  @override
  String get subtitleCustomizationDescription =>
      'Mukauta tekstityksen ulkoasua';

  @override
  String get subtitleMode => 'Tekstitystila';

  @override
  String get subtitleModeFlagged => 'Merkityt';

  @override
  String get subtitleModeAlways => 'Aina';

  @override
  String get subtitleModeForeign => 'Vieraskieliset';

  @override
  String get subtitleModeForced => 'Pakotetut';

  @override
  String get subtitleModeFlaggedDescription =>
      'Toistaa raidat, jotka on merkitty mediatiedoston metatiedoissa \"oletukseksi\" tai \"pakotetuiksi\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Lataa ja näyttää tekstitykset automaattisesti aina, kun video alkaa.';

  @override
  String get subtitleModeForeignDescription =>
      'Ottaa tekstitykset käyttöön automaattisesti, jos oletusääniraita on vieraskielinen.';

  @override
  String get subtitleModeForcedDescription =>
      'Lataa vain ne tekstitykset, jotka on nimenomaisesti merkitty pakotetuiksi.';

  @override
  String get subtitleModeNoneDescription =>
      'Poistaa tekstitysten automaattisen lataamisen kokonaan käytöstä.';

  @override
  String get fallbackSubtitleLanguage => 'Varatekstityksen kieli';

  @override
  String get subtitleStream => 'Tekstitysvirta';

  @override
  String get subtitlePreviewText =>
      'Nopea ruskea kettu hyppää laiskan koiran yli';

  @override
  String get verticalOffset => 'Pystysuuntainen siirtymä';

  @override
  String get pgsDirectPlay => 'Suora PGS-toisto';

  @override
  String get directPlayPgsSubtitles => 'Suoratoisto PGS-tekstitykset';

  @override
  String get assSsaDirectPlay => 'Suora ASS/SSA-toisto';

  @override
  String get directPlayAssSsaSubtitles => 'Suoratoisto ASS/SSA tekstityksellä';

  @override
  String get white => 'Valkoinen';

  @override
  String get black => 'Musta';

  @override
  String get yellow => 'Keltainen';

  @override
  String get green => 'Vihreä';

  @override
  String get cyan => 'Syaani';

  @override
  String get red => 'Punainen';

  @override
  String get transparent => 'Läpinäkyvä';

  @override
  String get semiTransparentBlack => 'Puoliksi läpinäkyvä musta';

  @override
  String get global => 'Maailmanlaajuinen';

  @override
  String get desktop => 'Työpöytä';

  @override
  String get mobile => 'mobiili';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile profiiliasetukset ladattu.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile profiiliasetusten lataaminen epäonnistui.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Paikalliset asetukset synkronoitu $profile-profiiliin.';
  }

  @override
  String get customizationProfile => 'Räätälöintiprofiili';

  @override
  String get customizationProfileDescription =>
      'Valitse ladattava, muokattava ja synkronoitava profiili. Yleinen koskee kaikkialla, ellei laiteprofiili ohita sitä. Vihreä piste merkitsee nykyistä laiteprofiiliasi.';

  @override
  String get loadProfile => 'Lataa profiili';

  @override
  String get syncing => 'Synkronoidaan...';

  @override
  String get syncToProfile => 'Synkronoi profiiliin';

  @override
  String get resetProfile => 'Nollaa profiili';

  @override
  String resetProfileTitle(String profile) {
    return 'Nollataanko $profile?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Tämä poistaa $profile-profiilin palvelimelta ja palauttaa kaikki tämän laitteen synkronoidut asetukset oletusarvoihinsa.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Tämä poistaa kaikki palvelimelle tallennetut profiilit ja palauttaa kaikki tällä laitteella synkronoidut asetukset oletusarvoihinsa.';

  @override
  String profileReset(String profile) {
    return 'Palauta $profile -profiili oletusasetuksiin.';
  }

  @override
  String get resetRatingsTitle => 'Nollata arviot?';

  @override
  String get resetRatingsDescription =>
      'Tämä palauttaa kaikki asetukset oletusarvoihinsa, mukaan lukien näytettävät lähteet ja niiden näyttöjärjestyksen.';

  @override
  String get ratingsReset => 'Palauta arviot oletusarvoihin.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile-profiilin nollaaminen epäonnistui.';
  }

  @override
  String get profileSyncHidden => 'Profiilin synkronointi piilotettu';

  @override
  String get enablePluginSyncDescription =>
      'Ota Palvelinlaajennuksen synkronointi käyttöön Plugin-asetuksissa, jotta profiiliohjaimet näkyvät tässä.';

  @override
  String get quality => 'Laatu';

  @override
  String get defaultDownloadQuality => 'Latauksen oletuslaatu';

  @override
  String get network => 'Verkko';

  @override
  String get wifiOnlyDownloads => 'Vain WiFi-lataukset';

  @override
  String get tvOfflineDownloads => 'Ota offline-lataukset käyttöön';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Näytä lataustoiminnot kohteiden sivuilla';

  @override
  String get reportDownloadsActivity => 'Näytä lataukset palvelimella';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Anna palvelimen ylläpitäjän nähdä transkoodatut lataukset hallintapaneelissa';

  @override
  String get onlyDownloadOnWifi =>
      'Lataa vain WiFi-yhteyden ollessa kytkettynä';

  @override
  String get storage => 'Varastointi';

  @override
  String get storageUsed => 'Säilytys käytetty';

  @override
  String get manage => 'Hallitse';

  @override
  String get calculating => 'Lasketaan...';

  @override
  String get downloadLocation => 'Lataa sijainti';

  @override
  String get defaultLabel => 'Oletus';

  @override
  String get sdCard => 'SD-kortti';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android sallii Moon TV kirjoittaa vain niihin kansioihin, jotka se omistaa, eikä tässä laitteessa ole irrotettavaa tallennustilaa. Ota yllä oleva ”Tallenna Lataukset-kansioon” -vaihtoehto käyttöön, jotta lataukset tallennetaan paikkaan, johon muut sovellukset pääsevät käsiksi.';

  @override
  String get saveToDownloadsFolder => 'Tallenna Lataukset-kansioon';

  @override
  String get downloadsVisibleToOtherApps =>
      'Lataukset/MoonTV, näkyy muille sovelluksille';

  @override
  String get dangerZone => 'Vaaravyöhyke';

  @override
  String get clearAllDownloads => 'Tyhjennä kaikki lataukset';

  @override
  String get original => 'Alkuperäinen';

  @override
  String get changeDownloadLocation => 'Muuta latauspaikkaa';

  @override
  String get changeDownloadLocationDescription =>
      'Uudet lataukset tallennetaan valittuun kansioon. Nykyiset lataukset pysyvät nykyisessä paikassaan, ja niitä voidaan hallita tallennusasetuksista.';

  @override
  String get confirm => 'Vahvistaa';

  @override
  String get cannotWriteToFolder =>
      'Valittuun kansioon ei voi kirjoittaa. Valitse toinen sijainti tai myönnä tallennusoikeudet.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Tallennetaanko Lataukset-kansioon?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Ladattu media tallennetaan laitteesi Downloads/MoonTV-kansioon. Nämä tiedostot näkyvät muille sovelluksille, kuten galleriallesi tai musiikkisoittimellesi.\n\nNykyiset lataukset säilyvät nykyisessä paikassaan.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transkoodaus: Jäljellä oleva aika ei ole saatavilla';

  @override
  String get enable => 'Ota käyttöön';

  @override
  String get clearAllDownloadsWarning =>
      'Tämä poistaa kaiken ladatun median, eikä sitä voi kumota.';

  @override
  String get clearAll => 'Tyhjennä kaikki';

  @override
  String get navigationStyle => 'Navigointityyli';

  @override
  String get topBar => 'Yläpalkki';

  @override
  String get leftSidebar => 'Vasen sivupalkki';

  @override
  String get showShuffleButton => 'Näytä satunnaistoistopainike';

  @override
  String get showGenresButton => 'Näytä genret -painike';

  @override
  String get showFavoritesButton => 'Näytä suosikit-painike';

  @override
  String get showLibrariesInToolbar => 'Näytä kirjastot työkalupalkissa';

  @override
  String get navbarAlwaysExpanded => 'Näytä navigointipalkin tekstit aina';

  @override
  String get showSeerrButton => 'Näytä Tutustu-painike';

  @override
  String get navbarOpacity => 'Navbarin läpinäkyvyys';

  @override
  String get navbarColor => 'Navipalkin väri';

  @override
  String get gray => 'Harmaa';

  @override
  String get darkBlue => 'Tummansininen';

  @override
  String get purple => 'Violetti';

  @override
  String get teal => 'Sinivihreä';

  @override
  String get navy => 'Laivasto';

  @override
  String get charcoal => 'Puuhiili';

  @override
  String get brown => 'Ruskea';

  @override
  String get darkRed => 'Tummanpunainen';

  @override
  String get darkGreen => 'Tummanvihreä';

  @override
  String get slate => 'Liuskekivi';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Kirjaston näyttö';

  @override
  String get posterSize => 'Julisteen koko';

  @override
  String get extraLarge => 'Erittäin suuri';

  @override
  String get imageType => 'Kuvatyyppi';

  @override
  String get posterLabel => 'Juliste';

  @override
  String get thumbnailLabel => 'Pikkukuva';

  @override
  String get bannerLabel => 'Banneri';

  @override
  String get overridePerLibrarySettings => 'Ohita kirjastokohtaiset asetukset';

  @override
  String get applyImageTypeToAllLibraries =>
      'Käytä kuvatyyppiä kaikissa kirjastoissa';

  @override
  String get multiServerLibraries => 'Usean palvelimen kirjastot';

  @override
  String get showLibrariesFromAllServers =>
      'Näytä kaikkien yhdistettyjen palvelimien kirjastot';

  @override
  String get mergeRecentRowsByType =>
      'Yhdistä viimeisimmät rivit tyypin mukaan';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Yhdistä saman tyyppiset erilliset kirjastot ”Äskettäin lisätty” ja ”Äskettäin julkaistu” -aloitussarjoihin.';

  @override
  String get libraryView => 'Kirjastonäkymä';

  @override
  String get enableFolderView => 'Ota käyttöön kansionäkymä';

  @override
  String get showFolderBrowsingOption => 'Näytä kansion selausvaihtoehto';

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
  String get groupItemsIntoCollections => 'Ryhmittele kohteet kokoelmiin';

  @override
  String get hideCollectionAssociatedItems =>
      'Piilota kokoelmiin kuuluvat kirjastokohteet kirjastoja selatessa';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Kirjaston ryhmittelyn huomautus';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Jotta voit käyttää tätä asetusta, varmista, että kirjaston näyttöasetuksissa palvelimella on käytössä \"Ryhmittele elokuvat kokoelmiin\" ja/tai \"Ryhmittele sarjat kokoelmiin\".';

  @override
  String get libraryVisibility => 'Kirjaston näkyvyys';

  @override
  String get libraryVisibilityDescription =>
      'Vaihda etusivun näkyvyys kirjastoittain. Käynnistä Moon TV uudelleen, jotta muutokset tulevat voimaan.';

  @override
  String get showInNavigation => 'Näytä navigoinnissa';

  @override
  String get showInLatestMedia =>
      'Näytä äskettäin lisätyissä/julkaistuissa tiedostoissa';

  @override
  String get sourceLibraries => 'Lähdekirjastot';

  @override
  String get unknown => 'Tuntematon';

  @override
  String get sourceCollections => 'Lähdekokoelmat';

  @override
  String get excludedGenres => 'Poissuljetut genret';

  @override
  String get selectAll => 'Valitse Kaikki';

  @override
  String itemsSelected(int count) {
    return '$count valittu';
  }

  @override
  String get mediaBar => 'Mediapalkki';

  @override
  String get mediaSources => 'Medialähteet';

  @override
  String get behavior => 'Käyttäytyminen';

  @override
  String get seconds => 'sekuntia';

  @override
  String get localPreviews => 'Paikalliset esikatselut';

  @override
  String get localPreviewsDescription =>
      'Määritä trailerin, median ja äänen esikatselut.';

  @override
  String get mediaBarMode => 'Mediapalkin tyyli';

  @override
  String get mediaBarModeDescription =>
      'Valitse eri mediapalkkityylien välillä tai poista mediapalkki käytöstä';

  @override
  String get mediaBarModeMoonfin => 'Klassinen';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Pois';

  @override
  String get mediaBarModeBookshelf => 'Kirjahylly';

  @override
  String get mediaBarModeGallery => 'Galleria';

  @override
  String get mediaBarModeBanner => 'Banneri';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Ota Media Bar käyttöön';

  @override
  String get showFeaturedContentSlideshow =>
      'Näytä suositellun sisällön diaesitys kotona';

  @override
  String get contentType => 'Sisältötyyppi';

  @override
  String get mediaBarSourceType => 'Lähde';

  @override
  String get mediaBarSourceRandom => 'Satunnainen';

  @override
  String get moviesAndTvShows => 'Elokuvat ja TV-ohjelmat';

  @override
  String get moviesOnly => 'Vain elokuvat';

  @override
  String get tvShowsOnly => 'Vain TV-ohjelmat';

  @override
  String get itemCount => 'Tuotemäärä';

  @override
  String get noneSelected => 'Ei valittu';

  @override
  String get noneExcluded => 'Ei poissuljettu';

  @override
  String get autoAdvance => 'Automaattinen eteneminen';

  @override
  String get autoAdvanceSlides => 'Siirry automaattisesti seuraavaan diaan';

  @override
  String get autoAdvanceInterval => 'Automaattisen vaihdon väli';

  @override
  String get trailerPreview => 'Trailerin esikatselu';

  @override
  String get autoPlayTrailers =>
      'Toista trailerit automaattisesti mediapalkissa 3 sekunnin kuluttua';

  @override
  String get trailerAudio => 'Trailerin ääni';

  @override
  String get enableTrailerAudio => 'Ota trailerien ääni käyttöön mediapalkissa';

  @override
  String get trailerCaptions => 'Trailerin tekstitykset';

  @override
  String get trailerCaptionsDescription =>
      'Näytä YouTube-trailereiden tekstitykset mediapalkissa';

  @override
  String get episodePreview => 'Jakson esikatselu';

  @override
  String get mediaPreview => 'Median esikatselu';

  @override
  String get episodePreviewDescription =>
      'Toista 30 sekunnin esikatselu kohdistetuilla, leijutetuilla tai pitkään painetuilla korteilla';

  @override
  String get mediaPreviewDescription =>
      'Toista 30 sekunnin esikatselu tarkennetuilla, kohdistetuilla tai pitkään painetuilla korteilla';

  @override
  String get previewAudio => 'Äänen esikatselu';

  @override
  String get enablePreviewAudio => 'Ota ääni käyttöön mediaesikatseluissa';

  @override
  String get latestMedia => 'Äskettäin lisätty media';

  @override
  String get recentlyReleased => 'Äskettäin julkaistu';

  @override
  String get recentlyReleasedSeriesType =>
      'Äskettäin julkaistut sarjat, lajittele';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Lajittele äskettäin julkaistujen sarjojen kotirivit sarjan, uusimman kauden tai uusimman jakson esityspäivän mukaan';

  @override
  String get myMedia => 'Oma Media';

  @override
  String get myMediaSmall => 'Oma media (pieni)';

  @override
  String get continueWatching => 'Jatka katselua';

  @override
  String get resumeAudio => 'Jatka äänentoistoa';

  @override
  String get resumeBooks => 'Jatka Kirjat';

  @override
  String get activeRecordings => 'Aktiiviset tallenteet';

  @override
  String get nextUp => 'Seuraavana';

  @override
  String get playlists => 'Soittolistat';

  @override
  String get liveTV => 'Live-TV';

  @override
  String get favoriteChannels => 'Suosikkikanavat';

  @override
  String get homeSections => 'Kotisivut';

  @override
  String get resetToDefaults => 'Palauta oletusasetukset';

  @override
  String get homeRowPosterSize => 'Kotirivin julisteen koko';

  @override
  String get perRowImageTypeSelection => 'Rivikohtainen kuvatyypin valinta';

  @override
  String get configureImageTypeForEachRow =>
      'Määritä kuvatyyppi kullekin käytössä olevalle kotiriville';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Yhdistä Jatka katselua ja Seuraava';

  @override
  String get combineBothRows => 'Yhdistä molemmat rivit yhdeksi kotiosioon';

  @override
  String get nextUpMaxDays => 'Enimmäispäivien määrä Next Up -kohdassa';

  @override
  String get nextUpMaxDaysDescription =>
      'Kuinka kauan ohjelma pysyy Next Up -osiossa sen jälkeen, kun olet katsonut sen viimeksi';

  @override
  String daysValue(int days) {
    return '$days päivää';
  }

  @override
  String get fullScreenRows => 'Laajennetut aloitusnäytön rivit';

  @override
  String get fullScreenRowsDescription =>
      'Näytä vain yksi aloitusnäytön rivi kerrallaan';

  @override
  String get homeRowsPadding => 'Kotirivin täytöt';

  @override
  String get homeRowsPaddingDescription =>
      'Mukauta kotirivien välistä etäisyyttä';

  @override
  String get perRowImageType => 'Rivikuvatyypin mukaan';

  @override
  String get perRowSettings => 'Rivikohtaiset asetukset';

  @override
  String get autoLogin => 'Automaattinen sisäänkirjautuminen';

  @override
  String get lastUser => 'Viimeinen käyttäjä';

  @override
  String get currentUser => 'Nykyinen käyttäjä';

  @override
  String get alwaysAuthenticate => 'Todenna aina';

  @override
  String get requirePasswordWithToken =>
      'Vaadi salasana jopa tallennetun tunnuksen kanssa';

  @override
  String get confirmExit => 'Vahvista poistuminen';

  @override
  String get showConfirmationBeforeExiting =>
      'Näytä vahvistus ennen poistumista';

  @override
  String get blockContentWithRatings =>
      'Estä sisältö seuraavilla luokituksilla:';

  @override
  String get noContentRatingsFound =>
      'Tältä palvelimelta ei ole vielä löytynyt sisällön luokituksia.';

  @override
  String get couldNotLoadServerRatings =>
      'Palvelimen arvioita ei voitu ladata. Näytetään vain tallennetut arviot.';

  @override
  String get couldNotRefreshRatings =>
      'Arvioita ei voitu päivittää palvelimelta. Näytetään tallennetut arviot.';

  @override
  String get enablePinCode => 'Ota PIN-koodi käyttöön';

  @override
  String get requirePinToAccess => 'Vaadi PIN-koodi päästäksesi tilillesi';

  @override
  String get changePin => 'Vaihda PIN';

  @override
  String get setNewPinCode => 'Aseta uusi PIN-koodi';

  @override
  String get removePin => 'Poista PIN';

  @override
  String get removePinProtection => 'Poista PIN-koodisuojaus';

  @override
  String get screensaver => 'Näytönsäästäjä';

  @override
  String get inAppScreensaver => 'Sovelluksen sisäinen näytönsäästäjä';

  @override
  String get enableBuiltInScreensaver =>
      'Ota sisäänrakennettu näytönsäästäjä käyttöön';

  @override
  String get mode => 'Tila';

  @override
  String get libraryArt => 'Kirjasto Art';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Kello';

  @override
  String get timeout => 'Aikakatkaisu';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Himmennystaso';

  @override
  String get maxAgeRating => 'Max ikäluokitus';

  @override
  String get any => 'Mikä tahansa';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Vaadi ikäluokitus';

  @override
  String get onlyShowRatedContent => 'Näytä vain arvioitu sisältö';

  @override
  String get showClock => 'Näytä kello';

  @override
  String get displayClockDuringScreensaver =>
      'Näytä kello näytönsäästäjän aikana';

  @override
  String get clockModeStatic => 'Paikallaan';

  @override
  String get clockModeBouncing => 'Pomppiva';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (kriitikot)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (yleisö)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metakriittinen';

  @override
  String get metacriticUser => 'Metacritic (käyttäjä)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Kirjelaatikkod';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Yhteisön luokitus';

  @override
  String get ratings => 'Arviot';

  @override
  String get additionalRatings => 'Lisäluokitukset';

  @override
  String get showMdbListAndTmdbRatings => 'Näytä MDBList- ja TMDB-luokitukset';

  @override
  String get ratingLabels => 'Luokitustarrat';

  @override
  String get showLabelsNextToIcons =>
      'Näytä tunnisteet luokituskuvakkeiden vieressä';

  @override
  String get ratingBadges => 'Arviointimerkit';

  @override
  String get showDecorativeBadges =>
      'Näytä koristeelliset merkit arvioiden takana';

  @override
  String get episodeRatings => 'Jaksojen arviot';

  @override
  String get showRatingsOnEpisodes => 'Näytä yksittäisten jaksojen arviot';

  @override
  String get ratingSources => 'Arviointilähteet';

  @override
  String get ratingSourcesDescription =>
      'Ota käyttöön ja järjestele uudelleen sovelluksessa näkyvät luokituslähteet';

  @override
  String get pluginLabel => 'Moonbase-laajennus';

  @override
  String get pluginDetected => 'Plugin havaittu';

  @override
  String get pluginNotDetected => 'Laajennusta ei havaittu';

  @override
  String get pluginDetectedDescription =>
      'Palvelinlaajennus havaittu. Synkronointi otetaan käyttöön automaattisesti, kun laajennus löydetään ensimmäisen kerran.';

  @override
  String get pluginNotDetectedDescription =>
      'Palvelinlaajennusta ei tällä hetkellä havaita. Paikalliset asetukset käyttävät edelleen tallennettuja arvojaan tai sisäänrakennettuja oletusasetuksia.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersio: $version';
  }

  @override
  String get availableServices => 'Käytettävissä olevat palvelut';

  @override
  String get serverPluginSync => 'Palvelinlaajennuksen synkronointi';

  @override
  String get syncSettingsWithPlugin =>
      'Synkronoi asetukset palvelinlaajennuksen kanssa';

  @override
  String get whatSyncControls => 'Mitä synkronointia ohjataan';

  @override
  String get syncControlsDescription =>
      'Synkronointi hallitsee vain sitä, lähetetäänkö laajennusten tukemat asetukset palvelimelle ja vedetäänkö ne sieltä. Profiilin valinta ja profiilin synkronointitoiminnot ovat mukautusasetuksissa, kun laajennuksen synkronointi on käytössä.';

  @override
  String get recentRequests => 'Viimeaikaiset pyynnöt';

  @override
  String get recentlyAdded => 'Äskettäin lisätty';

  @override
  String get trending => 'Trendaavat';

  @override
  String get popularMovies => 'Suosittuja elokuvia';

  @override
  String get movieGenres => 'Elokuvatyypit';

  @override
  String get upcomingMovies => 'Tulevia elokuvia';

  @override
  String get studios => 'Studiot';

  @override
  String get popularSeries => 'Suosittu sarja';

  @override
  String get seriesGenres => 'Sarjan genret';

  @override
  String get upcomingSeries => 'Tuleva sarja';

  @override
  String get networks => 'Verkot';

  @override
  String get tags => 'Tunnisteet';

  @override
  String get genresAndTags => 'Genret ja tunnisteet';

  @override
  String get seerrDiscoveryRows => 'Tutustu';

  @override
  String get yourWatchlist => 'Aktiivilistalla';

  @override
  String get resetRowsToDefaults => 'Palauta rivit oletusarvoihin';

  @override
  String get enableSeerr => 'Ota Tutustu käyttöön';

  @override
  String get showSeerrInNavigation =>
      'Näytä Tutustu navigoinnissa (on määritettävä palvelimella)';

  @override
  String get seerrUnavailable =>
      'Ei saatavilla, koska Tutustu on poistettu käytöstä palvelimella.';

  @override
  String get nsfwFilter => 'NSFW suodatin';

  @override
  String get hideAdultContent =>
      'Piilota vain aikuisille suunnattu sisältö tuloksissa';

  @override
  String get seerrNotificationsSection => 'Ilmoitukset';

  @override
  String get seerrNotifyNewRequestsTitle => 'Ilmoitukset uusista pyynnöistä';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Ilmoita minulle, kun joku lähettää pyynnön';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Pyyntöjen päivitykset';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Hyväksytty, hylätty ja lisätty kirjastoosi';

  @override
  String get seerrNotifyIssuesTitle => 'Ongelmien päivitykset';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Uudet ongelmat, vastaukset ja ratkaisut';

  @override
  String get seerrNotifyNewMediaTitle => 'Uusia tiedostoja lisätty';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Kaikki kirjastoon lisätty uusi sisältö';

  @override
  String loggedInAs(String username) {
    return 'Kirjautunut sisään nimellä: $username';
  }

  @override
  String get discoverRows => 'Tutustu-sivu';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Valitse rivit, jotka näytetään Tutustu-sivulla. Järjestä uudelleen vetämällä. Järjestyksesi seuraa sinua muille laitteillesi.';

  @override
  String get discoverRowsDescription =>
      'Valitse rivit, jotka näytetään Tutustu-sivulla. Järjestä uudelleen vetämällä.';

  @override
  String get enabled => 'Käytössä';

  @override
  String get hidden => 'Piilotettu';

  @override
  String get aboutTitle => 'Tietoja';

  @override
  String versionValue(String version) {
    return 'Versio $version';
  }

  @override
  String get openSourceLicenses => 'Avoimen lähdekoodin lisenssit';

  @override
  String get sourceCode => 'Lähdekoodi';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Tarkista päivitykset nyt';

  @override
  String get checksLatestDesktopRelease =>
      'Tarkistaa tämän alustan uusimman työpöytäjulkaisun';

  @override
  String get youAreUpToDate => 'Olet ajan tasalla.';

  @override
  String get couldNotCheckForUpdates =>
      'Päivityksiä ei voitu tarkistaa juuri nyt.';

  @override
  String get noCompatibleUpdate =>
      'Tälle alustalle ei löytynyt yhteensopivaa päivityspakettia.';

  @override
  String get updateChecksNotSupported =>
      'Päivitystarkistuksia ei tueta tällä alustalla.';

  @override
  String get updateNotificationsDisabled =>
      'Päivitysilmoitukset on poistettu käytöstä.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Odota ennen kuin tarkistat uudelleen.';

  @override
  String get latestUpdateAlreadyShown => 'Viimeisin päivitys näytettiin jo.';

  @override
  String get updateAvailable => 'Päivitys saatavilla.';

  @override
  String updateAvailableVersion(String version) {
    return 'Päivitys saatavilla: v$version';
  }

  @override
  String get updateNotifications => 'Päivitä ilmoitukset';

  @override
  String get showWhenUpdatesAvailable => 'Näytä, kun päivityksiä on saatavilla';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Saatavilla';
  }

  @override
  String get readReleaseNotes => 'Lue julkaisutiedot';

  @override
  String get downloadingUpdate => 'Ladataan päivitystä...';

  @override
  String get updateDownloadFailed =>
      'Päivityksen lataus epäonnistui. Yritä uudelleen.';

  @override
  String get openReleasesPage => 'Avaa Julkaisusivu';

  @override
  String get navigation => 'Navigointi';

  @override
  String get watchedIndicatorsBackdrops => 'Katsotut indikaattorit, taustat';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Tarkennusväri, katsotut indikaattorit, taustat';

  @override
  String get navbarStyleToolbarAppearance =>
      'Navigointipalkin tyyli, työkalupalkin painikkeet, ulkonäkö';

  @override
  String get reorderToggleHomeRows =>
      'Järjestä uudelleen ja vaihda sekä kirjastopohjaisten että ulkoisten kotirivien järjestystä';

  @override
  String get featuredContentAppearance => 'Suositeltu sisältö, ulkonäkö';

  @override
  String get posterSizeImageTypeFolderView =>
      'Julisteen koko, kuvatyyppi, kansionäkymä';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB ja luokituslähteet';

  @override
  String get storageLimit => 'Tallennusrajoitus';

  @override
  String get noLimit => 'Ei rajaa';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Kuvavälimuistin raja';

  @override
  String get clearImageCache => 'Tyhjennä kuvavälimuisti';

  @override
  String get imageCacheCleared => 'Kuvavälimuisti tyhjennetty';

  @override
  String get clear => 'Tyhjennä';

  @override
  String get browse => 'Selaa';

  @override
  String get seerr => 'Tutustu';

  @override
  String get noResults => 'Ei tuloksia';

  @override
  String get seerrAvailableStatus => 'Saatavilla';

  @override
  String get seerrRequestedStatus => 'Pyydetty';

  @override
  String get seerrDownloading => 'Ladataan';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'Ladataan · $done / $total';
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
    return 'Ladataan · $percent %';
  }

  @override
  String get seerrImportingStatus => 'Tuodaan';

  @override
  String itemsCount(int count) {
    return '$count Kohteet';
  }

  @override
  String get seerrSettings => 'Tutustu-asetukset';

  @override
  String get requestMore => 'Pyydä lisää';

  @override
  String get requestMore4k => 'Pyydä lisää 4K-laadulla';

  @override
  String get request => 'Pyydä';

  @override
  String get request4k => 'Pyydä 4K';

  @override
  String get requested4k => 'Pyydetään 4K-tarkkuutta';

  @override
  String get cancelRequest => 'Keskeytä  pyyntö';

  @override
  String get cancelRequest4k => 'Keskeytä 4K-pyyntö';

  @override
  String get playInMoonfin => 'Toista Moon TV';

  @override
  String requestedByName(String name) {
    return 'Pyytäjä $name';
  }

  @override
  String get manageRequests => 'Hallitse pyyntöjä';

  @override
  String get watchlist => 'Seuraa';

  @override
  String get onWatchlist => 'Seurannassa';

  @override
  String get approve => 'Hyväksyä';

  @override
  String get declineAction => 'Hylkää';

  @override
  String get similar => 'Samanlainen';

  @override
  String get recommendations => 'Suositukset';

  @override
  String cancelRequestForTitle(String title) {
    return 'Perutaanko pyyntö \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Perutaanko $count pyynnöt \"$title\"?';
  }

  @override
  String get keep => 'Pitää';

  @override
  String get itemNotFoundInLibrary => 'Kohdetta ei löydy Moon TV-kirjastostasi';

  @override
  String get errorSearchingLibrary => 'Virhe haettaessa kirjastoa';

  @override
  String budgetAmount(String amount) {
    return 'Budjetti: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Tulot: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Pyydä $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Pyydä 4K $type';
  }

  @override
  String get submitRequest => 'Lähetä pyyntö';

  @override
  String get allSeasons => 'Kaikki kaudet';

  @override
  String get seerrSeriesContinuing =>
      'Sarja jatkuu · Tulevia kausia voi pyytää';

  @override
  String get advancedOptions => 'Lisäasetukset';

  @override
  String get noServiceServersConfigured =>
      'Palvelupalvelimia ei ole määritetty';

  @override
  String get server => 'Palvelin';

  @override
  String get qualityProfile => 'Laatuprofiili';

  @override
  String get rootFolder => 'Juurikansio';

  @override
  String get showMore => 'Näytä lisää';

  @override
  String get appearances => 'Esiintymiset';

  @override
  String get crewSection => 'Tuotantoryhmä';

  @override
  String ageValue(int age) {
    return 'ikä $age';
  }

  @override
  String get noRequests => 'Ei pyyntöjä';

  @override
  String get pendingStatus => 'Odottaa';

  @override
  String get declinedStatus => 'Hylätty';

  @override
  String get partiallyAvailable => 'Osittain saatavilla';

  @override
  String get downloadingStatus => 'Ladataan';

  @override
  String get approvedStatus => 'Hyväksytty';

  @override
  String get notRequestedStatus => 'Ei pyydetty';

  @override
  String get blocklistedStatus => 'Estolistalla';

  @override
  String get deletedStatus => 'Poistettu';

  @override
  String get failedStatus => 'Epäonnistui';

  @override
  String get processingStatus => 'Käsitellään';

  @override
  String modifiedByName(String name) {
    return 'Muokkaaja: $name';
  }

  @override
  String get completedStatus => 'Valmis';

  @override
  String get requestErrorDuplicate => 'Tämä nimike on jo pyydetty';

  @override
  String get requestErrorQuota => 'Pyyntöraja saavutettu';

  @override
  String get requestErrorBlocklisted => 'Tämä nimike on estolistalla';

  @override
  String get requestErrorNoSeasons => 'Ei enää pyydettäviä kausia';

  @override
  String get requestErrorPermission =>
      'Sinulla ei ole oikeutta tehdä tätä pyyntöä';

  @override
  String get seerrRequestsTitle => 'Pyynnöt';

  @override
  String get seerrIssuesTitle => 'Ongelmat';

  @override
  String get sortNewest => 'Uusimmat';

  @override
  String get sortLastModified => 'Viimeksi muokattu';

  @override
  String get noIssues => 'Ei ongelmia';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining/$limit elokuvapyyntöä jäljellä';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining/$limit kausipyyntöä jäljellä';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Osa kokoelmaa: $name';
  }

  @override
  String get viewCollection => 'Näytä kokoelma';

  @override
  String get requestCollection => 'Pyydä kokoelma';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total elokuvaa · $available saatavilla';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Pyydä $count elokuvaa';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Pyydetään $current/$total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Pyydettiin $count elokuvaa';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Pyydettiin $ok/$total elokuvasta';
  }

  @override
  String get collectionAllRequested =>
      'Kaikki elokuvat ovat jo saatavilla tai pyydetty';

  @override
  String get reportIssue => 'Raportoi';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Ääni';

  @override
  String get whatsWrong => 'Mikä on vialla?';

  @override
  String get allEpisodes => 'Kaikki jaksot';

  @override
  String get episode => 'Jakso';

  @override
  String get openStatus => 'Avoin';

  @override
  String get resolvedStatus => 'Ratkaistu';

  @override
  String get resolveAction => 'Merkitse ratkaistuksi';

  @override
  String get reopenAction => 'Avaa uudelleen';

  @override
  String reportedByName(String name) {
    return 'Ilmoittaja: $name';
  }

  @override
  String commentsCount(int count) {
    return '$count kommenttia';
  }

  @override
  String get addComment => 'Lisää kommentti';

  @override
  String get deleteIssueConfirm => 'Poistetaanko tämä ongelma?';

  @override
  String get submitReport => 'Lähetä ilmoitus';

  @override
  String get tmdbScore => 'TMDB-pisteet';

  @override
  String get releaseDateLabel => 'Julkaisupäivä';

  @override
  String get firstAirDateLabel => 'Ensimmäinen lentopäivä';

  @override
  String get revenueLabel => 'Tulot';

  @override
  String get runtimeLabel => 'Suoritusaika';

  @override
  String get budgetLabel => 'Budjetti';

  @override
  String get originalLanguageLabel => 'Alkuperäinen kieli';

  @override
  String get seasonsLabel => 'Kaudet';

  @override
  String get episodesLabel => 'Jaksot';

  @override
  String get access => 'Pääsy';

  @override
  String get add => 'Lisää';

  @override
  String get address => 'Osoite';

  @override
  String get analytics => 'Analytiikka';

  @override
  String get catalog => 'Luettelo';

  @override
  String get content => 'Sisältö';

  @override
  String get copy => 'Kopioida';

  @override
  String get create => 'Luoda';

  @override
  String get disable => 'Poista käytöstä';

  @override
  String get done => 'Valmis';

  @override
  String get edit => 'Muokkaa';

  @override
  String get encoding => 'Koodaus';

  @override
  String get error => 'Virhe';

  @override
  String get forward => 'Eteenpäin';

  @override
  String get general => 'Yleiset';

  @override
  String get go => 'Mennä';

  @override
  String get install => 'Asenna';

  @override
  String get installed => 'Asennettu';

  @override
  String get interval => 'Intervalli';

  @override
  String get name => 'Nimi';

  @override
  String get networking => 'Verkkoasetukset';

  @override
  String get next => 'Seuraava';

  @override
  String get path => 'Polku';

  @override
  String get paused => 'Keskeytetty';

  @override
  String get permissions => 'Käyttöoikeudet';

  @override
  String get play => 'Toista';

  @override
  String get pause => 'Keskeytä';

  @override
  String get processing => 'Käsitellään';

  @override
  String get profile => 'Profiili';

  @override
  String get provider => 'Palveluntarjoaja';

  @override
  String get refresh => 'Päivitä';

  @override
  String get remote => 'Kaukosäädin';

  @override
  String get rename => 'Nimeä uudelleen';

  @override
  String get revoke => 'Peruuta';

  @override
  String get role => 'Tehtävä';

  @override
  String get root => 'Root';

  @override
  String get run => 'Aja';

  @override
  String get search => 'Haku';

  @override
  String get select => 'Valitse';

  @override
  String get send => 'Lähetä';

  @override
  String get sessions => 'Istunnot';

  @override
  String get set => 'Sarja';

  @override
  String get status => 'Tila';

  @override
  String get stop => 'Pysäytä';

  @override
  String get streaming => 'Suoratoisto';

  @override
  String get time => 'Aika';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Poista asennus';

  @override
  String get up => 'Ylös';

  @override
  String get update => 'Päivittää';

  @override
  String get upload => 'Lataa';

  @override
  String get unmute => 'Poista mykistys';

  @override
  String get mute => 'Mykistä';

  @override
  String get branding => 'Brändäys';

  @override
  String get adminDrawerDashboard => 'Hallintapaneeli';

  @override
  String get adminDrawerAnalytics => 'Analytiikka';

  @override
  String get adminDrawerSettings => 'Asetukset';

  @override
  String get adminDrawerBranding => 'Brändäys';

  @override
  String get adminDrawerUsers => 'Käyttäjät';

  @override
  String get adminDrawerLibraries => 'Kirjastot';

  @override
  String get adminDrawerDisplay => 'Näyttö';

  @override
  String get adminDrawerMetadata => 'Metatiedot';

  @override
  String get adminDrawerNfo => 'NFO-asetukset';

  @override
  String get adminDrawerTranscoding => 'Transkoodaus';

  @override
  String get adminDrawerResume => 'Jatka';

  @override
  String get adminDrawerStreaming => 'Suoratoisto';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Laitteet';

  @override
  String get adminDrawerActivity => 'Toiminta';

  @override
  String get adminDrawerNetworking => 'Verkkoasetukset';

  @override
  String get adminDrawerApiKeys => 'API-avaimet';

  @override
  String get adminDrawerBackups => 'Varmuuskopiot';

  @override
  String get adminDrawerLogs => 'Lokit';

  @override
  String get adminDrawerScheduledTasks => 'Ajastetut tehtävät';

  @override
  String get adminDrawerPlugins => 'Laajennukset';

  @override
  String get adminDrawerRepositories => 'Pakettivarastot';

  @override
  String get adminDrawerLiveTv => 'Live-TV';

  @override
  String get adminExitTooltip => 'Poistu järjestelmänvalvojasta';

  @override
  String get adminDashboardLoadFailed => 'Koontinäyttöä ei voitu ladata';

  @override
  String get adminMediaOverview => 'Median yleiskatsaus';

  @override
  String get adminMediaTotalsError =>
      'Palvelimen mediakokonaisuuksia ei voitu ladata.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Nopea luku siitä, kuinka paljon sisältöä tällä palvelimella on.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Lisäosien päivitykset saatavilla: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Uudelleenkäynnistystä vaativat laajennukset: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Epäonnistuneet ajoitetut tehtävät: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Viimeaikaiset varoitus-/virhemerkinnät: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Median jakelu';

  @override
  String get analyticsVideoCodecs => 'Videokoodekit';

  @override
  String get analyticsAudioCodecs => 'Äänikoodekit';

  @override
  String get analyticsContainers => 'Säiliöt';

  @override
  String get analyticsTopGenres => 'Suosituimmat genret';

  @override
  String get analyticsReleaseYears => 'Julkaisuvuodet';

  @override
  String get analyticsContentRatings => 'Sisällön luokitukset';

  @override
  String get analyticsRuntimeBuckets => 'Ajonaikaiset kauhat';

  @override
  String get analyticsFileFormats => 'Tiedostomuodot';

  @override
  String get analyticsNoData => 'Tietoja ei ole saatavilla.';

  @override
  String get adminServerInfo => 'Palvelimen tiedot';

  @override
  String get adminRestartPending => 'Uudelleenkäynnistys Odottaa';

  @override
  String get adminServerPaths => 'Palvelinpolut';

  @override
  String get adminServerActions => 'Palvelimen toiminnot';

  @override
  String get adminRestartServer => 'Käynnistä palvelin uudelleen';

  @override
  String get adminShutdownServer => 'Sammuta palvelin';

  @override
  String get adminScanLibraries => 'Skannaa kirjastot';

  @override
  String get adminLibraryScanStarted => 'Kirjaston skannaus aloitettu';

  @override
  String errorGeneric(String error) {
    return 'Virhe: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Palvelimen uudelleenkäynnistys käynnissä';

  @override
  String get adminServerRebootMessage =>
      'Palvelimen uudelleenkäynnistys käynnissä, käynnistä Moon TV uudelleen';

  @override
  String get adminActiveSessions => 'Aktiiviset istunnot';

  @override
  String get adminSessionsLoadFailed => 'Istuntojen lataaminen epäonnistui';

  @override
  String get adminNoActiveSessions => 'Ei aktiivisia istuntoja';

  @override
  String get adminRecentActivity => 'Viimeaikainen toiminta';

  @override
  String get adminNoRecentActivity => 'Ei viimeaikaista toimintaa';

  @override
  String adminCommandFailed(String error) {
    return 'Komento epäonnistui: $error';
  }

  @override
  String get adminSendMessage => 'Lähetä Viesti';

  @override
  String get adminMessageTextHint => 'Viestin teksti';

  @override
  String get adminSetVolume => 'Aseta äänenvoimakkuus';

  @override
  String get sessionPrev => 'Ed';

  @override
  String get sessionRewind => 'Kelaa taaksepäin';

  @override
  String get sessionForward => 'Eteenpäin';

  @override
  String get sessionNext => 'Seuraava';

  @override
  String get sessionVolumeDown => 'Ääni –';

  @override
  String get sessionVolumeUp => 'Ääni +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Nyt toistetaan';

  @override
  String get volume => 'Äänenvoimakkuus';

  @override
  String get actions => 'Toiminnot';

  @override
  String get videoCodec => 'Videokoodekki';

  @override
  String get audioCodec => 'Äänikoodekki';

  @override
  String get hwAccel => 'Laitteistokiihdytys';

  @override
  String get completion => 'Valmistuminen';

  @override
  String get direct => 'Suoraan';

  @override
  String get adminDisconnect => 'Katkaise yhteys';

  @override
  String get failedToLoad => 'Lataus epäonnistui';

  @override
  String get adminClearDates => 'Selkeät päivämäärät';

  @override
  String get adminActivitySeverityAll => 'Kaikki vakavuusasteet';

  @override
  String get adminActivityDateRange => 'Aikaväli';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Toimintalokin lataaminen epäonnistui: $error';
  }

  @override
  String get adminNoActivityEntries => 'Ei aktiviteettimerkintöjä';

  @override
  String get adminEditDeviceName => 'Muokkaa laitteen nimeä';

  @override
  String get adminCustomName => 'Mukautettu nimi';

  @override
  String get adminDeviceNameUpdated => 'Laitteen nimi päivitetty';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Laitteen päivittäminen epäonnistui: $error';
  }

  @override
  String get adminDeleteDevice => 'Poista laite';

  @override
  String get adminDeviceDeleted => 'Laite poistettu';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Laitteen poistaminen epäonnistui: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Poistetaanko laite \'$name\'? Käyttäjän on kirjauduttava tällä laitteella uudelleen sisään.';
  }

  @override
  String get adminDeleteAllDevices => 'Poista kaikki laitteet';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Poistetaanko $count laitetta? Kyseisten käyttäjien on kirjauduttava uudelleen sisään. Nykyinen laitteesi ei muutu.';
  }

  @override
  String get adminDevicesDeletedAll => 'Laitteet poistettu';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Osa laitteista poistettiin, $count laitetta ei voitu poistaa.';
  }

  @override
  String get adminDevicesLoadFailed => 'Laitteiden lataaminen epäonnistui';

  @override
  String get adminSearchDevices => 'Etsi laitteita';

  @override
  String get adminThisDevice => 'Tämä laite';

  @override
  String get adminEditName => 'Muokkaa nimeä';

  @override
  String get adminLibrariesLoadFailed => 'Kirjastojen lataaminen epäonnistui';

  @override
  String get adminNoLibraries => 'Ei määritettyjä kirjastoja';

  @override
  String get adminScanAllLibraries => 'Skannaa kaikki kirjastot';

  @override
  String get adminAddLibrary => 'Lisää kirjasto';

  @override
  String adminScanFailed(String error) {
    return 'Skannauksen aloittaminen epäonnistui: $error';
  }

  @override
  String get adminRenameLibrary => 'Nimeä kirjasto uudelleen';

  @override
  String get adminNewName => 'Uusi nimi';

  @override
  String adminLibraryRenamed(String name) {
    return 'Kirjasto nimettiin uudelleen muotoon $name';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Uudelleennimeäminen epäonnistui: $error';
  }

  @override
  String get adminDeleteLibrary => 'Poista kirjasto';

  @override
  String adminLibraryDeleted(String name) {
    return 'Kirjasto \"$name\" poistettu';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Kirjaston poistaminen epäonnistui: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Polun lisääminen epäonnistui: $error';
  }

  @override
  String get adminRemovePath => 'Poista polku';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Poistetaanko \"$path\" tästä kirjastosta?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Polun poistaminen epäonnistui: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Kirjastoasetukset tallennettu';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Vaihtoehtojen tallennus epäonnistui: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Kirjaston lataaminen epäonnistui';

  @override
  String get adminNoMediaPaths => 'Mediapolkuja ei ole määritetty';

  @override
  String get adminAddPath => 'Lisää polku';

  @override
  String get adminBrowseFilesystem => 'Selaa palvelimen tiedostojärjestelmää:';

  @override
  String get adminSaveOptions => 'Tallenna asetukset';

  @override
  String get adminPreferredMetadataLanguage =>
      'Ensisijainen metatietojen kieli';

  @override
  String get adminMetadataLanguageHint => 'esim. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Metatietojen maakoodi';

  @override
  String get adminMetadataCountryHint => 'esim. USA, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Polut';

  @override
  String get adminLibraryTabOptions => 'Asetukset';

  @override
  String get adminLibraryTabDownloaders => 'Lataajat';

  @override
  String get adminLibMetadataSavers => 'Metatietojen tallentajat';

  @override
  String get adminLibSubtitleDownloaders => 'Tekstitysten lataajat';

  @override
  String get adminLibLyricDownloaders => 'Sanoitusten lataajat';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Metatietojen lataajat: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Kuvien hakijat: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Tämä palvelin ei tarjoa lataajia tälle kirjastotyypille.';

  @override
  String get adminLibrarySectionGeneral => 'Yleiset';

  @override
  String get adminLibrarySectionMetadata => 'Metatiedot';

  @override
  String get adminLibrarySectionEmbedded => 'Upotetut tiedot';

  @override
  String get adminLibrarySectionSubtitles => 'Tekstitykset';

  @override
  String get adminLibrarySectionImages => 'Kuvat';

  @override
  String get adminLibrarySectionSeries => 'Sarjat';

  @override
  String get adminLibrarySectionMusic => 'Musiikki';

  @override
  String get adminLibrarySectionMovies => 'Elokuvat';

  @override
  String get adminLibRealtimeMonitor => 'Ota reaaliaikainen valvonta käyttöön';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Tunnista tiedostomuutokset ja käsittele ne automaattisesti.';

  @override
  String get adminLibArchiveMediaFiles => 'Käsittele arkistot mediatiedostoina';

  @override
  String get adminLibEnablePhotos => 'Näytä valokuvat';

  @override
  String get adminLibSaveLocalMetadata => 'Tallenna kuvat mediakansioihin';

  @override
  String get adminLibRefreshInterval => 'Metatietojen automaattinen päivitys';

  @override
  String get adminLibRefreshNever => 'Ei koskaan';

  @override
  String get adminLibDefault => 'Oletus';

  @override
  String get adminLibDisplayTitle => 'Näyttö';

  @override
  String get adminLibDisplaySection => 'Kirjaston näyttö';

  @override
  String get adminLibFolderView =>
      'Näytä kansionäkymä tavallisille mediakansioille';

  @override
  String get adminLibSpecialsInSeasons =>
      'Näytä erikoisjaksot niiden esityskausien sisällä';

  @override
  String get adminLibGroupMovies => 'Ryhmittele elokuvat kokoelmiin';

  @override
  String get adminLibGroupShows => 'Ryhmittele sarjat kokoelmiin';

  @override
  String get adminLibExternalSuggestions =>
      'Näytä ulkoista sisältöä ehdotuksissa';

  @override
  String get adminLibDateAddedSection => 'Lisäyspäivän toiminta';

  @override
  String get adminLibDateAddedLabel => 'Käytä lisäyspäivänä';

  @override
  String get adminLibDateAddedImport => 'Kirjastoon skannauksen päivämäärä';

  @override
  String get adminLibDateAddedFile => 'Tiedoston luontipäivämäärä';

  @override
  String get adminLibMetadataTitle => 'Metatiedot ja kuvat';

  @override
  String get adminLibMetadataLangSection => 'Ensisijainen metatietojen kieli';

  @override
  String get adminLibChaptersSection => 'Luvut';

  @override
  String get adminLibDummyChapterDuration => 'Korvikelukujen kesto (sekuntia)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Lukujen pituus medialle, jolla ei ole omia lukuja. Poista käytöstä arvolla 0.';

  @override
  String get adminLibChapterImageResolution => 'Lukukuvien tarkkuus';

  @override
  String get adminLibNfoTitle => 'NFO-asetukset';

  @override
  String get adminLibNfoHelp =>
      'NFO-metatiedot ovat yhteensopivia Kodin ja vastaavien sovellusten kanssa. Asetukset koskevat kaikkia kirjastoja, jotka tallentavat NFO-metatietoja.';

  @override
  String get adminLibKodiUser =>
      'Käyttäjä, jonka katselutiedot tallennetaan NFO-tiedostoihin';

  @override
  String get adminLibSaveImagePaths => 'Tallenna kuvapolut NFO-tiedostoihin';

  @override
  String get adminLibPathSubstitution =>
      'Ota polkujen korvaus käyttöön NFO-kuvapoluille';

  @override
  String get adminLibExtraThumbs =>
      'Kopioi extrafanart-kuvat extrathumbs-kansioon';

  @override
  String get adminLibNone => 'Ei mitään';

  @override
  String adminLibRefreshDays(int days) {
    return '$days päivää';
  }

  @override
  String get adminLibEmbeddedTitles => 'Käytä upotettuja nimikkeitä';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Käytä upotettuja nimikkeitä lisämateriaalille';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'Käytä upotettuja jaksotietoja';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Salli upotetut tekstitykset';

  @override
  String get adminLibEmbeddedAllowAll => 'Salli kaikki';

  @override
  String get adminLibEmbeddedAllowText => 'Vain teksti';

  @override
  String get adminLibEmbeddedAllowImage => 'Vain kuva';

  @override
  String get adminLibEmbeddedAllowNone => 'Ei mitään';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Ohita lataus, jos upotetut tekstitykset ovat olemassa';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Ohita lataus, jos ääniraita vastaa latauskieltä';

  @override
  String get adminLibRequirePerfectMatch => 'Vaadi täydellinen tekstitysosuma';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Tallenna tekstitykset mediakansioihin';

  @override
  String get adminLibChapterImageExtraction => 'Pura lukukuvat';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Pura lukukuvat kirjastoskannauksen aikana';

  @override
  String get adminLibTrickplayExtraction =>
      'Ota Trickplay-kuvien purku käyttöön';

  @override
  String get adminLibTrickplayDuringScan =>
      'Pura Trickplay-kuvat kirjastoskannauksen aikana';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Tallenna Trickplay-kuvat mediakansioihin';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Yhdistä automaattisesti sarjat, jotka on jaettu useaan kansioon';

  @override
  String get adminLibSeasonZeroName => 'Kauden nolla näyttönimi';

  @override
  String get adminLibLufsScan =>
      'Ota LUFS-skannaus käyttöön äänen normalisointia varten';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Suosi epästandardia artistitunnistetta';

  @override
  String get adminLibAutoAddToCollection =>
      'Lisää elokuvat kokoelmiin automaattisesti';

  @override
  String get adminLibraryNameRequired => 'Kirjaston nimi on pakollinen';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Kirjaston luominen epäonnistui: $error';
  }

  @override
  String get adminLibraryName => 'Kirjaston nimi';

  @override
  String get adminSelectedPaths => 'Valitut polut:';

  @override
  String get adminNoPathsAdded =>
      'Polkuja ei lisätty (voidaan lisätä myöhemmin)';

  @override
  String get adminCreateLibrary => 'Luo kirjasto';

  @override
  String get paths => 'Polut:';

  @override
  String get adminDisableUser => 'Poista käyttäjä käytöstä';

  @override
  String get adminEnableUser => 'Ota käyttäjä käyttöön';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Poistetaanko $name käytöstä? He eivät voi kirjautua sisään.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Otetaanko $name käyttöön? He voivat kirjautua sisään uudelleen.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Käyttäjä \"$name\" poistettu käytöstä';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Käyttäjä \"$name\" käytössä';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Käyttäjäkäytännön päivitys epäonnistui: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Käyttäjien lataaminen epäonnistui';

  @override
  String get adminSearchUsers => 'Etsi käyttäjiä';

  @override
  String get adminEditUser => 'Muokkaa käyttäjää';

  @override
  String get adminAddUser => 'Lisää käyttäjä';

  @override
  String adminUserCreateFailed(String error) {
    return 'Käyttäjän luominen epäonnistui: $error';
  }

  @override
  String get adminCreateUser => 'Luo käyttäjä';

  @override
  String get adminPasswordOptional => 'Salasana (valinnainen)';

  @override
  String get adminUsernameRequired => 'Käyttäjätunnus ei voi olla tyhjä';

  @override
  String get adminNoProfileChanges => 'Ei tallennettavia profiilimuutoksia';

  @override
  String get adminProfileSaved => 'Profiili tallennettu';

  @override
  String adminSaveFailed(String error) {
    return 'Tallennus epäonnistui: $error';
  }

  @override
  String get adminPermissionsSaved => 'Käyttöoikeudet tallennettu';

  @override
  String get adminPasswordsMismatch => 'Salasanat eivät täsmää';

  @override
  String adminFailed(String error) {
    return 'Epäonnistui: $error';
  }

  @override
  String get adminUserLoadFailed => 'Käyttäjän lataaminen epäonnistui';

  @override
  String get adminBackToUsers => 'Takaisin Käyttäjiin';

  @override
  String get adminSaveProfile => 'Tallenna profiili';

  @override
  String get adminDeleteUser => 'Poista käyttäjä';

  @override
  String get admin => 'Järjestelmänvalvoja';

  @override
  String get adminFullAccessWarning =>
      'Järjestelmänvalvojilla on täydellinen pääsy palvelimeen. Myönnä varoen.';

  @override
  String get administrator => 'Järjestelmänvalvoja';

  @override
  String get adminHiddenUser => 'Piilotettu käyttäjä';

  @override
  String get disabled => 'Ei käytössä';

  @override
  String get adminAllowMediaPlayback => 'Salli median toisto';

  @override
  String get adminAllowAudioTranscoding => 'Salli äänen transkoodaus';

  @override
  String get adminAllowVideoTranscoding => 'Salli videon transkoodaus';

  @override
  String get adminAllowRemuxing => 'Salli sekoittaminen';

  @override
  String get adminForceRemoteTranscoding => 'Pakota etälähteen transkoodaus';

  @override
  String get adminAllowContentDeletion => 'Salli sisällön poistaminen';

  @override
  String get adminAllowContentDownloading => 'Salli sisällön lataaminen';

  @override
  String get adminAllowPublicSharing => 'Salli julkinen jakaminen';

  @override
  String get adminAllowRemoteControl => 'Salli muiden käyttäjien kauko-ohjaus';

  @override
  String get adminAllowSharedDeviceControl => 'Salli jaettu laitehallinta';

  @override
  String get adminAllowRemoteAccess => 'Salli etäkäyttö';

  @override
  String get adminRemoteBitrateLimit =>
      'Etäasiakkaan bittinopeusrajoitus (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Jätä tyhjäksi ilman rajoituksia';

  @override
  String get adminMaxActiveSessions => 'Aktiivisten istuntojen enimmäismäärä';

  @override
  String get adminAllowLiveTvAccess => 'Salli suoran television käyttö';

  @override
  String get adminAllowLiveTvManagement => 'Salli live-TV:n hallinta';

  @override
  String get adminAllowCollectionManagement => 'Salli kokoelman hallinta';

  @override
  String get adminAllowSubtitleManagement => 'Salli tekstityksen hallinta';

  @override
  String get adminAllowLyricManagement => 'Salli sanoituksen hallinta';

  @override
  String get adminSavePermissions => 'Tallenna käyttöoikeudet';

  @override
  String get adminEnableAllLibraryAccess => 'Salli pääsy kaikkiin kirjastoihin';

  @override
  String get adminSaveAccess => 'Tallenna käyttöoikeus';

  @override
  String get adminChangePassword => 'Vaihda salasana';

  @override
  String get adminNewPassword => 'Uusi salasana';

  @override
  String get adminConfirmPassword => 'Vahvista salasana';

  @override
  String get adminSetPassword => 'Aseta salasana';

  @override
  String get adminResetPassword => 'Palauta salasana';

  @override
  String get adminPasswordReset => 'Salasanan palautus';

  @override
  String get adminPasswordUpdated => 'Salasana päivitetty';

  @override
  String get adminUserSettings => 'Käyttäjäasetukset';

  @override
  String get adminLibraryAccess => 'Kirjaston pääsy';

  @override
  String get adminDeviceAndChannelAccess => 'Laitteen ja kanavan käyttöoikeus';

  @override
  String get adminEnableAllDevices => 'Salli pääsy kaikkiin laitteisiin';

  @override
  String get adminEnableAllChannels => 'Salli pääsy kaikille kanaville';

  @override
  String get adminParentalControl => 'Lapsilukko';

  @override
  String get adminMaxParentalRating => 'Suurin sallittu ikäraja';

  @override
  String get adminMaxParentalRatingHint =>
      'Tätä korkeamman ikärajan sisältö piilotetaan tältä käyttäjältä.';

  @override
  String get adminParentalRatingNone => 'Ei mitään';

  @override
  String get adminBlockUnratedItems =>
      'Estä kohteet, joiden ikärajatieto puuttuu tai on tuntematon';

  @override
  String get adminUnratedBook => 'Kirjat';

  @override
  String get adminUnratedChannelContent => 'Kanavat';

  @override
  String get adminUnratedLiveTvChannel => 'Live-TV';

  @override
  String get adminUnratedMovie => 'Elokuvat';

  @override
  String get adminUnratedMusic => 'Musiikki';

  @override
  String get adminUnratedTrailer => 'Trailerit';

  @override
  String get adminUnratedSeries => 'Sarjat';

  @override
  String get adminAccessSchedules => 'Käyttöaikataulut';

  @override
  String get adminAccessSchedulesHint =>
      'Salli käyttö vain alla määritettyinä aikoina. Ilman aikataulua käyttö on sallittu koko päivän.';

  @override
  String get adminAddSchedule => 'Lisää aikataulu';

  @override
  String get adminScheduleDay => 'Päivä';

  @override
  String get adminScheduleStart => 'Alkaa';

  @override
  String get adminScheduleEnd => 'Päättyy';

  @override
  String get adminDayEveryday => 'Joka päivä';

  @override
  String get adminDayWeekday => 'Arkipäivä';

  @override
  String get adminDayWeekend => 'Viikonloppu';

  @override
  String get adminDaySunday => 'Sunnuntai';

  @override
  String get adminDayMonday => 'Maanantai';

  @override
  String get adminDayTuesday => 'Tiistai';

  @override
  String get adminDayWednesday => 'Keskiviikko';

  @override
  String get adminDayThursday => 'Torstai';

  @override
  String get adminDayFriday => 'Perjantai';

  @override
  String get adminDaySaturday => 'Lauantai';

  @override
  String get adminAllowedTags => 'Sallitut tunnisteet';

  @override
  String get adminAllowedTagsHint =>
      'Vain näillä tunnisteilla merkitty sisältö näytetään. Jätä tyhjäksi salliaksesi kaiken.';

  @override
  String get adminBlockedTags => 'Estetyt tunnisteet';

  @override
  String get adminBlockedTagsHint =>
      'Näillä tunnisteilla merkitty sisältö piilotetaan tältä käyttäjältä.';

  @override
  String get adminAddTag => 'Lisää tunniste';

  @override
  String get adminEnabledDevices => 'Sallitut laitteet';

  @override
  String get adminEnabledChannels => 'Sallitut kanavat';

  @override
  String get adminAuthProvider => 'Todennuksen tarjoaja';

  @override
  String get adminPasswordResetProvider => 'Salasanan palautuksen tarjoaja';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Epäonnistuneiden kirjautumisyritysten enimmäismäärä ennen lukitusta';

  @override
  String get adminLoginAttemptsHint =>
      'Käytä oletusta arvolla 0 tai poista lukitus käytöstä arvolla -1.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay-käyttöoikeus';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Salli ryhmien luominen ja niihin liittyminen';

  @override
  String get adminSyncPlayJoin => 'Salli ryhmiin liittyminen';

  @override
  String get adminSyncPlayNone => 'Ei käyttöoikeutta';

  @override
  String get adminContentDeletionFolders =>
      'Salli sisällön poistaminen kansioista';

  @override
  String get adminResetPasswordWarning =>
      'Tämä poistaa salasanan. Käyttäjä voi kirjautua sisään ilman salasanaa.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Palvelin palautti HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Haluatko varmasti poistaa $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Käyttäjä \"$name\" poistettu';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Käyttäjän poistaminen epäonnistui: $error';
  }

  @override
  String get adminCreateApiKey => 'Luo API-avain';

  @override
  String get adminAppName => 'Sovelluksen nimi';

  @override
  String get adminApiKeyCreated => 'API-avain luotu';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Avain luotu onnistuneesti. Palvelin ei palauttanut merkkiä. Tarkista palvelimen API-avaimet.';

  @override
  String get adminKeyCopied => 'Avain kopioitu leikepöydälle';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Avaimen luominen epäonnistui: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Palvelimen vastauksesta puuttuu avaintunnus';

  @override
  String get adminRevokeApiKey => 'Peruuta API-avain';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Perutaanko avain kohteelle $name?';
  }

  @override
  String get adminApiKeyRevoked => 'API-avain peruutettu';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Avaimen peruuttaminen epäonnistui: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API-avaimien lataaminen epäonnistui';

  @override
  String get adminApiKeysTitle => 'API-avaimet';

  @override
  String get adminCreateKey => 'Luo avain';

  @override
  String get adminNoApiKeys => 'API-avaimia ei löytynyt';

  @override
  String get adminUnknownApp => 'Tuntematon sovellus';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Tunnus: $token\\nLuotu: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Luo varmuuskopio';

  @override
  String get adminBackupInclude =>
      'Valitse, mitä varmuuskopioon sisällytetään.';

  @override
  String get adminBackupDatabase => 'Tietokanta';

  @override
  String get adminBackupDatabaseAlways => 'Aina mukana';

  @override
  String get adminBackupMetadata => 'Metatiedot';

  @override
  String get adminBackupSubtitles => 'Tekstitykset';

  @override
  String get adminBackupTrickplay => 'Trickplay-kuvat';

  @override
  String get adminCreatingBackup => 'Luodaan varmuuskopiota...';

  @override
  String get adminBackupCreated => 'Varmuuskopion luominen onnistui';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Varmuuskopion luominen epäonnistui: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Palvelimen vastauksesta puuttuu varmuuskopiopolku';

  @override
  String adminBackupManifest(String name) {
    return 'Manifesti: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Luettelon lataaminen epäonnistui: $error';
  }

  @override
  String get adminConfirmRestore => 'Vahvista palautus';

  @override
  String get adminRestoringBackup => 'Palautetaan varmuuskopiota...';

  @override
  String adminRestoreFailed(String error) {
    return 'Varmuuskopion palauttaminen epäonnistui: $error';
  }

  @override
  String get adminBackupsLoadFailed =>
      'Varmuuskopioiden lataaminen epäonnistui';

  @override
  String get adminCreateBackup => 'Luo varmuuskopio';

  @override
  String get adminNoBackups => 'Varmuuskopioita ei löytynyt';

  @override
  String get adminViewDetails => 'Näytä tiedot';

  @override
  String get restore => 'Palauttaa';

  @override
  String get adminLogsLoadFailed => 'Palvelinlokien lataaminen epäonnistui';

  @override
  String get adminNoLogFiles => 'Lokitiedostoja ei löytynyt';

  @override
  String get adminLogCopied => 'Loki kopioitu leikepöydälle';

  @override
  String get adminSaveLogFile => 'Tallenna lokitiedosto';

  @override
  String adminSavedTo(String path) {
    return 'Tallennettu kohteeseen $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Tiedoston tallennus epäonnistui: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return '$fileName lataus epäonnistui';
  }

  @override
  String get adminSearchInLog => 'Hae lokista';

  @override
  String get adminNoMatchingLines => 'Ei vastaavia rivejä';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Tehtävien lataaminen epäonnistui: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Ajastettuja tehtäviä ei löytynyt';

  @override
  String get adminNoTasksMatchFilter =>
      'Yksikään tehtävä ei vastaa nykyistä suodatinta';

  @override
  String adminTaskStartFailed(String error) {
    return 'Tehtävän aloitus epäonnistui: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Tehtävän pysäyttäminen epäonnistui: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Tehtävän lataaminen epäonnistui: $error';
  }

  @override
  String get adminRunNow => 'Suorita nyt';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Liipaisimen poistaminen epäonnistui: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Liipaisimen lisääminen epäonnistui: $error';
  }

  @override
  String get adminLastExecution => 'Viimeinen teloitus';

  @override
  String get adminTriggers => 'Liipaisimet';

  @override
  String get adminAddTrigger => 'Lisää triggeri';

  @override
  String get adminNoTriggers => 'Liipaimia ei ole määritetty';

  @override
  String get adminTriggerType => 'Liipaisimen tyyppi';

  @override
  String get adminTimeLimit => 'Aikaraja (valinnainen)';

  @override
  String get adminNoLimit => 'Ei rajaa';

  @override
  String adminHours(String hours) {
    return '$hours tunti(a)';
  }

  @override
  String get adminDayOfWeek => 'Viikon päivä';

  @override
  String get adminSearchPlugins => 'Hae laajennuksia...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Liitännäisen vaihto epäonnistui: $error';
  }

  @override
  String get adminUninstallPlugin => 'Poista laajennus';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Haluatko varmasti poistaa \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Laajennuksen poistaminen epäonnistui: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Paketin asennus epäonnistui: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Päivityksen asentaminen epäonnistui: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Laajennusten lataaminen epäonnistui: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'Mikään laajennus ei vastaa hakuasi';

  @override
  String get adminNoPluginsInstalled => 'Laajennuksia ei ole asennettu';

  @override
  String adminInstallUpdate(String version) {
    return 'Asenna päivitys (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Katalogin lataaminen epäonnistui: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'Ei hakuasi vastaavia paketteja';

  @override
  String get adminNoPackagesAvailable => 'Paketteja ei ole saatavilla';

  @override
  String get adminExperimentalIntegration => 'Kokeellinen integraatio';

  @override
  String get adminExperimentalWarning =>
      'Plugin-asetusten integrointi on vielä kokeellista. Jotkin asetussivut eivät välttämättä näy oikein.';

  @override
  String get continueAction => 'Jatkaa';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" poistetaan palvelimen uudelleenkäynnistyksen jälkeen';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Asennuksen poistaminen epäonnistui: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Päivitetään \"$name\" muotoon v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Asetuksia ei voi avata: todennustunnus puuttuu.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Liitännäisen lataaminen epäonnistui: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin ei löydy';

  @override
  String adminPluginVersion(String version) {
    return 'Versio $version';
  }

  @override
  String get adminEnablePlugin => 'Ota laajennus käyttöön';

  @override
  String get adminPluginSettingsPage => 'Plugin asetussivu';

  @override
  String get adminRevisionHistory => 'Versiohistoria';

  @override
  String get adminNoChangelog => 'Muutoslokia ei ole saatavilla.';

  @override
  String get adminRemoveRepository => 'Poista arkisto';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Haluatko varmasti poistaa \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Tietovarastojen tallentaminen epäonnistui: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Tietovarastojen lataaminen epäonnistui: $error';
  }

  @override
  String get adminRepositoryNameHint => 'esim. Jellyfin vakaa';

  @override
  String get adminRepositoryUrl => 'Tietovaraston URL-osoite';

  @override
  String get adminAddEntry => 'Lisää merkintä';

  @override
  String get adminInvalidUrl => 'Virheellinen URL-osoite';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Liitännäisen asetuksia ei voi ladata: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Ei voitu avata $uri';
  }

  @override
  String get adminOpenInBrowser => 'Avaa selaimessa';

  @override
  String get adminOpenExternally => 'Avaa ulkoisesti';

  @override
  String get adminGeneralSettings => 'Yleiset asetukset';

  @override
  String get adminServerName => 'Palvelimen nimi';

  @override
  String get adminPreferredMetadataCountry => 'Ensisijainen metatietojen maa';

  @override
  String get adminCachePath => 'Välimuistin polku';

  @override
  String get adminMetadataPath => 'Metatietojen polku';

  @override
  String get adminLibraryScanConcurrency =>
      'Kirjastoskannauksen samanaikaisuus';

  @override
  String get adminParallelImageEncodingLimit =>
      'Rinnakkaiskuvan koodausrajoitus';

  @override
  String get adminSlowResponseThreshold => 'Hitaan vasteen kynnys (ms)';

  @override
  String get adminBrandingSaved => 'Brändäysasetukset tallennettu';

  @override
  String get adminBrandingLoadFailed =>
      'Brändäysasetusten lataaminen epäonnistui';

  @override
  String get adminLoginDisclaimer => 'Kirjautumisen vastuuvapauslauseke';

  @override
  String get adminLoginDisclaimerHint => 'HTML näkyy kirjautumislomakkeen alla';

  @override
  String get adminCustomCss => 'Mukautettu CSS';

  @override
  String get adminCustomCssHint =>
      'Verkkokäyttöliittymään sovellettu mukautettu CSS';

  @override
  String get adminEnableSplashScreen => 'Ota aloitusnäyttö käyttöön';

  @override
  String get adminStreamingSaved => 'Suoratoistoasetukset tallennettu';

  @override
  String get adminStreamingLoadFailed =>
      'Suoratoistoasetusten lataaminen epäonnistui';

  @override
  String get adminStreamingDescription =>
      'Aseta globaalit suoratoiston bittinopeusrajoitukset etäyhteyksille.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Etäasiakkaan bittinopeusrajoitus (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Jätä tyhjäksi tai 0 rajattomasti';

  @override
  String get adminPlaybackSaved => 'Toistoasetukset tallennettu';

  @override
  String get adminPlaybackLoadFailed =>
      'Toistoasetusten lataaminen epäonnistui';

  @override
  String get adminPlaybackTranscoding => 'Toisto / Transkoodaus';

  @override
  String get adminHardwareAcceleration => 'Laitteistokiihdytys';

  @override
  String get adminVaapiDevice => 'VA-API laite';

  @override
  String get adminEnableHardwareEncoding => 'Ota käyttöön laitteistokoodaus';

  @override
  String get adminEnableHardwareDecoding =>
      'Ota laitteiston dekoodaus käyttöön:';

  @override
  String get adminEncodingThreads => 'Säikeiden koodaus';

  @override
  String get adminAutomatic => '0 = automaattinen';

  @override
  String get adminTranscodingTempPath => 'Transkoodaus lämpötilapolku';

  @override
  String get adminEnableFallbackFont => 'Ota varafontti käyttöön';

  @override
  String get adminFallbackFontPath => 'Varafontin polku';

  @override
  String get adminAllowSegmentDeletion => 'Salli segmentin poistaminen';

  @override
  String get adminSegmentKeepSeconds => 'Segmentin säilytys (sekuntia)';

  @override
  String get adminThrottleBuffering => 'Kaasun puskurointi';

  @override
  String get adminTrickplaySaved => 'Trickplay-asetukset tallennettu';

  @override
  String get adminTrickplayLoadFailed =>
      'Trickplay-asetusten lataaminen epäonnistui';

  @override
  String get adminEnableHardwareAcceleration =>
      'Ota käyttöön laitteistokiihdytys';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Ota käyttöön vain avainkehysten purkaminen';

  @override
  String get adminKeyFrameSubtitle => 'Nopeampi mutta pienempi tarkkuus';

  @override
  String get adminScanBehavior => 'Skannauskäyttäytyminen';

  @override
  String get adminProcessPriority => 'Prosessin prioriteetti';

  @override
  String get adminImageSettings => 'Kuva-asetukset';

  @override
  String get adminIntervalMs => 'Aikaväli (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Kuinka usein ottaa kuvia';

  @override
  String get adminWidthResolutions => 'Leveyden resoluutiot';

  @override
  String get adminTileWidth => 'Laattojen leveys';

  @override
  String get adminTileHeight => 'Laattojen korkeus';

  @override
  String get adminQualitySubtitle =>
      'Pienemmät arvot = parempi laatu, suuremmat tiedostot';

  @override
  String get adminProcessThreads => 'Käsittele säikeitä';

  @override
  String get adminResumeSaved => 'Jatka asetukset tallennettu';

  @override
  String get adminResumeLoadFailed =>
      'Jatkamisasetusten lataaminen epäonnistui';

  @override
  String get adminResumeDescription =>
      'Määritä, milloin sisältö merkitään osittain tai kokonaan toistetuksi.';

  @override
  String get adminMinResumePercentage => 'Minimi jatkamisprosentti';

  @override
  String get adminMinResumeSubtitle =>
      'Sisältöä on toistettava tämän prosenttiosuuden yli, jotta edistyminen tallentuu';

  @override
  String get adminMaxResumePercentage => 'Maksimi jatkamisprosentti';

  @override
  String get adminMaxResumeSubtitle =>
      'Sisältö katsotaan kokonaan toistetuksi tämän prosenttiosuuden jälkeen';

  @override
  String get adminMinResumeDuration =>
      'Ansioluettelon vähimmäiskesto (sekuntia)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Tätä lyhyempiä tuotteita ei voida jatkaa';

  @override
  String get audiobooks => 'Äänikirjat';

  @override
  String get adminMinAudiobookResume =>
      'Äänikirjan ansioluettelon vähimmäisprosentti';

  @override
  String get adminMaxAudiobookResume =>
      'Äänikirjan ansioluettelon enimmäisprosentti';

  @override
  String get adminNetworkingSaved =>
      'Verkkoasetukset tallennettu. Palvelin voi olla tarpeen käynnistää uudelleen.';

  @override
  String get adminNetworkingLoadFailed =>
      'Verkkoasetusten lataaminen epäonnistui';

  @override
  String get adminNetworkingWarning =>
      'Verkkoasetusten muutokset voivat vaatia palvelimen uudelleenkäynnistyksen.';

  @override
  String get adminEnableRemoteAccess => 'Ota etäkäyttö käyttöön';

  @override
  String get ports => 'Portit';

  @override
  String get adminHttpPort => 'HTTP-portti';

  @override
  String get adminHttpsPort => 'HTTPS-portti';

  @override
  String get adminPublicHttpsPort => 'Julkinen HTTPS-portti';

  @override
  String get adminBaseUrl => 'Perus-URL-osoite';

  @override
  String get adminBaseUrlHint => 'esim. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Ota HTTPS käyttöön';

  @override
  String get adminLocalNetwork => 'Paikallinen verkko';

  @override
  String get adminLocalNetworkAddresses => 'Paikalliset verkko-osoitteet';

  @override
  String get adminKnownProxies => 'Tunnetut välityspalvelimet';

  @override
  String get adminRemoteIpFilter => 'Etä-IP-suodatin';

  @override
  String get adminRemoteIpFilterEntries => 'Etä-IP-suodatin';

  @override
  String get adminCertificatePath => 'Varmenteen polku';

  @override
  String get whitelist => 'Valkoinen lista';

  @override
  String get blacklist => 'Musta lista';

  @override
  String get notSet => 'Ei asetettu';

  @override
  String get adminMetadataSaved => 'Metatiedot tallennettu';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Metatietojen lataus epäonnistui: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Metatietojen tallennus epäonnistui: $error';
  }

  @override
  String get adminRefreshMetadata => 'Päivitä metatiedot';

  @override
  String get recursive => 'Rekursiivinen';

  @override
  String get adminReplaceAllMetadata => 'Korvaa kaikki metatiedot';

  @override
  String get adminReplaceAllImages => 'Korvaa kaikki kuvat';

  @override
  String get adminMetadataRefreshRequested =>
      'Metatietojen päivitystä pyydetty';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Metatietojen päivittäminen epäonnistui: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Etäosumia ei löytynyt';

  @override
  String get adminRemoteResults => 'Etätulokset';

  @override
  String get adminRemoteMetadataApplied =>
      'Etäsisällönkuvaustiedot otettu käyttöön';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Etähaku epäonnistui: $error';
  }

  @override
  String get adminUpdateContentType => 'Päivitä sisältötyyppi';

  @override
  String get adminContentType => 'Sisällön tyyppi';

  @override
  String get adminContentTypeUpdated => 'Sisältötyyppi päivitetty';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Sisältötyypin päivittäminen epäonnistui: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Metatietoeditorin lataaminen epäonnistui';

  @override
  String get adminNoPeopleEntries => 'Ei henkilömerkintöjä';

  @override
  String get adminNoExternalIds => 'Ulkoisia tunnuksia ei ole saatavilla';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType kuva päivitetty';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Kuvan lataaminen epäonnistui: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Kuvamuotoa ei tueta';

  @override
  String get adminImageReadFailed => 'Valitun kuvan lukeminen epäonnistui';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType kuva ladattu';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Kuvan lataaminen epäonnistui: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Poista $imageType-kuva';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType kuva poistettu';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Kuvan poistaminen epäonnistui: $error';
  }

  @override
  String get adminAllProviders => 'Kaikki palveluntarjoajat';

  @override
  String get adminNoRemoteImages => 'Etäkuvia ei löytynyt';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Virittimen etsintä epäonnistui: $error';
  }

  @override
  String get adminAddTuner => 'Lisää viritin';

  @override
  String get adminEditTuner => 'Muokkaa viritintä';

  @override
  String get adminTunerTypeM3u => 'M3U-viritin';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Tiedosto tai URL';

  @override
  String get adminTunerIpAddress => 'Virittimen IP-osoite';

  @override
  String get adminTunerFriendlyName => 'Näyttönimi';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Samanaikaisten yhteyksien raja';

  @override
  String get adminTunerCountHelp =>
      'Virittimen kerralla sallimien lähetysvirtojen enimmäismäärä. Rajoittamaton arvolla 0.';

  @override
  String get adminTunerFallbackBitrate =>
      'Suoratoiston varabittinopeuden yläraja';

  @override
  String get adminTunerImportFavoritesOnly => 'Tuo vain suosikkikanavat';

  @override
  String get adminTunerAllowHwTranscoding => 'Salli laitteistotranskoodaus';

  @override
  String get adminTunerAllowFmp4 => 'Salli fMP4-transkoodaussäiliö';

  @override
  String get adminTunerAllowStreamSharing => 'Salli lähetysvirran jakaminen';

  @override
  String get adminTunerEnableStreamLooping =>
      'Ota lähetysvirran silmukointi käyttöön';

  @override
  String get adminTunerIgnoreDts => 'Ohita DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Lue syöte natiivilla kuvataajuudella';

  @override
  String get adminEditProvider => 'Muokkaa tarjoajaa';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Tiedosto tai URL';

  @override
  String get adminXmltvMoviePrefix => 'Elokuvien etuliite';

  @override
  String get adminXmltvMovieCategories => 'Elokuvakategoriat';

  @override
  String get adminXmltvCategoriesHelp =>
      'Erota useat kategoriat pystyviivalla.';

  @override
  String get adminXmltvKidsCategories => 'Lastenohjelmien kategoriat';

  @override
  String get adminXmltvNewsCategories => 'Uutiskategoriat';

  @override
  String get adminXmltvSportsCategories => 'Urheilukategoriat';

  @override
  String get adminSdUsername => 'Käyttäjätunnus';

  @override
  String get adminSdPassword => 'Salasana';

  @override
  String get adminSdCountry => 'Maa';

  @override
  String get adminSdCountrySelect => 'Valitse maa';

  @override
  String get adminSdPostalCode => 'Postinumero';

  @override
  String get adminSdGetListings => 'Hae ohjelmatiedot';

  @override
  String get adminSdListings => 'Ohjelmatiedot';

  @override
  String get adminEnableAllTuners => 'Ota kaikki virittimet käyttöön';

  @override
  String get adminTunerType => 'Virittimen tyyppi';

  @override
  String get adminTunerAdded => 'Viritin lisätty';

  @override
  String adminTunerAddFailed(String error) {
    return 'Virittimen lisääminen epäonnistui: $error';
  }

  @override
  String get adminAddGuideProvider => 'Lisää oppaan tarjoaja';

  @override
  String get adminProviderType => 'Palveluntarjoajan tyyppi';

  @override
  String get adminProviderAdded => 'Palveluntarjoaja lisätty';

  @override
  String adminProviderAddFailed(String error) {
    return 'Palveluntarjoajan lisääminen epäonnistui: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Virittimen poistaminen epäonnistui: $error';
  }

  @override
  String get adminTunerResetRequested => 'Virittimen nollauspyyntö';

  @override
  String adminTunerResetFailed(String error) {
    return 'Virittimen nollaus epäonnistui: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Tämä viritintyyppi ei tue nollausta.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Palveluntarjoajan poistaminen epäonnistui: $error';
  }

  @override
  String get adminRecordingSettings => 'Tallennusasetukset';

  @override
  String get adminPrePadding => 'Esitäyttö (minuutteja)';

  @override
  String get adminPostPadding => 'Jälkitäyte (minuutteja)';

  @override
  String get adminRecordingPath => 'Tallennuspolku';

  @override
  String get adminSeriesRecordingPath => 'Sarjan tallennuspolku';

  @override
  String get adminMovieRecordingPath => 'Elokuvatallenteiden polku';

  @override
  String get adminGuideDays => 'Ohjelmaoppaan päivien määrä';

  @override
  String get adminGuideDaysAuto => 'Automaattinen';

  @override
  String adminGuideDaysValue(int days) {
    return '$days päivää';
  }

  @override
  String get adminRecordingPostProcessor => 'Jälkikäsittelysovelluksen polku';

  @override
  String get adminRecordingPostProcessorArgs => 'Jälkikäsittelijän argumentit';

  @override
  String get adminSaveRecordingNfo => 'Tallenna tallenteen NFO-metatiedot';

  @override
  String get adminSaveRecordingImages => 'Tallenna tallenteen kuvat';

  @override
  String get adminLiveTvSectionTiming => 'Ajoitus';

  @override
  String get adminLiveTvSectionPaths => 'Tallennuspolut';

  @override
  String get adminLiveTvSectionPostProcessing => 'Jälkikäsittely';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Ohjelmaopas: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Tallennusasetukset tallennettu';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Asetusten tallentaminen epäonnistui: $error';
  }

  @override
  String get adminSetChannelMappings => 'Aseta kanavakartoitukset';

  @override
  String get adminMappingJson => 'Kartoitus JSON';

  @override
  String get adminMappingJsonHint => 'Esimerkki: kartoittaa JSON-hyötykuorma';

  @override
  String get adminChannelMappingsUpdated => 'Kanavakartoitukset päivitetty';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Kartoitusten päivittäminen epäonnistui: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Live-TV-hallinnan lataaminen epäonnistui';

  @override
  String get adminTunerDevices => 'Viritinlaitteet';

  @override
  String get adminNoTunerHosts => 'Viritinisäntiä ei ole määritetty';

  @override
  String get adminGuideProviders => 'Opaspalveluntarjoajat';

  @override
  String get adminRefreshGuideData => 'Päivitä ohjelmaoppaan tiedot';

  @override
  String get adminGuideRefreshStarted => 'Ohjelmaoppaan päivitys aloitettu';

  @override
  String get adminGuideRefreshUnavailable =>
      'Ohjelmaoppaan päivitystehtävä ei ole käytettävissä tällä palvelimella.';

  @override
  String get adminAddProvider => 'Lisää Palveluntarjoaja';

  @override
  String get adminNoListingProviders => 'Tietojen tarjoajia ei ole määritetty';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Tallennuspolku: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Sarjan polku: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Esitäyttö: $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Jälkitäyte: $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Virittimen löytö';

  @override
  String get adminChannelMappings => 'Kanavakartoitukset';

  @override
  String get adminNoDiscoveredTuners => 'Ei vielä löydetty virittimiä';

  @override
  String get adminSettingsSaved => 'Asetukset tallennettu';

  @override
  String get adminBackupsNotAvailable =>
      'Varmuuskopiot eivät ole käytettävissä tässä palvelinversiossa.';

  @override
  String get adminRestoreWarning1 =>
      'Palauttaminen korvaa KAIKKI nykyiset palvelintiedot varmuuskopiotiedoilla.';

  @override
  String get adminRestoreWarning2 =>
      'Nykyiset palvelinasetukset, käyttäjät ja kirjastotiedot korvataan.';

  @override
  String get adminRestoreWarning3 =>
      'Palvelin käynnistyy uudelleen palautuksen jälkeen.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Palauta varmuuskopio $name nyt?';
  }

  @override
  String get adminRestoreRequested =>
      'Palautusta pyydetty. Palvelimen uudelleenkäynnistys saattaa katkaista tämän istunnon yhteyden.';

  @override
  String get adminBackupsTitle => 'Varmuuskopiot';

  @override
  String get adminUnknownDate => 'Tuntematon päivämäärä';

  @override
  String get adminUnnamedBackup => 'Nimetön varmuuskopio';

  @override
  String get adminLiveTvNotAvailable =>
      'Live-TV-hallinta ei ole käytettävissä tässä palvelinversiossa.';

  @override
  String get adminLiveTvTitle => 'Live-TV:n hallinto';

  @override
  String get adminApply => 'Käytä';

  @override
  String get adminNotSet => 'Ei asetettu';

  @override
  String get adminReset => 'Nollaa';

  @override
  String get adminLogsTitle => 'Palvelimen lokit';

  @override
  String get adminLogsNewestFirst => 'Uusin ensin';

  @override
  String get adminLogsOldestFirst => 'Vanhin ensin';

  @override
  String get adminLogsJustNow => 'Juuri nyt';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}min sitten';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h sitten';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d sitten';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName lataus epäonnistui';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count vastaa';
  }

  @override
  String get adminLogViewerNoMatches => 'Ei vastaavia rivejä';

  @override
  String get adminMetadataEditorTitle => 'Metatietoeditori';

  @override
  String get adminMetadataIdentify => 'Tunnista';

  @override
  String get adminMetadataType => 'Tyyppi';

  @override
  String get adminMetadataDetails => 'Yksityiskohdat';

  @override
  String get adminMetadataExternalIds => 'Ulkoiset tunnukset';

  @override
  String get adminMetadataImages => 'Kuvat';

  @override
  String get adminMetadataFieldTitle => 'Nimi';

  @override
  String get adminMetadataFieldSortTitle => 'Lajittele otsikko';

  @override
  String get adminMetadataFieldOriginalTitle => 'Alkuperäinen otsikko';

  @override
  String get adminMetadataFieldPremiereDate => 'Ensiesityspäivä (VVVV-KK-PP)';

  @override
  String get adminMetadataFieldEndDate => 'Päättymispäivä (VVVV-KK-PP)';

  @override
  String get adminMetadataFieldProductionYear => 'Tuotantovuosi';

  @override
  String get adminMetadataFieldOfficialRating => 'Virallinen luokitus';

  @override
  String get adminMetadataFieldCommunityRating => 'yhteisön luokitus';

  @override
  String get adminMetadataFieldCriticRating => 'Kriitikoiden luokitus';

  @override
  String get adminMetadataFieldCustomRating => 'Mukautettu arviointi';

  @override
  String get adminMetadataFieldTagline => 'Tunnuslause';

  @override
  String get adminMetadataFieldOverview => 'Yleiskatsaus';

  @override
  String get adminMetadataFieldDisplayOrder => 'Näyttöjärjestys';

  @override
  String get adminMetadataDisplayOrderAired => 'Esitetty';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate => 'Ensiesityspäivä';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absoluuttinen';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Digitaalinen';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Juonikaari';

  @override
  String get adminMetadataDisplayOrderProduction => 'Tuotanto';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Vaihtoehtoinen';

  @override
  String get adminMetadataDisplayOrderRegional => 'Alueellinen';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Vaihtoehtoinen DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Muokkauspäivämäärä';

  @override
  String get adminMetadataDisplayOrderSortName => 'Lajittele nimen mukaan';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Julkaisupäivä';

  @override
  String get adminMetadataSettings => 'Metatietojen asetukset';

  @override
  String get adminMetadataDownloadLanguage => 'Haluttu latauskieli';

  @override
  String get adminMetadataCountryRegion => 'Maa/alue';

  @override
  String get adminMetadataInheritHelp =>
      'Jätä tämä oletusasetukseksi, jolloin asetus periytyy yläkohteesta tai palvelimen oletusasetuksesta.';

  @override
  String get adminMetadataField3DFormat => '3D-muoto';

  @override
  String get adminMetadataPersonKindUnknown => 'Tuntematon';

  @override
  String get adminMetadataPersonKindActor => 'Näyttelijä';

  @override
  String get adminMetadataPersonKindDirector => 'Ohjaaja';

  @override
  String get adminMetadataPersonKindComposer => 'Säveltäjä';

  @override
  String get adminMetadataPersonKindWriter => 'Kirjailija';

  @override
  String get adminMetadataPersonKindGuestStar => 'Vierailija';

  @override
  String get adminMetadataPersonKindProducer => 'Tuottaja';

  @override
  String get adminMetadataPersonKindConductor => 'Kapellimestari';

  @override
  String get adminMetadataPersonKindLyricist => 'Sanoittaja';

  @override
  String get adminMetadataPersonKindArranger => 'Järjestä';

  @override
  String get adminMetadataPersonKindEngineer => 'Insinööri';

  @override
  String get adminMetadataPersonKindMixer => 'Sekoita';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixaaja';

  @override
  String get adminMetadataPersonKindCreator => 'Luoja';

  @override
  String get adminMetadataPersonKindArtist => 'Artisti';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albumin artisti';

  @override
  String get adminMetadataPersonKindAuthor => 'Tekijä';

  @override
  String get adminMetadataPersonKindIllustrator => 'Kuvittaja';

  @override
  String get adminMetadataPersonKindPenciller => 'Piirtäjä';

  @override
  String get adminMetadataPersonKindInker => 'Tussaaja';

  @override
  String get adminMetadataPersonKindColorist => 'Värimäärittelijä';

  @override
  String get adminMetadataPersonKindLetterer => 'Tekstaaja';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Kansitaiteilija';

  @override
  String get adminMetadataPersonKindEditor => 'Editori';

  @override
  String get adminMetadataPersonKindTranslator => 'Kääntäjä';

  @override
  String get adminMetadataPersonKindNarrator => 'Kertoja';

  @override
  String get adminMetadataAirDays => 'Lähetyspäivät';

  @override
  String get adminMetadataLockItem =>
      'Lukitse tämä kohde estääksesi tulevat metadatan muutokset';

  @override
  String get adminMetadataEnabledFields => 'Käytössä olevat kentät';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Poista valinta kentästä, jotta se lukitaan ja sen tietojen muuttaminen estetään.';

  @override
  String get adminMetadataLockFieldName => 'Nimi';

  @override
  String get adminMetadataLockFieldOverview => 'Yleiskatsaus';

  @override
  String get adminMetadataLockFieldGenres => 'Genret';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Ikäraja';

  @override
  String get adminMetadataLockFieldCast => 'Henkilöt';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Tuotantopaikat';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Syntymäpaikka';

  @override
  String get adminMetadataLockFieldRuntime => 'Kesto';

  @override
  String get adminMetadataLockFieldStudios => 'Studiot';

  @override
  String get adminMetadataLockFieldTags => 'Tagit';

  @override
  String get adminMetadataGenres => 'Genret';

  @override
  String get adminMetadataTags => 'Tunnisteet';

  @override
  String get adminMetadataStudios => 'Studiot';

  @override
  String get adminMetadataPeople => 'Ihmiset';

  @override
  String get adminMetadataAddGenre => 'Lisää genre';

  @override
  String get adminMetadataAddTag => 'Lisää tunniste';

  @override
  String get adminMetadataAddStudio => 'Lisää studio';

  @override
  String get adminMetadataAddPerson => 'Lisää henkilö';

  @override
  String get adminMetadataEditPerson => 'Muokkaa henkilöä';

  @override
  String get adminMetadataRole => 'Rooli';

  @override
  String get adminMetadataImagePrimary => 'Ensisijainen';

  @override
  String get adminMetadataImageBackdrop => 'Tausta';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banneri';

  @override
  String get adminMetadataImageThumb => 'Peukalo';

  @override
  String get adminMetadataRecursive => 'Rekursiivinen';

  @override
  String get adminMetadataProvider => 'Palveluntarjoaja';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType kuva päivitetty';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType kuva ladattu';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType kuva poistettu';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Kuvan lataaminen epäonnistui: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Valitun kuvan lukeminen epäonnistui';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Kuvan lataaminen epäonnistui: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Poista $imageType-kuva';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Tämä poistaa nykyisen kuvan kohteesta.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Kuvan poistaminen epäonnistui: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Valitse $imageType-kuva';
  }

  @override
  String get adminMetadataUpload => 'Lataa';

  @override
  String get adminMetadataUpdate => 'Päivittää';

  @override
  String get adminMetadataRemoteImage => 'Kaukokuva';

  @override
  String get adminPluginsInstalled => 'Asennettu';

  @override
  String get adminPluginsCatalog => 'Luettelo';

  @override
  String get adminPluginsActive => 'Aktiivinen';

  @override
  String get adminPluginsRestart => 'Käynnistä uudelleen';

  @override
  String get adminPluginsRestartRequired => 'Uudelleenkäynnistys vaaditaan';

  @override
  String get adminPluginsNoSearchResults =>
      'Mikään laajennus ei vastaa hakuasi';

  @override
  String get adminPluginsNoneInstalled => 'Laajennuksia ei ole asennettu';

  @override
  String get adminPluginsNoneActive => 'Ei aktiivisia laajennuksia';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Mikään laajennus ei vaadi palvelimen uudelleenkäynnistystä';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Päivitys saatavilla: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Päivitys saatavilla';

  @override
  String get adminPluginsPendingRemoval =>
      'Odottaa poistamista uudelleenkäynnistyksen jälkeen';

  @override
  String get adminPluginsChangesPending =>
      'Muutokset odottavat uudelleenkäynnistystä';

  @override
  String get adminPluginsEnable => 'Ota käyttöön';

  @override
  String get adminPluginsDisable => 'Poista käytöstä';

  @override
  String get adminPluginsInstallUpdate => 'Asenna päivitys';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Asenna päivitys (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Ei hakuasi vastaavia paketteja';

  @override
  String get adminPluginsCatalogEmpty => 'Paketteja ei ole saatavilla';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" asennetaan...';
  }

  @override
  String get adminPluginDetailExperimental => 'Kokeellinen integraatio';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Plugin-asetusten integrointi on vielä kokeellista. Jotkin kentät tai asettelut eivät ehkä vielä näy oikein.';

  @override
  String get adminPluginDetailToggle404 =>
      'Plugin vaihto epäonnistui. Palvelin ei löytänyt tätä laajennusversiota. Yritä päivittää laajennukset ja yritä sitten uudelleen.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Plugin vaihto epäonnistui. Tarkista lisätietoja palvelimen lokeista.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Asetukset';
  }

  @override
  String get adminPluginDetailDetails => 'Yksityiskohdat';

  @override
  String get adminPluginDetailDeveloper => 'Kehittäjä';

  @override
  String get adminPluginDetailRepository => 'Arkisto';

  @override
  String get adminPluginDetailBundled => 'Mukana';

  @override
  String get adminPluginDetailEnablePlugin => 'Ota laajennus käyttöön';

  @override
  String get adminPluginDetailRestartRequired =>
      'Palvelin on käynnistettävä uudelleen, jotta muutokset tulevat voimaan.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Tämä laajennus poistetaan palvelimen uudelleenkäynnistyksen jälkeen.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Tämä laajennus on toiminut väärin, eikä se välttämättä toimi oikein.';

  @override
  String get adminPluginDetailNotSupported =>
      'Nykyinen palvelinversio ei tue tätä laajennusta.';

  @override
  String get adminPluginDetailSuperseded =>
      'Tämä laajennus on korvattu uudemmalla versiolla.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Tietovarastojen lataaminen epäonnistui: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Poista arkisto';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Haluatko varmasti poistaa \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Poista';

  @override
  String adminReposSaveFailed(String error) {
    return 'Tietovarastojen tallentaminen epäonnistui: $error';
  }

  @override
  String get adminReposEmpty => 'Tietovarastoja ei ole määritetty';

  @override
  String get adminReposEmptySubtitle =>
      'Lisää arkisto selataksesi saatavilla olevia laajennuksia';

  @override
  String get adminReposUnnamed => '(nimetön)';

  @override
  String get adminReposEditTitle => 'Muokkaa arkistoa';

  @override
  String get adminReposAddTitle => 'Lisää arkisto';

  @override
  String get adminReposUrl => 'Tietovaraston URL-osoite';

  @override
  String get adminReposNameHint => 'esim. Jellyfin vakaa';

  @override
  String get adminPluginSettingsInvalidUrl => 'Virheellinen URL-osoite';

  @override
  String get adminGeneralSettingsTitle => 'Yleiset asetukset';

  @override
  String get adminGeneralMetadataLanguage => 'Ensisijainen metatietojen kieli';

  @override
  String get adminGeneralMetadataLanguageHint => 'esim. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Ensisijainen metatietojen maa';

  @override
  String get adminGeneralMetadataCountryHint => 'esim. USA, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Kirjastoskannauksen samanaikaisuus';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Rinnakkaiskuvan koodausrajoitus';

  @override
  String get adminUnknownError => 'Tuntematon virhe';

  @override
  String get adminBrowse => 'Selaa';

  @override
  String get adminCloseBrowser => 'Sulje selain';

  @override
  String get adminNetworkingTitle => 'Verkostoituminen';

  @override
  String get adminNetworkingRestartWarning =>
      'Verkkoasetusten muutokset voivat vaatia palvelimen uudelleenkäynnistyksen.';

  @override
  String get adminNetworkingRemoteAccess => 'Ota etäkäyttö käyttöön';

  @override
  String get adminNetworkingPorts => 'Portit';

  @override
  String get adminNetworkingHttpPort => 'HTTP-portti';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS-portti';

  @override
  String get adminNetworkingEnableHttps => 'Ota HTTPS käyttöön';

  @override
  String get adminNetworkingLocalNetwork => 'Paikallinen verkko';

  @override
  String get adminNetworkingLocalAddresses => 'Paikalliset verkko-osoitteet';

  @override
  String get adminNetworkingAddressHint => 'esim. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Tunnetut välityspalvelimet';

  @override
  String get adminNetworkingProxyHint => 'esim. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Valkoinen lista';

  @override
  String get adminNetworkingBlacklist => 'Musta lista';

  @override
  String get adminNetworkingAddEntry => 'Lisää merkintä';

  @override
  String get adminBrandingTitle => 'Brändäys';

  @override
  String get adminBrandingLoginDisclaimer =>
      'Kirjautumisen vastuuvapauslauseke';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML näkyy kirjautumislomakkeen alla';

  @override
  String get adminBrandingCustomCss => 'Mukautettu CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Verkkokäyttöliittymään sovellettu mukautettu CSS';

  @override
  String get adminBrandingEnableSplash => 'Ota aloitusnäyttö käyttöön';

  @override
  String get adminBrandingSplashUpload => 'Lataa kuva';

  @override
  String get adminBrandingSplashUploaded => 'Aloitusruutu päivitetty';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Aloitusruudun lataaminen epäonnistui';

  @override
  String get adminBrandingSplashDeleted => 'Aloitusruutu poistettu';

  @override
  String get adminBrandingNoSplash => 'Ei mukautettua aloitusruutua';

  @override
  String get adminPlaybackHwAccel => 'Laitteistokiihdytys';

  @override
  String get adminPlaybackHwAccelLabel => 'Laitteistokiihdytys';

  @override
  String get adminPlaybackEnableHwEncoding => 'Ota käyttöön laitteistokoodaus';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Ota laitteiston dekoodaus käyttöön:';

  @override
  String get adminPlaybackQsvDevice => 'QSV-laite';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Ota tehostettu NVDEC-purkaja käyttöön';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Suosi järjestelmän natiivia laitteistopurkajaa';

  @override
  String get adminPlaybackColorDepth => 'Laitteistopurun värisyvyys';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bittinen HEVC-purku';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bittinen VP9-purku';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bittinen purku';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bittinen purku';

  @override
  String get adminPlaybackHwEncodingSection => 'Laitteistokoodaus';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Salli HEVC-koodaus';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Salli AV1-koodaus';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Ota Intelin vähävirtainen H.264-koodain käyttöön';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Ota Intelin vähävirtainen HEVC-koodain käyttöön';

  @override
  String get adminPlaybackToneMapping => 'Sävykartoitus';

  @override
  String get adminPlaybackEnableTonemapping => 'Ota sävykartoitus käyttöön';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Ota VPP-sävykartoitus käyttöön';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Ota VideoToolbox-sävykartoitus käyttöön';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Sävykartoituksen algoritmi';

  @override
  String get adminPlaybackTonemappingMode => 'Sävykartoituksen tila';

  @override
  String get adminPlaybackTonemappingRange => 'Sävykartoituksen alue';

  @override
  String get adminPlaybackTonemappingDesat =>
      'Sävykartoituksen värikylläisyyden vähennys';

  @override
  String get adminPlaybackTonemappingPeak => 'Sävykartoituksen huippuarvo';

  @override
  String get adminPlaybackTonemappingParam => 'Sävykartoituksen parametri';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP-sävykartoituksen kirkkaus';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP-sävykartoituksen kontrasti';

  @override
  String get adminPlaybackPresetsQuality => 'Esiasetukset ja laatu';

  @override
  String get adminPlaybackEncoderPreset => 'Koodaimen esiasetus';

  @override
  String get adminPlaybackH264Crf => 'H.264-koodauksen CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) -koodauksen CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Lomituksenpoiston menetelmä';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Kaksinkertaista kuvataajuus lomitusta poistettaessa';

  @override
  String get adminPlaybackAudioSection => 'Ääni';

  @override
  String get adminPlaybackEnableAudioVbr => 'Ota äänen VBR-koodaus käyttöön';

  @override
  String get adminPlaybackDownmixBoost => 'Äänen alasmiksauksen korostus';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereoalasmiksauksen algoritmi';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Muksausjonon enimmäiskoko';

  @override
  String get adminPlaybackAutoOption => 'Automaattinen';

  @override
  String get adminPlaybackEncoding => 'Koodaus';

  @override
  String get adminPlaybackEncodingThreads => 'Säikeiden koodaus';

  @override
  String get adminPlaybackFallbackFont => 'Ota varafontti käyttöön';

  @override
  String get adminPlaybackFallbackFontPath => 'Varafontin polku';

  @override
  String get adminPlaybackStreaming => 'Suoratoisto';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Äänikirjat';

  @override
  String get adminResumeMinAudiobookPct =>
      'Äänikirjan ansioluettelon vähimmäisprosentti';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Äänikirjan ansioluettelon enimmäisprosentti';

  @override
  String get adminStreamingBitrateLimit =>
      'Etäasiakkaan bittinopeusrajoitus (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Jätä tyhjäksi tai 0 rajattomasti';

  @override
  String get adminTrickplayHwAccel => 'Ota käyttöön laitteistokiihdytys';

  @override
  String get adminTrickplayHwEncoding => 'Ota käyttöön laitteistokoodaus';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Ota käyttöön vain avainkehysten purkaminen';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Nopeampi mutta pienempi tarkkuus';

  @override
  String get adminTrickplayNonBlocking => 'Ei-esto';

  @override
  String get adminTrickplayBlocking => 'Estäminen';

  @override
  String get adminTrickplayPriorityHigh => 'Korkea';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Normaalia korkeampi';

  @override
  String get adminTrickplayPriorityNormal => 'Normaali';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Normaalin alapuolella';

  @override
  String get adminTrickplayPriorityIdle => 'Taustalla';

  @override
  String get adminTrickplayImageSettings => 'Kuva-asetukset';

  @override
  String get adminTrickplayInterval => 'Aikaväli (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Kuinka usein ottaa kuvia';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Pilkuilla erotetut pikselien leveydet (esim. 320)';

  @override
  String get adminTrickplayQuality => 'Laatu';

  @override
  String get adminTrickplayQScale => 'Laatuasteikko';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Pienemmät arvot = parempi laatu, suuremmat tiedostot';

  @override
  String get adminTrickplayJpegQuality => 'JPEG laatu';

  @override
  String get adminTrickplayProcessing => 'Käsittely';

  @override
  String get adminTasksEmpty => 'Ajastettuja tehtäviä ei löytynyt';

  @override
  String get adminTasksNoFilterMatch =>
      'Yksikään tehtävä ei vastaa nykyistä suodatinta';

  @override
  String get adminTaskCancelling => 'Peruutetaan...';

  @override
  String get adminTaskRunning => 'Suoritetaan...';

  @override
  String get adminTaskNeverRun => 'Älä koskaan suorita';

  @override
  String get adminTaskStop => 'Pysäytä';

  @override
  String get adminRunningTasks => 'Käynnissä olevat tehtävät';

  @override
  String get adminTaskRun => 'Suorita';

  @override
  String get adminTaskDetailLastExecution => 'Viimeinen teloitus';

  @override
  String get adminTaskDetailStarted => 'Aloitettu';

  @override
  String get adminTaskDetailEnded => 'Päättyi';

  @override
  String get adminTaskDetailDuration => 'Kesto';

  @override
  String get adminTaskDetailErrorLabel => 'Virhe:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Päivittäin klo $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Joka $day $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Joka $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Sovelluksen käynnistyksen yhteydessä';

  @override
  String get adminTaskTriggerTypeDaily => 'Päivittäin';

  @override
  String get adminTaskTriggerTypeWeekly => 'Viikoittain';

  @override
  String get adminTaskTriggerTypeInterval => 'Välillä';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervalli';

  @override
  String get adminTaskTriggerEveryHour => 'Joka tunti';

  @override
  String get adminTaskTriggerEvery6Hours => '6 tunnin välein';

  @override
  String get adminTaskTriggerEvery12Hours => '12 tunnin välein';

  @override
  String get adminTaskTriggerEvery24Hours => '24 tunnin välein';

  @override
  String get adminTaskTriggerEvery2Days => '2 päivän välein';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuntia',
      one: '1 tunti',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Aika';

  @override
  String get adminTaskTriggerNoLimit => 'Ei rajaa';

  @override
  String get adminActivityJustNow => 'Juuri nyt';

  @override
  String get adminActivityLastHour => 'Viimeinen tunti';

  @override
  String get adminActivityToday => 'Tänään';

  @override
  String get adminActivityYesterday => 'Eilen';

  @override
  String get adminActivityOlder => 'Vanhempi';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d sitten';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h sitten';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}min sitten';
  }

  @override
  String get adminActivityNow => 'nyt';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours t';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days pv';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Määritä trickplay-kuvien luominen esikatselun pikkukuvien etsimistä varten.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Julkinen HTTPS-portti';

  @override
  String get adminNetworkingBaseUrl => 'Perus-URL-osoite';

  @override
  String get adminNetworkingBaseUrlHint => 'esim. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Julkinen HTTP-portti';

  @override
  String get adminNetworkingRequireHttps => 'Vaadi HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Ohjaa kaikki etäpyynnöt HTTPS:ään. Ei vaikutusta, jos palvelimella ei ole voimassa olevaa varmennetta.';

  @override
  String get adminNetworkingCertPassword => 'Varmenteen salasana';

  @override
  String get adminNetworkingIpSettings => 'IP-asetukset';

  @override
  String get adminNetworkingEnableIpv4 => 'Ota IPv4 käyttöön';

  @override
  String get adminNetworkingEnableIpv6 => 'Ota IPv6 käyttöön';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Ota automaattinen porttien ohjaus käyttöön';

  @override
  String get adminNetworkingLocalSubnets => 'Lähiverkot';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Pilkulla tai rivinvaihdolla erotettu luettelo IP-osoitteista tai CIDR-aliverkoista, jotka katsotaan lähiverkoksi.';

  @override
  String get adminNetworkingPublishedUris =>
      'Julkaistut palvelimen URI-osoitteet';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Yhdistä aliverkko tai osoite julkaistuun URL-osoitteeseen, esim. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Varmenteen polku';

  @override
  String get adminNetworkingRemoteIpFilter => 'Etä-IP-suodatin';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Etä-IP-suodatin';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API laite';

  @override
  String get adminPlaybackAutomatic => '0 = automaattinen';

  @override
  String get adminPlaybackTranscodeTempPath => 'Transkoodaus lämpötilapolku';

  @override
  String get adminPlaybackSegmentDeletion => 'Salli segmentin poistaminen';

  @override
  String get adminPlaybackSegmentKeep => 'Segmentin säilytys (sekuntia)';

  @override
  String get adminPlaybackThrottleBuffering => 'Kaasun puskurointi';

  @override
  String get adminPlaybackThrottleDelay => 'Kuristuksen viive (sekuntia)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Salli tekstitysten purku lennossa';

  @override
  String get adminResumeMinPct => 'Minimi jatkamisprosentti';

  @override
  String get adminResumeMinPctSubtitle =>
      'Sisältöä on toistettava tämän prosenttiosuuden yli, jotta edistyminen tallentuu';

  @override
  String get adminResumeMaxPct => 'Maksimi jatkamisprosentti';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Sisältö katsotaan kokonaan toistetuksi tämän prosenttiosuuden jälkeen';

  @override
  String get adminResumeMinDuration =>
      'Ansioluettelon vähimmäiskesto (sekuntia)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Tätä lyhyempiä tuotteita ei voida jatkaa';

  @override
  String get adminTrickplayScanBehavior => 'Skannauskäyttäytyminen';

  @override
  String get adminTrickplayProcessPriority => 'Prosessin prioriteetti';

  @override
  String get adminTrickplayTileWidth => 'Laattojen leveys';

  @override
  String get adminTrickplayTileHeight => 'Laattojen korkeus';

  @override
  String get adminTrickplayProcessThreads => 'Käsittele säikeitä';

  @override
  String get adminTrickplayWidthResolutions => 'Leveyden resoluutiot';

  @override
  String get adminMetadataDefault => 'Oletus';

  @override
  String get adminMetadataContentTypeUpdated => 'Sisältötyyppi päivitetty';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Sisältötyypin päivittäminen epäonnistui: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Hitaan vasteen kynnys (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Ota hitaiden vastausten varoitukset käyttöön';

  @override
  String get adminGeneralQuickConnect => 'Ota Quick Connect käyttöön';

  @override
  String get adminGeneralSectionServer => 'Palvelin';

  @override
  String get adminGeneralSectionMetadata => 'Metatiedot';

  @override
  String get adminGeneralSectionPaths => 'Polut';

  @override
  String get adminGeneralSectionPerformance => 'Suorituskyky';

  @override
  String get adminGeneralCachePath => 'Välimuistin polku';

  @override
  String get adminGeneralMetadataPath => 'Metatietojen polku';

  @override
  String get adminGeneralServerName => 'Palvelimen nimi';

  @override
  String get adminGeneralDisplayLanguage => 'Ensisijainen näyttökieli';

  @override
  String get adminSettingsLoadFailed => 'Asetusten lataaminen epäonnistui';

  @override
  String get adminDiscover => 'Tutustu';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Kartoitusten päivittäminen epäonnistui: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Aikaraja: $duration';
  }

  @override
  String get folders => 'Kansiot';

  @override
  String get libraries => 'Kirjastot';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay pois käytöstä';

  @override
  String get syncPlayDisabledMessage =>
      'Ota SyncPlay käyttöön asetuksissa, jos haluat käyttää synkronoitua toistoa.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Palvelinta ei tueta';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay vaatii Jellyfin-palvelimen. Nykyinen palvelin ei tue sitä.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Ryhmä';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay-ryhmä';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# osallistujaa',
      one: '# osallistuja',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Ohita odotus';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Älä pidä ryhmää pystyssä, kun tämä laite puskuroi';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Jatka paikallisesti odottamatta hitaita jäseniä';

  @override
  String get syncPlayRepeat => 'Toista uudestaan';

  @override
  String get syncPlayRepeatOne => 'Yksi';

  @override
  String get syncPlayShuffleModeShuffled => 'Sekoitettu';

  @override
  String get syncPlayShuffleModeSorted => 'Lajiteltu';

  @override
  String get syncPlaySyncCurrentQueue => 'Synkronoi nykyinen toistojono';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Korvaa ryhmäjono sillä, mitä soitetaan paikallisesti';

  @override
  String get syncPlayLeaveGroup => 'Poistu ryhmästä';

  @override
  String get syncPlayGroupQueue => 'Ryhmän jono';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Kohde $index';
  }

  @override
  String get syncPlayPlayNow => 'Toista nyt';

  @override
  String get syncPlayCreateNewGroup => 'Luo uusi ryhmä';

  @override
  String get syncPlayGroupName => 'Ryhmän nimi';

  @override
  String get syncPlayDefaultGroupName => 'Oma SyncPlay-ryhmä';

  @override
  String get syncPlayCreateGroup => 'Luo ryhmä';

  @override
  String get syncPlayAvailableGroups => 'Saatavilla olevat ryhmät';

  @override
  String get syncPlayNoGroupsAvailable => 'Ryhmiä ei ole saatavilla';

  @override
  String get syncPlayJoinGroupQuestion => 'Liitytkö SyncPlay-ryhmään?';

  @override
  String get syncPlayJoinGroupWarning =>
      'SyncPlay-ryhmään liittyminen voi korvata nykyisen toistojonosi. Jatkaa?';

  @override
  String get syncPlayJoin => 'Liity';

  @override
  String get syncPlayStateIdle => 'Tyhjäkäynti';

  @override
  String get syncPlayStateWaiting => 'Odottaa';

  @override
  String get syncPlayStatePaused => 'Keskeytetty';

  @override
  String get syncPlayStatePlaying => 'Toistetaan';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName liittyi SyncPlay ryhmään';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName lähti SyncPlay ryhmästä';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay-käyttö estetty';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Sinulla ei ole pääsyä yhteen tai useampaan kohteeseen tässä SyncPlay-ryhmässä. Pyydä ryhmän omistajaa vahvistamaan kirjaston käyttöoikeudet tai valitse toinen jono.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synkronoidaan toistoa $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Puhehaku ei ole käytettävissä.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Tämä video ei käynnistynyt';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Tämä Dolby Vision -video ei käynnistynyt tällä laitteella. Yritetäänkö uudelleen tälle laitteelle tehdyllä versiolla?';

  @override
  String get retryWithTranscode => 'Toista yhteensopiva versio';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Visionia ei tueta';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Tämä laite ei voi näyttää Dolby Visionia suoraan. Toista se sen sijaan HDR10-muodossa tai toista tälle laitteelle tehty versio.';

  @override
  String get rememberMyChoice => 'Muista valintani';

  @override
  String get playHdr10Fallback => 'Toista vara-HDR10';

  @override
  String get requestTranscode => 'Toista yhteensopiva versio';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# riviä löytyi',
      one: '# rivi löytyi',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Katso kaikki';

  @override
  String get noItems => 'Ei kohteita';

  @override
  String get switchUser => 'Vaihda käyttäjää';

  @override
  String get remoteControl => 'Kaukosäädin';

  @override
  String get mediaBarLoading => 'Ladataan mediapalkkia...';

  @override
  String get mediaBarError => 'Mediapalkin lataaminen epäonnistui';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Yhteys Internetiin, mutta nykyinen palvelin ei ole käytettävissä.';

  @override
  String get offlineNoInternet =>
      'Olet offline-tilassa. Vain ladattu sisältö on saatavilla.';

  @override
  String get offlineFileNotAvailable => 'Tiedosto ei ole käytettävissä';

  @override
  String get offlineSwitchServer => 'Vaihda palvelinta';

  @override
  String get offlineSavedMedia => 'Tallennettu media';

  @override
  String get offlineBannerTitle => 'Olet offline-tilassa';

  @override
  String get offlineBannerSubtitle => 'Näytetään lataamasi sisältö';

  @override
  String get offlineBannerAction => 'Lataukset';

  @override
  String get serverUnreachableBannerTitle => 'Palvelimeen ei saada yhteyttä';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Toistetaan latauksista, kunnes yhteys palaa';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Kaukotoisto';

  @override
  String castControlFailed(String error) {
    return 'Cast-ohjaus epäonnistui: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Ohjaimet';
  }

  @override
  String get castDeviceVolume => 'Laitteen äänenvoimakkuus';

  @override
  String get castVolumeUnavailable => 'Ei saatavilla';

  @override
  String castStopKind(String kind) {
    return 'Pysäytä $kind';
  }

  @override
  String get audioLabel => 'Ääni';

  @override
  String get subtitlesLabel => 'Tekstitykset';

  @override
  String get pinConfirmTitle => 'Vahvista PIN';

  @override
  String get pinSetTitle => 'Aseta PIN';

  @override
  String get pinEnterTitle => 'Anna PIN-koodi';

  @override
  String get pinReenterToConfirm => 'Vahvista syöttämällä PIN-koodi uudelleen';

  @override
  String pinEnterNDigit(int length) {
    return 'Anna $length-numeroinen PIN-koodi';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Anna $length-numeroinen PIN-koodi';
  }

  @override
  String get pinIncorrect => 'Väärä PIN-koodi';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN-koodit eivät täsmää';

  @override
  String get pinForgot => 'Unohditko PIN-koodin?';

  @override
  String get pinClear => 'Tyhjennä';

  @override
  String get pinBackspace => 'Askelpalautin';

  @override
  String get quickConnectAuthorized => 'Quick Connect -pyyntö hyväksytty.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect -koodi on virheellinen tai vanhentunut.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connectia ei tueta tällä palvelimella.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect -koodin valtuuttaminen epäonnistui.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect on poistettu käytöstä tällä palvelimella.';

  @override
  String get quickConnectForbidden =>
      'Tilisi ei voi valtuuttaa tätä Quick Connect -pyyntöä.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect -koodia ei löytynyt. Kokeile uutta koodia.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect epäonnistui: $message';
  }

  @override
  String get quickConnectEnterCode => 'Syötä koodi';

  @override
  String get quickConnectAuthorize => 'Valtuuta';

  @override
  String remoteCommandFailed(String error) {
    return 'Komento epäonnistui: $error';
  }

  @override
  String get remoteControlTitle => 'Kaukosäädin';

  @override
  String get remoteFailedToLoadSessions => 'Istuntojen lataaminen epäonnistui';

  @override
  String get remoteNoSessions => 'Ei ohjattavia istuntoja';

  @override
  String get remoteStartPlayback => 'Aloita toisto toisella laitteella';

  @override
  String get unknownUser => 'Tuntematon';

  @override
  String get unknownItem => 'Tuntematon';

  @override
  String get remoteNothingPlaying => 'Tässä istunnossa ei toisteta mitään';

  @override
  String get castingStarted => 'Suoratoisto aloitettiin valitulla laitteella';

  @override
  String castingFailed(String error) {
    return 'Suoratoiston aloittaminen epäonnistui: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'Etätoistolaitteita ei ole saatavilla.';

  @override
  String get noRemoteDevicesIos =>
      'Etätoistolaitteita ei ole saatavilla.\n\niOS:ssä AirPlay-kohteet eivät ehkä ole käytettävissä simulaattorissa.';

  @override
  String get trackActionPlayNext => 'Toista seuraavaksi';

  @override
  String get trackActionAddToQueue => 'Lisää jonoon';

  @override
  String get trackActionAddToPlaylist => 'Lisää soittolistaan';

  @override
  String get trackActionCancelDownload => 'Keskeytä  lataus';

  @override
  String get trackActionDeleteFromPlaylist => 'Poista soittolistasta';

  @override
  String get trackActionMoveUp => 'Siirrä ylös';

  @override
  String get trackActionMoveDown => 'Siirrä alas';

  @override
  String get trackActionRemoveFromFavorites => 'Poista suosikeista';

  @override
  String get trackActionAddToFavorites => 'Lisää suosikkeihin';

  @override
  String get trackActionGoToAlbum => 'Siirry albumiin';

  @override
  String get trackActionGoToArtist => 'Siirry Artistiin';

  @override
  String trackActionDownloading(String name) {
    return 'Ladataan $name...';
  }

  @override
  String get trackActionDeletedFile => 'Ladattu tiedosto poistettu';

  @override
  String get trackActionDeleteFileFailed =>
      'Ladattua tiedostoa ei voitu poistaa';

  @override
  String get shuffleBy => 'Satunnaistoiston peruste';

  @override
  String get shuffleSelectLibrary => 'Valitse Kirjasto';

  @override
  String get shuffleSelectGenre => 'Valitse Genre';

  @override
  String get shuffleLibrary => 'Kirjasto';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get shuffleNoLibraries =>
      'Yhteensopivia kirjastoja ei ole saatavilla.';

  @override
  String get shuffleNoGenres => 'Tälle sekoitustilalle ei löytynyt genrejä.';

  @override
  String get posterDisplayTitle => 'Näyttö';

  @override
  String get posterImageType => 'Kuvatyyppi';

  @override
  String get imageTypePoster => 'Juliste';

  @override
  String get imageTypeThumbnail => 'Pikkukuva';

  @override
  String get imageTypeBanner => 'Banneri';

  @override
  String get playlistAddFailed => 'Lisääminen soittolistaan epäonnistui';

  @override
  String get playlistCreateFailed => 'Soittolistan luominen epäonnistui';

  @override
  String get playlistNew => 'Uusi soittolista';

  @override
  String get playlistCreate => 'Luoda';

  @override
  String get playlistCreateNew => 'Luo uusi soittolista';

  @override
  String get playlistNoneFound => 'Soittolistoja ei löytynyt';

  @override
  String get addToPlaylist => 'Lisää soittolistaan';

  @override
  String get lyricsNotAvailable => 'Sanoja ei ole saatavilla';

  @override
  String get upNext => 'Seuraavaksi';

  @override
  String get playNext => 'Toista seuraavaksi';

  @override
  String get stillWatchingContent => 'Toisto on keskeytetty. Katsotko vielä?';

  @override
  String get stillWatchingStop => 'Pysäytä';

  @override
  String get stillWatchingContinue => 'Jatkaa';

  @override
  String skipSegment(String segment) {
    return 'Ohita $segment';
  }

  @override
  String get liveTv => 'Live-TV';

  @override
  String get continueWatchingAndNextUp => 'Jatka katselua ja seuraavaksi';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Ladataan $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Ladataan $fileName';
  }

  @override
  String get nextEpisode => 'Seuraava jakso';

  @override
  String get moreFromThisSeason => 'Lisää tältä kaudelta';

  @override
  String get playerTooltipPlaybackSpeed => 'Toistonopeus';

  @override
  String get playerTooltipCastControls => 'Cast-ohjaimet';

  @override
  String get playerTooltipPlaybackQuality => 'Bittinopeus';

  @override
  String get playerTooltipEnterFullscreen => 'Siirry koko näytön tilaan';

  @override
  String get playerTooltipExitFullscreen => 'Poistu koko näytöstä';

  @override
  String get playerTooltipFloatOnTop => 'Kellu päälle';

  @override
  String get playerTooltipExitFloatOnTop => 'Poista float päällä';

  @override
  String get playerTooltipLockLandscape => 'Lukko maisema';

  @override
  String get playerTooltipUnlockOrientation => 'Salli pyöritys';

  @override
  String get playerTooltipPrevious => 'Edellinen';

  @override
  String get playerTooltipSeekBack => 'Etsi takaisin';

  @override
  String get playerTooltipSeekForward => 'Etsi eteenpäin';

  @override
  String get contextMenuMarkWatched => 'Merkitse katsotuksi';

  @override
  String get contextMenuMarkUnwatched => 'Merkitse katsomattomaksi';

  @override
  String get contextMenuAddToFavorites => 'Lisää suosikkeihin';

  @override
  String get contextMenuRemoveFromFavorites => 'Poista suosikeista';

  @override
  String get contextMenuGoToSeries => 'Siirry sarjaan';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Piilota Jatka katselua -osiosta';

  @override
  String get contextMenuHideFromNextUp => 'Piilota Seuraavaksi-osiosta';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Lisää kokoelmaan';

  @override
  String get settingsAdministrationSubtitle =>
      'Siirry palvelimen hallintapaneeliin';

  @override
  String get settingsAccountSecurity => 'Tili ja suojaus';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Todennus, PIN-koodi ja lapsilukko';

  @override
  String get settingsPersonalization => 'Personointi';

  @override
  String get settingsPersonalizationSubtitle =>
      'Teema, navigointi, kotirivit ja kirjaston näkyvyys';

  @override
  String get settingsDynamicContent => 'Dynaaminen sisältö';

  @override
  String get settingsDynamicContentSubtitle =>
      'Mediapalkki ja visuaaliset peittokuvat';

  @override
  String get settingsPlaybackSyncplay => 'Toisto ja SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Ääni-/videoasetukset, tekstitykset, lataukset ja SyncPlay-ohjaimet';

  @override
  String get settingsIntegrationsSubtitle =>
      'Asetusten synkronointi, Tutustu, luokitukset ja paljon muuta';

  @override
  String get settingsAboutSubtitle =>
      'Sovelluksen versio, lakitiedot ja krediitit';

  @override
  String get settingsAuthenticationSection => 'TODENNUS';

  @override
  String get settingsSortServersBy => 'Lajittele palvelimet';

  @override
  String get settingsLastUsed => 'Viimeksi käytetty';

  @override
  String get settingsAlphabetical => 'Aakkosellinen';

  @override
  String get settingsConnectionSection => 'YHTEYS';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Salli itse allekirjoitetut varmenteet';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Luota palvelimiin, jotka käyttävät itse allekirjoitettuja tai yksityisen CA:n TLS-varmenteita. Ota käyttöön vain hallitsemillesi palvelimille. Tämä poistaa varmenteiden tarkistuksen kaikista yhteyksistä.';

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
      'YKSITYISYYDEN SUOJA JA TURVALLISUUS';

  @override
  String get settingsBlockedRatings => 'Estetyt luokitukset';

  @override
  String get settingsGeneralStyle => 'Yleinen tyyli';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Teemakorostukset, taustakuvat ja seurattavat indikaattorit';

  @override
  String get settingsDetailsScreen => 'Tietonäkymä';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Tyyli, taustan sumennus ja välilehtien toiminta';

  @override
  String get settingsHomePage => 'Kotisivu';

  @override
  String get settingsHomePageSubtitle =>
      'Osat, kuvatyypit, peittokuvat ja median esikatselut';

  @override
  String get settingsLibrariesSubtitle =>
      'Kirjaston näkyvyys, kansionäkymä ja usean palvelimen toiminta';

  @override
  String get settingsTwentyFourHourClock => '24 tunnin kello';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Käytä 24 tunnin ajan muotoilua kaikkialla, missä kello näkyy';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Näytä sekoituspainike navigointipalkissa';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Näytä genre-painike navigointipalkissa';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Näytä suosikit-painike navigointipalkissa';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Näytä kirjastot-painike navigointipalkissa';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Näytä Tutustu-painike navigointipalkissa';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Näytä tekstit aina ylänavigointipalkissa';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Vaihda etusivun näkyvyys kirjastoittain. Käynnistä Moon TV uudelleen, jotta muutokset tulevat voimaan.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Mediapalkki ja paikalliset esikatselut';

  @override
  String get settingsVisualOverlays => 'Visuaaliset peittokuvat';

  @override
  String get settingsSeasonalSurprise => 'Kauden yllätys';

  @override
  String get settingsMetadataAndRatings => 'Metatiedot ja luokitukset';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase tukee palvelinpuolen integraatioita, mukaan lukien lisäluokituslähteet, Tutustu-pyynnöt ja synkronoidut asetukset.';

  @override
  String get settingsOfflineDownloads => 'Offline-lataukset';

  @override
  String get useNativeEmulator => 'Alkuperäinen emulointi';

  @override
  String get useNativeEmulatorSubtitle =>
      'Pelaa pelejä natiivi-ytimillä EmulatorJS-verkkosoittimen sijaan';

  @override
  String get emulatorCores => 'Emulaattoriytimet';

  @override
  String get emulatorCoresSubtitle =>
      'Lataa järjestelmät, joilla pelejä voi pelata suoraan';

  @override
  String get emulatorCoresDescription =>
      'Valitse, mitkä järjestelmät haluat asentaa. Libretro-projekti tarjoaa ytimet, joiden avulla pelejä voidaan ajaa natiivisti selaimen näkymän sijaan.';

  @override
  String get emulatorCoreDownloading => 'Lataaminen';

  @override
  String get emulatorCoreUnavailable => 'Ei saatavilla tälle laitteelle';

  @override
  String get emulatorCoreDownloadFailed =>
      'Ydintiedostoa ei voitu ladata. Tarkista verkkoyhteytesi ja yritä uudelleen.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Palauta $system asetukset oletusarvoihin';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Asetukset on palautettu oletusarvoihin.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Asetuksia ei voitu palauttaa. Tarkista yhteys ja yritä uudelleen.';

  @override
  String get downloadedGames => 'Ladatut pelit';

  @override
  String get downloadedGamesSubtitle => 'Vapauta pelitiedostojen viemää tilaa';

  @override
  String get downloadedGamesDescription =>
      'Pelit kopioidaan tähän laitteeseen ennen pelaamista. Poista pelit, jotka olet pelannut loppuun, jotta saat lisää tilaa. Tallennukset säilytetään palvelimella, eikä niitä poisteta.';

  @override
  String get downloadedGamesEmpty =>
      'Tähän laitteeseen ei ole vielä ladattu yhtään peliä.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count peliä, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Poista kaikki';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Haluatko poistaa $title tästä laitteesta? Se ladataan uudelleen, kun seuraavan kerran toistat sen.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Haluatko poistaa kaikki ladatut pelit tästä laitteesta? Ne ladataan uudelleen, kun pelaat niitä seuraavan kerran.';

  @override
  String get settingsHigh => 'Korkea';

  @override
  String get settingsLow => 'Matala';

  @override
  String get settingsCustomPath => 'Mukautettu polku';

  @override
  String get settingsEnterDownloadFolderPath => 'Anna latauskansion polku';

  @override
  String get settingsConcurrentDownloads => 'Samanaikaiset lataukset';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Enimmäismäärä kerralla ladattavia kohteita.';

  @override
  String get settingsAppInfo => 'SOVELLUSTIEDOT';

  @override
  String get settingsJoinDiscord => 'Liity Discordiin';

  @override
  String get settingsJoinDiscordSubtitle => 'Keskustele yhteisön kanssa';

  @override
  String get settingsJoinTheDiscord => 'Liity Discordiin';

  @override
  String get settingsSupportMoonfin => 'Tue Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Lahjoita kahvi kehittäjälle';

  @override
  String get settingsLegal => 'LAKI';

  @override
  String get settingsLicenses => 'Lisenssit';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Avoimen lähdekoodin lisenssiilmoitukset';

  @override
  String get settingsPrivacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Kuinka Moon TV käsittelee tietojasi';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Tarkista päivitykset';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Tarkista viimeisin Moon TV-julkaisu';

  @override
  String get settingsPoweredByFlutter => 'Voimanlähteenä Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# lisenssi-ilmoitusta',
      one: '# lisenssi-ilmoitus',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Sekoita sisältötyyppisuodatin';

  @override
  String get settingsVideoPlaybackPreferences => 'Videon toistoasetukset';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Ydinvideomoottori ja suoratoiston laatuasetukset';

  @override
  String get settingsAudioPreferences => 'Ääniasetukset';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Ääniraidat, käsittely ja läpivientivaihtoehdot';

  @override
  String get settingsAutomationAndQueue => 'Automaatio ja jono';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Automaattinen toisto ja sekvenssi';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Latausten laatu, tallennusrajat ja jonon koko';

  @override
  String get settingsSyncplaySubtitle =>
      'Synkronointilogiikka ryhmäistunnoille';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Erikoistuneet soittimen ominaisuudet. Käytä varoen, sillä jotkin vaihtoehdot voivat aiheuttaa toistoongelmia';

  @override
  String get settingsSkipIntrosAndOutros => 'Ohitetaanko introt ja loppupalat?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segmentit';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Mediasegmentin ajastin';

  @override
  String get settingsProgressBar => 'Edistymispalkki';

  @override
  String get settingsTimer => 'Ajastin';

  @override
  String get settingsBoth => 'Molemmat';

  @override
  String get settingsNone => 'Ei mitään';

  @override
  String get settingsSkipButtonAutoHide =>
      'Piilota ohituspainike automaattisesti';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Piilota ”Ohita intro ja outro” -painike automaattisesti muutaman sekunnin kuluttua.';

  @override
  String get settingsPromptUser => 'Kehota käyttäjää';

  @override
  String get settingsSkip => 'Ohita';

  @override
  String get settingsDoNothing => 'Älä tee mitään';

  @override
  String get settingsMaxBitrateDescription =>
      'Rajoita suoratoiston bittinopeutta. Sen ylittävä sisältö muunnetaan sopivaksi.';

  @override
  String get settingsMaxResolutionDescription =>
      'Rajoita soittimen pyytämää enimmäisresoluutiota. Tarkempi sisältö muunnetaan alas tähän resoluutioon.';

  @override
  String get settingsPlayerZoomDescription =>
      'Kuinka video tulee skaalata näytölle sopivaksi.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Toistomoottori (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Valitse oletustoistomoottori Android TV -laitteissa. Muutokset koskevat seuraavaa toistokertaa.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (suositus)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (perintö)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Varavaihtoehto';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision -nimikkeiden käyttäytyminen laitteissa, joissa ei ole Dolby Vision -dekoodausta.';

  @override
  String get settingsAskEachTime => 'Kysy joka kerta';

  @override
  String get settingsPreferHdr10Fallback => 'Suosi HDR10-varausvaihtoehtoa';

  @override
  String get settingsPreferServerTranscode => 'Suosi yhteensopivaa versiota';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profiili 7 Suoratoisto';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Ohjaa, ohjataanko Dolby Vision -profiili 7 -parannuskerroksen streameja.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Käytössä';

  @override
  String get settingsDisabledPreferTranscode => 'Pois';

  @override
  String get settingsResumeRewindDescription =>
      'Kun toistoa jatketaan (Jatka katselua -sivulta tai mediakohdesivulta), kuinka monta sekuntia tulee kelata taaksepäin?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Kun toistoa jatketaan taukopainikkeen painamisen jälkeen, kuinka monta sekuntia tulee kelata taaksepäin?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Kuinka monta sekuntia palataan taaksepäin kelauspainikkeen painamisen jälkeen.';

  @override
  String get settingsOneSecond => '1 sekunti';

  @override
  String get settingsThreeSeconds => '3 sekuntia';

  @override
  String get settingsFortyFiveSeconds => '45 sekuntia';

  @override
  String get settingsSixtySeconds => '60 sekuntia';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Kuinka monta sekuntia hyppää eteenpäin eteenpäinkelauspainikkeen painamisen jälkeen.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bittivirta AC3 ulkoiseen dekooderiin';

  @override
  String get settingsCinemaMode => 'Elokuvatila';

  @override
  String get settingsCinemaModeSubtitle =>
      'Toista trailereita/esivideoita ennen pääominaisuutta';

  @override
  String get settingsCinemaModeEpisodes => 'Elokuvamoodi jaksoille';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Katso myös mainosvideot ennen TV-jaksoja';

  @override
  String get settingsNextUpDisplayDescription =>
      'Laajennettu näyttää täyden kortin jakson kuvituksella ja kuvauksella. Minimi näyttää kompaktin lähtölaskentapeittokuvan. Pois käytöstä piilottaa kehotteen kokonaan.';

  @override
  String get settingsShort => 'Lyhyt';

  @override
  String get settingsLong => 'Pitkä';

  @override
  String get settingsVeryLong => 'Erittäin pitkä';

  @override
  String get settingsVideoStartDelay => 'Videon aloitusviive';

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
  String get settingsLiveTvDirect => 'Suora TV-lähetys';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Ota suora toisto käyttöön live-TV:ssä';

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
  String get settingsOpenGroups => 'Avaa Ryhmät';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Luo SyncPlay-ryhmiä, liity niihin tai hallinnoi niitä';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay käytössä';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Ota ryhmäkatseluominaisuudet käyttöön';

  @override
  String get settingsSyncplayButton => 'SyncPlay-painike';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Näytä SyncPlay-painike navigointipalkissa';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Edistynyt korjaus';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Ota hienorakeinen synkronointilogiikka käyttöön';

  @override
  String get settingsSyncplaySyncCorrection => 'Synkronoinnin korjaus';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Säädä toisto automaattisesti pysyäksesi synkronoituna';

  @override
  String get settingsSyncplaySpeedToSync => 'Synkronointinopeus';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Käytä synkronointiin toistonopeuden säätöä';

  @override
  String get settingsSyncplaySkipToSync => 'Siirry synkronointiin';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Käytä etsintää synkronointiin';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Miniminopeusviive';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Suurin nopeuden viive';

  @override
  String get settingsSyncplaySpeedDuration => 'Nopeuden kesto';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimi ohitusviive';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Ylimääräinen offset';

  @override
  String get onNow => 'Käytössä Nyt';

  @override
  String get collections => 'Kokoelmat';

  @override
  String get lastPlayed => 'Viimeksi pelattu';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Äskettäin lisätty $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Äskettäin julkaistut: $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Toista seuraava jakso automaattisesti';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Toista seuraava jakso automaattisesti, kun se on saatavilla.';

  @override
  String get skipSilenceTitle => 'Ohita hiljaisuus';

  @override
  String get skipSilenceSubtitle =>
      'Ohita automaattisesti äänettömät ääniosat, jos suoratoisto tukee sitä.';

  @override
  String get allowExternalAudioEffectsTitle => 'Salli ulkoiset äänitehosteet';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Salli taajuuskorjain- ja tehostesovellusten (esim. Wavelet) liittää Media3-toistoistuntoihin.';

  @override
  String get disableTunnelingTitle => 'Poista tunnelointi käytöstä';

  @override
  String get disableTunnelingSubtitle =>
      'Pakota ei-tunneloitu toisto. Hyödyllinen laitteissa, joissa tunneloidaan audio-/videokatkoksia.';

  @override
  String get enableTunnelingTitle => 'Ota tunnelointi käyttöön';

  @override
  String get enableTunnelingSubtitle =>
      'Lisäasetus. Reitittää äänen ja videon kytketyn laitteistopolun kautta. Oletuksena pois päältä, koska se aiheuttaa ääni- ja kuvakatkoja joillakin laitteilla.';

  @override
  String get mapDolbyVisionP7Title =>
      'Toista Dolby Vision -profiili 7 aina HDR10-muodossa';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Ohita profiilin 8 muuntaminen ja muunna Dolby Vision -profiilin 7 virrat HDR10-yhteensopivaksi HEVC-muodoksi. Käytä tätä, jos muunnettuja virtoja katsottaessa kuva näyttää virheelliseltä.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Käytä upotettuja tekstitystyylejä';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Käytä tekstitysrataan upotettuja värejä, fontteja ja sijoittelua. Poista käytöstä tekstitystyyliasetusten käyttö sen sijaan.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Käytä upotettuja tekstityskirjasinkokoja';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Käytä tekstitysrataan upotettuja kirjasinkokoisia vihjeitä. Poista käytöstä tekstityskoon käyttö tyyliasetuksistasi.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Näytä median tiedot';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Näytä valitun kohteen tiedot kirjastosivujen yläosassa.';

  @override
  String get hideBackdropsInLibraries =>
      'Piilotetaanko taustakuvat selattaessa?';

  @override
  String get useDetailedSubHeadings => 'Käytä yksityiskohtaisia alaotsikoita';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Näytä yksityiskohtainen tai pieni alarivi kirjastosivuilla.';

  @override
  String get savedThemesDeleteDialogTitle => 'Poistetaanko tallennettu teema?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Poistetaanko \"$themeName\" tämän laitteen välimuistista?';
  }

  @override
  String get themeStore => 'Teemakauppa';

  @override
  String get themeStoreSubtitle => 'Selaa ja tallenna yhteisön teemoja';

  @override
  String get themeStoreDescription =>
      'Tallenna teema, niin voit käyttää sitä muiden tallentamiesi teemojen tapaan.';

  @override
  String get themeStoreEmpty => 'Teemoja ei ole juuri nyt saatavilla.';

  @override
  String get themeStoreLoadFailed =>
      'Teemakauppaa ei voitu ladata. Tarkista yhteytesi ja yritä uudelleen.';

  @override
  String get themeStoreSave => 'Tallenna';

  @override
  String get themeStoreSaveAndApply => 'Tallenna ja ota käyttöön';

  @override
  String get themeStoreSaved => 'Tallennettu';

  @override
  String get themeStoreInvalidMessage => 'Tätä teemaa ei voitu ladata.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Teema \"$themeName\" tallennettu.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" poistettiin tältä laitteelta.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Ei voitu poistaa \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Tallennetut teemat';

  @override
  String get savedThemesDescription =>
      'Nämä ovat nykyiseltä palvelimelta ladattuja teemoja. Poistaminen poistaa vain tämän paikallisen kopion.';

  @override
  String get savedThemesEmpty =>
      'Tälle palvelimelle ei löytynyt tallennettuja teemoja.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Tällä hetkellä aktiivinen';
  }

  @override
  String get savedThemesDeleteTooltip => 'Poista tallennettu teema';

  @override
  String get savedThemesManageSubtitle =>
      'Hallinnoi tälle laitteelle ladattuja teemoja';

  @override
  String get themeEditor => 'Teeman editori';

  @override
  String get themeEditorSubtitle => 'Avaa Moonfin teemaeditori selaimessasi';

  @override
  String get homeScreen => 'Kotinäyttö';

  @override
  String get bottomBar => 'Alapalkki';

  @override
  String get homeRowsStyleClassic => 'Klassinen';

  @override
  String get homeRowsStyleModern => 'Moderni';

  @override
  String get homeRowsSection => 'Kotirivit';

  @override
  String get homeRowDisplay => 'Aloitusnäytön rivien näyttö';

  @override
  String get homeRowSections => 'Aloitusnäytön riviosiot';

  @override
  String get homeRowToggles => 'Aloitusnäytön rivivalinnat';

  @override
  String get homeRowTogglesSubtitle =>
      'Ota käyttöön tai poista käytöstä kirjastopohjaiset aloitusnäytön riviluokat';

  @override
  String get homeRowTogglesDescription =>
      'Ota alla olevat valinnat käyttöön, niin rivit näkyvät aloitusnäytön osioissa.';

  @override
  String get rowsType => 'Rivien tyyppi';

  @override
  String get rowsTypeDescription =>
      'Classic säilyttää rivikohtaisen kuvatyypin ja tietopeittokuvan. Moderni käyttää muotokuvasta taustaan -rivejä.';

  @override
  String get sortOrder => 'Lajittelujärjestys';

  @override
  String get ascending => 'Nouseva';

  @override
  String get descending => 'Laskeutuva';

  @override
  String get displayFavoritesRows => 'Näytä suosikkirivit';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Näytä suosikkielokuvat, -sarjat ja muut suosikkirivit Etusivu-osioissa.';

  @override
  String get favoritesRowSorting => 'Suosikkirivien lajittelu';

  @override
  String get favoritesRowSortingDescription =>
      'Lajittele Suosikit-rivit lisäyspäivän, julkaisupäivän, aakkosjärjestyksen ja muiden mukaan.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Lajittele Suosikit-rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get displayCollectionsRows => 'Näytä kokoelmarivit';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Näytä kokoelmarivit aloitusnäytön osioissa.';

  @override
  String get collectionsRowSorting => 'Kokoelmat rivien lajittelu';

  @override
  String get collectionsRowSortingDescription =>
      'Lajittele kokoelmien rivit lisäyspäivän, julkaisupäivän, aakkosjärjestyksen ja muiden mukaan.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Lajittele Kokoelmat-taulukon rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get collectionsRowShowEpisodes => 'Näytä yksittäiset jaksot';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Laajenna TV-sarjoja, jotta jokainen jakso näkyy erikseen.';

  @override
  String get displayGenresRows => 'Näytä lajityypit rivit';

  @override
  String get displayGenresRowsSubtitle => 'Näytä Genres-rivit Koti-osioissa.';

  @override
  String get genresRowSorting => 'Genret rivilajittelu';

  @override
  String get genresRowSortingDescription =>
      'Lajittele Genres-rivit lisäyspäivän, julkaisupäivän, aakkosjärjestyksen ja muiden mukaan.';

  @override
  String get genresRowSortOrderDescription =>
      'Lajittele ”Genret”-rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get genresRowItems => 'Genret rivikohdat';

  @override
  String get genresRowItemsDescription =>
      'Näytä elokuvat, sarjat tai molemmat lajityypit-riveillä.';

  @override
  String get displayStudiosRows => 'Display Studio -rivi';

  @override
  String get displayStudiosRowsSubtitle => 'Näytä Studio-rivi Koti-osiossa.';

  @override
  String get studiosRowSorting => 'Studio Row -lajittelu';

  @override
  String get studiosRowSortingDescription =>
      '”Studio row” -nimiset, äskettäin lisätyt ja paljon muuta.';

  @override
  String get studiosRowSortOrderDescription =>
      'Valitse lajittelujärjestys: nouseva tai laskeva.';

  @override
  String get selectStudiosToInclude => 'Valitse sisällytettävät studiot';

  @override
  String get selectStudiosToIncludeDescription =>
      'Valitse, mitkä studiot tulisi sisällyttää aloitusriville.';

  @override
  String get selectAllStudios => 'Valitse kaikki';

  @override
  String get deselectAllStudios => 'Poista kaikki valinnat';

  @override
  String get tvStudiosFilter => 'TV-studiot';

  @override
  String get movieStudiosFilter => 'Elokuvastudiot';

  @override
  String get selectedStudiosFilter => 'Valitut studiot';

  @override
  String get unselectedStudiosFilter => 'Valitsemattomat studiot';

  @override
  String get filtersHeader => 'Suodattimet';

  @override
  String get showHeader => 'Näytä';

  @override
  String get displayPlaylistsRows => 'Näytä soittolistarivit';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Näytä soittolistarivit aloitusnäytön osioissa.';

  @override
  String get playlistsRowSorting => 'Soittolistarivien järjestys';

  @override
  String get playlistsRowSortingDescription =>
      'Järjestä soittolistarivit lisäyspäivän, julkaisupäivän, aakkosten ja muiden perusteiden mukaan.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Lajittele soittolistan rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get playlistsRowShowEpisodes => 'Näytä yksittäiset jaksot';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Laajenna TV-sarjat, jotta jokainen jakso näkyy erikseen.';

  @override
  String get displayAudioRows => 'Näytä äänirivit';

  @override
  String get displayAudioRowsSubtitle =>
      'Näytä äänirivit aloitusnäytön osioissa.';

  @override
  String get audioRowsSorting => 'Äänirivien järjestys';

  @override
  String get audioRowsSortingDescription =>
      'Järjestä äänirivit lisäyspäivän, julkaisupäivän, aakkosten ja muiden perusteiden mukaan.';

  @override
  String get audioRowsSortOrderDescription =>
      'Lajittele ääni-rivit nousevaan tai laskevaan järjestykseen.';

  @override
  String get audioPlaylists => 'Äänisoittolistat';

  @override
  String get appearance => 'Ulkoasu';

  @override
  String get layout => 'Asettelu';

  @override
  String get theme => 'Teema';

  @override
  String get keyboard => 'Näppäimistö';

  @override
  String get navButtons => 'Painikkeet';

  @override
  String get rendering => 'Renderöinti';

  @override
  String get mpvConfiguration => 'MPV-määritykset';

  @override
  String get cardSize => 'Kortin koko';

  @override
  String get externalPlayerApp => 'Ulkoinen soitinsovellus';

  @override
  String get externalPlayerAppDescription =>
      'Määritä ulkoinen soitin, niin pitkä painallus tarjoaa toistovaihtoehdon';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Näytä sovelluksen valitsin, kun toisto alkaa.';

  @override
  String get loadingInstalledPlayers => 'Ladataan asennettuja soittimia...';

  @override
  String get connection => 'Yhteys';

  @override
  String get audioTranscodeTarget => 'Audio Transcode kohde';

  @override
  String get passthrough => 'Läpivienti';

  @override
  String get supportedOnThisDevice => 'Tuettu tässä laitteessa';

  @override
  String get notSupportedOnThisDevice => 'Ei tueta tässä laitteessa';

  @override
  String get mediaPlayerBehavior => 'Mediasoittimen käyttäytyminen';

  @override
  String get playbackEnhancements => 'Toiston parannukset';

  @override
  String get alwaysOn => 'Aina päällä.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Korvaa Skip Outro Next Up -näytöllä';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Näytä Next Up -peittokuva Ohita Outro -painikkeen sijaan.';

  @override
  String get playerRouting => 'Soittimen reititys';

  @override
  String get preferSoftwareDecoders => 'Suosi ohjelmistodekoodeja';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Käytä FFmpeg (audio) ja libgav1 (AV1) ennen laitteistodekoodeja. Poista käytöstä, jos HDMI-äänen läpivienti katkeaa.';

  @override
  String get useExternalPlayer => 'Käytä ulkoista soitinta';

  @override
  String get useExternalPlayerSubtitle =>
      'Avaa videon toisto valitsemallasi ulkoisella sovelluksella Android TV:ssä.';

  @override
  String get automaticQueuing => 'Automaattinen jonotus';

  @override
  String get preferSdhSubtitles => 'Suosi SDH-tekstitystä';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Priorisoi SDH/CC-tekstitysraidat, kun valitset automaattisen valinnan.';

  @override
  String get webDiagnostics => 'Verkkodiagnostiikka';

  @override
  String get webDiagnosticsTitle => 'Moon TV Verkkodiagnostiikka';

  @override
  String get webDiagnosticsIntro =>
      'Tämän sivun avulla voit diagnosoida selaimen yhteysongelmia (CORS, sekasisältö ja etsintäasetukset).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Havaittu sekasisällön virhe';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Havaittu CORS/Preflight Failure';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV havaitsi HTTPS-sivun, joka yritti kutsua HTTP-palvelimen URL-osoitetta. Selaimet estävät tämän pyynnön ennen kuin se saavuttaa palvelimesi.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV havaitsi selaintason pyyntövirheen, joka johtuu yleensä puuttuvista CORS- tai esitarkastusotsikoista mediapalvelimelta.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Kohde-URL-osoite: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Yksityiskohta: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Nykyinen ajonaikainen konteksti';

  @override
  String get webDiagnosticsOrigin => 'Alkuperä';

  @override
  String get webDiagnosticsScheme => 'Kaavio';

  @override
  String get webDiagnosticsPluginMode => 'Plugin-tila';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC-skannaus';

  @override
  String get webDiagnosticsForcedServerUrl => 'Pakotettu palvelimen URL-osoite';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Oletuspalvelimen URL-osoite';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'Discovery-välityspalvelimen URL-osoite';

  @override
  String get notConfigured => 'ei ole määritetty';

  @override
  String get webDiagnosticsMixedContent => 'Sekoitettu sisältö';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Tämä sivu ladataan HTTPS:n kautta, mutta yksi tai useampi määritetty URL-osoite on HTTP. Selaimet estävät HTTPS-sivuja kutsumasta HTTP API:ita.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Korjaus: palvele mediapalvelinta tai välityspalvelinta HTTPS:n kautta tai lataa Moon TV HTTP:n kautta vain luotetuissa paikallisverkoissa.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Nykyisistä ajonaikaisista asetuksista ei havaittu ilmeisiä sekasisällön määrityksiä.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS-tarkistuslista';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Salli selaimen alkuperä kohdassa Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Sisällytä valtuutus, X-Emby-Authorization ja X-Emby-Token kohtaan Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Näytä sisältöalue ja hyväksyntäalue suoratoistoa ja hakukäyttäytymistä varten.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Palauta numero 204 OPTIONS-esitarkastuspyyntöihin.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Esimerkki otsikkokatkelmasta (nginx-tyylinen)';

  @override
  String get note => 'Huom';

  @override
  String get webDiagnosticsNonWebNote =>
      'Tämä diagnostiikkareitti on tarkoitettu verkkorakennuksiin. Jos näet tämän toisella alustalla, nämä tarkistukset eivät välttämättä päde.';

  @override
  String get backToServerSelect => 'Takaisin palvelimeen Valitse';

  @override
  String get signOutAllUsers => 'Kirjaudu ulos kaikista käyttäjistä';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofonin käyttöoikeus evätään pysyvästi. Ota se käyttöön järjestelmäasetuksissa.';

  @override
  String get voiceSearchPermissionRequired =>
      'Äänihaku vaatii mikrofonin luvan.';

  @override
  String get voiceSearchNoMatch => 'Ei saanut kiinni siitä. Yritä uudelleen.';

  @override
  String get voiceSearchNoSpeechDetected => 'Puhetta ei havaittu.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofonivirhe.';

  @override
  String get voiceSearchNeedsInternet => 'Äänihaku vaatii Internetiä.';

  @override
  String get voiceSearchServiceBusy =>
      'Puhepalvelu on varattu. Yritä uudelleen.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofonin käyttöoikeus evätään pysyvästi.';

  @override
  String get microphonePermissionDenied => 'Mikrofonin käyttöoikeus on evätty.';

  @override
  String get speechRecognitionUnavailable =>
      'Puheentunnistus ei ole käytettävissä tällä laitteella.';

  @override
  String get openIosRoutePicker => 'Avaa iOS-reitinvalitsin';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay reitinvalitsin ei ole käytettävissä tässä laitteessa.';

  @override
  String get videos => 'Videot';

  @override
  String get trailers => 'Trailerit';

  @override
  String get programs => 'Ohjelmat';

  @override
  String get songs => 'Kappaleet';

  @override
  String get photoAlbums => 'Valokuva-albumit';

  @override
  String get photos => 'Valokuvat';

  @override
  String get people => 'Ihmiset';

  @override
  String get recentlyReleasedEpisodes => 'Äskettäin julkaistut jaksot';

  @override
  String get watchAgain => 'Katso uudelleen';

  @override
  String get guestAppearances => 'Vierasesityksiä';

  @override
  String get appearancesSeerr => 'Esiintymiset';

  @override
  String get crewContributionsSeerr => 'Työryhmän osuudet';

  @override
  String get watchWithGroup => 'Katso ryhmän kanssa';

  @override
  String get errors => 'Virheet';

  @override
  String get warnings => 'Varoitukset';

  @override
  String get disk => 'Levy';

  @override
  String get openInBrowser => 'Avaa selaimessa';

  @override
  String get embeddedBrowserNotAvailable =>
      'Sulautettu selain ei ole saatavilla tällä alustalla.';

  @override
  String get adminRestartServerConfirmation =>
      'Haluatko varmasti käynnistää palvelimen uudelleen?';

  @override
  String get adminShutdownServerConfirmation =>
      'Oletko varma, että haluat sulkea palvelimen? Sinun on käynnistettävä se manuaalisesti.';

  @override
  String get internal => 'Sisäinen';

  @override
  String get idle => 'Tyhjäkäynti';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Käyttäjiä ei löytynyt';

  @override
  String get adminNoUsersMatchSearch => 'Yksikään käyttäjä ei vastaa hakuasi';

  @override
  String get adminNoDevicesFound => 'Laitteita ei löytynyt';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Yksikään laite ei vastaa nykyisiä suodattimia';

  @override
  String get passwordSet => 'Salasana asetettu';

  @override
  String get noPasswordConfigured => 'Salasanaa ei ole määritetty';

  @override
  String get remoteAccess => 'Etäkäyttö';

  @override
  String get localOnly => 'Vain paikallinen';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Media-analyysin lataaminen epäonnistui';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Yhdistetty analytiikka kaikista mediakirjastoista.';

  @override
  String get analyticsTopArtists => 'Huippuartistit';

  @override
  String get analyticsTopAuthors => 'Parhaat kirjoittajat';

  @override
  String get analyticsTopContributors => 'Ahkerat kirjoittajat';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kirjastoa',
      one: '1 kirjasto',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Tälle valinnalle ei ole vielä saatavilla indeksoituja mediakokonaisuuksia.';

  @override
  String get analyticsLibraryDetails => 'Kirjaston tiedot';

  @override
  String get analyticsLibraryBreakdown => 'Kirjaston erittely';

  @override
  String get analyticsNoLibrariesAvailable => 'Kirjastoja ei ole saatavilla.';

  @override
  String get adminServerAdministrationTitle => 'Palvelimen hallinta';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Kuvavälimuisti';

  @override
  String get adminServerPathCache => 'Välimuisti';

  @override
  String get adminServerPathLogs => 'Lokit';

  @override
  String get adminServerPathMetadata => 'Metatiedot';

  @override
  String get adminServerPathTranscode => 'Transkoodaus';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Tämä palvelin ei palauttanut palvelinpolkuja.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% käytetty';
  }

  @override
  String get userActivity => 'Käyttäjän toiminta';

  @override
  String get systemEvents => 'Järjestelmätapahtumat';

  @override
  String get needsAttention => 'Vaatii huomiota';

  @override
  String get adminDrawerSectionServer => 'Palvelin';

  @override
  String get adminDrawerSectionPlayback => 'Toisto';

  @override
  String get adminDrawerSectionDevices => 'Laitteet';

  @override
  String get adminDrawerSectionAdvanced => 'Edistynyt';

  @override
  String get adminDrawerSectionPlugins => 'Laajennukset';

  @override
  String get adminDrawerSectionLiveTv => 'Live-TV';

  @override
  String get homeVideos => 'Kotivideot';

  @override
  String get mixedContent => 'Sekoitettu sisältö';

  @override
  String get homeVideosAndPhotos => 'Kotivideot ja valokuvat';

  @override
  String get mixedMoviesAndShows => 'Sekalaiset elokuvat ja ohjelmat';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Tallenteita ei löytynyt';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Kuvasivuja ei löytynyt .$extension -arkistosta.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Upotettu renderöijä epäonnistui ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB-renderöijä epäonnistui ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Lukijalle puuttuu paikallinen tiedosto: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status avattaessa kirjatietoja osoitteesta $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Ei luettavissa olevan kirjan päätepistettä saatavilla';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Ei tuettu sarjakuva-arkistomuoto: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR-poistolaajennus ei ole saatavilla tällä alustalla.';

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
      '.cbr-arkiston purkaminen epäonnistui.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7-poisto ei ole käytettävissä tällä alustalla.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7-poistolaajennus ei ole saatavilla tällä alustalla.';

  @override
  String get closeGenrePanel => 'Sulje genre-paneeli';

  @override
  String get loadingShuffle => 'Ladataan satunnaistoistoa...';

  @override
  String get libraryShuffleLabel => 'KIRJASTON SEKOITUS';

  @override
  String get randomShuffleLabel => 'SATUNNAINEN SEKOITUS';

  @override
  String get genresShuffleLabel => 'GENREJEN SEKOITUS';

  @override
  String get autoHdrSwitching => 'Automaattinen HDR-vaihto';

  @override
  String get autoHdrSwitchingDescription =>
      'Ota HDR automaattisesti käyttöön HDR-videon toistoa varten ja palauta näyttötila poistuessasi.';

  @override
  String get whenFullscreen => 'Kun koko näyttö';

  @override
  String get changeArtwork => 'Vaihda kansikuva';

  @override
  String get missing => 'Puuttuu';

  @override
  String get transcodingLimits => 'Transkoodausrajat';

  @override
  String get clearAllArtworkButton => 'Tyhjennetäänkö kaikki kuvitus?';

  @override
  String get clearAllArtworkWarning =>
      'Haluatko varmasti tyhjentää kaiken ladatun kuvituksen?';

  @override
  String get confirmClear => 'Vahvista tyhjennys';

  @override
  String confirmClearMessage(String itemType) {
    return 'Haluatko varmasti tyhjentää tämän: $itemType?';
  }

  @override
  String get uploadButton => 'Ladataanko?';

  @override
  String get resolutionLabel => 'Tarkkuus: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Näytä vain käyttöliittymän kielinen kuvitus';

  @override
  String get confirmClearAll => 'Vahvista kaikkien tyhjennys';

  @override
  String get imageUploadSuccess => 'Kuvan lataus onnistui!';

  @override
  String imageUploadFailed(String error) {
    return 'Kuvan lataus epäonnistui: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Kuvan asettaminen epäonnistui: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Kuvan poistaminen epäonnistui: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Kaiken kuvituksen tyhjentäminen epäonnistui: $error';
  }

  @override
  String get yes => 'Kyllä';

  @override
  String get posterCategory => 'Juliste';

  @override
  String get backdropsCategory => 'Taustakuvat';

  @override
  String get bannerCategory => 'Banneri';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Pienoiskuva';

  @override
  String get artCategory => 'Kuvitus';

  @override
  String get discArtCategory => 'Levykuvitus';

  @override
  String get screenshotCategory => 'Kuvakaappaus';

  @override
  String get boxCoverCategory => 'Kotelon kansi';

  @override
  String get boxRearCoverCategory => 'Kotelon takakansi';

  @override
  String get menuArtCategory => 'Valikkokuvitus';

  @override
  String get confirmItemPoster => 'juliste';

  @override
  String get confirmItemBackdrop => 'taustakuva';

  @override
  String get confirmItemBanner => 'banneri';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'pienoiskuva';

  @override
  String get confirmItemArt => 'kuvitus';

  @override
  String get confirmItemDiscArt => 'levykuvitus';

  @override
  String get confirmItemScreenshot => 'kuvakaappaus';

  @override
  String get confirmItemBoxCover => 'kotelon kansi';

  @override
  String get confirmItemBoxRearCover => 'kotelon takakansi';

  @override
  String get confirmItemMenuArt => 'valikkokuvitus';

  @override
  String get resolutionAll => 'Kaikki';

  @override
  String get resolutionHigh => 'Korkea (1080p+)';

  @override
  String get resolutionMedium => 'Keskitaso (720p)';

  @override
  String get resolutionLow => 'Matala (<720p)';

  @override
  String get sources => 'Lähteet';

  @override
  String get audiobookChapters => 'Luvut';

  @override
  String get audiobookBookmarks => 'Kirjanmerkit';

  @override
  String get audiobookNotes => 'Muistiinpanot';

  @override
  String get audiobookQueue => 'Jono';

  @override
  String get audiobookTimeline => 'Aikajana';

  @override
  String get audiobookTimelineEmpty => 'Aikajana on tyhjä';

  @override
  String get audiobookFocusedTimeline => 'Rajattu aikajana';

  @override
  String get audiobookExportBookmarks => 'Vie kirjanmerkit';

  @override
  String get audiobookExportNotes => 'Vie muistiinpanot';

  @override
  String get audiobookExportAll => 'Vie kaikki';

  @override
  String audiobookExportSuccess(String path) {
    return 'Viety sijaintiin $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Vienti epäonnistui: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Sanoitukset';

  @override
  String get audiobookAddBookmark => 'Lisää kirjanmerkki';

  @override
  String get audiobookAddNote => 'Lisää muistiinpano';

  @override
  String get audiobookEditNote => 'Muokkaa muistiinpanoa';

  @override
  String get audiobookNoteHint => 'Kirjoita muistiinpano tähän kohtaan';

  @override
  String get audiobookSleepTimer => 'Uniajastin';

  @override
  String get audiobookSleepOff => 'Pois';

  @override
  String get audiobookSleepEndOfChapter => 'Luvun loppu';

  @override
  String get audiobookSleepCustom => 'Mukautettu';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining jäljellä';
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
  String get audiobookPlaybackSpeed => 'Toistonopeus';

  @override
  String get audiobookRemainingTime => 'Jäljellä';

  @override
  String get audiobookElapsedTime => 'Kulunut';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Taakse $seconds s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Eteen $seconds s';
  }

  @override
  String get audiobookPreviousChapter => 'Edellinen luku';

  @override
  String get audiobookNextChapter => 'Seuraava luku';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Luku $current/$total';
  }

  @override
  String get audiobookNoChapters => 'Ei lukuja';

  @override
  String get audiobookNoBookmarks => 'Ei vielä kirjanmerkkejä';

  @override
  String get audiobookNoNotes => 'Ei vielä muistiinpanoja';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Kirjanmerkki lisätty kohtaan $position';
  }

  @override
  String get audiobookSpeedReset => 'Palauta nopeuteen 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Tallenna';

  @override
  String get audiobookCancel => 'Keskeytä';

  @override
  String get audiobookDelete => 'Poista';

  @override
  String get subtitlePreferences => 'Tekstitysasetukset';

  @override
  String get subtitlePreferencesDescription =>
      'Muuta tekstitystiloja, oletuskieliä, ulkoasua ja renderöintiasetuksia.';

  @override
  String get subtitleRendering => 'Tekstitysten renderöinti';

  @override
  String get displayOptions => 'Näyttöasetukset';

  @override
  String get releaseDateAscending => 'Julkaisupäivä (nouseva)';

  @override
  String get releaseDateDescending => 'Julkaisupäivä (laskeva)';

  @override
  String get groupContributions => 'Ryhmittele osuudet';

  @override
  String get groupMultipleRoles => 'Ryhmittele useat roolit';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Varoitus kirjaston kirjoitusoikeuksista';

  @override
  String get libraryWriteAccessHowToFix => 'Näin korjaat tämän:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Myönnä Jellyfin-palvelun käyttäjälle (esim. jellyfin tai Dockerin PUID/PGID) kirjoitusoikeudet palvelimella oleviin mediakirjastokansioihisi.\n\n2. Tai siirry Jellyfinin hallintapaneeliin -> Kirjastot, muokkaa tätä kirjastoa ja poista käytöstä \'Tallenna kuvitus mediakansioihin\', jolloin kuvitus tallennetaan Jellyfinin sisäiseen tietokantaan.';

  @override
  String get dismiss => 'Sulje';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Kirjastosi \'$libraryName\' on määritetty tallentamaan kuvitus suoraan mediakansioihin (\'Tallenna kuvitus mediakansioihin\' on käytössä). Jellyfin on kuitenkin testannut kirjoitusoikeudet, eikä sillä ole oikeutta kirjoittaa tiedostoja tähän hakemistoon:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin ei ilmeisesti onnistunut päivittämään kuvitusta. Kirjastosi on määritetty tallentamaan kuvitus suoraan mediakansioihin (\'Tallenna kuvitus mediakansioihin\' on käytössä). Tämä virhe johtuu yleensä siitä, ettei Jellyfin-palvelinprosessilla ole oikeutta kirjoittaa tiedostoja mediahakemistoihisi.';

  @override
  String get externalLists => 'Ulkoiset listat';

  @override
  String get replay => 'Toista uudelleen';

  @override
  String get fileInformation => 'Tiedoston tiedot';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Koko: $size  •  Muoto: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Näytä kaikki ($count) ääniraitaa';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Näytä kaikki ($count) tekstitysraitaa';
  }

  @override
  String get checkingDirectPlay => 'Tarkistetaan suoran toiston tukea...';

  @override
  String get directPlayCapabilityLabel => 'Suoran toiston tuki: ';

  @override
  String get forced => 'Pakotettu';

  @override
  String get transcodeContainerNotSupported => 'Soitin ei tue säiliömuotoa.';

  @override
  String get transcodeVideoCodecNotSupported => 'Videokoodekkia ei tueta.';

  @override
  String get transcodeAudioCodecNotSupported => 'Äänikoodekkia ei tueta.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Tekstitysmuotoa ei tueta (vaatii polttamisen kuvaan).';

  @override
  String get transcodeAudioProfileNotSupported => 'Ääniprofiilia ei tueta.';

  @override
  String get transcodeVideoProfileNotSupported => 'Videoprofiilia ei tueta.';

  @override
  String get transcodeVideoLevelNotSupported => 'Videotasoa ei tueta.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Tämä laite ei tue videon tarkkuutta.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Videon bittisyvyyttä ei tueta.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Videon kuvataajuutta ei tueta.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Tiedoston bittinopeus ylittää soittimen suoratoistorajan.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Videon bittinopeus ylittää suoratoistorajan.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Äänen bittinopeus ylittää suoratoistorajan.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Äänikanavien määrää ei tueta.';

  @override
  String get sortAlphabetical => 'Aakkosjärjestys';

  @override
  String get sortReleaseAscending => 'Julkaisujärjestys (nouseva)';

  @override
  String get sortReleaseDescending => 'Julkaisujärjestys (laskeva)';

  @override
  String get sortCustomDragDrop => 'Mukautettu (vedä ja pudota)';

  @override
  String get playlistSortOptions => 'Soittolistan järjestysasetukset';

  @override
  String get resetSort => 'Palauta järjestys';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Katso uudelleen K$season:J$episode';
  }

  @override
  String get rewatchPlaylist => 'Katso soittolista uudelleen';

  @override
  String get noSubtitlesFound => 'Tekstityksiä ei löytynyt.';

  @override
  String get adminControls => 'Järjestelmänvalvojan toiminnot';

  @override
  String get impellerRendering => 'Renderöintimoottori (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller on Flutterin moderni GPU-renderöijä, joka tuo sulavammat animaatiot ja vähemmän nykimistä. Joissakin TV-bokseissa ja vanhemmissa GPU:issa se voi aiheuttaa häiriöitä tai mustan kuvan; valitse silloin Ei käytössä. Automaattinen valitsee laitteellesi parhaan oletuksen. Ota muutos käyttöön käynnistämällä Moon TV uudelleen.';

  @override
  String get impellerAuto => 'Automaattinen';

  @override
  String get impellerOn => 'Käytössä';

  @override
  String get impellerOff => 'Ei käytössä';

  @override
  String get impellerRestartTitle => 'Uudelleenkäynnistys vaaditaan';

  @override
  String get impellerRestartMessage =>
      'Moon TV on käynnistettävä uudelleen renderöintimoottorin vaihtamiseksi. Sulje sovellus nyt ja avaa se uudelleen, niin muutos tulee voimaan.';

  @override
  String get impellerCloseNow => 'Sulje sovellus nyt';

  @override
  String get adminRefreshLibrary => 'Päivitä kirjasto';

  @override
  String get adminRefreshAllLibraries => 'Päivitä kaikki kirjastot';

  @override
  String get adminRepoSortDateOldest => 'Lisäyspäivä (vanhimmat ensin)';

  @override
  String get adminRepoSortDateNewest => 'Lisäyspäivä (uusimmat ensin)';

  @override
  String get adminRepoSortNameAsc => 'Aakkosjärjestys (A–Ö)';

  @override
  String get adminRepoSortNameDesc => 'Aakkosjärjestys (Ö–A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Ladataan palvelimen analytiikkaa... $percentage %';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Sama kuin lähteessä';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 -elokuvat';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 -sarjat';

  @override
  String get imdbMostPopularMovies => 'IMDb:n suosituimmat elokuvat';

  @override
  String get imdbMostPopularTvShows => 'IMDb:n suosituimmat sarjat';

  @override
  String get imdbLowestRatedMovies => 'IMDb:n huonoimmin arvostellut elokuvat';

  @override
  String get imdbTopEnglishMovies =>
      'IMDb:n parhaat englanninkieliset elokuvat';

  @override
  String get addToWatchlist => 'Lisää seurantaan';

  @override
  String get removeFromWatchlist => 'Poista seurannasta';

  @override
  String get watchlistUpdateFailed => 'Seurantaluetteloa ei voitu päivittää';

  @override
  String get adminSearchParameters => 'Hakuparametrit';

  @override
  String get adminCurrentMetadata => 'Nykyiset metatiedot';

  @override
  String get adminLabelYear => 'Vuosi';

  @override
  String get adminLabelImdbId => 'IMDb Id';

  @override
  String get adminLabelTmdbMovieId => 'TheMovieDb-elokuvatunnus';

  @override
  String get adminLabelTmdbBoxSetId => 'TheMovieDb-kokoelman tunniste';

  @override
  String get adminLabelTvdbBoxSetId => 'TheTVDB:n sarjakokoelman tunnus';

  @override
  String get adminLabelTvdbId => 'TheTVDB:n numerotunnus';

  @override
  String get adminLabelTvdbSlug => 'TheTVDB-tunniste Elokuvan tunnus';

  @override
  String get adminReplaceImages => 'Korvaa nykyiset kuvat';

  @override
  String get adminBackToSearch => 'Takaisin hakuehtoihin';

  @override
  String get grouping => 'Ryhmittely';

  @override
  String get groupByType => 'Ryhmitä tyypin mukaan';

  @override
  String get playlistTypes => 'Soittolistatyypit';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeAudio => 'Ääni (musiikki)';

  @override
  String get playlistTypeAudiobook => 'Äänikirja';

  @override
  String get playlistTypeBook => 'Kirja';

  @override
  String get playlistTypePhoto => 'Kuva';

  @override
  String get playlistTypeMixed => 'Sekalainen';

  @override
  String get videoPlaylistsSection => 'Videosoittolistat';

  @override
  String get audioPlaylistsSection => 'Äänisoittolistat';

  @override
  String get audiobookPlaylistsSection => 'Äänisoittolistat';

  @override
  String get bookPlaylistsSection => 'Kirjojen soittolistat';

  @override
  String get photoPlaylistsSection => 'Valokuvien soittolistat';

  @override
  String get mixedPlaylistsSection => 'Sekalaiset soittolistat';

  @override
  String get playbackTimeDisplay => 'Edistymispalkin aika';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Valitse, mitkä aikamerkit näkyvät toiston etenemispalkin ympärillä.';

  @override
  String get playbackTimeTotal => 'Kokonaiskesto';

  @override
  String get playbackTimeRemaining => 'Jäljellä oleva aika';

  @override
  String get playbackTimeEndsAt => 'Päättyy klo';

  @override
  String get playbackTimeElapsed => 'Kulunut aika';

  @override
  String get playbackTimeVideoSection => 'Videosoitin';

  @override
  String get playbackTimeMusicSection => 'Musiikkisoitin';

  @override
  String get playbackTimeSlotDescription =>
      'Valitse, mitä tässä näytetään, tai piilota se.';

  @override
  String get playbackTimeAboveBarLeft => 'Palkin yläpuolella, vasemmalla';

  @override
  String get playbackTimeAboveBarCenter => 'Palkin yläpuolella, keskellä';

  @override
  String get playbackTimeAboveBarRight => 'Palkin yläpuolella, oikealla';

  @override
  String get playbackTimeBelowBarLeft => 'Palkin alapuolella, vasemmalla';

  @override
  String get playbackTimeBelowBarCenter => 'Palkin alapuolella, keskellä';

  @override
  String get playbackTimeBelowBarRight => 'Palkin alapuolella, oikealla';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Valitse, mitä musiikin etenemispalkin oikealla puolella näytetään.';

  @override
  String get groupByTitle => 'Ryhmittele';

  @override
  String get groupByDecade => 'Vuosikymmen (vuosi)';

  @override
  String get groupByParentalRating => 'Vanhempien luokitus';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Näytä aakkoset';

  @override
  String get personalRatingStyle => 'Henkilökohtainen arviointityyli';

  @override
  String get personalRatingThumbs => 'Tykkää / ei tykkää';

  @override
  String get personalRatingStars => '5 tähteä';

  @override
  String get personalRatingNumeric => 'Pisteet asteikolla 1–10';

  @override
  String get rate => 'Arvosana';

  @override
  String get like => 'Tykkää';

  @override
  String get dislike => 'En tykkää';

  @override
  String get personalRatingClear => 'Arvostelun tyhjentäminen';

  @override
  String get personalRatingRated => 'Arvosana';

  @override
  String get personalRatingMine => 'Arvosteluni';

  @override
  String get personalRatingSaveFailed => 'Arvostelua ei voitu tallentaa';

  @override
  String get increase => 'Lisää';

  @override
  String get decrease => 'Vähennä';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Käynnissä';

  @override
  String get filterUnreleased => 'Julkaisematon';

  @override
  String get filterTrailers => 'Trailerit';

  @override
  String get filterExtras => 'Extrat';

  @override
  String get filterThemeSongs => 'Tunnusmusiikit';

  @override
  String get filterThemeVideos => 'Teemavideot';

  @override
  String get source => 'Lähde';

  @override
  String get years => 'Vuodet';

  @override
  String get audioLanguage => 'Äänen kieli';

  @override
  String get subtitleLanguage => 'Tekstityskieli';

  @override
  String get clearFilters => 'Tyhjennä suodattimet';

  @override
  String get seerrShortcutsRow => 'Selaa';

  @override
  String get seerrReleased => 'Julkaistu';

  @override
  String get seerrMinRating => 'Vähimmäisarvosana';

  @override
  String get seerrMinVotes => 'Äänien vähimmäismäärä';

  @override
  String get seerrOriginalLanguage => 'Alkuperäinen kieli';

  @override
  String get seerrRuntime => 'Kesto';

  @override
  String get subtitleHdrSeparate => 'Erillinen HDR-tyyli';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Valkoinen on HDR-tilassa huomattavasti kirkkaampi kuin SDR-tilassa, joten tässä tapauksessa himmeämpi tyyli estää häikäisyn';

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
  String get scrollSensitivity => 'Vierityksen herkkyys';

  @override
  String get scrollSensitivitySubtitle =>
      'Kuinka pitkälle hiiren rullaa yksi askel';

  @override
  String get mediaDetailsAndSpoilers =>
      'Tiedot elokuvasta ja juonipaljastukset';

  @override
  String get openTrailersExternally =>
      'Avaa trailerit ulkoisessa sovelluksessa';

  @override
  String get openTrailersExternallySubtitle =>
      'Trailerit avautuvat YouTube-sovelluksessa tai selaimessa sisäänrakennetun soittimen sijaan';

  @override
  String get hideDetailsMediaDescription =>
      'Piilota median kuvaus tietosivulla';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Piilota elokuvan tai jakson kuvausteksti.';

  @override
  String get detailUseSeriesThumbnails =>
      'Käytä sarjan pikkukuvia tietosivulla';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Korvaa kaikki Classic-tiedotussivun pikkukuvat sarjan pikkukuvalla';

  @override
  String get hideHomeMediaDescription =>
      'Piilota median kuvaus aloitusnäytöltä';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Piilota elokuvan tai jakson kuvausteksti.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Jatka katsomista ja seuraava jakso';

  @override
  String get setupSkip => 'Ohita asennus';

  @override
  String get setupNavbarQuestion => 'Mihin navigointi tulisi sijoittaa?';

  @override
  String get setupMediaBarQuestion =>
      'Miltä aloitusnäytön yläosan pitäisi näyttää?';

  @override
  String get setupHomeRowsQuestion => 'Miltä rivien tulisi näyttää?';

  @override
  String get setupDetailQuestion =>
      'Miltä elokuvan tai sarjan pitäisi näyttää, kun sen avaa?';

  @override
  String get setupTourQuestion => 'Valmis. Tässä on muutkin sisällön osat.';

  @override
  String get setupStyleClassic => 'Klassikko';

  @override
  String get setupStyleModern => 'Moderni';

  @override
  String get setupRowsClassicHint =>
      'Kompakti. Näytölle mahtuu kerralla enemmän rivejä.';

  @override
  String get setupRowsModernHint => 'Suuremmat kortit, joiden alla on otsikot.';

  @override
  String get setupDetailClassicHint => 'Kaikki on koottu yhteen pinoon.';

  @override
  String get setupDetailModernHint =>
      'Elokuvamainen, ja siinä on välilehdet näyttelijöille ja avustajille.';

  @override
  String get setupPickALook => 'Valitse tyyli';

  @override
  String get setupTourMoreHeader => 'Asetuksissa on vielä lisää odotettavaa';

  @override
  String get setupTourBulletRequests => 'Elokuva- ja sarjapyynnöt';

  @override
  String get setupTourBulletSyncPlay => 'SyncPlay-katselutilaisuudet';

  @override
  String get setupTourBulletThemes => 'Mukautetut teemat';

  @override
  String get setupTourBulletDownloads => 'Lataaminen offline-tilassa';

  @override
  String get setupTourBulletMore => 'Ja paljon muuta';

  @override
  String get runSetupAgain => 'Suorita asennus uudelleen';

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
  String get serverMessages => 'Viestit';

  @override
  String get serverMessagesEmpty => 'Palvelimeltasi ei ole vielä viestejä';

  @override
  String get serverMessagesMarkAllRead => 'Merkitse kaikki luetuiksi';

  @override
  String get serverMessagesShowButton => 'Näytä viestit -painike';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Lisää valikkoon painikkeen, joka koskee palvelimen järjestelmänvalvojan lähettämiä viestejä';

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
