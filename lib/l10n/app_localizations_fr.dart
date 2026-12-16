// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'PREFERENCES DU COMPTE';

  @override
  String get interfaceLanguage => 'Langage de l\'interface';

  @override
  String get systemLanguageDefault => 'Langue du système';

  @override
  String get signIn => 'Se connecter';

  @override
  String get empty => 'Vide';

  @override
  String connectingToServer(String serverName) {
    return 'Connexion à $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Mot de passe';

  @override
  String get username => 'Nom d\'utilisateur';

  @override
  String get email => 'E-mail';

  @override
  String get quickConnectInstruction =>
      'Saisissez ce code dans le tableau de bord web de votre serveur :';

  @override
  String get waitingForAuthorization => 'En attente d\'autorisation…';

  @override
  String get back => 'Retour';

  @override
  String get serverUnavailable => 'Serveur indisponible';

  @override
  String get loginFailed => 'Échec de la connexion';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Quick Connect indisponible : $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Quick Connect indisponible ($status) : $detail';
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
  String get whosWatching => 'Qui regarde ?';

  @override
  String get addUser => 'Ajouter un utilisateur';

  @override
  String get selectServer => 'Sélectionner un serveur';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV version $version';
  }

  @override
  String get savedServers => 'Serveurs enregistrés';

  @override
  String get discoveredServers => 'Serveurs détectés';

  @override
  String get noneFound => 'Aucun serveur trouvé';

  @override
  String get unableToConnectToServer => 'Impossible de se connecter au serveur';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Ajouter un serveur';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Supprimer le serveur';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Supprimer « $serverName » de vos serveurs ?';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get remove => 'Retirer';

  @override
  String get connectToServer => 'Se connecter au serveur';

  @override
  String get serverAddress => 'Adresse du serveur';

  @override
  String get serverAddressHint => 'https://votre-serveur.exemple.com';

  @override
  String get connect => 'Se connecter';

  @override
  String get secureStorageUnavailable => 'Stockage sécurisé indisponible';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV n\'a pas pu accéder au trousseau de votre système. La connexion peut continuer, mais le stockage sécurisé des jetons peut rester indisponible tant que le trousseau n\'est pas déverrouillé.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Thème de l\'application';

  @override
  String get detailScreenStyle => 'Style de l\'écran de détails';

  @override
  String get detailScreenStyleSubtitle =>
      'Classique correspond à la mise en page centrée d\'origine de Moon TV. Moderne propose une mise en page cinématographique et adaptative.';

  @override
  String get detailScreenStyleMoonfin => 'Classique';

  @override
  String get detailScreenStyleModern => 'Moderne';

  @override
  String get expandedTabs => 'Onglets déployés';

  @override
  String get expandedTabsSubtitle =>
      'Affiche automatiquement le contenu des onglets pendant que vous les parcourez. Désactivez cette option pour ouvrir et fermer chaque onglet manuellement.';

  @override
  String get showTechnicalDetails => 'Afficher les détails techniques ?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Afficher le codec, la résolution et les informations de flux dans le résumé de la bannière';

  @override
  String get recommendationSystem => 'Système de recommandation';

  @override
  String get recommendationSystemSubtitle =>
      'Utilisez l\'algorithme local « Moon TV recommande » ou les mesures de similarité TMDb en ligne. Remarque : les recommandations en ligne nécessitent que Découvrir soit configuré.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV recommande';

  @override
  String get recommendationSystemTmdb => 'Similarité TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Appliquer la limite de classification parentale ?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Limiter les suggestions de « Moon TV recommande » selon la classification parentale du média ciblé';

  @override
  String get interfaceStyle => 'Style de l\'interface';

  @override
  String get interfaceStyleSubtitle =>
      'Automatique s\'adapte à votre appareil. Choisissez Apple ou Material pour forcer une apparence.';

  @override
  String get interfaceStyleAutomatic => 'Automatique';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Type d\'interface';

  @override
  String get interfaceLayoutSubtitle =>
      'Remplacer le type détecté si votre appareil n\'est pas reconnu correctement. Redémarrez Moon TV pour appliquer les modifications.';

  @override
  String get interfaceLayoutAutomatic => 'Automatique';

  @override
  String get interfaceLayoutTv => 'TV';

  @override
  String get interfaceLayoutDesktop => 'Ordinateur';

  @override
  String get interfaceLayoutPhone => 'Téléphone';

  @override
  String get glassQuality => 'Qualité de l\'effet verre';

  @override
  String get oledMode => 'Mode OLED';

  @override
  String get oledModeSubtitle =>
      'Approfondit les noirs et enrichit les visuels. Idéal sur les écrans OLED.';

  @override
  String get oledModeSubtle => 'Subtil';

  @override
  String get oledModeVivid => 'Éclatant';

  @override
  String get glassQualitySubtitle =>
      'Auto choisit le meilleur effet verre pour cet appareil. Complet force un vrai flou ; Réduite utilise un effet verre léger qui économise le GPU.';

  @override
  String get glassQualityAuto => 'Auto';

  @override
  String get glassQualityFull => 'Complète';

  @override
  String get glassQualityReduced => 'Réduite';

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
      'Appliquez un thème entièrement personnalisé et basculez entre une interface d\'inspiration Apple ou Material.';

  @override
  String get customThemeTitle => 'Thème personnalisé';

  @override
  String get customThemeSubtitle =>
      'Les thèmes personnalisés modifient les éléments visuels dans tout Moon TV. Choisissez l\'une de ces options selon votre style.';

  @override
  String get keyboardPreferSystemIme => 'Préférer le clavier système';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Utilisez la méthode de saisie de votre appareil par défaut pour la saisie de texte';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Classique';

  @override
  String get themeMoonfinSubtitle =>
      'L’apparence par défaut d’origine, épurée.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Style Synthwave avec lueur magenta, texte cyan et contraste chromé plus fort';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Style \"Verre liquide\" avec arrière-plan en dégradé animé, surfaces dépolies et touches de bleu Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Style pixel-art rétro avec une palette épaisse, des bordures carrées, des ombres portées franches et une police pixelisée';

  @override
  String get embyConnectSignInSubtitle =>
      'Connectez-vous avec votre compte Emby Connect';

  @override
  String get emailOrUsername => 'E-mail ou nom d\'utilisateur';

  @override
  String get selectAServer => 'Sélectionner un serveur';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get noLinkedServers => 'Aucun serveur lié à ce compte Emby Connect';

  @override
  String get invalidEmbyConnectCredentials =>
      'Identifiants Emby Connect invalides';

  @override
  String get invalidEmbyConnectLogin =>
      'Nom d\'utilisateur ou mot de passe Emby Connect invalide';

  @override
  String get embyConnectExchangeNotSupported =>
      'Le serveur ne prend pas en charge l\'échange Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Erreur réseau lors du contact avec Emby Connect ou le serveur sélectionné';

  @override
  String get loadingLinkedServers => 'Chargement des serveurs liés…';

  @override
  String get connectingToServerEllipsis => 'Connexion au serveur…';

  @override
  String get noReachableAddress => 'Aucune adresse accessible fournie';

  @override
  String get invalidServerExchangeResponse =>
      'Réponse invalide du point de terminaison d\'échange du serveur';

  @override
  String unableToConnectTo(String target) {
    return 'Impossible de se connecter à $target';
  }

  @override
  String get exitApp => 'Quitter Moon TV ?';

  @override
  String get exitAppConfirmation => 'Voulez-vous vraiment quitter ?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Quitter';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'En pause';

  @override
  String get gameSaveState => 'Sauvegarder';

  @override
  String get games => 'Jeux';

  @override
  String get gameLoadState => 'Charger une sauvegarde';

  @override
  String get gameFastForward => 'Avance rapide';

  @override
  String get gameEmulatorSettings => 'Paramètres d\'émulateur';

  @override
  String get gameNoCoreOptions => 'Ce cœur ne propose aucune option réglable.';

  @override
  String get gameHoldToOpenMenu => 'Gardez appuyé pour ouvrir le menu';

  @override
  String get gamePlaybackUnsupported =>
      'La lecture de jeux n\'est pas encore prise en charge sur cet appareil.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded =>
      'Impossible de charger les sections d\'accueil';

  @override
  String get noHomeRowsHint =>
      'Essayez d\'actualiser ou de réduire les sections d\'accueil actives.';

  @override
  String get retryHomeRows => 'Réessayer les sections d\'accueil';

  @override
  String get guide => 'Guide';

  @override
  String get recordings => 'Enregistrements';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Programmation';

  @override
  String get noItemsFound => 'Aucun élément trouvé';

  @override
  String get home => 'Accueil';

  @override
  String get browseAll => 'Tout parcourir';

  @override
  String get genres => 'Genres';

  @override
  String get collectionPlaceholder =>
      'Les éléments de la collection apparaîtront ici';

  @override
  String get browseByLetter => 'Parcourir par lettre';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'La navigation alphabétique apparaîtra ici';

  @override
  String get suggestions => 'Suggestions';

  @override
  String get suggestionsPlaceholder => 'Les éléments suggérés apparaîtront ici';

  @override
  String get failedToLoadLibraries => 'Impossible de charger les bibliothèques';

  @override
  String get noLibrariesFound => 'Aucune bibliothèque trouvée';

  @override
  String get library => 'Bibliothèque';

  @override
  String get displaySettings => 'Paramètres d\'affichage';

  @override
  String get allGenres => 'Tous les genres';

  @override
  String get noGenresFound => 'Aucun genre trouvé';

  @override
  String failedToLoadFolderError(String error) {
    return 'Échec du chargement du dossier : $error';
  }

  @override
  String get thisFolderIsEmpty => 'Ce dossier est vide';

  @override
  String itemCountLabel(int count) {
    return '$count éléments';
  }

  @override
  String get failedToLoadFavorites => 'Impossible de charger les favoris';

  @override
  String get retry => 'Réessayer';

  @override
  String get noFavoritesYet => 'Aucun favori pour le moment';

  @override
  String get favorites => 'Favoris';

  @override
  String totalCountItems(int count) {
    return '$count Articles';
  }

  @override
  String get continuing => 'En cours';

  @override
  String get ended => 'Terminée';

  @override
  String get sortAndFilter => 'Trier et filtrer';

  @override
  String get sortBy => 'Trier par';

  @override
  String get display => 'Affichage';

  @override
  String get small => 'Petit';

  @override
  String get medium => 'Moyen';

  @override
  String get large => 'Grand';

  @override
  String get scrollDirection => 'Sens de défilement';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genres';
  }

  @override
  String get views => 'Vues';

  @override
  String get albums => 'Albums';

  @override
  String get albumArtists => 'Artistes de l\'album';

  @override
  String get artists => 'Artistes';

  @override
  String get bookmarks => 'Marque-pages';

  @override
  String get noSavedBookmarks =>
      'Aucun marque-page enregistré pour ce titre pour le moment.';

  @override
  String get openBook => 'Ouvrir le livre';

  @override
  String get chapter => 'Chapitre';

  @override
  String get page => 'Page';

  @override
  String get bookmark => 'Marque-page';

  @override
  String get justNow => 'À l\'instant';

  @override
  String minutesAgo(int count) {
    return 'il y a ${count}m';
  }

  @override
  String hoursAgo(int count) {
    return 'il y a ${count}h';
  }

  @override
  String daysAgo(int count) {
    return 'il y a ${count}j';
  }

  @override
  String get discoverySubjects => 'Sujets de découverte';

  @override
  String get pickDiscoverySubjects =>
      'Choisissez quels flux de sujets afficher dans Découvrir.';

  @override
  String get apply => 'Appliquer';

  @override
  String get openLink => 'Ouvrir le lien';

  @override
  String get scanWithYourPhone => 'Scannez avec votre téléphone';

  @override
  String get audiobookGenres => 'Genres de livres audio';

  @override
  String get pickAudiobookGenres =>
      'Choisissez quels genres afficher dans Découvrir pour les livres audio.';

  @override
  String get discoverAudiobooks => 'Découvrir des livres audio';

  @override
  String get librivoxDescription =>
      'Titres populaires du domaine public de LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count titres';
  }

  @override
  String get scrollLeft => 'Faire défiler vers la gauche';

  @override
  String get scrollRight => 'Faire défiler vers la droite';

  @override
  String get scrollToTop => 'Revenir en haut';

  @override
  String get couldNotLoadGenre =>
      'Impossible de charger ce genre pour le moment.';

  @override
  String get continueReading => 'Continuer la lecture';

  @override
  String get savedHighlights => 'Surlignages enregistrés';

  @override
  String get continueListening => 'Continuer l\'écoute';

  @override
  String get listen => 'Écouter';

  @override
  String get resume => 'Reprendre';

  @override
  String get failedToLoadLibrary => 'Impossible de charger la bibliothèque';

  @override
  String get popularNow => 'Populaire en ce moment';

  @override
  String get savedForLater => 'Enregistré pour plus tard';

  @override
  String get topListens => 'Les plus écoutés';

  @override
  String get unreadDiscoveries => 'Découvertes non lues';

  @override
  String get pickUpAgain => 'Reprendre';

  @override
  String get bookHighlightsDescription =>
      'Vos livres favoris, en cours de lecture ou contenant des passages surlignés.';

  @override
  String get handPickedFromLibrary => 'Sélectionnés dans votre bibliothèque.';

  @override
  String get handPickedFromListeningQueue =>
      'Sélectionnés dans votre file d\'écoute.';

  @override
  String get booksWithHighlights =>
      'Livres favoris, en cours de lecture ou contenant des passages surlignés.';

  @override
  String get jumpBackNarration =>
      'Reprenez l\'écoute sans chercher où vous en étiez.';

  @override
  String get unreadBooksReady =>
      'Des livres non lus pour votre prochaine heure de calme.';

  @override
  String get quickAccessFavorites =>
      'Accès rapide aux livres auxquels vous revenez souvent.';

  @override
  String get searchAudiobooks => 'Rechercher des livres audio';

  @override
  String get searchYourLibrary => 'Rechercher dans votre bibliothèque';

  @override
  String get pickUpStory => 'Reprenez l\'histoire là où vous l\'avez laissée';

  @override
  String get savedPlacesChapters =>
      'Vos emplacements enregistrés et chapitres inachevés';

  @override
  String authorsCount(int count) {
    return '$count auteurs';
  }

  @override
  String genresCount(int count) {
    return '$count genres';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% terminé';
  }

  @override
  String get readyWhenYouAre => 'Prêt quand vous l’êtes';

  @override
  String get details => 'Détails';

  @override
  String get listeningRoom => 'Salle d\'écoute';

  @override
  String get bookmarksAndProgress => 'Marque-pages et progression';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count titres organisés pour une navigation privilégiant la lecture.';
  }

  @override
  String get titles => 'Titres';

  @override
  String get allTitles => 'Tous les titres';

  @override
  String get authors => 'Auteurs';

  @override
  String get browseByAuthor => 'Parcourir par auteur';

  @override
  String get browseByGenre => 'Parcourir par genre';

  @override
  String get discover => 'Découvrir';

  @override
  String get trendingTitlesOpenLibrary =>
      'Titres tendance par sujet depuis Open Library.';

  @override
  String get noBookmarkedItems =>
      'Aucun élément dans les marque-pages pour le moment';

  @override
  String get nothingMatchesSection =>
      'Rien ne correspond encore à cette section. Essayez un autre onglet ou revenez une fois la synchronisation de la bibliothèque terminée.';

  @override
  String noLabelFound(String label) {
    return 'Aucun $label trouvé';
  }

  @override
  String get folder => 'Dossier';

  @override
  String get filters => 'Filtres';

  @override
  String get readingStatus => 'Statut de lecture';

  @override
  String get playedStatus => 'Statut de visionnage';

  @override
  String get readStatus => 'Lu';

  @override
  String get watched => 'Vu';

  @override
  String get unwatched => 'Non vu';

  @override
  String get seriesStatus => 'Statut de la série';

  @override
  String get allLibraries => 'Toutes les bibliothèques';

  @override
  String get books => 'Livres';

  @override
  String get latestBooks => 'Livres récemment ajoutés';

  @override
  String get latestAudiobooks => 'Livres audio récemment ajoutés';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Livre';

  @override
  String get bookFormatAudiobook => 'Livre audio';

  @override
  String bookPercentRead(int percent) {
    return '$percent% lu';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time restant';
  }

  @override
  String get bookHeroRead => 'Lire';

  @override
  String get bookHeroListen => 'Écouter';

  @override
  String get author => 'Auteur';

  @override
  String get unknownAuthor => 'Auteur inconnu';

  @override
  String get uncategorized => 'Non classé';

  @override
  String get overview => 'Aperçu';

  @override
  String get noLibrivoxDescription =>
      'Aucune description fournie par LibriVox pour ce titre pour le moment.';

  @override
  String get readers => 'Lecteurs';

  @override
  String get openLinks => 'Ouvrir les liens';

  @override
  String get librivoxPage => 'Page LibriVox';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'Flux RSS';

  @override
  String get downloadZip => 'Télécharger le ZIP';

  @override
  String sectionCountLabel(int count) {
    return '$count rubriques';
  }

  @override
  String get noOpenLibraryOverview =>
      'Aucun aperçu disponible depuis Open Library pour ce titre pour le moment.';

  @override
  String get subjects => 'Sujets';

  @override
  String get all => 'Tout';

  @override
  String booksCount(int count) {
    return '$count livres';
  }

  @override
  String get couldNotLoadSubject =>
      'Impossible de charger ce sujet pour le moment.';

  @override
  String get audiobookDetails => 'Détails du livre audio';

  @override
  String authorsCountTitle(int count) {
    return '$count Auteurs';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres audio',
      one: '1 livre audio',
      zero: '0 livre audio',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Liste des pistes';

  @override
  String get itemListPlaceholder => 'La liste des éléments apparaîtra ici';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Supprimer';

  @override
  String get save => 'Enregistrer';

  @override
  String get moreLikeThis => 'Plus de ce genre';

  @override
  String get castAndCrew => 'Casting et équipe';

  @override
  String get collection => 'Collection';

  @override
  String get episodes => 'Épisodes';

  @override
  String get seasons => 'Saisons';

  @override
  String get chapters => 'Chapitres';

  @override
  String get features => 'Bonus';

  @override
  String get movies => 'Films';

  @override
  String get musicVideos => 'Vidéoclips';

  @override
  String get series => 'Séries';

  @override
  String get other => 'Autres';

  @override
  String get discography => 'Discographie';

  @override
  String get similarArtists => 'Artistes similaires';

  @override
  String get tableOfContents => 'Table des matières';

  @override
  String get tracklist => 'Liste des pistes';

  @override
  String discNumber(int number) {
    return 'Disque $number';
  }

  @override
  String get biography => 'Biographie';

  @override
  String get authorDetails => 'Détails de l\'auteur';

  @override
  String get noOverviewAvailable =>
      'Aucun résumé disponible pour ce titre pour le moment.';

  @override
  String get noBiographyAvailable =>
      'Aucune biographie disponible pour cet auteur.';

  @override
  String get noBooksFound => 'Aucun livre trouvé pour cet auteur.';

  @override
  String get unableToLoadAuthorDetails =>
      'Impossible de charger les détails de l\'auteur pour le moment.';

  @override
  String firstPublished(int year) {
    return 'Première publication $year';
  }

  @override
  String published(int year) {
    return 'Publié $year';
  }

  @override
  String get publicationDateUnknown => 'Date de publication inconnue';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Saisons',
      one: '1 Saison',
      zero: '0 Saison',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Se termine à $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Objets';

  @override
  String get extras => 'Extras';

  @override
  String get behindTheScenes => 'Coulisses';

  @override
  String get deletedScenes => 'Scènes supprimées';

  @override
  String get featurettes => 'Featurettes';

  @override
  String get interviews => 'Interviews';

  @override
  String get scenes => 'Scènes';

  @override
  String get shorts => 'Courts-métrages';

  @override
  String timeRemaining(String time) {
    return '$time restante';
  }

  @override
  String endsIn(String time) {
    return 'Fin dans $time';
  }

  @override
  String get view => 'Voir';

  @override
  String get resumeReading => 'Reprendre la lecture';

  @override
  String get read => 'Lire';

  @override
  String resumeFrom(String position) {
    return 'Reprendre de $position';
  }

  @override
  String get startOver => 'Recommencer';

  @override
  String get restart => 'Redémarrer';

  @override
  String get readOffline => 'Lire hors ligne';

  @override
  String get playOffline => 'Lire hors ligne';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Sous-titres';

  @override
  String get version => 'Version';

  @override
  String get cast => 'Diffuser';

  @override
  String get castMembers => 'Distribution';

  @override
  String get trailer => 'Bande-annonce';

  @override
  String get finished => 'Terminé';

  @override
  String get unread => 'Non lu';

  @override
  String get favorited => 'En favori';

  @override
  String get favorite => 'Favori';

  @override
  String get playlist => 'Playlist';

  @override
  String get downloaded => 'Téléchargé';

  @override
  String get finalizingDownload => 'Finalisation…';

  @override
  String get queuedDownload => 'En file d\'attente';

  @override
  String get downloadAll => 'Tout télécharger';

  @override
  String get download => 'Télécharger';

  @override
  String get deleteDownloaded => 'Supprimer les téléchargements';

  @override
  String get goToSeries => 'Aller à la série';

  @override
  String get editMetadata => 'Modifier les métadonnées';

  @override
  String get less => 'Moins';

  @override
  String get more => 'Plus';

  @override
  String get deleteItem => 'Supprimer l\'élément';

  @override
  String get deletePlaylist => 'Supprimer la Playlist';

  @override
  String get deletePlaylistMessage => 'Supprimer cette Playlist du serveur ?';

  @override
  String get deleteItemMessage => 'Supprimer cet élément du serveur ?';

  @override
  String get failedToDeletePlaylist => 'Échec de la suppression de la playlist';

  @override
  String get failedToDeleteItem => 'Échec de la suppression de l\'élément';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Échec de la suppression avec l\'erreur suivante : $error';
  }

  @override
  String get renamePlaylist => 'Renommer la Playlist';

  @override
  String get playlistName => 'Nom de la Playlist';

  @override
  String get deleteDownloadedAlbum => 'Supprimer l\'album téléchargé';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Supprimer les pistes téléchargées pour \"$title\" ?';
  }

  @override
  String get downloadedTracksDeleted => 'Pistes téléchargées supprimées';

  @override
  String get downloadedTracksDeleteFailed =>
      'Certaines pistes téléchargées n\'ont pas pu être supprimées';

  @override
  String get noTracksLoaded => 'Aucune piste chargée';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Aucun $itemLabel chargé';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Téléchargement de $title ($count éléments)…';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Êtes-vous sûr de vouloir supprimer « $name » du serveur ? Cette action ne peut pas être annulée.';
  }

  @override
  String get itemDeleted => 'Élément supprimé';

  @override
  String get noPlayableTrailerFound => 'Aucune bande-annonce lisible trouvée.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Format de livre non pris en charge : .$extension';
  }

  @override
  String get audioTrack => 'Piste audio';

  @override
  String get subtitleTrack => 'Piste de sous-titres';

  @override
  String get none => 'Aucun';

  @override
  String get downloadSubtitlesLabel => 'Télécharger des sous-titres…';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Rechercher avec le plugin OpenSubtitles';

  @override
  String get downloadSubtitles => 'Télécharger des sous-titres';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid =>
      'Le sous-titre sélectionné n\'est pas valide.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Sous-titre téléchargé et sélectionné : $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Sous-titre téléchargé. Il peut mettre un moment à apparaître pendant que Jellyfin actualise l\'élément.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Aucun sous-titre distant trouvé pour $language.';
  }

  @override
  String get selectVersion => 'Choisir une version';

  @override
  String versionNumber(int number) {
    return 'Version $number';
  }

  @override
  String get downloadAllQuality => 'Tout télécharger — Qualité';

  @override
  String get downloadQuality => 'Qualité du téléchargement';

  @override
  String get originalFileNoReencoding => 'Fichier original, sans réencodage';

  @override
  String get originalFilesNoReencoding => 'Fichiers originaux, sans réencodage';

  @override
  String get noEpisodesLoaded => 'Aucun épisode chargé';

  @override
  String downloadingItem(String name, String quality) {
    return 'Téléchargement de $name ($quality)…';
  }

  @override
  String get deleteDownloadedFiles => 'Supprimer les fichiers téléchargés';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Supprimer les fichiers locaux pour $typeLabel ?\n\nCela libérera de l\'espace de stockage. Vous pourrez retélécharger plus tard.';
  }

  @override
  String get downloadedFilesDeleted => 'Fichiers téléchargés supprimés';

  @override
  String get failedToDeleteFiles => 'Échec de la suppression des fichiers';

  @override
  String get deleteFiles => 'Supprimer les fichiers';

  @override
  String get director => 'RÉALISATEUR';

  @override
  String get starring => 'AVEC';

  @override
  String get directors => 'RÉALISATEURS';

  @override
  String get writer => 'SCÉNARISTE';

  @override
  String get writers => 'SCÉNARISTES';

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+ $count autres',
      one: '+ 1 autre',
    );
    return '$_temp0';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Épisodes';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return 'Épisode $number';
  }

  @override
  String chapterNumber(int number) {
    return 'Chapitre $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistes',
      one: '1 piste',
      zero: '0 piste',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapitres',
      one: '1 chapitre',
      zero: '0 chapitre',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Né $date';
  }

  @override
  String died(String date) {
    return 'Décédé $date';
  }

  @override
  String age(int age) {
    return 'Âge $age';
  }

  @override
  String get showLess => 'Voir moins';

  @override
  String get readMore => 'Lire plus';

  @override
  String get shuffle => 'Aléatoire';

  @override
  String get shuffleAll => 'Tout lire en aléatoire';

  @override
  String get shuffleAllMusic => 'Lire toute la musique en aléatoire';

  @override
  String get carSignInPrompt => 'Connectez-vous à Moon TV sur votre téléphone';

  @override
  String get carServerUnreachable => 'Impossible de joindre votre serveur';

  @override
  String downloadsCount(int count) {
    return '$count téléchargements';
  }

  @override
  String get perfectMatch => 'Correspondance parfaite';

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
    return '$count canaux';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stéréo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Les sous-titres distants $action nécessitent l\'autorisation de gestion des sous-titres Jellyfin pour cet utilisateur.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Impossible de $action les sous-titres : ce titre est introuvable.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Le sous-titre distant $action a échoué : $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Impossible de $action les sous-titres pour le moment. Réessayez dans un instant.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Échec de la $action sous-titres distants.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'tous les épisodes téléchargés pour \"$name\"';
  }

  @override
  String get deleteSeasonFiles =>
      'tous les épisodes téléchargés de cette saison';

  @override
  String get stillWatching => 'Vous regardez encore ?';

  @override
  String get unableToLoadTrailerStream =>
      'Impossible de charger le flux de la bande-annonce.';

  @override
  String get trailerTimedOut =>
      'Délai d\'attente dépassé lors du chargement de la bande-annonce.';

  @override
  String get playbackFailedForTrailer =>
      'La lecture de cette bande-annonce a échoué.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'La diffusion n\'est pas disponible pendant la lecture hors ligne.';

  @override
  String castActionFailed(String label, String error) {
    return '$label échec de l\'action : $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Échec de la définition du volume de diffusion : $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Contrôles';
  }

  @override
  String get deviceVolume => 'Volume de l\'appareil';

  @override
  String get unavailable => 'Indisponible';

  @override
  String get syncPosition => 'Synchroniser la position';

  @override
  String stopCast(String label) {
    return 'Arrêtez $label';
  }

  @override
  String get queueIsEmpty => 'La file d\'attente est vide';

  @override
  String trackNumber(int number) {
    return 'Suivre $number';
  }

  @override
  String get remotePlayback => 'Lecture à distance';

  @override
  String get castingToGoogleCast => 'Diffusion vers Google Cast';

  @override
  String get castingViaAirPlay => 'Diffusion via AirPlay';

  @override
  String get castingViaDlna => 'Diffusion via DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds secondes';
  }

  @override
  String get longPressToUnlock => 'Appui long pour déverrouiller';

  @override
  String get off => 'Désactivé';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Auto';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbit/s';
  }

  @override
  String get bitrateOverride => 'Débit forcé';

  @override
  String get audioDelay => 'Décalage audio';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Décalage des sous-titres';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get playbackInformation => 'Informations de lecture';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Lecture';

  @override
  String get playMethod => 'Méthode de lecture';

  @override
  String get directPlay => 'Lecture directe';

  @override
  String get transcoding => 'Transcodage';

  @override
  String get transcodeReasons => 'Raisons du transcodage';

  @override
  String get player => 'Lecteur';

  @override
  String get container => 'Conteneur';

  @override
  String get bitrate => 'Débit';

  @override
  String get video => 'Vidéo';

  @override
  String get resolution => 'Résolution';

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
  String get videoBitrate => 'Débit vidéo';

  @override
  String get track => 'Piste';

  @override
  String get channels => 'Canaux';

  @override
  String get audioBitrate => 'Débit audio';

  @override
  String get sampleRate => 'Fréquence d\'échantillonnage';

  @override
  String get format => 'Format';

  @override
  String get type => 'Taper';

  @override
  String get external => 'Externe';

  @override
  String get embedded => 'Intégré';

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
    return '$protocol erreur de session';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Échec du chargement des détails du livre : $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Le rendu EPUB intégré n\'est pas encore disponible sur cette plateforme.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Ce format (.$extension) ne peut pas encore être rendu dans l\'application.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Le rendu intégré des documents n\'est pas disponible sur cette plateforme.';

  @override
  String get couldNotOpenExternalViewer =>
      'Impossible d\'ouvrir la visionneuse externe.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Échec de l\'ouverture du lecteur intégré à l\'application : $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Signet déjà enregistré sur $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Signet ajouté : $label';
  }

  @override
  String get noBookmarksYet =>
      'Aucun signet pour le moment.\nTouchez l\'icône de signet pendant la lecture pour enregistrer votre position.';

  @override
  String get noTableOfContentsAvailable =>
      'Aucune table des matières disponible';

  @override
  String pageLabel(int number) {
    return 'Page $number';
  }

  @override
  String get position => 'Position';

  @override
  String get bookReader => 'Lecteur de livres';

  @override
  String formatExtension(String extension) {
    return 'Format : .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% lu';
  }

  @override
  String get updating => 'Mise à jour…';

  @override
  String get markUnread => 'Marquer comme non lu';

  @override
  String get markAsRead => 'Marquer comme lu';

  @override
  String get reloadReader => 'Recharger le lecteur';

  @override
  String get noPagesFound => 'Aucune page trouvée.';

  @override
  String get failedToDecodePageImage =>
      'Impossible de décoder l\'image de la page.';

  @override
  String resetZoom(String zoom) {
    return 'Réinitialiser le zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Page simple';

  @override
  String get twoPageSpread => 'Double page';

  @override
  String get addBookmark => 'Ajouter un signet';

  @override
  String get bookmarksEllipsis => 'Signets…';

  @override
  String get markedAsRead => 'Marqué comme lu';

  @override
  String get markedAsUnread => 'Marqué comme non lu';

  @override
  String failedToUpdateReadState(String error) {
    return 'Échec de la mise à jour de l\'état de lecture : $error';
  }

  @override
  String get themeSystem => 'Thème : Système';

  @override
  String get themeLight => 'Thème : Clair';

  @override
  String get themeDark => 'Thème : Sombre';

  @override
  String get themeSepia => 'Thème : Sépia';

  @override
  String get invertColorsFixedLayout =>
      'Inverser les couleurs (mise en page fixe)';

  @override
  String get invertColorsPdf => 'Inverser les couleurs (PDF)';

  @override
  String get preparingInAppReader => 'Préparation du lecteur intégré…';

  @override
  String get pdfDataNotAvailable => 'Données PDF indisponibles.';

  @override
  String get readerFallbackModeActive => 'Mode de secours du lecteur activé';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Cette plateforme ne peut pas héberger le moteur de documents intégré pour les fichiers $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Utilisez « Recharger le lecteur » après être passé à une plateforme prise en charge (Android, iOS, macOS).';

  @override
  String get openExternally => 'Ouvrir à l’extérieur';

  @override
  String get noEpubChaptersFound => 'Aucun chapitre EPUB trouvé.';

  @override
  String get readerNotReady => 'Lecteur non prêt.';

  @override
  String get seriesRecordings => 'Enregistrements de séries';

  @override
  String get now => 'Maintenant';

  @override
  String get sports => 'Sportif';

  @override
  String get news => 'Actualités';

  @override
  String get kids => 'Enfants';

  @override
  String get premiere => 'Première';

  @override
  String get guideTimeline => 'Grille des Programmes';

  @override
  String failedToLoadGuide(String error) {
    return 'Échec du chargement du guide : $error';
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
  String get noChannelsFound => 'Aucune chaîne trouvée';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'EN DIRECT';

  @override
  String guideNextProgram(String time, String title) {
    return 'A suivre : $time   $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '${minutes}min restantes';
  }

  @override
  String guideHoursLeft(int hours) {
    return '${hours}h restantes';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '${hours}h ${minutes}min restantes';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Retiré des chaînes favorites';

  @override
  String get addedToFavoriteChannels => 'Ajouté aux chaînes favorites';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Échec de la mise à jour de la chaîne favorite';

  @override
  String get unfavoriteChannel => 'Retirer des favoris';

  @override
  String get favoriteChannel => 'Ajouter aux favoris';

  @override
  String get record => 'Enregistrer';

  @override
  String get cancelRecordingAction => 'Annuler l\'enregistrement';

  @override
  String get programSetToRecord => 'Programme prêt à enregistrer';

  @override
  String get recordingCancelled => 'Enregistrement annulé';

  @override
  String get unableToCreateRecording => 'Impossible de créer un enregistrement';

  @override
  String get recordSeries => 'Enregistrer la série';

  @override
  String get seriesSetToRecord => 'Enregistrement de la série programmé';

  @override
  String get seriesRecordingCancelled => 'Enregistrement de la série annulé';

  @override
  String get unableToCreateSeriesRecording =>
      'Impossible de programmer l\'enregistrement de la série';

  @override
  String get watch => 'Regarder';

  @override
  String get close => 'Fermer';

  @override
  String failedToPlayChannel(String name) {
    return 'Échec de la lecture de $name';
  }

  @override
  String get failedToLoadRecordings =>
      'Échec du chargement des enregistrements';

  @override
  String get scheduledInNext24Hours => 'Prévu dans les 24 prochaines heures';

  @override
  String get recentRecordings => 'Enregistrements récents';

  @override
  String get tvSeries => 'Séries TV';

  @override
  String get failedToLoadSchedule => 'Échec du chargement de la programmation';

  @override
  String get noScheduledRecordings => 'Aucun enregistrement programmé';

  @override
  String get cancelRecording => 'Annuler l’enregistrement ?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Annuler l\'enregistrement programmé de \"$name\" ?';
  }

  @override
  String get no => 'Non';

  @override
  String get yesCancel => 'Oui, annuler';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording =>
      'Échec de l’annulation de l’enregistrement';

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
      'Échec du chargement des enregistrements de séries';

  @override
  String get noSeriesRecordings => 'Aucun enregistrement de série';

  @override
  String get cancelSeriesRecording => 'Annuler l’enregistrement de la série';

  @override
  String get cancelSeriesRecordingQuestion =>
      'Annuler l’enregistrement de la série ?';

  @override
  String stopRecordingName(String name) {
    return 'Arrêter l\'enregistrement de \"$name\" ?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Échec de l’annulation de l’enregistrement de la série';

  @override
  String get searchThisLibrary => 'Rechercher dans cette bibliothèque…';

  @override
  String get searchEllipsis => 'Rechercher…';

  @override
  String noResultsForQuery(String query) {
    return 'Aucun résultat pour \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Échec de la recherche : $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Type de compte Découvrir';

  @override
  String get jellyfinAccount => 'Compte du serveur';

  @override
  String get localAccount => 'Local';

  @override
  String get savedMedia => 'Médias enregistrés';

  @override
  String get tvShows => 'Séries TV';

  @override
  String get music => 'Musique';

  @override
  String get musicAlbums => 'Albums musicaux';

  @override
  String get noMediaInFilter => 'Aucun média dans ce filtre';

  @override
  String get noDownloadedMediaYet => 'Aucun média téléchargé pour le moment';

  @override
  String get browseLibrary => 'Parcourir la bibliothèque';

  @override
  String get deleteDownload => 'Supprimer le téléchargement';

  @override
  String removeItemAndFiles(String name) {
    return 'Supprimer \"$name\" et ses fichiers ?';
  }

  @override
  String tracksCount(int count) {
    return '$count pistes';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Lire l’album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Échec du chargement de l\'album : $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Aucune piste téléchargée trouvée pour $name.';
  }

  @override
  String get season => 'Saison';

  @override
  String get errorLoadingEpisodes => 'Erreur lors du chargement des épisodes';

  @override
  String get noDownloadedEpisodes => 'Aucun épisode téléchargé';

  @override
  String get deleteEpisode => 'Supprimer l’épisode';

  @override
  String removeName(String name) {
    return 'Supprimer \"$name\" ?';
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
    return 'Épisode $number';
  }

  @override
  String get seriesNotFound => 'Série introuvable';

  @override
  String get errorLoadingSeries => 'Erreur lors du chargement de la série';

  @override
  String get downloadedEpisodes => 'Épisodes téléchargés';

  @override
  String seasonNumber(int number) {
    return 'Saison $number';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Spéciaux';

  @override
  String get deleteSeason => 'Supprimer la saison';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Supprimer tous les épisodes téléchargés dans $season ?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count épisodes',
      one: '1 épisode',
      zero: '0 épisode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Gestion du stockage';

  @override
  String get storageBreakdown => 'Répartition du stockage';

  @override
  String get downloadedItems => 'Éléments téléchargés';

  @override
  String get deleteAllDownloads => 'Supprimer tous les téléchargements';

  @override
  String get deleteAllDownloadsWarning =>
      'Cela supprimera tous les fichiers média téléchargés et ne pourra pas être annulé.';

  @override
  String get deleteAll => 'Tout supprimer';

  @override
  String get deleteSelected => 'Supprimer la sélection';

  @override
  String deleteSelectedCount(int count) {
    return 'Supprimer $count éléments téléchargés ?';
  }

  @override
  String get musicAndAudiobooks => 'Musique et livres audio';

  @override
  String get images => 'Images';

  @override
  String get database => 'Base de données';

  @override
  String ofStorageLimit(String limit) {
    return 'de $limit limite';
  }

  @override
  String get settings => 'Paramètres';

  @override
  String get settingsSearchHint => 'Rechercher dans les réglages';

  @override
  String get authentication => 'Authentification';

  @override
  String get autoLoginServerManagement =>
      'Connexion auto, gestion des serveurs';

  @override
  String get pinCode => 'Code PIN';

  @override
  String get setUpPinCodeProtection => 'Configurer la protection par code PIN';

  @override
  String get parentalControls => 'Contrôle parental';

  @override
  String get contentRatingRestrictions => 'Restrictions de classification';

  @override
  String get bitRateResolutionBehavior => 'Débit, résolution, comportement';

  @override
  String get languageSizeAppearance => 'Langue, taille, apparence';

  @override
  String get qualityStorage => 'Qualité, stockage';

  @override
  String get serverSyncAndPluginStatus =>
      'Synchro du serveur et statut du plugin';

  @override
  String get mediaRequestIntegration => 'Intégration des demandes de médias';

  @override
  String get switchServer => 'Changer de serveur';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get versionLicenses => 'Version, licences';

  @override
  String get account => 'Compte';

  @override
  String get signInAndSecurity => 'Connexion et sécurité';

  @override
  String get administration => 'Administration';

  @override
  String get serverSettingsUsersLibraries =>
      'Paramètres serveur, utilisateurs, bibliothèques';

  @override
  String get customization => 'Personnalisation';

  @override
  String get themeAndLayout => 'Thème et mise en page';

  @override
  String get videoAndSubtitles => 'Vidéo et sous-titres';

  @override
  String get integrations => 'Intégrations';

  @override
  String get pluginAndRequests => 'Plugin et demandes';

  @override
  String get customizeAccountPlaybackInterface =>
      'Personnaliser le compte, la lecture et le comportement de l’interface';

  @override
  String optionsCount(int count) {
    return '$count options';
  }

  @override
  String get themeAndAppearance => 'Thème et apparence';

  @override
  String get focusBorderColor => 'Couleur de la bordure de sélection';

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
  String get watchedIndicators => 'Indicateurs de visionnage';

  @override
  String get always => 'Toujours';

  @override
  String get mixedRowsOnly => 'Rangées mixtes uniquement';

  @override
  String get hideUnwatched => 'Masquer les non vus';

  @override
  String get episodesOnly => 'Épisodes uniquement';

  @override
  String get never => 'Jamais';

  @override
  String get focusExpansionAnimation => 'Animation d’agrandissement du focus';

  @override
  String get desktopUiScale => 'Taille de l\'interface utilisateur';

  @override
  String get scaleFocusedCards =>
      'Agrandir les cartes et vignettes focalisées ou survolées';

  @override
  String get backgroundBackdrops => 'Arrière-plans illustrés';

  @override
  String get showBackdropImages =>
      'Afficher des images d’arrière-plan derrière le contenu';

  @override
  String get seriesThumbnails => 'Afficher le visuel de la série';

  @override
  String get seriesThumbnailsDescription =>
      'Pour les séries TV, utiliser le visuel principal de la série au lieu de la miniature de l\'épisode.';

  @override
  String get homeRowInfoOverlay =>
      'Superposition d’infos des rangées d’accueil';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Afficher le titre et les métadonnées lors de la navigation sur l’accueil';

  @override
  String get clockDisplay => 'Affichage de l’horloge';

  @override
  String get inMenus => 'Dans les menus';

  @override
  String get inVideo => 'Dans la vidéo';

  @override
  String get seasonalEffects => 'Effets saisonniers';

  @override
  String get seasonalEffectsDescription =>
      'Effets visuels et décorations saisonnières';

  @override
  String get snow => 'Neige';

  @override
  String get fireworks => 'Feux d’artifice';

  @override
  String get confetti => 'Confettis';

  @override
  String get fallingLeaves => 'Feuilles tombantes';

  @override
  String get themeMusic => 'Thème musical';

  @override
  String get playThemeMusicOnDetailPages =>
      'Lire le thème musical sur les pages de détail';

  @override
  String get themeMusicVolume => 'Volume du thème musical';

  @override
  String get themeMusicSettingsSubtitle =>
      'Pages de détails, rangées d\'accueil et volume';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Thème musical sur les rangées d\'accueil';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Lire lors de la navigation sur l’écran d’accueil';

  @override
  String get loopThemeMusic => 'Lire le thème musical en boucle';

  @override
  String get loopThemeMusicSubtitle =>
      'Répéter la piste au lieu de la lire une seule fois';

  @override
  String get detailsBackgroundBlur => 'Flou d’arrière-plan des détails';

  @override
  String get detailsBackgroundOpacity =>
      'Opacité de l\'arrière-plan des détails';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Flou d’arrière-plan de navigation';

  @override
  String get maxStreamingBitrate => 'Débit maximal en streaming';

  @override
  String get maxResolution => 'Résolution maximale';

  @override
  String get playerZoomMode => 'Zoom du lecteur';

  @override
  String get settingsScrollWheelAction =>
      'Défilement avec la molette de la souris';

  @override
  String get settingsScrollWheelActionDescription =>
      'Choisir l\'action du défilement avec la molette de la souris durant la lecture.';

  @override
  String get scrollWheelActionOff => 'Désactivé';

  @override
  String get scrollWheelActionSeek => 'Défilement (avant / arrière)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Ajuster';

  @override
  String get autoCrop => 'Recadrage auto';

  @override
  String get stretch => 'Étirer';

  @override
  String get refreshRateSwitching =>
      'Changement de fréquence de rafraîchissement';

  @override
  String get manual => 'Manuel';

  @override
  String get autoDetect => 'Détection automatique';

  @override
  String get scaleOnTv => 'Mise à l’échelle sur TV';

  @override
  String get scaleOnDevice => 'Mise à l’échelle sur l’appareil';

  @override
  String get trickPlay => 'Aperçu de lecture';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Afficher les miniatures d’aperçu pendant la recherche';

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
  String get showDescriptionOnPause => 'Afficher la description en pause';

  @override
  String get dimVideoShowOverview =>
      'Assombrir la vidéo et afficher le résumé pendant la pause';

  @override
  String get osdLockButton => 'Bouton de verrouillage OSD';

  @override
  String get osdLockButtonDescription =>
      'Afficher un bouton de verrouillage qui bloque les touches tactiles jusqu’à un appui long';

  @override
  String get playerLockControls => 'Lock the controls';

  @override
  String get playerSwipeGestures => 'Gestes de volume et de luminosité';

  @override
  String get playerSwipeGesturesDescription =>
      'Glissez vers le haut ou le bas sur le lecteur : à gauche pour la luminosité, à droite pour le volume';

  @override
  String get osdButtons => 'Boutons du lecteur';

  @override
  String get osdButtonsDescription =>
      'Choisir les boutons affichés par le lecteur';

  @override
  String get osdButtonsSectionDescription =>
      'Les commandes de lecture sont toujours affichées. Le reste est à votre choix, et chaque type d\'appareil conserve sa propre liste.';

  @override
  String get detailButtons => 'Boutons d\'action';

  @override
  String get detailButtonsDescription =>
      'Choisir les boutons affichés sur l\'écran de détails';

  @override
  String get detailButtonsSectionDescription =>
      'Le bouton Lecture est toujours en premier et les boutons verrouillés sont toujours affichés. Le reste est à votre choix, et chaque type d\'appareil conserve sa propre liste.';

  @override
  String get moveUp => 'Monter';

  @override
  String get moveDown => 'Descendre';

  @override
  String get buttonOrderHint =>
      'Utilisez les flèches pour modifier l\'ordre. Avec une télécommande, les touches gauche et droite déplacent le bouton sélectionné. Désactiver un bouton le place en bas de la liste.';

  @override
  String get orientationLock => 'Verrouillage de l\'orientation';

  @override
  String get fullscreen => 'Plein écran';

  @override
  String get audioBehavior => 'Comportement audio';

  @override
  String get directStream => 'Flux direct';

  @override
  String get downmixToStereo => 'Mixer en stéréo';

  @override
  String get defaultAudioLanguage => 'Langue audio par défaut';

  @override
  String get fallbackAudioLanguage => 'Langue audio secondaire';

  @override
  String get preferDefaultAudioTrack => 'Préférer la piste audio par défaut';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Préférer la piste audio originale au doublage.';

  @override
  String get preferAudioDescription =>
      'Préférer les pistes d\'audiodescription';

  @override
  String get preferAudioDescriptionDescription =>
      'Préférer les pistes d\'audiodescription aux pistes normales.';

  @override
  String get transcodingAudio => 'Transcodage (audio)';

  @override
  String get directStreamRemux => 'Flux direct (remuxage)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transcodage (débit ou résolution)';

  @override
  String get transcodingVideoAndAudio => 'Transcodage (vidéo et audio)';

  @override
  String get transcodingVideo => 'Transcodage (vidéo)';

  @override
  String get autoServerDefault => 'Auto (par défaut du serveur)';

  @override
  String get english => 'Anglais';

  @override
  String get spanish => 'Espagnol';

  @override
  String get french => 'Français';

  @override
  String get german => 'Allemand';

  @override
  String get italian => 'Italien';

  @override
  String get portuguese => 'Portugais';

  @override
  String get japanese => 'Japonais';

  @override
  String get korean => 'Coréen';

  @override
  String get chinese => 'Chinois';

  @override
  String get russian => 'Russe';

  @override
  String get arabic => 'Arabe';

  @override
  String get hindi => 'hindi';

  @override
  String get dutch => 'Néerlandais';

  @override
  String get swedish => 'Suédois';

  @override
  String get norwegian => 'Norvégien';

  @override
  String get danish => 'Danois';

  @override
  String get finnish => 'Finnois';

  @override
  String get polish => 'Polonais';

  @override
  String get ac3Passthrough => 'Passthrough AC3';

  @override
  String get dtsPassthrough => 'Passthrough DTS';

  @override
  String get trueHdSupport => 'Prise en charge de TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Audio Bitstream DTS vers AVR uniquement ; nécessite la piste source DTS et sa prise en charge par l\'AVR';

  @override
  String get settingsAudioFallbackCodec => 'Codec audio de secours';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Sélectionnez le format cible pour transcoder l\'audio multicanal lorsque le flux source ne peut pas être lu directement ou transmis en passthrough.';

  @override
  String get settingsAudioFallbackCodecAuto =>
      'Détection automatique\n(Recommandé)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Par défaut)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Stéréo uniquement)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efficace)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Sans perte)';

  @override
  String get settingsMaxAudioChannels => 'Nombre maximum de canaux audio';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Configurez le nombre maximum de canaux de votre installation audio. Le contenu comportant plus de canaux sera mixé sur moins de canaux ou converti pour s\'adapter.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Détection automatique\n(Réglage matériel par défaut))';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stéréo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadraphonique';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (avancé)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough de codecs';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Activez uniquement les formats pris en charge par votre récepteur AVR ou HDMI.';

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
      'Comment le son surround compressé est transmis à votre téléviseur ou ampli.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Désactivé (toujours décoder sur cet appareil)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Auto (selon la prise en charge détectée)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manuel (choisir les formats ci-dessous)';

  @override
  String get settingsDownmixToStereoDescription =>
      'Réduit tout l\'audio décodé à deux canaux.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Transmet le flux E-AC-3, y compris Dolby Atmos (JOC).';

  @override
  String get settingsAudioDtsHdIncludesDtsX =>
      'Transmet le flux DTS-HD, y compris DTS:X.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Transmet le flux TrueHD, y compris Dolby Atmos.';

  @override
  String get settingsAudioTrueHdPassthrough => 'Passthrough TrueHD';

  @override
  String get settingsDetectedAudioCapabilities => 'Capacités audio détectées';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Aucun instantané des capacités d\'exécution n\'est encore disponible.';

  @override
  String get settingsAudioRouteLabel => 'Sortie';

  @override
  String get settingsAudioDecodeLabel => 'Décodage';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Sortie audio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Enceintes';

  @override
  String get settingsAudioRouteHeadphones => 'Écouteurs';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count canaux PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnostic';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Niveau vidéo';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Portée vidéo';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Codec de sous-titres';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Codecs audio autorisés';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'Codecs audio HLS MPEG-TS';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'Codecs audio HLS fMP4';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'Passthrough audio-SPDIF';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Sortie audio active';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Prise en charge de l\'audio HD';

  @override
  String get nightMode => 'Mode nuit';

  @override
  String get compressDynamicRange => 'Compresser la plage dynamique';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'mpv avancé';

  @override
  String get enableCustomMpvConf => 'Activer le mpv.conf personnalisé';

  @override
  String get applyMpvConfBeforePlayback =>
      'Appliquer un mpv.conf défini par l’utilisateur avant le début de la lecture';

  @override
  String get unsafeAdvancedMpvOptions => 'Options mpv avancées non sécurisées';

  @override
  String get unsafeMpvOptionsDescription =>
      'Autoriser un ensemble plus large d’options mpv. Peut perturber la lecture.';

  @override
  String get hardwareDecoding => 'Décodage matériel';

  @override
  String get hardwareDecodingSubtitle =>
      'Peut améliorer les performances mais peut entraîner des problèmes de lecture sur certains appareils.';

  @override
  String get nextUpAndQueuing => 'À suivre et file d’attente';

  @override
  String get nextUpDisplay => 'Affichage du prochain épisode';

  @override
  String get extended => 'Étendu';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Délai d\'affichage du prochain épisode';

  @override
  String secondsValue(int value) {
    return '${value}s';
  }

  @override
  String get mediaQueuing => 'Mise en file des médias';

  @override
  String get autoQueueNextEpisodes =>
      'Mettre automatiquement les épisodes suivants en file d’attente';

  @override
  String get stillWatchingPrompt => 'Vérification de présence';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Après $episodes épisodes / ${hours}h';
  }

  @override
  String get resumeAndSkip => 'Reprendre et sauter';

  @override
  String get resumeRewind => 'Retour en arrière à la reprise';

  @override
  String get unpauseRewind => 'Retour en arrière après la pause';

  @override
  String get fiveSeconds => '5 secondes';

  @override
  String get tenSeconds => '10 secondes';

  @override
  String get fifteenSeconds => '15 secondes';

  @override
  String get thirtySeconds => '30 secondes';

  @override
  String get skipBackLength => 'Durée du retour arrière';

  @override
  String get skipForwardLength => 'Durée de l’avance';

  @override
  String get customMpvConfPath => 'Chemin du mpv.conf personnalisé';

  @override
  String get notSetMpvConf =>
      'Non défini. Moon TV tentera d’utiliser un mpv.conf par défaut dans les dossiers app/data.';

  @override
  String get selectMpvConf => 'Sélectionner mpv.conf';

  @override
  String get pathToMpvConf => '/chemin/vers/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Les réglages de style (taille, couleur, décalage) s’appliquent aux sous-titres textuels (SRT, VTT, TTML). Les sous-titres ASS/SSA utilisent leur propre style intégré sauf si « Lecture directe ASS/SSA » est désactivé. Les sous-titres bitmap (PGS, DVB, VobSub) ne peuvent pas être restylés.';

  @override
  String get defaultSubtitleLanguage => 'Langue des sous-titres par défaut';

  @override
  String get defaultToNoSubtitles => 'Aucun sous-titre par défaut';

  @override
  String get turnOffSubtitlesByDefault =>
      'Désactiver les sous-titres par défaut';

  @override
  String get subtitleSize => 'Taille des sous-titres';

  @override
  String get textFillColor => 'Couleur de remplissage du texte';

  @override
  String get backgroundColor => 'Couleur d’arrière-plan';

  @override
  String get textStrokeColor => 'Couleur du contour du texte';

  @override
  String get subtitleCustomization => 'Personnalisation des sous-titres';

  @override
  String get subtitleCustomizationDescription =>
      'Personnaliser l\'apparence des sous-titres';

  @override
  String get subtitleMode => 'Sélection des sous-titres';

  @override
  String get subtitleModeFlagged => 'Par défaut';

  @override
  String get subtitleModeAlways => 'Toujours';

  @override
  String get subtitleModeForeign => 'Langue étrangère';

  @override
  String get subtitleModeForced => 'Forcés';

  @override
  String get subtitleModeFlaggedDescription =>
      'Lit les pistes définies comme « par défaut » ou « forcées » dans les métadonnées du fichier.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Charge et affiche automatiquement les sous-titres à chaque démarrage d\'une vidéo.';

  @override
  String get subtitleModeForeignDescription =>
      'Active automatiquement les sous-titres si la piste audio par défaut est dans une langue étrangère.';

  @override
  String get subtitleModeForcedDescription =>
      'Ne charge que les sous-titres explicitement marqués comme « forcés » dans les métadonnées.';

  @override
  String get subtitleModeNoneDescription =>
      'Désactive complètement le chargement automatique des sous-titres.';

  @override
  String get fallbackSubtitleLanguage => 'Langue de sous-titres secondaire';

  @override
  String get subtitleStream => 'Piste de sous-titres';

  @override
  String get subtitlePreviewText =>
      'Le renard brun rapide saute par-dessus le chien paresseux';

  @override
  String get verticalOffset => 'Décalage vertical';

  @override
  String get pgsDirectPlay => 'Lecture directe PGS';

  @override
  String get directPlayPgsSubtitles => 'Lire directement les sous-titres PGS';

  @override
  String get assSsaDirectPlay => 'Lecture directe ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles =>
      'Lire directement les sous-titres ASS/SSA';

  @override
  String get white => 'Blanc';

  @override
  String get black => 'Noir';

  @override
  String get yellow => 'Jaune';

  @override
  String get green => 'Vert';

  @override
  String get cyan => 'Cyan';

  @override
  String get red => 'Rouge';

  @override
  String get transparent => 'Transparent';

  @override
  String get semiTransparentBlack => 'Noir semi-transparent';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Bureau';

  @override
  String get mobile => 'Mobile';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Paramètres de profil $profile chargés.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Échec du chargement des paramètres de profil $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Paramètres locaux synchronisés avec le profil $profile.';
  }

  @override
  String get customizationProfile => 'Profil de personnalisation';

  @override
  String get customizationProfileDescription =>
      'Choisissez le profil à charger, modifier et synchroniser. Global s’applique partout sauf si un profil d’appareil le remplace. Le point vert indique le profil de votre appareil actuel.';

  @override
  String get loadProfile => 'Charger le profil';

  @override
  String get syncing => 'Synchronisation…';

  @override
  String get syncToProfile => 'Synchroniser le profil';

  @override
  String get resetProfile => 'Réinitialiser le profil';

  @override
  String resetProfileTitle(String profile) {
    return 'Réinitialiser $profile ?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Supprime le profil $profile du serveur et rétablit tous les réglages synchronisés de cet appareil à leurs valeurs par défaut.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Supprime tous les profils enregistrés du serveur et rétablit tous les réglages synchronisés de cet appareil à leurs valeurs par défaut.';

  @override
  String profileReset(String profile) {
    return 'Profil $profile réinitialisé aux valeurs par défaut.';
  }

  @override
  String get resetRatingsTitle => 'Réinitialiser les notes ?';

  @override
  String get resetRatingsDescription =>
      'Rétablit tous les réglages de notes à leurs valeurs par défaut, y compris les sources affichées et leur ordre d\'apparition.';

  @override
  String get ratingsReset => 'Notes réinitialisées aux valeurs par défaut.';

  @override
  String failedToResetProfile(String profile) {
    return 'Échec de la réinitialisation du profil $profile.';
  }

  @override
  String get profileSyncHidden => 'Synchronisation de profil masquée';

  @override
  String get enablePluginSyncDescription =>
      'Activez la synchronisation du plugin serveur dans les paramètres du plugin pour afficher ici les contrôles du profil.';

  @override
  String get quality => 'Qualité';

  @override
  String get defaultDownloadQuality => 'Qualité de téléchargement par défaut';

  @override
  String get network => 'Réseau';

  @override
  String get wifiOnlyDownloads => 'Téléchargements Wi‑Fi uniquement';

  @override
  String get tvOfflineDownloads => 'Activer les téléchargements hors ligne';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Afficher les actions de téléchargement sur les pages des médias';

  @override
  String get reportDownloadsActivity =>
      'Afficher les téléchargements sur le serveur';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Permettre à l\'administrateur du serveur de voir vos téléchargements transcodés dans le tableau de bord';

  @override
  String get onlyDownloadOnWifi => 'Télécharger uniquement en Wi‑Fi';

  @override
  String get storage => 'Stockage';

  @override
  String get storageUsed => 'Stockage utilisé';

  @override
  String get manage => 'Gérer';

  @override
  String get calculating => 'Calcul en cours…';

  @override
  String get downloadLocation => 'Emplacement de téléchargement';

  @override
  String get defaultLabel => 'Par défaut';

  @override
  String get sdCard => 'Carte SD';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android autorise Moon TV à écrire uniquement dans ses propres dossiers, et cet appareil n\'a pas de stockage amovible. Activez « Enregistrer dans le dossier Téléchargements » ci-dessus pour que vos téléchargements soient accessibles.';

  @override
  String get saveToDownloadsFolder =>
      'Enregistrer dans le dossier Téléchargements';

  @override
  String get downloadsVisibleToOtherApps =>
      'Téléchargements/MoonTV, visible pour les autres applications';

  @override
  String get dangerZone => 'Zone dangereuse';

  @override
  String get clearAllDownloads => 'Supprimer tous les téléchargements';

  @override
  String get original => 'Original';

  @override
  String get changeDownloadLocation =>
      'Changer l’emplacement de téléchargement';

  @override
  String get changeDownloadLocationDescription =>
      'Les nouveaux téléchargements seront enregistrés dans le dossier sélectionné. Les téléchargements existants resteront à leur emplacement actuel et pourront être gérés dans les paramètres de stockage.';

  @override
  String get confirm => 'Confirmer';

  @override
  String get cannotWriteToFolder =>
      'Impossible d’écrire dans le dossier sélectionné. Choisissez un autre emplacement ou accordez les autorisations de stockage.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'Enregistrer dans le dossier Téléchargements ?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Les médias téléchargés seront enregistrés dans Téléchargements/MoonTV sur votre appareil. Ces fichiers seront visibles par d’autres applications, comme votre galerie ou votre lecteur de musique.\n\nLes téléchargements existants resteront à leur emplacement actuel.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcodage : temps restant indisponible';

  @override
  String get enable => 'Activer';

  @override
  String get clearAllDownloadsWarning =>
      'Cela supprimera tous les médias téléchargés et ne peut pas être annulé.';

  @override
  String get clearAll => 'Tout supprimer';

  @override
  String get navigationStyle => 'Emplacement de la navigation';

  @override
  String get topBar => 'Barre supérieure';

  @override
  String get leftSidebar => 'Barre latérale gauche';

  @override
  String get showShuffleButton => 'Afficher le bouton Aléatoire';

  @override
  String get showGenresButton => 'Afficher le bouton Genres';

  @override
  String get showFavoritesButton => 'Afficher le bouton Favoris';

  @override
  String get showLibrariesInToolbar =>
      'Afficher les bibliothèques dans la barre d’outils';

  @override
  String get navbarAlwaysExpanded =>
      'Toujours afficher les libellés de la barre de navigation';

  @override
  String get showSeerrButton => 'Afficher le bouton Découvrir';

  @override
  String get navbarOpacity => 'Opacité de la barre de navigation';

  @override
  String get navbarColor => 'Couleur de la barre de navigation';

  @override
  String get gray => 'Gris';

  @override
  String get darkBlue => 'Bleu foncé';

  @override
  String get purple => 'Violet';

  @override
  String get teal => 'Bleu canard';

  @override
  String get navy => 'Bleu marine';

  @override
  String get charcoal => 'Anthracite';

  @override
  String get brown => 'Marron';

  @override
  String get darkRed => 'Rouge foncé';

  @override
  String get darkGreen => 'Vert foncé';

  @override
  String get slate => 'Ardoise';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Affichage de la bibliothèque';

  @override
  String get posterSize => 'Taille du poster';

  @override
  String get extraLarge => 'Très grand';

  @override
  String get imageType => 'Type d\'image';

  @override
  String get posterLabel => 'Affiche';

  @override
  String get thumbnailLabel => 'Miniature';

  @override
  String get bannerLabel => 'Bannière';

  @override
  String get overridePerLibrarySettings =>
      'Écraser les paramètres par bibliothèque';

  @override
  String get applyImageTypeToAllLibraries =>
      'Appliquer le type d’image à toutes les bibliothèques';

  @override
  String get multiServerLibraries => 'Bibliothèques multi-serveurs';

  @override
  String get showLibrariesFromAllServers =>
      'Afficher les bibliothèques de tous les serveurs connectés';

  @override
  String get mergeRecentRowsByType => 'Fusionner les rangées récentes par type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Regroupe les bibliothèques distinctes de même type dans les rangées d\'accueil « Ajouts récents » et « Sorties récentes ».';

  @override
  String get libraryView => 'Vue de la bibliothèque';

  @override
  String get enableFolderView => 'Activer la vue dossiers';

  @override
  String get showFolderBrowsingOption =>
      'Afficher l’option de navigation par dossiers';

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
  String get groupItemsIntoCollections =>
      'Regrouper les éléments en collections';

  @override
  String get hideCollectionAssociatedItems =>
      'Masquer les éléments appartenant à une collection lors de la navigation dans les bibliothèques';

  @override
  String get groupItemsIntoCollectionsDialogTitle => 'À propos du regroupement';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Pour utiliser ce réglage, assurez-vous que les options « Regrouper les films en collections » et/ou « Regrouper les séries en collections » sont activées dans les réglages d\'affichage de votre bibliothèque, sur votre serveur.';

  @override
  String get libraryVisibility => 'Visibilité des bibliothèques';

  @override
  String get libraryVisibilityDescription =>
      'Affichez ou masquez chaque bibliothèque sur la page d\'accueil. Redémarrez Moon TV pour appliquer les modifications.';

  @override
  String get showInNavigation => 'Afficher dans la navigation';

  @override
  String get showInLatestMedia =>
      'Afficher dans les médias récemment ajoutés ou sortis';

  @override
  String get sourceLibraries => 'Bibliothèques sources';

  @override
  String get unknown => 'Inconnu';

  @override
  String get sourceCollections => 'Collections sources';

  @override
  String get excludedGenres => 'Genres exclus';

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String itemsSelected(int count) {
    return '$count sélectionné';
  }

  @override
  String get mediaBar => 'Barre média';

  @override
  String get mediaSources => 'Média sources';

  @override
  String get behavior => 'Comportement';

  @override
  String get seconds => 'secondes';

  @override
  String get localPreviews => 'Aperçus locaux';

  @override
  String get localPreviewsDescription =>
      'Configurez les aperçus de la bande-annonce, des médias et de l\'audio.';

  @override
  String get mediaBarMode => 'Style de la barre média';

  @override
  String get mediaBarModeDescription =>
      'Choisissez parmi différents styles de barre média, ou désactivez-la';

  @override
  String get mediaBarModeMoonfin => 'Classique';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Désactivé';

  @override
  String get mediaBarModeBookshelf => 'Étagère';

  @override
  String get mediaBarModeGallery => 'Galerie';

  @override
  String get mediaBarModeBanner => 'Bannière';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Activer la barre média';

  @override
  String get showFeaturedContentSlideshow =>
      'Afficher le diaporama du contenu à la une sur l’accueil';

  @override
  String get contentType => 'Type de contenu';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Aléatoire';

  @override
  String get moviesAndTvShows => 'Films et séries TV';

  @override
  String get moviesOnly => 'Films uniquement';

  @override
  String get tvShowsOnly => 'Séries TV uniquement';

  @override
  String get itemCount => 'Nombre d’éléments';

  @override
  String get noneSelected => 'Aucune sélection';

  @override
  String get noneExcluded => 'Aucune exclusion';

  @override
  String get autoAdvance => 'Avance automatique';

  @override
  String get autoAdvanceSlides =>
      'Passer automatiquement à la diapositive suivante';

  @override
  String get autoAdvanceInterval => 'Intervalle d’avance automatique';

  @override
  String get trailerPreview => 'Aperçu de la bande-annonce';

  @override
  String get autoPlayTrailers =>
      'Lire automatiquement les bandes-annonces dans la barre média après 3 secondes';

  @override
  String get trailerAudio => 'Audio des bandes-annonces';

  @override
  String get enableTrailerAudio =>
      'Activer l\'audio des bandes-annonces dans la barre média';

  @override
  String get trailerCaptions => 'Sous-titres des bandes-annonces';

  @override
  String get trailerCaptionsDescription =>
      'Afficher les sous-titres des bandes-annonces YouTube dans la barre média';

  @override
  String get episodePreview => 'Aperçu de l\'épisode';

  @override
  String get mediaPreview => 'Aperçu des médias';

  @override
  String get episodePreviewDescription =>
      'Lire un aperçu intégré de 30 secondes lorsqu\'un visuel est sélectionné, survolé ou maintenu appuyé';

  @override
  String get mediaPreviewDescription =>
      'Lire un aperçu intégré de 30 secondes lorsqu\'un visuel est sélectionné, survolé ou maintenu appuyé';

  @override
  String get previewAudio => 'Aperçu de l\'audio';

  @override
  String get enablePreviewAudio =>
      'Activer l\'audio pour les aperçus des médias';

  @override
  String get latestMedia => 'Médias récemment ajoutés';

  @override
  String get recentlyReleased => 'Récemment sortis';

  @override
  String get recentlyReleasedSeriesType => 'Tri des séries récemment sorties';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Trie les rangées d\'accueil « Séries récemment sorties » par série, dernière saison ou date de diffusion du dernier épisode';

  @override
  String get myMedia => 'Mes médias';

  @override
  String get myMediaSmall => 'Mes médias (petit)';

  @override
  String get continueWatching => 'Continuer de regarder';

  @override
  String get resumeAudio => 'Reprendre l’audio';

  @override
  String get resumeBooks => 'Reprendre les livres';

  @override
  String get activeRecordings => 'Enregistrements actifs';

  @override
  String get nextUp => 'À suivre';

  @override
  String get playlists => 'Playlists';

  @override
  String get liveTV => 'TV en direct';

  @override
  String get favoriteChannels => 'Chaînes favorites';

  @override
  String get homeSections => 'Sections de l’accueil';

  @override
  String get resetToDefaults => 'Réinitialiser aux valeurs par défaut';

  @override
  String get homeRowPosterSize => 'Taille des affiches des rangées d’accueil';

  @override
  String get perRowImageTypeSelection => 'Sélection du type d’image par rangée';

  @override
  String get configureImageTypeForEachRow =>
      'Configurer le type d’image pour chaque rangée d’accueil activée';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Fusionner Continuer de regarder et À suivre';

  @override
  String get combineBothRows =>
      'Combiner les deux rangées en une seule section d’accueil';

  @override
  String get nextUpMaxDays => 'Nombre de jours maximum dans « À suivre »';

  @override
  String get nextUpMaxDaysDescription =>
      'Durée pendant laquelle une série reste dans « À suivre » après votre dernier visionnage';

  @override
  String daysValue(int days) {
    return '$days jours';
  }

  @override
  String get fullScreenRows => 'Rangées d\'accueil étendues';

  @override
  String get fullScreenRowsDescription =>
      'Limiter les rangées d\'accueil à une par écran';

  @override
  String get homeRowsPadding => 'Espacement des rangées d\'accueil';

  @override
  String get homeRowsPaddingDescription =>
      'Personnaliser l\'espacement entre les rangées d\'accueil';

  @override
  String get perRowImageType => 'Type d’image par rangée';

  @override
  String get perRowSettings => 'Paramètres par rangée';

  @override
  String get autoLogin => 'Connexion automatique';

  @override
  String get lastUser => 'Dernier utilisateur';

  @override
  String get currentUser => 'Utilisateur actuel';

  @override
  String get alwaysAuthenticate => 'Toujours s’authentifier';

  @override
  String get requirePasswordWithToken =>
      'Exiger le mot de passe même avec un jeton enregistré';

  @override
  String get confirmExit => 'Confirmer la fermeture';

  @override
  String get showConfirmationBeforeExiting =>
      'Afficher une confirmation avant de quitter l\'app';

  @override
  String get blockContentWithRatings =>
      'Bloquer le contenu avec les classifications suivantes :';

  @override
  String get noContentRatingsFound =>
      'Aucune classification de contenu n’a encore été trouvée sur ce serveur.';

  @override
  String get couldNotLoadServerRatings =>
      'Impossible de charger les classifications du serveur. Affichage des classifications enregistrées uniquement.';

  @override
  String get couldNotRefreshRatings =>
      'Impossible d’actualiser les classifications depuis le serveur. Affichage des classifications enregistrées.';

  @override
  String get enablePinCode => 'Activer le code PIN';

  @override
  String get requirePinToAccess =>
      'Exiger un code PIN pour accéder à votre compte';

  @override
  String get changePin => 'Modifier le PIN';

  @override
  String get setNewPinCode => 'Définir un nouveau code PIN';

  @override
  String get removePin => 'Supprimer le PIN';

  @override
  String get removePinProtection => 'Supprimer la protection par code PIN';

  @override
  String get screensaver => 'Économiseur d’écran';

  @override
  String get inAppScreensaver => 'Économiseur d’écran intégré';

  @override
  String get enableBuiltInScreensaver =>
      'Activer l’économiseur d’écran intégré';

  @override
  String get mode => 'Mode';

  @override
  String get libraryArt => 'Visuels de bibliothèque';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Horloge';

  @override
  String get timeout => 'Délai';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get dimmingLevel => 'Intensité de l\'assombrissement';

  @override
  String get maxAgeRating => 'Classification d’âge maximale';

  @override
  String get any => 'Tous';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Exiger une classification d’âge';

  @override
  String get onlyShowRatedContent => 'Afficher uniquement le contenu classifié';

  @override
  String get showClock => 'Afficher l’horloge';

  @override
  String get displayClockDuringScreensaver =>
      'Afficher l’horloge pendant l’économiseur d’écran';

  @override
  String get clockModeStatic => 'Statique';

  @override
  String get clockModeBouncing => 'Rebondissant';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Critiques)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Public)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Métacritique';

  @override
  String get metacriticUser => 'Metacritic (utilisateurs)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Boîte aux lettres';

  @override
  String get myAnimeList => 'MaListeAnime';

  @override
  String get aniList => 'Liste d\'anis';

  @override
  String get communityRating => 'Note de la communauté';

  @override
  String get ratings => 'Notes';

  @override
  String get additionalRatings => 'Notes supplémentaires';

  @override
  String get showMdbListAndTmdbRatings => 'Afficher les notes MDBList et TMDB';

  @override
  String get ratingLabels => 'Libellés des notes';

  @override
  String get showLabelsNextToIcons =>
      'Afficher les libellés à côté des icônes de note';

  @override
  String get ratingBadges => 'Badges de note';

  @override
  String get showDecorativeBadges =>
      'Afficher des badges décoratifs derrière les notes';

  @override
  String get episodeRatings => 'Notes des épisodes';

  @override
  String get showRatingsOnEpisodes => 'Afficher les notes sur chaque épisode';

  @override
  String get ratingSources => 'Sources des notes';

  @override
  String get ratingSourcesDescription =>
      'Activer et réorganiser les sources de notes affichées dans l’app';

  @override
  String get pluginLabel => 'Plugin Moonbase';

  @override
  String get pluginDetected => 'Plugin détecté';

  @override
  String get pluginNotDetected => 'Plugin non détecté';

  @override
  String get pluginDetectedDescription =>
      'Plugin serveur détecté. La synchronisation est activée automatiquement la première fois que le plugin est trouvé.';

  @override
  String get pluginNotDetectedDescription =>
      'Le plugin serveur n’est pas détecté actuellement. Les paramètres locaux utilisent toujours leurs valeurs enregistrées ou les valeurs par défaut intégrées.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersion : $version';
  }

  @override
  String get availableServices => 'Services disponibles';

  @override
  String get serverPluginSync => 'Synchronisation du plugin serveur';

  @override
  String get syncSettingsWithPlugin =>
      'Synchroniser les paramètres avec le plugin serveur';

  @override
  String get whatSyncControls => 'Ce que contrôle la synchro';

  @override
  String get syncControlsDescription =>
      'La synchro contrôle seulement l’envoi et la récupération des paramètres pris en charge par le plugin sur le serveur. La sélection du profil et les actions de synchronisation du profil se trouvent dans les paramètres de personnalisation quand la synchro du plugin est activée.';

  @override
  String get recentRequests => 'Demandes récentes';

  @override
  String get recentlyAdded => 'Ajouts récents';

  @override
  String get trending => 'Tendances';

  @override
  String get popularMovies => 'Films populaires';

  @override
  String get movieGenres => 'Genres de films';

  @override
  String get upcomingMovies => 'Films à venir';

  @override
  String get studios => 'Studios';

  @override
  String get popularSeries => 'Séries populaires';

  @override
  String get seriesGenres => 'Genres de séries';

  @override
  String get upcomingSeries => 'Séries à venir';

  @override
  String get networks => 'Diffuseurs';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres et tags';

  @override
  String get seerrDiscoveryRows => 'Découvrir';

  @override
  String get yourWatchlist => 'Ma liste';

  @override
  String get resetRowsToDefaults => 'Réinitialiser les rangées par défaut';

  @override
  String get enableSeerr => 'Activer Découvrir';

  @override
  String get showSeerrInNavigation =>
      'Afficher Découvrir dans la navigation (doit être configuré sur le serveur)';

  @override
  String get seerrUnavailable =>
      'Indisponible, car Découvrir est désactivé sur le serveur.';

  @override
  String get nsfwFilter => 'Filtre NSFW';

  @override
  String get hideAdultContent => 'Masquer le contenu adulte dans les résultats';

  @override
  String get seerrNotificationsSection => 'Notifications';

  @override
  String get seerrNotifyNewRequestsTitle =>
      'Notifications de nouvelles demandes';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'M\'avertir lorsque quelqu\'un soumet une demande';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Suivi des demandes';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Approuvées, refusées et ajoutées à votre bibliothèque';

  @override
  String get seerrNotifyIssuesTitle => 'Suivi des problèmes';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Nouveaux problèmes, réponses et résolutions';

  @override
  String get seerrNotifyNewMediaTitle => 'Nouveau média ajouté';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Tout nouvel ajout à la bibliothèque';

  @override
  String loggedInAs(String username) {
    return 'Connecté en tant que : $username';
  }

  @override
  String get discoverRows => 'Page Découvrir';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Choisissez les rangées à afficher sur la page Découvrir. Faites glisser pour réorganiser. Votre ordre vous suit sur vos autres appareils.';

  @override
  String get discoverRowsDescription =>
      'Choisissez les rangées à afficher sur la page Découvrir. Faites glisser pour réorganiser.';

  @override
  String get enabled => 'Activé';

  @override
  String get hidden => 'Masqué';

  @override
  String get aboutTitle => 'À propos';

  @override
  String versionValue(String version) {
    return 'Version $version';
  }

  @override
  String get openSourceLicenses => 'Licences open source';

  @override
  String get sourceCode => 'Code source';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Vérifier les mises à jour';

  @override
  String get checksLatestDesktopRelease =>
      'Vérifie la dernière version desktop pour cette plateforme';

  @override
  String get youAreUpToDate => 'Vous êtes à jour.';

  @override
  String get couldNotCheckForUpdates =>
      'Impossible de vérifier les mises à jour pour le moment.';

  @override
  String get noCompatibleUpdate =>
      'Aucun paquet de mise à jour compatible trouvé pour cette plateforme.';

  @override
  String get updateChecksNotSupported =>
      'La vérification des mises à jour n’est pas prise en charge sur cette plateforme.';

  @override
  String get updateNotificationsDisabled =>
      'Les notifications de mise à jour sont désactivées.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Veuillez attendre avant de vérifier à nouveau.';

  @override
  String get latestUpdateAlreadyShown =>
      'La dernière mise à jour a déjà été affichée.';

  @override
  String get updateAvailable => 'Mise à jour disponible.';

  @override
  String updateAvailableVersion(String version) {
    return 'Mise à jour disponible : v$version';
  }

  @override
  String get updateNotifications => 'Notifications de mise à jour';

  @override
  String get showWhenUpdatesAvailable =>
      'Afficher quand des mises à jour sont disponibles';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Disponible';
  }

  @override
  String get readReleaseNotes => 'Lire les notes de version';

  @override
  String get downloadingUpdate => 'Téléchargement de la mise à jour…';

  @override
  String get updateDownloadFailed =>
      'Le téléchargement de la mise à jour a échoué. Veuillez réessayer.';

  @override
  String get openReleasesPage => 'Page des versions ouvertes';

  @override
  String get navigation => 'Navigation';

  @override
  String get watchedIndicatorsBackdrops => 'Indicateurs vus, arrière-plans';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Couleur de focus, indicateurs vus, arrière-plans';

  @override
  String get navbarStyleToolbarAppearance =>
      'Emplacement de la barre de navigation, boutons d\'outils et apparence';

  @override
  String get reorderToggleHomeRows =>
      'Réorganiser et afficher/masquer les rangées d\'accueil (locales et externes)';

  @override
  String get featuredContentAppearance => 'Contenu à la une, apparence';

  @override
  String get posterSizeImageTypeFolderView =>
      'Taille des affiches, type d’image, vue des dossiers';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB et sources des notes';

  @override
  String get storageLimit => 'Limite de stockage';

  @override
  String get noLimit => 'Aucune limite';

  @override
  String gbValue(String value) {
    return '$value Go';
  }

  @override
  String mbValue(int value) {
    return '$value Mo';
  }

  @override
  String get imageCacheLimit => 'Limite du cache d\'images';

  @override
  String get clearImageCache => 'Vider le cache d\'images';

  @override
  String get imageCacheCleared => 'Cache d\'images vidé';

  @override
  String get clear => 'Effacer';

  @override
  String get browse => 'Parcourir';

  @override
  String get seerr => 'Découvrir';

  @override
  String get noResults => 'Aucun résultat';

  @override
  String get seerrAvailableStatus => 'Disponible';

  @override
  String get seerrRequestedStatus => 'Demandé';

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
    return 'Téléchargement · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Importation en cours';

  @override
  String itemsCount(int count) {
    return '$count Articles';
  }

  @override
  String get seerrSettings => 'Paramètres Découvrir';

  @override
  String get requestMore => 'Demander plus';

  @override
  String get requestMore4k => 'Demander davantage en 4K';

  @override
  String get request => 'Demander';

  @override
  String get request4k => 'Demander en 4K';

  @override
  String get requested4k => 'Demande 4K envoyée';

  @override
  String get cancelRequest => 'Annuler la demande';

  @override
  String get cancelRequest4k => 'Annuler la demande 4K';

  @override
  String get playInMoonfin => 'Lire dans Moon TV';

  @override
  String requestedByName(String name) {
    return 'Demandé par $name';
  }

  @override
  String get manageRequests => 'Gérer les demandes';

  @override
  String get watchlist => 'Liste à voir';

  @override
  String get onWatchlist => 'Dans la liste à voir';

  @override
  String get approve => 'Approuver';

  @override
  String get declineAction => 'Refuser';

  @override
  String get similar => 'Similaires';

  @override
  String get recommendations => 'Recommandations';

  @override
  String cancelRequestForTitle(String title) {
    return 'Annuler la demande pour \"$title\" ?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Annuler les demandes $count pour \"$title\" ?';
  }

  @override
  String get keep => 'Conserver';

  @override
  String get itemNotFoundInLibrary =>
      'Élément introuvable dans votre bibliothèque Moon TV';

  @override
  String get errorSearchingLibrary =>
      'Erreur lors de la recherche dans la bibliothèque';

  @override
  String budgetAmount(String amount) {
    return 'Budget : \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Revenu : \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Demande $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Demander en 4K : $type';
  }

  @override
  String get submitRequest => 'Envoyer la demande';

  @override
  String get allSeasons => 'Toutes les saisons';

  @override
  String get seerrSeriesContinuing =>
      'Série en cours · Les prochaines saisons peuvent être demandées';

  @override
  String get advancedOptions => 'Options avancées';

  @override
  String get noServiceServersConfigured => 'Aucun serveur de service configuré';

  @override
  String get server => 'Serveur';

  @override
  String get qualityProfile => 'Profil de qualité';

  @override
  String get rootFolder => 'Dossier racine';

  @override
  String get showMore => 'Afficher plus';

  @override
  String get appearances => 'Apparitions';

  @override
  String get crewSection => 'Équipe';

  @override
  String ageValue(int age) {
    return 'âge $age';
  }

  @override
  String get noRequests => 'Aucune demande';

  @override
  String get pendingStatus => 'En attente';

  @override
  String get declinedStatus => 'Refusé';

  @override
  String get partiallyAvailable => 'Partiellement disponible';

  @override
  String get downloadingStatus => 'Téléchargement';

  @override
  String get approvedStatus => 'Approuvé';

  @override
  String get notRequestedStatus => 'Non demandé';

  @override
  String get blocklistedStatus => 'Sur liste bloquée';

  @override
  String get deletedStatus => 'Supprimé';

  @override
  String get failedStatus => 'Échoué';

  @override
  String get processingStatus => 'En cours de traitement';

  @override
  String modifiedByName(String name) {
    return 'Modifié par $name';
  }

  @override
  String get completedStatus => 'Terminé';

  @override
  String get requestErrorDuplicate => 'Ce titre a déjà été demandé';

  @override
  String get requestErrorQuota => 'Limite de demandes atteinte';

  @override
  String get requestErrorBlocklisted => 'Ce titre est sur la liste de blocage';

  @override
  String get requestErrorNoSeasons => 'Aucune saison à demander';

  @override
  String get requestErrorPermission =>
      'Vous n\'avez pas l\'autorisation d\'effectuer cette demande';

  @override
  String get seerrRequestsTitle => 'Demandes';

  @override
  String get seerrIssuesTitle => 'Problèmes';

  @override
  String get sortNewest => 'Plus récentes';

  @override
  String get sortLastModified => 'Dernière modification';

  @override
  String get noIssues => 'Aucun problème';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return '$remaining demandes de films restantes sur $limit';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return '$remaining demandes de saisons restantes sur $limit';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Fait partie de $name';
  }

  @override
  String get viewCollection => 'Voir la collection';

  @override
  String get requestCollection => 'Demander la collection';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total films · $available disponibles';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Demander $count films';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Demande $current sur $total…';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count films demandés';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$ok films demandés sur $total';
  }

  @override
  String get collectionAllRequested =>
      'Tous les films sont déjà disponibles ou demandés';

  @override
  String get reportIssue => 'Signaler un problème';

  @override
  String get issueTypeVideo => 'Vidéo';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get whatsWrong => 'Quel est le problème ?';

  @override
  String get allEpisodes => 'Tous les épisodes';

  @override
  String get episode => 'Épisode';

  @override
  String get openStatus => 'Ouvert';

  @override
  String get resolvedStatus => 'Résolu';

  @override
  String get resolveAction => 'Résoudre';

  @override
  String get reopenAction => 'Rouvrir';

  @override
  String reportedByName(String name) {
    return 'Signalé par $name';
  }

  @override
  String commentsCount(int count) {
    return '$count commentaires';
  }

  @override
  String get addComment => 'Ajouter un commentaire';

  @override
  String get deleteIssueConfirm => 'Supprimer ce problème ?';

  @override
  String get submitReport => 'Envoyer le signalement';

  @override
  String get tmdbScore => 'Score TMDB';

  @override
  String get releaseDateLabel => 'Date de sortie';

  @override
  String get firstAirDateLabel => 'Première date de diffusion';

  @override
  String get revenueLabel => 'Revenu';

  @override
  String get runtimeLabel => 'Durée';

  @override
  String get budgetLabel => 'Budget';

  @override
  String get originalLanguageLabel => 'Langue originale';

  @override
  String get seasonsLabel => 'Saisons';

  @override
  String get episodesLabel => 'Épisodes';

  @override
  String get access => 'Accès';

  @override
  String get add => 'Ajouter';

  @override
  String get address => 'Adresse';

  @override
  String get analytics => 'Analyses';

  @override
  String get catalog => 'Catalogue';

  @override
  String get content => 'Contenu';

  @override
  String get copy => 'Copier';

  @override
  String get create => 'Créer';

  @override
  String get disable => 'Désactiver';

  @override
  String get done => 'Terminé';

  @override
  String get edit => 'Modifier';

  @override
  String get encoding => 'Encodage';

  @override
  String get error => 'Erreur';

  @override
  String get forward => 'Avancer';

  @override
  String get general => 'Général';

  @override
  String get go => 'Aller';

  @override
  String get install => 'Installer';

  @override
  String get installed => 'Installé';

  @override
  String get interval => 'Intervalle';

  @override
  String get name => 'Nom';

  @override
  String get networking => 'Réseau';

  @override
  String get next => 'Suivant';

  @override
  String get path => 'Chemin';

  @override
  String get paused => 'En pause';

  @override
  String get permissions => 'Autorisations';

  @override
  String get play => 'Lire';

  @override
  String get pause => 'Pause';

  @override
  String get processing => 'Traitement';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Fournisseur';

  @override
  String get refresh => 'Actualiser';

  @override
  String get remote => 'Télécommande';

  @override
  String get rename => 'Renommer';

  @override
  String get revoke => 'Révoquer';

  @override
  String get role => 'Rôle';

  @override
  String get root => 'Racine';

  @override
  String get run => 'Exécuter';

  @override
  String get search => 'Rechercher';

  @override
  String get select => 'Sélectionner';

  @override
  String get send => 'Envoyer';

  @override
  String get sessions => 'Séances';

  @override
  String get set => 'Définir';

  @override
  String get status => 'Statut';

  @override
  String get stop => 'Arrêter';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Heure';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Désinstaller';

  @override
  String get up => 'Haut';

  @override
  String get update => 'Mettre à jour';

  @override
  String get upload => 'Téléverser';

  @override
  String get unmute => 'Activer le son';

  @override
  String get mute => 'Couper le son';

  @override
  String get branding => 'Image de marque';

  @override
  String get adminDrawerDashboard => 'Tableau de bord';

  @override
  String get adminDrawerAnalytics => 'Analyses';

  @override
  String get adminDrawerSettings => 'Paramètres';

  @override
  String get adminDrawerBranding => 'Image de marque';

  @override
  String get adminDrawerUsers => 'Utilisateurs';

  @override
  String get adminDrawerLibraries => 'Bibliothèques';

  @override
  String get adminDrawerDisplay => 'Affichage';

  @override
  String get adminDrawerMetadata => 'Métadonnées';

  @override
  String get adminDrawerNfo => 'Paramètres NFO';

  @override
  String get adminDrawerTranscoding => 'Transcodage';

  @override
  String get adminDrawerResume => 'Reprendre';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Appareils';

  @override
  String get adminDrawerActivity => 'Activité';

  @override
  String get adminDrawerNetworking => 'Réseau';

  @override
  String get adminDrawerApiKeys => 'Clés API';

  @override
  String get adminDrawerBackups => 'Sauvegardes';

  @override
  String get adminDrawerLogs => 'Journaux';

  @override
  String get adminDrawerScheduledTasks => 'Tâches planifiées';

  @override
  String get adminDrawerPlugins => 'Plugins';

  @override
  String get adminDrawerRepositories => 'Dépôts';

  @override
  String get adminDrawerLiveTv => 'TV en direct';

  @override
  String get adminExitTooltip => 'Quitter l’admin';

  @override
  String get adminDashboardLoadFailed =>
      'Impossible de charger le tableau de bord';

  @override
  String get adminMediaOverview => 'Vue d’ensemble des médias';

  @override
  String get adminMediaTotalsError =>
      'Impossible de charger les totaux des médias du serveur.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Un aperçu rapide du volume de contenu sur ce serveur.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Mises à jour du plugin disponibles : $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Plugins nécessitant un redémarrage : $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Tâches planifiées ayant échoué : $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Entrées d\'avertissement/erreur récentes : $count';
  }

  @override
  String get analyticsMediaDistribution => 'Répartition des médias';

  @override
  String get analyticsVideoCodecs => 'Codecs vidéo';

  @override
  String get analyticsAudioCodecs => 'Codecs audio';

  @override
  String get analyticsContainers => 'Conteneurs';

  @override
  String get analyticsTopGenres => 'Genres principaux';

  @override
  String get analyticsReleaseYears => 'Années de sortie';

  @override
  String get analyticsContentRatings => 'Classifications du contenu';

  @override
  String get analyticsRuntimeBuckets => 'Plages de durée';

  @override
  String get analyticsFileFormats => 'Formats de fichier';

  @override
  String get analyticsNoData => 'Aucune donnée disponible.';

  @override
  String get adminServerInfo => 'Infos serveur';

  @override
  String get adminRestartPending => 'Redémarrage en attente';

  @override
  String get adminServerPaths => 'Chemins du serveur';

  @override
  String get adminServerActions => 'Actions du serveur';

  @override
  String get adminRestartServer => 'Redémarrer le serveur';

  @override
  String get adminShutdownServer => 'Arrêter le serveur';

  @override
  String get adminScanLibraries => 'Analyser les bibliothèques';

  @override
  String get adminLibraryScanStarted => 'Analyse de la bibliothèque lancée';

  @override
  String errorGeneric(String error) {
    return 'Erreur : $error';
  }

  @override
  String get adminServerRebootInProgress => 'Redémarrage du serveur en cours';

  @override
  String get adminServerRebootMessage =>
      'Redémarrage du serveur en cours, veuillez redémarrer Moon TV';

  @override
  String get adminActiveSessions => 'Sessions actives';

  @override
  String get adminSessionsLoadFailed => 'Échec du chargement des sessions';

  @override
  String get adminNoActiveSessions => 'Aucune session active';

  @override
  String get adminRecentActivity => 'Activité récente';

  @override
  String get adminNoRecentActivity => 'Aucune activité récente';

  @override
  String adminCommandFailed(String error) {
    return 'Échec de la commande : $error';
  }

  @override
  String get adminSendMessage => 'Envoyer un message';

  @override
  String get adminMessageTextHint => 'Texte du message';

  @override
  String get adminSetVolume => 'Régler le volume';

  @override
  String get sessionPrev => 'Préc.';

  @override
  String get sessionRewind => 'Retour rapide';

  @override
  String get sessionForward => 'Avancer';

  @override
  String get sessionNext => 'Suivant';

  @override
  String get sessionVolumeDown => 'Vol –';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Lecture en cours';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Actes';

  @override
  String get videoCodec => 'Codec vidéo';

  @override
  String get audioCodec => 'Codec audio';

  @override
  String get hwAccel => 'Accél. matérielle';

  @override
  String get completion => 'Progression';

  @override
  String get direct => 'Direct';

  @override
  String get adminDisconnect => 'Déconnecter';

  @override
  String get failedToLoad => 'Impossible de charger';

  @override
  String get adminClearDates => 'Effacer les dates';

  @override
  String get adminActivitySeverityAll => 'Toutes les gravités';

  @override
  String get adminActivityDateRange => 'Plage de dates';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Échec du chargement du journal d\'activité : $error';
  }

  @override
  String get adminNoActivityEntries => 'Aucune entrée d\'activité';

  @override
  String get adminEditDeviceName => 'Modifier le nom de l\'appareil';

  @override
  String get adminCustomName => 'Nom personnalisé';

  @override
  String get adminDeviceNameUpdated => 'Nom de l\'appareil mis à jour';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Échec de la mise à jour de l\'appareil : $error';
  }

  @override
  String get adminDeleteDevice => 'Supprimer l\'appareil';

  @override
  String get adminDeviceDeleted => 'Appareil supprimé';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Échec de la suppression de l\'appareil : $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Supprimer l\'appareil « $name » ? L\'utilisateur devra se reconnecter sur cet appareil.';
  }

  @override
  String get adminDeleteAllDevices => 'Supprimer tous les appareils';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Supprimer $count appareils ? Les utilisateurs concernés devront se reconnecter. Votre appareil actuel n\'est pas affecté.';
  }

  @override
  String get adminDevicesDeletedAll => 'Appareils supprimés';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Certains appareils ont été supprimés ; $count n\'ont pas pu l\'être.';
  }

  @override
  String get adminDevicesLoadFailed => 'Échec du chargement des appareils';

  @override
  String get adminSearchDevices => 'Rechercher des appareils';

  @override
  String get adminThisDevice => 'Cet appareil';

  @override
  String get adminEditName => 'Modifier le nom';

  @override
  String get adminLibrariesLoadFailed =>
      'Échec du chargement des bibliothèques';

  @override
  String get adminNoLibraries => 'Aucune bibliothèque configurée';

  @override
  String get adminScanAllLibraries => 'Analyser toutes les bibliothèques';

  @override
  String get adminAddLibrary => 'Ajouter une bibliothèque';

  @override
  String adminScanFailed(String error) {
    return 'Échec du démarrage de l\'analyse : $error';
  }

  @override
  String get adminRenameLibrary => 'Renommer la bibliothèque';

  @override
  String get adminNewName => 'Nouveau nom';

  @override
  String adminLibraryRenamed(String name) {
    return 'Bibliothèque renommée \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Échec du changement de nom : $error';
  }

  @override
  String get adminDeleteLibrary => 'Supprimer la bibliothèque';

  @override
  String adminLibraryDeleted(String name) {
    return 'Bibliothèque \"$name\" supprimée';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Échec de la suppression de la bibliothèque : $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Échec de l\'ajout du chemin : $error';
  }

  @override
  String get adminRemovePath => 'Supprimer le chemin';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Supprimer \"$path\" de cette bibliothèque ?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Échec de la suppression du chemin : $error';
  }

  @override
  String get adminLibraryOptionsSaved =>
      'Options de la bibliothèque enregistrées';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Échec de l\'enregistrement des options : $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Échec du chargement de la bibliothèque';

  @override
  String get adminNoMediaPaths => 'Aucun chemin multimédia configuré';

  @override
  String get adminAddPath => 'Ajouter un chemin';

  @override
  String get adminBrowseFilesystem =>
      'Parcourir le système de fichiers du serveur :';

  @override
  String get adminSaveOptions => 'Enregistrer les options';

  @override
  String get adminPreferredMetadataLanguage =>
      'Langue préférée des métadonnées';

  @override
  String get adminMetadataLanguageHint => 'ex. : en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Code pays des métadonnées';

  @override
  String get adminMetadataCountryHint => 'ex. : US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Chemins';

  @override
  String get adminLibraryTabOptions => 'Options';

  @override
  String get adminLibraryTabDownloaders => 'Téléchargeurs';

  @override
  String get adminLibMetadataSavers => 'Enregistreurs de métadonnées';

  @override
  String get adminLibSubtitleDownloaders => 'Téléchargeurs de sous-titres';

  @override
  String get adminLibLyricDownloaders => 'Téléchargeurs de paroles';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Téléchargeurs de métadonnées : $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Récupérateurs d\'images : $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Ce serveur ne propose aucun téléchargeur pour ce type de bibliothèque.';

  @override
  String get adminLibrarySectionGeneral => 'Général';

  @override
  String get adminLibrarySectionMetadata => 'Métadonnées';

  @override
  String get adminLibrarySectionEmbedded => 'Informations intégrées';

  @override
  String get adminLibrarySectionSubtitles => 'Sous-titres';

  @override
  String get adminLibrarySectionImages => 'Images';

  @override
  String get adminLibrarySectionSeries => 'Séries';

  @override
  String get adminLibrarySectionMusic => 'Musique';

  @override
  String get adminLibrarySectionMovies => 'Films';

  @override
  String get adminLibRealtimeMonitor => 'Activer la surveillance en temps réel';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Détecter les modifications de fichiers et les traiter automatiquement.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Traiter les archives comme des fichiers multimédias';

  @override
  String get adminLibEnablePhotos => 'Afficher les photos';

  @override
  String get adminLibSaveLocalMetadata =>
      'Enregistrer les visuels dans les dossiers multimédias';

  @override
  String get adminLibRefreshInterval =>
      'Actualisation automatique des métadonnées';

  @override
  String get adminLibRefreshNever => 'Jamais';

  @override
  String get adminLibDefault => 'Par défaut';

  @override
  String get adminLibDisplayTitle => 'Affichage';

  @override
  String get adminLibDisplaySection => 'Affichage de la bibliothèque';

  @override
  String get adminLibFolderView =>
      'Afficher une vue dossier pour montrer les dossiers multimédias bruts';

  @override
  String get adminLibSpecialsInSeasons =>
      'Afficher les épisodes spéciaux dans les saisons où ils ont été diffusés';

  @override
  String get adminLibGroupMovies => 'Regrouper les films en collections';

  @override
  String get adminLibGroupShows => 'Regrouper les séries en collections';

  @override
  String get adminLibExternalSuggestions =>
      'Afficher du contenu externe dans les suggestions';

  @override
  String get adminLibDateAddedSection => 'Comportement de la date d\'ajout';

  @override
  String get adminLibDateAddedLabel => 'Utiliser la date d\'ajout provenant de';

  @override
  String get adminLibDateAddedImport => 'Date d\'analyse dans la bibliothèque';

  @override
  String get adminLibDateAddedFile => 'Date de création du fichier';

  @override
  String get adminLibMetadataTitle => 'Métadonnées et images';

  @override
  String get adminLibMetadataLangSection => 'Langue préférée des métadonnées';

  @override
  String get adminLibChaptersSection => 'Chapitres';

  @override
  String get adminLibDummyChapterDuration =>
      'Durée des chapitres factices (secondes)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Durée des chapitres générés pour les médias qui n\'en ont pas. Réglez sur 0 pour désactiver.';

  @override
  String get adminLibChapterImageResolution =>
      'Résolution des images de chapitre';

  @override
  String get adminLibNfoTitle => 'Paramètres NFO';

  @override
  String get adminLibNfoHelp =>
      'Les métadonnées NFO sont compatibles avec Kodi et les clients similaires. Ces paramètres s\'appliquent à toutes les bibliothèques qui enregistrent des métadonnées NFO.';

  @override
  String get adminLibKodiUser =>
      'Utilisateur dont les données de visionnage sont enregistrées dans les fichiers NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Enregistrer les chemins d\'images dans les fichiers NFO';

  @override
  String get adminLibPathSubstitution =>
      'Activer la substitution de chemin pour les chemins d\'images NFO';

  @override
  String get adminLibExtraThumbs =>
      'Copier les images extrafanart dans un dossier extrathumbs';

  @override
  String get adminLibNone => 'Aucun';

  @override
  String adminLibRefreshDays(int days) {
    return '$days jours';
  }

  @override
  String get adminLibEmbeddedTitles => 'Utiliser les titres intégrés';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Utiliser les titres intégrés pour les extras';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Utiliser les informations d\'épisode intégrées';

  @override
  String get adminLibAllowEmbeddedSubtitles =>
      'Autoriser les sous-titres intégrés';

  @override
  String get adminLibEmbeddedAllowAll => 'Tout autoriser';

  @override
  String get adminLibEmbeddedAllowText => 'Texte uniquement';

  @override
  String get adminLibEmbeddedAllowImage => 'Image uniquement';

  @override
  String get adminLibEmbeddedAllowNone => 'Aucun';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Ignorer le téléchargement si des sous-titres intégrés sont présents';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Ignorer le téléchargement si la piste audio correspond à la langue de téléchargement';

  @override
  String get adminLibRequirePerfectMatch =>
      'Exiger une correspondance parfaite des sous-titres';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Enregistrer les sous-titres dans les dossiers multimédias';

  @override
  String get adminLibChapterImageExtraction =>
      'Extraire les images de chapitre';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Extraire les images de chapitre pendant l\'analyse de la bibliothèque';

  @override
  String get adminLibTrickplayExtraction =>
      'Activer l\'extraction des images trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Extraire les images trickplay pendant l\'analyse de la bibliothèque';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Enregistrer les images trickplay dans les dossiers multimédias';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Fusionner automatiquement les séries réparties sur plusieurs dossiers';

  @override
  String get adminLibSeasonZeroName => 'Nom d\'affichage de la saison zéro';

  @override
  String get adminLibLufsScan =>
      'Activer l\'analyse LUFS pour la normalisation audio';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Préférer le tag d\'artistes non standard';

  @override
  String get adminLibAutoAddToCollection =>
      'Ajouter automatiquement les films aux collections';

  @override
  String get adminLibraryNameRequired => 'Le nom de la bibliothèque est requis';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Échec de la création de la bibliothèque : $error';
  }

  @override
  String get adminLibraryName => 'Nom de la bibliothèque';

  @override
  String get adminSelectedPaths => 'Chemins sélectionnés :';

  @override
  String get adminNoPathsAdded =>
      'Aucun chemin ajouté (vous pourrez en ajouter plus tard)';

  @override
  String get adminCreateLibrary => 'Créer une bibliothèque';

  @override
  String get paths => 'Chemins :';

  @override
  String get adminDisableUser => 'Désactiver l\'utilisateur';

  @override
  String get adminEnableUser => 'Activer l\'utilisateur';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Désactiver $name ? Ils ne pourront pas se connecter.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Activer $name ? Ils pourront se reconnecter.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Utilisateur \"$name\" désactivé';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Utilisateur \"$name\" activé';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Échec de la mise à jour de la stratégie utilisateur : $error';
  }

  @override
  String get adminUsersLoadFailed => 'Échec du chargement des utilisateurs';

  @override
  String get adminSearchUsers => 'Rechercher des utilisateurs';

  @override
  String get adminEditUser => 'Modifier l\'utilisateur';

  @override
  String get adminAddUser => 'Ajouter un utilisateur';

  @override
  String adminUserCreateFailed(String error) {
    return 'Échec de la création de l\'utilisateur : $error';
  }

  @override
  String get adminCreateUser => 'Créer un utilisateur';

  @override
  String get adminPasswordOptional => 'Mot de passe (facultatif)';

  @override
  String get adminUsernameRequired =>
      'Le nom d\'utilisateur ne peut pas être vide';

  @override
  String get adminNoProfileChanges =>
      'Aucune modification du profil à enregistrer';

  @override
  String get adminProfileSaved => 'Profil enregistré';

  @override
  String adminSaveFailed(String error) {
    return 'Échec de l\'enregistrement : $error';
  }

  @override
  String get adminPermissionsSaved => 'Autorisations enregistrées';

  @override
  String get adminPasswordsMismatch => 'Les mots de passe ne correspondent pas';

  @override
  String adminFailed(String error) {
    return 'Échec : $error';
  }

  @override
  String get adminUserLoadFailed => 'Échec du chargement de l\'utilisateur';

  @override
  String get adminBackToUsers => 'Retour aux utilisateurs';

  @override
  String get adminSaveProfile => 'Enregistrer le profil';

  @override
  String get adminDeleteUser => 'Supprimer l\'utilisateur';

  @override
  String get admin => 'Administrateur';

  @override
  String get adminFullAccessWarning =>
      'Les administrateurs ont un accès complet au serveur. Accordez ce droit avec prudence.';

  @override
  String get administrator => 'Administrateur';

  @override
  String get adminHiddenUser => 'Utilisateur masqué';

  @override
  String get disabled => 'Désactivé';

  @override
  String get adminAllowMediaPlayback => 'Autoriser la lecture des médias';

  @override
  String get adminAllowAudioTranscoding => 'Autoriser le transcodage audio';

  @override
  String get adminAllowVideoTranscoding => 'Autoriser le transcodage vidéo';

  @override
  String get adminAllowRemuxing => 'Autoriser le remuxage';

  @override
  String get adminForceRemoteTranscoding =>
      'Forcer le transcodage des sources distantes';

  @override
  String get adminAllowContentDeletion => 'Autoriser la suppression du contenu';

  @override
  String get adminAllowContentDownloading =>
      'Autoriser le téléchargement du contenu';

  @override
  String get adminAllowPublicSharing => 'Autoriser le partage public';

  @override
  String get adminAllowRemoteControl =>
      'Autoriser le contrôle à distance des autres utilisateurs';

  @override
  String get adminAllowSharedDeviceControl =>
      'Autoriser le contrôle des appareils partagés';

  @override
  String get adminAllowRemoteAccess => 'Autoriser l\'accès à distance';

  @override
  String get adminRemoteBitrateLimit =>
      'Limite de débit du client distant (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Laisser vide pour aucune limite';

  @override
  String get adminMaxActiveSessions => 'Nombre max. de sessions actives';

  @override
  String get adminAllowLiveTvAccess => 'Autoriser l\'accès à la TV en direct';

  @override
  String get adminAllowLiveTvManagement =>
      'Autoriser la gestion de la TV en direct';

  @override
  String get adminAllowCollectionManagement =>
      'Autoriser la gestion des collections';

  @override
  String get adminAllowSubtitleManagement =>
      'Autoriser la gestion des sous-titres';

  @override
  String get adminAllowLyricManagement => 'Autoriser la gestion des paroles';

  @override
  String get adminSavePermissions => 'Enregistrer les autorisations';

  @override
  String get adminEnableAllLibraryAccess =>
      'Activer l\'accès à toutes les bibliothèques';

  @override
  String get adminSaveAccess => 'Enregistrer l\'accès';

  @override
  String get adminChangePassword => 'Changer le mot de passe';

  @override
  String get adminNewPassword => 'Nouveau mot de passe';

  @override
  String get adminConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get adminSetPassword => 'Définir le mot de passe';

  @override
  String get adminResetPassword => 'Réinitialiser le mot de passe';

  @override
  String get adminPasswordReset => 'Réinitialisation du mot de passe';

  @override
  String get adminPasswordUpdated => 'Mot de passe mis à jour';

  @override
  String get adminUserSettings => 'Paramètres utilisateur';

  @override
  String get adminLibraryAccess => 'Accès à la bibliothèque';

  @override
  String get adminDeviceAndChannelAccess =>
      'Accès aux appareils et aux chaînes';

  @override
  String get adminEnableAllDevices => 'Activer l\'accès à tous les appareils';

  @override
  String get adminEnableAllChannels => 'Activer l\'accès à toutes les chaînes';

  @override
  String get adminParentalControl => 'Contrôle parental';

  @override
  String get adminMaxParentalRating =>
      'Classification parentale maximale autorisée';

  @override
  String get adminMaxParentalRatingHint =>
      'Le contenu dont la classification est supérieure sera masqué à cet utilisateur.';

  @override
  String get adminParentalRatingNone => 'Aucune';

  @override
  String get adminBlockUnratedItems =>
      'Bloquer les éléments sans classification ou dont la classification n\'est pas reconnue';

  @override
  String get adminUnratedBook => 'Livres';

  @override
  String get adminUnratedChannelContent => 'Chaînes';

  @override
  String get adminUnratedLiveTvChannel => 'TV en direct';

  @override
  String get adminUnratedMovie => 'Films';

  @override
  String get adminUnratedMusic => 'Musique';

  @override
  String get adminUnratedTrailer => 'Bandes-annonces';

  @override
  String get adminUnratedSeries => 'Séries';

  @override
  String get adminAccessSchedules => 'Horaires d\'accès';

  @override
  String get adminAccessSchedulesHint =>
      'N\'autoriser l\'accès que pendant les plages horaires ci-dessous. L\'accès est autorisé toute la journée si aucun horaire n\'est défini.';

  @override
  String get adminAddSchedule => 'Ajouter un horaire';

  @override
  String get adminScheduleDay => 'Jour';

  @override
  String get adminScheduleStart => 'Début';

  @override
  String get adminScheduleEnd => 'Fin';

  @override
  String get adminDayEveryday => 'Tous les jours';

  @override
  String get adminDayWeekday => 'En semaine';

  @override
  String get adminDayWeekend => 'Week-end';

  @override
  String get adminDaySunday => 'Dimanche';

  @override
  String get adminDayMonday => 'Lundi';

  @override
  String get adminDayTuesday => 'Mardi';

  @override
  String get adminDayWednesday => 'Mercredi';

  @override
  String get adminDayThursday => 'Jeudi';

  @override
  String get adminDayFriday => 'Vendredi';

  @override
  String get adminDaySaturday => 'Samedi';

  @override
  String get adminAllowedTags => 'Tags autorisés';

  @override
  String get adminAllowedTagsHint =>
      'Seul le contenu portant ces tags est affiché. Laissez vide pour tout autoriser.';

  @override
  String get adminBlockedTags => 'Tags bloqués';

  @override
  String get adminBlockedTagsHint =>
      'Le contenu portant ces tags est masqué à cet utilisateur.';

  @override
  String get adminAddTag => 'Ajouter un tag';

  @override
  String get adminEnabledDevices => 'Appareils activés';

  @override
  String get adminEnabledChannels => 'Chaînes activées';

  @override
  String get adminAuthProvider => 'Fournisseur d\'authentification';

  @override
  String get adminPasswordResetProvider =>
      'Fournisseur de réinitialisation du mot de passe';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Nombre maximal de tentatives de connexion échouées avant verrouillage';

  @override
  String get adminLoginAttemptsHint =>
      'Réglez sur 0 pour la valeur par défaut, ou sur -1 pour désactiver le verrouillage.';

  @override
  String get adminSyncPlayAccess => 'Accès SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Autoriser la création de groupes et la participation';

  @override
  String get adminSyncPlayJoin => 'Autoriser la participation aux groupes';

  @override
  String get adminSyncPlayNone => 'Aucun accès';

  @override
  String get adminContentDeletionFolders =>
      'Autoriser la suppression de contenu depuis';

  @override
  String get adminResetPasswordWarning =>
      'Cela supprimera le mot de passe. L\'utilisateur pourra se connecter sans mot de passe.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Le serveur a renvoyé HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Êtes-vous sûr de vouloir supprimer $name ?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Utilisateur \"$name\" supprimé';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Échec de la suppression de l\'utilisateur : $error';
  }

  @override
  String get adminCreateApiKey => 'Créer une clé API';

  @override
  String get adminAppName => 'Nom de l\'application';

  @override
  String get adminApiKeyCreated => 'Clé API créée';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Clé créée avec succès. Le serveur n\'a pas renvoyé le jeton. Vérifiez les clés API du serveur.';

  @override
  String get adminKeyCopied => 'Clé copiée dans le presse-papiers';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Échec de la création de la clé : $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Jeton de clé absent dans la réponse du serveur';

  @override
  String get adminRevokeApiKey => 'Révoquer la clé API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Révoquer la clé pour $name ?';
  }

  @override
  String get adminApiKeyRevoked => 'Clé API révoquée';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Échec de la révocation de la clé : $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Échec du chargement des clés API';

  @override
  String get adminApiKeysTitle => 'Clés API';

  @override
  String get adminCreateKey => 'Créer une clé';

  @override
  String get adminNoApiKeys => 'Aucune clé API trouvée';

  @override
  String get adminUnknownApp => 'Application inconnue';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Jeton : $token\\nCréé : $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Créer une sauvegarde';

  @override
  String get adminBackupInclude =>
      'Choisissez ce qui doit être inclus dans la sauvegarde.';

  @override
  String get adminBackupDatabase => 'Base de données';

  @override
  String get adminBackupDatabaseAlways => 'Toujours incluse';

  @override
  String get adminBackupMetadata => 'Métadonnées';

  @override
  String get adminBackupSubtitles => 'Sous-titres';

  @override
  String get adminBackupTrickplay => 'Images trickplay';

  @override
  String get adminCreatingBackup => 'Création de la sauvegarde…';

  @override
  String get adminBackupCreated => 'Sauvegarde créée avec succès';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Échec de la création de la sauvegarde : $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Chemin de sauvegarde absent dans la réponse du serveur';

  @override
  String adminBackupManifest(String name) {
    return 'Manifeste : $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Échec du chargement du manifeste : $error';
  }

  @override
  String get adminConfirmRestore => 'Confirmer la restauration';

  @override
  String get adminRestoringBackup => 'Restauration de la sauvegarde…';

  @override
  String adminRestoreFailed(String error) {
    return 'Échec de la restauration de la sauvegarde : $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Échec du chargement des sauvegardes';

  @override
  String get adminCreateBackup => 'Créer une sauvegarde';

  @override
  String get adminNoBackups => 'Aucune sauvegarde trouvée';

  @override
  String get adminViewDetails => 'Voir les détails';

  @override
  String get restore => 'Restaurer';

  @override
  String get adminLogsLoadFailed =>
      'Échec du chargement des journaux du serveur';

  @override
  String get adminNoLogFiles => 'Aucun fichier journal trouvé';

  @override
  String get adminLogCopied => 'Journal copié dans le presse-papiers';

  @override
  String get adminSaveLogFile => 'Enregistrer le fichier journal';

  @override
  String adminSavedTo(String path) {
    return 'Enregistré dans $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Échec de l\'enregistrement du fichier : $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Échec du chargement de $fileName';
  }

  @override
  String get adminSearchInLog => 'Rechercher dans le journal';

  @override
  String get adminNoMatchingLines => 'Aucune ligne correspondante';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Échec du chargement des tâches : $error';
  }

  @override
  String get adminNoScheduledTasks => 'Aucune tâche planifiée trouvée';

  @override
  String get adminNoTasksMatchFilter =>
      'Aucune tâche ne correspond au filtre actuel';

  @override
  String adminTaskStartFailed(String error) {
    return 'Échec du démarrage de la tâche : $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Échec de l\'arrêt de la tâche : $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Échec du chargement de la tâche : $error';
  }

  @override
  String get adminRunNow => 'Exécuter maintenant';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Échec de la suppression du déclencheur : $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Échec de l\'ajout du déclencheur : $error';
  }

  @override
  String get adminLastExecution => 'Dernière exécution';

  @override
  String get adminTriggers => 'Déclencheurs';

  @override
  String get adminAddTrigger => 'Ajouter un déclencheur';

  @override
  String get adminNoTriggers => 'Aucun déclencheur configuré';

  @override
  String get adminTriggerType => 'Type de déclencheur';

  @override
  String get adminTimeLimit => 'Limite de temps (facultatif)';

  @override
  String get adminNoLimit => 'Aucune limite';

  @override
  String adminHours(String hours) {
    return '$hours heure(s)';
  }

  @override
  String get adminDayOfWeek => 'Jour de la semaine';

  @override
  String get adminSearchPlugins => 'Rechercher des plugins…';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Échec du basculement du plugin : $error';
  }

  @override
  String get adminUninstallPlugin => 'Désinstaller le plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Etes-vous sûr de vouloir désinstaller \"$name\" ?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Échec de la désinstallation du plugin : $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Échec de l\'installation du package : $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Échec de l\'installation de la mise à jour : $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Échec du chargement des plugins : $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Aucun plugin ne correspond à votre recherche';

  @override
  String get adminNoPluginsInstalled => 'Aucun plugin installé';

  @override
  String adminInstallUpdate(String version) {
    return 'Installer la mise à jour (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Échec du chargement du catalogue : $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Aucun paquet ne correspond à votre recherche';

  @override
  String get adminNoPackagesAvailable => 'Aucun paquet disponible';

  @override
  String get adminExperimentalIntegration => 'Intégration expérimentale';

  @override
  String get adminExperimentalWarning =>
      'L\'intégration des paramètres des plugins est encore expérimentale. Certaines pages peuvent ne pas s\'afficher correctement.';

  @override
  String get continueAction => 'Continuer';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" sera supprimé après le redémarrage du serveur';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Échec de la désinstallation : $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Mise à jour de \"$name\" vers v$version…';
  }

  @override
  String get adminMissingAuthToken =>
      'Impossible d\'ouvrir les paramètres : jeton d\'authentification manquant.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Échec du chargement du plugin : $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin introuvable';

  @override
  String adminPluginVersion(String version) {
    return 'Version $version';
  }

  @override
  String get adminEnablePlugin => 'Activer le plugin';

  @override
  String get adminPluginSettingsPage => 'Page des paramètres du plugin';

  @override
  String get adminRevisionHistory => 'Historique des révisions';

  @override
  String get adminNoChangelog => 'Aucun journal des modifications disponible.';

  @override
  String get adminRemoveRepository => 'Supprimer le dépôt';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Êtes-vous sûr de vouloir supprimer « $name » ?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Échec de l\'enregistrement des référentiels : $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Échec du chargement des référentiels : $error';
  }

  @override
  String get adminRepositoryNameHint => 'ex. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL du dépôt';

  @override
  String get adminAddEntry => 'Ajouter une entrée';

  @override
  String get adminInvalidUrl => 'URL invalide';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Impossible de charger les paramètres du plugin : $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Impossible d\'ouvrir $uri';
  }

  @override
  String get adminOpenInBrowser => 'Ouvrir dans le navigateur';

  @override
  String get adminOpenExternally => 'Ouvrir en externe';

  @override
  String get adminGeneralSettings => 'Paramètres généraux';

  @override
  String get adminServerName => 'Nom du serveur';

  @override
  String get adminPreferredMetadataCountry =>
      'Pays préféré pour les métadonnées';

  @override
  String get adminCachePath => 'Chemin du cache';

  @override
  String get adminMetadataPath => 'Chemin des métadonnées';

  @override
  String get adminLibraryScanConcurrency =>
      'Parallélisme d\'analyse de la médiathèque';

  @override
  String get adminParallelImageEncodingLimit =>
      'Limite d\'encodage d\'images en parallèle';

  @override
  String get adminSlowResponseThreshold => 'Seuil de réponse lente (ms)';

  @override
  String get adminBrandingSaved => 'Paramètres de marque enregistrés';

  @override
  String get adminBrandingLoadFailed =>
      'Impossible de charger les paramètres de marque';

  @override
  String get adminLoginDisclaimer => 'Avertissement de connexion';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML affiché sous le formulaire de connexion';

  @override
  String get adminCustomCss => 'CSS personnalisé';

  @override
  String get adminCustomCssHint =>
      'CSS personnalisé appliqué à l\'interface web';

  @override
  String get adminEnableSplashScreen => 'Activer l\'écran de démarrage';

  @override
  String get adminStreamingSaved => 'Paramètres de streaming enregistrés';

  @override
  String get adminStreamingLoadFailed =>
      'Impossible de charger les paramètres de streaming';

  @override
  String get adminStreamingDescription =>
      'Définissez les limites globales de débit du streaming pour les connexions distantes.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Limite de débit du client distant (Mbit/s)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Laissez vide ou 0 pour illimité';

  @override
  String get adminPlaybackSaved => 'Paramètres de lecture enregistrés';

  @override
  String get adminPlaybackLoadFailed =>
      'Impossible de charger les paramètres de lecture';

  @override
  String get adminPlaybackTranscoding => 'Lecture / Transcodage';

  @override
  String get adminHardwareAcceleration => 'Accélération matérielle';

  @override
  String get adminVaapiDevice => 'Périphérique VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Activer l\'encodage matériel';

  @override
  String get adminEnableHardwareDecoding =>
      'Activer le décodage matériel pour :';

  @override
  String get adminEncodingThreads => 'Threads d\'encodage';

  @override
  String get adminAutomatic => '0 = automatique';

  @override
  String get adminTranscodingTempPath => 'Chemin temporaire du transcodage';

  @override
  String get adminEnableFallbackFont => 'Activer la police de secours';

  @override
  String get adminFallbackFontPath => 'Chemin de la police de secours';

  @override
  String get adminAllowSegmentDeletion =>
      'Autoriser la suppression des segments';

  @override
  String get adminSegmentKeepSeconds => 'Conservation des segments (secondes)';

  @override
  String get adminThrottleBuffering => 'Limiter la mise en mémoire tampon';

  @override
  String get adminTrickplaySaved => 'Paramètres de trickplay enregistrés';

  @override
  String get adminTrickplayLoadFailed =>
      'Impossible de charger les paramètres de trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Activer l\'accélération matérielle';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Activer l\'extraction des images clés uniquement';

  @override
  String get adminKeyFrameSubtitle => 'Plus rapide mais moins précis';

  @override
  String get adminScanBehavior => 'Comportement de l\'analyse';

  @override
  String get adminProcessPriority => 'Priorité du processus';

  @override
  String get adminImageSettings => 'Paramètres des images';

  @override
  String get adminIntervalMs => 'Intervalle (ms)';

  @override
  String get adminCaptureFrameSubtitle => 'Fréquence de capture des images';

  @override
  String get adminWidthResolutions => 'Résolutions en largeur';

  @override
  String get adminTileWidth => 'Largeur des tuiles';

  @override
  String get adminTileHeight => 'Hauteur des tuiles';

  @override
  String get adminQualitySubtitle =>
      'Valeurs plus faibles = meilleure qualité, fichiers plus volumineux';

  @override
  String get adminProcessThreads => 'Threads du processus';

  @override
  String get adminResumeSaved => 'Paramètres de reprise enregistrés';

  @override
  String get adminResumeLoadFailed =>
      'Impossible de charger les paramètres de reprise';

  @override
  String get adminResumeDescription =>
      'Définissez à quel moment le contenu doit être marqué comme partiellement ou entièrement lu.';

  @override
  String get adminMinResumePercentage => 'Pourcentage minimal de reprise';

  @override
  String get adminMinResumeSubtitle =>
      'Le contenu doit dépasser ce pourcentage pour enregistrer la progression';

  @override
  String get adminMaxResumePercentage => 'Pourcentage maximal de reprise';

  @override
  String get adminMaxResumeSubtitle =>
      'Le contenu est considéré comme entièrement lu après ce pourcentage';

  @override
  String get adminMinResumeDuration => 'Durée minimale de reprise (secondes)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Les éléments plus courts ne peuvent pas être repris';

  @override
  String get audiobooks => 'Livres audio';

  @override
  String get adminMinAudiobookResume =>
      'Pourcentage minimal de reprise des livres audio';

  @override
  String get adminMaxAudiobookResume =>
      'Pourcentage maximal de reprise des livres audio';

  @override
  String get adminNetworkingSaved =>
      'Paramètres réseau enregistrés. Un redémarrage du serveur peut être nécessaire.';

  @override
  String get adminNetworkingLoadFailed =>
      'Impossible de charger les paramètres réseau';

  @override
  String get adminNetworkingWarning =>
      'Les modifications des paramètres réseau peuvent nécessiter un redémarrage du serveur.';

  @override
  String get adminEnableRemoteAccess => 'Activer l\'accès à distance';

  @override
  String get ports => 'Ports';

  @override
  String get adminHttpPort => 'Port HTTP';

  @override
  String get adminHttpsPort => 'Port HTTPS';

  @override
  String get adminPublicHttpsPort => 'Port HTTPS public';

  @override
  String get adminBaseUrl => 'URL de base';

  @override
  String get adminBaseUrlHint => 'ex. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Activer HTTPS';

  @override
  String get adminLocalNetwork => 'Réseau local';

  @override
  String get adminLocalNetworkAddresses => 'Adresses du réseau local';

  @override
  String get adminKnownProxies => 'Proxys connus';

  @override
  String get adminRemoteIpFilter => 'Filtre d\'IP distantes';

  @override
  String get adminRemoteIpFilterEntries => 'Filtre d\'IP distantes';

  @override
  String get adminCertificatePath => 'Chemin du certificat';

  @override
  String get whitelist => 'Liste blanche';

  @override
  String get blacklist => 'Liste noire';

  @override
  String get notSet => 'Non défini';

  @override
  String get adminMetadataSaved => 'Métadonnées enregistrées';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Échec du chargement des métadonnées : $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Échec de l\'enregistrement des métadonnées : $error';
  }

  @override
  String get adminRefreshMetadata => 'Actualiser les métadonnées';

  @override
  String get recursive => 'Récursif';

  @override
  String get adminReplaceAllMetadata => 'Remplacer toutes les métadonnées';

  @override
  String get adminReplaceAllImages => 'Remplacer toutes les images';

  @override
  String get adminMetadataRefreshRequested =>
      'Actualisation des métadonnées demandée';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Échec de l\'actualisation des métadonnées : $error';
  }

  @override
  String get adminNoRemoteMatches => 'Aucun résultat distant trouvé';

  @override
  String get adminRemoteResults => 'Résultats distants';

  @override
  String get adminRemoteMetadataApplied => 'Métadonnées distantes appliquées';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Échec de la recherche à distance : $error';
  }

  @override
  String get adminUpdateContentType => 'Mettre à jour le type de contenu';

  @override
  String get adminContentType => 'Type de contenu';

  @override
  String get adminContentTypeUpdated => 'Type de contenu mis à jour';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Échec de la mise à jour du type de contenu : $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Impossible de charger l\'éditeur de métadonnées';

  @override
  String get adminNoPeopleEntries => 'Aucune entrée de personne';

  @override
  String get adminNoExternalIds => 'Aucun ID externe disponible';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType image mise à jour';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Échec du téléchargement de l\'image : $error';
  }

  @override
  String get adminUnsupportedImageFormat =>
      'Format d\'image non pris en charge';

  @override
  String get adminImageReadFailed => 'Impossible de lire l\'image sélectionnée';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType image téléchargée';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Échec du téléchargement de l\'image : $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Supprimer l\'image $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType image supprimée';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Échec de la suppression de l\'image : $error';
  }

  @override
  String get adminAllProviders => 'Tous les fournisseurs';

  @override
  String get adminNoRemoteImages => 'Aucune image distante trouvée';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Échec de la découverte du tuner : $error';
  }

  @override
  String get adminAddTuner => 'Ajouter un tuner';

  @override
  String get adminEditTuner => 'Modifier le tuner';

  @override
  String get adminTunerTypeM3u => 'Tuner M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Fichier ou URL';

  @override
  String get adminTunerIpAddress => 'Adresse IP du tuner';

  @override
  String get adminTunerFriendlyName => 'Nom convivial';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Limite de connexions simultanées';

  @override
  String get adminTunerCountHelp =>
      'Nombre maximal de flux que le tuner autorise simultanément. Réglez sur 0 pour un nombre illimité.';

  @override
  String get adminTunerFallbackBitrate =>
      'Débit de streaming maximal de secours';

  @override
  String get adminTunerImportFavoritesOnly =>
      'Importer uniquement les chaînes favorites';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Autoriser le transcodage matériel';

  @override
  String get adminTunerAllowFmp4 =>
      'Autoriser le conteneur de transcodage fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Autoriser le partage de flux';

  @override
  String get adminTunerEnableStreamLooping =>
      'Activer la lecture en boucle du flux';

  @override
  String get adminTunerIgnoreDts => 'Ignorer les DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Lire l\'entrée à la fréquence d\'images native';

  @override
  String get adminEditProvider => 'Modifier le fournisseur';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Fichier ou URL';

  @override
  String get adminXmltvMoviePrefix => 'Préfixe des films';

  @override
  String get adminXmltvMovieCategories => 'Catégories de films';

  @override
  String get adminXmltvCategoriesHelp =>
      'Séparez plusieurs catégories par une barre verticale.';

  @override
  String get adminXmltvKidsCategories => 'Catégories jeunesse';

  @override
  String get adminXmltvNewsCategories => 'Catégories actualités';

  @override
  String get adminXmltvSportsCategories => 'Catégories sports';

  @override
  String get adminSdUsername => 'Nom d\'utilisateur';

  @override
  String get adminSdPassword => 'Mot de passe';

  @override
  String get adminSdCountry => 'Pays';

  @override
  String get adminSdCountrySelect => 'Sélectionner un pays';

  @override
  String get adminSdPostalCode => 'Code postal';

  @override
  String get adminSdGetListings => 'Obtenir les grilles de programmes';

  @override
  String get adminSdListings => 'Grilles de programmes';

  @override
  String get adminEnableAllTuners => 'Activer tous les tuners';

  @override
  String get adminTunerType => 'Type de tuner';

  @override
  String get adminTunerAdded => 'Tuner ajouté';

  @override
  String adminTunerAddFailed(String error) {
    return 'Échec de l\'ajout du tuner : $error';
  }

  @override
  String get adminAddGuideProvider => 'Ajouter un fournisseur de guide';

  @override
  String get adminProviderType => 'Type de fournisseur';

  @override
  String get adminProviderAdded => 'Fournisseur ajouté';

  @override
  String adminProviderAddFailed(String error) {
    return 'Échec de l\'ajout du fournisseur : $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Échec de la suppression du tuner : $error';
  }

  @override
  String get adminTunerResetRequested => 'Réinitialisation du tuner demandée';

  @override
  String adminTunerResetFailed(String error) {
    return 'Échec de la réinitialisation du tuner : $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Ce type de tuner ne prend pas en charge la réinitialisation.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Échec de la suppression du fournisseur : $error';
  }

  @override
  String get adminRecordingSettings => 'Paramètres d\'enregistrement';

  @override
  String get adminPrePadding => 'Marge avant (minutes)';

  @override
  String get adminPostPadding => 'Marge après (minutes)';

  @override
  String get adminRecordingPath => 'Chemin d\'enregistrement';

  @override
  String get adminSeriesRecordingPath => 'Chemin d\'enregistrement des séries';

  @override
  String get adminMovieRecordingPath => 'Chemin d\'enregistrement des films';

  @override
  String get adminGuideDays => 'Jours de données du guide';

  @override
  String get adminGuideDaysAuto => 'Automatique';

  @override
  String adminGuideDaysValue(int days) {
    return '$days jours';
  }

  @override
  String get adminRecordingPostProcessor =>
      'Chemin de l\'application de post-traitement';

  @override
  String get adminRecordingPostProcessorArgs => 'Arguments du post-traitement';

  @override
  String get adminSaveRecordingNfo =>
      'Enregistrer les métadonnées NFO des enregistrements';

  @override
  String get adminSaveRecordingImages =>
      'Enregistrer les images des enregistrements';

  @override
  String get adminLiveTvSectionTiming => 'Minutage';

  @override
  String get adminLiveTvSectionPaths => 'Chemins d\'enregistrement';

  @override
  String get adminLiveTvSectionPostProcessing => 'Post-traitement';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Données du guide : $value';
  }

  @override
  String get adminRecordingSettingsSaved =>
      'Paramètres d\'enregistrement enregistrés';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Échec de l\'enregistrement des paramètres : $error';
  }

  @override
  String get adminSetChannelMappings =>
      'Définir les correspondances des chaînes';

  @override
  String get adminMappingJson => 'JSON de correspondance';

  @override
  String get adminMappingJsonHint => 'Exemple : mappages de charge utile JSON';

  @override
  String get adminChannelMappingsUpdated =>
      'Correspondances des chaînes mises à jour';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Échec de la mise à jour des mappages : $error';
  }

  @override
  String get adminLiveTvLoadFailed =>
      'Impossible de charger l\'administration de la TV en direct';

  @override
  String get adminTunerDevices => 'Périphériques tuner';

  @override
  String get adminNoTunerHosts => 'Aucun hôte tuner configuré';

  @override
  String get adminGuideProviders => 'Fournisseurs de guide';

  @override
  String get adminRefreshGuideData => 'Actualiser les données du guide';

  @override
  String get adminGuideRefreshStarted =>
      'Actualisation des données du guide lancée';

  @override
  String get adminGuideRefreshUnavailable =>
      'La tâche d\'actualisation du guide n\'est pas disponible sur ce serveur.';

  @override
  String get adminAddProvider => 'Ajouter un fournisseur';

  @override
  String get adminNoListingProviders => 'Aucun fournisseur de guide configuré';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Chemin d\'enregistrement : $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Chemin de la série : $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Pré-remplissage : $minutes min';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Post-remplissage : $minutes min';
  }

  @override
  String get adminTunerDiscovery => 'Détection des tuners';

  @override
  String get adminChannelMappings => 'Mappage des chaînes';

  @override
  String get adminNoDiscoveredTuners => 'Aucun tuner détecté pour l’instant';

  @override
  String get adminSettingsSaved => 'Paramètres enregistrés';

  @override
  String get adminBackupsNotAvailable =>
      'Les sauvegardes ne sont pas disponibles sur cette version du serveur.';

  @override
  String get adminRestoreWarning1 =>
      'La restauration remplacera TOUTES les données actuelles du serveur par celles de la sauvegarde.';

  @override
  String get adminRestoreWarning2 =>
      'Les paramètres, utilisateurs et données de bibliothèque actuels du serveur seront écrasés.';

  @override
  String get adminRestoreWarning3 =>
      'Le serveur redémarrera après la restauration.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Restaurer la sauvegarde $name maintenant ?';
  }

  @override
  String get adminRestoreRequested =>
      'Restauration demandée. Le redémarrage du serveur peut déconnecter cette session.';

  @override
  String get adminBackupsTitle => 'Sauvegardes';

  @override
  String get adminUnknownDate => 'Date inconnue';

  @override
  String get adminUnnamedBackup => 'Sauvegarde sans nom';

  @override
  String get adminLiveTvNotAvailable =>
      'L’administration de la TV en direct n’est pas disponible sur cette version du serveur.';

  @override
  String get adminLiveTvTitle => 'Administration de la TV en direct';

  @override
  String get adminApply => 'Appliquer';

  @override
  String get adminNotSet => 'Non défini';

  @override
  String get adminReset => 'Réinitialiser';

  @override
  String get adminLogsTitle => 'Journaux du serveur';

  @override
  String get adminLogsNewestFirst => 'Plus récents d’abord';

  @override
  String get adminLogsOldestFirst => 'Plus anciens d’abord';

  @override
  String get adminLogsJustNow => 'À l’instant';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return 'il y a ${minutes}m';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '${hours}h il y a';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}d il y a';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Échec du chargement de $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count correspondances';
  }

  @override
  String get adminLogViewerNoMatches => 'Aucune ligne correspondante';

  @override
  String get adminMetadataEditorTitle => 'Éditeur de métadonnées';

  @override
  String get adminMetadataIdentify => 'Identifier';

  @override
  String get adminMetadataType => 'Taper';

  @override
  String get adminMetadataDetails => 'Détails';

  @override
  String get adminMetadataExternalIds => 'ID externes';

  @override
  String get adminMetadataImages => 'Images';

  @override
  String get adminMetadataFieldTitle => 'Titre';

  @override
  String get adminMetadataFieldSortTitle => 'Titre de tri';

  @override
  String get adminMetadataFieldOriginalTitle => 'Titre original';

  @override
  String get adminMetadataFieldPremiereDate => 'Date de première (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Date de fin (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Année de production';

  @override
  String get adminMetadataFieldOfficialRating => 'Classification officielle';

  @override
  String get adminMetadataFieldCommunityRating => 'Note de la communauté';

  @override
  String get adminMetadataFieldCriticRating => 'Note des critiques';

  @override
  String get adminMetadataFieldCustomRating => 'Classification personnalisée';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Synopsis';

  @override
  String get adminMetadataFieldDisplayOrder => 'Ordre d\'affichage';

  @override
  String get adminMetadataDisplayOrderAired => 'Diffusion';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Date de diffusion originale';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Absolu';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Numérique';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Arc narratif';

  @override
  String get adminMetadataDisplayOrderProduction => 'Production';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatif';

  @override
  String get adminMetadataDisplayOrderRegional => 'Régional';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'DVD alternatif';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Date de modification';

  @override
  String get adminMetadataDisplayOrderSortName => 'Nom de tri';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Date de sortie';

  @override
  String get adminMetadataSettings => 'Paramètres des métadonnées';

  @override
  String get adminMetadataDownloadLanguage =>
      'Langue de téléchargement préférée';

  @override
  String get adminMetadataCountryRegion => 'Pays/Région';

  @override
  String get adminMetadataInheritHelp =>
      'Laissez sur « Par défaut » pour hériter du réglage de l\'élément parent ou de la valeur par défaut du serveur.';

  @override
  String get adminMetadataField3DFormat => 'Format 3D';

  @override
  String get adminMetadataPersonKindUnknown => 'Inconnu';

  @override
  String get adminMetadataPersonKindActor => 'Acteur';

  @override
  String get adminMetadataPersonKindDirector => 'Réalisateur';

  @override
  String get adminMetadataPersonKindComposer => 'Compositeur';

  @override
  String get adminMetadataPersonKindWriter => 'Scénariste';

  @override
  String get adminMetadataPersonKindGuestStar => 'Guest star';

  @override
  String get adminMetadataPersonKindProducer => 'Producteur';

  @override
  String get adminMetadataPersonKindConductor => 'Chef d\'orchestre';

  @override
  String get adminMetadataPersonKindLyricist => 'Parolier';

  @override
  String get adminMetadataPersonKindArranger => 'Arrangeur';

  @override
  String get adminMetadataPersonKindEngineer => 'Ingénieur du son';

  @override
  String get adminMetadataPersonKindMixer => 'Mixeur';

  @override
  String get adminMetadataPersonKindRemixer => 'Remixeur';

  @override
  String get adminMetadataPersonKindCreator => 'Créateur';

  @override
  String get adminMetadataPersonKindArtist => 'Artiste';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Artiste de l\'album';

  @override
  String get adminMetadataPersonKindAuthor => 'Auteur';

  @override
  String get adminMetadataPersonKindIllustrator => 'Illustrateur';

  @override
  String get adminMetadataPersonKindPenciller => 'Dessinateur';

  @override
  String get adminMetadataPersonKindInker => 'Encreur';

  @override
  String get adminMetadataPersonKindColorist => 'Coloriste';

  @override
  String get adminMetadataPersonKindLetterer => 'Lettreur';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Illustrateur de couverture';

  @override
  String get adminMetadataPersonKindEditor => 'Monteur';

  @override
  String get adminMetadataPersonKindTranslator => 'Traducteur';

  @override
  String get adminMetadataPersonKindNarrator => 'Narrateur';

  @override
  String get adminMetadataAirDays => 'Jours de diffusion';

  @override
  String get adminMetadataLockItem =>
      'Verrouiller cet élément pour empêcher toute modification future des métadonnées';

  @override
  String get adminMetadataEnabledFields => 'Champs activés';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Décochez un champ pour le verrouiller et empêcher la modification de ses données.';

  @override
  String get adminMetadataLockFieldName => 'Nom';

  @override
  String get adminMetadataLockFieldOverview => 'Résumé';

  @override
  String get adminMetadataLockFieldGenres => 'Genres';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Classification parentale';

  @override
  String get adminMetadataLockFieldCast => 'Personnes';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Lieux de production';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Lieu de naissance';

  @override
  String get adminMetadataLockFieldRuntime => 'Durée';

  @override
  String get adminMetadataLockFieldStudios => 'Studios';

  @override
  String get adminMetadataLockFieldTags => 'Tags';

  @override
  String get adminMetadataGenres => 'Genres';

  @override
  String get adminMetadataTags => 'Balises';

  @override
  String get adminMetadataStudios => 'Studios';

  @override
  String get adminMetadataPeople => 'Personnes';

  @override
  String get adminMetadataAddGenre => 'Ajouter un genre';

  @override
  String get adminMetadataAddTag => 'Ajouter un tag';

  @override
  String get adminMetadataAddStudio => 'Ajouter un studio';

  @override
  String get adminMetadataAddPerson => 'Ajouter une personne';

  @override
  String get adminMetadataEditPerson => 'Modifier la personne';

  @override
  String get adminMetadataRole => 'Rôle';

  @override
  String get adminMetadataImagePrimary => 'Principale';

  @override
  String get adminMetadataImageBackdrop => 'Vignette';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Bannière';

  @override
  String get adminMetadataImageThumb => 'Miniature';

  @override
  String get adminMetadataRecursive => 'Récursif';

  @override
  String get adminMetadataProvider => 'Fournisseur';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType image mise à jour';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType image téléchargée';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType image supprimée';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Échec du téléchargement de l\'image : $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Impossible de lire l’image sélectionnée';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Échec du téléchargement de l\'image : $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Supprimer l\'image $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Ceci supprime l’image actuelle de l’élément.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Échec de la suppression de l\'image : $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Choisissez l\'image $imageType';
  }

  @override
  String get adminMetadataUpload => 'Téléverser';

  @override
  String get adminMetadataUpdate => 'Mettre à jour';

  @override
  String get adminMetadataRemoteImage => 'Image distante';

  @override
  String get adminPluginsInstalled => 'Installés';

  @override
  String get adminPluginsCatalog => 'Catalogue';

  @override
  String get adminPluginsActive => 'Actifs';

  @override
  String get adminPluginsRestart => 'Redémarrer';

  @override
  String get adminPluginsRestartRequired => 'Redémarrage requis';

  @override
  String get adminPluginsNoSearchResults =>
      'Aucun plugin ne correspond à votre recherche';

  @override
  String get adminPluginsNoneInstalled => 'Aucun plugin installé';

  @override
  String get adminPluginsNoneActive => 'Aucun plugin actif';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Aucun plugin ne nécessite de redémarrage du serveur';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Mise à jour disponible : v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Mise à jour disponible';

  @override
  String get adminPluginsPendingRemoval =>
      'Suppression en attente après redémarrage';

  @override
  String get adminPluginsChangesPending =>
      'Modifications en attente de redémarrage';

  @override
  String get adminPluginsEnable => 'Activer';

  @override
  String get adminPluginsDisable => 'Désactiver';

  @override
  String get adminPluginsInstallUpdate => 'Installer la mise à jour';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Installer la mise à jour (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Aucun paquet ne correspond à votre recherche';

  @override
  String get adminPluginsCatalogEmpty => 'Aucun paquet disponible';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" est en cours d\'installation…';
  }

  @override
  String get adminPluginDetailExperimental => 'Intégration expérimentale';

  @override
  String get adminPluginDetailExperimentalContent =>
      'L’intégration des paramètres des plugins est encore expérimentale. Certains champs ou mises en page peuvent ne pas encore s’afficher correctement.';

  @override
  String get adminPluginDetailToggle404 =>
      'Impossible d’activer ou désactiver le plugin. Le serveur n’a pas trouvé cette version du plugin. Actualisez les plugins, puis réessayez.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Impossible d’activer ou désactiver le plugin. Consultez les journaux du serveur pour plus de détails.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Paramètres';
  }

  @override
  String get adminPluginDetailDetails => 'Détails';

  @override
  String get adminPluginDetailDeveloper => 'Développeur';

  @override
  String get adminPluginDetailRepository => 'Dépôt';

  @override
  String get adminPluginDetailBundled => 'Inclus';

  @override
  String get adminPluginDetailEnablePlugin => 'Activer le plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'Un redémarrage du serveur est nécessaire pour appliquer les modifications.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Ce plugin sera supprimé après le redémarrage du serveur.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Ce plugin présente un dysfonctionnement et peut ne pas fonctionner correctement.';

  @override
  String get adminPluginDetailNotSupported =>
      'Ce plugin n’est pas pris en charge par la version actuelle du serveur.';

  @override
  String get adminPluginDetailSuperseded =>
      'Ce plugin a été remplacé par une version plus récente.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Échec du chargement des référentiels : $error';
  }

  @override
  String get adminReposRemoveTitle => 'Supprimer le dépôt';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Êtes-vous sûr de vouloir supprimer « $name » ?';
  }

  @override
  String get adminReposRemove => 'Retirer';

  @override
  String adminReposSaveFailed(String error) {
    return 'Échec de l\'enregistrement des référentiels : $error';
  }

  @override
  String get adminReposEmpty => 'Aucun dépôt configuré';

  @override
  String get adminReposEmptySubtitle =>
      'Ajoutez un dépôt pour parcourir les plugins disponibles';

  @override
  String get adminReposUnnamed => '(sans nom)';

  @override
  String get adminReposEditTitle => 'Modifier le dépôt';

  @override
  String get adminReposAddTitle => 'Ajouter un dépôt';

  @override
  String get adminReposUrl => 'URL du dépôt';

  @override
  String get adminReposNameHint => 'ex. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL invalide';

  @override
  String get adminGeneralSettingsTitle => 'Paramètres généraux';

  @override
  String get adminGeneralMetadataLanguage => 'Langue de métadonnées préférée';

  @override
  String get adminGeneralMetadataLanguageHint => 'ex. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Pays de métadonnées préféré';

  @override
  String get adminGeneralMetadataCountryHint => 'ex. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Parallélisme d’analyse de la bibliothèque';

  @override
  String get adminGeneralImageEncodingLimit =>
      'Limite d’encodage d’images en parallèle';

  @override
  String get adminUnknownError => 'Erreur inconnue';

  @override
  String get adminBrowse => 'Parcourir';

  @override
  String get adminCloseBrowser => 'Fermer le navigateur';

  @override
  String get adminNetworkingTitle => 'Réseau';

  @override
  String get adminNetworkingRestartWarning =>
      'Les modifications des paramètres réseau peuvent nécessiter un redémarrage du serveur.';

  @override
  String get adminNetworkingRemoteAccess => 'Activer l’accès à distance';

  @override
  String get adminNetworkingPorts => 'Ports';

  @override
  String get adminNetworkingHttpPort => 'Port HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Port HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Activer HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Réseau local';

  @override
  String get adminNetworkingLocalAddresses => 'Adresses du réseau local';

  @override
  String get adminNetworkingAddressHint => 'ex. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Proxys connus';

  @override
  String get adminNetworkingProxyHint => 'ex. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Liste blanche';

  @override
  String get adminNetworkingBlacklist => 'Liste noire';

  @override
  String get adminNetworkingAddEntry => 'Ajouter une entrée';

  @override
  String get adminBrandingTitle => 'Personnalisation';

  @override
  String get adminBrandingLoginDisclaimer => 'Avertissement de connexion';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML affiché sous le formulaire de connexion';

  @override
  String get adminBrandingCustomCss => 'CSS personnalisé';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS personnalisé appliqué à l’interface web';

  @override
  String get adminBrandingEnableSplash => 'Activer l’écran de démarrage';

  @override
  String get adminBrandingSplashUpload => 'Téléverser une image';

  @override
  String get adminBrandingSplashUploaded => 'Écran de démarrage mis à jour';

  @override
  String get adminBrandingSplashUploadFailed =>
      'Échec du téléversement de l\'écran de démarrage';

  @override
  String get adminBrandingSplashDeleted => 'Écran de démarrage supprimé';

  @override
  String get adminBrandingNoSplash => 'Aucun écran de démarrage personnalisé';

  @override
  String get adminPlaybackHwAccel => 'Accélération matérielle';

  @override
  String get adminPlaybackHwAccelLabel => 'Accélération matérielle';

  @override
  String get adminPlaybackEnableHwEncoding => 'Activer l’encodage matériel';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Activer le décodage matériel pour :';

  @override
  String get adminPlaybackQsvDevice => 'Périphérique QSV';

  @override
  String get adminPlaybackEnhancedNvdec => 'Activer le décodeur NVDEC amélioré';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Préférer le décodeur matériel natif du système';

  @override
  String get adminPlaybackColorDepth =>
      'Profondeur de couleur du décodage matériel';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Décodage HEVC 10 bits';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Décodage VP9 10 bits';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'Décodage HEVC RExt 8/10 bits';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'Décodage HEVC RExt 12 bits';

  @override
  String get adminPlaybackHwEncodingSection => 'Encodage matériel';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Autoriser l\'encodage HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Autoriser l\'encodage AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Activer l\'encodeur H.264 basse consommation Intel';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Activer l\'encodeur HEVC basse consommation Intel';

  @override
  String get adminPlaybackToneMapping => 'Tone mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Activer le tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Activer le tone mapping VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Activer le tone mapping VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algorithme de tone mapping';

  @override
  String get adminPlaybackTonemappingMode => 'Mode de tone mapping';

  @override
  String get adminPlaybackTonemappingRange => 'Plage de tone mapping';

  @override
  String get adminPlaybackTonemappingDesat => 'Désaturation du tone mapping';

  @override
  String get adminPlaybackTonemappingPeak => 'Pic de tone mapping';

  @override
  String get adminPlaybackTonemappingParam => 'Paramètre de tone mapping';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Luminosité du tone mapping VPP';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'Contraste du tone mapping VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Préréglages et qualité';

  @override
  String get adminPlaybackEncoderPreset => 'Préréglage de l\'encodeur';

  @override
  String get adminPlaybackH264Crf => 'CRF d\'encodage H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF d\'encodage H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Méthode de désentrelacement';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Doubler la fréquence d\'images lors du désentrelacement';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Activer l\'encodage audio VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Amplification du downmix audio';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algorithme de downmix stéréo';

  @override
  String get adminPlaybackMaxMuxingQueue =>
      'Taille maximale de la file de multiplexage';

  @override
  String get adminPlaybackAutoOption => 'Auto';

  @override
  String get adminPlaybackEncoding => 'Encodage';

  @override
  String get adminPlaybackEncodingThreads => 'Threads d’encodage';

  @override
  String get adminPlaybackFallbackFont => 'Activer la police de secours';

  @override
  String get adminPlaybackFallbackFontPath => 'Chemin de la police de secours';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Vidéo';

  @override
  String get adminResumeAudiobooks => 'Livres audio';

  @override
  String get adminResumeMinAudiobookPct =>
      'Pourcentage minimal de reprise des livres audio';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Pourcentage maximal de reprise des livres audio';

  @override
  String get adminStreamingBitrateLimit =>
      'Limite de débit du client distant (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Laisser vide ou 0 pour illimité';

  @override
  String get adminTrickplayHwAccel => 'Activer l’accélération matérielle';

  @override
  String get adminTrickplayHwEncoding => 'Activer l’encodage matériel';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Activer l’extraction des images clés uniquement';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Plus rapide mais moins précis';

  @override
  String get adminTrickplayNonBlocking => 'Non bloquant';

  @override
  String get adminTrickplayBlocking => 'Bloquant';

  @override
  String get adminTrickplayPriorityHigh => 'Haute';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Supérieure à la normale';

  @override
  String get adminTrickplayPriorityNormal => 'Normale';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Inférieure à la normale';

  @override
  String get adminTrickplayPriorityIdle => 'Inactive';

  @override
  String get adminTrickplayImageSettings => 'Paramètres d’image';

  @override
  String get adminTrickplayInterval => 'Intervalle (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Fréquence de capture des images';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Largeurs en pixels séparées par des virgules (ex. 320)';

  @override
  String get adminTrickplayQuality => 'Qualité';

  @override
  String get adminTrickplayQScale => 'Échelle de qualité';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Valeurs plus faibles = meilleure qualité, fichiers plus volumineux';

  @override
  String get adminTrickplayJpegQuality => 'Qualité JPEG';

  @override
  String get adminTrickplayProcessing => 'Traitement';

  @override
  String get adminTasksEmpty => 'Aucune tâche planifiée trouvée';

  @override
  String get adminTasksNoFilterMatch =>
      'Aucune tâche ne correspond au filtre actuel';

  @override
  String get adminTaskCancelling => 'Annulation…';

  @override
  String get adminTaskRunning => 'En cours…';

  @override
  String get adminTaskNeverRun => 'Jamais exécutée';

  @override
  String get adminTaskStop => 'Arrêter';

  @override
  String get adminRunningTasks => 'Tâches en cours';

  @override
  String get adminTaskRun => 'Exécuter';

  @override
  String get adminTaskDetailLastExecution => 'Dernière exécution';

  @override
  String get adminTaskDetailStarted => 'Début';

  @override
  String get adminTaskDetailEnded => 'Fin';

  @override
  String get adminTaskDetailDuration => 'Durée';

  @override
  String get adminTaskDetailErrorLabel => 'Erreur :';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Tous les jours à $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Chaque $day à $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Chaque $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Au démarrage de l\'application';

  @override
  String get adminTaskTriggerTypeDaily => 'Quotidien';

  @override
  String get adminTaskTriggerTypeWeekly => 'Hebdomadaire';

  @override
  String get adminTaskTriggerTypeInterval => 'À intervalle régulier';

  @override
  String get adminTaskTriggerIntervalLabel => 'Intervalle';

  @override
  String get adminTaskTriggerEveryHour => 'Toutes les heures';

  @override
  String get adminTaskTriggerEvery6Hours => 'Toutes les 6 heures';

  @override
  String get adminTaskTriggerEvery12Hours => 'Toutes les 12 heures';

  @override
  String get adminTaskTriggerEvery24Hours => 'Toutes les 24 heures';

  @override
  String get adminTaskTriggerEvery2Days => 'Tous les 2 jours';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heures',
      one: '1 heure',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Heure';

  @override
  String get adminTaskTriggerNoLimit => 'Sans limite';

  @override
  String get adminActivityJustNow => 'À l\'instant';

  @override
  String get adminActivityLastHour => 'Dernière heure';

  @override
  String get adminActivityToday => 'Aujourd\'hui';

  @override
  String get adminActivityYesterday => 'Hier';

  @override
  String get adminActivityOlder => 'Plus ancien';

  @override
  String adminActivityDaysAgo(int days) {
    return '${days}d il y a';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '${hours}h il y a';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return 'il y a ${minutes}m';
  }

  @override
  String get adminActivityNow => 'maintenant';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '${minutes}min';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '${hours}h';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '${days}j';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Configurez la génération d\'images trickplay pour les miniatures d\'aperçu lors de la recherche.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Port HTTPS public';

  @override
  String get adminNetworkingBaseUrl => 'URL de base';

  @override
  String get adminNetworkingBaseUrlHint => 'ex. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Port HTTP public';

  @override
  String get adminNetworkingRequireHttps => 'Exiger HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Rediriger toutes les requêtes distantes vers HTTPS. Sans effet si le serveur ne possède pas de certificat valide.';

  @override
  String get adminNetworkingCertPassword => 'Mot de passe du certificat';

  @override
  String get adminNetworkingIpSettings => 'Paramètres IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Activer IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Activer IPv6';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Activer le mappage automatique des ports';

  @override
  String get adminNetworkingLocalSubnets => 'Réseaux locaux (LAN)';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Liste d\'adresses IP ou de sous-réseaux CIDR, séparés par des virgules ou des retours à la ligne, considérés comme faisant partie du réseau local.';

  @override
  String get adminNetworkingPublishedUris => 'URI de serveur publiées';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Associez un sous-réseau ou une adresse à une URL publiée, ex. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Chemin du certificat';

  @override
  String get adminNetworkingRemoteIpFilter => 'Filtre IP distant';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filtre IP distant';

  @override
  String get adminPlaybackVaapiDevice => 'Périphérique VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = automatique';

  @override
  String get adminPlaybackTranscodeTempPath =>
      'Chemin temporaire de transcodage';

  @override
  String get adminPlaybackSegmentDeletion =>
      'Autoriser la suppression des segments';

  @override
  String get adminPlaybackSegmentKeep => 'Conservation des segments (secondes)';

  @override
  String get adminPlaybackThrottleBuffering =>
      'Limiter la mise en mémoire tampon';

  @override
  String get adminPlaybackThrottleDelay => 'Délai de limitation (secondes)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Autoriser l\'extraction des sous-titres à la volée';

  @override
  String get adminResumeMinPct => 'Pourcentage minimum de reprise';

  @override
  String get adminResumeMinPctSubtitle =>
      'Le contenu doit être lu au-delà de ce pourcentage pour enregistrer la progression';

  @override
  String get adminResumeMaxPct => 'Pourcentage maximum de reprise';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Le contenu est considéré comme entièrement lu après ce pourcentage';

  @override
  String get adminResumeMinDuration => 'Durée minimale de reprise (secondes)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Les éléments plus courts ne peuvent pas être repris';

  @override
  String get adminTrickplayScanBehavior => 'Comportement d\'analyse';

  @override
  String get adminTrickplayProcessPriority => 'Priorité du processus';

  @override
  String get adminTrickplayTileWidth => 'Largeur des tuiles';

  @override
  String get adminTrickplayTileHeight => 'Hauteur des tuiles';

  @override
  String get adminTrickplayProcessThreads => 'Threads du processus';

  @override
  String get adminTrickplayWidthResolutions => 'Résolutions en largeur';

  @override
  String get adminMetadataDefault => 'Par défaut';

  @override
  String get adminMetadataContentTypeUpdated => 'Type de contenu mis à jour';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Échec de la mise à jour du type de contenu : $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Seuil de réponse lente (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Activer les avertissements de réponse lente';

  @override
  String get adminGeneralQuickConnect => 'Activer Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Serveur';

  @override
  String get adminGeneralSectionMetadata => 'Métadonnées';

  @override
  String get adminGeneralSectionPaths => 'Chemins';

  @override
  String get adminGeneralSectionPerformance => 'Performances';

  @override
  String get adminGeneralCachePath => 'Chemin du cache';

  @override
  String get adminGeneralMetadataPath => 'Chemin des métadonnées';

  @override
  String get adminGeneralServerName => 'Nom du serveur';

  @override
  String get adminGeneralDisplayLanguage => 'Langue d\'affichage préférée';

  @override
  String get adminSettingsLoadFailed => 'Échec du chargement des paramètres';

  @override
  String get adminDiscover => 'Découvrir';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Échec de la mise à jour des mappages : $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Limite de temps : $duration';
  }

  @override
  String get folders => 'Dossiers';

  @override
  String get libraries => 'Bibliothèques';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay désactivé';

  @override
  String get syncPlayDisabledMessage =>
      'Activez SyncPlay dans Paramètres pour utiliser la lecture synchronisée.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Serveur non pris en charge';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay nécessite un serveur Jellyfin. Le serveur actuel ne le prend pas en charge.';

  @override
  String get syncPlayGroupFallbackName => 'Groupe SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'Groupe SyncPlay';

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
  String get syncPlayIgnoreWait => 'Ignorer l\'attente';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Ne retenez pas le groupe pendant que cet appareil est en mémoire tampon';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Continuez localement sans attendre les membres lents';

  @override
  String get syncPlayRepeat => 'Répéter';

  @override
  String get syncPlayRepeatOne => 'Un';

  @override
  String get syncPlayShuffleModeShuffled => 'Mélange';

  @override
  String get syncPlayShuffleModeSorted => 'Trié';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Synchroniser la file d\'attente de lecture actuelle';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Remplacez la file d\'attente du groupe par ce qui est lu localement';

  @override
  String get syncPlayLeaveGroup => 'Quitter le groupe';

  @override
  String get syncPlayGroupQueue => 'File d\'attente de groupe';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Objet $index';
  }

  @override
  String get syncPlayPlayNow => 'Jouez maintenant';

  @override
  String get syncPlayCreateNewGroup => 'Créer un nouveau groupe';

  @override
  String get syncPlayGroupName => 'Nom du groupe';

  @override
  String get syncPlayDefaultGroupName => 'Mon groupe SyncPlay';

  @override
  String get syncPlayCreateGroup => 'Créer un groupe';

  @override
  String get syncPlayAvailableGroups => 'Groupes disponibles';

  @override
  String get syncPlayNoGroupsAvailable => 'Aucun groupe disponible';

  @override
  String get syncPlayJoinGroupQuestion => 'Rejoindre le groupe SyncPlay ?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Rejoindre un groupe SyncPlay peut remplacer votre lecture en cours. Continuer ?';

  @override
  String get syncPlayJoin => 'Rejoindre';

  @override
  String get syncPlayStateIdle => 'Inactif';

  @override
  String get syncPlayStateWaiting => 'En attendant';

  @override
  String get syncPlayStatePaused => 'En pause';

  @override
  String get syncPlayStatePlaying => 'Jouant';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName a rejoint le groupe SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName gauche SyncPlay groupe';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Accès SyncPlay refusé';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Vous n\'avez pas accès à un ou plusieurs éléments de ce groupe SyncPlay. Demandez au propriétaire du groupe de vérifier les autorisations de la bibliothèque ou de choisir une autre file d\'attente.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Synchronisation de la lecture avec $groupName';
  }

  @override
  String get voiceSearchUnavailable =>
      'La recherche vocale n\'est pas disponible.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Cette vidéo n\'a pas démarré';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Cette vidéo Dolby Vision n\'a pas démarré sur cet appareil. Réessayer avec une version adaptée à cet appareil ?';

  @override
  String get retryWithTranscode => 'Lire la version compatible';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision non pris en charge';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Cet appareil ne peut pas afficher directement le Dolby Vision. Lisez la vidéo en HDR10 ou lisez une version adaptée à cet appareil.';

  @override
  String get rememberMyChoice => 'Souviens-toi de mon choix';

  @override
  String get playHdr10Fallback => 'Lire la solution de secours HDR10';

  @override
  String get requestTranscode => 'Lire la version compatible';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rangées découvertes',
      one: '# rangée découverte',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Voir tout';

  @override
  String get noItems => 'Aucun élément';

  @override
  String get switchUser => 'Changer d\'utilisateur';

  @override
  String get remoteControl => 'Télécommande';

  @override
  String get mediaBarLoading => 'Chargement de la barre multimédia…';

  @override
  String get mediaBarError => 'Échec du chargement de la barre multimédia';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Connecté à Internet, mais le serveur actuel est indisponible.';

  @override
  String get offlineNoInternet =>
      'Vous êtes hors ligne. Seul le contenu téléchargé est disponible.';

  @override
  String get offlineFileNotAvailable => 'Fichier non disponible';

  @override
  String get offlineSwitchServer => 'Changer de serveur';

  @override
  String get offlineSavedMedia => 'Médias enregistrés';

  @override
  String get offlineBannerTitle => 'Vous êtes hors ligne';

  @override
  String get offlineBannerSubtitle => 'Affichage de vos téléchargements';

  @override
  String get offlineBannerAction => 'Téléchargements';

  @override
  String get serverUnreachableBannerTitle =>
      'Impossible de joindre votre serveur';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Lecture depuis vos téléchargements en attendant son retour';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Lecture à distance';

  @override
  String castControlFailed(String error) {
    return 'Échec du contrôle de diffusion : $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Contrôles';
  }

  @override
  String get castDeviceVolume => 'Volume de l\'appareil';

  @override
  String get castVolumeUnavailable => 'Indisponible';

  @override
  String castStopKind(String kind) {
    return 'Arrêtez $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Sous-titres';

  @override
  String get pinConfirmTitle => 'Confirmer le PIN';

  @override
  String get pinSetTitle => 'Définir un PIN';

  @override
  String get pinEnterTitle => 'Saisir le PIN';

  @override
  String get pinReenterToConfirm =>
      'Saisissez à nouveau votre PIN pour confirmer';

  @override
  String pinEnterNDigit(int length) {
    return 'Saisissez un code PIN à $length chiffres';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Entrez votre code PIN $length à chiffres';
  }

  @override
  String get pinIncorrect => 'PIN incorrect';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'Les PIN ne correspondent pas';

  @override
  String get pinForgot => 'PIN oublié ?';

  @override
  String get pinClear => 'Effacer';

  @override
  String get pinBackspace => 'Retour arrière';

  @override
  String get quickConnectAuthorized => 'Requête Quick Connect autorisée.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Le code Quick Connect est invalide ou expiré.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect n\'est pas pris en charge sur ce serveur.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Échec de l\'autorisation du code Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect est désactivé sur ce serveur.';

  @override
  String get quickConnectForbidden =>
      'Votre compte ne peut pas autoriser cette requête Quick Connect.';

  @override
  String get quickConnectNotFound =>
      'Code Quick Connect introuvable. Essayez un nouveau code.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Échec de Quick Connect : $message';
  }

  @override
  String get quickConnectEnterCode => 'Saisir le code';

  @override
  String get quickConnectAuthorize => 'Autoriser';

  @override
  String remoteCommandFailed(String error) {
    return 'Échec de la commande : $error';
  }

  @override
  String get remoteControlTitle => 'Télécommande';

  @override
  String get remoteFailedToLoadSessions => 'Échec du chargement des sessions';

  @override
  String get remoteNoSessions => 'Aucune session contrôlable';

  @override
  String get remoteStartPlayback => 'Démarrer la lecture sur un autre appareil';

  @override
  String get unknownUser => 'Inconnu';

  @override
  String get unknownItem => 'Inconnu';

  @override
  String get remoteNothingPlaying =>
      'Rien n\'est en cours de lecture sur cette session';

  @override
  String get castingStarted =>
      'La diffusion a commencé sur l\'appareil sélectionné';

  @override
  String castingFailed(String error) {
    return 'Échec du démarrage de la diffusion : $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Aucun appareil de lecture à distance disponible.';

  @override
  String get noRemoteDevicesIos =>
      'Aucun appareil de lecture à distance disponible.\n\nSur iOS, les cibles AirPlay peuvent être indisponibles dans le simulateur.';

  @override
  String get trackActionPlayNext => 'Lire ensuite';

  @override
  String get trackActionAddToQueue => 'Ajouter à la file d\'attente';

  @override
  String get trackActionAddToPlaylist => 'Ajouter à la playlist';

  @override
  String get trackActionCancelDownload => 'Annuler le téléchargement';

  @override
  String get trackActionDeleteFromPlaylist => 'Supprimer de la playlist';

  @override
  String get trackActionMoveUp => 'Déplacer vers le haut';

  @override
  String get trackActionMoveDown => 'Déplacer vers le bas';

  @override
  String get trackActionRemoveFromFavorites => 'Retirer des favoris';

  @override
  String get trackActionAddToFavorites => 'Ajouter aux favoris';

  @override
  String get trackActionGoToAlbum => 'Aller à l\'album';

  @override
  String get trackActionGoToArtist => 'Aller à l\'artiste';

  @override
  String trackActionDownloading(String name) {
    return 'Téléchargement de $name…';
  }

  @override
  String get trackActionDeletedFile => 'Fichier téléchargé supprimé';

  @override
  String get trackActionDeleteFileFailed =>
      'Impossible de supprimer le fichier téléchargé';

  @override
  String get shuffleBy => 'Mélanger par';

  @override
  String get shuffleSelectLibrary => 'Sélectionner une bibliothèque';

  @override
  String get shuffleSelectGenre => 'Sélectionner un genre';

  @override
  String get shuffleLibrary => 'Bibliothèque';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get shuffleNoLibraries => 'Aucune bibliothèque compatible disponible.';

  @override
  String get shuffleNoGenres => 'Aucun genre trouvé pour ce mode aléatoire.';

  @override
  String get posterDisplayTitle => 'Affichage';

  @override
  String get posterImageType => 'Type d\'image';

  @override
  String get imageTypePoster => 'Affiche';

  @override
  String get imageTypeThumbnail => 'Miniature';

  @override
  String get imageTypeBanner => 'Bannière';

  @override
  String get playlistAddFailed => 'Échec de l\'ajout à la playlist';

  @override
  String get playlistCreateFailed => 'Échec de la création de la playlist';

  @override
  String get playlistNew => 'Nouvelle playlist';

  @override
  String get playlistCreate => 'Créer';

  @override
  String get playlistCreateNew => 'Créer une nouvelle playlist';

  @override
  String get playlistNoneFound => 'Aucune playlist trouvée';

  @override
  String get addToPlaylist => 'Ajouter à la playlist';

  @override
  String get lyricsNotAvailable => 'Paroles non disponibles';

  @override
  String get upNext => 'À suivre';

  @override
  String get playNext => 'Lire ensuite';

  @override
  String get stillWatchingContent =>
      'La lecture a été mise en pause. Regardez-vous toujours ?';

  @override
  String get stillWatchingStop => 'Arrêter';

  @override
  String get stillWatchingContinue => 'Continuer';

  @override
  String skipSegment(String segment) {
    return 'Ignorer $segment';
  }

  @override
  String get liveTv => 'TV en direct';

  @override
  String get continueWatchingAndNextUp => 'Continuer de regarder & À suivre';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Téléchargement de $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Téléchargement de $fileName';
  }

  @override
  String get nextEpisode => 'Épisode suivant';

  @override
  String get moreFromThisSeason => 'Plus de cette saison';

  @override
  String get playerTooltipPlaybackSpeed => 'Vitesse de lecture';

  @override
  String get playerTooltipCastControls => 'Commandes Cast';

  @override
  String get playerTooltipPlaybackQuality => 'Débit';

  @override
  String get playerTooltipEnterFullscreen => 'Passer en plein écran';

  @override
  String get playerTooltipExitFullscreen => 'Quitter le plein écran';

  @override
  String get playerTooltipFloatOnTop => 'Flottez au dessus';

  @override
  String get playerTooltipExitFloatOnTop => 'Désactiver le flottement en haut';

  @override
  String get playerTooltipLockLandscape => 'Paysage de verrouillage';

  @override
  String get playerTooltipUnlockOrientation => 'Autoriser la rotation';

  @override
  String get playerTooltipPrevious => 'Précédent';

  @override
  String get playerTooltipSeekBack => 'Reculer';

  @override
  String get playerTooltipSeekForward => 'Avancer';

  @override
  String get contextMenuMarkWatched => 'Marquer comme vu';

  @override
  String get contextMenuMarkUnwatched => 'Marquer comme non vu';

  @override
  String get contextMenuAddToFavorites => 'Ajouter aux favoris';

  @override
  String get contextMenuRemoveFromFavorites => 'Retirer des favoris';

  @override
  String get contextMenuGoToSeries => 'Aller à la série';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Masquer de « Continuer de regarder »';

  @override
  String get contextMenuHideFromNextUp => 'Masquer de « À suivre »';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Ajouter à une collection';

  @override
  String get settingsAdministrationSubtitle =>
      'Accéder au panneau d\'administration du serveur';

  @override
  String get settingsAccountSecurity => 'Compte et sécurité';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Authentification, code PIN et contrôle parental';

  @override
  String get settingsPersonalization => 'Personnalisation';

  @override
  String get settingsPersonalizationSubtitle =>
      'Thème, navigation, rangées d\'accueil et visibilité des bibliothèques';

  @override
  String get settingsDynamicContent => 'Contenu dynamique';

  @override
  String get settingsDynamicContentSubtitle =>
      'Barre média et superpositions visuelles';

  @override
  String get settingsPlaybackSyncplay => 'Lecture & SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Paramètres audio/vidéo, sous-titres, téléchargements et commandes SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Synchronisation des paramètres, Découvrir, notes et plus encore';

  @override
  String get settingsAboutSubtitle =>
      'Version de l\'application, informations légales et crédits';

  @override
  String get settingsAuthenticationSection => 'AUTHENTIFICATION';

  @override
  String get settingsSortServersBy => 'Trier les serveurs par';

  @override
  String get settingsLastUsed => 'Dernière utilisation';

  @override
  String get settingsAlphabetical => 'Alphabétique';

  @override
  String get settingsConnectionSection => 'CONNEXION';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Autoriser les certificats auto-signés';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Faire confiance aux serveurs utilisant des certificats TLS auto-signés ou émis par une autorité privée. N\'activez cette option que pour les serveurs que vous contrôlez. Elle désactive la validation des certificats pour toutes les connexions.';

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
  String get settingsPrivacyAndSafetySection => 'CONFIDENTIALITÉ ET SÉCURITÉ';

  @override
  String get settingsBlockedRatings => 'Notes bloquées';

  @override
  String get settingsGeneralStyle => 'Style général';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Couleurs d\'accentuation, vignettes et indicateurs de visionnage';

  @override
  String get settingsDetailsScreen => 'Écran de détails';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Style, flou d\'arrière-plan et comportement des onglets';

  @override
  String get settingsHomePage => 'Page d\'accueil';

  @override
  String get settingsHomePageSubtitle =>
      'Sections, types d\'images, superpositions et aperçus multimédias';

  @override
  String get settingsLibrariesSubtitle =>
      'Visibilité des bibliothèques, vue des dossiers et gestion multi-serveur';

  @override
  String get settingsTwentyFourHourClock => 'Horloge 24 heures';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Utilisez le format d\'heure sur 24 heures partout où l\'horloge est affichée';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Afficher le bouton de lecture aléatoire dans la barre de navigation';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Afficher le bouton des genres dans la barre de navigation';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Afficher le bouton Favoris dans la barre de navigation';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Afficher le bouton des bibliothèques dans la barre de navigation';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Afficher le bouton Découvrir dans la barre de navigation';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Toujours afficher les libellés dans la barre de navigation supérieure';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Affichez ou masquez chaque bibliothèque sur la page d\'accueil. Redémarrez Moon TV pour appliquer les modifications.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Barre multimédia et aperçus locaux';

  @override
  String get settingsVisualOverlays => 'Superpositions visuelles';

  @override
  String get settingsSeasonalSurprise => 'Surprise saisonnière';

  @override
  String get settingsMetadataAndRatings => 'Métadonnées et notes';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase alimente les intégrations côté serveur, notamment des sources de notation supplémentaires, des requêtes Découvrir et des préférences synchronisées.';

  @override
  String get settingsOfflineDownloads => 'Téléchargements hors ligne';

  @override
  String get useNativeEmulator => 'Émulation native';

  @override
  String get useNativeEmulatorSubtitle =>
      'Jouer avec des cores natifs au lieu du lecteur web EmulatorJS';

  @override
  String get emulatorCores => 'Cores d\'émulateur';

  @override
  String get emulatorCoresSubtitle =>
      'Télécharger des systèmes pour jouer nativement';

  @override
  String get emulatorCoresDescription =>
      'Choisir les systèmes à installer. Les cores sont fournis par le projet libretro et permettent d\'exécuter les jeux nativement plutôt que dans une vue navigateur.';

  @override
  String get emulatorCoreDownloading => 'Téléchargement…';

  @override
  String get emulatorCoreUnavailable => 'Non disponible sur cet appareil';

  @override
  String get emulatorCoreDownloadFailed =>
      'Impossible de télécharger le core. Vérifiez votre connexion et réessayez.';

  @override
  String emulatorCoreResetSettings(String system) {
    return 'Réinitialiser les réglages $system aux valeurs par défaut';
  }

  @override
  String get emulatorCoreSettingsReset =>
      'Réglages réinitialisés aux valeurs par défaut.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Impossible de réinitialiser les réglages. Vérifiez votre connexion et réessayez.';

  @override
  String get downloadedGames => 'Jeux téléchargés';

  @override
  String get downloadedGamesSubtitle =>
      'Libérer l\'espace utilisé par les fichiers de jeux';

  @override
  String get downloadedGamesDescription =>
      'Les jeux sont copiés sur cet appareil avant d\'être lancés. Supprimez ceux que vous avez terminés pour libérer de l\'espace. Les sauvegardes sont conservées sur le serveur et ne sont pas supprimées.';

  @override
  String get downloadedGamesEmpty =>
      'Aucun jeu n\'a encore été téléchargé sur cet appareil.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count jeux, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Tout supprimer';

  @override
  String removeDownloadedGameConfirm(String title) {
    return 'Supprimer $title de cet appareil ? Le jeu sera de nouveau téléchargé lors de votre prochaine partie.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'Supprimer tous les jeux téléchargés de cet appareil ? Ils seront de nouveau téléchargés lors de votre prochaine partie.';

  @override
  String get settingsHigh => 'Haut';

  @override
  String get settingsLow => 'Faible';

  @override
  String get settingsCustomPath => 'Chemin personnalisé';

  @override
  String get settingsEnterDownloadFolderPath =>
      'Entrez le chemin du dossier de téléchargement';

  @override
  String get settingsConcurrentDownloads => 'Téléchargements simultanés';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Nombre maximum d\'éléments à télécharger en même temps.';

  @override
  String get settingsAppInfo => 'INFORMATIONS SUR L\'APPLICATION';

  @override
  String get settingsJoinDiscord => 'Rejoignez Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Discutez avec la communauté';

  @override
  String get settingsJoinTheDiscord => 'Rejoignez le Discord';

  @override
  String get settingsSupportMoonfin => 'Soutenir Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Offrez un café au développeur';

  @override
  String get settingsLegal => 'LÉGAL';

  @override
  String get settingsLicenses => 'Licences';

  @override
  String get settingsOpenSourceLicenseNotices => 'Avis de licence open source';

  @override
  String get settingsPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Comment Moon TV gère vos données';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Vérifier les mises à jour';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'Recherchez la dernière version de Moon TV';

  @override
  String get settingsPoweredByFlutter => 'Propulsé par Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# mentions de licence',
      one: '# mention de licence',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'Filtre de type de contenu aléatoire';

  @override
  String get settingsVideoPlaybackPreferences => 'Préférences de lecture vidéo';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Moteur vidéo de base et paramètres de qualité de streaming';

  @override
  String get settingsAudioPreferences => 'Préférences audio';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Pistes audio, options de traitement et de relais';

  @override
  String get settingsAutomationAndQueue => 'Automatisation et file d\'attente';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Lecture et séquençage automatisés';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Qualité du téléchargement, limites de stockage et taille de la file d\'attente';

  @override
  String get settingsSyncplaySubtitle =>
      'Logique de synchronisation pour les sessions de groupe';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Fonctionnalités de lecteur spécialisées. À utiliser avec prudence, car certaines options peuvent entraîner des problèmes de lecture';

  @override
  String get settingsSkipIntrosAndOutros =>
      'Ignorer les intros et les outros ?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return 'Segments $segment';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Compte à rebours des segments';

  @override
  String get settingsProgressBar => 'Barre de progression';

  @override
  String get settingsTimer => 'Minuteur';

  @override
  String get settingsBoth => 'Les deux';

  @override
  String get settingsNone => 'Aucun';

  @override
  String get settingsSkipButtonAutoHide =>
      'Masquer automatiquement le bouton Passer';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Masque automatiquement le bouton « Passer l\'intro » ou « Passer le générique » après quelques secondes.';

  @override
  String get settingsPromptUser => 'Inviter l\'utilisateur';

  @override
  String get settingsSkip => 'Sauter';

  @override
  String get settingsDoNothing => 'Ne rien faire';

  @override
  String get settingsMaxBitrateDescription =>
      'Limitez le débit binaire du streaming. Le contenu au-dessus de ce seuil sera converti pour s\'adapter.';

  @override
  String get settingsMaxResolutionDescription =>
      'Limitez la résolution maximale que le lecteur demandera. Le contenu de plus haute résolution sera converti à cette résolution.';

  @override
  String get settingsPlayerZoomDescription =>
      'Comment la vidéo doit être mise à l\'échelle pour s\'adapter à l\'écran.';

  @override
  String get settingsPlaybackEngineAndroidTv =>
      'Moteur de lecture (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Choisissez le moteur de lecture par défaut sur les appareils Android TV. Les modifications s\'appliquent à la prochaine session de lecture.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (recommandé)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (ancien)';

  @override
  String get settingsDolbyVisionFallback => 'Solution de repli Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Comportement des titres Dolby Vision sur les appareils sans décodage Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Demander à chaque fois';

  @override
  String get settingsPreferHdr10Fallback => 'Préférer le repli HDR10';

  @override
  String get settingsPreferServerTranscode => 'Préférer une version compatible';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profile 7 Lecture directe';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Contrôle si les flux de couche d\'amélioration du profil Dolby Vision 7 doivent être lus directement.';

  @override
  String get settingsAutoAftkrtEnabled => 'Auto';

  @override
  String get settingsEnabledOnThisDevice => 'Activé';

  @override
  String get settingsDisabledPreferTranscode => 'Désactivé';

  @override
  String get settingsResumeRewindDescription =>
      'Nombre de secondes à revenir en arrière à la reprise de la lecture (depuis « Continuer à regarder » ou la fiche d\'un média).';

  @override
  String get settingsUnpauseRewindDescription =>
      'Nombre de secondes à revenir en arrière après une pause.';

  @override
  String get settingsSkipBackLengthDescription =>
      'Nombre de secondes à revenir en arrière à chaque appui sur le bouton.';

  @override
  String get settingsOneSecond => '1 seconde';

  @override
  String get settingsThreeSeconds => '3 secondes';

  @override
  String get settingsFortyFiveSeconds => '45 secondes';

  @override
  String get settingsSixtySeconds => '60 secondes';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Nombre de secondes à avancer à chaque appui sur le bouton.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 vers décodeur externe';

  @override
  String get settingsCinemaMode => 'Mode cinéma';

  @override
  String get settingsCinemaModeSubtitle =>
      'Lire des bandes-annonces/prerolls avant un long métrage principal';

  @override
  String get settingsCinemaModeEpisodes => 'Mode cinéma pour les épisodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Diffuser aussi les bandes-annonces avant les épisodes de série';

  @override
  String get settingsNextUpDisplayDescription =>
      'Étendu affiche la notification détaillée, avec le visuel et la description de l\'épisode. Minimal affiche une notification compacte avec compte à rebours. Désactivé masque entièrement la notification.';

  @override
  String get settingsShort => 'Court';

  @override
  String get settingsLong => 'Long';

  @override
  String get settingsVeryLong => 'Très longtemps';

  @override
  String get settingsVideoStartDelay => 'Délai de démarrage de la vidéo';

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
  String get settingsLiveTvDirect => 'Télévision en direct en direct';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Activer la lecture directe pour la télévision en direct';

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
  String get settingsOpenGroups => 'Groupes ouverts';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Créer, rejoindre ou gérer des groupes SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay activé';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Activer les fonctionnalités de visionnage en groupe';

  @override
  String get settingsSyncplayButton => 'Bouton SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Afficher le bouton SyncPlay sur la barre de navigation';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Correction avancée';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Activer une logique de synchronisation fine';

  @override
  String get settingsSyncplaySyncCorrection => 'Correction de synchronisation';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Ajuster automatiquement la lecture pour rester synchronisé';

  @override
  String get settingsSyncplaySpeedToSync => 'Vitesse de synchronisation';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Utiliser le réglage de la vitesse de lecture pour synchroniser';

  @override
  String get settingsSyncplaySkipToSync => 'Saut pour synchroniser';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Utiliser le saut dans la lecture pour synchroniser';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Délai de vitesse minimum';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Délai de vitesse maximale';

  @override
  String get settingsSyncplaySpeedDuration => 'Durée de la vitesse';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Délai de saut minimum';

  @override
  String get settingsSyncplayExtraOffset => 'Décalage supplémentaire SyncPlay';

  @override
  String get onNow => 'En cours maintenant';

  @override
  String get collections => 'Collections';

  @override
  String get lastPlayed => 'Dernière lecture';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return '$libraryName, ajouts récents';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName, sorties récentes';
  }

  @override
  String get autoplayNextEpisode => 'Lecture automatique de l\'épisode suivant';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Lisez automatiquement l\'épisode suivant lorsqu\'il est disponible.';

  @override
  String get skipSilenceTitle => 'Passer le silence';

  @override
  String get skipSilenceSubtitle =>
      'Ignorez automatiquement les segments audio silencieux lorsqu\'ils sont pris en charge par le flux.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Autoriser les effets audio externes';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Autorisez les applications d\'égalisation et d\'effets (par exemple Wavelet) à se connecter aux sessions de lecture Media3.';

  @override
  String get disableTunnelingTitle => 'Désactiver le tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Forcer la lecture sans tunnel. Utile sur les appareils avec des discontinuités audio/vidéo tunnel.';

  @override
  String get enableTunnelingTitle => 'Activer le tunnel vidéo';

  @override
  String get enableTunnelingSubtitle =>
      'Avancé. Achemine l’audio et la vidéo via un passage matériel couplé. Désactivé par défaut, car cela peut provoquer des coupures audio/vidéo sur certains appareils.';

  @override
  String get mapDolbyVisionP7Title =>
      'Toujours lire le profil Dolby Vision 7 en HDR10';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Ignore la conversion vers le profil 8 et convertit les flux Dolby Vision profil 7 en HEVC compatible HDR10. À utiliser si les flux convertis s\'affichent mal.';

  @override
  String get subtitlesUseEmbeddedStyles =>
      'Utiliser des styles de sous-titres intégrés';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Appliquer les couleurs, polices et positionnement intégrés à la piste de sous-titres. Désactiver pour utiliser plutôt vos préférences de style.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Utiliser les tailles de police des sous-titres intégrés';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Appliquer les indications de taille de police intégrées à la piste de sous-titres. Désactiver pour utiliser la taille définie dans vos préférences de style.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Afficher les détails du média';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Afficher les détails de l\'élément sélectionné en haut des pages de la bibliothèque.';

  @override
  String get hideBackdropsInLibraries =>
      'Masquer les arrière-plans pendant la navigation ?';

  @override
  String get useDetailedSubHeadings => 'Informations détaillées sous le titre';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Afficher des informations supplémentaire sous le titre, sur les pages de la bibliothèque.';

  @override
  String get savedThemesDeleteDialogTitle => 'Supprimer le thème enregistré ?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Supprimer \"$themeName\" du cache de cet appareil ?';
  }

  @override
  String get themeStore => 'Boutique de thèmes';

  @override
  String get themeStoreSubtitle =>
      'Parcourir et enregistrer les thèmes de la communauté';

  @override
  String get themeStoreDescription =>
      'Enregistrez un thème pour le retrouver parmi vos thèmes enregistrés.';

  @override
  String get themeStoreEmpty => 'Aucun thème n\'est disponible pour le moment.';

  @override
  String get themeStoreLoadFailed =>
      'Impossible de charger la boutique de thèmes. Vérifiez votre connexion et réessayez.';

  @override
  String get themeStoreSave => 'Enregistrer';

  @override
  String get themeStoreSaveAndApply => 'Enregistrer et appliquer';

  @override
  String get themeStoreSaved => 'Enregistré';

  @override
  String get themeStoreInvalidMessage => 'Le thème n\'a pas pu être chargé.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '$themeName sauvegardé.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" supprimé de cet appareil.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Impossible de supprimer \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Thèmes enregistrés';

  @override
  String get savedThemesDescription =>
      'Ce sont des thèmes téléchargés depuis le serveur actuel. La suppression retire uniquement cette copie locale.';

  @override
  String get savedThemesEmpty =>
      'Aucun thème enregistré n\'a été trouvé pour ce serveur.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Actuellement actif';
  }

  @override
  String get savedThemesDeleteTooltip => 'Supprimer le thème enregistré';

  @override
  String get savedThemesManageSubtitle =>
      'Gérer les thèmes téléchargés sur cet appareil';

  @override
  String get themeEditor => 'Éditeur de thème';

  @override
  String get themeEditorSubtitle =>
      'Ouvrez l\'éditeur de thème Moonfin dans votre navigateur';

  @override
  String get homeScreen => 'Écran d\'accueil';

  @override
  String get bottomBar => 'Barre inférieure';

  @override
  String get homeRowsStyleClassic => 'Classique';

  @override
  String get homeRowsStyleModern => 'Moderne';

  @override
  String get homeRowsSection => 'Rangées d\'accueil';

  @override
  String get homeRowDisplay => 'Affichage des rangées d\'accueil';

  @override
  String get homeRowSections => 'Sections des rangées d\'accueil';

  @override
  String get homeRowToggles => 'Activation des rangées d\'accueil';

  @override
  String get homeRowTogglesSubtitle =>
      'Activer ou désactiver les catégories de rangées d\'accueil basées sur la bibliothèque';

  @override
  String get homeRowTogglesDescription =>
      'Activer les options suivantes pour afficher les rangées dans les sections de l\'accueil.';

  @override
  String get rowsType => 'Type de rangée';

  @override
  String get rowsTypeDescription =>
      'Classique conserve la disposition classique en portrait. Moderne passe du portrait à la vignette au survol.';

  @override
  String get sortOrder => 'Ordre de tri';

  @override
  String get ascending => 'Croissant';

  @override
  String get descending => 'Décroissant';

  @override
  String get displayFavoritesRows => 'Afficher les rangées de favoris';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Afficher les films, séries et autres rangées préférées dans les sections d\'accueil.';

  @override
  String get favoritesRowSorting => 'Tri des rangées de favoris';

  @override
  String get favoritesRowSortingDescription =>
      'Triez les rangées de favoris par date d\'ajout, date de sortie, par ordre alphabétique, etc.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Trie les rangées de favoris par ordre croissant ou décroissant.';

  @override
  String get displayCollectionsRows => 'Afficher les rangées de collections';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Afficher les rangées de collections dans les sections d\'accueil.';

  @override
  String get collectionsRowSorting => 'Tri des rangées de collections';

  @override
  String get collectionsRowSortingDescription =>
      'Triez les rangées de collections par date d\'ajout, date de sortie, par ordre alphabétique, etc.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Trie les rangées de collections par ordre croissant ou décroissant.';

  @override
  String get collectionsRowShowEpisodes =>
      'Afficher les épisodes individuellement';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Affiche chaque épisode séparément plutôt que la série entière.';

  @override
  String get displayGenresRows => 'Afficher les rangées de genres';

  @override
  String get displayGenresRowsSubtitle =>
      'Afficher les rangées de genres dans les sections d\'accueil.';

  @override
  String get genresRowSorting => 'Tri des rangées par genre';

  @override
  String get genresRowSortingDescription =>
      'Triez les rangées de genres par date d\'ajout, date de sortie, par ordre alphabétique, etc.';

  @override
  String get genresRowSortOrderDescription =>
      'Trie les rangées de genres par ordre croissant ou décroissant.';

  @override
  String get genresRowItems => 'Éléments de rangée de genres';

  @override
  String get genresRowItemsDescription =>
      'Afficher des films, des séries ou les deux dans les rangées de genres.';

  @override
  String get displayStudiosRows => 'Afficher la rangée des studios';

  @override
  String get displayStudiosRowsSubtitle =>
      'Afficher la rangée des studios dans les sections d\'accueil.';

  @override
  String get studiosRowSorting => 'Tri de la rangée des studios';

  @override
  String get studiosRowSortingDescription =>
      'Trie la rangée des studios par nom, ajout récent, et plus encore.';

  @override
  String get studiosRowSortOrderDescription =>
      'Choisir l\'ordre de tri croissant ou décroissant.';

  @override
  String get selectStudiosToInclude => 'Sélectionner les studios à inclure';

  @override
  String get selectStudiosToIncludeDescription =>
      'Choisir les studios à afficher dans la rangée d\'accueil.';

  @override
  String get selectAllStudios => 'Tout sélectionner';

  @override
  String get deselectAllStudios => 'Tout désélectionner';

  @override
  String get tvStudiosFilter => 'Studios TV';

  @override
  String get movieStudiosFilter => 'Studios de cinéma';

  @override
  String get selectedStudiosFilter => 'Studios sélectionnés';

  @override
  String get unselectedStudiosFilter => 'Studios non sélectionnés';

  @override
  String get filtersHeader => 'Filtres';

  @override
  String get showHeader => 'Afficher';

  @override
  String get displayPlaylistsRows => 'Afficher les rangées de playlists';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Afficher les rangées de playlists dans les sections de l\'accueil.';

  @override
  String get playlistsRowSorting => 'Tri des rangées de playlists';

  @override
  String get playlistsRowSortingDescription =>
      'Triez les rangées de playlists par date d\'ajout, date de sortie, ordre alphabétique, et plus encore.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Trie les rangées de playlists par ordre croissant ou décroissant.';

  @override
  String get playlistsRowShowEpisodes =>
      'Afficher les épisodes individuellement';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Affiche chaque épisode séparément plutôt que la série entière.';

  @override
  String get displayAudioRows => 'Afficher les rangées audio';

  @override
  String get displayAudioRowsSubtitle =>
      'Afficher les rangées audio dans les sections de l\'accueil.';

  @override
  String get audioRowsSorting => 'Tri des rangées audio';

  @override
  String get audioRowsSortingDescription =>
      'Triez les rangées audio par date d\'ajout, date de sortie, par ordre alphabétique, etc.';

  @override
  String get audioRowsSortOrderDescription =>
      'Trie les rangées audio par ordre croissant ou décroissant.';

  @override
  String get audioPlaylists => 'Playlists audio';

  @override
  String get appearance => 'Apparence';

  @override
  String get layout => 'Mise en page';

  @override
  String get theme => 'Thème';

  @override
  String get keyboard => 'Clavier';

  @override
  String get navButtons => 'Boutons';

  @override
  String get rendering => 'Rendu';

  @override
  String get mpvConfiguration => 'Configuration mpv';

  @override
  String get cardSize => 'Taille des visuels des rangées d\'accueil';

  @override
  String get externalPlayerApp => 'Application de lecteur externe';

  @override
  String get externalPlayerAppDescription =>
      'Définir un lecteur externe pour activer l\'option de lecture par appui long';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Afficher le sélecteur d\'application lorsque la lecture démarre.';

  @override
  String get loadingInstalledPlayers => 'Chargement des lecteurs installés…';

  @override
  String get connection => 'Connexion';

  @override
  String get audioTranscodeTarget => 'Cible de transcodage audio';

  @override
  String get passthrough => 'Passage';

  @override
  String get supportedOnThisDevice => 'Pris en charge sur cet appareil';

  @override
  String get notSupportedOnThisDevice => 'Non pris en charge sur cet appareil';

  @override
  String get mediaPlayerBehavior => 'Comportement du lecteur';

  @override
  String get playbackEnhancements => 'Améliorations de la lecture';

  @override
  String get alwaysOn => 'Toujours allumé.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      '« Prochain épisode » au lieu du générique';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Afficher la notification du prochain épisode au lieu du bouton « Ignorer le générique ».';

  @override
  String get playerRouting => 'Routage du lecteur';

  @override
  String get preferSoftwareDecoders => 'Préférer les décodeurs logiciels';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Utilisez FFmpeg (audio) et libgav1 (AV1) avant les décodeurs matériels. Désactivez-le si le passage audio HDMI est interrompu.';

  @override
  String get useExternalPlayer => 'Toujours utiliser un lecteur externe';

  @override
  String get useExternalPlayerSubtitle =>
      'Ouvrez la lecture vidéo dans votre application externe sélectionnée sur Android TV.';

  @override
  String get automaticQueuing => 'File d\'attente automatique';

  @override
  String get preferSdhSubtitles => 'Préférer les sous-titres SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Donnez la priorité aux pistes de sous-titres SDH/CC lors de la sélection automatique.';

  @override
  String get webDiagnostics => 'Diagnostic Web';

  @override
  String get webDiagnosticsTitle => 'Moon TV Diagnostic Web';

  @override
  String get webDiagnosticsIntro =>
      'Utilisez cette page pour diagnostiquer les problèmes de connectivité du navigateur (CORS, contenu mixte et paramètres de découverte).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Échec de contenu mixte détecté';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Échec CORS/Preflight détecté';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV a détecté une page HTTPS essayant d\'appeler une URL de serveur HTTP. Les navigateurs bloquent cette demande avant qu\'elle n\'atteigne votre serveur.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV a détecté un échec de requête au niveau du navigateur, généralement provoqué par l\'absence d\'en-têtes CORS ou de contrôle en amont sur le serveur multimédia.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL cible : $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Détail : $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Contexte d\'exécution actuel';

  @override
  String get webDiagnosticsOrigin => 'Origine';

  @override
  String get webDiagnosticsScheme => 'Schème';

  @override
  String get webDiagnosticsPluginMode => 'Mode plugin';

  @override
  String get webDiagnosticsWebRtcScan => 'Analyse WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL du serveur forcé';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL du serveur par défaut';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL du proxy de découverte';

  @override
  String get notConfigured => 'non configuré';

  @override
  String get webDiagnosticsMixedContent => 'Contenu mixte';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Cette page est chargée via HTTPS, mais une ou plusieurs URL configurées sont HTTP. Les navigateurs empêchent les pages HTTPS d\'appeler les API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Correctif : servez votre serveur multimédia ou point de terminaison proxy via HTTPS, ou chargez Moon TV via HTTP sur les réseaux locaux de confiance uniquement.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Aucune configuration de contenu mixte évidente détectée à partir des paramètres d\'exécution actuels.';

  @override
  String get webDiagnosticsCorsChecklist => 'Liste de contrôle CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Autorisez l\'origine du navigateur dans Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Incluez l\'autorisation, X-Emby-Authorization et X-Emby-Token dans Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Exposez Content-Range et Accept-Ranges pour le comportement de diffusion en continu et de recherche.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• Retourner 204 aux demandes de contrôle en amont OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Exemple d\'extrait d\'en-tête (style nginx)';

  @override
  String get note => 'Note';

  @override
  String get webDiagnosticsNonWebNote =>
      'Cette route de diagnostic est destinée aux builds Web. Si vous voyez cela sur une autre plateforme, ces vérifications peuvent ne pas s\'appliquer.';

  @override
  String get backToServerSelect => 'Retour au serveur Sélectionner';

  @override
  String get signOutAllUsers => 'Déconnecter tous les utilisateurs';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'L\'autorisation du microphone est définitivement refusée. Activez-le dans les paramètres système.';

  @override
  String get voiceSearchPermissionRequired =>
      'L\'autorisation du microphone est requise pour la recherche vocale.';

  @override
  String get voiceSearchNoMatch =>
      'Je n\'ai pas compris ça. Essayer à nouveau.';

  @override
  String get voiceSearchNoSpeechDetected => 'Aucune parole détectée.';

  @override
  String get voiceSearchMicrophoneError => 'Erreur de microphone.';

  @override
  String get voiceSearchNeedsInternet =>
      'La recherche vocale nécessite Internet.';

  @override
  String get voiceSearchServiceBusy =>
      'Le service vocal est occupé. Essayer à nouveau.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'L\'autorisation du microphone est définitivement refusée.';

  @override
  String get microphonePermissionDenied =>
      'L\'autorisation du microphone est refusée.';

  @override
  String get speechRecognitionUnavailable =>
      'La reconnaissance vocale n\'est pas disponible sur cet appareil.';

  @override
  String get openIosRoutePicker => 'Ouvrir le sélecteur d\'itinéraire iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay le sélecteur d\'itinéraire n\'est pas disponible sur cet appareil.';

  @override
  String get videos => 'Vidéos';

  @override
  String get trailers => 'Bandes-annonces';

  @override
  String get programs => 'Programmes';

  @override
  String get songs => 'Chansons';

  @override
  String get photoAlbums => 'Albums photos';

  @override
  String get photos => 'Photos';

  @override
  String get people => 'Personnes';

  @override
  String get recentlyReleasedEpisodes => 'Épisodes récemment sortis';

  @override
  String get watchAgain => 'Regarder à nouveau';

  @override
  String get guestAppearances => 'Apparitions d\'invités';

  @override
  String get appearancesSeerr => 'Apparitions';

  @override
  String get crewContributionsSeerr => 'Contributions techniques';

  @override
  String get watchWithGroup => 'Regarder en groupe';

  @override
  String get errors => 'Erreurs';

  @override
  String get warnings => 'Avertissements';

  @override
  String get disk => 'Disque';

  @override
  String get openInBrowser => 'Ouvrir dans le navigateur';

  @override
  String get embeddedBrowserNotAvailable =>
      'Le navigateur intégré n\'est pas disponible sur cette plateforme.';

  @override
  String get adminRestartServerConfirmation =>
      'Êtes-vous sûr de vouloir redémarrer le serveur ?';

  @override
  String get adminShutdownServerConfirmation =>
      'Êtes-vous sûr de vouloir arrêter le serveur ? Vous devrez le redémarrer manuellement.';

  @override
  String get internal => 'Interne';

  @override
  String get idle => 'Inactif';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Aucun utilisateur trouvé';

  @override
  String get adminNoUsersMatchSearch =>
      'Aucun utilisateur ne correspond à votre recherche';

  @override
  String get adminNoDevicesFound => 'Aucun appareil trouvé';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Aucun appareil ne correspond aux filtres actuels';

  @override
  String get passwordSet => 'Mot de passe défini';

  @override
  String get noPasswordConfigured => 'Aucun mot de passe configuré';

  @override
  String get remoteAccess => 'Accès à distance';

  @override
  String get localOnly => 'Local uniquement';

  @override
  String get adminMediaAnalyticsLoadFailed =>
      'Échec du chargement de l\'analyse des médias';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Analyses combinées dans toutes les médiathèques.';

  @override
  String get analyticsTopArtists => 'Meilleurs artistes';

  @override
  String get analyticsTopAuthors => 'Meilleurs auteurs';

  @override
  String get analyticsTopContributors => 'Meilleurs contributeurs';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bibliothèques',
      one: '1 Bibliothèque',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Aucun total de médias indexés n\'est encore disponible pour cette sélection.';

  @override
  String get analyticsLibraryDetails => 'Détails de la bibliothèque';

  @override
  String get analyticsLibraryBreakdown => 'Répartition de la bibliothèque';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Aucune bibliothèque n\'est disponible.';

  @override
  String get adminServerAdministrationTitle => 'Administration du serveur';

  @override
  String get adminServerPathData => 'Données';

  @override
  String get adminServerPathImageCache => 'Cache d\'images';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Journaux';

  @override
  String get adminServerPathMetadata => 'Métadonnées';

  @override
  String get adminServerPathTranscode => 'Transcoder';

  @override
  String get adminServerPathWeb => 'Internet';

  @override
  String get adminNoServerPathsReturned =>
      'Aucun chemin de serveur renvoyé par ce serveur.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% utilisé';
  }

  @override
  String get userActivity => 'Activité de l\'utilisateur';

  @override
  String get systemEvents => 'Événements système';

  @override
  String get needsAttention => 'A besoin d\'attention';

  @override
  String get adminDrawerSectionServer => 'Serveur';

  @override
  String get adminDrawerSectionPlayback => 'Lecture';

  @override
  String get adminDrawerSectionDevices => 'Appareils';

  @override
  String get adminDrawerSectionAdvanced => 'Avancé';

  @override
  String get adminDrawerSectionPlugins => 'Plugins';

  @override
  String get adminDrawerSectionLiveTv => 'Télévision en direct';

  @override
  String get homeVideos => 'Vidéos Accueil';

  @override
  String get mixedContent => 'Contenu mixte';

  @override
  String get homeVideosAndPhotos => 'Accueil Vidéos et photos';

  @override
  String get mixedMoviesAndShows => 'Films et émissions mixtes';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Député de Rockchip';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Aucun enregistrement trouvé';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Aucune page d\'image trouvée dans l\'archive .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Échec du moteur de rendu intégré ($code) : $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Échec du moteur de rendu EPUB ($code) : $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Fichier local manquant pour le lecteur : $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status lors de l\'ouverture des données du livre à partir de $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Aucun point de terminaison de livre lisible disponible';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Format d\'archive de bande dessinée non pris en charge : .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Le plugin d\'extraction CBR n\'est pas disponible sur cette plateforme.';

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
      'Échec de l\'extraction de l\'archive .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'L\'extraction CB7 n\'est pas disponible sur cette plateforme.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Le plugin d\'extraction CB7 n\'est pas disponible sur cette plateforme.';

  @override
  String get closeGenrePanel => 'Fermer le panneau des genres';

  @override
  String get loadingShuffle => 'Chargement de la lecture aléatoire…';

  @override
  String get libraryShuffleLabel => 'BIBLIOTHÈQUE ALÉATOIRE';

  @override
  String get randomShuffleLabel => 'TRI ALÉATOIRE';

  @override
  String get genresShuffleLabel => 'GENRES ALÉATOIRE';

  @override
  String get autoHdrSwitching => 'Commutation HDR automatique';

  @override
  String get autoHdrSwitchingDescription =>
      'Activez automatiquement le HDR pour la lecture vidéo HDR et restaurez le mode d\'affichage à la sortie.';

  @override
  String get whenFullscreen => 'En plein écran';

  @override
  String get changeArtwork => 'Changer le visuel';

  @override
  String get missing => 'Manquant';

  @override
  String get transcodingLimits => 'Limites de transcodage';

  @override
  String get clearAllArtworkButton => 'Effacer tous les visuels ?';

  @override
  String get clearAllArtworkWarning =>
      'Êtes-vous sûr de vouloir supprimer tous les visuels téléchargés ?';

  @override
  String get confirmClear => 'Confirmer la suppression';

  @override
  String confirmClearMessage(String itemType) {
    return 'Êtes-vous sûr de vouloir effacer ce $itemType ?';
  }

  @override
  String get uploadButton => 'Envoyer ?';

  @override
  String get resolutionLabel => 'Résolution : ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Afficher uniquement les visuels dans la langue de l\'interface';

  @override
  String get confirmClearAll => 'Confirmer la suppression';

  @override
  String get imageUploadSuccess => 'Image envoyée avec succès !';

  @override
  String imageUploadFailed(String error) {
    return 'Échec de l\'envoi de l\'image : $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Impossible de définir l\'image : $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Impossible de supprimer l\'image : $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Impossible d\'effacer tous les visuels : $error';
  }

  @override
  String get yes => 'Oui';

  @override
  String get posterCategory => 'Affiche';

  @override
  String get backdropsCategory => 'Vignettes';

  @override
  String get bannerCategory => 'Bannière';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Miniature';

  @override
  String get artCategory => 'Visuel';

  @override
  String get discArtCategory => 'Visuel du disque';

  @override
  String get screenshotCategory => 'Capture d\'écran';

  @override
  String get boxCoverCategory => 'Jaquette';

  @override
  String get boxRearCoverCategory => 'Jaquette arrière';

  @override
  String get menuArtCategory => 'Visuel du menu';

  @override
  String get confirmItemPoster => 'affiche';

  @override
  String get confirmItemBackdrop => 'vignette';

  @override
  String get confirmItemBanner => 'bannière';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'miniature';

  @override
  String get confirmItemArt => 'visuel';

  @override
  String get confirmItemDiscArt => 'visuel du disque';

  @override
  String get confirmItemScreenshot => 'capture d\'écran';

  @override
  String get confirmItemBoxCover => 'jaquette';

  @override
  String get confirmItemBoxRearCover => 'jaquette arrière';

  @override
  String get confirmItemMenuArt => 'visuel du menu';

  @override
  String get resolutionAll => 'Toutes';

  @override
  String get resolutionHigh => 'Élevée (1080p+)';

  @override
  String get resolutionMedium => 'Moyenne (720p)';

  @override
  String get resolutionLow => 'Basse (<720p)';

  @override
  String get sources => 'Sources';

  @override
  String get audiobookChapters => 'Chapitres';

  @override
  String get audiobookBookmarks => 'Marque-pages';

  @override
  String get audiobookNotes => 'Notes';

  @override
  String get audiobookQueue => 'File d\'attente';

  @override
  String get audiobookTimeline => 'Chronologie';

  @override
  String get audiobookTimelineEmpty => 'La chronologie est vide';

  @override
  String get audiobookFocusedTimeline => 'Chronologie ciblée';

  @override
  String get audiobookExportBookmarks => 'Exporter les marque-pages';

  @override
  String get audiobookExportNotes => 'Exporter les notes';

  @override
  String get audiobookExportAll => 'Toute exporter';

  @override
  String audiobookExportSuccess(String path) {
    return 'Exporter vers $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Export échoué : $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Paroles';

  @override
  String get audiobookAddBookmark => 'Ajouter un marque-page';

  @override
  String get audiobookAddNote => 'Ajouter une note';

  @override
  String get audiobookEditNote => 'Modifier une note';

  @override
  String get audiobookNoteHint => 'Écrire une note pour ce passage';

  @override
  String get audiobookSleepTimer => 'Minuteur de veille';

  @override
  String get audiobookSleepOff => 'Désactivé';

  @override
  String get audiobookSleepEndOfChapter => 'Fin du chapitre';

  @override
  String get audiobookSleepCustom => 'Personalisé';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining restant';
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
  String get audiobookPlaybackSpeed => 'Vitesse de lecture';

  @override
  String get audiobookRemainingTime => 'Restant';

  @override
  String get audiobookElapsedTime => 'Écoulé';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Reculer de ${seconds}s';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Avancer de ${seconds}s';
  }

  @override
  String get audiobookPreviousChapter => 'Chapitre précédent';

  @override
  String get audiobookNextChapter => 'Chapitre suivant';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Chapitre $current sur $total';
  }

  @override
  String get audiobookNoChapters => 'Pas de chapitre';

  @override
  String get audiobookNoBookmarks => 'Pas encore de marque-pages';

  @override
  String get audiobookNoNotes => 'Pas encore de notes';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Marque-page ajoutée à $position';
  }

  @override
  String get audiobookSpeedReset => 'Réinitialiser a 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Enregistrer';

  @override
  String get audiobookCancel => 'Annuler';

  @override
  String get audiobookDelete => 'Supprimer';

  @override
  String get subtitlePreferences => 'Préférences de sous-titres';

  @override
  String get subtitlePreferencesDescription =>
      'Modifier les modes de sous-titres, les langues par défaut, l\'apparence et les options de rendu.';

  @override
  String get subtitleRendering => 'Rendu des sous-titres';

  @override
  String get displayOptions => 'Options d\'affichage';

  @override
  String get releaseDateAscending => 'Date de sortie (croissant)';

  @override
  String get releaseDateDescending => 'Date de sortie (décroissant)';

  @override
  String get groupContributions => 'Regrouper les contributions';

  @override
  String get groupMultipleRoles => 'Regrouper les rôles d\'une même personne';

  @override
  String get libraryWriteAccessWarningTitle =>
      'Avertissement d\'accès en écriture à la bibliothèque';

  @override
  String get libraryWriteAccessHowToFix => 'Comment résoudre ce problème :';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Accordez les permissions d\'écriture à l\'utilisateur du service Jellyfin (par exemple, jellyfin ou le PUID/PGID Docker) sur les dossiers de votre bibliothèque multimédia, côté serveur.\n\n2. Ou, dans le tableau de bord Jellyfin → Bibliothèques, modifiez cette bibliothèque et désactivez « Enregistrer les illustrations dans les dossiers multimédias » pour stocker les visuels dans la base de données interne de Jellyfin.';

  @override
  String get dismiss => 'Ignorer';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Votre bibliothèque $libraryName est configurée pour enregistrer les visuels directement dans les dossiers multimédias (l\'option « Enregistrer les illustrations dans les dossiers multimédias » est activée). Cependant, Jellyfin a testé l\'accès en écriture et n\'a pas la permission d\'écrire dans ce répertoire :\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Il semble que Jellyfin n\'ait pas réussi à mettre à jour le visuel. Votre bibliothèque est configurée pour enregistrer les visuels directement dans les dossiers multimédias (l\'option « Enregistrer les illustrations dans les dossiers multimédias » est activée). Cette erreur survient généralement lorsque le serveur Jellyfin n\'a pas la permission d\'écrire dans vos répertoires multimédias.';

  @override
  String get externalLists => 'Listes externes';

  @override
  String get replay => 'Rejouer';

  @override
  String get fileInformation => 'Informations du fichier';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Taille : $size  •  Format : $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Afficher les ($count) pistes audios';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Afficher les ($count) pistes de sous-titre';
  }

  @override
  String get checkingDirectPlay => 'Vérification de la lecture directe…';

  @override
  String get directPlayCapabilityLabel => 'Possibilité de lecture directe : ';

  @override
  String get forced => 'Forcé';

  @override
  String get transcodeContainerNotSupported =>
      'Le format du conteneur n\'est pas supporté par le lecteur.';

  @override
  String get transcodeVideoCodecNotSupported =>
      'Le codec vidéo n\'est pas supporté.';

  @override
  String get transcodeAudioCodecNotSupported =>
      'Le codec audio n\'est pas supporté.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Le format de sous-titre n\'est pas supporté (burn-in requis).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Le profil audio n\'est pas supporté.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Le profil vidéo n\'est pas supporté.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Le niveau vidéo n\'est pas supporté.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Cette résolution n\'est pas supportée par cet appareil.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'La profondeur de bits vidéo n\'est pas supportée.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'La fréquence vidéo n\'est pas supporté.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Le débit du fichier dépasse la limite de streaming du lecteur.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Le débit vidéo dépasse la limite de streaming.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Le débit audio dépasse la limite de streaming.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Ce nombre de canaux audio n\'est pas supporté.';

  @override
  String get sortAlphabetical => 'Alphabétique';

  @override
  String get sortReleaseAscending => 'Ordre de sortie (Ascendant)';

  @override
  String get sortReleaseDescending => 'Ordre de sortie (Descendant)';

  @override
  String get sortCustomDragDrop => 'Personnalisé (Drag-and-Drop)';

  @override
  String get playlistSortOptions => 'Options de tri de la playlist';

  @override
  String get resetSort => 'Réinitialiser le tri';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Revoir S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Revoir la playlist';

  @override
  String get noSubtitlesFound => 'Aucun sous-titre trouvé.';

  @override
  String get adminControls => 'Contrôles d\'administration';

  @override
  String get impellerRendering => 'Moteur de rendu (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller est le moteur de rendu GPU moderne de Flutter : animations plus fluides et moins de saccades. Sur certains boîtiers TV et GPU anciens, il peut provoquer des artefacts ou une image noire ; désactivez-le si vous constatez ces problèmes. Automatique choisit le meilleur réglage pour votre appareil. Redémarrez Moon TV pour appliquer.';

  @override
  String get impellerAuto => 'Automatique';

  @override
  String get impellerOn => 'Activé';

  @override
  String get impellerOff => 'Désactivé';

  @override
  String get impellerRestartTitle => 'Redémarrage requis';

  @override
  String get impellerRestartMessage =>
      'Moon TV doit redémarrer pour changer de moteur de rendu. Fermez l\'application maintenant, puis rouvrez-la pour appliquer le changement.';

  @override
  String get impellerCloseNow => 'Fermer l\'application immédiatement';

  @override
  String get adminRefreshLibrary => 'Actualiser la bibliothèque';

  @override
  String get adminRefreshAllLibraries => 'Actualiser toutes les bibliothèques';

  @override
  String get adminRepoSortDateOldest =>
      'Date d\'ajout (les plus anciens d\'abord)';

  @override
  String get adminRepoSortDateNewest =>
      'Date d\'ajout (les plus récents d\'abord)';

  @override
  String get adminRepoSortNameAsc => 'Alphabétique (A à Z)';

  @override
  String get adminRepoSortNameDesc => 'Alphabétique (Z à A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Chargement des statistiques du serveur... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'Identique à la source';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 des films';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 des séries TV';

  @override
  String get imdbMostPopularMovies => 'IMDb Films les plus populaires';

  @override
  String get imdbMostPopularTvShows => 'IMDb Séries TV les plus populaires';

  @override
  String get imdbLowestRatedMovies => 'IMDb Films les moins bien notés';

  @override
  String get imdbTopEnglishMovies => 'IMDb Meilleurs films anglophones';

  @override
  String get addToWatchlist => 'Ajouter à votre liste';

  @override
  String get removeFromWatchlist => 'Retirer de votre liste';

  @override
  String get watchlistUpdateFailed => 'Impossible de mettre à jour votre liste';

  @override
  String get adminSearchParameters => 'Paramètres de recherche';

  @override
  String get adminCurrentMetadata => 'Métadonnées actuelles';

  @override
  String get adminLabelYear => 'Année';

  @override
  String get adminLabelImdbId => 'ID IMDb';

  @override
  String get adminLabelTmdbMovieId => 'ID du film TheMovieDb';

  @override
  String get adminLabelTmdbBoxSetId => 'ID du coffret TheMovieDb';

  @override
  String get adminLabelTvdbBoxSetId => 'ID du coffret TheTVDB';

  @override
  String get adminLabelTvdbId => 'ID numérique TheTVDB';

  @override
  String get adminLabelTvdbSlug => 'ID slug TheTVDB';

  @override
  String get adminReplaceImages => 'Remplacer les images existantes';

  @override
  String get adminBackToSearch => 'Retour aux critères de recherche';

  @override
  String get grouping => 'Regroupement';

  @override
  String get groupByType => 'Regrouper par type';

  @override
  String get playlistTypes => 'Types de playlists';

  @override
  String get playlistTypeVideo => 'Vidéo';

  @override
  String get playlistTypeAudio => 'Audio (musique)';

  @override
  String get playlistTypeAudiobook => 'Livre audio';

  @override
  String get playlistTypeBook => 'Livre';

  @override
  String get playlistTypePhoto => 'Photo';

  @override
  String get playlistTypeMixed => 'Mixte';

  @override
  String get videoPlaylistsSection => 'Playlists vidéo';

  @override
  String get audioPlaylistsSection => 'Playlists audio';

  @override
  String get audiobookPlaylistsSection => 'Playlists de livres audio';

  @override
  String get bookPlaylistsSection => 'Playlists de livres';

  @override
  String get photoPlaylistsSection => 'Playlists photo';

  @override
  String get mixedPlaylistsSection => 'Playlists mixtes';

  @override
  String get playbackTimeDisplay => 'Temps sur la barre de progression';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Choisir les indications de temps affichées autour de la barre de progression.';

  @override
  String get playbackTimeTotal => 'Durée totale';

  @override
  String get playbackTimeRemaining => 'Temps restant';

  @override
  String get playbackTimeEndsAt => 'Fin à';

  @override
  String get playbackTimeElapsed => 'Temps écoulé';

  @override
  String get playbackTimeVideoSection => 'Lecteur vidéo';

  @override
  String get playbackTimeMusicSection => 'Lecteur de musique';

  @override
  String get playbackTimeSlotDescription =>
      'Choisir ce qui s\'affiche ici, ou ne rien afficher.';

  @override
  String get playbackTimeAboveBarLeft => 'Au-dessus, à gauche';

  @override
  String get playbackTimeAboveBarCenter => 'Au-dessus, au centre';

  @override
  String get playbackTimeAboveBarRight => 'Au-dessus, à droite';

  @override
  String get playbackTimeBelowBarLeft => 'En dessous, à gauche';

  @override
  String get playbackTimeBelowBarCenter => 'En dessous, au centre';

  @override
  String get playbackTimeBelowBarRight => 'En dessous, à droite';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Choisir ce qui s\'affiche à droite de la barre de progression musicale.';

  @override
  String get groupByTitle => 'Regrouper par';

  @override
  String get groupByDecade => 'Décennie (année)';

  @override
  String get groupByParentalRating => 'Classification parentale';

  @override
  String get groupByStudio => 'Studio';

  @override
  String get showAlphabeticalFilters => 'Afficher l\'alphabet';

  @override
  String get personalRatingStyle => 'Style de notation';

  @override
  String get personalRatingThumbs => 'J\'aime / Je n\'aime pas';

  @override
  String get personalRatingStars => '5 étoiles';

  @override
  String get personalRatingNumeric => 'Note sur 10';

  @override
  String get rate => 'Noter';

  @override
  String get like => 'J\'aime';

  @override
  String get dislike => 'Je n\'aime pas';

  @override
  String get personalRatingClear => 'Effacer la note';

  @override
  String get personalRatingRated => 'Noté';

  @override
  String get personalRatingMine => 'Ma note';

  @override
  String get personalRatingSaveFailed => 'Impossible d\'enregistrer la note';

  @override
  String get increase => 'Augmenter';

  @override
  String get decrease => 'Diminuer';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'En cours';

  @override
  String get filterUnreleased => 'Non sorti';

  @override
  String get filterTrailers => 'Bandes-annonces';

  @override
  String get filterExtras => 'Bonus';

  @override
  String get filterThemeSongs => 'Thèmes musicaux';

  @override
  String get filterThemeVideos => 'Vidéos de thème';

  @override
  String get source => 'Source';

  @override
  String get years => 'Années';

  @override
  String get audioLanguage => 'Langue audio';

  @override
  String get subtitleLanguage => 'Langue des sous-titres';

  @override
  String get clearFilters => 'Effacer les filtres';

  @override
  String get seerrShortcutsRow => 'Parcourir';

  @override
  String get seerrReleased => 'Sorti';

  @override
  String get seerrMinRating => 'Note minimale';

  @override
  String get seerrMinVotes => 'Nombre de votes minimum';

  @override
  String get seerrOriginalLanguage => 'Langue originale';

  @override
  String get seerrRuntime => 'Durée';

  @override
  String get subtitleHdrSeparate => 'Style HDR distinct';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'Le blanc est bien plus lumineux en HDR qu\'en SDR : un style de sous-titres plus sombre évite l\'éblouissement';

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
  String get scrollSensitivity => 'Sensibilité du défilement';

  @override
  String get scrollSensitivitySubtitle =>
      'Distance parcourue par un cran de molette';

  @override
  String get mediaDetailsAndSpoilers => 'Détails et spoilers';

  @override
  String get openTrailersExternally =>
      'Ouvrir les bandes-annonces dans une app externe';

  @override
  String get openTrailersExternallySubtitle =>
      'Les bandes-annonces s\'ouvrent dans l\'app YouTube ou le navigateur au lieu du lecteur intégré';

  @override
  String get hideDetailsMediaDescription =>
      'Masquer la description sur la page de détails';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Masque le texte descriptif du film ou de l\'épisode.';

  @override
  String get detailUseSeriesThumbnails =>
      'Utiliser les miniatures de la série sur la page de détails';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Remplace toutes les miniatures de la page de détails Classique par celle de la série';

  @override
  String get hideHomeMediaDescription =>
      'Masquer la description sur l\'écran d\'accueil';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Masque le texte descriptif du film ou de l\'épisode.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'Continuer à regarder et prochain épisode';

  @override
  String get setupSkip => 'Ignorer la configuration';

  @override
  String get setupNavbarQuestion => 'Où placer la navigation ?';

  @override
  String get setupMediaBarQuestion =>
      'Quelle apparence pour le haut de votre écran d\'accueil ?';

  @override
  String get setupHomeRowsQuestion => 'Quelle apparence pour vos rangées ?';

  @override
  String get setupDetailQuestion =>
      'Quelle apparence pour la fiche d\'un film ou d\'une série ?';

  @override
  String get setupTourQuestion =>
      'C\'est prêt. Voici ce que vous pouvez encore découvrir.';

  @override
  String get setupStyleClassic => 'Classique';

  @override
  String get setupStyleModern => 'Moderne';

  @override
  String get setupRowsClassicHint =>
      'Compact. Plus de rangées visibles à l\'écran.';

  @override
  String get setupRowsModernHint =>
      'Cartes plus grandes, avec les titres en dessous.';

  @override
  String get setupDetailClassicHint =>
      'Tout est centré, sur une seule colonne.';

  @override
  String get setupDetailModernHint =>
      'Cinématique, avec des onglets pour la distribution et les bonus.';

  @override
  String get setupPickALook => 'Choisissez une apparence';

  @override
  String get setupTourMoreHeader =>
      'D\'autres options vous attendent dans les réglages';

  @override
  String get setupTourBulletRequests => 'Demandes de films et de séries';

  @override
  String get setupTourBulletSyncPlay => 'Sessions de visionnage SyncPlay';

  @override
  String get setupTourBulletThemes => 'Thèmes personnalisés';

  @override
  String get setupTourBulletDownloads => 'Téléchargements hors ligne';

  @override
  String get setupTourBulletMore => 'Et bien plus encore';

  @override
  String get runSetupAgain => 'Relancer la configuration';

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
