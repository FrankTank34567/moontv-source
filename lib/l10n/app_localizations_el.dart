// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'ΠΡΟΤΙΜΗΣΕΙΣ ΛΟΓΑΡΙΑΣΜΟΥ';

  @override
  String get interfaceLanguage => 'Γλώσσα περιβάλλοντος';

  @override
  String get systemLanguageDefault => 'Προεπιλογή συστήματος';

  @override
  String get signIn => 'Είσοδος';

  @override
  String get empty => 'Κενό';

  @override
  String connectingToServer(String serverName) {
    return 'Σύνδεση στο $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Σύνθημα';

  @override
  String get username => 'Όνομα χρήστη';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Εισαγάγετε αυτόν τον κωδικό στον πίνακα ελέγχου ιστού του διακομιστή σας:';

  @override
  String get waitingForAuthorization => 'Αναμονή για εξουσιοδότηση...';

  @override
  String get back => 'Πίσω';

  @override
  String get serverUnavailable => 'Ο διακομιστής δεν είναι διαθέσιμος';

  @override
  String get loginFailed => 'Η σύνδεση απέτυχε';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Το QuickConnect δεν είναι διαθέσιμο: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Το QuickConnect δεν είναι διαθέσιμο ($status): $detail';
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
  String get whosWatching => 'Ποιος παρακολουθεί;';

  @override
  String get addUser => 'Προσθήκη χρήστη';

  @override
  String get selectServer => 'Επιλογή Διακομιστή';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV έκδοση $version';
  }

  @override
  String get savedServers => 'Αποθηκευμένοι διακομιστές';

  @override
  String get discoveredServers => 'Διακομιστές που ανακαλύφθηκαν';

  @override
  String get noneFound => 'Δεν βρέθηκε κανένα';

  @override
  String get unableToConnectToServer =>
      'Δεν είναι δυνατή η σύνδεση με τον διακομιστή';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Προσθήκη διακομιστή';

  @override
  String get embyConnect => 'Emby Συνδεθείτε';

  @override
  String get removeServer => 'Κατάργηση διακομιστή';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Κατάργηση του \"$serverName\" από τους διακομιστές σας;';
  }

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get remove => 'Αφαίρεση';

  @override
  String get connectToServer => 'Σύνδεση στον διακομιστή';

  @override
  String get serverAddress => 'Διεύθυνση διακομιστή';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Συνδέω';

  @override
  String get secureStorageUnavailable =>
      'Μη διαθέσιμος ασφαλής χώρος αποθήκευσης';

  @override
  String get secureStorageUnavailableMessage =>
      'Ο Moon TV δεν μπόρεσε να αποκτήσει πρόσβαση στο μπρελόκ του συστήματός σας. Η σύνδεση μπορεί να συνεχιστεί, αλλά η ασφαλής αποθήκευση διακριτικών ενδέχεται να μην είναι διαθέσιμη μέχρι να ξεκλειδωθεί το μπρελόκ.';

  @override
  String get ok => 'ΕΝΤΑΞΕΙ';

  @override
  String get settingsAppearanceTheme => 'Θέμα εφαρμογής';

  @override
  String get detailScreenStyle => 'Στυλ οθόνης λεπτομερειών';

  @override
  String get detailScreenStyleSubtitle =>
      'Το Κλασικό είναι η αρχική, κεντραρισμένη διάταξη του Moon TV. Το Μοντέρνο είναι μια προσαρμοστική, κινηματογραφική διάταξη.';

  @override
  String get detailScreenStyleMoonfin => 'Κλασικό';

  @override
  String get detailScreenStyleModern => 'Μοντέρνο';

  @override
  String get expandedTabs => 'Αναπτυγμένες καρτέλες';

  @override
  String get expandedTabsSubtitle =>
      'Αυτόματη εμφάνιση του περιεχομένου των καρτελών κατά την περιήγηση. Απενεργοποιήστε το για να ανοίγετε και να κλείνετε κάθε καρτέλα χειροκίνητα.';

  @override
  String get showTechnicalDetails => 'Εμφάνιση τεχνικών λεπτομερειών;';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Εμφάνιση κωδικοποιητή, ανάλυσης και πληροφοριών ροής στη σύνοψη του banner';

  @override
  String get recommendationSystem => 'Σύστημα προτάσεων';

  @override
  String get recommendationSystemSubtitle =>
      'Χρησιμοποιήστε τον αλγόριθμο τοπικής βιβλιοθήκης «Προτάσεις Moon TV» ή τις διαδικτυακές μετρήσεις ομοιότητας του TMDb. Σημείωση: οι διαδικτυακές προτάσεις απαιτούν τη ρύθμιση του «Ανακαλύπτω».';

  @override
  String get recommendationSystemMoonfin => 'Προτάσεις Moon TV';

  @override
  String get recommendationSystemTmdb => 'Ομοιότητα TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Εφαρμογή ορίου γονικής διαβάθμισης;';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Περιορισμός των προτάσεων του Moon TV με βάση τη γονική διαβάθμιση του επιλεγμένου περιεχομένου';

  @override
  String get interfaceStyle => 'Στυλ περιβάλλοντος';

  @override
  String get interfaceStyleSubtitle =>
      'Το Αυτόματο προσαρμόζεται στη συσκευή σας. Επιλέξτε Apple ή Material για να επιβάλετε μια εμφάνιση.';

  @override
  String get interfaceStyleAutomatic => 'Αυτόματο';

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
  String get glassQuality => 'Ποιότητα γυαλιού';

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
      'Το Αυτόματο επιλέγει το καλύτερο εφέ γυαλιού για αυτήν τη συσκευή. Το Πλήρες επιβάλλει πραγματικό θόλωμα· το Μειωμένο χρησιμοποιεί ένα ελαφρύ γυαλί που εξοικονομεί ενέργεια GPU.';

  @override
  String get glassQualityAuto => 'Αυτόματο';

  @override
  String get glassQualityFull => 'Πλήρες';

  @override
  String get glassQualityReduced => 'Μειωμένο';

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
      'Εφαρμόστε ένα πλήρως προσαρμοσμένο θέμα και επιλέξτε ανάμεσα σε περιβάλλον χρήστη εμπνευσμένο από την Apple ή το Material.';

  @override
  String get customThemeTitle => 'Προσαρμοσμένο θέμα';

  @override
  String get customThemeSubtitle =>
      'Τα προσαρμοσμένα θέματα αλλάζουν τα οπτικά στοιχεία σε όλο το Moon TV. Επιλέξτε μία από αυτές τις επιλογές που ταιριάζει στο στυλ σας.';

  @override
  String get keyboardPreferSystemIme => 'Προτιμήστε το πληκτρολόγιο συστήματος';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Χρησιμοποιήστε τη μέθοδο εισαγωγής της συσκευής σας από προεπιλογή για την εισαγωγή κειμένου';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Κλασικό';

  @override
  String get themeMoonfinSubtitle => 'Η αρχική, καθαρή προεπιλογή.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Στυλ Synthwave με ματζέντα λάμψη, κυανό κείμενο και ισχυρότερη αντίθεση χρωμίου';

  @override
  String get themeGlass => 'Γυαλί';

  @override
  String get themeGlassSubtitle =>
      'Στυλ υγρού γυαλιού με φόντο μεταβαλλόμενης διαβάθμισης, παγωμένες επιφάνειες και μπλε χρώμα τονισμού της Apple';

  @override
  String get theme8BitHero => 'Ήρωας 8-bit';

  @override
  String get theme8BitHeroSubtitle =>
      'Ρετρό στυλ pixel-art με χοντροκομμένη παλέτα, τετράγωνα περιγράμματα, έντονες σκιές και γραμματοσειρά pixel';

  @override
  String get embyConnectSignInSubtitle =>
      'Συνδεθείτε με τον λογαριασμό σας Emby Σύνδεση';

  @override
  String get emailOrUsername => 'email ή όνομα χρήστη';

  @override
  String get selectAServer => 'Επιλέξτε έναν διακομιστή';

  @override
  String get tryAgain => 'Δοκιμάστε ξανά';

  @override
  String get noLinkedServers =>
      'Δεν υπάρχουν διακομιστές συνδεδεμένοι σε αυτόν τον λογαριασμό Emby Σύνδεση';

  @override
  String get invalidEmbyConnectCredentials =>
      'Μη έγκυρα Emby Διαπιστευτήρια σύνδεσης';

  @override
  String get invalidEmbyConnectLogin =>
      'Μη έγκυρο Emby Σύνδεση ονόματος χρήστη ή κωδικού πρόσβασης';

  @override
  String get embyConnectExchangeNotSupported =>
      'Ο διακομιστής δεν υποστηρίζει Emby Συνδέστε την ανταλλαγή';

  @override
  String get embyConnectNetworkError =>
      'Σφάλμα δικτύου κατά την επικοινωνία με τον Emby Σύνδεση ή τον επιλεγμένο διακομιστή';

  @override
  String get loadingLinkedServers => 'Φόρτωση συνδεδεμένων διακομιστών...';

  @override
  String get connectingToServerEllipsis => 'Σύνδεση με διακομιστή...';

  @override
  String get noReachableAddress => 'Δεν παρέχεται προσβάσιμη διεύθυνση';

  @override
  String get invalidServerExchangeResponse =>
      'Μη έγκυρη απάντηση από το τελικό σημείο ανταλλαγής διακομιστή';

  @override
  String unableToConnectTo(String target) {
    return 'Δεν είναι δυνατή η σύνδεση στο $target';
  }

  @override
  String get exitApp => 'Έξοδος από Moon TV;';

  @override
  String get exitAppConfirmation => 'Είστε βέβαιοι ότι θέλετε να βγείτε;';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Εξοδος';

  @override
  String get gameMenu => 'Μενού';

  @override
  String get gamePaused => 'Σε παύση';

  @override
  String get gameSaveState => 'Αποθήκευση κατάστασης';

  @override
  String get games => 'Παιχνίδια';

  @override
  String get gameLoadState => 'Φόρτωση κατάστασης';

  @override
  String get gameFastForward => 'Γρήγορη προώθηση';

  @override
  String get gameEmulatorSettings => 'Ρυθμίσεις εξομοιωτή';

  @override
  String get gameNoCoreOptions =>
      'Αυτός ο πυρήνας δεν διαθέτει ρυθμιζόμενες επιλογές.';

  @override
  String get gameHoldToOpenMenu => 'Κρατήστε πατημένο για άνοιγμα του μενού';

  @override
  String get gamePlaybackUnsupported =>
      'Η αναπαραγωγή παιχνιδιών δεν υποστηρίζεται ακόμη σε αυτήν τη συσκευή.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Δεν ήταν δυνατή η φόρτωση των αρχικών σειρών';

  @override
  String get noHomeRowsHint =>
      'Δοκιμάστε να ανανεώσετε ή να μειώσετε τις ενεργές οικιακές ενότητες.';

  @override
  String get retryHomeRows => 'Δοκιμάστε ξανά τις αρχικές σειρές';

  @override
  String get guide => 'Οδηγός';

  @override
  String get recordings => 'Εγγραφές';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Πρόγραμμα';

  @override
  String get noItemsFound => 'Δεν βρέθηκαν στοιχεία';

  @override
  String get home => 'Αρχική';

  @override
  String get browseAll => 'Περιήγηση σε όλα';

  @override
  String get genres => 'Είδη';

  @override
  String get collectionPlaceholder =>
      'Τα στοιχεία της συλλογής θα εμφανιστούν εδώ';

  @override
  String get browseByLetter => 'Περιήγηση κατά Letter';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Εδώ θα εμφανιστεί η αλφαβητική περιήγηση';

  @override
  String get suggestions => 'Προτάσεις';

  @override
  String get suggestionsPlaceholder =>
      'Τα προτεινόμενα στοιχεία θα εμφανιστούν εδώ';

  @override
  String get failedToLoadLibraries => 'Αποτυχία φόρτωσης βιβλιοθηκών';

  @override
  String get noLibrariesFound => 'Δεν βρέθηκαν βιβλιοθήκες';

  @override
  String get library => 'Βιβλιοθήκη';

  @override
  String get displaySettings => 'Ρυθμίσεις οθόνης';

  @override
  String get allGenres => 'Όλα τα είδη';

  @override
  String get noGenresFound => 'Δεν βρέθηκαν είδη';

  @override
  String failedToLoadFolderError(String error) {
    return 'Η φόρτωση του φακέλου απέτυχε: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Αυτός ο φάκελος είναι κενός';

  @override
  String itemCountLabel(int count) {
    return '$count αντικείμενα';
  }

  @override
  String get failedToLoadFavorites => 'Η φόρτωση των αγαπημένων απέτυχε';

  @override
  String get retry => 'Δοκιμάζω πάλι';

  @override
  String get noFavoritesYet => 'Δεν υπάρχουν ακόμα αγαπημένα';

  @override
  String get favorites => 'Αγαπημένα';

  @override
  String totalCountItems(int count) {
    return '$count Είδη';
  }

  @override
  String get continuing => 'Συνεχίζοντας';

  @override
  String get ended => 'Τελείωσε';

  @override
  String get sortAndFilter => 'Ταξινόμηση & Φιλτράρισμα';

  @override
  String get sortBy => 'Ταξινόμηση κατά';

  @override
  String get display => 'Προβολή';

  @override
  String get small => 'Μικρό';

  @override
  String get medium => 'Μέσον';

  @override
  String get large => 'Μεγάλο';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Είδη';
  }

  @override
  String get views => 'Απόψεις';

  @override
  String get albums => 'Άλμπουμ';

  @override
  String get albumArtists => 'Καλλιτέχνες άλμπουμ';

  @override
  String get artists => 'Καλλιτέχνες';

  @override
  String get bookmarks => 'Σελιδοδείκτες';

  @override
  String get noSavedBookmarks =>
      'Δεν υπάρχουν ακόμη αποθηκευμένοι σελιδοδείκτες για αυτόν τον τίτλο.';

  @override
  String get openBook => 'Ανοίξτε το βιβλίο';

  @override
  String get chapter => 'Κεφάλαιο';

  @override
  String get page => 'Σελίδα';

  @override
  String get bookmark => 'Σελιδοδείκτης';

  @override
  String get justNow => 'Μόλις τώρα';

  @override
  String minutesAgo(int count) {
    return '${count}m πριν';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h πριν';
  }

  @override
  String daysAgo(int count) {
    return '${count}d πριν';
  }

  @override
  String get discoverySubjects => 'Θέματα Ανακάλυψης';

  @override
  String get pickDiscoverySubjects =>
      'Επιλέξτε ποιο θέμα θα εμφανίζεται στο Discover.';

  @override
  String get apply => 'Εφαρμογή';

  @override
  String get openLink => 'Ανοίξτε τον σύνδεσμο';

  @override
  String get scanWithYourPhone => 'Σάρωση με το τηλέφωνό σας';

  @override
  String get audiobookGenres => 'Είδη ακουστικών βιβλίων';

  @override
  String get pickAudiobookGenres =>
      'Επιλέξτε ποια είδη θα εμφανίζονται στο Audiobook Discover.';

  @override
  String get discoverAudiobooks => 'Ανακαλύψτε ηχητικά βιβλία';

  @override
  String get librivoxDescription =>
      'Δημοφιλείς τίτλοι δημόσιου τομέα από LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count τίτλοι';
  }

  @override
  String get scrollLeft => 'Κάντε κύλιση αριστερά';

  @override
  String get scrollRight => 'Κάντε κύλιση προς τα δεξιά';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre =>
      'Δεν ήταν δυνατή η φόρτωση αυτού του είδους αυτήν τη στιγμή.';

  @override
  String get continueReading => 'Συνεχίστε την ανάγνωση';

  @override
  String get savedHighlights => 'Αποθηκευμένα Κύρια σημεία';

  @override
  String get continueListening => 'Συνεχίστε να ακούτε';

  @override
  String get listen => 'Ακούω';

  @override
  String get resume => 'Συνέχεια';

  @override
  String get failedToLoadLibrary => 'Η φόρτωση της βιβλιοθήκης απέτυχε';

  @override
  String get popularNow => 'Δημοφιλές τώρα';

  @override
  String get savedForLater => 'Αποθηκεύτηκε για αργότερα';

  @override
  String get topListens => 'Κορυφαία ακούσματα';

  @override
  String get unreadDiscoveries => 'Μη αναγνωσμένες ανακαλύψεις';

  @override
  String get pickUpAgain => 'Σήκωσε ξανά';

  @override
  String get bookHighlightsDescription =>
      'Τα βιβλία σας με τις καλύτερες στιγμές, τα αγαπημένα ή την πρόοδο στην ανάγνωση.';

  @override
  String get handPickedFromLibrary => 'Διαλεγμένο από τη βιβλιοθήκη σας.';

  @override
  String get handPickedFromListeningQueue =>
      'Επιλεγμένα με το χέρι από την ουρά ακρόασης.';

  @override
  String get booksWithHighlights =>
      'Βιβλία με κορυφαίες στιγμές, αγαπημένα ή πρόοδο στην ανάγνωση.';

  @override
  String get jumpBackNarration =>
      'Μεταβείτε ξανά στην αφήγηση χωρίς να κυνηγήσετε τον τόπο σας.';

  @override
  String get unreadBooksReady =>
      'Αδιάβαστα βιβλία έτοιμα για την επόμενη ήσυχη ώρα.';

  @override
  String get quickAccessFavorites =>
      'Γρήγορη πρόσβαση στα βιβλία στα οποία επιστρέφετε συνεχώς.';

  @override
  String get searchAudiobooks => 'Αναζήτηση ηχητικών βιβλίων';

  @override
  String get searchYourLibrary => 'Αναζητήστε τη βιβλιοθήκη σας';

  @override
  String get pickUpStory => 'Συνεχίστε την ιστορία από εκεί που σταματήσατε';

  @override
  String get savedPlacesChapters =>
      'Τα αποθηκευμένα μέρη και τα ημιτελή κεφάλαιά σας';

  @override
  String authorsCount(int count) {
    return '$count συγγραφείς';
  }

  @override
  String genresCount(int count) {
    return '$count είδη';
  }

  @override
  String percentCompleted(int percent) {
    return 'Το $percent% ολοκληρώθηκε';
  }

  @override
  String get readyWhenYouAre => 'Έτοιμος όταν είσαι';

  @override
  String get details => 'Καθέκαστα';

  @override
  String get listeningRoom => 'Αίθουσα Ακρόασης';

  @override
  String get bookmarksAndProgress => 'Σελιδοδείκτες & Πρόοδος';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count οι τίτλοι είναι διατεταγμένοι για ανάγνωση-πρώτη περιήγηση.';
  }

  @override
  String get titles => 'Τίτλοι';

  @override
  String get allTitles => 'Όλοι οι τίτλοι';

  @override
  String get authors => 'Συγγραφείς';

  @override
  String get browseByAuthor => 'Περιήγηση κατά συγγραφέα';

  @override
  String get browseByGenre => 'Περιήγηση κατά είδος';

  @override
  String get discover => 'Ανακαλύπτω';

  @override
  String get trendingTitlesOpenLibrary =>
      'Τάσεις τίτλων ανά θέμα από Open Library.';

  @override
  String get noBookmarkedItems => 'Δεν υπάρχουν ακόμα στοιχεία σελιδοδείκτη';

  @override
  String get nothingMatchesSection =>
      'Τίποτα δεν ταιριάζει με αυτήν την ενότητα ακόμα. Δοκιμάστε μια άλλη καρτέλα ή επιστρέψτε μετά την ολοκλήρωση του συγχρονισμού της βιβλιοθήκης.';

  @override
  String noLabelFound(String label) {
    return 'Δεν βρέθηκε $label';
  }

  @override
  String get folder => 'Ντοσιέ';

  @override
  String get filters => 'Φίλτρα';

  @override
  String get readingStatus => 'Κατάσταση ανάγνωσης';

  @override
  String get playedStatus => 'Κατάσταση αναπαραγωγής';

  @override
  String get readStatus => 'Ανάγνωση';

  @override
  String get watched => 'Παρακολουθημένα';

  @override
  String get unwatched => 'Μη παρακολουθημένα';

  @override
  String get seriesStatus => 'Κατάσταση σειράς';

  @override
  String get allLibraries => 'Όλες οι Βιβλιοθήκες';

  @override
  String get books => 'Βιβλία';

  @override
  String get latestBooks => 'Πρόσφατα βιβλία';

  @override
  String get latestAudiobooks => 'Πρόσφατα ηχητικά βιβλία';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count βιβλία',
      one: '1 βιβλίο',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Βιβλίο';

  @override
  String get bookFormatAudiobook => 'Ηχητικό βιβλίο';

  @override
  String bookPercentRead(int percent) {
    return '$percent% αναγνωσμένο';
  }

  @override
  String bookTimeLeft(String time) {
    return 'Απομένουν $time';
  }

  @override
  String get bookHeroRead => 'Ανάγνωση';

  @override
  String get bookHeroListen => 'Ακρόαση';

  @override
  String get author => 'Συγγραφέας';

  @override
  String get unknownAuthor => 'Άγνωστος συγγραφέας';

  @override
  String get uncategorized => 'Χωρίς κατηγοριοποίηση';

  @override
  String get overview => 'Επισκόπηση';

  @override
  String get noLibrivoxDescription =>
      'Δεν παρέχεται ακόμη περιγραφή από τον LibriVox για αυτόν τον τίτλο.';

  @override
  String get readers => 'Αναγνώστες';

  @override
  String get openLinks => 'Ανοίξτε τους συνδέσμους';

  @override
  String get librivoxPage => 'Σελίδα LibriVox';

  @override
  String get internetArchive => 'Αρχείο Διαδικτύου';

  @override
  String get rssFeed => 'Ροή RSS';

  @override
  String get downloadZip => 'Λήψη Zip';

  @override
  String sectionCountLabel(int count) {
    return 'ενότητες $count';
  }

  @override
  String get noOpenLibraryOverview =>
      'Δεν διατίθεται ακόμη επισκόπηση από τον Open Library για αυτόν τον τίτλο.';

  @override
  String get subjects => 'Θέματα';

  @override
  String get all => 'Ολοι';

  @override
  String booksCount(int count) {
    return '$count βιβλία';
  }

  @override
  String get couldNotLoadSubject =>
      'Δεν ήταν δυνατή η φόρτωση αυτού του θέματος αυτήν τη στιγμή.';

  @override
  String get audiobookDetails => 'Λεπτομέρειες ηχητικού βιβλίου';

  @override
  String authorsCountTitle(int count) {
    return '$count Συγγραφείς';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ηχητικά βιβλία',
      one: '1 ηχητικό βιβλίο',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Λίστα κομματιών';

  @override
  String get itemListPlaceholder => 'Η λίστα στοιχείων θα εμφανιστεί εδώ';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get moreLikeThis => 'Περισσότερα σαν αυτό';

  @override
  String get castAndCrew => 'Ηθοποιοί και συντελεστές';

  @override
  String get collection => 'Συλλογή';

  @override
  String get episodes => 'Επεισόδια';

  @override
  String get seasons => 'Κύκλοι';

  @override
  String get chapters => 'Κεφάλαια';

  @override
  String get features => 'Χαρακτηριστικά';

  @override
  String get movies => 'Κινηματογράφος';

  @override
  String get musicVideos => 'Μουσικά βίντεο';

  @override
  String get series => 'Σειρές';

  @override
  String get other => 'Αλλος';

  @override
  String get discography => 'Δισκογραφία';

  @override
  String get similarArtists => 'Παρόμοιοι Καλλιτέχνες';

  @override
  String get tableOfContents => 'Πίνακας περιεχομένων';

  @override
  String get tracklist => 'Λίστα κομματιών';

  @override
  String discNumber(int number) {
    return 'Δίσκος $number';
  }

  @override
  String get biography => 'Βιογραφία';

  @override
  String get authorDetails => 'Στοιχεία συγγραφέα';

  @override
  String get noOverviewAvailable =>
      'Δεν υπάρχει διαθέσιμη επισκόπηση για αυτόν τον τίτλο ακόμα.';

  @override
  String get noBiographyAvailable =>
      'Δεν υπάρχει διαθέσιμη βιογραφία για αυτόν τον συγγραφέα.';

  @override
  String get noBooksFound => 'Δεν βρέθηκαν βιβλία για αυτόν τον συγγραφέα.';

  @override
  String get unableToLoadAuthorDetails =>
      'Δεν είναι δυνατή η φόρτωση των στοιχείων του συγγραφέα αυτήν τη στιγμή.';

  @override
  String firstPublished(int year) {
    return 'Πρώτη δημοσίευση $year';
  }

  @override
  String published(int year) {
    return 'Δημοσιεύτηκε $year';
  }

  @override
  String get publicationDateUnknown => 'Άγνωστη ημερομηνία δημοσίευσης';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σεζόν',
      one: '1 σεζόν',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Τελειώνει στις $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Στοιχεία';

  @override
  String get extras => 'Πρόσθετα';

  @override
  String get behindTheScenes => 'Παρασκήνια';

  @override
  String get deletedScenes => 'Διαγραμμένες σκηνές';

  @override
  String get featurettes => 'Αφιερώματα';

  @override
  String get interviews => 'Συνεντεύξεις';

  @override
  String get scenes => 'Σκηνές';

  @override
  String get shorts => 'Ταινίες μικρού μήκους';

  @override
  String timeRemaining(String time) {
    return 'Απομένουν $time';
  }

  @override
  String endsIn(String time) {
    return 'Τελειώνει σε $time';
  }

  @override
  String get view => 'Θέα';

  @override
  String get resumeReading => 'Συνέχιση της ανάγνωσης';

  @override
  String get read => 'Ανάγνωση';

  @override
  String resumeFrom(String position) {
    return 'Βιογραφικό από $position';
  }

  @override
  String get startOver => 'Ξεκινήστε από την αρχή';

  @override
  String get restart => 'Επανεκκίνηση';

  @override
  String get readOffline => 'Διαβάστε εκτός σύνδεσης';

  @override
  String get playOffline => 'Αναπαραγωγή εκτός σύνδεσης';

  @override
  String get audio => 'Ήχος';

  @override
  String get subtitles => 'Υπότιτλοι';

  @override
  String get version => 'Έκδοση';

  @override
  String get cast => 'Μετάδοση';

  @override
  String get castMembers => 'Διανομή ρόλων';

  @override
  String get trailer => 'Τρέιλερ';

  @override
  String get finished => 'Πεπερασμένος';

  @override
  String get unread => 'Αδιάβαστος';

  @override
  String get favorited => 'Αγαπημένο';

  @override
  String get favorite => 'Αγαπημένα';

  @override
  String get playlist => 'Λίστα αναπαραγωγής';

  @override
  String get downloaded => 'Λήφθηκε';

  @override
  String get finalizingDownload => 'Ολοκλήρωση…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Λήψη όλων';

  @override
  String get download => 'Λήψη';

  @override
  String get deleteDownloaded => 'Διαγραφή Λήφθηκε';

  @override
  String get goToSeries => 'Μεταβείτε στη σειρά';

  @override
  String get editMetadata => 'Επεξεργασία Μεταδεδομένων';

  @override
  String get less => 'Λιγότερα';

  @override
  String get more => 'Περισσότερα';

  @override
  String get deleteItem => 'Διαγραφή Αντικειμένου';

  @override
  String get deletePlaylist => 'Διαγραφή λίστας αναπαραγωγής';

  @override
  String get deletePlaylistMessage =>
      'Διαγραφή αυτής της λίστας αναπαραγωγής από τον διακομιστή;';

  @override
  String get deleteItemMessage =>
      'Διαγραφή αυτού του στοιχείου από τον διακομιστή;';

  @override
  String get failedToDeletePlaylist =>
      'Η διαγραφή της λίστας αναπαραγωγής απέτυχε';

  @override
  String get failedToDeleteItem => 'Η διαγραφή του στοιχείου απέτυχε';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Η διαδικασία διαγραφής απέτυχε με το ακόλουθο σφάλμα: $error';
  }

  @override
  String get renamePlaylist => 'Μετονομασία λίστας αναπαραγωγής';

  @override
  String get playlistName => 'Όνομα λίστας αναπαραγωγής';

  @override
  String get deleteDownloadedAlbum => 'Διαγραφή ληφθέντος άλμπουμ';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Να διαγραφούν τα ληφθέντα κομμάτια για το \"$title\";';
  }

  @override
  String get downloadedTracksDeleted => 'Τα ληφθέντα κομμάτια διαγράφηκαν';

  @override
  String get downloadedTracksDeleteFailed =>
      'Δεν ήταν δυνατή η διαγραφή ορισμένων κομματιών που λήφθηκαν';

  @override
  String get noTracksLoaded => 'Δεν φορτώθηκαν κομμάτια';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Δεν έχει φορτωθεί το $itemLabel';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Λήψη $title ($count στοιχεία)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να διαγράψετε το \"$name\" από τον διακομιστή; Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';
  }

  @override
  String get itemDeleted => 'Το στοιχείο διαγράφηκε';

  @override
  String get noPlayableTrailerFound =>
      'Δεν βρέθηκε τρέιλερ με δυνατότητα αναπαραγωγής.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Μη υποστηριζόμενη μορφή βιβλίου: .$extension';
  }

  @override
  String get audioTrack => 'Κομμάτι ήχου';

  @override
  String get subtitleTrack => 'Κομμάτι υπότιτλων';

  @override
  String get none => 'Κανένα';

  @override
  String get downloadSubtitlesLabel => 'Κατεβάστε υπότιτλους...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Αναζήτηση χρησιμοποιώντας την προσθήκη OpenSubtitles';

  @override
  String get downloadSubtitles => 'Κατεβάστε υπότιτλους';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid =>
      'Ο επιλεγμένος υπότιτλος δεν είναι έγκυρος.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Έγινε λήψη και επιλεγμένος υπότιτλος: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Έγινε λήψη του υπότιτλου. Μπορεί να χρειαστεί λίγος χρόνος για να εμφανιστεί ενώ το Jellyfin ανανεώνει το στοιχείο.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Δεν βρέθηκαν απομακρυσμένοι υπότιτλοι για το $language.';
  }

  @override
  String get selectVersion => 'Επιλέξτε Έκδοση';

  @override
  String versionNumber(int number) {
    return 'Έκδοση $number';
  }

  @override
  String get downloadAllQuality => 'Λήψη όλων — Ποιότητα';

  @override
  String get downloadQuality => 'Ποιότητα λήψης';

  @override
  String get originalFileNoReencoding =>
      'Αρχικό αρχείο, χωρίς επανακωδικοποίηση';

  @override
  String get originalFilesNoReencoding =>
      'Αρχικά αρχεία, χωρίς επανακωδικοποίηση';

  @override
  String get noEpisodesLoaded => 'Δεν φορτώθηκαν επεισόδια';

  @override
  String downloadingItem(String name, String quality) {
    return 'Λήψη $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Διαγραφή ληφθέντων αρχείων';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Διαγραφή τοπικών αρχείων για $typeLabel;\n\nΑυτό θα ελευθερώσει χώρο αποθήκευσης. Μπορείτε να κάνετε ξανά λήψη αργότερα.';
  }

  @override
  String get downloadedFilesDeleted => 'Τα ληφθέντα αρχεία διαγράφηκαν';

  @override
  String get failedToDeleteFiles => 'Αποτυχία διαγραφής αρχείων';

  @override
  String get deleteFiles => 'Διαγραφή Αρχείων';

  @override
  String get director => 'ΔΙΕΥΘΥΝΤΗΣ';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'ΣΚΗΝΟΘΕΣΙΑ';

  @override
  String get writer => 'ΣΕΝΑΡΙΟ';

  @override
  String get writers => 'ΣΕΝΑΡΙΟΓΡΑΦΟΙ';

  @override
  String get studio => 'ΣΤΟΥΝΤΙΟ';

  @override
  String studioMoreCount(int count) {
    return '+$count περισσότερα';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Επεισόδια';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Επεισόδιο $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Κεφάλαιο $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κομμάτια',
      one: '1 κομμάτι',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κεφάλαια',
      one: '1 κεφάλαιο',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Γεννήθηκε $date';
  }

  @override
  String died(String date) {
    return 'Πέθανε $date';
  }

  @override
  String age(int age) {
    return 'Ηλικία $age';
  }

  @override
  String get showLess => 'Εμφάνιση Λιγότερο';

  @override
  String get readMore => 'Διαβάστε περισσότερα';

  @override
  String get shuffle => 'Τυχαία αναπαραγωγή';

  @override
  String get shuffleAll => 'Τυχαία Αναπαραγωγή';

  @override
  String get shuffleAllMusic => 'Τυχαία αναπαραγωγή όλης της μουσικής';

  @override
  String get carSignInPrompt => 'Συνδεθείτε στο Moon TV από το τηλέφωνό σας';

  @override
  String get carServerUnreachable =>
      'Δεν είναι δυνατή η σύνδεση με τον διακομιστή σας';

  @override
  String downloadsCount(int count) {
    return '$count λήψεις';
  }

  @override
  String get perfectMatch => 'Τέλειο ταίρι';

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
    return '$count καν.';
  }

  @override
  String get mono => 'Μονοφωνικό';

  @override
  String get stereo => 'Στερεοφωνικό';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Ο απομακρυσμένος υπότιτλος $action απαιτεί την άδεια διαχείρισης υποτίτλων Jellyfin για αυτόν τον χρήστη.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Δεν ήταν δυνατή η ενέργεια «$action» για τους υπότιτλους: αυτό το βίντεο δεν βρέθηκε.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Ο απομακρυσμένος υπότιτλος $action απέτυχε: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Δεν ήταν δυνατή η ενέργεια «$action» για τους υπότιτλους αυτή τη στιγμή. Δοκιμάστε ξανά σε λίγο.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Απέτυχε ο απομακρυσμένος υπότιτλος $action.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'όλα τα ληφθέντα επεισόδια για το \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'όλα τα ληφθέντα επεισόδια αυτής της σεζόν';

  @override
  String get stillWatching => 'Ακόμα παρακολουθείτε;';

  @override
  String get unableToLoadTrailerStream =>
      'Δεν είναι δυνατή η φόρτωση της ροής τρέιλερ.';

  @override
  String get trailerTimedOut =>
      'Το χρονικό όριο του τρέιλερ έληξε κατά τη φόρτωση.';

  @override
  String get playbackFailedForTrailer =>
      'Η αναπαραγωγή απέτυχε για αυτό το τρέιλερ.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Η μετάδοση δεν είναι διαθέσιμη κατά την αναπαραγωγή εκτός σύνδεσης.';

  @override
  String castActionFailed(String label, String error) {
    return 'Η ενέργεια $label απέτυχε: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Αποτυχία ορισμού έντασης μετάδοσης: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Στοιχεία ελέγχου';
  }

  @override
  String get deviceVolume => 'Ένταση συσκευής';

  @override
  String get unavailable => 'Δυσεύρετος';

  @override
  String get syncPosition => 'Θέση συγχρονισμού';

  @override
  String stopCast(String label) {
    return 'Διακοπή $label';
  }

  @override
  String get queueIsEmpty => 'Η ουρά είναι άδεια';

  @override
  String trackNumber(int number) {
    return 'Παρακολούθηση $number';
  }

  @override
  String get remotePlayback => 'Απομακρυσμένη αναπαραγωγή';

  @override
  String get castingToGoogleCast => 'Μετάδοση στο Google Cast';

  @override
  String get castingViaAirPlay => 'Μετάδοση μέσω AirPlay';

  @override
  String get castingViaDlna => 'Μετάδοση μέσω DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds δευτερόλεπτα';
  }

  @override
  String get longPressToUnlock => 'Πατήστε παρατεταμένα για ξεκλείδωμα';

  @override
  String get off => 'Ανενεργό';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Αυτο';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Παράκαμψη ρυθμού bit';

  @override
  String get audioDelay => 'Καθυστέρηση ήχου';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Καθυστέρηση υπότιτλων';

  @override
  String get reset => 'Επαναφορά';

  @override
  String get playbackInformation => 'Πληροφορίες αναπαραγωγής';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Αναπαραγωγή';

  @override
  String get playMethod => 'Μέθοδος παιχνιδιού';

  @override
  String get directPlay => 'Απευθείας αναπαραγωγή';

  @override
  String get transcoding => 'Διακωδικοποίηση';

  @override
  String get transcodeReasons => 'Λόγοι διακωδικοποίησης';

  @override
  String get player => 'Πρόγραμμα αναπαραγωγής';

  @override
  String get container => 'Δοχείο';

  @override
  String get bitrate => 'Ρυθμός bit';

  @override
  String get video => 'Βίντεο';

  @override
  String get resolution => 'Ψήφισμα';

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
  String get codec => 'Κωδικοποιητής';

  @override
  String get videoBitrate => 'Ρυθμός bit βίντεο';

  @override
  String get track => 'Κομμάτι';

  @override
  String get channels => 'Κανάλια';

  @override
  String get audioBitrate => 'Ρυθμός bit ήχου';

  @override
  String get sampleRate => 'Ποσοστό δείγματος';

  @override
  String get format => 'Σχήμα και διάταξις βιβλίου';

  @override
  String get type => 'Τύπος';

  @override
  String get external => 'Εξωτερικός';

  @override
  String get embedded => 'Ενσωματωμένο';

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
    return 'Σφάλμα συνεδρίας $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Η φόρτωση των λεπτομερειών του βιβλίου απέτυχε: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Η απόδοση EPUB εντός εφαρμογής δεν είναι ακόμη διαθέσιμη σε αυτήν την πλατφόρμα.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Αυτή η μορφή (.$extension) δεν μπορεί ακόμη να αποδοθεί εντός εφαρμογής.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Η απόδοση ενσωματωμένου εγγράφου δεν είναι διαθέσιμη σε αυτήν την πλατφόρμα.';

  @override
  String get couldNotOpenExternalViewer =>
      'Δεν ήταν δυνατό το άνοιγμα της εξωτερικής προβολής.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Απέτυχε το άνοιγμα του προγράμματος ανάγνωσης εντός εφαρμογής: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Ο σελιδοδείκτης έχει ήδη αποθηκευτεί στο $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Προστέθηκε σελιδοδείκτης: $label';
  }

  @override
  String get noBookmarksYet =>
      'Δεν υπάρχουν ακόμα σελιδοδείκτες.\nΠατήστε το εικονίδιο σελιδοδείκτη ενώ διαβάζετε για να αποθηκεύσετε τη θέση σας.';

  @override
  String get noTableOfContentsAvailable =>
      'Δεν υπάρχει διαθέσιμος πίνακας περιεχομένων';

  @override
  String pageLabel(int number) {
    return 'Σελίδα $number';
  }

  @override
  String get position => 'Θέση';

  @override
  String get bookReader => 'Αναγνώστης Βιβλίων';

  @override
  String formatExtension(String extension) {
    return 'Μορφή: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% διαβάστηκε';
  }

  @override
  String get updating => 'Ενημέρωση...';

  @override
  String get markUnread => 'Επισήμανση ως μη αναγνωσμένο';

  @override
  String get markAsRead => 'Επισήμανση ως αναγνωσμένο';

  @override
  String get reloadReader => 'Επαναφόρτωση προγράμματος ανάγνωσης';

  @override
  String get noPagesFound => 'Δεν βρέθηκαν σελίδες.';

  @override
  String get failedToDecodePageImage =>
      'Απέτυχε η αποκωδικοποίηση της εικόνας της σελίδας.';

  @override
  String resetZoom(String zoom) {
    return 'Επαναφορά ζουμ (${zoom}x)';
  }

  @override
  String get singlePage => 'Ενιαία Σελίδα';

  @override
  String get twoPageSpread => 'Διάδοση σε δύο σελίδες';

  @override
  String get addBookmark => 'Προσθήκη σελιδοδείκτη';

  @override
  String get bookmarksEllipsis => 'Σελιδοδείκτες...';

  @override
  String get markedAsRead => 'Επισημάνθηκε ως αναγνωσμένο';

  @override
  String get markedAsUnread => 'Επισημάνθηκε ως μη αναγνωσμένο';

  @override
  String failedToUpdateReadState(String error) {
    return 'Απέτυχε η ενημέρωση της κατάστασης ανάγνωσης: $error';
  }

  @override
  String get themeSystem => 'Θέμα: Σύστημα';

  @override
  String get themeLight => 'Θέμα: Φως';

  @override
  String get themeDark => 'Θέμα: Σκοτεινό';

  @override
  String get themeSepia => 'Θέμα: Σέπια';

  @override
  String get invertColorsFixedLayout => 'Αντιστροφή χρωμάτων (σταθερή διάταξη)';

  @override
  String get invertColorsPdf => 'Αντιστροφή χρωμάτων (PDF)';

  @override
  String get preparingInAppReader =>
      'Προετοιμασία προγράμματος ανάγνωσης εντός εφαρμογής...';

  @override
  String get pdfDataNotAvailable => 'Τα δεδομένα PDF δεν είναι διαθέσιμα.';

  @override
  String get readerFallbackModeActive =>
      'Ενεργή εναλλακτική λειτουργία αναγνώστη';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Αυτή η πλατφόρμα δεν μπορεί να φιλοξενήσει τη μηχανή ενσωματωμένων εγγράφων για αρχεία $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Χρησιμοποιήστε το Reload Reader μετά τη μετάβαση σε έναν υποστηριζόμενο στόχο πλατφόρμας (Android, iOS, macOS).';

  @override
  String get openExternally => 'Άνοιγμα Εξωτερικά';

  @override
  String get noEpubChaptersFound => 'Δεν βρέθηκαν κεφάλαια EPUB.';

  @override
  String get readerNotReady => 'Ο αναγνώστης δεν είναι έτοιμος.';

  @override
  String get seriesRecordings => 'Ηχογραφήσεις σειράς';

  @override
  String get now => 'Τώρα';

  @override
  String get sports => 'Αθλητισμός';

  @override
  String get news => 'Νέα';

  @override
  String get kids => 'Μικρόκοσμος';

  @override
  String get premiere => 'Πρεμιέρα';

  @override
  String get guideTimeline => 'Οδηγός Χρονοδιάγραμμα';

  @override
  String failedToLoadGuide(String error) {
    return 'Η φόρτωση του οδηγού απέτυχε: $error';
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
  String get noChannelsFound => 'Δεν βρέθηκαν κανάλια';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'ΖΩ';

  @override
  String guideNextProgram(String time, String title) {
    return 'Επόμενο: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'Απομένουν $minutesλ';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'Απομένουν $hoursω';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'Απομένουν $hoursω $minutesλ';
  }

  @override
  String get movie => 'Ταινία';

  @override
  String get removedFromFavoriteChannels =>
      'Καταργήθηκε από τα αγαπημένα κανάλια';

  @override
  String get addedToFavoriteChannels => 'Προστέθηκε στα αγαπημένα κανάλια';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Η ενημέρωση του αγαπημένου καναλιού απέτυχε';

  @override
  String get unfavoriteChannel => 'Μη αγαπημένο κανάλι';

  @override
  String get favoriteChannel => 'Αγαπημένο κανάλι';

  @override
  String get record => 'Εγγραφή';

  @override
  String get cancelRecordingAction => 'Ακύρωση εγγραφής';

  @override
  String get programSetToRecord => 'Το πρόγραμμα έχει ρυθμιστεί για εγγραφή';

  @override
  String get recordingCancelled => 'Η εγγραφή ακυρώθηκε';

  @override
  String get unableToCreateRecording =>
      'Δεν είναι δυνατή η δημιουργία εγγραφής';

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
  String get watch => 'Παρακολούθηση';

  @override
  String get close => 'Κλείσιμο';

  @override
  String failedToPlayChannel(String name) {
    return 'Αποτυχία αναπαραγωγής $name';
  }

  @override
  String get failedToLoadRecordings => 'Αποτυχία φόρτωσης εγγραφών';

  @override
  String get scheduledInNext24Hours => 'Προγραμματισμένο στις επόμενες 24 ώρες';

  @override
  String get recentRecordings => 'Πρόσφατες ηχογραφήσεις';

  @override
  String get tvSeries => 'Τηλεοπτική σειρά';

  @override
  String get failedToLoadSchedule => 'Η φόρτωση του προγράμματος απέτυχε';

  @override
  String get noScheduledRecordings => 'Δεν υπάρχουν προγραμματισμένες εγγραφές';

  @override
  String get cancelRecording => 'Ακύρωση εγγραφής;';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Να ακυρωθεί η προγραμματισμένη εγγραφή του \"$name\";';
  }

  @override
  String get no => 'Όχι';

  @override
  String get yesCancel => 'Ναι, Ακύρωση';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Η ακύρωση της εγγραφής απέτυχε';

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
      'Αποτυχία φόρτωσης εγγραφών σειράς';

  @override
  String get noSeriesRecordings => 'Δεν υπάρχουν εγγραφές σειράς';

  @override
  String get cancelSeriesRecording => 'Ακύρωση εγγραφής σειράς';

  @override
  String get cancelSeriesRecordingQuestion => 'Ακύρωση εγγραφής σειράς;';

  @override
  String stopRecordingName(String name) {
    return 'Διακοπή εγγραφής \"$name\";';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Η ακύρωση της εγγραφής σειράς απέτυχε';

  @override
  String get searchThisLibrary => 'Αναζήτηση αυτής της βιβλιοθήκης...';

  @override
  String get searchEllipsis => 'Ερευνα...';

  @override
  String noResultsForQuery(String query) {
    return 'Δεν υπάρχουν αποτελέσματα για \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Η αναζήτηση απέτυχε: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Τύπος λογαριασμού «Ανακαλύπτω»';

  @override
  String get jellyfinAccount => 'Λογαριασμός διακομιστή';

  @override
  String get localAccount => 'Τοπικός';

  @override
  String get savedMedia => 'Αποθηκευμένα μέσα';

  @override
  String get tvShows => 'Τηλεοπτικές εκπομπές';

  @override
  String get music => 'Μουσική';

  @override
  String get musicAlbums => 'Μουσικά άλμπουμ';

  @override
  String get noMediaInFilter => 'Δεν υπάρχουν μέσα σε αυτό το φίλτρο';

  @override
  String get noDownloadedMediaYet => 'Δεν έχουν ληφθεί ακόμη πολυμέσα';

  @override
  String get browseLibrary => 'Περιήγηση στη βιβλιοθήκη';

  @override
  String get deleteDownload => 'Διαγραφή λήψης';

  @override
  String removeItemAndFiles(String name) {
    return 'Κατάργηση του \"$name\" και των αρχείων του;';
  }

  @override
  String tracksCount(int count) {
    return '$count κομμάτια';
  }

  @override
  String get album => 'Αλμπουμ';

  @override
  String get playAlbum => 'Αναπαραγωγή άλμπουμ';

  @override
  String failedToLoadAlbum(String error) {
    return 'Η φόρτωση του άλμπουμ απέτυχε: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Δεν βρέθηκαν ληφθέντα κομμάτια για $name.';
  }

  @override
  String get season => 'Κύκλος';

  @override
  String get errorLoadingEpisodes => 'Σφάλμα κατά τη φόρτωση επεισοδίων';

  @override
  String get noDownloadedEpisodes => 'Δεν υπάρχουν ληφθέντα επεισόδια';

  @override
  String get deleteEpisode => 'Διαγραφή επεισοδίου';

  @override
  String removeName(String name) {
    return 'Κατάργηση του \"$name\";';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes ελάχ';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'Σ$season Ε$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Επεισόδιο $number';
  }

  @override
  String get seriesNotFound => 'Η σειρά δεν βρέθηκε';

  @override
  String get errorLoadingSeries => 'Σφάλμα κατά τη φόρτωση της σειράς';

  @override
  String get downloadedEpisodes => 'Λήψη επεισοδίων';

  @override
  String seasonNumber(int number) {
    return 'Σεζόν $number';
  }

  @override
  String seasonChip(int number) {
    return 'Σ$number';
  }

  @override
  String get specials => 'Ειδικά';

  @override
  String get deleteSeason => 'Διαγραφή σεζόν';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Διαγραφή όλων των ληφθέντων επεισοδίων στο $season;';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count επεισόδια',
      one: '1 επεισόδιο',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Διαχείριση αποθήκευσης';

  @override
  String get storageBreakdown => 'Ανάλυση αποθήκευσης';

  @override
  String get downloadedItems => 'Λήψη αντικειμένων';

  @override
  String get deleteAllDownloads => 'Διαγραφή όλων των λήψεων';

  @override
  String get deleteAllDownloadsWarning =>
      'Αυτό θα καταργήσει όλα τα ληφθέντα αρχεία πολυμέσων και δεν μπορεί να αναιρεθεί.';

  @override
  String get deleteAll => 'Διαγραφή όλων';

  @override
  String get deleteSelected => 'Διαγραφή επιλεγμένων';

  @override
  String deleteSelectedCount(int count) {
    return 'Διαγραφή $count ληφθέντων στοιχείων;';
  }

  @override
  String get musicAndAudiobooks => 'Μουσική και ηχητικά βιβλία';

  @override
  String get images => 'εικόνες';

  @override
  String get database => 'Βάση δεδομένων';

  @override
  String ofStorageLimit(String limit) {
    return 'του ορίου $limit';
  }

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get settingsSearchHint => 'Ρυθμίσεις αναζήτησης';

  @override
  String get authentication => 'Πιστοποίηση';

  @override
  String get autoLoginServerManagement =>
      'Αυτόματη σύνδεση, διαχείριση διακομιστή';

  @override
  String get pinCode => 'Κωδικός PIN';

  @override
  String get setUpPinCodeProtection => 'Ρύθμιση προστασίας κωδικού PIN';

  @override
  String get parentalControls => 'Γονικός έλεγχος';

  @override
  String get contentRatingRestrictions =>
      'Περιορισμοί αξιολόγησης περιεχομένου';

  @override
  String get bitRateResolutionBehavior => 'Ρυθμός bit, ανάλυση, συμπεριφορά';

  @override
  String get languageSizeAppearance => 'Γλώσσα, μέγεθος, εμφάνιση';

  @override
  String get qualityStorage => 'Ποιότητα, αποθήκευση';

  @override
  String get serverSyncAndPluginStatus =>
      'Συγχρονισμός διακομιστή και κατάσταση προσθήκης';

  @override
  String get mediaRequestIntegration => 'Ενσωμάτωση αιτημάτων πολυμέσων';

  @override
  String get switchServer => 'Εναλλαγή διακομιστή';

  @override
  String get signOut => 'Αποσύνδεση';

  @override
  String get versionLicenses => 'Έκδοση, άδειες';

  @override
  String get account => 'Λογαριασμός';

  @override
  String get signInAndSecurity => 'Είσοδος και ασφάλεια';

  @override
  String get administration => 'Διαχείριση';

  @override
  String get serverSettingsUsersLibraries =>
      'Ρυθμίσεις διακομιστή, χρήστες, βιβλιοθήκες';

  @override
  String get customization => 'Προσαρμογή';

  @override
  String get themeAndLayout => 'Θέμα και διάταξη';

  @override
  String get videoAndSubtitles => 'Βίντεο και υπότιτλοι';

  @override
  String get integrations => 'Ενσωματώσεις';

  @override
  String get pluginAndRequests => 'Πρόσθετο και αιτήματα';

  @override
  String get customizeAccountPlaybackInterface =>
      'Προσαρμόστε τη συμπεριφορά λογαριασμού, αναπαραγωγής και διεπαφής';

  @override
  String optionsCount(int count) {
    return 'Επιλογές $count';
  }

  @override
  String get themeAndAppearance => 'Θέμα & Εμφάνιση';

  @override
  String get focusBorderColor => 'Εστίαση χρώματος περιγράμματος';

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
  String get watchedIndicators => 'Παρακολούθησαν δείκτες';

  @override
  String get always => 'Πάντοτε';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Απόκρυψη Unwatched';

  @override
  String get episodesOnly => 'Μόνο επεισόδια';

  @override
  String get never => 'Ποτέ';

  @override
  String get focusExpansionAnimation => 'Κινούμενη εικόνα επέκτασης εστίασης';

  @override
  String get desktopUiScale => 'Κλίμακα διεπαφής επιφάνειας εργασίας';

  @override
  String get scaleFocusedCards =>
      'Κλίμακα εστιασμένες ή τοποθετημένες κάρτες και πλακίδια';

  @override
  String get backgroundBackdrops => 'Φόντο φόντο';

  @override
  String get showBackdropImages =>
      'Εμφάνιση εικόνων φόντου πίσω από το περιεχόμενο';

  @override
  String get seriesThumbnails => 'Μικρογραφίες σειράς';

  @override
  String get seriesThumbnailsDescription =>
      'Για τις τηλεοπτικές σειρές, χρησιμοποιήστε το κύριο εικαστικό της σειράς αντί για τη μικρογραφία του επεισοδίου.';

  @override
  String get homeRowInfoOverlay =>
      'Επικάλυψη πληροφοριών σειράς αρχικής σελίδας';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Εμφάνιση τίτλου και μεταδεδομένων κατά την περιήγηση σε αρχικές σειρές';

  @override
  String get clockDisplay => 'Οθόνη ρολογιού';

  @override
  String get inMenus => 'Στα Μενού';

  @override
  String get inVideo => 'Σε βίντεο';

  @override
  String get seasonalEffects => 'Εποχιακά Εφέ';

  @override
  String get seasonalEffectsDescription =>
      'Οπτικά εφέ και εποχιακές διακοσμήσεις';

  @override
  String get snow => 'Χιόνι';

  @override
  String get fireworks => 'Πυροτεχνήματα';

  @override
  String get confetti => 'Κομφετί';

  @override
  String get fallingLeaves => 'Πτώση Φύλλων';

  @override
  String get themeMusic => 'Θεματική Μουσική';

  @override
  String get playThemeMusicOnDetailPages =>
      'Αναπαραγωγή θεματικής μουσικής σε σελίδες λεπτομερειών';

  @override
  String get themeMusicVolume => 'Τόμος μουσικής θέματος';

  @override
  String get themeMusicSettingsSubtitle =>
      'Σελίδες λεπτομερειών, σειρές αρχικής και ένταση';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Θεματική μουσική στις αρχικές σειρές';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Αναπαραγωγή κατά την περιήγηση στην αρχική οθόνη';

  @override
  String get loopThemeMusic => 'Επανάληψη μουσικής θέματος';

  @override
  String get loopThemeMusicSubtitle =>
      'Επανάληψη του κομματιού αντί για μία μόνο αναπαραγωγή';

  @override
  String get detailsBackgroundBlur => 'Λεπτομέρειες Θάμπωμα φόντου';

  @override
  String get detailsBackgroundOpacity => 'Διαφάνεια Φόντου Λεπτομερειών';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Θάμπωμα φόντου περιήγησης';

  @override
  String get maxStreamingBitrate => 'Μέγιστος ρυθμός μετάδοσης bit ροής';

  @override
  String get maxResolution => 'Μέγιστη Ανάλυση';

  @override
  String get playerZoomMode =>
      'Λειτουργία Μεγέθυνσης Προγράμματος Αναπαραγωγής';

  @override
  String get settingsScrollWheelAction => 'Ροδέλα ποντικιού';

  @override
  String get settingsScrollWheelActionDescription =>
      'Επιλέξτε τι κάνει η κύλιση της ροδέλας του ποντικιού πάνω από το βίντεο κατά την αναπαραγωγή.';

  @override
  String get scrollWheelActionOff => 'Ανενεργό';

  @override
  String get scrollWheelActionSeek => 'Μετακίνηση (εμπρός / πίσω)';

  @override
  String get scrollWheelActionVolume => 'Ένταση';

  @override
  String get playerTooltipVolume => 'Ένταση';

  @override
  String get fit => 'Κατάλληλος';

  @override
  String get autoCrop => 'Αυτόματη περικοπή';

  @override
  String get stretch => 'Τέντωμα';

  @override
  String get refreshRateSwitching => 'Εναλλαγή ρυθμού ανανέωσης';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Κλίμακα στην τηλεόραση';

  @override
  String get scaleOnDevice => 'Κλίμακα στη συσκευή';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Εμφάνιση μικρογραφιών προεπισκόπησης κατά την αναζήτηση';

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
  String get showDescriptionOnPause => 'Εμφάνιση Περιγραφής σε Παύση';

  @override
  String get dimVideoShowOverview =>
      'Χαμηλώστε το βίντεο και εμφανίστε κείμενο επισκόπησης κατά την παύση';

  @override
  String get osdLockButton => 'Κουμπί κλειδώματος OSD';

  @override
  String get osdLockButtonDescription =>
      'Εμφάνιση ενός κουμπιού κλειδώματος που εμποδίζει την είσοδο αφής μέχρι να πατηθεί παρατεταμένα';

  @override
  String get playerLockControls => 'Lock the controls';

  @override
  String get playerSwipeGestures => 'Volume and Brightness Swipes';

  @override
  String get playerSwipeGesturesDescription =>
      'Slide up or down on the player to change brightness on the left and volume on the right';

  @override
  String get osdButtons => 'Κουμπιά Αναπαραγωγής';

  @override
  String get osdButtonsDescription =>
      'Επιλέξτε ποια κουμπιά θα εμφανίζει το πρόγραμμα αναπαραγωγής';

  @override
  String get osdButtonsSectionDescription =>
      'Τα στοιχεία ελέγχου αναπαραγωγής εμφανίζονται πάντα. Όλα τα υπόλοιπα εξαρτώνται από εσάς, και κάθε τύπος συσκευής διατηρεί τη δική του λίστα.';

  @override
  String get detailButtons => 'Κουμπιά Λειτουργιών';

  @override
  String get detailButtonsDescription =>
      'Επιλέξτε ποια κουμπιά θα εμφανίζονται στην οθόνη λεπτομερειών';

  @override
  String get detailButtonsSectionDescription =>
      'Η αναπαραγωγή είναι πάντα στην πρώτη θέση και τα κλειδωμένα κουμπιά εμφανίζονται πάντα. Όλα τα υπόλοιπα εξαρτώνται από εσάς, και κάθε τύπος συσκευής διατηρεί τη δική της λίστα.';

  @override
  String get moveUp => 'Μετακίνηση προς τα πάνω';

  @override
  String get moveDown => 'Μετακίνηση προς τα κάτω';

  @override
  String get buttonOrderHint =>
      'Χρησιμοποιήστε τα βέλη για να αλλάξετε τη σειρά. Στο τηλεχειριστήριο, τα βέλη αριστερά και δεξιά μετακινούν το επιλεγμένο κουμπί. Αν απενεργοποιήσετε ένα κουμπί, αυτό μετακινείται κάτω από τα υπόλοιπα.';

  @override
  String get orientationLock => 'Κλείδωμα Προσανατολισμού';

  @override
  String get fullscreen => 'Πλήρης Οθόνη';

  @override
  String get audioBehavior => 'Συμπεριφορά ήχου';

  @override
  String get directStream => 'Απευθείας ροή';

  @override
  String get downmixToStereo => 'Downmix σε Stereo';

  @override
  String get defaultAudioLanguage => 'Προεπιλεγμένη γλώσσα ήχου';

  @override
  String get fallbackAudioLanguage => 'Εφεδρική γλώσσα ήχου';

  @override
  String get preferDefaultAudioTrack =>
      'Προτίμηση προεπιλεγμένου κομματιού ήχου';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Προτίμηση του πρωτότυπου κομματιού ήχου έναντι της μεταγλώττισης.';

  @override
  String get preferAudioDescription =>
      'Προτίμηση κομματιών ακουστικής περιγραφής';

  @override
  String get preferAudioDescriptionDescription =>
      'Προτίμηση των κομματιών ακουστικής περιγραφής έναντι των κανονικών κομματιών.';

  @override
  String get transcodingAudio => 'Διακωδικοποίηση (ήχος)';

  @override
  String get directStreamRemux => 'Απευθείας ροή (επανασυσκευασία)';

  @override
  String get transcodingBitrateOrResolution =>
      'Διακωδικοποίηση (ρυθμός bit ή ανάλυση)';

  @override
  String get transcodingVideoAndAudio => 'Διακωδικοποίηση (βίντεο και ήχος)';

  @override
  String get transcodingVideo => 'Διακωδικοποίηση (βίντεο)';

  @override
  String get autoServerDefault => 'Αυτόματο (Προεπιλογή διακομιστή)';

  @override
  String get english => 'αγγλικός';

  @override
  String get spanish => 'ισπανικά';

  @override
  String get french => 'Γάλλος';

  @override
  String get german => 'Γερμανός';

  @override
  String get italian => 'ιταλικά';

  @override
  String get portuguese => 'Πορτογάλος';

  @override
  String get japanese => 'Ιαπωνικά';

  @override
  String get korean => 'κορεάτης';

  @override
  String get chinese => 'κινέζικα';

  @override
  String get russian => 'ρωσικός';

  @override
  String get arabic => 'αραβικός';

  @override
  String get hindi => 'Χίντι';

  @override
  String get dutch => 'Ολλανδός';

  @override
  String get swedish => 'σουηδικά';

  @override
  String get norwegian => 'Νορβηγός';

  @override
  String get danish => 'δανικός';

  @override
  String get finnish => 'φινλανδικός';

  @override
  String get polish => 'Στίλβωση';

  @override
  String get ac3Passthrough => 'Διέλευση AC3';

  @override
  String get dtsPassthrough => 'Διέλευση DTS';

  @override
  String get trueHdSupport => 'Υποστήριξη TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Ήχος bitstream DTS μόνο σε AVR. απαιτεί υποστήριξη δέκτη και κομμάτι πηγής DTS';

  @override
  String get settingsAudioFallbackCodec => 'Εναλλακτικός κωδικοποιητής ήχου';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Επιλέξτε τη μορφή προορισμού για τη διακωδικοποίηση πολυκάναλου ήχου όταν η ροή προέλευσης δεν μπορεί να αναπαραχθεί απευθείας ή να περάσει με διέλευση.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Αυτόματος εντοπισμός\n(Συνιστάται)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Προεπιλογή)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Μόνο στερεοφωνικό)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Αποδοτικό)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Χωρίς απώλειες)';

  @override
  String get settingsMaxAudioChannels => 'Μέγιστα κανάλια ήχου';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Ρυθμίστε τον μέγιστο αριθμό καναλιών της ηχητικής σας εγκατάστασης. Ο ήχος με περισσότερα κανάλια θα υποστεί μείξη ή μετατροπή ώστε να χωράει.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Αυτόματος εντοπισμός\n(Προεπιλογή υλικού)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Μονοφωνικό';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Στερεοφωνικό';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Περιβάλλων ήχος';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Τετραφωνικό';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Περιβάλλων ήχος';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Περιβάλλων ήχος';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Περιβάλλων ήχος';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Περιβάλλων ήχος';

  @override
  String get settingsAudioPassthroughAdvanced =>
      'Passthrough (Για προχωρημένους)';

  @override
  String get settingsAudioCodecPassthrough => 'Διέλευση κωδικοποιητή';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Ενεργοποίηση μόνο μορφών που υποστηρίζει ο νεροχύτης AVR ή HDMI.';

  @override
  String get settingsAudioEac3Passthrough => 'Διέλευση EAC3';

  @override
  String get settingsAudioDtsCorePassthrough => 'Διέλευση DTS Core';

  @override
  String get settingsAudioDtsHdPassthrough => 'Διέλευση DTS-HD MA';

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
  String get settingsAudioTrueHdPassthrough => 'Διέλευση TrueHD';

  @override
  String get settingsDetectedAudioCapabilities =>
      'Εντοπισμένες δυνατότητες ήχου';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Δεν διατίθεται ακόμη στιγμιότυπο δυνατότητας χρόνου εκτέλεσης.';

  @override
  String get settingsAudioRouteLabel => 'Διαδρομή';

  @override
  String get settingsAudioDecodeLabel => 'Αποκρυπτογραφώ';

  @override
  String get settingsAudioPassthroughLabel => 'Διέλευση';

  @override
  String get settingsAudioHdRoute => 'Διαδρομή ήχου HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Ομιλητής';

  @override
  String get settingsAudioRouteHeadphones => 'Ακουστικά';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count καν. PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Διαγνωστικά';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Επίπεδο βίντεο';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Εύρος βίντεο';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Κωδικοποιητής υποτίτλων';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Επιτρεπόμενοι κωδικοποιητές ήχου';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Κωδικοποιητές ήχου HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Κωδικοποιητές ήχου HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'διέλευση audio-spdif';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Ενεργή διαδρομή ήχου';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Υποστήριξη ήχου διαδρομής HD';

  @override
  String get nightMode => 'Νυχτερινή λειτουργία';

  @override
  String get compressDynamicRange => 'Συμπίεση δυναμικού εύρους';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Για προχωρημένους mpv';

  @override
  String get enableCustomMpvConf => 'Ενεργοποίηση Προσαρμοσμένης mpv.conf';

  @override
  String get applyMpvConfBeforePlayback =>
      'Εφαρμόστε ένα mpv.conf που καθορίζεται από το χρήστη πριν από την έναρξη της αναπαραγωγής';

  @override
  String get unsafeAdvancedMpvOptions => 'Μη ασφαλείς σύνθετες επιλογές mpv';

  @override
  String get unsafeMpvOptionsDescription =>
      'Επιτρέψτε ένα ευρύτερο σύνολο επιλογών mpv. Μπορεί να διακόψει τη συμπεριφορά αναπαραγωγής.';

  @override
  String get hardwareDecoding => 'Αποκωδικοποίηση υλικού';

  @override
  String get hardwareDecodingSubtitle =>
      'Μπορεί να βελτιώσει την απόδοση, αλλά μπορεί να προκαλέσει προβλήματα αναπαραγωγής σε ορισμένες συσκευές.';

  @override
  String get nextUpAndQueuing => 'Επόμενο Up & ουρά';

  @override
  String get nextUpDisplay => 'Επόμενη Επόμενη Εμφάνιση';

  @override
  String get extended => 'Εκτεταμένη';

  @override
  String get minimal => 'Ελάχιστος';

  @override
  String get nextUpTimeout => 'Χρονικό όριο επόμενου χρόνου';

  @override
  String secondsValue(int value) {
    return '$valueδ';
  }

  @override
  String get mediaQueuing => 'Ουρά πολυμέσων';

  @override
  String get autoQueueNextEpisodes => 'Αυτόματη ουρά επόμενων επεισοδίων';

  @override
  String get stillWatchingPrompt => 'Εξακολουθεί να παρακολουθεί την προτροπή';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Μετά από $episodes επεισόδια / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Βιογραφικό & Παράλειψη';

  @override
  String get resumeRewind => 'Επαναφορά κατά τη συνέχιση';

  @override
  String get unpauseRewind => 'Κατάργηση παύσης επαναφοράς';

  @override
  String get fiveSeconds => '5 δευτερόλεπτα';

  @override
  String get tenSeconds => '10 δευτερόλεπτα';

  @override
  String get fifteenSeconds => '15 δευτερόλεπτα';

  @override
  String get thirtySeconds => '30 δευτερόλεπτα';

  @override
  String get skipBackLength => 'Παράλειψη πίσω μήκους';

  @override
  String get skipForwardLength => 'Παράλειψη μήκους προς τα εμπρός';

  @override
  String get customMpvConfPath => 'Προσαρμοσμένη διαδρομή mpv.conf';

  @override
  String get notSetMpvConf =>
      'Δεν έχει οριστεί. Το Moon TV θα δοκιμάσει ένα προεπιλεγμένο mpv.conf στους φακέλους εφαρμογής/δεδομένων.';

  @override
  String get selectMpvConf => 'Επιλέξτε mpv.conf';

  @override
  String get pathToMpvConf => '/διαδρομή/προς/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Οι ρυθμίσεις στυλ (μέγεθος, χρώμα, μετατόπιση) ισχύουν για υπότιτλους που βασίζονται σε κείμενο (SRT, VTT, TTML). Οι υπότιτλοι ASS/SSA χρησιμοποιούν το δικό τους ενσωματωμένο στυλ, εκτός εάν είναι απενεργοποιημένο το \"ASS/SSA Direct Play\". Οι υπότιτλοι Bitmap (PGS, DVB, VobSub) δεν μπορούν να επανασχεδιαστούν.';

  @override
  String get defaultSubtitleLanguage => 'Προεπιλεγμένη γλώσσα υπότιτλων';

  @override
  String get defaultToNoSubtitles => 'Προεπιλογή σε Χωρίς υπότιτλους';

  @override
  String get turnOffSubtitlesByDefault =>
      'Απενεργοποιήστε τους υπότιτλους από προεπιλογή';

  @override
  String get subtitleSize => 'Μέγεθος υπότιτλων';

  @override
  String get textFillColor => 'Χρώμα πλήρωσης κειμένου';

  @override
  String get backgroundColor => 'Χρώμα φόντου';

  @override
  String get textStrokeColor => 'Χρώμα περιγράμματος κειμένου';

  @override
  String get subtitleCustomization => 'Προσαρμογή υπότιτλων';

  @override
  String get subtitleCustomizationDescription =>
      'Προσαρμόστε την εμφάνιση των υπότιτλων';

  @override
  String get subtitleMode => 'Λειτουργία υπότιτλων';

  @override
  String get subtitleModeFlagged => 'Με σήμανση';

  @override
  String get subtitleModeAlways => 'Πάντα';

  @override
  String get subtitleModeForeign => 'Ξενόγλωσσα';

  @override
  String get subtitleModeForced => 'Εξαναγκασμένα';

  @override
  String get subtitleModeFlaggedDescription =>
      'Αναπαράγει τα κομμάτια που έχουν σήμανση «default» ή «forced» στα μεταδεδομένα του αρχείου πολυμέσων.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Φορτώνει και εμφανίζει αυτόματα τους υπότιτλους κάθε φορά που ξεκινά ένα βίντεο.';

  @override
  String get subtitleModeForeignDescription =>
      'Ενεργοποιεί αυτόματα τους υπότιτλους αν το προεπιλεγμένο κομμάτι ήχου είναι σε ξένη γλώσσα.';

  @override
  String get subtitleModeForcedDescription =>
      'Φορτώνει μόνο τους υπότιτλους που φέρουν ρητή σήμανση με την ένδειξη μεταδεδομένων «forced».';

  @override
  String get subtitleModeNoneDescription =>
      'Απενεργοποιεί εντελώς την αυτόματη φόρτωση υπότιτλων.';

  @override
  String get fallbackSubtitleLanguage => 'Εφεδρική γλώσσα υπότιτλων';

  @override
  String get subtitleStream => 'Ροή υπότιτλων';

  @override
  String get subtitlePreviewText =>
      'Η γρήγορη καφετιά αλεπού πηδά πάνω από το τεμπέλικο σκυλί';

  @override
  String get verticalOffset => 'Κάθετη μετατόπιση';

  @override
  String get pgsDirectPlay => 'Απευθείας αναπαραγωγή PGS';

  @override
  String get directPlayPgsSubtitles => 'Άμεση αναπαραγωγή υπότιτλων PGS';

  @override
  String get assSsaDirectPlay => 'Απευθείας αναπαραγωγή ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Απευθείας αναπαραγωγή υπότιτλων ASS/SSA';

  @override
  String get white => 'Λευκό';

  @override
  String get black => 'Μαύρος';

  @override
  String get yellow => 'Κίτρινος';

  @override
  String get green => 'Πράσινος';

  @override
  String get cyan => 'κυανό';

  @override
  String get red => 'Κόκκινος';

  @override
  String get transparent => 'Διαφανής';

  @override
  String get semiTransparentBlack => 'Ημιδιάφανο Μαύρο';

  @override
  String get global => 'Καθολικός';

  @override
  String get desktop => 'Επιτραπέζιος υπολογιστής';

  @override
  String get mobile => 'Κινητός';

  @override
  String get tv => 'τηλεόραση';

  @override
  String loadedProfileSettings(String profile) {
    return 'Φορτώθηκαν οι ρυθμίσεις προφίλ $profile.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Η φόρτωση των ρυθμίσεων προφίλ $profile απέτυχε.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Συγχρονίστηκαν οι τοπικές ρυθμίσεις με το προφίλ $profile.';
  }

  @override
  String get customizationProfile => 'Προφίλ προσαρμογής';

  @override
  String get customizationProfileDescription =>
      'Επιλέξτε το προφίλ για φόρτωση, επεξεργασία και συγχρονισμό. Το καθολικό ισχύει παντού, εκτός εάν το προφίλ συσκευής το παρακάμψει. Η πράσινη κουκκίδα σηματοδοτεί το τρέχον προφίλ της συσκευής σας.';

  @override
  String get loadProfile => 'Φόρτωση προφίλ';

  @override
  String get syncing => 'Συγχρονισμός...';

  @override
  String get syncToProfile => 'Συγχρονισμός στο προφίλ';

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
  String get profileSyncHidden => 'Συγχρονισμός προφίλ κρυφός';

  @override
  String get enablePluginSyncDescription =>
      'Ενεργοποιήστε το Server Plugin Sync στις ρυθμίσεις Plugin για να εμφανίζονται τα στοιχεία ελέγχου προφίλ εδώ.';

  @override
  String get quality => 'Ποιότητα';

  @override
  String get defaultDownloadQuality => 'Προεπιλεγμένη ποιότητα λήψης';

  @override
  String get network => 'Δίκτυο';

  @override
  String get wifiOnlyDownloads => 'Λήψεις μόνο με WiFi';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Εμφάνιση λήψεων στον διακομιστή';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Επιτρέψτε στον διαχειριστή του διακομιστή να βλέπει τις διακωδικοποιημένες λήψεις σας στον πίνακα ελέγχου';

  @override
  String get onlyDownloadOnWifi => 'Λήψη μόνο όταν είναι συνδεδεμένο σε WiFi';

  @override
  String get storage => 'Αποθήκευση';

  @override
  String get storageUsed => 'Αποθήκευση που χρησιμοποιείται';

  @override
  String get manage => 'Διαχειρίζομαι';

  @override
  String get calculating => 'Υπολογιστικός...';

  @override
  String get downloadLocation => 'Λήψη τοποθεσίας';

  @override
  String get defaultLabel => 'Αθέτηση';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Αποθήκευση στο φάκελο Λήψεις';

  @override
  String get downloadsVisibleToOtherApps =>
      'Λήψεις/MoonTV, ορατές σε άλλες εφαρμογές';

  @override
  String get dangerZone => 'Επικίνδυνη Ζώνη';

  @override
  String get clearAllDownloads => 'Εκκαθάριση όλων των λήψεων';

  @override
  String get original => 'Πρωτότυπο';

  @override
  String get changeDownloadLocation => 'Αλλαγή τοποθεσίας λήψης';

  @override
  String get changeDownloadLocationDescription =>
      'Οι νέες λήψεις θα αποθηκευτούν στον επιλεγμένο φάκελο. Οι υπάρχουσες λήψεις θα παραμείνουν στην τρέχουσα θέση τους και η διαχείριση τους είναι δυνατή από τις ρυθμίσεις αποθήκευσης.';

  @override
  String get confirm => 'Επιβεβαιώνω';

  @override
  String get cannotWriteToFolder =>
      'Δεν είναι δυνατή η εγγραφή στον επιλεγμένο φάκελο. Επιλέξτε διαφορετική τοποθεσία ή παραχωρήστε δικαιώματα αποθήκευσης.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Αποθήκευση στο φάκελο \"Λήψεις\";';

  @override
  String get saveToDownloadsFolderDescription =>
      'Τα ληφθέντα πολυμέσα θα αποθηκευτούν στο Downloads/MoonTV στη συσκευή σας. Αυτά τα αρχεία θα είναι ορατά σε άλλες εφαρμογές, όπως η γκαλερί ή το πρόγραμμα αναπαραγωγής μουσικής.\n\nΟι υπάρχουσες λήψεις θα παραμείνουν στην τρέχουσα θέση τους.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Κωδικοποίηση: Ο εναπομένων χρόνος δεν είναι διαθέσιμος';

  @override
  String get enable => 'Καθιστώ ικανό';

  @override
  String get clearAllDownloadsWarning =>
      'Αυτό θα διαγράψει όλα τα ληφθέντα μέσα και δεν μπορεί να αναιρεθεί.';

  @override
  String get clearAll => 'Εκκαθάριση όλων';

  @override
  String get navigationStyle => 'Στυλ πλοήγησης';

  @override
  String get topBar => 'Επάνω γραμμή';

  @override
  String get leftSidebar => 'Αριστερή πλευρική γραμμή';

  @override
  String get showShuffleButton => 'Εμφάνιση κουμπιού τυχαίας αναπαραγωγής';

  @override
  String get showGenresButton => 'Κουμπί εμφάνισης ειδών';

  @override
  String get showFavoritesButton => 'Εμφάνιση κουμπιού αγαπημένων';

  @override
  String get showLibrariesInToolbar => 'Εμφάνιση βιβλιοθηκών στο Toolbar';

  @override
  String get navbarAlwaysExpanded => 'Πάντα αναπτυγμένες ετικέτες πλοήγησης';

  @override
  String get showSeerrButton => 'Εμφάνιση κουμπιού «Ανακαλύπτω»';

  @override
  String get navbarOpacity => 'Αδιαφάνεια γραμμής πλοήγησης';

  @override
  String get navbarColor => 'Χρώμα γραμμής πλοήγησης';

  @override
  String get gray => 'Γκρί';

  @override
  String get darkBlue => 'Σκούρο Μπλε';

  @override
  String get purple => 'Μωβ';

  @override
  String get teal => 'Βάσκας';

  @override
  String get navy => 'Ναυτικό';

  @override
  String get charcoal => 'Ξυλάνθρακας';

  @override
  String get brown => 'Καστανός';

  @override
  String get darkRed => 'Σκούρο κόκκινο';

  @override
  String get darkGreen => 'Σκούρο Πράσινο';

  @override
  String get slate => 'Σχιστόλιθος';

  @override
  String get indigo => 'Ινδικό';

  @override
  String get libraryDisplay => 'Εμφάνιση βιβλιοθήκης';

  @override
  String get posterSize => 'Μέγεθος αφίσας';

  @override
  String get extraLarge => 'Πολύ μεγάλο';

  @override
  String get imageType => 'Τύπος εικόνας';

  @override
  String get posterLabel => 'Αφίσα';

  @override
  String get thumbnailLabel => 'Μικρογραφία';

  @override
  String get bannerLabel => 'Σημαία';

  @override
  String get overridePerLibrarySettings =>
      'Παράκαμψη των ρυθμίσεων ανά βιβλιοθήκη';

  @override
  String get applyImageTypeToAllLibraries =>
      'Εφαρμογή τύπου εικόνας σε όλες τις βιβλιοθήκες';

  @override
  String get multiServerLibraries => 'Βιβλιοθήκες πολλών διακομιστών';

  @override
  String get showLibrariesFromAllServers =>
      'Εμφάνιση βιβλιοθηκών από όλους τους συνδεδεμένους διακομιστές';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Ενεργοποίηση Προβολή φακέλου';

  @override
  String get showFolderBrowsingOption => 'Εμφάνιση επιλογής περιήγησης φακέλου';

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
  String get groupItemsIntoCollections => 'Ομαδοποίηση στοιχείων σε συλλογές';

  @override
  String get hideCollectionAssociatedItems =>
      'Απόκρυψη των στοιχείων βιβλιοθήκης που ανήκουν σε συλλογή κατά την περιήγηση στις βιβλιοθήκες';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Ειδοποίηση ομαδοποίησης βιβλιοθήκης';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Για να χρησιμοποιήσετε αυτήν τη ρύθμιση, βεβαιωθείτε ότι οι ρυθμίσεις βιβλιοθήκης «Ομαδοποίηση ταινιών σε συλλογές» ή/και «Ομαδοποίηση σειρών σε συλλογές» είναι ενεργοποιημένες στις ρυθμίσεις Εμφάνισης της βιβλιοθήκης σας, στον διακομιστή.';

  @override
  String get libraryVisibility => 'Βιβλιοθήκη Ορατότητα';

  @override
  String get libraryVisibilityDescription =>
      'Εναλλαγή ορατότητας αρχικής σελίδας ανά βιβλιοθήκη. Επανεκκινήστε το Moon TV για να τεθούν σε ισχύ οι αλλαγές.';

  @override
  String get showInNavigation => 'Εμφάνιση στην πλοήγηση';

  @override
  String get showInLatestMedia =>
      'Εμφάνιση στα πρόσφατα προστεθέντα/κυκλοφορηθέντα μέσα';

  @override
  String get sourceLibraries => 'Βιβλιοθήκες Πηγών';

  @override
  String get unknown => 'Αγνωστος';

  @override
  String get sourceCollections => 'Συλλογές Πηγών';

  @override
  String get excludedGenres => 'Εξαιρούμενα είδη';

  @override
  String get selectAll => 'Επιλέξτε Όλα';

  @override
  String itemsSelected(int count) {
    return 'Επιλέχτηκε το $count';
  }

  @override
  String get mediaBar => 'Γραμμή πολυμέσων';

  @override
  String get mediaSources => 'Πηγές Πολυμέσων';

  @override
  String get behavior => 'Συμπεριφορά';

  @override
  String get seconds => 'δευτερόλεπτα';

  @override
  String get localPreviews => 'Τοπικές προεπισκοπήσεις';

  @override
  String get localPreviewsDescription =>
      'Διαμόρφωση προεπισκοπήσεων τρέιλερ, πολυμέσων και ήχου.';

  @override
  String get mediaBarMode => 'Στυλ μπαρ πολυμέσων';

  @override
  String get mediaBarModeDescription =>
      'Επιλέξτε ανάμεσα σε διάφορα στυλ γραμμής πολυμέσων ή απενεργοποιήστε τη γραμμή πολυμέσων';

  @override
  String get mediaBarModeMoonfin => 'Κλασικό';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Ανενεργό';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Ενεργοποιήστε τη γραμμή πολυμέσων';

  @override
  String get showFeaturedContentSlideshow =>
      'Εμφάνιση παρουσίασης επιλεγμένου περιεχομένου στο σπίτι';

  @override
  String get contentType => 'Τύπος περιεχομένου';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Ταινίες & τηλεοπτικές εκπομπές';

  @override
  String get moviesOnly => 'Μόνο ταινίες';

  @override
  String get tvShowsOnly => 'Μόνο τηλεοπτικές εκπομπές';

  @override
  String get itemCount => 'Πλήθος αντικειμένων';

  @override
  String get noneSelected => 'Καμία επιλεγμένη';

  @override
  String get noneExcluded => 'Δεν αποκλείεται κανένα';

  @override
  String get autoAdvance => 'Αυτόματη προώθηση';

  @override
  String get autoAdvanceSlides => 'Αυτόματη μετάβαση στην επόμενη διαφάνεια';

  @override
  String get autoAdvanceInterval => 'Διάστημα αυτόματης προώθησης';

  @override
  String get trailerPreview => 'Προεπισκόπηση τρέιλερ';

  @override
  String get autoPlayTrailers =>
      'Αυτόματη αναπαραγωγή τρέιλερ στη γραμμή πολυμέσων μετά από 3 δευτερόλεπτα';

  @override
  String get trailerAudio => 'Ήχος τρέιλερ';

  @override
  String get enableTrailerAudio =>
      'Ενεργοποίηση ήχου για τα τρέιλερ στη γραμμή πολυμέσων';

  @override
  String get trailerCaptions => 'Υπότιτλοι Τρέιλερ';

  @override
  String get trailerCaptionsDescription =>
      'Εμφάνιση υπότιτλων στα τρέιλερ του YouTube στη γραμμή πολυμέσων';

  @override
  String get episodePreview => 'Προεπισκόπηση επεισοδίου';

  @override
  String get mediaPreview => 'Προεπισκόπηση πολυμέσων';

  @override
  String get episodePreviewDescription =>
      'Αναπαραγωγή ενσωματωμένης προεπισκόπησης 30 δευτερολέπτων σε κάρτες στις οποίες έχει γίνει εστίαση, στις οποίες έχει τοποθετηθεί ο δείκτης του ποντικιού ή στις οποίες έχει γίνει παρατεταμένο άγγιγμα';

  @override
  String get mediaPreviewDescription =>
      'Αναπαραγωγή ενσωματωμένης προεπισκόπησης 30 δευτερολέπτων σε κάρτες στις οποίες έχει γίνει εστίαση, στις οποίες έχει τοποθετηθεί ο δείκτης του ποντικιού ή στις οποίες έχει γίνει παρατεταμένο άγγιγμα';

  @override
  String get previewAudio => 'Προεπισκόπηση ήχου';

  @override
  String get enablePreviewAudio =>
      'Ενεργοποίηση ήχου για προεπισκοπήσεις πολυμέσων';

  @override
  String get latestMedia => 'Πρόσφατα Προστεθέντα Πολυμέσα';

  @override
  String get recentlyReleased => 'Πρόσφατα κυκλοφόρησε';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Τα Μέσα μου';

  @override
  String get myMediaSmall => 'Τα πολυμέσα μου (μικρά)';

  @override
  String get continueWatching => 'Συνεχίστε την παρακολούθηση';

  @override
  String get resumeAudio => 'Συνέχιση ήχου';

  @override
  String get resumeBooks => 'Βιβλία βιογραφικών';

  @override
  String get activeRecordings => 'Ενεργές Ηχογραφήσεις';

  @override
  String get nextUp => 'Επόμενο';

  @override
  String get playlists => 'Λίστες αναπαραγωγής';

  @override
  String get liveTV => 'Ζωντανή τηλεόραση';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Αρχική Ενότητες';

  @override
  String get resetToDefaults => 'Επαναφορά στις προεπιλογές';

  @override
  String get homeRowPosterSize => 'Μέγεθος αφίσας αρχικής σειράς';

  @override
  String get perRowImageTypeSelection => 'Επιλογή τύπου εικόνας ανά σειρά';

  @override
  String get configureImageTypeForEachRow =>
      'Διαμορφώστε τον τύπο εικόνας για κάθε ενεργοποιημένη αρχική σειρά';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Συγχώνευση Continue Watching και Next Up';

  @override
  String get combineBothRows =>
      'Συνδυάστε και τις δύο σειρές σε ένα ενιαίο αρχικό τμήμα';

  @override
  String get nextUpMaxDays => 'Μέγιστος αριθμός ημερών στο Next Up';

  @override
  String get nextUpMaxDaysDescription =>
      'Πόσο καιρό παραμένει μια εκπομπή στο Next Up μετά την τελευταία φορά που την παρακολουθήσατε';

  @override
  String daysValue(int days) {
    return '$days ημέρες';
  }

  @override
  String get fullScreenRows => 'Αναπτυγμένες σειρές αρχικής';

  @override
  String get fullScreenRowsDescription =>
      'Περιορισμός των σειρών της αρχικής σε 1 σειρά ανά οθόνη';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Τύπος εικόνας ανά σειρά';

  @override
  String get perRowSettings => 'Ρυθμίσεις ανά σειρά';

  @override
  String get autoLogin => 'Αυτόματη σύνδεση';

  @override
  String get lastUser => 'Τελευταίος χρήστης';

  @override
  String get currentUser => 'Τρέχων χρήστης';

  @override
  String get alwaysAuthenticate => 'Πάντα έλεγχος ταυτότητας';

  @override
  String get requirePasswordWithToken =>
      'Απαιτείται κωδικός πρόσβασης ακόμη και με αποθηκευμένο διακριτικό';

  @override
  String get confirmExit => 'Επιβεβαιώστε την έξοδο';

  @override
  String get showConfirmationBeforeExiting =>
      'Εμφάνιση επιβεβαίωσης πριν από την έξοδο';

  @override
  String get blockContentWithRatings =>
      'Αποκλεισμός περιεχομένου με τις ακόλουθες αξιολογήσεις:';

  @override
  String get noContentRatingsFound =>
      'Δεν βρέθηκαν ακόμη αξιολογήσεις περιεχομένου σε αυτόν τον διακομιστή.';

  @override
  String get couldNotLoadServerRatings =>
      'Δεν ήταν δυνατή η φόρτωση των αξιολογήσεων διακομιστή. Εμφάνιση μόνο αποθηκευμένων αξιολογήσεων.';

  @override
  String get couldNotRefreshRatings =>
      'Δεν ήταν δυνατή η ανανέωση των αξιολογήσεων από τον διακομιστή. Εμφάνιση αποθηκευμένων αξιολογήσεων.';

  @override
  String get enablePinCode => 'Ενεργοποίηση κωδικού PIN';

  @override
  String get requirePinToAccess =>
      'Απαιτείται PIN για πρόσβαση στον λογαριασμό σας';

  @override
  String get changePin => 'Αλλαγή PIN';

  @override
  String get setNewPinCode => 'Ορίστε έναν νέο κωδικό PIN';

  @override
  String get removePin => 'Αφαίρεση PIN';

  @override
  String get removePinProtection => 'Αφαιρέστε την προστασία κωδικού PIN';

  @override
  String get screensaver => 'Προφύλαξη οθόνης';

  @override
  String get inAppScreensaver => 'Προφύλαξη οθόνης εντός εφαρμογής';

  @override
  String get enableBuiltInScreensaver =>
      'Ενεργοποιήστε την ενσωματωμένη προφύλαξη οθόνης';

  @override
  String get mode => 'Λειτουργία';

  @override
  String get libraryArt => 'Τέχνη βιβλιοθήκης';

  @override
  String get logo => 'Λογότυπο';

  @override
  String get clock => 'Ρολόι';

  @override
  String get timeout => 'Χρονικό όριο';

  @override
  String minutesShort(int minutes) {
    return '$minutes ελάχ';
  }

  @override
  String get dimmingLevel => 'Επίπεδο θαμπώματος';

  @override
  String get maxAgeRating => 'Μέγιστη βαθμολογία ηλικίας';

  @override
  String get any => 'Κάθε';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Απαιτείται ηλικιακή αξιολόγηση';

  @override
  String get onlyShowRatedContent =>
      'Εμφάνιση μόνο βαθμολογημένου περιεχομένου';

  @override
  String get showClock => 'Εμφάνιση ρολογιού';

  @override
  String get displayClockDuringScreensaver =>
      'Εμφάνιση ρολογιού κατά την προφύλαξη οθόνης';

  @override
  String get clockModeStatic => 'Στατικό';

  @override
  String get clockModeBouncing => 'Αναπηδώμενο';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Κριτικοί)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Κοινό)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Μετακριτικό';

  @override
  String get metacriticUser => 'Metacritic (Χρήστης)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Γραμματοκιβώτιο';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Βαθμολογία κοινότητας';

  @override
  String get ratings => 'Ακροαματικότητα';

  @override
  String get additionalRatings => 'Πρόσθετες αξιολογήσεις';

  @override
  String get showMdbListAndTmdbRatings =>
      'Εμφάνιση αξιολογήσεων MDBList και TMDB';

  @override
  String get ratingLabels => 'Ετικέτες αξιολόγησης';

  @override
  String get showLabelsNextToIcons =>
      'Εμφάνιση ετικετών δίπλα στα εικονίδια αξιολόγησης';

  @override
  String get ratingBadges => 'Σήματα αξιολόγησης';

  @override
  String get showDecorativeBadges =>
      'Εμφάνιση διακοσμητικών σημάτων πίσω από τις αξιολογήσεις';

  @override
  String get episodeRatings => 'Βαθμολογίες επεισοδίου';

  @override
  String get showRatingsOnEpisodes =>
      'Εμφάνιση αξιολογήσεων σε μεμονωμένα επεισόδια';

  @override
  String get ratingSources => 'Πηγές αξιολόγησης';

  @override
  String get ratingSourcesDescription =>
      'Ενεργοποιήστε και αναδιατάξτε τις πηγές αξιολόγησης που εμφανίζονται σε όλη την εφαρμογή';

  @override
  String get pluginLabel => 'Πρόσθετο Moonbase';

  @override
  String get pluginDetected => 'Εντοπίστηκε πρόσθετο';

  @override
  String get pluginNotDetected => 'Το πρόσθετο δεν εντοπίστηκε';

  @override
  String get pluginDetectedDescription =>
      'Εντοπίστηκε προσθήκη διακομιστή. Ο συγχρονισμός ενεργοποιείται αυτόματα την πρώτη φορά που εντοπίζεται η προσθήκη.';

  @override
  String get pluginNotDetectedDescription =>
      'Η προσθήκη διακομιστή δεν έχει εντοπιστεί αυτήν τη στιγμή. Οι τοπικές ρυθμίσεις εξακολουθούν να χρησιμοποιούν τις αποθηκευμένες τιμές ή τις ενσωματωμένες προεπιλογές τους.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nΈκδοση: $version';
  }

  @override
  String get availableServices => 'Διαθέσιμες Υπηρεσίες';

  @override
  String get serverPluginSync => 'Συγχρονισμός προσθηκών διακομιστή';

  @override
  String get syncSettingsWithPlugin =>
      'Συγχρονισμός ρυθμίσεων με την προσθήκη διακομιστή';

  @override
  String get whatSyncControls => 'Τι στοιχεία ελέγχου συγχρονισμού';

  @override
  String get syncControlsDescription =>
      'Ο συγχρονισμός ελέγχει μόνο εάν οι ρυθμίσεις που υποστηρίζονται από πρόσθετα προωθούνται και αποσύρονται από τον διακομιστή. Οι ενέργειες επιλογής προφίλ και συγχρονισμού προφίλ βρίσκονται στις ρυθμίσεις προσαρμογής όταν ο συγχρονισμός προσθηκών είναι ενεργοποιημένος.';

  @override
  String get recentRequests => 'Πρόσφατα αιτήματα';

  @override
  String get recentlyAdded => 'Προστέθηκε πρόσφατα';

  @override
  String get trending => 'Τάσεις';

  @override
  String get popularMovies => 'Δημοφιλείς ταινίες';

  @override
  String get movieGenres => 'Είδη ταινιών';

  @override
  String get upcomingMovies => 'Προσεχείς ταινίες';

  @override
  String get studios => 'Στούντιο';

  @override
  String get popularSeries => 'Δημοφιλείς σειρές';

  @override
  String get seriesGenres => 'Είδη σειράς';

  @override
  String get upcomingSeries => 'Ερχόμενη Σειρά';

  @override
  String get networks => 'Δίκτυα';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Ανακαλύπτω';

  @override
  String get yourWatchlist => 'Η λίστα παρακολούθησής σας';

  @override
  String get resetRowsToDefaults => 'Επαναφέρετε τις σειρές στις προεπιλογές';

  @override
  String get enableSeerr => 'Ενεργοποίηση «Ανακαλύπτω»';

  @override
  String get showSeerrInNavigation =>
      'Εμφάνιση «Ανακαλύπτω» στην πλοήγηση (απαιτείται ρύθμιση στον διακομιστή)';

  @override
  String get seerrUnavailable =>
      'Μη διαθέσιμο επειδή το «Ανακαλύπτω» είναι απενεργοποιημένο στον διακομιστή.';

  @override
  String get nsfwFilter => 'Φίλτρο NSFW';

  @override
  String get hideAdultContent =>
      'Απόκρυψη περιεχομένου για ενηλίκους στα αποτελέσματα';

  @override
  String get seerrNotificationsSection => 'Ειδοποιήσεις';

  @override
  String get seerrNotifyNewRequestsTitle => 'Ειδοποιήσεις νέων αιτημάτων';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Να ειδοποιούμαι όταν κάποιος υποβάλλει αίτημα';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Ενημερώσεις αιτημάτων';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Εγκρίθηκε, απορρίφθηκε και προστέθηκε στη βιβλιοθήκη σας';

  @override
  String get seerrNotifyIssuesTitle => 'Ενημερώσεις ζητημάτων';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Νέα ζητήματα, απαντήσεις και επιλύσεις';

  @override
  String get seerrNotifyNewMediaTitle => 'Προστέθηκαν νέα πολυμέσα';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Οτιδήποτε νέο προστίθεται στη βιβλιοθήκη';

  @override
  String loggedInAs(String username) {
    return 'Συνδεθήκατε ως: $username';
  }

  @override
  String get discoverRows => 'Σελίδα «Ανακαλύπτω»';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Επιλέξτε τις σειρές που θα εμφανίζονται στη σελίδα «Ανακαλύπτω». Σύρετε για αναδιάταξη. Η διάταξή σας σάς ακολουθεί και στις άλλες συσκευές σας.';

  @override
  String get discoverRowsDescription =>
      'Επιλέξτε τις σειρές που θα εμφανίζονται στη σελίδα «Ανακαλύπτω». Σύρετε για αναδιάταξη.';

  @override
  String get enabled => 'Ενεργοποιημένο';

  @override
  String get hidden => 'Κεκρυμμένος';

  @override
  String get aboutTitle => 'Σχετικά με';

  @override
  String versionValue(String version) {
    return 'Έκδοση $version';
  }

  @override
  String get openSourceLicenses => 'Άδειες ανοιχτού κώδικα';

  @override
  String get sourceCode => 'Πηγαίος κώδικας';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Ελέγξτε για ενημερώσεις τώρα';

  @override
  String get checksLatestDesktopRelease =>
      'Ελέγχει την τελευταία έκδοση για υπολογιστές για αυτήν την πλατφόρμα';

  @override
  String get youAreUpToDate => 'Είστε ενημερωμένοι.';

  @override
  String get couldNotCheckForUpdates =>
      'Δεν ήταν δυνατός ο έλεγχος για ενημερώσεις αυτήν τη στιγμή.';

  @override
  String get noCompatibleUpdate =>
      'Δεν βρέθηκε συμβατό πακέτο ενημέρωσης για αυτήν την πλατφόρμα.';

  @override
  String get updateChecksNotSupported =>
      'Οι έλεγχοι ενημέρωσης δεν υποστηρίζονται σε αυτήν την πλατφόρμα.';

  @override
  String get updateNotificationsDisabled =>
      'Οι ειδοποιήσεις ενημέρωσης είναι απενεργοποιημένες.';

  @override
  String get pleaseWaitBeforeChecking => 'Περιμένετε πριν ελέγξετε ξανά.';

  @override
  String get latestUpdateAlreadyShown =>
      'Η τελευταία ενημέρωση εμφανίστηκε ήδη.';

  @override
  String get updateAvailable => 'Διαθέσιμη ενημέρωση.';

  @override
  String updateAvailableVersion(String version) {
    return 'Διαθέσιμη ενημέρωση: v$version';
  }

  @override
  String get updateNotifications => 'Ενημέρωση ειδοποιήσεων';

  @override
  String get showWhenUpdatesAvailable =>
      'Εμφάνιση πότε είναι διαθέσιμες ενημερώσεις';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Διαθέσιμο';
  }

  @override
  String get readReleaseNotes => 'Διαβάστε τις Σημειώσεις Έκδοσης';

  @override
  String get downloadingUpdate => 'Λήψη ενημέρωσης...';

  @override
  String get updateDownloadFailed =>
      'Η λήψη της ενημέρωσης απέτυχε. Δοκιμάστε ξανά.';

  @override
  String get openReleasesPage => 'Ανοίξτε τη σελίδα εκδόσεων';

  @override
  String get navigation => 'Πλοήγηση';

  @override
  String get watchedIndicatorsBackdrops => 'Παρακολούθησαν δείκτες, σκηνικά';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Χρώμα εστίασης, δείκτες παρακολούθησης, σκηνικά';

  @override
  String get navbarStyleToolbarAppearance =>
      'Στυλ γραμμής πλοήγησης, κουμπιά γραμμής εργαλείων, εμφάνιση';

  @override
  String get reorderToggleHomeRows =>
      'Αναδιάταξη και εναλλαγή τόσο των σειρών αρχικής οθόνης της βιβλιοθήκης όσο και των εξωτερικών σειρών';

  @override
  String get featuredContentAppearance => 'Επιλεγμένο περιεχόμενο, εμφάνιση';

  @override
  String get posterSizeImageTypeFolderView =>
      'Μέγεθος αφίσας, τύπος εικόνας, προβολή φακέλου';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB και πηγές αξιολόγησης';

  @override
  String get storageLimit => 'Όριο αποθήκευσης';

  @override
  String get noLimit => 'Κανένα όριο';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Όριο προσωρινής μνήμης εικόνων';

  @override
  String get clearImageCache => 'Εκκαθάριση προσωρινής μνήμης εικόνων';

  @override
  String get imageCacheCleared => 'Η προσωρινή μνήμη εικόνων εκκαθαρίστηκε';

  @override
  String get clear => 'Εκκαθάριση';

  @override
  String get browse => 'Ξεφυλλίζω';

  @override
  String get seerr => 'Ανακαλύπτω';

  @override
  String get noResults => 'Κανένα αποτέλεσμα';

  @override
  String get seerrAvailableStatus => 'Διαθέσιμος';

  @override
  String get seerrRequestedStatus => 'Ζητήθηκε';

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
    return 'Λήψη · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Εισαγωγή';

  @override
  String itemsCount(int count) {
    return '$count Είδη';
  }

  @override
  String get seerrSettings => 'Ρυθμίσεις «Ανακαλύπτω»';

  @override
  String get requestMore => 'Ζητήστε περισσότερα';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Αίτηση';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Ακύρωση αιτήματος';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Αναπαραγωγή στο Moon TV';

  @override
  String requestedByName(String name) {
    return 'Ζητήθηκε από $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Εγκρίνω';

  @override
  String get declineAction => 'Πτώση';

  @override
  String get similar => 'Παρόμοια';

  @override
  String get recommendations => 'συστάσεις';

  @override
  String cancelRequestForTitle(String title) {
    return 'Ακύρωση αιτήματος για \"$title\";';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Να ακυρωθούν τα αιτήματα $count για \"$title\";';
  }

  @override
  String get keep => 'Διατήρηση';

  @override
  String get itemNotFoundInLibrary =>
      'Το αντικείμενο δεν βρέθηκε στη βιβλιοθήκη σας Moon TV';

  @override
  String get errorSearchingLibrary => 'Σφάλμα αναζήτησης στη βιβλιοθήκη';

  @override
  String budgetAmount(String amount) {
    return 'Προϋπολογισμός: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Έσοδα: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Αίτημα $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Υποβολή Αίτησης';

  @override
  String get allSeasons => 'Όλες τις εποχές';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Προηγμένες Επιλογές';

  @override
  String get noServiceServersConfigured =>
      'Δεν έχουν διαμορφωθεί διακομιστές υπηρεσιών';

  @override
  String get server => 'Υπηρέτης';

  @override
  String get qualityProfile => 'Προφίλ ποιότητας';

  @override
  String get rootFolder => 'Ριζικός φάκελος';

  @override
  String get showMore => 'Εμφάνιση περισσότερων';

  @override
  String get appearances => 'Εμφανίσεις';

  @override
  String get crewSection => 'Πλήρωμα';

  @override
  String ageValue(int age) {
    return 'ηλικία $age';
  }

  @override
  String get noRequests => 'Κανένα αίτημα';

  @override
  String get pendingStatus => 'Εκκρεμής';

  @override
  String get declinedStatus => 'Απορρίφθηκε';

  @override
  String get partiallyAvailable => 'Μερικώς Διαθέσιμο';

  @override
  String get downloadingStatus => 'Λήψη';

  @override
  String get approvedStatus => 'Εγκρίθηκε';

  @override
  String get notRequestedStatus => 'Δεν ζητήθηκε';

  @override
  String get blocklistedStatus => 'Στη λίστα αποκλεισμού';

  @override
  String get deletedStatus => 'Διαγράφηκε';

  @override
  String get failedStatus => 'Απέτυχε';

  @override
  String get processingStatus => 'Σε επεξεργασία';

  @override
  String modifiedByName(String name) {
    return 'Τροποποιήθηκε από $name';
  }

  @override
  String get completedStatus => 'Ολοκληρώθηκε';

  @override
  String get requestErrorDuplicate => 'Αυτός ο τίτλος έχει ήδη ζητηθεί';

  @override
  String get requestErrorQuota => 'Συμπληρώθηκε το όριο αιτημάτων';

  @override
  String get requestErrorBlocklisted =>
      'Αυτός ο τίτλος είναι σε λίστα αποκλεισμού';

  @override
  String get requestErrorNoSeasons => 'Δεν απομένουν σεζόν για αίτημα';

  @override
  String get requestErrorPermission =>
      'Δεν έχετε δικαίωμα να υποβάλετε αυτό το αίτημα';

  @override
  String get seerrRequestsTitle => 'Αιτήματα';

  @override
  String get seerrIssuesTitle => 'Ζητήματα';

  @override
  String get sortNewest => 'Νεότερα';

  @override
  String get sortLastModified => 'Τελευταία τροποποίηση';

  @override
  String get noIssues => 'Κανένα ζήτημα';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Απομένουν $remaining από $limit αιτήματα ταινιών';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Απομένουν $remaining από $limit αιτήματα σεζόν';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Μέρος του $name';
  }

  @override
  String get viewCollection => 'Προβολή συλλογής';

  @override
  String get requestCollection => 'Αίτημα συλλογής';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total ταινίες · $available διαθέσιμες';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Αίτημα για $count ταινίες';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Υποβολή αιτήματος $current από $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return 'Ζητήθηκαν $count ταινίες';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'Ζητήθηκαν $ok από $total ταινίες';
  }

  @override
  String get collectionAllRequested =>
      'Όλες οι ταινίες είναι ήδη διαθέσιμες ή έχουν ζητηθεί';

  @override
  String get reportIssue => 'Αναφορά ζητήματος';

  @override
  String get issueTypeVideo => 'Βίντεο';

  @override
  String get issueTypeAudio => 'Ήχος';

  @override
  String get whatsWrong => 'Τι πρόβλημα υπάρχει;';

  @override
  String get allEpisodes => 'Όλα τα επεισόδια';

  @override
  String get episode => 'Επεισόδιο';

  @override
  String get openStatus => 'Ανοιχτό';

  @override
  String get resolvedStatus => 'Επιλύθηκε';

  @override
  String get resolveAction => 'Επίλυση';

  @override
  String get reopenAction => 'Επανάνοιγμα';

  @override
  String reportedByName(String name) {
    return 'Αναφέρθηκε από $name';
  }

  @override
  String commentsCount(int count) {
    return '$count σχόλια';
  }

  @override
  String get addComment => 'Προσθήκη σχολίου';

  @override
  String get deleteIssueConfirm => 'Διαγραφή αυτού του ζητήματος;';

  @override
  String get submitReport => 'Υποβολή αναφοράς';

  @override
  String get tmdbScore => 'Βαθμολογία TMDB';

  @override
  String get releaseDateLabel => 'Ημερομηνία κυκλοφορίας';

  @override
  String get firstAirDateLabel => 'Ραντεβού πρώτου αέρα';

  @override
  String get revenueLabel => 'Πρόσοδος';

  @override
  String get runtimeLabel => 'Χρόνος εκτέλεσης';

  @override
  String get budgetLabel => 'Προϋπολογισμός';

  @override
  String get originalLanguageLabel => 'Γλώσσα Πρωτότυπου';

  @override
  String get seasonsLabel => 'Κύκλοι';

  @override
  String get episodesLabel => 'Επεισόδια';

  @override
  String get access => 'Πρόσβαση';

  @override
  String get add => 'Προσθήκη';

  @override
  String get address => 'Διεύθυνση';

  @override
  String get analytics => 'Αναλυτικά στοιχεία';

  @override
  String get catalog => 'Κατάλογος';

  @override
  String get content => 'Περιεχόμενο';

  @override
  String get copy => 'Αντίγραφο';

  @override
  String get create => 'Δημιουργώ';

  @override
  String get disable => 'Καθιστώ ανίκανο';

  @override
  String get done => 'Τέλος';

  @override
  String get edit => 'Επεξεργασία';

  @override
  String get encoding => 'Κωδικοποίηση';

  @override
  String get error => 'Σφάλμα';

  @override
  String get forward => 'Εμπρός';

  @override
  String get general => 'Γενικά';

  @override
  String get go => 'Πάω';

  @override
  String get install => 'Εγκαθιστώ';

  @override
  String get installed => 'Εγκατεστημένο';

  @override
  String get interval => 'Διάστημα';

  @override
  String get name => 'Ονομα';

  @override
  String get networking => 'Δικτύωση';

  @override
  String get next => 'Επόμενο';

  @override
  String get path => 'Μονοπάτι';

  @override
  String get paused => 'Σε παύση';

  @override
  String get permissions => 'Άδειες';

  @override
  String get play => 'Αναπαραγωγή';

  @override
  String get pause => 'Παύση';

  @override
  String get processing => 'Επεξεργασία';

  @override
  String get profile => 'Προφίλ';

  @override
  String get provider => 'Προμηθευτής';

  @override
  String get refresh => 'Φρεσκάρω';

  @override
  String get remote => 'Τηλεχειριστήριο';

  @override
  String get rename => 'Μετονομάζω';

  @override
  String get revoke => 'Ανακαλώ';

  @override
  String get role => 'Ρόλος';

  @override
  String get root => 'Ρίζα';

  @override
  String get run => 'Τρέξιμο';

  @override
  String get search => 'Αναζήτηση';

  @override
  String get select => 'Επιλέγω';

  @override
  String get send => 'Στέλνω';

  @override
  String get sessions => 'Συνεδρίες';

  @override
  String get set => 'Σειρά';

  @override
  String get status => 'Κατάσταση';

  @override
  String get stop => 'Διακοπή';

  @override
  String get streaming => 'Ροή';

  @override
  String get time => 'Φορά';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Απεγκατάσταση';

  @override
  String get up => 'Επάνω';

  @override
  String get update => 'Εκσυγχρονίζω';

  @override
  String get upload => 'Μεταφόρτωση';

  @override
  String get unmute => 'Κατάργηση σίγασης';

  @override
  String get mute => 'Σίγαση';

  @override
  String get branding => 'Επωνυμία';

  @override
  String get adminDrawerDashboard => 'Ταμπλό';

  @override
  String get adminDrawerAnalytics => 'Αναλυτικά στοιχεία';

  @override
  String get adminDrawerSettings => 'Ρυθμίσεις';

  @override
  String get adminDrawerBranding => 'Επωνυμία';

  @override
  String get adminDrawerUsers => 'Χρήστες';

  @override
  String get adminDrawerLibraries => 'Βιβλιοθήκες';

  @override
  String get adminDrawerDisplay => 'Εμφάνιση';

  @override
  String get adminDrawerMetadata => 'Μεταδεδομένα';

  @override
  String get adminDrawerNfo => 'Ρυθμίσεις NFO';

  @override
  String get adminDrawerTranscoding => 'Διακωδικοποίηση';

  @override
  String get adminDrawerResume => 'Συνέχεια';

  @override
  String get adminDrawerStreaming => 'Ροή';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Συσκευές';

  @override
  String get adminDrawerActivity => 'Δραστηριότητα';

  @override
  String get adminDrawerNetworking => 'Δικτύωση';

  @override
  String get adminDrawerApiKeys => 'Κλειδιά API';

  @override
  String get adminDrawerBackups => 'Αντίγραφα ασφαλείας';

  @override
  String get adminDrawerLogs => 'κούτσουρα';

  @override
  String get adminDrawerScheduledTasks => 'Προγραμματισμένες εργασίες';

  @override
  String get adminDrawerPlugins => 'Πρόσθετα';

  @override
  String get adminDrawerRepositories => 'Αποθετήρια';

  @override
  String get adminDrawerLiveTv => 'Ζωντανή τηλεόραση';

  @override
  String get adminExitTooltip => 'Έξοδος από το Admin';

  @override
  String get adminDashboardLoadFailed => 'Η φόρτωση του πίνακα ελέγχου απέτυχε';

  @override
  String get adminMediaOverview => 'Επισκόπηση πολυμέσων';

  @override
  String get adminMediaTotalsError =>
      'Δεν ήταν δυνατή η φόρτωση των συνόλων μέσων διακομιστή.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Μια γρήγορη ανάγνωση για το πόσο περιεχόμενο υπάρχει σε αυτόν τον διακομιστή.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Διαθέσιμες ενημερώσεις προσθηκών: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Πρόσθετα που απαιτούν επανεκκίνηση: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Αποτυχημένες προγραμματισμένες εργασίες: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Πρόσφατες καταχωρίσεις προειδοποίησης/λάθους: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Διανομή μέσων';

  @override
  String get analyticsVideoCodecs => 'Κωδικοποιητές βίντεο';

  @override
  String get analyticsAudioCodecs => 'Κωδικοποιητές ήχου';

  @override
  String get analyticsContainers => 'Εμπορευματοκιβώτια';

  @override
  String get analyticsTopGenres => 'Κορυφαία είδη';

  @override
  String get analyticsReleaseYears => 'Χρόνια κυκλοφορίας';

  @override
  String get analyticsContentRatings => 'Αξιολογήσεις περιεχομένου';

  @override
  String get analyticsRuntimeBuckets => 'Κάδοι χρόνου εκτέλεσης';

  @override
  String get analyticsFileFormats => 'Μορφές αρχείων';

  @override
  String get analyticsNoData => 'Δεν υπάρχουν διαθέσιμα δεδομένα.';

  @override
  String get adminServerInfo => 'Πληροφορίες διακομιστή';

  @override
  String get adminRestartPending => 'Επανεκκίνηση σε εκκρεμότητα';

  @override
  String get adminServerPaths => 'Διαδρομές διακομιστή';

  @override
  String get adminServerActions => 'Ενέργειες διακομιστή';

  @override
  String get adminRestartServer => 'Επανεκκινήστε τον διακομιστή';

  @override
  String get adminShutdownServer => 'Διακομιστής τερματισμού λειτουργίας';

  @override
  String get adminScanLibraries => 'Σάρωση βιβλιοθηκών';

  @override
  String get adminLibraryScanStarted => 'Η σάρωση της βιβλιοθήκης ξεκίνησε';

  @override
  String errorGeneric(String error) {
    return 'Σφάλμα: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Επανεκκίνηση διακομιστή σε εξέλιξη';

  @override
  String get adminServerRebootMessage =>
      'Επανεκκίνηση διακομιστή σε εξέλιξη, κάντε επανεκκίνηση Moon TV';

  @override
  String get adminActiveSessions => 'Ενεργές συνεδρίες';

  @override
  String get adminSessionsLoadFailed => 'Αποτυχία φόρτωσης συνεδριών';

  @override
  String get adminNoActiveSessions => 'Δεν υπάρχουν ενεργές συνεδρίες';

  @override
  String get adminRecentActivity => 'Πρόσφατη Δραστηριότητα';

  @override
  String get adminNoRecentActivity => 'Καμία πρόσφατη δραστηριότητα';

  @override
  String adminCommandFailed(String error) {
    return 'Η εντολή απέτυχε: $error';
  }

  @override
  String get adminSendMessage => 'Αποστολή μηνύματος';

  @override
  String get adminMessageTextHint => 'Κείμενο μηνύματος';

  @override
  String get adminSetVolume => 'Ρύθμιση έντασης';

  @override
  String get sessionPrev => 'Προηγ';

  @override
  String get sessionRewind => 'Πίσω';

  @override
  String get sessionForward => 'Εμπρός';

  @override
  String get sessionNext => 'Επόμενο';

  @override
  String get sessionVolumeDown => 'τόμος -';

  @override
  String get sessionVolumeUp => 'Τόμος +';

  @override
  String get uhd4k => '4Κ';

  @override
  String get nowPlaying => 'Παίζει τώρα';

  @override
  String get volume => 'Ένταση';

  @override
  String get actions => 'Δράσεις';

  @override
  String get videoCodec => 'Κωδικοποιητής βίντεο';

  @override
  String get audioCodec => 'Κωδικοποιητής ήχου';

  @override
  String get hwAccel => 'Επιτάχυνση υλικού';

  @override
  String get completion => 'Ολοκλήρωση';

  @override
  String get direct => 'Απευθείας';

  @override
  String get adminDisconnect => 'Αποσυνδέω';

  @override
  String get failedToLoad => 'Αποτυχία φόρτωσης';

  @override
  String get adminClearDates => 'Καθαρές ημερομηνίες';

  @override
  String get adminActivitySeverityAll => 'Όλα τα επίπεδα σοβαρότητας';

  @override
  String get adminActivityDateRange => 'Εύρος ημερομηνιών';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Η φόρτωση του αρχείου καταγραφής δραστηριότητας απέτυχε: $error';
  }

  @override
  String get adminNoActivityEntries =>
      'Δεν υπάρχουν καταχωρήσεις δραστηριότητας';

  @override
  String get adminEditDeviceName => 'Επεξεργασία ονόματος συσκευής';

  @override
  String get adminCustomName => 'Προσαρμοσμένο όνομα';

  @override
  String get adminDeviceNameUpdated => 'Το όνομα συσκευής ενημερώθηκε';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Η ενημέρωση της συσκευής απέτυχε: $error';
  }

  @override
  String get adminDeleteDevice => 'Διαγραφή συσκευής';

  @override
  String get adminDeviceDeleted => 'Η συσκευή διαγράφηκε';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Αποτυχία διαγραφής συσκευής: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Κατάργηση της συσκευής \'$name\'; Ο χρήστης θα χρειαστεί να συνδεθεί ξανά σε αυτήν τη συσκευή.';
  }

  @override
  String get adminDeleteAllDevices => 'Διαγραφή όλων των συσκευών';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Κατάργηση $count συσκευών; Οι χρήστες που επηρεάζονται θα χρειαστεί να συνδεθούν ξανά. Η τρέχουσα συσκευή σας δεν επηρεάζεται.';
  }

  @override
  String get adminDevicesDeletedAll => 'Οι συσκευές καταργήθηκαν';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Ορισμένες συσκευές καταργήθηκαν· $count δεν ήταν δυνατό να καταργηθούν.';
  }

  @override
  String get adminDevicesLoadFailed => 'Αποτυχία φόρτωσης συσκευών';

  @override
  String get adminSearchDevices => 'Αναζήτηση συσκευών';

  @override
  String get adminThisDevice => 'Αυτή η Συσκευή';

  @override
  String get adminEditName => 'Επεξεργασία ονόματος';

  @override
  String get adminLibrariesLoadFailed => 'Αποτυχία φόρτωσης βιβλιοθηκών';

  @override
  String get adminNoLibraries => 'Δεν έχουν διαμορφωθεί βιβλιοθήκες';

  @override
  String get adminScanAllLibraries => 'Σάρωση όλων των βιβλιοθηκών';

  @override
  String get adminAddLibrary => 'Προσθήκη βιβλιοθήκης';

  @override
  String adminScanFailed(String error) {
    return 'Αποτυχία έναρξης σάρωσης: $error';
  }

  @override
  String get adminRenameLibrary => 'Μετονομασία Βιβλιοθήκης';

  @override
  String get adminNewName => 'Νέο όνομα';

  @override
  String adminLibraryRenamed(String name) {
    return 'Η βιβλιοθήκη μετονομάστηκε σε \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Αποτυχία μετονομασίας: $error';
  }

  @override
  String get adminDeleteLibrary => 'Διαγραφή βιβλιοθήκης';

  @override
  String adminLibraryDeleted(String name) {
    return 'Η βιβλιοθήκη \"$name\" διαγράφηκε';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Απέτυχε η διαγραφή της βιβλιοθήκης: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Αποτυχία προσθήκης διαδρομής: $error';
  }

  @override
  String get adminRemovePath => 'Κατάργηση διαδρομής';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Κατάργηση του \"$path\" από αυτήν τη βιβλιοθήκη;';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Αποτυχία κατάργησης διαδρομής: $error';
  }

  @override
  String get adminLibraryOptionsSaved =>
      'Οι επιλογές της βιβλιοθήκης αποθηκεύτηκαν';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης επιλογών: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Η φόρτωση της βιβλιοθήκης απέτυχε';

  @override
  String get adminNoMediaPaths => 'Δεν έχουν διαμορφωθεί διαδρομές μέσων';

  @override
  String get adminAddPath => 'Προσθήκη διαδρομής';

  @override
  String get adminBrowseFilesystem =>
      'Περιήγηση στο σύστημα αρχείων διακομιστή:';

  @override
  String get adminSaveOptions => 'Αποθήκευση Επιλογών';

  @override
  String get adminPreferredMetadataLanguage =>
      'Προτιμώμενη γλώσσα μεταδεδομένων';

  @override
  String get adminMetadataLanguageHint => 'π.χ. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Κωδικός χώρας μεταδεδομένων';

  @override
  String get adminMetadataCountryHint => 'π.χ. ΗΠΑ, ΓΕ, Γαλλία';

  @override
  String get adminLibraryTabPaths => 'Διαδρομές';

  @override
  String get adminLibraryTabOptions => 'Επιλογές';

  @override
  String get adminLibraryTabDownloaders => 'Προγράμματα λήψης';

  @override
  String get adminLibMetadataSavers => 'Προγράμματα αποθήκευσης μεταδεδομένων';

  @override
  String get adminLibSubtitleDownloaders => 'Προγράμματα λήψης υπότιτλων';

  @override
  String get adminLibLyricDownloaders => 'Προγράμματα λήψης στίχων';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Προγράμματα λήψης μεταδεδομένων: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Προγράμματα ανάκτησης εικόνων: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Αυτός ο διακομιστής δεν παρέχει προγράμματα λήψης για αυτόν τον τύπο βιβλιοθήκης.';

  @override
  String get adminLibrarySectionGeneral => 'Γενικά';

  @override
  String get adminLibrarySectionMetadata => 'Μεταδεδομένα';

  @override
  String get adminLibrarySectionEmbedded => 'Ενσωματωμένες πληροφορίες';

  @override
  String get adminLibrarySectionSubtitles => 'Υπότιτλοι';

  @override
  String get adminLibrarySectionImages => 'Εικόνες';

  @override
  String get adminLibrarySectionSeries => 'Σειρές';

  @override
  String get adminLibrarySectionMusic => 'Μουσική';

  @override
  String get adminLibrarySectionMovies => 'Ταινίες';

  @override
  String get adminLibRealtimeMonitor =>
      'Ενεργοποίηση παρακολούθησης σε πραγματικό χρόνο';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Εντοπισμός αλλαγών στα αρχεία και αυτόματη επεξεργασία τους.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Αντιμετώπιση των αρχειοθηκών ως αρχείων πολυμέσων';

  @override
  String get adminLibEnablePhotos => 'Εμφάνιση φωτογραφιών';

  @override
  String get adminLibSaveLocalMetadata =>
      'Αποθήκευση εξωφύλλων στους φακέλους πολυμέσων';

  @override
  String get adminLibRefreshInterval => 'Αυτόματη ανανέωση μεταδεδομένων';

  @override
  String get adminLibRefreshNever => 'Ποτέ';

  @override
  String get adminLibDefault => 'Προεπιλογή';

  @override
  String get adminLibDisplayTitle => 'Εμφάνιση';

  @override
  String get adminLibDisplaySection => 'Εμφάνιση βιβλιοθήκης';

  @override
  String get adminLibFolderView =>
      'Εμφάνιση προβολής φακέλων για την εμφάνιση απλών φακέλων πολυμέσων';

  @override
  String get adminLibSpecialsInSeasons =>
      'Εμφάνιση των ειδικών επεισοδίων μέσα στις σεζόν όπου προβλήθηκαν';

  @override
  String get adminLibGroupMovies => 'Ομαδοποίηση ταινιών σε συλλογές';

  @override
  String get adminLibGroupShows => 'Ομαδοποίηση σειρών σε συλλογές';

  @override
  String get adminLibExternalSuggestions =>
      'Εμφάνιση εξωτερικού περιεχομένου στις προτάσεις';

  @override
  String get adminLibDateAddedSection => 'Συμπεριφορά ημερομηνίας προσθήκης';

  @override
  String get adminLibDateAddedLabel => 'Χρήση ημερομηνίας προσθήκης από';

  @override
  String get adminLibDateAddedImport => 'Ημερομηνία σάρωσης στη βιβλιοθήκη';

  @override
  String get adminLibDateAddedFile => 'Ημερομηνία δημιουργίας του αρχείου';

  @override
  String get adminLibMetadataTitle => 'Μεταδεδομένα και εικόνες';

  @override
  String get adminLibMetadataLangSection => 'Προτιμώμενη γλώσσα μεταδεδομένων';

  @override
  String get adminLibChaptersSection => 'Κεφάλαια';

  @override
  String get adminLibDummyChapterDuration =>
      'Διάρκεια εικονικών κεφαλαίων (δευτερόλεπτα)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Διάρκεια των κεφαλαίων που δημιουργούνται για πολυμέσα χωρίς κεφάλαια. Ορίστε 0 για απενεργοποίηση.';

  @override
  String get adminLibChapterImageResolution => 'Ανάλυση εικόνας κεφαλαίου';

  @override
  String get adminLibNfoTitle => 'Ρυθμίσεις NFO';

  @override
  String get adminLibNfoHelp =>
      'Τα μεταδεδομένα NFO είναι συμβατά με το Kodi και παρόμοιες εφαρμογές. Οι ρυθμίσεις ισχύουν για όλες τις βιβλιοθήκες που αποθηκεύουν μεταδεδομένα NFO.';

  @override
  String get adminLibKodiUser =>
      'Χρήστης για τον οποίο αποθηκεύονται τα δεδομένα παρακολούθησης στα αρχεία NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Αποθήκευση των διαδρομών εικόνων μέσα στα αρχεία NFO';

  @override
  String get adminLibPathSubstitution =>
      'Ενεργοποίηση αντικατάστασης διαδρομών για τις διαδρομές εικόνων NFO';

  @override
  String get adminLibExtraThumbs =>
      'Αντιγραφή των εικόνων extrafanart σε φάκελο extrathumbs';

  @override
  String get adminLibNone => 'Κανένα';

  @override
  String adminLibRefreshDays(int days) {
    return '$days ημέρες';
  }

  @override
  String get adminLibEmbeddedTitles => 'Χρήση ενσωματωμένων τίτλων';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Χρήση ενσωματωμένων τίτλων για τα πρόσθετα';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Χρήση ενσωματωμένων πληροφοριών επεισοδίου';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Να επιτρέπονται οι ενσωματωμένοι υπότιτλοι';

  @override
  String get adminLibEmbeddedAllowAll => 'Όλοι';

  @override
  String get adminLibEmbeddedAllowText => 'Μόνο κειμένου';

  @override
  String get adminLibEmbeddedAllowImage => 'Μόνο εικόνας';

  @override
  String get adminLibEmbeddedAllowNone => 'Κανένα';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Παράλειψη της λήψης αν υπάρχουν ενσωματωμένοι υπότιτλοι';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Παράλειψη της λήψης αν το κομμάτι ήχου ταιριάζει με τη γλώσσα λήψης';

  @override
  String get adminLibRequirePerfectMatch =>
      'Απαίτηση απόλυτης αντιστοίχισης υπότιτλων';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Αποθήκευση των υπότιτλων στους φακέλους πολυμέσων';

  @override
  String get adminLibChapterImageExtraction => 'Εξαγωγή εικόνων κεφαλαίων';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Εξαγωγή εικόνων κεφαλαίων κατά τη σάρωση της βιβλιοθήκης';

  @override
  String get adminLibTrickplayExtraction =>
      'Ενεργοποίηση εξαγωγής εικόνων trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Εξαγωγή εικόνων trickplay κατά τη σάρωση της βιβλιοθήκης';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Αποθήκευση των εικόνων trickplay στους φακέλους πολυμέσων';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Αυτόματη συγχώνευση των σειρών που είναι μοιρασμένες σε πολλούς φακέλους';

  @override
  String get adminLibSeasonZeroName => 'Εμφανιζόμενο όνομα της σεζόν μηδέν';

  @override
  String get adminLibLufsScan =>
      'Ενεργοποίηση σάρωσης LUFS για κανονικοποίηση ήχου';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Προτίμηση της μη τυπικής ετικέτας καλλιτεχνών';

  @override
  String get adminLibAutoAddToCollection =>
      'Αυτόματη προσθήκη ταινιών σε συλλογές';

  @override
  String get adminLibraryNameRequired => 'Απαιτείται το όνομα της βιβλιοθήκης';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Αποτυχία δημιουργίας βιβλιοθήκης: $error';
  }

  @override
  String get adminLibraryName => 'Όνομα βιβλιοθήκης';

  @override
  String get adminSelectedPaths => 'Επιλεγμένα μονοπάτια:';

  @override
  String get adminNoPathsAdded =>
      'Δεν προστέθηκαν διαδρομές (μπορεί να προστεθεί αργότερα)';

  @override
  String get adminCreateLibrary => 'Δημιουργία βιβλιοθήκης';

  @override
  String get paths => 'Διαδρομές:';

  @override
  String get adminDisableUser => 'Απενεργοποίηση χρήστη';

  @override
  String get adminEnableUser => 'Ενεργοποίηση χρήστη';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Απενεργοποίηση $name; Δεν θα μπορούν να συνδεθούν.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Ενεργοποίηση $name; Θα μπορούν να συνδεθούν ξανά.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Ο χρήστης \"$name\" απενεργοποιήθηκε';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Ο χρήστης \"$name\" ενεργοποιήθηκε';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Η ενημέρωση της πολιτικής χρήστη απέτυχε: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Η φόρτωση των χρηστών απέτυχε';

  @override
  String get adminSearchUsers => 'Αναζήτηση χρηστών';

  @override
  String get adminEditUser => 'Επεξεργασία χρήστη';

  @override
  String get adminAddUser => 'Προσθήκη χρήστη';

  @override
  String adminUserCreateFailed(String error) {
    return 'Αποτυχία δημιουργίας χρήστη: $error';
  }

  @override
  String get adminCreateUser => 'Δημιουργία χρήστη';

  @override
  String get adminPasswordOptional => 'Κωδικός πρόσβασης (προαιρετικό)';

  @override
  String get adminUsernameRequired =>
      'Το όνομα χρήστη δεν μπορεί να είναι κενό';

  @override
  String get adminNoProfileChanges =>
      'Δεν υπάρχουν αλλαγές προφίλ για αποθήκευση';

  @override
  String get adminProfileSaved => 'Το προφίλ αποθηκεύτηκε';

  @override
  String adminSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης: $error';
  }

  @override
  String get adminPermissionsSaved => 'Τα δικαιώματα αποθηκεύτηκαν';

  @override
  String get adminPasswordsMismatch => 'Οι κωδικοί πρόσβασης δεν ταιριάζουν';

  @override
  String adminFailed(String error) {
    return 'Απέτυχε: $error';
  }

  @override
  String get adminUserLoadFailed => 'Η φόρτωση του χρήστη απέτυχε';

  @override
  String get adminBackToUsers => 'Επιστροφή στους Χρήστες';

  @override
  String get adminSaveProfile => 'Αποθήκευση προφίλ';

  @override
  String get adminDeleteUser => 'Διαγραφή χρήστη';

  @override
  String get admin => 'Διαχειρ';

  @override
  String get adminFullAccessWarning =>
      'Οι διαχειριστές έχουν πλήρη πρόσβαση στον διακομιστή. Χορηγήστε με προσοχή.';

  @override
  String get administrator => 'Διαχειριστής';

  @override
  String get adminHiddenUser => 'Κρυφός χρήστης';

  @override
  String get disabled => 'Απενεργοποιημένο';

  @override
  String get adminAllowMediaPlayback =>
      'Να επιτρέπεται η αναπαραγωγή πολυμέσων';

  @override
  String get adminAllowAudioTranscoding =>
      'Να επιτρέπεται η διακωδικοποίηση ήχου';

  @override
  String get adminAllowVideoTranscoding =>
      'Να επιτρέπεται η διακωδικοποίηση βίντεο';

  @override
  String get adminAllowRemuxing => 'Επιτρέψτε την εκ νέου ανάμιξη';

  @override
  String get adminForceRemoteTranscoding =>
      'Αναγκαστική διακωδικοποίηση απομακρυσμένης πηγής';

  @override
  String get adminAllowContentDeletion =>
      'Να επιτρέπεται η διαγραφή περιεχομένου';

  @override
  String get adminAllowContentDownloading =>
      'Να επιτρέπεται η λήψη περιεχομένου';

  @override
  String get adminAllowPublicSharing => 'Να επιτρέπεται η δημόσια κοινή χρήση';

  @override
  String get adminAllowRemoteControl =>
      'Επιτρέψτε τον απομακρυσμένο έλεγχο άλλων χρηστών';

  @override
  String get adminAllowSharedDeviceControl =>
      'Να επιτρέπεται ο έλεγχος της κοινόχρηστης συσκευής';

  @override
  String get adminAllowRemoteAccess => 'Επιτρέψτε την απομακρυσμένη πρόσβαση';

  @override
  String get adminRemoteBitrateLimit =>
      'Όριο ρυθμού bit απομακρυσμένου πελάτη (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Αφήστε κενό χωρίς όριο';

  @override
  String get adminMaxActiveSessions => 'Μέγιστος αριθμός ενεργών συνεδριών';

  @override
  String get adminAllowLiveTvAccess =>
      'Να επιτρέπεται η πρόσβαση σε ζωντανή τηλεόραση';

  @override
  String get adminAllowLiveTvManagement =>
      'Να επιτρέπεται η διαχείριση ζωντανής τηλεόρασης';

  @override
  String get adminAllowCollectionManagement =>
      'Να επιτρέπεται η διαχείριση συλλογής';

  @override
  String get adminAllowSubtitleManagement =>
      'Να επιτρέπεται η διαχείριση υποτίτλων';

  @override
  String get adminAllowLyricManagement => 'Επιτρέψτε τη διαχείριση στίχων';

  @override
  String get adminSavePermissions => 'Αποθήκευση Δικαιωμάτων';

  @override
  String get adminEnableAllLibraryAccess =>
      'Ενεργοποίηση πρόσβασης σε όλες τις βιβλιοθήκες';

  @override
  String get adminSaveAccess => 'Αποθήκευση πρόσβασης';

  @override
  String get adminChangePassword => 'Αλλαγή κωδικού πρόσβασης';

  @override
  String get adminNewPassword => 'Νέος κωδικός πρόσβασης';

  @override
  String get adminConfirmPassword => 'Επιβεβαίωση κωδικού πρόσβασης';

  @override
  String get adminSetPassword => 'Ορισμός κωδικού πρόσβασης';

  @override
  String get adminResetPassword => 'Επαναφορά κωδικού πρόσβασης';

  @override
  String get adminPasswordReset => 'Επαναφορά κωδικού πρόσβασης';

  @override
  String get adminPasswordUpdated => 'Ο κωδικός ενημερώθηκε';

  @override
  String get adminUserSettings => 'Ρυθμίσεις χρήστη';

  @override
  String get adminLibraryAccess => 'Πρόσβαση στη βιβλιοθήκη';

  @override
  String get adminDeviceAndChannelAccess => 'Πρόσβαση συσκευής και καναλιού';

  @override
  String get adminEnableAllDevices =>
      'Ενεργοποιήστε την πρόσβαση σε όλες τις συσκευές';

  @override
  String get adminEnableAllChannels =>
      'Ενεργοποιήστε την πρόσβαση σε όλα τα κανάλια';

  @override
  String get adminParentalControl => 'Γονικός έλεγχος';

  @override
  String get adminMaxParentalRating => 'Μέγιστη επιτρεπόμενη γονική διαβάθμιση';

  @override
  String get adminMaxParentalRatingHint =>
      'Το περιεχόμενο με υψηλότερη διαβάθμιση θα αποκρύπτεται από αυτόν τον χρήστη.';

  @override
  String get adminParentalRatingNone => 'Καμία';

  @override
  String get adminBlockUnratedItems =>
      'Αποκλεισμός των στοιχείων χωρίς διαβάθμιση ή με μη αναγνωρισμένες πληροφορίες διαβάθμισης';

  @override
  String get adminUnratedBook => 'Βιβλία';

  @override
  String get adminUnratedChannelContent => 'Κανάλια';

  @override
  String get adminUnratedLiveTvChannel => 'Ζωντανή τηλεόραση';

  @override
  String get adminUnratedMovie => 'Ταινίες';

  @override
  String get adminUnratedMusic => 'Μουσική';

  @override
  String get adminUnratedTrailer => 'Τρέιλερ';

  @override
  String get adminUnratedSeries => 'Σειρές';

  @override
  String get adminAccessSchedules => 'Προγράμματα πρόσβασης';

  @override
  String get adminAccessSchedulesHint =>
      'Να επιτρέπεται η πρόσβαση μόνο κατά τις προγραμματισμένες ώρες παρακάτω. Όταν δεν έχει οριστεί πρόγραμμα, η πρόσβαση επιτρέπεται όλη την ημέρα.';

  @override
  String get adminAddSchedule => 'Προσθήκη προγράμματος';

  @override
  String get adminScheduleDay => 'Ημέρα';

  @override
  String get adminScheduleStart => 'Έναρξη';

  @override
  String get adminScheduleEnd => 'Λήξη';

  @override
  String get adminDayEveryday => 'Κάθε μέρα';

  @override
  String get adminDayWeekday => 'Καθημερινή';

  @override
  String get adminDayWeekend => 'Σαββατοκύριακο';

  @override
  String get adminDaySunday => 'Κυριακή';

  @override
  String get adminDayMonday => 'Δευτέρα';

  @override
  String get adminDayTuesday => 'Τρίτη';

  @override
  String get adminDayWednesday => 'Τετάρτη';

  @override
  String get adminDayThursday => 'Πέμπτη';

  @override
  String get adminDayFriday => 'Παρασκευή';

  @override
  String get adminDaySaturday => 'Σάββατο';

  @override
  String get adminAllowedTags => 'Επιτρεπόμενες ετικέτες';

  @override
  String get adminAllowedTagsHint =>
      'Εμφανίζεται μόνο το περιεχόμενο με αυτές τις ετικέτες. Αφήστε το κενό για να επιτρέπονται όλα.';

  @override
  String get adminBlockedTags => 'Αποκλεισμένες ετικέτες';

  @override
  String get adminBlockedTagsHint =>
      'Το περιεχόμενο με αυτές τις ετικέτες αποκρύπτεται από αυτόν τον χρήστη.';

  @override
  String get adminAddTag => 'Προσθήκη ετικέτας';

  @override
  String get adminEnabledDevices => 'Ενεργοποιημένες συσκευές';

  @override
  String get adminEnabledChannels => 'Ενεργοποιημένα κανάλια';

  @override
  String get adminAuthProvider => 'Πάροχος ταυτοποίησης';

  @override
  String get adminPasswordResetProvider =>
      'Πάροχος επαναφοράς κωδικού πρόσβασης';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Μέγιστος αριθμός αποτυχημένων προσπαθειών σύνδεσης πριν από το κλείδωμα';

  @override
  String get adminLoginAttemptsHint =>
      'Ορίστε 0 για την προεπιλογή ή -1 για απενεργοποίηση του κλειδώματος.';

  @override
  String get adminSyncPlayAccess => 'Πρόσβαση SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Να επιτρέπεται η δημιουργία ομάδων και η συμμετοχή σε αυτές';

  @override
  String get adminSyncPlayJoin => 'Να επιτρέπεται η συμμετοχή σε ομάδες';

  @override
  String get adminSyncPlayNone => 'Χωρίς πρόσβαση';

  @override
  String get adminContentDeletionFolders =>
      'Να επιτρέπεται η διαγραφή περιεχομένου από';

  @override
  String get adminResetPasswordWarning =>
      'Αυτό θα αφαιρέσει τον κωδικό πρόσβασης. Ο χρήστης θα μπορεί να συνδεθεί χωρίς κωδικό πρόσβασης.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Ο διακομιστής επέστρεψε HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να διαγράψετε το $name;';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Ο χρήστης \"$name\" διαγράφηκε';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Αποτυχία διαγραφής χρήστη: $error';
  }

  @override
  String get adminCreateApiKey => 'Δημιουργία κλειδιού API';

  @override
  String get adminAppName => 'Όνομα εφαρμογής';

  @override
  String get adminApiKeyCreated => 'Δημιουργήθηκε το κλειδί API';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Το κλειδί δημιουργήθηκε με επιτυχία. Ο διακομιστής δεν επέστρεψε το διακριτικό. Ελέγξτε τα κλειδιά API του διακομιστή.';

  @override
  String get adminKeyCopied => 'Το κλειδί αντιγράφηκε στο πρόχειρο';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Αποτυχία δημιουργίας κλειδιού: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Λείπει το διακριτικό κλειδιού από την απάντηση διακομιστή';

  @override
  String get adminRevokeApiKey => 'Ανάκληση κλειδιού API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Ανάκληση κλειδιού για $name;';
  }

  @override
  String get adminApiKeyRevoked => 'Το κλειδί API ανακλήθηκε';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Απέτυχε η ανάκληση του κλειδιού: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Αποτυχία φόρτωσης κλειδιών API';

  @override
  String get adminApiKeysTitle => 'Κλειδιά API';

  @override
  String get adminCreateKey => 'Δημιουργία κλειδιού';

  @override
  String get adminNoApiKeys => 'Δεν βρέθηκαν κλειδιά API';

  @override
  String get adminUnknownApp => 'Άγνωστη εφαρμογή';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\\nΔημιουργήθηκε: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Δημιουργία αντιγράφου ασφαλείας';

  @override
  String get adminBackupInclude =>
      'Επιλέξτε τι θα περιλαμβάνεται στο αντίγραφο ασφαλείας.';

  @override
  String get adminBackupDatabase => 'Βάση δεδομένων';

  @override
  String get adminBackupDatabaseAlways => 'Περιλαμβάνεται πάντα';

  @override
  String get adminBackupMetadata => 'Μεταδεδομένα';

  @override
  String get adminBackupSubtitles => 'Υπότιτλοι';

  @override
  String get adminBackupTrickplay => 'Εικόνες trickplay';

  @override
  String get adminCreatingBackup => 'Δημιουργία αντιγράφου ασφαλείας...';

  @override
  String get adminBackupCreated =>
      'Το αντίγραφο ασφαλείας δημιουργήθηκε με επιτυχία';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Αποτυχία δημιουργίας αντιγράφου ασφαλείας: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Λείπει η εφεδρική διαδρομή στην απόκριση διακομιστή';

  @override
  String adminBackupManifest(String name) {
    return 'Μανιφέστο: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Η φόρτωση της δήλωσης απέτυχε: $error';
  }

  @override
  String get adminConfirmRestore => 'Επιβεβαιώστε την Επαναφορά';

  @override
  String get adminRestoringBackup => 'Επαναφορά αντιγράφου ασφαλείας...';

  @override
  String adminRestoreFailed(String error) {
    return 'Αποτυχία επαναφοράς του αντιγράφου ασφαλείας: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Αποτυχία φόρτωσης αντιγράφων ασφαλείας';

  @override
  String get adminCreateBackup => 'Δημιουργία αντιγράφων ασφαλείας';

  @override
  String get adminNoBackups => 'Δεν βρέθηκαν αντίγραφα ασφαλείας';

  @override
  String get adminViewDetails => 'Προβολή λεπτομερειών';

  @override
  String get restore => 'Επαναφέρω';

  @override
  String get adminLogsLoadFailed =>
      'Αποτυχία φόρτωσης αρχείων καταγραφής διακομιστή';

  @override
  String get adminNoLogFiles => 'Δεν βρέθηκαν αρχεία καταγραφής';

  @override
  String get adminLogCopied => 'Το αρχείο καταγραφής αντιγράφηκε στο πρόχειρο';

  @override
  String get adminSaveLogFile => 'Αποθήκευση αρχείου καταγραφής';

  @override
  String adminSavedTo(String path) {
    return 'Αποθηκεύτηκε στο $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης του αρχείου: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Αποτυχία φόρτωσης $fileName';
  }

  @override
  String get adminSearchInLog => 'Αναζήτηση στο log';

  @override
  String get adminNoMatchingLines => 'Δεν υπάρχουν αντίστοιχες γραμμές';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Αποτυχία φόρτωσης εργασιών: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Δεν βρέθηκαν προγραμματισμένες εργασίες';

  @override
  String get adminNoTasksMatchFilter =>
      'Καμία εργασία δεν ταιριάζει με το τρέχον φίλτρο';

  @override
  String adminTaskStartFailed(String error) {
    return 'Απέτυχε η έναρξη της εργασίας: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Η διακοπή της εργασίας απέτυχε: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Η φόρτωση της εργασίας απέτυχε: $error';
  }

  @override
  String get adminRunNow => 'Τρέξτε τώρα';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Αποτυχία κατάργησης κανόνα ετικέτας: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Αποτυχία προσθήκης κανόνα ετικέτας: $error';
  }

  @override
  String get adminLastExecution => 'Τελευταία Εκτέλεση';

  @override
  String get adminTriggers => 'Ενεργοποιητές';

  @override
  String get adminAddTrigger => 'Προσθήκη σκανδάλης';

  @override
  String get adminNoTriggers => 'Δεν έχουν διαμορφωθεί κανόνες ετικέτας';

  @override
  String get adminTriggerType => 'Τύπος σκανδάλης';

  @override
  String get adminTimeLimit => 'Χρονικό όριο (προαιρετικό)';

  @override
  String get adminNoLimit => 'Κανένα όριο';

  @override
  String adminHours(String hours) {
    return '$hours ώρα(ες)';
  }

  @override
  String get adminDayOfWeek => 'Ημέρα της εβδομάδας';

  @override
  String get adminSearchPlugins => 'Αναζήτηση προσθηκών...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Αποτυχία εναλλαγής προσθήκης: $error';
  }

  @override
  String get adminUninstallPlugin => 'Απεγκατάσταση πρόσθετου';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να απεγκαταστήσετε το \"$name\";';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Η απεγκατάσταση της προσθήκης απέτυχε: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Αποτυχία εγκατάστασης πακέτου: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Η εγκατάσταση της ενημέρωσης απέτυχε: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Αποτυχία φόρτωσης προσθηκών: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Δεν υπάρχουν πρόσθετα που να αντιστοιχούν στην αναζήτησή σας';

  @override
  String get adminNoPluginsInstalled => 'Δεν έχουν εγκατασταθεί πρόσθετα';

  @override
  String adminInstallUpdate(String version) {
    return 'Εγκατάσταση ενημέρωσης (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Η φόρτωση του καταλόγου απέτυχε: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Δεν υπάρχουν πακέτα που να αντιστοιχούν στην αναζήτησή σας';

  @override
  String get adminNoPackagesAvailable => 'Δεν υπάρχουν διαθέσιμα πακέτα';

  @override
  String get adminExperimentalIntegration => 'Πειραματική Ένταξη';

  @override
  String get adminExperimentalWarning =>
      'Η ενσωμάτωση ρυθμίσεων προσθηκών είναι ακόμα πειραματική. Ορισμένες σελίδες ρυθμίσεων ενδέχεται να μην αποδίδονται σωστά.';

  @override
  String get continueAction => 'Συνεχίζω';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return 'Το \"$name\" θα αφαιρεθεί μετά την επανεκκίνηση του διακομιστή';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Η απεγκατάσταση απέτυχε: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Ενημέρωση \"$name\" σε v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Δεν είναι δυνατό το άνοιγμα των ρυθμίσεων: λείπει το διακριτικό ελέγχου ταυτότητας.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Η φόρτωση της προσθήκης απέτυχε: $error';
  }

  @override
  String get adminPluginNotFound => 'Το πρόσθετο δεν βρέθηκε';

  @override
  String adminPluginVersion(String version) {
    return 'Έκδοση $version';
  }

  @override
  String get adminEnablePlugin => 'Ενεργοποίηση προσθήκης';

  @override
  String get adminPluginSettingsPage => 'Σελίδα ρυθμίσεων προσθήκης';

  @override
  String get adminRevisionHistory => 'Ιστορικό αναθεώρησης';

  @override
  String get adminNoChangelog =>
      'Δεν υπάρχει διαθέσιμο αρχείο καταγραφής αλλαγών.';

  @override
  String get adminRemoveRepository => 'Κατάργηση αποθετηρίου';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να καταργήσετε το \"$name\";';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης αποθετηρίων: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Απέτυχε η φόρτωση των αποθετηρίων: $error';
  }

  @override
  String get adminRepositoryNameHint => 'π.χ. Jellyfin Σταθερό';

  @override
  String get adminRepositoryUrl => 'URL αποθετηρίου';

  @override
  String get adminAddEntry => 'Προσθήκη καταχώρισης';

  @override
  String get adminInvalidUrl => 'Μη έγκυρη διεύθυνση URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Δεν είναι δυνατή η φόρτωση ρυθμίσεων προσθήκης: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Δεν ήταν δυνατό το άνοιγμα $uri';
  }

  @override
  String get adminOpenInBrowser => 'Άνοιγμα στο πρόγραμμα περιήγησης';

  @override
  String get adminOpenExternally => 'Ανοίξτε εξωτερικά';

  @override
  String get adminGeneralSettings => 'Γενικές Ρυθμίσεις';

  @override
  String get adminServerName => 'Όνομα διακομιστή';

  @override
  String get adminPreferredMetadataCountry => 'Προτιμώμενη χώρα μεταδεδομένων';

  @override
  String get adminCachePath => 'Διαδρομή προσωρινής μνήμης';

  @override
  String get adminMetadataPath => 'Διαδρομή μεταδεδομένων';

  @override
  String get adminLibraryScanConcurrency => 'Συγχρονισμός σάρωσης βιβλιοθήκης';

  @override
  String get adminParallelImageEncodingLimit =>
      'Όριο κωδικοποίησης παράλληλης εικόνας';

  @override
  String get adminSlowResponseThreshold => 'Κατώφλι αργής απόκρισης (ms)';

  @override
  String get adminBrandingSaved => 'Οι ρυθμίσεις επωνυμίας αποθηκεύτηκαν';

  @override
  String get adminBrandingLoadFailed =>
      'Η φόρτωση των ρυθμίσεων επωνυμίας απέτυχε';

  @override
  String get adminLoginDisclaimer => 'Αποποίηση ευθυνών σύνδεσης';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML εμφανίζεται κάτω από τη φόρμα σύνδεσης';

  @override
  String get adminCustomCss => 'Προσαρμοσμένο CSS';

  @override
  String get adminCustomCssHint =>
      'Εφαρμόστηκε προσαρμοσμένο CSS στη διεπαφή ιστού';

  @override
  String get adminEnableSplashScreen => 'Ενεργοποίηση εκκίνησης οθόνης';

  @override
  String get adminStreamingSaved => 'Οι ρυθμίσεις ροής αποθηκεύτηκαν';

  @override
  String get adminStreamingLoadFailed => 'Αποτυχία φόρτωσης ρυθμίσεων ροής';

  @override
  String get adminStreamingDescription =>
      'Ορίστε παγκόσμια όρια ρυθμού bit ροής για απομακρυσμένες συνδέσεις.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Όριο ρυθμού bit απομακρυσμένου πελάτη (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Αφήστε κενό ή 0 για απεριόριστο';

  @override
  String get adminPlaybackSaved => 'Οι ρυθμίσεις αναπαραγωγής αποθηκεύτηκαν';

  @override
  String get adminPlaybackLoadFailed =>
      'Αποτυχία φόρτωσης ρυθμίσεων αναπαραγωγής';

  @override
  String get adminPlaybackTranscoding => 'Αναπαραγωγή / Μετακωδικοποίηση';

  @override
  String get adminHardwareAcceleration => 'Επιτάχυνση υλικού';

  @override
  String get adminVaapiDevice => 'Συσκευή VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Ενεργοποίηση κωδικοποίησης υλικού';

  @override
  String get adminEnableHardwareDecoding =>
      'Ενεργοποίηση αποκωδικοποίησης υλικού για:';

  @override
  String get adminEncodingThreads => 'Κωδικοποίηση νημάτων';

  @override
  String get adminAutomatic => '0 = αυτόματο';

  @override
  String get adminTranscodingTempPath =>
      'Διαδρομή θερμοκρασίας διακωδικοποίησης';

  @override
  String get adminEnableFallbackFont =>
      'Ενεργοποίηση εναλλακτικής γραμματοσειράς';

  @override
  String get adminFallbackFontPath => 'Εναλλακτική διαδρομή γραμματοσειράς';

  @override
  String get adminAllowSegmentDeletion => 'Να επιτρέπεται η διαγραφή τμήματος';

  @override
  String get adminSegmentKeepSeconds => 'Διατήρηση τμήματος (δευτερόλεπτα)';

  @override
  String get adminThrottleBuffering => 'Ρυθμιστικό γκάζι';

  @override
  String get adminTrickplaySaved => 'Οι ρυθμίσεις του Trickplay αποθηκεύτηκαν';

  @override
  String get adminTrickplayLoadFailed =>
      'Αποτυχία φόρτωσης ρυθμίσεων Trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Ενεργοποίηση επιτάχυνσης υλικού';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Ενεργοποίηση εξαγωγής μόνο πλαισίου κλειδιού';

  @override
  String get adminKeyFrameSubtitle => 'Ταχύτερη αλλά χαμηλότερη ακρίβεια';

  @override
  String get adminScanBehavior => 'Συμπεριφορά σάρωσης';

  @override
  String get adminProcessPriority => 'Προτεραιότητα διαδικασίας';

  @override
  String get adminImageSettings => 'Ρυθμίσεις εικόνας';

  @override
  String get adminIntervalMs => 'Διάστημα (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Πόσο συχνά γίνεται λήψη καρέ';

  @override
  String get adminWidthResolutions => 'Αναλύσεις πλάτους';

  @override
  String get adminTileWidth => 'Πλάτος πλακιδίων';

  @override
  String get adminTileHeight => 'Ύψος πλακιδίων';

  @override
  String get adminQualitySubtitle =>
      'Χαμηλότερες τιμές = καλύτερη ποιότητα, μεγαλύτερα αρχεία';

  @override
  String get adminProcessThreads => 'Νήματα επεξεργασίας';

  @override
  String get adminResumeSaved => 'Οι ρυθμίσεις συνέχισης αποθηκεύτηκαν';

  @override
  String get adminResumeLoadFailed =>
      'Η φόρτωση των ρυθμίσεων συνέχισης απέτυχε';

  @override
  String get adminResumeDescription =>
      'Διαμορφώστε πότε το περιεχόμενο θα πρέπει να επισημαίνεται ως μερική αναπαραγωγή ή πλήρη αναπαραγωγή.';

  @override
  String get adminMinResumePercentage => 'Ελάχιστο ποσοστό βιογραφικού';

  @override
  String get adminMinResumeSubtitle =>
      'Για να αποθηκευτεί η πρόοδος, το περιεχόμενο πρέπει να αναπαραχθεί πέρα από αυτό το ποσοστό';

  @override
  String get adminMaxResumePercentage => 'Μέγιστο ποσοστό βιογραφικού';

  @override
  String get adminMaxResumeSubtitle =>
      'Μετά από αυτό το ποσοστό, το περιεχόμενο θεωρείται ότι έχει παιχτεί πλήρως';

  @override
  String get adminMinResumeDuration =>
      'Ελάχιστη διάρκεια βιογραφικού (δευτερόλεπτα)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Αντικείμενα μικρότερα από αυτό δεν μπορούν να συνεχιστούν';

  @override
  String get audiobooks => 'Ηχητικά βιβλία';

  @override
  String get adminMinAudiobookResume =>
      'Ελάχιστο ποσοστό βιογραφικού ήχου βιβλίου';

  @override
  String get adminMaxAudiobookResume =>
      'Μέγιστο ποσοστό βιογραφικού ήχου βιβλίου';

  @override
  String get adminNetworkingSaved =>
      'Οι ρυθμίσεις δικτύου αποθηκεύτηκαν. Ενδέχεται να απαιτείται επανεκκίνηση διακομιστή.';

  @override
  String get adminNetworkingLoadFailed => 'Αποτυχία φόρτωσης ρυθμίσεων δικτύου';

  @override
  String get adminNetworkingWarning =>
      'Οι αλλαγές στις ρυθμίσεις δικτύου ενδέχεται να απαιτούν επανεκκίνηση διακομιστή.';

  @override
  String get adminEnableRemoteAccess => 'Ενεργοποίηση απομακρυσμένης πρόσβασης';

  @override
  String get ports => 'λιμάνια';

  @override
  String get adminHttpPort => 'Θύρα HTTP';

  @override
  String get adminHttpsPort => 'Θύρα HTTPS';

  @override
  String get adminPublicHttpsPort => 'Δημόσια θύρα HTTPS';

  @override
  String get adminBaseUrl => 'Βασική διεύθυνση URL';

  @override
  String get adminBaseUrlHint => 'π.χ. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Ενεργοποίηση HTTPS';

  @override
  String get adminLocalNetwork => 'Τοπικό δίκτυο';

  @override
  String get adminLocalNetworkAddresses => 'Διευθύνσεις τοπικού δικτύου';

  @override
  String get adminKnownProxies => 'Γνωστοί πληρεξούσιοι';

  @override
  String get adminRemoteIpFilter => 'Φίλτρο απομακρυσμένου IP';

  @override
  String get adminRemoteIpFilterEntries => 'Απομακρυσμένο φίλτρο IP';

  @override
  String get adminCertificatePath => 'Διαδρομή πιστοποιητικού';

  @override
  String get whitelist => 'Λευκή λίστα';

  @override
  String get blacklist => 'Προγράφω';

  @override
  String get notSet => 'Δεν έχει οριστεί';

  @override
  String get adminMetadataSaved => 'Τα μεταδεδομένα αποθηκεύτηκαν';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Αποτυχία φόρτωσης μεταδεδομένων: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης μεταδεδομένων: $error';
  }

  @override
  String get adminRefreshMetadata => 'Ανανέωση μεταδεδομένων';

  @override
  String get recursive => 'Αναδρομικό';

  @override
  String get adminReplaceAllMetadata => 'Αντικαταστήστε όλα τα μεταδεδομένα';

  @override
  String get adminReplaceAllImages => 'Αντικατάσταση όλων των εικόνων';

  @override
  String get adminMetadataRefreshRequested => 'Ζητήθηκε ανανέωση μεταδεδομένων';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Αποτυχία ανανέωσης μεταδεδομένων: $error';
  }

  @override
  String get adminNoRemoteMatches =>
      'Δεν βρέθηκαν απομακρυσμένες αντιστοιχίσεις';

  @override
  String get adminRemoteResults => 'Απομακρυσμένα αποτελέσματα';

  @override
  String get adminRemoteMetadataApplied =>
      'Εφαρμόστηκαν απομακρυσμένα μεταδεδομένα';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Η απομακρυσμένη αναζήτηση απέτυχε: $error';
  }

  @override
  String get adminUpdateContentType => 'Ενημέρωση τύπου περιεχομένου';

  @override
  String get adminContentType => 'Τύπος περιεχομένου';

  @override
  String get adminContentTypeUpdated => 'Ο τύπος περιεχομένου ενημερώθηκε';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Αποτυχία ενημέρωσης τύπου περιεχομένου: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Η φόρτωση του προγράμματος επεξεργασίας μεταδεδομένων απέτυχε';

  @override
  String get adminNoPeopleEntries => 'Δεν υπάρχουν καταχωρήσεις ατόμων';

  @override
  String get adminNoExternalIds =>
      'Δεν υπάρχουν διαθέσιμα εξωτερικά αναγνωριστικά';

  @override
  String adminImageUpdated(String imageType) {
    return 'Η εικόνα $imageType ενημερώθηκε';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Η λήψη της εικόνας απέτυχε: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Μη υποστηριζόμενη μορφή εικόνας';

  @override
  String get adminImageReadFailed =>
      'Αποτυχία ανάγνωσης της επιλεγμένης εικόνας';

  @override
  String adminImageUploaded(String imageType) {
    return 'Η εικόνα $imageType ανέβηκε';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Αποτυχία μεταφόρτωσης εικόνας: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Διαγραφή εικόνας $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Η εικόνα $imageType διαγράφηκε';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Αποτυχία διαγραφής εικόνας: $error';
  }

  @override
  String get adminAllProviders => 'Όλοι οι πάροχοι';

  @override
  String get adminNoRemoteImages => 'Δεν βρέθηκαν απομακρυσμένες εικόνες';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Η ανακάλυψη δέκτη απέτυχε: $error';
  }

  @override
  String get adminAddTuner => 'Προσθήκη δέκτη';

  @override
  String get adminEditTuner => 'Επεξεργασία δέκτη';

  @override
  String get adminTunerTypeM3u => 'Δέκτης M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Αρχείο ή URL';

  @override
  String get adminTunerIpAddress => 'Διεύθυνση IP του δέκτη';

  @override
  String get adminTunerFriendlyName => 'Εμφανιζόμενο όνομα';

  @override
  String get adminTunerUserAgent => 'Πράκτορας χρήστη';

  @override
  String get adminTunerCount => 'Όριο ταυτόχρονων συνδέσεων';

  @override
  String get adminTunerCountHelp =>
      'Ο μέγιστος αριθμός ροών που επιτρέπει ταυτόχρονα ο δέκτης. Ορίστε 0 για απεριόριστες.';

  @override
  String get adminTunerFallbackBitrate => 'Εφεδρικός μέγιστος ρυθμός bit ροής';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Εισαγωγή μόνο των αγαπημένων καναλιών';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Να επιτρέπεται η διακωδικοποίηση με υλικό';

  @override
  String get adminTunerAllowFmp4 =>
      'Να επιτρέπεται το κοντέινερ διακωδικοποίησης fMP4';

  @override
  String get adminTunerAllowStreamSharing =>
      'Να επιτρέπεται η κοινή χρήση ροής';

  @override
  String get adminTunerEnableStreamLooping => 'Ενεργοποίηση επανάληψης ροής';

  @override
  String get adminTunerIgnoreDts => 'Παράβλεψη DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Ανάγνωση της εισόδου στον εγγενή ρυθμό καρέ';

  @override
  String get adminEditProvider => 'Επεξεργασία παρόχου';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Αρχείο ή URL';

  @override
  String get adminXmltvMoviePrefix => 'Πρόθεμα ταινιών';

  @override
  String get adminXmltvMovieCategories => 'Κατηγορίες ταινιών';

  @override
  String get adminXmltvCategoriesHelp =>
      'Διαχωρίστε τις κατηγορίες με κάθετη γραμμή.';

  @override
  String get adminXmltvKidsCategories => 'Κατηγορίες παιδικών';

  @override
  String get adminXmltvNewsCategories => 'Κατηγορίες ειδήσεων';

  @override
  String get adminXmltvSportsCategories => 'Κατηγορίες αθλητικών';

  @override
  String get adminSdUsername => 'Όνομα χρήστη';

  @override
  String get adminSdPassword => 'Κωδικός πρόσβασης';

  @override
  String get adminSdCountry => 'Χώρα';

  @override
  String get adminSdCountrySelect => 'Επιλέξτε χώρα';

  @override
  String get adminSdPostalCode => 'Ταχυδρομικός κώδικας';

  @override
  String get adminSdGetListings => 'Λήψη προγράμματος';

  @override
  String get adminSdListings => 'Πρόγραμμα';

  @override
  String get adminEnableAllTuners => 'Ενεργοποίηση όλων των δεκτών';

  @override
  String get adminTunerType => 'Τύπος δέκτη';

  @override
  String get adminTunerAdded => 'Προστέθηκε ο δέκτης';

  @override
  String adminTunerAddFailed(String error) {
    return 'Αποτυχία προσθήκης δέκτη: $error';
  }

  @override
  String get adminAddGuideProvider => 'Προσθήκη παρόχου οδηγού';

  @override
  String get adminProviderType => 'Τύπος παρόχου';

  @override
  String get adminProviderAdded => 'Προστέθηκε πάροχος';

  @override
  String adminProviderAddFailed(String error) {
    return 'Αποτυχία προσθήκης παρόχου: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Αποτυχία κατάργησης του δέκτη: $error';
  }

  @override
  String get adminTunerResetRequested => 'Ζητήθηκε επαναφορά δέκτη';

  @override
  String adminTunerResetFailed(String error) {
    return 'Η επαναφορά του δέκτη απέτυχε: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Αυτός ο τύπος δέκτη δεν υποστηρίζει επαναφορά.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Αποτυχία κατάργησης παρόχου: $error';
  }

  @override
  String get adminRecordingSettings => 'Ρυθμίσεις εγγραφής';

  @override
  String get adminPrePadding => 'Προκατασκευή (λεπτά)';

  @override
  String get adminPostPadding => 'Μετά την πλήρωση (λεπτά)';

  @override
  String get adminRecordingPath => 'Διαδρομή εγγραφής';

  @override
  String get adminSeriesRecordingPath => 'Διαδρομή εγγραφής σειράς';

  @override
  String get adminMovieRecordingPath => 'Διαδρομή εγγραφής ταινιών';

  @override
  String get adminGuideDays => 'Ημέρες δεδομένων οδηγού';

  @override
  String get adminGuideDaysAuto => 'Αυτόματο';

  @override
  String adminGuideDaysValue(int days) {
    return '$days ημέρες';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Διαδρομή εφαρμογής μετεπεξεργασίας';

  @override
  String get adminRecordingPostProcessorArgs => 'Ορίσματα μετεπεξεργαστή';

  @override
  String get adminSaveRecordingNfo =>
      'Αποθήκευση μεταδεδομένων NFO της εγγραφής';

  @override
  String get adminSaveRecordingImages => 'Αποθήκευση εικόνων της εγγραφής';

  @override
  String get adminLiveTvSectionTiming => 'Χρονισμός';

  @override
  String get adminLiveTvSectionPaths => 'Διαδρομές εγγραφών';

  @override
  String get adminLiveTvSectionPostProcessing => 'Μετεπεξεργασία';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Δεδομένα οδηγού: $value';
  }

  @override
  String get adminRecordingSettingsSaved =>
      'Οι ρυθμίσεις εγγραφής αποθηκεύτηκαν';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης ρυθμίσεων: $error';
  }

  @override
  String get adminSetChannelMappings => 'Ορίστε τις αντιστοιχίσεις καναλιών';

  @override
  String get adminMappingJson => 'Χαρτογράφηση JSON';

  @override
  String get adminMappingJsonHint =>
      'Παράδειγμα: αντιστοιχίσεις ωφέλιμου φορτίου JSON';

  @override
  String get adminChannelMappingsUpdated =>
      'Οι αντιστοιχίσεις καναλιών ενημερώθηκαν';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Αποτυχία ενημέρωσης αντιστοιχίσεων: $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Η φόρτωση της διαχείρισης ζωντανής τηλεόρασης απέτυχε';

  @override
  String get adminTunerDevices => 'Συσκευές δέκτη';

  @override
  String get adminNoTunerHosts =>
      'Δεν έχουν διαμορφωθεί κεντρικοί υπολογιστές δέκτη';

  @override
  String get adminGuideProviders => 'Πάροχοι οδηγών';

  @override
  String get adminRefreshGuideData => 'Ανανέωση δεδομένων οδηγού';

  @override
  String get adminGuideRefreshStarted =>
      'Η ανανέωση των δεδομένων οδηγού ξεκίνησε';

  @override
  String get adminGuideRefreshUnavailable =>
      'Η εργασία ανανέωσης του οδηγού δεν είναι διαθέσιμη σε αυτόν τον διακομιστή.';

  @override
  String get adminAddProvider => 'Προσθήκη παρόχου';

  @override
  String get adminNoListingProviders =>
      'Δεν έχουν διαμορφωθεί πάροχοι καταχώρισης';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Διαδρομή εγγραφής: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Διαδρομή σειράς: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Προκατασκευή: $minutes ελάχ';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Post-padding: $minutes ελάχ';
  }

  @override
  String get adminTunerDiscovery => 'Ανακάλυψη δέκτη';

  @override
  String get adminChannelMappings => 'Αντιστοιχίσεις καναλιών';

  @override
  String get adminNoDiscoveredTuners => 'Δεν έχουν ανακαλυφθεί ακόμη δέκτες';

  @override
  String get adminSettingsSaved => 'Οι ρυθμίσεις αποθηκεύτηκαν';

  @override
  String get adminBackupsNotAvailable =>
      'Τα αντίγραφα ασφαλείας δεν είναι διαθέσιμα σε αυτήν την έκδοση διακομιστή.';

  @override
  String get adminRestoreWarning1 =>
      'Η επαναφορά θα αντικαταστήσει ΟΛΑ τα τρέχοντα δεδομένα διακομιστή με τα εφεδρικά δεδομένα.';

  @override
  String get adminRestoreWarning2 =>
      'Οι τρέχουσες ρυθμίσεις διακομιστή, οι χρήστες και τα δεδομένα της βιβλιοθήκης θα αντικατασταθούν.';

  @override
  String get adminRestoreWarning3 =>
      'Ο διακομιστής θα επανεκκινήσει μετά την επαναφορά.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Επαναφορά αντιγράφου ασφαλείας $name τώρα;';
  }

  @override
  String get adminRestoreRequested =>
      'Ζητήθηκε επαναφορά. Η επανεκκίνηση του διακομιστή ενδέχεται να αποσυνδέσει αυτήν την περίοδο λειτουργίας.';

  @override
  String get adminBackupsTitle => 'Αντίγραφα ασφαλείας';

  @override
  String get adminUnknownDate => 'Άγνωστη ημερομηνία';

  @override
  String get adminUnnamedBackup => 'Ανώνυμη δημιουργία αντιγράφων ασφαλείας';

  @override
  String get adminLiveTvNotAvailable =>
      'Η διαχείριση ζωντανής τηλεόρασης δεν είναι διαθέσιμη σε αυτήν την έκδοση διακομιστή.';

  @override
  String get adminLiveTvTitle => 'Διαχείριση ζωντανής τηλεόρασης';

  @override
  String get adminApply => 'Εφαρμογή';

  @override
  String get adminNotSet => 'Δεν έχει οριστεί';

  @override
  String get adminReset => 'Επαναφορά';

  @override
  String get adminLogsTitle => 'Αρχεία καταγραφής διακομιστή';

  @override
  String get adminLogsNewestFirst => 'Πρώτα τα νεότερα';

  @override
  String get adminLogsOldestFirst => 'Πρώτος παλαιότερος';

  @override
  String get adminLogsJustNow => 'Μόλις τώρα';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '${minutes}m πριν';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h πριν';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d πριν';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Αποτυχία φόρτωσης $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count ταιριάζει';
  }

  @override
  String get adminLogViewerNoMatches => 'Δεν υπάρχουν αντίστοιχες γραμμές';

  @override
  String get adminMetadataEditorTitle => 'Επεξεργαστής Μεταδεδομένων';

  @override
  String get adminMetadataIdentify => 'Αναγνώριση';

  @override
  String get adminMetadataType => 'Τύπος';

  @override
  String get adminMetadataDetails => 'Καθέκαστα';

  @override
  String get adminMetadataExternalIds => 'Εξωτερικές ταυτότητες';

  @override
  String get adminMetadataImages => 'εικόνες';

  @override
  String get adminMetadataFieldTitle => 'Τίτλος';

  @override
  String get adminMetadataFieldSortTitle => 'Ταξινόμηση τίτλου';

  @override
  String get adminMetadataFieldOriginalTitle => 'Πρωτότυπος τίτλος';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Ημερομηνία πρεμιέρας (ΕΕΕΕ-ΜΜ-ΗΗ)';

  @override
  String get adminMetadataFieldEndDate => 'Ημερομηνία λήξης (ΕΕΕΕ-ΜΜ-ΗΗ)';

  @override
  String get adminMetadataFieldProductionYear => 'Έτος παραγωγής';

  @override
  String get adminMetadataFieldOfficialRating => 'Επίσημη βαθμολογία';

  @override
  String get adminMetadataFieldCommunityRating => 'Βαθμολογία κοινότητας';

  @override
  String get adminMetadataFieldCriticRating => 'Αξιολόγηση της κριτικής';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Περιγραφή';

  @override
  String get adminMetadataFieldOverview => 'Επισκόπηση';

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
  String get adminMetadataGenres => 'Είδη';

  @override
  String get adminMetadataTags => 'Ετικέτες';

  @override
  String get adminMetadataStudios => 'Στούντιο';

  @override
  String get adminMetadataPeople => 'Ανθρωποι';

  @override
  String get adminMetadataAddGenre => 'Προσθήκη είδους';

  @override
  String get adminMetadataAddTag => 'Προσθήκη ετικέτας';

  @override
  String get adminMetadataAddStudio => 'Προσθήκη στούντιο';

  @override
  String get adminMetadataAddPerson => 'Προσθήκη ατόμου';

  @override
  String get adminMetadataEditPerson => 'Επεξεργασία προσώπου';

  @override
  String get adminMetadataRole => 'Ρόλος';

  @override
  String get adminMetadataImagePrimary => 'Πρωταρχικός';

  @override
  String get adminMetadataImageBackdrop => 'σκηνικό';

  @override
  String get adminMetadataImageLogo => 'Λογότυπο';

  @override
  String get adminMetadataImageBanner => 'Σημαία';

  @override
  String get adminMetadataImageThumb => 'Αντίχειρας';

  @override
  String get adminMetadataRecursive => 'Αναδρομικό';

  @override
  String get adminMetadataProvider => 'Προμηθευτής';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Η εικόνα $imageType ενημερώθηκε';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Η εικόνα $imageType ανέβηκε';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Η εικόνα $imageType διαγράφηκε';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Η λήψη της εικόνας απέτυχε: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Αποτυχία ανάγνωσης της επιλεγμένης εικόνας';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Αποτυχία μεταφόρτωσης εικόνας: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Διαγραφή εικόνας $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Αυτό αφαιρεί την τρέχουσα εικόνα από το στοιχείο.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Αποτυχία διαγραφής εικόνας: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Επιλέξτε την εικόνα $imageType';
  }

  @override
  String get adminMetadataUpload => 'Μεταφόρτωση';

  @override
  String get adminMetadataUpdate => 'Εκσυγχρονίζω';

  @override
  String get adminMetadataRemoteImage => 'Απομακρυσμένη εικόνα';

  @override
  String get adminPluginsInstalled => 'Εγκατεστημένο';

  @override
  String get adminPluginsCatalog => 'Κατάλογος';

  @override
  String get adminPluginsActive => 'Ενεργός';

  @override
  String get adminPluginsRestart => 'Επανεκκίνηση';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Δεν υπάρχουν πρόσθετα που να αντιστοιχούν στην αναζήτησή σας';

  @override
  String get adminPluginsNoneInstalled => 'Δεν έχουν εγκατασταθεί πρόσθετα';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Διαθέσιμη ενημέρωση: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Διαθέσιμη ενημέρωση';

  @override
  String get adminPluginsPendingRemoval =>
      'Εκκρεμεί αφαίρεση μετά την επανεκκίνηση';

  @override
  String get adminPluginsChangesPending =>
      'Αλλαγές σε εκκρεμότητα επανεκκίνησης';

  @override
  String get adminPluginsEnable => 'Καθιστώ ικανό';

  @override
  String get adminPluginsDisable => 'Καθιστώ ανίκανο';

  @override
  String get adminPluginsInstallUpdate => 'Εγκαταστήστε την ενημέρωση';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Εγκατάσταση ενημέρωσης (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Δεν υπάρχουν πακέτα που να αντιστοιχούν στην αναζήτησή σας';

  @override
  String get adminPluginsCatalogEmpty => 'Δεν υπάρχουν διαθέσιμα πακέτα';

  @override
  String adminPluginsInstalling(String name) {
    return 'Το \"$name\" εγκαθίσταται...';
  }

  @override
  String get adminPluginDetailExperimental => 'Πειραματική Ένταξη';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Η ενσωμάτωση ρυθμίσεων προσθηκών είναι ακόμα πειραματική. Ορισμένα πεδία ή διατάξεις ενδέχεται να μην αποδίδονται ακόμα σωστά.';

  @override
  String get adminPluginDetailToggle404 =>
      'Αποτυχία εναλλαγής προσθήκης. Ο διακομιστής δεν μπόρεσε να βρει αυτήν την έκδοση προσθήκης. Δοκιμάστε να ανανεώσετε προσθήκες και μετά δοκιμάστε ξανά.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Αποτυχία εναλλαγής προσθήκης. Ελέγξτε τα αρχεία καταγραφής διακομιστή για λεπτομέρειες.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Ρυθμίσεις';
  }

  @override
  String get adminPluginDetailDetails => 'Καθέκαστα';

  @override
  String get adminPluginDetailDeveloper => 'Προγραμματιστής';

  @override
  String get adminPluginDetailRepository => 'Αποθήκη';

  @override
  String get adminPluginDetailBundled => 'Πακέτο';

  @override
  String get adminPluginDetailEnablePlugin => 'Ενεργοποίηση προσθήκης';

  @override
  String get adminPluginDetailRestartRequired =>
      'Απαιτείται επανεκκίνηση διακομιστή για να τεθούν σε ισχύ οι αλλαγές.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Αυτό το πρόσθετο θα αφαιρεθεί μετά την επανεκκίνηση του διακομιστή.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Αυτή η προσθήκη έχει δυσλειτουργήσει και ενδέχεται να μην λειτουργεί σωστά.';

  @override
  String get adminPluginDetailNotSupported =>
      'Αυτή η προσθήκη δεν υποστηρίζεται από την τρέχουσα έκδοση διακομιστή.';

  @override
  String get adminPluginDetailSuperseded =>
      'Αυτή η προσθήκη έχει αντικατασταθεί από μια νεότερη έκδοση.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Απέτυχε η φόρτωση των αποθετηρίων: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Κατάργηση αποθετηρίου';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να καταργήσετε το \"$name\";';
  }

  @override
  String get adminReposRemove => 'Αφαίρεση';

  @override
  String adminReposSaveFailed(String error) {
    return 'Αποτυχία αποθήκευσης αποθετηρίων: $error';
  }

  @override
  String get adminReposEmpty => 'Δεν έχουν διαμορφωθεί αποθετήρια';

  @override
  String get adminReposEmptySubtitle =>
      'Προσθέστε ένα αποθετήριο για να περιηγηθείτε στις διαθέσιμες προσθήκες';

  @override
  String get adminReposUnnamed => '(ανώνυμος)';

  @override
  String get adminReposEditTitle => 'Επεξεργασία αποθετηρίου';

  @override
  String get adminReposAddTitle => 'Προσθήκη αποθετηρίου';

  @override
  String get adminReposUrl => 'URL αποθετηρίου';

  @override
  String get adminReposNameHint => 'π.χ. Jellyfin Σταθερό';

  @override
  String get adminPluginSettingsInvalidUrl => 'Μη έγκυρη διεύθυνση URL';

  @override
  String get adminGeneralSettingsTitle => 'Γενικές Ρυθμίσεις';

  @override
  String get adminGeneralMetadataLanguage => 'Προτιμώμενη γλώσσα μεταδεδομένων';

  @override
  String get adminGeneralMetadataLanguageHint => 'π.χ. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Προτιμώμενη χώρα μεταδεδομένων';

  @override
  String get adminGeneralMetadataCountryHint => 'π.χ. ΗΠΑ, ΓΕ, Γαλλία';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Συγχρονισμός σάρωσης βιβλιοθήκης';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Όριο κωδικοποίησης παράλληλης εικόνας';

  @override
  String get adminUnknownError => 'Άγνωστο σφάλμα';

  @override
  String get adminBrowse => 'Ξεφυλλίζω';

  @override
  String get adminCloseBrowser => 'Κλείστε το πρόγραμμα περιήγησης';

  @override
  String get adminNetworkingTitle => 'Δικτύωση';

  @override
  String get adminNetworkingRestartWarning =>
      'Οι αλλαγές στις ρυθμίσεις δικτύου ενδέχεται να απαιτούν επανεκκίνηση διακομιστή.';

  @override
  String get adminNetworkingRemoteAccess =>
      'Ενεργοποίηση απομακρυσμένης πρόσβασης';

  @override
  String get adminNetworkingPorts => 'λιμάνια';

  @override
  String get adminNetworkingHttpPort => 'Θύρα HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Θύρα HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Ενεργοποίηση HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Τοπικό δίκτυο';

  @override
  String get adminNetworkingLocalAddresses => 'Διευθύνσεις τοπικού δικτύου';

  @override
  String get adminNetworkingAddressHint => 'π.χ. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Γνωστοί πληρεξούσιοι';

  @override
  String get adminNetworkingProxyHint => 'π.χ. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Λευκή λίστα';

  @override
  String get adminNetworkingBlacklist => 'Προγράφω';

  @override
  String get adminNetworkingAddEntry => 'Προσθήκη καταχώρισης';

  @override
  String get adminBrandingTitle => 'Επωνυμία';

  @override
  String get adminBrandingLoginDisclaimer => 'Αποποίηση ευθυνών σύνδεσης';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML εμφανίζεται κάτω από τη φόρμα σύνδεσης';

  @override
  String get adminBrandingCustomCss => 'Προσαρμοσμένο CSS';

  @override
  String get adminBrandingCustomCssHint =>
      'Εφαρμόστηκε προσαρμοσμένο CSS στη διεπαφή ιστού';

  @override
  String get adminBrandingEnableSplash => 'Ενεργοποίηση εκκίνησης οθόνης';

  @override
  String get adminBrandingSplashUpload => 'Μεταφόρτωση εικόνας';

  @override
  String get adminBrandingSplashUploaded => 'Η οθόνη έναρξης ενημερώθηκε';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Η μεταφόρτωση της οθόνης έναρξης απέτυχε';

  @override
  String get adminBrandingSplashDeleted => 'Η οθόνη έναρξης καταργήθηκε';

  @override
  String get adminBrandingNoSplash => 'Καμία προσαρμοσμένη οθόνη έναρξης';

  @override
  String get adminPlaybackHwAccel => 'Επιτάχυνση υλικού';

  @override
  String get adminPlaybackHwAccelLabel => 'Επιτάχυνση υλικού';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Ενεργοποίηση κωδικοποίησης υλικού';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Ενεργοποίηση αποκωδικοποίησης υλικού για:';

  @override
  String get adminPlaybackQsvDevice => 'Συσκευή QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Ενεργοποίηση του βελτιωμένου αποκωδικοποιητή NVDEC';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Προτίμηση του εγγενούς αποκωδικοποιητή υλικού του συστήματος';

  @override
  String get adminPlaybackColorDepth =>
      'Βάθος χρώματος αποκωδικοποίησης υλικού';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Αποκωδικοποίηση HEVC 10-bit';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Αποκωδικοποίηση VP9 10-bit';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Αποκωδικοποίηση HEVC RExt 8/10-bit';

  @override
  String get adminPlaybackColorDepth12HevcRext =>
      'Αποκωδικοποίηση HEVC RExt 12-bit';

  @override
  String get adminPlaybackHwEncodingSection => 'Κωδικοποίηση με υλικό';

  @override
  String get adminPlaybackAllowHevcEncoding =>
      'Να επιτρέπεται η κωδικοποίηση HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding =>
      'Να επιτρέπεται η κωδικοποίηση AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Ενεργοποίηση του κωδικοποιητή Intel H.264 χαμηλής κατανάλωσης';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Ενεργοποίηση του κωδικοποιητή Intel HEVC χαμηλής κατανάλωσης';

  @override
  String get adminPlaybackToneMapping => 'Χαρτογράφηση τόνων';

  @override
  String get adminPlaybackEnableTonemapping =>
      'Ενεργοποίηση χαρτογράφησης τόνων';

  @override
  String get adminPlaybackEnableVppTonemapping =>
      'Ενεργοποίηση χαρτογράφησης τόνων VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Ενεργοποίηση χαρτογράφησης τόνων VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm =>
      'Αλγόριθμος χαρτογράφησης τόνων';

  @override
  String get adminPlaybackTonemappingMode => 'Λειτουργία χαρτογράφησης τόνων';

  @override
  String get adminPlaybackTonemappingRange => 'Εύρος χαρτογράφησης τόνων';

  @override
  String get adminPlaybackTonemappingDesat => 'Αποκορεσμός χαρτογράφησης τόνων';

  @override
  String get adminPlaybackTonemappingPeak => 'Κορυφή χαρτογράφησης τόνων';

  @override
  String get adminPlaybackTonemappingParam => 'Παράμετρος χαρτογράφησης τόνων';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Φωτεινότητα χαρτογράφησης τόνων VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Αντίθεση χαρτογράφησης τόνων VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Προρυθμίσεις και ποιότητα';

  @override
  String get adminPlaybackEncoderPreset => 'Προρύθμιση κωδικοποιητή';

  @override
  String get adminPlaybackH264Crf => 'CRF κωδικοποίησης H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF κωδικοποίησης H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Μέθοδος αποδιαπλοκής';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Διπλασιασμός του ρυθμού καρέ κατά την αποδιαπλοκή';

  @override
  String get adminPlaybackAudioSection => 'Ήχος';

  @override
  String get adminPlaybackEnableAudioVbr =>
      'Ενεργοποίηση κωδικοποίησης ήχου VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Ενίσχυση μείξης ήχου';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Αλγόριθμος στερεοφωνικής μείξης';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Μέγιστο μέγεθος ουράς πολυπλεξίας';

  @override
  String get adminPlaybackAutoOption => 'Αυτόματο';

  @override
  String get adminPlaybackEncoding => 'Κωδικοποίηση';

  @override
  String get adminPlaybackEncodingThreads => 'Κωδικοποίηση νημάτων';

  @override
  String get adminPlaybackFallbackFont =>
      'Ενεργοποίηση εναλλακτικής γραμματοσειράς';

  @override
  String get adminPlaybackFallbackFontPath =>
      'Εναλλακτική διαδρομή γραμματοσειράς';

  @override
  String get adminPlaybackStreaming => 'Ροή';

  @override
  String get adminResumeVideo => 'Βίντεο';

  @override
  String get adminResumeAudiobooks => 'Ηχητικά βιβλία';

  @override
  String get adminResumeMinAudiobookPct =>
      'Ελάχιστο ποσοστό βιογραφικού ήχου βιβλίου';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Μέγιστο ποσοστό βιογραφικού ήχου βιβλίου';

  @override
  String get adminStreamingBitrateLimit =>
      'Όριο ρυθμού bit απομακρυσμένου πελάτη (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Αφήστε κενό ή 0 για απεριόριστο';

  @override
  String get adminTrickplayHwAccel => 'Ενεργοποίηση επιτάχυνσης υλικού';

  @override
  String get adminTrickplayHwEncoding => 'Ενεργοποίηση κωδικοποίησης υλικού';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Ενεργοποίηση εξαγωγής μόνο πλαισίου κλειδιού';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Ταχύτερη αλλά χαμηλότερη ακρίβεια';

  @override
  String get adminTrickplayNonBlocking => 'Μη Αποκλεισμός';

  @override
  String get adminTrickplayBlocking => 'Μπλοκάρισμα';

  @override
  String get adminTrickplayPriorityHigh => 'Ψηλά';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Πάνω από το κανονικό';

  @override
  String get adminTrickplayPriorityNormal => 'Κανονικός';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Κάτω από το κανονικό';

  @override
  String get adminTrickplayPriorityIdle => 'Αεργος';

  @override
  String get adminTrickplayImageSettings => 'Ρυθμίσεις εικόνας';

  @override
  String get adminTrickplayInterval => 'Διάστημα (ms)';

  @override
  String get adminTrickplayIntervalSubtitle => 'Πόσο συχνά γίνεται λήψη καρέ';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Πλάτη pixel διαχωρισμένα με κόμματα (π.χ. 320)';

  @override
  String get adminTrickplayQuality => 'Ποιότητα';

  @override
  String get adminTrickplayQScale => 'Κλίμακα ποιότητας';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Χαμηλότερες τιμές = καλύτερη ποιότητα, μεγαλύτερα αρχεία';

  @override
  String get adminTrickplayJpegQuality => 'Ποιότητα JPEG';

  @override
  String get adminTrickplayProcessing => 'Επεξεργασία';

  @override
  String get adminTasksEmpty => 'Δεν βρέθηκαν προγραμματισμένες εργασίες';

  @override
  String get adminTasksNoFilterMatch =>
      'Καμία εργασία δεν ταιριάζει με το τρέχον φίλτρο';

  @override
  String get adminTaskCancelling => 'Ακύρωση...';

  @override
  String get adminTaskRunning => 'Τρέξιμο...';

  @override
  String get adminTaskNeverRun => 'Μην τρέχετε ποτέ';

  @override
  String get adminTaskStop => 'Διακοπή';

  @override
  String get adminRunningTasks => 'Εργασίες σε εξέλιξη';

  @override
  String get adminTaskRun => 'Τρέξιμο';

  @override
  String get adminTaskDetailLastExecution => 'Τελευταία Εκτέλεση';

  @override
  String get adminTaskDetailStarted => 'Ξεκίνησε';

  @override
  String get adminTaskDetailEnded => 'Τελείωσε';

  @override
  String get adminTaskDetailDuration => 'Διάρκεια';

  @override
  String get adminTaskDetailErrorLabel => 'Σφάλμα:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Καθημερινά στο $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Κάθε $day στο $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Κάθε $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Κατά την εκκίνηση της εφαρμογής';

  @override
  String get adminTaskTriggerTypeDaily => 'Καθημερινά';

  @override
  String get adminTaskTriggerTypeWeekly => 'Εβδομαδιαίος';

  @override
  String get adminTaskTriggerTypeInterval => 'Σε ένα διάστημα';

  @override
  String get adminTaskTriggerIntervalLabel => 'Διάστημα';

  @override
  String get adminTaskTriggerEveryHour => 'Κάθε ώρα';

  @override
  String get adminTaskTriggerEvery6Hours => 'Κάθε 6 ώρες';

  @override
  String get adminTaskTriggerEvery12Hours => 'Κάθε 12 ώρες';

  @override
  String get adminTaskTriggerEvery24Hours => 'Κάθε 24 ώρες';

  @override
  String get adminTaskTriggerEvery2Days => 'Κάθε 2 μέρες';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ώρες',
      one: '1 ώρα',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Φορά';

  @override
  String get adminTaskTriggerNoLimit => 'Κανένα όριο';

  @override
  String get adminActivityJustNow => 'Μόλις τώρα';

  @override
  String get adminActivityLastHour => 'Τελευταία ώρα';

  @override
  String get adminActivityToday => 'Σήμερα';

  @override
  String get adminActivityYesterday => 'Εχθές';

  @override
  String get adminActivityOlder => 'Πιο παλιά';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d πριν';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h πριν';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '${minutes}m πριν';
  }

  @override
  String get adminActivityNow => 'τώρα';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutesλ';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hoursω';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$daysη';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Διαμορφώστε τη δημιουργία εικόνων trickplay για μικρογραφίες προεπισκόπησης αναζήτησης.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Δημόσια θύρα HTTPS';

  @override
  String get adminNetworkingBaseUrl => 'Βασική διεύθυνση URL';

  @override
  String get adminNetworkingBaseUrlHint => 'π.χ. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Δημόσια θύρα HTTP';

  @override
  String get adminNetworkingRequireHttps => 'Απαίτηση HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Ανακατεύθυνση όλων των απομακρυσμένων αιτημάτων σε HTTPS. Δεν έχει καμία επίδραση αν ο διακομιστής δεν διαθέτει έγκυρο πιστοποιητικό.';

  @override
  String get adminNetworkingCertPassword => 'Κωδικός πρόσβασης πιστοποιητικού';

  @override
  String get adminNetworkingIpSettings => 'Ρυθμίσεις IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Ενεργοποίηση IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Ενεργοποίηση IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Ενεργοποίηση αυτόματης αντιστοίχισης θυρών';

  @override
  String get adminNetworkingLocalSubnets => 'Δίκτυα LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Λίστα διευθύνσεων IP ή υποδικτύων CIDR, χωρισμένων με κόμμα ή ανά γραμμή, που θεωρούνται μέρος του τοπικού δικτύου.';

  @override
  String get adminNetworkingPublishedUris => 'Δημοσιευμένα URI διακομιστή';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Αντιστοιχίστε ένα υποδίκτυο ή μια διεύθυνση σε δημοσιευμένο URL, π.χ. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Διαδρομή πιστοποιητικού';

  @override
  String get adminNetworkingRemoteIpFilter => 'Φίλτρο απομακρυσμένου IP';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Απομακρυσμένο φίλτρο IP';

  @override
  String get adminPlaybackVaapiDevice => 'Συσκευή VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = αυτόματο';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Διαδρομή θερμοκρασίας διακωδικοποίησης';

  @override
  String get adminPlaybackSegmentDeletion =>
      'Να επιτρέπεται η διαγραφή τμήματος';

  @override
  String get adminPlaybackSegmentKeep => 'Διατήρηση τμήματος (δευτερόλεπτα)';

  @override
  String get adminPlaybackThrottleBuffering => 'Ρυθμιστικό γκάζι';

  @override
  String get adminPlaybackThrottleDelay =>
      'Καθυστέρηση περιορισμού (δευτερόλεπτα)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Να επιτρέπεται η εξαγωγή υπότιτλων κατά την αναπαραγωγή';

  @override
  String get adminResumeMinPct => 'Ελάχιστο ποσοστό βιογραφικού';

  @override
  String get adminResumeMinPctSubtitle =>
      'Για να αποθηκευτεί η πρόοδος, το περιεχόμενο πρέπει να αναπαραχθεί πέρα από αυτό το ποσοστό';

  @override
  String get adminResumeMaxPct => 'Μέγιστο ποσοστό βιογραφικού';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Μετά από αυτό το ποσοστό, το περιεχόμενο θεωρείται ότι έχει παιχτεί πλήρως';

  @override
  String get adminResumeMinDuration =>
      'Ελάχιστη διάρκεια βιογραφικού (δευτερόλεπτα)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Αντικείμενα μικρότερα από αυτό δεν μπορούν να συνεχιστούν';

  @override
  String get adminTrickplayScanBehavior => 'Συμπεριφορά σάρωσης';

  @override
  String get adminTrickplayProcessPriority => 'Προτεραιότητα διαδικασίας';

  @override
  String get adminTrickplayTileWidth => 'Πλάτος πλακιδίων';

  @override
  String get adminTrickplayTileHeight => 'Ύψος πλακιδίων';

  @override
  String get adminTrickplayProcessThreads => 'Νήματα επεξεργασίας';

  @override
  String get adminTrickplayWidthResolutions => 'Αναλύσεις πλάτους';

  @override
  String get adminMetadataDefault => 'Αθέτηση';

  @override
  String get adminMetadataContentTypeUpdated =>
      'Ο τύπος περιεχομένου ενημερώθηκε';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Αποτυχία ενημέρωσης τύπου περιεχομένου: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold =>
      'Κατώφλι αργής απόκρισης (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Ενεργοποίηση προειδοποιήσεων αργής απόκρισης';

  @override
  String get adminGeneralQuickConnect => 'Ενεργοποίηση του Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Διακομιστής';

  @override
  String get adminGeneralSectionMetadata => 'Μεταδεδομένα';

  @override
  String get adminGeneralSectionPaths => 'Διαδρομές';

  @override
  String get adminGeneralSectionPerformance => 'Επιδόσεις';

  @override
  String get adminGeneralCachePath => 'Διαδρομή προσωρινής μνήμης';

  @override
  String get adminGeneralMetadataPath => 'Διαδρομή μεταδεδομένων';

  @override
  String get adminGeneralServerName => 'Όνομα διακομιστή';

  @override
  String get adminGeneralDisplayLanguage => 'Προτιμώμενη γλώσσα εμφάνισης';

  @override
  String get adminSettingsLoadFailed => 'Αποτυχία φόρτωσης ρυθμίσεων';

  @override
  String get adminDiscover => 'Ανακαλύπτω';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Αποτυχία ενημέρωσης αντιστοιχίσεων: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Χρονικό όριο: $duration';
  }

  @override
  String get folders => 'Φάκελοι';

  @override
  String get libraries => 'Βιβλιοθήκες';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'Το SyncPlay απενεργοποιήθηκε';

  @override
  String get syncPlayDisabledMessage =>
      'Ενεργοποιήστε το SyncPlay στις Ρυθμίσεις για να χρησιμοποιήσετε τη συγχρονισμένη αναπαραγωγή.';

  @override
  String get syncPlayServerUnsupportedTitle =>
      'Ο διακομιστής δεν υποστηρίζεται';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'Το SyncPlay απαιτεί διακομιστή Jellyfin. Ο τρέχων διακομιστής δεν το υποστηρίζει.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Ομάδα';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay ομάδα';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# συμμετέχοντες',
      one: '# συμμετέχων',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Αγνοήστε την αναμονή';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Μην κρατάτε ψηλά την ομάδα ενώ αυτή η συσκευή βρίσκεται σε προσωρινή μνήμη';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Συνεχίστε τοπικά χωρίς να περιμένετε αργά μέλη';

  @override
  String get syncPlayRepeat => 'Επαναλαμβάνω';

  @override
  String get syncPlayRepeatOne => 'Ενας';

  @override
  String get syncPlayShuffleModeShuffled => 'Ανακατεμένα';

  @override
  String get syncPlayShuffleModeSorted => 'Ταξινομημένο';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Συγχρονισμός της τρέχουσας ουράς αναπαραγωγής';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Αντικαταστήστε την ουρά ομάδας με αυτό που παίζει τοπικά';

  @override
  String get syncPlayLeaveGroup => 'Αποχώρηση από την ομάδα';

  @override
  String get syncPlayGroupQueue => 'Ομαδική ουρά';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Αντικείμενο $index';
  }

  @override
  String get syncPlayPlayNow => 'Αναπαραγωγή τώρα';

  @override
  String get syncPlayCreateNewGroup => 'Δημιουργήστε μια νέα ομάδα';

  @override
  String get syncPlayGroupName => 'Όνομα ομάδας';

  @override
  String get syncPlayDefaultGroupName => 'Η ομάδα μου SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Δημιουργία ομάδας';

  @override
  String get syncPlayAvailableGroups => 'Διαθέσιμες ομάδες';

  @override
  String get syncPlayNoGroupsAvailable => 'Δεν υπάρχουν διαθέσιμες ομάδες';

  @override
  String get syncPlayJoinGroupQuestion => 'Εγγραφείτε στην ομάδα SyncPlay;';

  @override
  String get syncPlayJoinGroupWarning =>
      'Η συμμετοχή σε μια ομάδα SyncPlay μπορεί να αντικαταστήσει την τρέχουσα ουρά αναπαραγωγής. Συνεχίζω;';

  @override
  String get syncPlayJoin => 'Ενώνω';

  @override
  String get syncPlayStateIdle => 'Αεργος';

  @override
  String get syncPlayStateWaiting => 'Αναμονή';

  @override
  String get syncPlayStatePaused => 'Σε παύση';

  @override
  String get syncPlayStatePlaying => 'Αναπαράγεται';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return 'Ο $userName έγινε μέλος της ομάδας SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName αριστερά από την ομάδα SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Δεν επιτρέπεται η πρόσβαση SyncPlay';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Δεν έχετε πρόσβαση σε ένα ή περισσότερα στοιχεία σε αυτήν την ομάδα SyncPlay. Ζητήστε από τον κάτοχο της ομάδας να επαληθεύσει τα δικαιώματα βιβλιοθήκης ή να επιλέξει διαφορετική ουρά.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Συγχρονισμός αναπαραγωγής με $groupName';
  }

  @override
  String get voiceSearchUnavailable =>
      'Η φωνητική αναζήτηση δεν είναι διαθέσιμη.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Το βίντεο δεν ξεκίνησε';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Αυτό το βίντεο Dolby Vision δεν ξεκίνησε σε αυτήν τη συσκευή. Να γίνει νέα προσπάθεια με μια έκδοση φτιαγμένη για αυτήν τη συσκευή;';

  @override
  String get retryWithTranscode => 'Αναπαραγωγή συμβατής έκδοσης';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Δεν υποστηρίζεται';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Αυτή η συσκευή δεν μπορεί να προβάλει απευθείας Dolby Vision. Αναπαραγάγετε το βίντεο σε HDR10 ή αναπαραγάγετε μια έκδοση φτιαγμένη για αυτήν τη συσκευή.';

  @override
  String get rememberMyChoice => 'Θυμηθείτε την επιλογή μου';

  @override
  String get playHdr10Fallback => 'Αναπαραγωγή με εναλλακτική επιλογή HDR10';

  @override
  String get requestTranscode => 'Αναπαραγωγή συμβατής έκδοσης';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Βρέθηκαν # σειρές',
      one: 'Βρέθηκε # σειρά',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Δείτε όλα';

  @override
  String get noItems => 'Δεν υπάρχουν στοιχεία';

  @override
  String get switchUser => 'Εναλλαγή χρήστη';

  @override
  String get remoteControl => 'Τηλεχειριστήριο';

  @override
  String get mediaBarLoading => 'Φόρτωση γραμμής πολυμέσων...';

  @override
  String get mediaBarError => 'Η φόρτωση της γραμμής πολυμέσων απέτυχε';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Συνδέθηκε στο διαδίκτυο, αλλά ο τρέχων διακομιστής δεν είναι διαθέσιμος.';

  @override
  String get offlineNoInternet =>
      'Είστε εκτός σύνδεσης. Διατίθεται μόνο περιεχόμενο λήψης.';

  @override
  String get offlineFileNotAvailable => 'Το αρχείο δεν είναι διαθέσιμο';

  @override
  String get offlineSwitchServer => 'Εναλλαγή διακομιστή';

  @override
  String get offlineSavedMedia => 'Αποθηκευμένα μέσα';

  @override
  String get offlineBannerTitle => 'Είστε εκτός σύνδεσης';

  @override
  String get offlineBannerSubtitle => 'Εμφανίζονται οι λήψεις σας';

  @override
  String get offlineBannerAction => 'Λήψεις';

  @override
  String get serverUnreachableBannerTitle =>
      'Δεν είναι δυνατή η σύνδεση με τον διακομιστή σας';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Αναπαραγωγή από τις λήψεις μέχρι να επανέλθει';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Απομακρυσμένη αναπαραγωγή';

  @override
  String castControlFailed(String error) {
    return 'Ο έλεγχος μετάδοσης απέτυχε: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Στοιχεία ελέγχου';
  }

  @override
  String get castDeviceVolume => 'Ένταση συσκευής';

  @override
  String get castVolumeUnavailable => 'Δυσεύρετος';

  @override
  String castStopKind(String kind) {
    return 'Διακοπή $kind';
  }

  @override
  String get audioLabel => 'Ήχος';

  @override
  String get subtitlesLabel => 'Υπότιτλοι';

  @override
  String get pinConfirmTitle => 'Επιβεβαίωση PIN';

  @override
  String get pinSetTitle => 'Ορισμός PIN';

  @override
  String get pinEnterTitle => 'Εισαγάγετε το PIN';

  @override
  String get pinReenterToConfirm =>
      'Εισαγάγετε ξανά το PIN σας για επιβεβαίωση';

  @override
  String pinEnterNDigit(int length) {
    return 'Εισαγάγετε ένα ψηφίο PIN $length';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Εισαγάγετε το $length-ψηφίο PIN σας';
  }

  @override
  String get pinIncorrect => 'Λανθασμένο PIN';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'Τα PIN δεν ταιριάζουν';

  @override
  String get pinForgot => 'Ξεχάσατε το PIN;';

  @override
  String get pinClear => 'Εκκαθάριση';

  @override
  String get pinBackspace => 'Διαγραφή';

  @override
  String get quickConnectAuthorized => 'Εγκρίθηκε το αίτημα Quick Connect.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Ο κωδικός Quick Connect δεν είναι έγκυρος ή έχει λήξει.';

  @override
  String get quickConnectNotSupported =>
      'Το Quick Connect δεν υποστηρίζεται σε αυτόν τον διακομιστή.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Απέτυχε η εξουσιοδότηση του κωδικού Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Το Quick Connect είναι απενεργοποιημένο σε αυτόν τον διακομιστή.';

  @override
  String get quickConnectForbidden =>
      'Ο λογαριασμός σας δεν μπορεί να εξουσιοδοτήσει αυτό το αίτημα Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Ο κωδικός Quick Connect δεν βρέθηκε. Δοκιμάστε έναν νέο κωδικό.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Το Quick Connect απέτυχε: $message';
  }

  @override
  String get quickConnectEnterCode => 'Εισαγάγετε κωδικό';

  @override
  String get quickConnectAuthorize => 'Εξουσιοδοτώ';

  @override
  String remoteCommandFailed(String error) {
    return 'Η εντολή απέτυχε: $error';
  }

  @override
  String get remoteControlTitle => 'Τηλεχειριστήριο';

  @override
  String get remoteFailedToLoadSessions => 'Αποτυχία φόρτωσης συνεδριών';

  @override
  String get remoteNoSessions => 'Δεν υπάρχουν ελεγχόμενες συνεδρίες';

  @override
  String get remoteStartPlayback => 'Ξεκινήστε την αναπαραγωγή σε άλλη συσκευή';

  @override
  String get unknownUser => 'Αγνωστος';

  @override
  String get unknownItem => 'Αγνωστος';

  @override
  String get remoteNothingPlaying => 'Δεν παίζει τίποτα σε αυτή τη συνεδρία';

  @override
  String get castingStarted => 'Η μετάδοση ξεκίνησε σε επιλεγμένη συσκευή';

  @override
  String castingFailed(String error) {
    return 'Αποτυχία έναρξης μετάδοσης: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Δεν υπάρχουν διαθέσιμες συσκευές απομακρυσμένης αναπαραγωγής.';

  @override
  String get noRemoteDevicesIos =>
      'Δεν υπάρχουν διαθέσιμες συσκευές απομακρυσμένης αναπαραγωγής.\n\nΣε iOS, οι στόχοι AirPlay ενδέχεται να μην είναι διαθέσιμοι στον προσομοιωτή.';

  @override
  String get trackActionPlayNext => 'Αναπαραγωγή επόμενου';

  @override
  String get trackActionAddToQueue => 'Προσθήκη στην ουρά';

  @override
  String get trackActionAddToPlaylist => 'Προσθήκη στη λίστα αναπαραγωγής';

  @override
  String get trackActionCancelDownload => 'Ακύρωση λήψης';

  @override
  String get trackActionDeleteFromPlaylist =>
      'Διαγραφή από τη λίστα αναπαραγωγής';

  @override
  String get trackActionMoveUp => 'Μετακίνηση προς τα επάνω';

  @override
  String get trackActionMoveDown => 'Μετακίνηση προς τα κάτω';

  @override
  String get trackActionRemoveFromFavorites => 'Αφαίρεση από τα Αγαπημένα';

  @override
  String get trackActionAddToFavorites => 'Προσθήκη στα Αγαπημένα';

  @override
  String get trackActionGoToAlbum => 'Μετάβαση στο Άλμπουμ';

  @override
  String get trackActionGoToArtist => 'Μεταβείτε στον Καλλιτέχνη';

  @override
  String trackActionDownloading(String name) {
    return 'Λήψη $name...';
  }

  @override
  String get trackActionDeletedFile => 'Διαγράφηκε το ληφθέν αρχείο';

  @override
  String get trackActionDeleteFileFailed =>
      'Δεν ήταν δυνατή η διαγραφή του ληφθέντος αρχείου';

  @override
  String get shuffleBy => 'Ανακάτεμα από';

  @override
  String get shuffleSelectLibrary => 'Επιλέξτε Βιβλιοθήκη';

  @override
  String get shuffleSelectGenre => 'Επιλέξτε Είδος';

  @override
  String get shuffleLibrary => 'Βιβλιοθήκη';

  @override
  String get shuffleGenre => 'Είδος';

  @override
  String get shuffleNoLibraries =>
      'Δεν υπάρχουν διαθέσιμες συμβατές βιβλιοθήκες.';

  @override
  String get shuffleNoGenres =>
      'Δεν βρέθηκαν είδη για αυτήν τη λειτουργία τυχαίας αναπαραγωγής.';

  @override
  String get posterDisplayTitle => 'Προβολή';

  @override
  String get posterImageType => 'Τύπος εικόνας';

  @override
  String get imageTypePoster => 'Αφίσα';

  @override
  String get imageTypeThumbnail => 'Μικρογραφία';

  @override
  String get imageTypeBanner => 'Σημαία';

  @override
  String get playlistAddFailed => 'Αποτυχία προσθήκης στη λίστα αναπαραγωγής';

  @override
  String get playlistCreateFailed => 'Η δημιουργία λίστας αναπαραγωγής απέτυχε';

  @override
  String get playlistNew => 'Νέα λίστα αναπαραγωγής';

  @override
  String get playlistCreate => 'Δημιουργώ';

  @override
  String get playlistCreateNew => 'Δημιουργία νέας λίστας αναπαραγωγής';

  @override
  String get playlistNoneFound => 'Δεν βρέθηκαν λίστες αναπαραγωγής';

  @override
  String get addToPlaylist => 'Προσθήκη στη λίστα αναπαραγωγής';

  @override
  String get lyricsNotAvailable => 'Δεν υπάρχουν διαθέσιμοι στίχοι';

  @override
  String get upNext => 'Επόμενο';

  @override
  String get playNext => 'Αναπαραγωγή επόμενου';

  @override
  String get stillWatchingContent =>
      'Η αναπαραγωγή έχει διακοπεί. Παρακολουθείς ακόμα;';

  @override
  String get stillWatchingStop => 'Διακοπή';

  @override
  String get stillWatchingContinue => 'Συνεχίζω';

  @override
  String skipSegment(String segment) {
    return 'Παράλειψη $segment';
  }

  @override
  String get liveTv => 'Ζωντανή τηλεόραση';

  @override
  String get continueWatchingAndNextUp =>
      'Συνεχίστε την παρακολούθηση & Επόμενο';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Λήψη $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Λήψη $fileName';
  }

  @override
  String get nextEpisode => 'Επόμενο Επεισόδιο';

  @override
  String get moreFromThisSeason => 'Περισσότερα από αυτή τη σεζόν';

  @override
  String get playerTooltipPlaybackSpeed => 'Ταχύτητα αναπαραγωγής';

  @override
  String get playerTooltipCastControls => 'Χειριστήρια Cast';

  @override
  String get playerTooltipPlaybackQuality => 'Ρυθμός bit';

  @override
  String get playerTooltipEnterFullscreen => 'Μπείτε σε πλήρη οθόνη';

  @override
  String get playerTooltipExitFullscreen => 'Έξοδος από πλήρη οθόνη';

  @override
  String get playerTooltipFloatOnTop => 'Να εμφανίζεται στην επιφάνεια';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Απενεργοποιήστε το float στην κορυφή';

  @override
  String get playerTooltipLockLandscape => 'Τοπίο κλειδαριάς';

  @override
  String get playerTooltipUnlockOrientation => 'Επιτρέψτε την περιστροφή';

  @override
  String get playerTooltipPrevious => 'Προηγούμενο';

  @override
  String get playerTooltipSeekBack => 'Αναζητήστε πίσω';

  @override
  String get playerTooltipSeekForward => 'Αναζητήστε μπροστά';

  @override
  String get contextMenuMarkWatched => 'Επισήμανση ως παρακολούθησης';

  @override
  String get contextMenuMarkUnwatched => 'Επισήμανση ως απαρατήρητος';

  @override
  String get contextMenuAddToFavorites => 'Προσθήκη στα Αγαπημένα';

  @override
  String get contextMenuRemoveFromFavorites => 'Αφαίρεση από τα Αγαπημένα';

  @override
  String get contextMenuGoToSeries => 'Μεταβείτε στη σειρά';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Απόκρυψη από τη Συνέχιση παρακολούθησης';

  @override
  String get contextMenuHideFromNextUp => 'Απόκρυψη από τα Επόμενα';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Προσθήκη σε συλλογή';

  @override
  String get settingsAdministrationSubtitle =>
      'Πρόσβαση στον πίνακα διαχείρισης διακομιστή';

  @override
  String get settingsAccountSecurity => 'Λογαριασμός & Ασφάλεια';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Έλεγχος ταυτότητας, κωδικός PIN και γονικοί έλεγχοι';

  @override
  String get settingsPersonalization => 'Εξατομίκευση';

  @override
  String get settingsPersonalizationSubtitle =>
      'Θέμα, πλοήγηση, αρχικές σειρές και ορατότητα βιβλιοθήκης';

  @override
  String get settingsDynamicContent => 'Δυναμικό περιεχόμενο';

  @override
  String get settingsDynamicContentSubtitle =>
      'Γραμμή πολυμέσων και οπτικές επικαλύψεις';

  @override
  String get settingsPlaybackSyncplay => 'Αναπαραγωγή & SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Ρυθμίσεις ήχου/βίντεο, υπότιτλοι, λήψεις και στοιχεία ελέγχου SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Συγχρονισμός ρυθμίσεων, «Ανακαλύπτω», αξιολογήσεις και πολλά άλλα';

  @override
  String get settingsAboutSubtitle =>
      'Έκδοση εφαρμογής, νομικές πληροφορίες και πιστώσεις';

  @override
  String get settingsAuthenticationSection => 'ΠΙΣΤΟΠΟΙΗΣΗ';

  @override
  String get settingsSortServersBy => 'Ταξινόμηση διακομιστών κατά';

  @override
  String get settingsLastUsed => 'Τελευταία χρήση';

  @override
  String get settingsAlphabetical => 'Αλφαβητικός';

  @override
  String get settingsConnectionSection => 'ΣΥΝΔΕΣΗ';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Να επιτρέπονται τα αυτο-υπογεγραμμένα πιστοποιητικά';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Εμπιστοσύνη σε διακομιστές που χρησιμοποιούν αυτο-υπογεγραμμένα πιστοποιητικά TLS ή πιστοποιητικά ιδιωτικής CA. Ενεργοποιήστε το μόνο για διακομιστές που ελέγχετε εσείς. Απενεργοποιεί την επαλήθευση πιστοποιητικών για όλες τις συνδέσεις.';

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
  String get settingsPrivacyAndSafetySection => 'ΑΠΟΡΡΗΤΟ ΚΑΙ ΑΣΦΑΛΕΙΑ';

  @override
  String get settingsBlockedRatings => 'Αποκλεισμένες αξιολογήσεις';

  @override
  String get settingsGeneralStyle => 'Γενικό Στυλ';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Θεματικά στοιχεία, φόντα και δείκτες παρακολούθησης';

  @override
  String get settingsDetailsScreen => 'Οθόνη λεπτομερειών';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Στυλ, θόλωμα φόντου και συμπεριφορά καρτελών';

  @override
  String get settingsHomePage => 'Αρχική Σελίδα';

  @override
  String get settingsHomePageSubtitle =>
      'Ενότητες, τύποι εικόνων, επικαλύψεις και προεπισκοπήσεις πολυμέσων';

  @override
  String get settingsLibrariesSubtitle =>
      'Ορατότητα βιβλιοθήκης, προβολή φακέλου και συμπεριφορά πολλών διακομιστών';

  @override
  String get settingsTwentyFourHourClock => '24ωρο ρολόι';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Χρησιμοποιήστε τη μορφοποίηση ώρας 24 ωρών όπου κι αν εμφανίζεται το ρολόι';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Εμφάνιση του κουμπιού τυχαίας αναπαραγωγής στη γραμμή πλοήγησης';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Εμφάνιση του κουμπιού ειδών στη γραμμή πλοήγησης';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Εμφάνιση του κουμπιού αγαπημένων στη γραμμή πλοήγησης';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Εμφάνιση του κουμπιού βιβλιοθήκες στη γραμμή πλοήγησης';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Εμφάνιση του κουμπιού «Ανακαλύπτω» στη γραμμή πλοήγησης';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Πάντα εμφάνιση των ετικετών κειμένου στην επάνω γραμμή πλοήγησης';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Εναλλαγή ορατότητας αρχικής σελίδας ανά βιβλιοθήκη. Επανεκκινήστε το Moon TV για να τεθούν σε ισχύ οι αλλαγές.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Γραμμή πολυμέσων και τοπικές προεπισκοπήσεις';

  @override
  String get settingsVisualOverlays => 'Οπτικές επικαλύψεις';

  @override
  String get settingsSeasonalSurprise => 'Εποχιακή Έκπληξη';

  @override
  String get settingsMetadataAndRatings => 'Μεταδεδομένα & Βαθμολογίες';

  @override
  String get settingsPluginScreenDescription =>
      'Το Moonbase παρέχει ενσωματώσεις από την πλευρά του διακομιστή, συμπεριλαμβανομένων πρόσθετων πηγών αξιολόγησης, αιτημάτων μέσω του «Ανακαλύπτω» και συγχρονισμένων προτιμήσεων.';

  @override
  String get settingsOfflineDownloads => 'Λήψεις εκτός σύνδεσης';

  @override
  String get useNativeEmulator => 'Native Emulation';

  @override
  String get useNativeEmulatorSubtitle =>
      'Παίξτε παιχνίδια με εγγενείς πυρήνες αντί για το πρόγραμμα αναπαραγωγής ιστού EmulatorJS';

  @override
  String get emulatorCores => 'Πυρήνες Εξομοιωτή';

  @override
  String get emulatorCoresSubtitle =>
      'Λήψη συστημάτων για την εκτέλεση παιχνιδιών σε εγγενή μορφή';

  @override
  String get emulatorCoresDescription =>
      'Επιλέξτε ποια συστήματα θέλετε να εγκαταστήσετε. Οι πυρήνες παρέχονται από το project libretro και επιτρέπουν την εκτέλεση των παιχνιδιών σε εγγενή περιβάλλον αντί για το περιβάλλον ενός προγράμματος περιήγησης.';

  @override
  String get emulatorCoreDownloading => 'Λήψη';

  @override
  String get emulatorCoreUnavailable =>
      'Δεν είναι διαθέσιμο για αυτή τη συσκευή';

  @override
  String get emulatorCoreDownloadFailed =>
      'Δεν ήταν δυνατή η λήψη του πυρήνα. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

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
  String get downloadedGames => 'Ληφθέντα Παιχνίδια';

  @override
  String get downloadedGamesSubtitle =>
      'Απελευθερώστε χώρο που καταλαμβάνουν τα αρχεία παιχνιδιών';

  @override
  String get downloadedGamesDescription =>
      'Τα παιχνίδια αντιγράφονται σε αυτή τη συσκευή πριν ξεκινήσει η αναπαραγωγή τους. Διαγράψτε αυτά που έχετε ολοκληρώσει για να ελευθερώσετε χώρο. Τα αποθηκευμένα δεδομένα διατηρούνται στον διακομιστή και δεν διαγράφονται.';

  @override
  String get downloadedGamesEmpty =>
      'Δεν έχει γίνει λήψη κανένα παιχνιδιού σε αυτή τη συσκευή μέχρι στιγμής.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count παιχνίδια, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Διαγραφή Όλων';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Θέλετε να διαγράψετε το $title από αυτή τη συσκευή; Θα γίνει εκ νέου λήψη την επόμενη φορά που θα το αναπαράγετε.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Θέλετε να διαγράψετε όλα τα παιχνίδια που έχετε κατεβάσει από αυτή τη συσκευή; Θα γίνουν εκ νέου λήψη την επόμενη φορά που θα τα παίξετε.';

  @override
  String get settingsHigh => 'Ψηλά';

  @override
  String get settingsLow => 'Χαμηλός';

  @override
  String get settingsCustomPath => 'Προσαρμοσμένη διαδρομή';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Εισαγάγετε τη διαδρομή του φακέλου λήψης';

  @override
  String get settingsConcurrentDownloads => 'Ταυτόχρονες λήψεις';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Μέγιστος αριθμός στοιχείων για λήψη ταυτόχρονα.';

  @override
  String get settingsAppInfo => 'ΠΛΗΡΟΦΟΡΙΕΣ ΕΦΑΡΜΟΓΗΣ';

  @override
  String get settingsJoinDiscord => 'Εγγραφείτε Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Συζήτηση με την κοινότητα';

  @override
  String get settingsJoinTheDiscord => 'Εγγραφείτε στο Discord';

  @override
  String get settingsSupportMoonfin => 'Υποστήριξη Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Δωρίστε έναν καφέ στον προγραμματιστή';

  @override
  String get settingsLegal => 'ΝΟΜΙΚΟΣ';

  @override
  String get settingsLicenses => 'Άδειες';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Ειδοποιήσεις άδειας ανοιχτού κώδικα';

  @override
  String get settingsPrivacyPolicy => 'Πολιτική Απορρήτου';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Πώς χειρίζεται ο Moon TV τα δεδομένα σας';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Ελέγξτε για Ενημερώσεις';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Ελέγξτε για την πιο πρόσφατη έκδοση Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Με την υποστήριξη του Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ειδοποιήσεις άδειας',
      one: '# ειδοποίηση άδειας',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Τυχαία αναπαραγωγή φίλτρου τύπου περιεχομένου';

  @override
  String get settingsVideoPlaybackPreferences =>
      'Προτιμήσεις αναπαραγωγής βίντεο';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Βασική μηχανή βίντεο και ρυθμίσεις ποιότητας ροής';

  @override
  String get settingsAudioPreferences => 'Προτιμήσεις ήχου';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Επιλογές κομματιών ήχου, επεξεργασίας και διέλευσης';

  @override
  String get settingsAutomationAndQueue => 'Αυτοματισμός & Ουρά';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Αυτοματοποιημένη αναπαραγωγή και αλληλουχία';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Ποιότητα λήψης, όρια αποθηκευτικού χώρου και μέγεθος ουράς';

  @override
  String get settingsSyncplaySubtitle =>
      'Λογική συγχρονισμού για ομαδικές συνεδρίες';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Εξειδικευμένα χαρακτηριστικά αναπαραγωγής. Χρησιμοποιήστε το με προσοχή, καθώς ορισμένες επιλογές μπορεί να προκαλέσουν προβλήματα αναπαραγωγής';

  @override
  String get settingsSkipIntrosAndOutros => 'Παράλειψη εισαγωγών και εξόδων;';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown =>
      'Αντίστροφη μέτρηση τμήματος πολυμέσων';

  @override
  String get settingsProgressBar => 'Γραμμή προόδου';

  @override
  String get settingsTimer => 'Χρονόμετρο';

  @override
  String get settingsBoth => 'Και οι δύο';

  @override
  String get settingsNone => 'Κανένα';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Προτροπή χρήστη';

  @override
  String get settingsSkip => 'Παραλείπω';

  @override
  String get settingsDoNothing => 'Μην κάνετε τίποτα';

  @override
  String get settingsMaxBitrateDescription =>
      'Περιορίστε τον ρυθμό μετάδοσης bit της ροής. Ό,τι είναι πάνω από αυτό το όριο θα μετατραπεί ώστε να χωράει.';

  @override
  String get settingsMaxResolutionDescription =>
      'Περιορίστε τη μέγιστη ανάλυση που θα ζητά η συσκευή αναπαραγωγής. Ό,τι είναι πιο ευκρινές θα μετατραπεί σε αυτήν την ανάλυση.';

  @override
  String get settingsPlayerZoomDescription =>
      'Πώς πρέπει να κλιμακωθεί το βίντεο ώστε να ταιριάζει στην οθόνη.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Μηχανή αναπαραγωγής (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Επιλέξτε την προεπιλεγμένη μηχανή αναπαραγωγής σε συσκευές Android TV. Οι αλλαγές ισχύουν για την επόμενη περίοδο λειτουργίας αναπαραγωγής.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (προτείνεται)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (παλαιού τύπου)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Επιστροφή';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Συμπεριφορά για τίτλους Dolby Vision σε συσκευές χωρίς αποκωδικοποίηση Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Ρωτήστε κάθε φορά';

  @override
  String get settingsPreferHdr10Fallback => 'Προτιμήστε το εναλλακτικό HDR10';

  @override
  String get settingsPreferServerTranscode => 'Προτίμηση συμβατής έκδοσης';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Προφίλ 7 Απευθείας αναπαραγωγή';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Ελέγχει εάν οι ροές επιπέδου βελτίωσης προφίλ 7 Dolby Vision θα πρέπει να κατευθύνουν την αναπαραγωγή.';

  @override
  String get settingsAutoAftkrtEnabled => 'Αυτόματο (AFTKRT ενεργοποιημένο)';

  @override
  String get settingsEnabledOnThisDevice =>
      'Ενεργοποιήθηκε σε αυτήν τη συσκευή';

  @override
  String get settingsDisabledPreferTranscode =>
      'Απενεργοποιημένο (προτιμώ διακωδικοποίηση)';

  @override
  String get settingsResumeRewindDescription =>
      'Κατά τη συνέχιση της αναπαραγωγής (από τη Συνέχεια παρακολούθησης ή μια σελίδα στοιχείου πολυμέσων), πόσα δευτερόλεπτα πρέπει να επαναληφθούν;';

  @override
  String get settingsUnpauseRewindDescription =>
      'Κατά τη συνέχιση της αναπαραγωγής αφού πατήσετε το κουμπί παύσης, πόσα δευτερόλεπτα πρέπει να επαναληφθούν;';

  @override
  String get settingsSkipBackLengthDescription =>
      'Πόσα δευτερόλεπτα για να επιστρέψετε μετά το πάτημα του κουμπιού επαναφοράς.';

  @override
  String get settingsOneSecond => '1 δευτερόλεπτο';

  @override
  String get settingsThreeSeconds => '3 δευτερόλεπτα';

  @override
  String get settingsFortyFiveSeconds => '45 δευτερόλεπτα';

  @override
  String get settingsSixtySeconds => '60 δευτερόλεπτα';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Πόσα δευτερόλεπτα να μεταπηδήσετε προς τα εμπρός αφού πατήσετε το κουμπί γρήγορης προώθησης.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 σε εξωτερικό αποκωδικοποιητή';

  @override
  String get settingsCinemaMode => 'Λειτουργία κινηματογράφου';

  @override
  String get settingsCinemaModeSubtitle =>
      'Αναπαραγωγή τρέιλερ/προ-διαφημίσεων πριν από την κύρια προβολή';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Το Extended εμφανίζει μια πλήρη κάρτα με εξώφυλλο επεισοδίου και περιγραφή. Το Minimal δείχνει μια συμπαγή επικάλυψη αντίστροφης μέτρησης. Το Disabled αποκρύπτει εντελώς το μήνυμα.';

  @override
  String get settingsShort => 'Μικρός';

  @override
  String get settingsLong => 'Μακρύς';

  @override
  String get settingsVeryLong => 'Πολύ Μακρύ';

  @override
  String get settingsVideoStartDelay => 'Καθυστέρηση έναρξης βίντεο';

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
  String get settingsLiveTvDirect => 'Απευθείας ζωντανή τηλεόραση';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Ενεργοποίηση απευθείας αναπαραγωγής για ζωντανή τηλεόραση';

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
  String get settingsOpenGroups => 'Ανοίξτε τις Ομάδες';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Δημιουργήστε, εγγραφείτε ή διαχειριστείτε ομάδες SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Ενεργοποιήθηκε';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Ενεργοποιήστε τις λειτουργίες ομαδικής παρακολούθησης';

  @override
  String get settingsSyncplayButton => 'Κουμπί SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Εμφανίστε το κουμπί SyncPlay στη γραμμή πλοήγησης';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Προηγμένη διόρθωση';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Ενεργοποίηση λεπτομερούς λογικής συγχρονισμού';

  @override
  String get settingsSyncplaySyncCorrection => 'Διόρθωση συγχρονισμού';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Προσαρμόστε αυτόματα την αναπαραγωγή για να παραμείνετε συγχρονισμένοι';

  @override
  String get settingsSyncplaySpeedToSync => 'Ταχύτητα για συγχρονισμό';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Χρησιμοποιήστε τη ρύθμιση ταχύτητας αναπαραγωγής για συγχρονισμό';

  @override
  String get settingsSyncplaySkipToSync => 'Μετάβαση στο Συγχρονισμός';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Χρησιμοποιήστε την αναζήτηση για συγχρονισμό';

  @override
  String get settingsSyncplayMinimumSpeedDelay =>
      'Καθυστέρηση ελάχιστης ταχύτητας';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Καθυστέρηση μέγιστης ταχύτητας';

  @override
  String get settingsSyncplaySpeedDuration => 'Διάρκεια ταχύτητας';

  @override
  String get settingsSyncplayMinimumSkipDelay =>
      'Ελάχιστη καθυστέρηση παράλειψης';

  @override
  String get settingsSyncplayExtraOffset => 'Πρόσθετη αντιστάθμιση SyncPlay';

  @override
  String get onNow => 'Στο Τώρα';

  @override
  String get collections => 'Συλλογές';

  @override
  String get lastPlayed => 'Τελευταία αναπαραγωγή';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Πρόσφατα προστέθηκε το $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Πρόσφατες κυκλοφορίες: $libraryName';
  }

  @override
  String get autoplayNextEpisode =>
      'Αυτόματη αναπαραγωγή του επόμενου επεισοδίου';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Αυτόματη αναπαραγωγή του επόμενου επεισοδίου, όταν είναι διαθέσιμο.';

  @override
  String get skipSilenceTitle => 'Παράλειψη σιωπής';

  @override
  String get skipSilenceSubtitle =>
      'Αυτόματη παράβλεψη σιωπηρών τμημάτων ήχου όταν υποστηρίζονται από τη ροή.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Επιτρέψτε εξωτερικά ηχητικά εφέ';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Να επιτρέπεται στις εφαρμογές ισοσταθμιστή και εφέ (π.χ. Wavelet) να προσαρτώνται σε περιόδους αναπαραγωγής Media3.';

  @override
  String get disableTunnelingTitle => 'Απενεργοποίηση σήραγγας';

  @override
  String get disableTunnelingSubtitle =>
      'Αναγκαστική αναπαραγωγή χωρίς σήραγγα. Χρήσιμο σε συσκευές με ασυνέχειες ήχου/εικόνας με σήραγγα.';

  @override
  String get enableTunnelingTitle => 'Ενεργοποίηση διοχέτευσης';

  @override
  String get enableTunnelingSubtitle =>
      'Για προχωρημένους. Δρομολογεί τον ήχο και το βίντεο μέσω μιας συζευγμένης διαδρομής υλικού. Είναι απενεργοποιημένο από προεπιλογή επειδή προκαλεί διακοπές ήχου/βίντεο σε ορισμένες συσκευές.';

  @override
  String get mapDolbyVisionP7Title =>
      'Χαρτογράφηση Dolby Vision προφίλ 7 στο HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Αναπαραγωγή ροών Dolby Vision προφίλ 7 ως HEVC συμβατό με HDR10 σε συσκευές που δεν υποστηρίζουν Dolby Vision.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Χρησιμοποιήστε ενσωματωμένα στυλ υπότιτλων';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Εφαρμόστε χρώματα, γραμματοσειρές και τοποθέτηση ενσωματωμένων στο κομμάτι υπότιτλων. Απενεργοποιήστε τη χρήση των προτιμήσεων στυλ υπότιτλων.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Χρησιμοποιήστε ενσωματωμένα μεγέθη γραμματοσειράς υπότιτλων';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Εφαρμόστε υποδείξεις μεγέθους γραμματοσειράς που είναι ενσωματωμένες στο κομμάτι υπότιτλων. Απενεργοποιήστε τη χρήση του μεγέθους υποτίτλων από τις προτιμήσεις στυλ σας.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Εμφάνιση λεπτομερειών πολυμέσων';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Εμφάνιση των λεπτομερειών του επιλεγμένου στοιχείου στο επάνω μέρος των σελίδων της Βιβλιοθήκης.';

  @override
  String get hideBackdropsInLibraries =>
      'Απόκρυψη των εικόνων φόντου κατά την περιήγηση;';

  @override
  String get useDetailedSubHeadings =>
      'Χρησιμοποιήστε λεπτομερείς υποεπικεφαλίδες';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Εμφάνιση λεπτομερούς ή ελάχιστου υπογράμματος στις σελίδες της Βιβλιοθήκης.';

  @override
  String get savedThemesDeleteDialogTitle => 'Διαγραφή αποθηκευμένου θέματος;';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Κατάργηση του \"$themeName\" από αυτήν την προσωρινή μνήμη της συσκευής;';
  }

  @override
  String get themeStore => 'Κατάστημα θεμάτων';

  @override
  String get themeStoreSubtitle =>
      'Περιηγηθείτε και αποθηκεύστε θέματα της κοινότητας';

  @override
  String get themeStoreDescription =>
      'Αποθηκεύστε ένα θέμα για να το χρησιμοποιείτε όπως τα υπόλοιπα αποθηκευμένα θέματά σας.';

  @override
  String get themeStoreEmpty =>
      'Δεν υπάρχουν διαθέσιμα θέματα αυτήν τη στιγμή.';

  @override
  String get themeStoreLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση του Καταστήματος θεμάτων. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

  @override
  String get themeStoreSave => 'Αποθήκευση';

  @override
  String get themeStoreSaveAndApply => 'Αποθήκευση και εφαρμογή';

  @override
  String get themeStoreSaved => 'Αποθηκεύτηκε';

  @override
  String get themeStoreInvalidMessage =>
      'Δεν ήταν δυνατή η φόρτωση αυτού του θέματος.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return 'Αποθηκεύτηκε το «$themeName».';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return 'Διαγράφηκε το \"$themeName\" από αυτήν τη συσκευή.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Δεν ήταν δυνατή η διαγραφή του \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Αποθηκευμένα θέματα';

  @override
  String get savedThemesDescription =>
      'Αυτά είναι θέματα που έχουν ληφθεί από τον τρέχοντα διακομιστή. Η διαγραφή καταργεί μόνο αυτό το τοπικό αντίγραφο.';

  @override
  String get savedThemesEmpty =>
      'Δεν βρέθηκαν αποθηκευμένα θέματα για αυτόν τον διακομιστή.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Αυτήν τη στιγμή ενεργό';
  }

  @override
  String get savedThemesDeleteTooltip => 'Διαγραφή αποθηκευμένου θέματος';

  @override
  String get savedThemesManageSubtitle =>
      'Διαχειριστείτε τα θέματα που έχουν ληφθεί σε αυτήν τη συσκευή';

  @override
  String get themeEditor => 'Επεξεργαστής θεμάτων';

  @override
  String get themeEditorSubtitle =>
      'Ανοίξτε το πρόγραμμα επεξεργασίας θεμάτων Moonfin στο πρόγραμμα περιήγησής σας';

  @override
  String get homeScreen => 'Αρχική οθόνη';

  @override
  String get bottomBar => 'Μπάρα κάτω';

  @override
  String get homeRowsStyleClassic => 'Κλασσικός';

  @override
  String get homeRowsStyleModern => 'Σύγχρονος';

  @override
  String get homeRowsSection => 'Αρχικές Σειρές';

  @override
  String get homeRowDisplay => 'Εμφάνιση σειρών αρχικής';

  @override
  String get homeRowSections => 'Ενότητες σειρών αρχικής';

  @override
  String get homeRowToggles => 'Διακόπτες σειρών αρχικής';

  @override
  String get homeRowTogglesSubtitle =>
      'Ενεργοποίηση ή απενεργοποίηση των κατηγοριών σειρών αρχικής που βασίζονται σε βιβλιοθήκες';

  @override
  String get homeRowTogglesDescription =>
      'Ενεργοποιήστε τους παρακάτω διακόπτες για να εμφανίζονται οι σειρές στις Ενότητες αρχικής.';

  @override
  String get rowsType => 'Τύπος σειρών';

  @override
  String get rowsTypeDescription =>
      'Το Classic διατηρεί τον τύπο εικόνας ανά σειρά και την επικάλυψη πληροφοριών. Το Modern χρησιμοποιεί σειρές από πορτραίτο σε φόντο.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Εμφάνιση αγαπημένων σειρών';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Εμφάνιση αγαπημένων ταινιών, σειρών και άλλων αγαπημένων σειρών στις Αρχικές ενότητες.';

  @override
  String get favoritesRowSorting => 'Ταξινόμηση σειρών αγαπημένων';

  @override
  String get favoritesRowSortingDescription =>
      'Ταξινομήστε τις αγαπημένες σειρές κατά ημερομηνία προσθήκης, ημερομηνία κυκλοφορίας, αλφαβητικά και άλλα.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Εμφάνιση σειρών συλλογών';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Εμφάνιση σειρών Συλλογών στις Αρχικές ενότητες.';

  @override
  String get collectionsRowSorting => 'Συλλογές Ταξινόμηση σειρών';

  @override
  String get collectionsRowSortingDescription =>
      'Ταξινόμηση σειρών Συλλογών κατά ημερομηνία προσθήκης, ημερομηνία κυκλοφορίας, αλφαβητικά και άλλα.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Εμφάνιση σειρών ειδών';

  @override
  String get displayGenresRowsSubtitle =>
      'Εμφάνιση σειρών Ειδών στις Αρχικές ενότητες.';

  @override
  String get genresRowSorting => 'Είδη Ταξινόμηση σειρών';

  @override
  String get genresRowSortingDescription =>
      'Ταξινόμηση σειρών Ειδών κατά ημερομηνία προσθήκης, ημερομηνία κυκλοφορίας, αλφαβητικά και άλλα.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Είδη Στοιχείων σειρών';

  @override
  String get genresRowItemsDescription =>
      'Εμφάνιση Ταινιών, Σειρών ή και των δύο στις σειρές Ειδών.';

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
  String get displayPlaylistsRows => 'Εμφάνιση σειρών λιστών αναπαραγωγής';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Εμφάνιση των σειρών λιστών αναπαραγωγής στις Ενότητες αρχικής.';

  @override
  String get playlistsRowSorting => 'Ταξινόμηση σειρών λιστών αναπαραγωγής';

  @override
  String get playlistsRowSortingDescription =>
      'Ταξινομήστε τις σειρές λιστών αναπαραγωγής κατά ημερομηνία προσθήκης, ημερομηνία κυκλοφορίας, αλφαβητικά και άλλα.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Εμφάνιση σειρών ήχου';

  @override
  String get displayAudioRowsSubtitle =>
      'Εμφάνιση των σειρών ήχου στις Ενότητες αρχικής.';

  @override
  String get audioRowsSorting => 'Ταξινόμηση σειρών ήχου';

  @override
  String get audioRowsSortingDescription =>
      'Ταξινομήστε τις σειρές ήχου κατά ημερομηνία προσθήκης, ημερομηνία κυκλοφορίας, αλφαβητικά και άλλα.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Λίστες αναπαραγωγής ήχου';

  @override
  String get appearance => 'Εμφάνιση';

  @override
  String get layout => 'Διάταξη';

  @override
  String get theme => 'Θέμα';

  @override
  String get keyboard => 'Πληκτρολόγιο';

  @override
  String get navButtons => 'Κουμπιά';

  @override
  String get rendering => 'Απόδοση';

  @override
  String get mpvConfiguration => 'Διαμόρφωση MPV';

  @override
  String get cardSize => 'Μέγεθος κάρτας';

  @override
  String get externalPlayerApp => 'Εξωτερική εφαρμογή αναπαραγωγής';

  @override
  String get externalPlayerAppDescription =>
      'Ορίστε εξωτερικό πρόγραμμα αναπαραγωγής για να ενεργοποιηθεί η επιλογή αναπαραγωγής με παρατεταμένο πάτημα';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Εμφάνιση του επιλογέα εφαρμογής κατά την έναρξη της αναπαραγωγής.';

  @override
  String get loadingInstalledPlayers => 'Φόρτωση εγκατεστημένων παικτών...';

  @override
  String get connection => 'Σύνδεση';

  @override
  String get audioTranscodeTarget => 'Στόχος διακωδικοποίησης ήχου';

  @override
  String get passthrough => 'Διέλευση';

  @override
  String get supportedOnThisDevice => 'Υποστηρίζεται σε αυτήν τη συσκευή';

  @override
  String get notSupportedOnThisDevice =>
      'Δεν υποστηρίζεται σε αυτήν τη συσκευή';

  @override
  String get mediaPlayerBehavior => 'Συμπεριφορά Media Player';

  @override
  String get playbackEnhancements => 'Βελτιώσεις αναπαραγωγής';

  @override
  String get alwaysOn => 'Πάντα αναμμένο.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Αντικαταστήστε το Skip Outro με το Next Up Display';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Εμφάνιση της επικάλυψης Next Up αντί για το κουμπί Skip Outro.';

  @override
  String get playerRouting => 'Δρομολόγηση παίκτη';

  @override
  String get preferSoftwareDecoders =>
      'Προτιμήστε τους αποκωδικοποιητές λογισμικού';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Χρησιμοποιήστε FFmpeg (ήχος) και libgav1 (AV1) πριν από αποκωδικοποιητές υλικού. Απενεργοποιήστε εάν διακοπεί η μετάδοση ήχου HDMI.';

  @override
  String get useExternalPlayer =>
      'Χρησιμοποιήστε εξωτερική συσκευή αναπαραγωγής';

  @override
  String get useExternalPlayerSubtitle =>
      'Ανοίξτε την αναπαραγωγή βίντεο στην επιλεγμένη εξωτερική εφαρμογή στο Android TV.';

  @override
  String get automaticQueuing => 'Αυτόματη ουρά';

  @override
  String get preferSdhSubtitles => 'Προτιμήστε υπότιτλους SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Δώστε προτεραιότητα στα κομμάτια υποτίτλων SDH/CC κατά την αυτόματη επιλογή.';

  @override
  String get webDiagnostics => 'Διαγνωστικά Web';

  @override
  String get webDiagnosticsTitle => 'Moon TV Διαγνωστικά Ιστού';

  @override
  String get webDiagnosticsIntro =>
      'Χρησιμοποιήστε αυτήν τη σελίδα για να διαγνώσετε προβλήματα συνδεσιμότητας του προγράμματος περιήγησης (CORS, μικτό περιεχόμενο και ρυθμίσεις εντοπισμού).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Εντοπίστηκε αποτυχία μικτού περιεχομένου';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Εντοπίστηκε αποτυχία CORS/Προκαταρκτικής πτήσης';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Ο Moon TV εντόπισε μια σελίδα HTTPS που προσπαθεί να καλέσει μια διεύθυνση URL διακομιστή HTTP. Τα προγράμματα περιήγησης αποκλείουν αυτό το αίτημα πριν φτάσει στον διακομιστή σας.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Ο Moon TV εντόπισε μια αποτυχία αιτήματος σε επίπεδο προγράμματος περιήγησης που συνήθως προκαλείται από έλλειψη κεφαλίδων CORS ή προκαταρκτικής πτήσης στον διακομιστή πολυμέσων.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Διεύθυνση URL στόχου: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Λεπτομέρεια: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Τρέχον περιβάλλον χρόνου εκτέλεσης';

  @override
  String get webDiagnosticsOrigin => 'Προέλευση';

  @override
  String get webDiagnosticsScheme => 'Σχέδιο';

  @override
  String get webDiagnosticsPluginMode => 'Λειτουργία προσθήκης';

  @override
  String get webDiagnosticsWebRtcScan => 'Σάρωση WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl =>
      'Αναγκαστική διεύθυνση URL διακομιστή';

  @override
  String get webDiagnosticsDefaultServerUrl =>
      'Προεπιλεγμένη διεύθυνση URL διακομιστή';

  @override
  String get webDiagnosticsDiscoveryProxyUrl =>
      'Διεύθυνση URL διακομιστή μεσολάβησης Discovery';

  @override
  String get notConfigured => 'δεν έχει ρυθμιστεί';

  @override
  String get webDiagnosticsMixedContent => 'Μικτό Περιεχόμενο';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Αυτή η σελίδα φορτώνεται μέσω HTTPS, αλλά μία ή περισσότερες διαμορφωμένες διευθύνσεις URL είναι HTTP. Τα προγράμματα περιήγησης εμποδίζουν τις σελίδες HTTPS να καλούν HTTP API.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Διόρθωση: εξυπηρετήστε τον διακομιστή πολυμέσων ή το τελικό σημείο του διακομιστή μεσολάβησης μέσω HTTPS ή φορτώστε το Moon TV μέσω HTTP μόνο σε αξιόπιστα τοπικά δίκτυα.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Δεν εντοπίστηκε προφανής διαμόρφωση μικτού περιεχομένου από τις τρέχουσες ρυθμίσεις χρόνου εκτέλεσης.';

  @override
  String get webDiagnosticsCorsChecklist => 'Λίστα ελέγχου CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Να επιτρέπεται η προέλευση του προγράμματος περιήγησης στο Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Συμπεριλάβετε Εξουσιοδότηση, X-Emby-Εξουσιοδότηση και X-Emby-Token στο Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Εκθέστε το Content-Range και το Accept-Ranges για συμπεριφορά ροής και αναζήτησης.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Επιστροφή 204 στις OPTIONS αιτήματα προκαταρκτικής πτήσης.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Παράδειγμα αποσπάσματος κεφαλίδας (στυλ nginx)';

  @override
  String get note => 'Σημείωμα';

  @override
  String get webDiagnosticsNonWebNote =>
      'Αυτή η διαδρομή διάγνωσης προορίζεται για εκδόσεις ιστού. Εάν το βλέπετε σε άλλη πλατφόρμα, αυτοί οι έλεγχοι ενδέχεται να μην ισχύουν.';

  @override
  String get backToServerSelect => 'Επιστροφή στον διακομιστή Επιλογή';

  @override
  String get signOutAllUsers => 'Αποσύνδεση όλων των χρηστών';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Η άδεια μικροφώνου απορρίπτεται οριστικά. Ενεργοποιήστε το στις ρυθμίσεις συστήματος.';

  @override
  String get voiceSearchPermissionRequired =>
      'Απαιτείται άδεια μικροφώνου για φωνητική αναζήτηση.';

  @override
  String get voiceSearchNoMatch => 'Δεν το έπιασα. Προσπαθήστε ξανά.';

  @override
  String get voiceSearchNoSpeechDetected => 'Δεν εντοπίστηκε ομιλία.';

  @override
  String get voiceSearchMicrophoneError => 'Σφάλμα μικροφώνου.';

  @override
  String get voiceSearchNeedsInternet =>
      'Η φωνητική αναζήτηση χρειάζεται διαδίκτυο.';

  @override
  String get voiceSearchServiceBusy =>
      'Η φωνητική υπηρεσία είναι απασχολημένη. Προσπαθήστε ξανά.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Η άδεια μικροφώνου απορρίπτεται οριστικά.';

  @override
  String get microphonePermissionDenied =>
      'Η άδεια μικροφώνου δεν επιτρέπεται.';

  @override
  String get speechRecognitionUnavailable =>
      'Η αναγνώριση ομιλίας δεν είναι διαθέσιμη σε αυτήν τη συσκευή.';

  @override
  String get openIosRoutePicker => 'Ανοίξτε το εργαλείο επιλογής διαδρομής iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Το εργαλείο επιλογής διαδρομής AirPlay δεν είναι διαθέσιμο σε αυτήν τη συσκευή.';

  @override
  String get videos => 'Βίντεο';

  @override
  String get trailers => 'Τρέιλερ';

  @override
  String get programs => 'Προγράμματα';

  @override
  String get songs => 'Τραγούδια';

  @override
  String get photoAlbums => 'Άλμπουμ φωτογραφιών';

  @override
  String get photos => 'Φωτογραφίες';

  @override
  String get people => 'Ανθρωποι';

  @override
  String get recentlyReleasedEpisodes => 'Επεισόδια που κυκλοφόρησαν πρόσφατα';

  @override
  String get watchAgain => 'Παρακολουθήστε ξανά';

  @override
  String get guestAppearances => 'Εμφανίσεις καλεσμένων';

  @override
  String get appearancesSeerr => 'Εμφανίσεις';

  @override
  String get crewContributionsSeerr => 'Συμμετοχές συντελεστών';

  @override
  String get watchWithGroup => 'Παρακολουθήστε με ομάδα';

  @override
  String get errors => 'Σφάλματα';

  @override
  String get warnings => 'Προειδοποιήσεις';

  @override
  String get disk => 'Δίσκος';

  @override
  String get openInBrowser => 'Άνοιγμα στο πρόγραμμα περιήγησης';

  @override
  String get embeddedBrowserNotAvailable =>
      'Το ενσωματωμένο πρόγραμμα περιήγησης δεν είναι διαθέσιμο σε αυτήν την πλατφόρμα.';

  @override
  String get adminRestartServerConfirmation =>
      'Είστε βέβαιοι ότι θέλετε να κάνετε επανεκκίνηση του διακομιστή;';

  @override
  String get adminShutdownServerConfirmation =>
      'Είστε βέβαιοι ότι θέλετε να τερματίσετε τη λειτουργία του διακομιστή; Θα χρειαστεί να το επανεκκινήσετε χειροκίνητα.';

  @override
  String get internal => 'Εσωτερικός';

  @override
  String get idle => 'Αεργος';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Δεν βρέθηκαν χρήστες';

  @override
  String get adminNoUsersMatchSearch =>
      'Κανένας χρήστης δεν αντιστοιχεί στην αναζήτησή σας';

  @override
  String get adminNoDevicesFound => 'Δεν βρέθηκαν συσκευές';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Καμία συσκευή δεν ταιριάζει με τα τρέχοντα φίλτρα';

  @override
  String get passwordSet => 'Σύνολο κωδικών πρόσβασης';

  @override
  String get noPasswordConfigured => 'Δεν έχει διαμορφωθεί κωδικός πρόσβασης';

  @override
  String get remoteAccess => 'Απομακρυσμένη πρόσβαση';

  @override
  String get localOnly => 'Μόνο τοπικά';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Η φόρτωση των αναλυτικών στοιχείων πολυμέσων απέτυχε';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Συνδυασμένα αναλυτικά στοιχεία σε όλες τις βιβλιοθήκες πολυμέσων.';

  @override
  String get analyticsTopArtists => 'Κορυφαίοι καλλιτέχνες';

  @override
  String get analyticsTopAuthors => 'Κορυφαίοι Συγγραφείς';

  @override
  String get analyticsTopContributors => 'Κορυφαίοι Συντελεστές';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count βιβλιοθήκες',
      one: '1 βιβλιοθήκη',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Δεν υπάρχουν ακόμη διαθέσιμα σύνολα μέσων με ευρετήριο για αυτήν την επιλογή.';

  @override
  String get analyticsLibraryDetails => 'Στοιχεία βιβλιοθήκης';

  @override
  String get analyticsLibraryBreakdown => 'Ανάλυση βιβλιοθήκης';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Δεν υπάρχουν διαθέσιμες βιβλιοθήκες.';

  @override
  String get adminServerAdministrationTitle => 'Διαχείριση διακομιστή';

  @override
  String get adminServerPathData => 'Δεδομένα';

  @override
  String get adminServerPathImageCache => 'Προσωρινή μνήμη εικόνων';

  @override
  String get adminServerPathCache => 'Κρύπτη';

  @override
  String get adminServerPathLogs => 'κούτσουρα';

  @override
  String get adminServerPathMetadata => 'Μεταδεδομένα';

  @override
  String get adminServerPathTranscode => 'Διακωδικοποίηση';

  @override
  String get adminServerPathWeb => 'Ιστός';

  @override
  String get adminNoServerPathsReturned =>
      'Δεν επιστράφηκαν διαδρομές διακομιστή από αυτόν τον διακομιστή.';

  @override
  String adminPercentUsed(int percent) {
    return 'Χρησιμοποιείται $percent%';
  }

  @override
  String get userActivity => 'Δραστηριότητα χρήστη';

  @override
  String get systemEvents => 'Συμβάντα συστήματος';

  @override
  String get needsAttention => 'Χρειάζεται προσοχή';

  @override
  String get adminDrawerSectionServer => 'Υπηρέτης';

  @override
  String get adminDrawerSectionPlayback => 'Αναπαραγωγή';

  @override
  String get adminDrawerSectionDevices => 'Συσκευές';

  @override
  String get adminDrawerSectionAdvanced => 'Προχωρημένος';

  @override
  String get adminDrawerSectionPlugins => 'Πρόσθετα';

  @override
  String get adminDrawerSectionLiveTv => 'Ζωντανή τηλεόραση';

  @override
  String get homeVideos => 'Αρχική Βίντεο';

  @override
  String get mixedContent => 'Μικτό Περιεχόμενο';

  @override
  String get homeVideosAndPhotos => 'Αρχική Βίντεο & Φωτογραφίες';

  @override
  String get mixedMoviesAndShows => 'Μικτές ταινίες και εκπομπές';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Δεν βρέθηκαν εγγραφές';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Δεν βρέθηκαν σελίδες εικόνων μέσα στο αρχείο .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Η ενσωματωμένη απόδοση απόδοσης απέτυχε ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Η απόδοση EPUB απέτυχε ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Λείπει τοπικό αρχείο για τον αναγνώστη: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status κατά το άνοιγμα δεδομένων βιβλίου από $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Δεν υπάρχει διαθέσιμο τελικό σημείο αναγνώσιμου βιβλίου';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Μη υποστηριζόμενη μορφή αρχείου κόμικ: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Το πρόσθετο εξαγωγής CBR δεν είναι διαθέσιμο σε αυτήν την πλατφόρμα.';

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
  String get failedToExtractCbrArchive => 'Απέτυχε η εξαγωγή του αρχείου .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Η εξαγωγή CB7 δεν είναι διαθέσιμη σε αυτήν την πλατφόρμα.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Το πρόσθετο εξαγωγής CB7 δεν είναι διαθέσιμο σε αυτήν την πλατφόρμα.';

  @override
  String get closeGenrePanel => 'Κλείσιμο του πίνακα ειδών';

  @override
  String get loadingShuffle => 'Φόρτωση τυχαίας αναπαραγωγής...';

  @override
  String get libraryShuffleLabel => 'ΤΥΧΑΙΑ ΑΠΟ ΒΙΒΛΙΟΘΗΚΗ';

  @override
  String get randomShuffleLabel => 'ΤΥΧΑΙΑ ΕΠΙΛΟΓΗ';

  @override
  String get genresShuffleLabel => 'ΤΥΧΑΙΑ ΑΠΟ ΕΙΔΗ';

  @override
  String get autoHdrSwitching => 'Αυτόματη εναλλαγή HDR';

  @override
  String get autoHdrSwitchingDescription =>
      'Ενεργοποιήστε αυτόματα το HDR για αναπαραγωγή βίντεο HDR και επαναφέρετε τη λειτουργία προβολής κατά την έξοδο.';

  @override
  String get whenFullscreen => 'Σε πλήρη οθόνη';

  @override
  String get changeArtwork => 'Αλλαγή γραφικών';

  @override
  String get missing => 'Λείπει';

  @override
  String get transcodingLimits => 'Όρια διακωδικοποίησης';

  @override
  String get clearAllArtworkButton => 'Εκκαθάριση όλων των γραφικών;';

  @override
  String get clearAllArtworkWarning =>
      'Είστε βέβαιοι ότι θέλετε να διαγράψετε όλα τα ληφθέντα γραφικά;';

  @override
  String get confirmClear => 'Επιβεβαίωση εκκαθάρισης';

  @override
  String confirmClearMessage(String itemType) {
    return 'Είστε βέβαιοι ότι θέλετε να διαγράψετε το εξής: $itemType;';
  }

  @override
  String get uploadButton => 'Μεταφόρτωση;';

  @override
  String get resolutionLabel => 'Ανάλυση: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Εμφάνιση μόνο των γραφικών στη γλώσσα του περιβάλλοντος';

  @override
  String get confirmClearAll => 'Επιβεβαίωση εκκαθάρισης όλων';

  @override
  String get imageUploadSuccess => 'Η εικόνα μεταφορτώθηκε με επιτυχία!';

  @override
  String imageUploadFailed(String error) {
    return 'Η μεταφόρτωση της εικόνας απέτυχε: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Ο ορισμός της εικόνας απέτυχε: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Η διαγραφή της εικόνας απέτυχε: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Η εκκαθάριση όλων των γραφικών απέτυχε: $error';
  }

  @override
  String get yes => 'Ναι';

  @override
  String get posterCategory => 'Αφίσα';

  @override
  String get backdropsCategory => 'Εικόνες φόντου';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Λογότυπο';

  @override
  String get thumbnailCategory => 'Μικρογραφία';

  @override
  String get artCategory => 'Εικαστικό';

  @override
  String get discArtCategory => 'Εικαστικό δίσκου';

  @override
  String get screenshotCategory => 'Στιγμιότυπο';

  @override
  String get boxCoverCategory => 'Εξώφυλλο κουτιού';

  @override
  String get boxRearCoverCategory => 'Οπισθόφυλλο κουτιού';

  @override
  String get menuArtCategory => 'Εικαστικό μενού';

  @override
  String get confirmItemPoster => 'αφίσα';

  @override
  String get confirmItemBackdrop => 'εικόνα φόντου';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'λογότυπο';

  @override
  String get confirmItemThumbnail => 'μικρογραφία';

  @override
  String get confirmItemArt => 'εικαστικό';

  @override
  String get confirmItemDiscArt => 'εικαστικό δίσκου';

  @override
  String get confirmItemScreenshot => 'στιγμιότυπο';

  @override
  String get confirmItemBoxCover => 'εξώφυλλο κουτιού';

  @override
  String get confirmItemBoxRearCover => 'οπισθόφυλλο κουτιού';

  @override
  String get confirmItemMenuArt => 'εικαστικό μενού';

  @override
  String get resolutionAll => 'Όλες';

  @override
  String get resolutionHigh => 'Υψηλή (1080p+)';

  @override
  String get resolutionMedium => 'Μεσαία (720p)';

  @override
  String get resolutionLow => 'Χαμηλή (<720p)';

  @override
  String get sources => 'Πηγές';

  @override
  String get audiobookChapters => 'Κεφάλαια';

  @override
  String get audiobookBookmarks => 'Σελιδοδείκτες';

  @override
  String get audiobookNotes => 'Σημειώσεις';

  @override
  String get audiobookQueue => 'Ουρά';

  @override
  String get audiobookTimeline => 'Χρονολόγιο';

  @override
  String get audiobookTimelineEmpty => 'Το χρονολόγιο είναι κενό';

  @override
  String get audiobookFocusedTimeline => 'Εστιασμένο χρονολόγιο';

  @override
  String get audiobookExportBookmarks => 'Εξαγωγή σελιδοδεικτών';

  @override
  String get audiobookExportNotes => 'Εξαγωγή σημειώσεων';

  @override
  String get audiobookExportAll => 'Εξαγωγή όλων';

  @override
  String audiobookExportSuccess(String path) {
    return 'Έγινε εξαγωγή στο $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Η εξαγωγή απέτυχε: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Στίχοι';

  @override
  String get audiobookAddBookmark => 'Προσθήκη σελιδοδείκτη';

  @override
  String get audiobookAddNote => 'Προσθήκη σημείωσης';

  @override
  String get audiobookEditNote => 'Επεξεργασία σημείωσης';

  @override
  String get audiobookNoteHint => 'Γράψτε μια σημείωση για αυτό το σημείο';

  @override
  String get audiobookSleepTimer => 'Χρονοδιακόπτης ύπνου';

  @override
  String get audiobookSleepOff => 'Ανενεργό';

  @override
  String get audiobookSleepEndOfChapter => 'Τέλος κεφαλαίου';

  @override
  String get audiobookSleepCustom => 'Προσαρμοσμένος';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'Απομένουν $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count λεπτά',
      one: '1 λεπτό',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Ταχύτητα αναπαραγωγής';

  @override
  String get audiobookRemainingTime => 'Απομένει';

  @override
  String get audiobookElapsedTime => 'Πέρασε';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Πίσω $secondsδ';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Μπροστά $secondsδ';
  }

  @override
  String get audiobookPreviousChapter => 'Προηγούμενο κεφάλαιο';

  @override
  String get audiobookNextChapter => 'Επόμενο κεφάλαιο';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Κεφάλαιο $current από $total';
  }

  @override
  String get audiobookNoChapters => 'Χωρίς κεφάλαια';

  @override
  String get audiobookNoBookmarks => 'Δεν υπάρχουν ακόμα σελιδοδείκτες';

  @override
  String get audiobookNoNotes => 'Δεν υπάρχουν ακόμα σημειώσεις';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Προστέθηκε σελιδοδείκτης στο $position';
  }

  @override
  String get audiobookSpeedReset => 'Επαναφορά σε 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Αποθήκευση';

  @override
  String get audiobookCancel => 'Ακύρωση';

  @override
  String get audiobookDelete => 'Διαγραφή';

  @override
  String get subtitlePreferences => 'Προτιμήσεις υπότιτλων';

  @override
  String get subtitlePreferencesDescription =>
      'Αλλάξτε τις λειτουργίες υπότιτλων, τις προεπιλεγμένες γλώσσες, την εμφάνιση και τις επιλογές απόδοσης.';

  @override
  String get subtitleRendering => 'Απόδοση υπότιτλων';

  @override
  String get displayOptions => 'Επιλογές εμφάνισης';

  @override
  String get releaseDateAscending => 'Ημερομηνία κυκλοφορίας (αύξουσα)';

  @override
  String get releaseDateDescending => 'Ημερομηνία κυκλοφορίας (φθίνουσα)';

  @override
  String get groupContributions => 'Ομαδοποίηση συμμετοχών';

  @override
  String get groupMultipleRoles => 'Ομαδοποίηση πολλαπλών ρόλων';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Προειδοποίηση δικαιωμάτων εγγραφής βιβλιοθήκης';

  @override
  String get libraryWriteAccessHowToFix => 'Πώς να το διορθώσετε:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Παραχωρήστε δικαιώματα εγγραφής στον χρήστη της υπηρεσίας Jellyfin (π.χ. jellyfin ή Docker PUID/PGID) για τους φακέλους της βιβλιοθήκης πολυμέσων σας στον διακομιστή.\n\n2. Εναλλακτικά, μεταβείτε στον Πίνακα ελέγχου του Jellyfin -> Βιβλιοθήκες, επεξεργαστείτε αυτήν τη βιβλιοθήκη και απενεργοποιήστε την επιλογή «Αποθήκευση εξωφύλλων στους φακέλους πολυμέσων», ώστε τα εξώφυλλα να αποθηκεύονται στην εσωτερική βάση δεδομένων του Jellyfin.';

  @override
  String get dismiss => 'Απόρριψη';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Η βιβλιοθήκη σας «\'$libraryName\'» έχει ρυθμιστεί να αποθηκεύει τα εξώφυλλα απευθείας στους φακέλους πολυμέσων (η επιλογή «Αποθήκευση εξωφύλλων στους φακέλους πολυμέσων» είναι ενεργοποιημένη). Ωστόσο, το Jellyfin έλεγξε τα δικαιώματα εγγραφής και δεν έχει άδεια να γράψει αρχεία σε αυτόν τον κατάλογο:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Φαίνεται ότι το Jellyfin δεν κατάφερε να ενημερώσει τα εξώφυλλα. Η βιβλιοθήκη σας έχει ρυθμιστεί να αποθηκεύει τα εξώφυλλα απευθείας στους φακέλους πολυμέσων (η επιλογή «Αποθήκευση εξωφύλλων στους φακέλους πολυμέσων» είναι ενεργοποιημένη). Αυτό το σφάλμα συνήθως προκύπτει όταν η διεργασία του διακομιστή Jellyfin δεν έχει άδεια να γράψει αρχεία στους καταλόγους πολυμέσων σας.';

  @override
  String get externalLists => 'Εξωτερικές λίστες';

  @override
  String get replay => 'Επανάληψη';

  @override
  String get fileInformation => 'Πληροφορίες αρχείου';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Μέγεθος: $size  •  Μορφή: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Εμφάνιση όλων των κομματιών ήχου ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Εμφάνιση όλων των κομματιών υπότιτλων ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Έλεγχος δυνατότητας απευθείας αναπαραγωγής...';

  @override
  String get directPlayCapabilityLabel => 'Δυνατότητα απευθείας αναπαραγωγής: ';

  @override
  String get forced => 'Εξαναγκασμένο';

  @override
  String get transcodeContainerNotSupported =>
      'Η μορφή κοντέινερ δεν υποστηρίζεται από το πρόγραμμα αναπαραγωγής.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Ο κωδικοποιητής βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Ο κωδικοποιητής ήχου δεν υποστηρίζεται.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Η μορφή υπότιτλων δεν υποστηρίζεται (απαιτείται εγγραφή στην εικόνα).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Το προφίλ ήχου δεν υποστηρίζεται.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Το προφίλ βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Το επίπεδο βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Η ανάλυση του βίντεο δεν υποστηρίζεται από αυτήν τη συσκευή.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Το βάθος bit του βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Ο ρυθμός καρέ του βίντεο δεν υποστηρίζεται.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Ο ρυθμός bit του αρχείου υπερβαίνει το όριο ροής του προγράμματος αναπαραγωγής.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Ο ρυθμός bit του βίντεο υπερβαίνει το όριο ροής.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Ο ρυθμός bit του ήχου υπερβαίνει το όριο ροής.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Ο αριθμός των καναλιών ήχου δεν υποστηρίζεται.';

  @override
  String get sortAlphabetical => 'Αλφαβητικά';

  @override
  String get sortReleaseAscending => 'Σειρά κυκλοφορίας (αύξουσα)';

  @override
  String get sortReleaseDescending => 'Σειρά κυκλοφορίας (φθίνουσα)';

  @override
  String get sortCustomDragDrop => 'Προσαρμοσμένη (μεταφορά και απόθεση)';

  @override
  String get playlistSortOptions => 'Επιλογές ταξινόμησης λίστας αναπαραγωγής';

  @override
  String get resetSort => 'Επαναφορά ταξινόμησης';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Νέα παρακολούθηση Σ$season:Ε$episode';
  }

  @override
  String get rewatchPlaylist => 'Νέα παρακολούθηση λίστας αναπαραγωγής';

  @override
  String get noSubtitlesFound => 'Δεν βρέθηκαν υπότιτλοι.';

  @override
  String get adminControls => 'Στοιχεία ελέγχου διαχειριστή';

  @override
  String get impellerRendering => 'Μηχανή απόδοσης (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Το Impeller είναι ο σύγχρονος επεξεργαστής απόδοσης GPU του Flutter, για πιο ομαλά κινούμενα γραφικά και λιγότερα κολλήματα. Σε ορισμένα TV box και παλαιότερες GPU μπορεί να προκαλέσει προβλήματα εμφάνισης ή μαύρο βίντεο· απενεργοποιήστε το αν παρατηρήσετε κάτι τέτοιο. Το Αυτόματο επιλέγει την καλύτερη προεπιλογή για τη συσκευή σας. Επανεκκινήστε το Moon TV για να εφαρμοστεί.';

  @override
  String get impellerAuto => 'Αυτόματο';

  @override
  String get impellerOn => 'Ενεργό';

  @override
  String get impellerOff => 'Ανενεργό';

  @override
  String get impellerRestartTitle => 'Απαιτείται επανεκκίνηση';

  @override
  String get impellerRestartMessage =>
      'Το Moon TV πρέπει να επανεκκινήσει για να αλλάξει η μηχανή απόδοσης. Κλείστε την εφαρμογή τώρα και ανοίξτε την ξανά για να εφαρμοστεί.';

  @override
  String get impellerCloseNow => 'Κλείσιμο εφαρμογής τώρα';

  @override
  String get adminRefreshLibrary => 'Ανανέωση βιβλιοθήκης';

  @override
  String get adminRefreshAllLibraries => 'Ανανέωση όλων των βιβλιοθηκών';

  @override
  String get adminRepoSortDateOldest =>
      'Ημερομηνία προσθήκης (παλαιότερα πρώτα)';

  @override
  String get adminRepoSortDateNewest => 'Ημερομηνία προσθήκης (νεότερα πρώτα)';

  @override
  String get adminRepoSortNameAsc => 'Αλφαβητικά (Α έως Ω)';

  @override
  String get adminRepoSortNameDesc => 'Αλφαβητικά (Ω έως Α)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Φόρτωση αναλυτικών στοιχείων διακομιστή... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Ίδια με την πηγή';

  @override
  String get imdbTop250Movies => 'IMDb: Κορυφαίες 250 ταινίες';

  @override
  String get imdbTop250TvShows => 'IMDb: Κορυφαίες 250 τηλεοπτικές σειρές';

  @override
  String get imdbMostPopularMovies => 'IMDb: Δημοφιλέστερες ταινίες';

  @override
  String get imdbMostPopularTvShows =>
      'IMDb: Δημοφιλέστερες τηλεοπτικές σειρές';

  @override
  String get imdbLowestRatedMovies =>
      'IMDb: Ταινίες με τη χαμηλότερη βαθμολογία';

  @override
  String get imdbTopEnglishMovies => 'IMDb: Κορυφαίες αγγλόφωνες ταινίες';

  @override
  String get addToWatchlist => 'Προσθήκη στη λίστα παρακολούθησης';

  @override
  String get removeFromWatchlist => 'Κατάργηση από τη λίστα παρακολούθησης';

  @override
  String get watchlistUpdateFailed =>
      'Δεν ήταν δυνατή η ενημέρωση της λίστας παρακολούθησης';

  @override
  String get adminSearchParameters => 'Παράμετροι Αναζήτησης';

  @override
  String get adminCurrentMetadata => 'Τρέχοντα Μεταδεδομένα';

  @override
  String get adminLabelYear => 'Έτος';

  @override
  String get adminLabelImdbId => 'Αναγνωριστικό IMDb';

  @override
  String get adminLabelTmdbMovieId => 'Αναγνωριστικό Ταινίας TheMovieDb';

  @override
  String get adminLabelTmdbBoxSetId =>
      'Αναγνωριστικό Συλλογής Ταινιών TheMovieDb';

  @override
  String get adminLabelTvdbBoxSetId => 'Αναγνωριστικό Συλλογής Ταινιών TheTVDB';

  @override
  String get adminLabelTvdbId => 'Αριθμητικό Αναγνωριστικό TheTVDB';

  @override
  String get adminLabelTvdbSlug => 'TheTVDB Slug Αναγνωριστικό Ταινίας';

  @override
  String get adminReplaceImages => 'Αντικατάσταση υπαρχουσών εικόνων';

  @override
  String get adminBackToSearch => 'Επιστροφή στα Κριτήρια Αναζήτησης';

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
