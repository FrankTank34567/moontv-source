// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'Hesap Ayarları';

  @override
  String get interfaceLanguage => 'Arayüz Dili';

  @override
  String get systemLanguageDefault => 'Sistem Varsayılanı';

  @override
  String get signIn => 'Giriş yap';

  @override
  String get empty => 'Boş';

  @override
  String connectingToServer(String serverName) {
    return '$serverName sunucusuna bağlanılıyor';
  }

  @override
  String get quickConnect => 'Hızlı Bağlantı';

  @override
  String get password => 'Şifre';

  @override
  String get username => 'Kullanıcı Adı';

  @override
  String get email => 'E-posta';

  @override
  String get quickConnectInstruction =>
      'Bu kodu sunucunuzun web kontrol paneline girin:';

  @override
  String get waitingForAuthorization => 'Yetkilendirme bekleniyor…';

  @override
  String get back => 'Geri';

  @override
  String get serverUnavailable => 'Sunucu kullanılamıyor';

  @override
  String get loginFailed => 'Giriş başarısız';

  @override
  String quickConnectUnavailable(String detail) {
    return 'Hızlı Bağlantı Kullanılamıyor: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'Hızlı Bağlantı kullanılamıyor ($status): $detail';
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
  String get whosWatching => 'Kim izliyor?';

  @override
  String get addUser => 'Kullanıcı Ekle';

  @override
  String get selectServer => 'Sunucu Seçin';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV sürümü $version';
  }

  @override
  String get savedServers => 'Kayıtlı Sunucular';

  @override
  String get discoveredServers => 'Keşfedilen Sunucular';

  @override
  String get noneFound => 'Sunucu bulunamadı';

  @override
  String get unableToConnectToServer => 'Sunucuya bağlanılamıyor';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Sunucu Ekle';

  @override
  String get embyConnect => 'Emby Bağlantısı';

  @override
  String get removeServer => 'Sunucuyu Kaldır';

  @override
  String removeServerConfirmation(String serverName) {
    return '\"$serverName\" sunucularınızdan kaldırılsın mı?';
  }

  @override
  String get cancel => 'İptal';

  @override
  String get remove => 'Kaldır';

  @override
  String get connectToServer => 'Sunucuya Bağlan';

  @override
  String get serverAddress => 'Sunucu Adresi';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Bağlan';

  @override
  String get secureStorageUnavailable => 'Güvenli Depolama Kullanılamıyor';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV sistem anahtarlığınıza erişemedi. Giriş işlemine devam edilebilir, ancak anahtarlık kilidi açılana kadar güvenli jeton depolama özelliği kullanılamayabilir.';

  @override
  String get ok => 'Tamam';

  @override
  String get settingsAppearanceTheme => 'Uygulama Teması';

  @override
  String get detailScreenStyle => 'Detay Ekranı Stili';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasik, orijinal ortalanmış Moon TV düzenidir. Modern ise duyarlı sinematik bir düzendir.';

  @override
  String get detailScreenStyleMoonfin => 'Klasik';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get expandedTabs => 'Genişletilmiş Sekmeler';

  @override
  String get expandedTabsSubtitle =>
      'Sekmeler arasında gezinirken sekme içeriğini otomatik olarak göster. Her sekmeyi manuel olarak açıp kapatmak için bu seçeneği kapatın.';

  @override
  String get showTechnicalDetails => 'Teknik Detaylar Gösterilsin Mi?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Başlık özetinde kodek, çözünürlük ve akış bilgilerini göster';

  @override
  String get recommendationSystem => 'Öneri Sistemi';

  @override
  String get recommendationSystemSubtitle =>
      'Moon TV Önerileri yerel kütüphane algoritmasını veya çevrimiçi TMDb Benzerlik Metriklerini kullanın. Not: Çevrimiçi öneriler için Keşfet\'in kurulmuş olması gerekir.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Önerileri';

  @override
  String get recommendationSystemTmdb => 'TMDb Benzerliği';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Ebeveyn Reyting Sınırı Uygulansın mı?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Moon TV Önerileri\'ni hedef medyanın ebeveyn yaş sınırına göre kısıtla';

  @override
  String get interfaceStyle => 'Arayüz Tarzı';

  @override
  String get interfaceStyleSubtitle =>
      'Cihazınızla otomatik olarak eşleşir. Belirli bir görünümü zorlamak için Apple veya Material seçeneğini belirleyin.';

  @override
  String get interfaceStyleAutomatic => 'Otomatik';

  @override
  String get interfaceStyleApple => 'Apple';

  @override
  String get interfaceStyleMaterial => 'Material';

  @override
  String get interfaceLayout => 'Arayüz Düzeni';

  @override
  String get interfaceLayoutSubtitle =>
      'Bu cihaz için algılanan düzen yanlış okunduğunda geçersiz kılın. Değişikliklerin etkili olması için Moon TV\'i yeniden başlatın.';

  @override
  String get interfaceLayoutAutomatic => 'Otomatik';

  @override
  String get interfaceLayoutTv => 'Televizyon';

  @override
  String get interfaceLayoutDesktop => 'Masaüstü';

  @override
  String get interfaceLayoutPhone => 'Telefon';

  @override
  String get glassQuality => 'Cam Efekti Kalitesi';

  @override
  String get oledMode => 'OLED Modu';

  @override
  String get oledModeSubtitle =>
      'Siyahları derinleştirin ve görselleri zenginleştirin. OLED ekranlarda en iyisi.';

  @override
  String get oledModeSubtle => 'Hafif';

  @override
  String get oledModeVivid => 'Canlı';

  @override
  String get glassQualitySubtitle =>
      'Bu cihaz için en iyi cam efektini otomatik seçer. Tam, gerçek bulanıklaştırma efektini zorlar; Azaltılmış ise GPU (grafik işlemci) gücünden tasarruf sağlayan hafif bir cam efekti kullanır.';

  @override
  String get glassQualityAuto => 'Otomatik';

  @override
  String get glassQualityFull => 'Tam';

  @override
  String get glassQualityReduced => 'Azaltılmış';

  @override
  String get performanceMode => 'Performans';

  @override
  String get performanceModeSubtitle =>
      'Otomatik bu cihazı ölçer ve hafızası yetersiz olanları kısıtlar; bu sayede bellekte daha az görsel tutar ve fragmanları sabit resim olarak bırakır. Bir sonraki başlatmada tamamen geçerli olur.';

  @override
  String get performanceModeAuto => 'Otomatik';

  @override
  String get performanceModeStandard => 'Standart';

  @override
  String get performanceModeReduced => 'Azaltılmış';

  @override
  String get trailerPreviewHeldBack =>
      'Bu cihaz için Performans \"Azaltılmış\" olarak ayarlandığından kapalı';

  @override
  String get settingsAppearanceThemeSubtitle =>
      'Tamamen özel bir tema uygulayın ve Apple veya Material esintili kullanıcı arayüzleri arasında geçiş yapın.';

  @override
  String get customThemeTitle => 'Özel Tema';

  @override
  String get customThemeSubtitle =>
      'Özel temalar, Moon TV genelindeki görsel ögeleri değiştirir. Tarzınıza uygun seçeneklerden birini belirleyin.';

  @override
  String get keyboardPreferSystemIme => 'Sistem klavyesini tercih et';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Metin girişi için varsayılan olarak cihazınızın giriş yöntemini kullanın';

  @override
  String get controller => 'Kontrolcü';

  @override
  String get gamepadNavigation => 'Kontrolcü Gezinmesi';

  @override
  String get gamepadNavigationDescription =>
      'Bağlı bir oyun kolunun odaklanmayı değiştirmesine ve öğeleri seçmesine izin ver';

  @override
  String get themeMoonfin => 'Klasik';

  @override
  String get themeMoonfinSubtitle => 'Orijinal sade varsayılan.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Macenta parıltılı, camgöbeği metinli ve daha güçlü krom kontrastlı Synthwave stili';

  @override
  String get themeGlass => 'Cam';

  @override
  String get themeGlassSubtitle =>
      'Akan gradyan arka plan, buzlu yüzeyler ve Apple mavisi vurgulu sıvı-cam tasarımı';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Bloklu renk paleti, kalın kenarlıkları, sert düşen gölgeleri ve piksel yazı tipiyle retro piksel sanatı stili';

  @override
  String get embyConnectSignInSubtitle =>
      'Emby Bağlantısı hesabınızla oturum açın';

  @override
  String get emailOrUsername => 'E-posta veya Kullanıcı Adı';

  @override
  String get selectAServer => 'Bir Sunucu Seçin';

  @override
  String get tryAgain => 'Tekrar deneyin';

  @override
  String get noLinkedServers => 'Bu Emby Bağlantısı hesabına bağlı sunucu yok';

  @override
  String get invalidEmbyConnectCredentials =>
      'Geçersiz Emby Bağlantısı kimlik bilgileri';

  @override
  String get invalidEmbyConnectLogin =>
      'Geçersiz Emby Bağlantısı kullanıcı adı veya şifresi';

  @override
  String get embyConnectExchangeNotSupported =>
      'Sunucu Emby Bağlantısı değişimini desteklemiyor';

  @override
  String get embyConnectNetworkError =>
      'Emby Bağlantısı veya seçilen sunucu ile iletişim kurulurken ağ hatası oluştu';

  @override
  String get loadingLinkedServers => 'Bağlantılı sunucular yükleniyor…';

  @override
  String get connectingToServerEllipsis => 'Sunucuya bağlanılıyor…';

  @override
  String get noReachableAddress => 'Ulaşılabilir adres belirtilmedi';

  @override
  String get invalidServerExchangeResponse =>
      'Sunucu takas uç noktasından geçersiz yanıt alındı';

  @override
  String unableToConnectTo(String target) {
    return '$target bağlantısı kurulamadı';
  }

  @override
  String get exitApp => 'Moon TV\'den çıkılsın mı?';

  @override
  String get exitAppConfirmation => 'Çıkmak istediğinizden emin misiniz?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Çıkış';

  @override
  String get gameMenu => 'Menü';

  @override
  String get gamePaused => 'Duraklatıldı';

  @override
  String get gameSaveState => 'Durumu Kaydet';

  @override
  String get games => 'Oyunlar';

  @override
  String get gameLoadState => 'Durumu Yükle';

  @override
  String get gameFastForward => 'İleri Sar';

  @override
  String get gameEmulatorSettings => 'Emülatör ayarları';

  @override
  String get gameNoCoreOptions =>
      'Bu çekirdeğin ayarlanabilir bir seçeneği yok.';

  @override
  String get gameHoldToOpenMenu => 'Menüyü açmak için basılı tutun';

  @override
  String get gamePlaybackUnsupported =>
      'Bu cihazda henüz oyun oynatma desteklenmiyor.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Ana sayfa satırları yüklenemedi';

  @override
  String get noHomeRowsHint =>
      'Sayfayı yenilemeyi veya aktif ana sayfa bölümlerini azaltmayı deneyin.';

  @override
  String get retryHomeRows => 'Ana sayfa satırlarını yeniden dene';

  @override
  String get guide => 'Rehber';

  @override
  String get recordings => 'Kayıtlar';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Takvim';

  @override
  String get noItemsFound => 'Hiçbir öğe bulunamadı';

  @override
  String get home => 'Ana sayfa';

  @override
  String get browseAll => 'Tümüne Göz Atın';

  @override
  String get genres => 'Türler';

  @override
  String get collectionPlaceholder => 'Koleksiyon öğeleri burada görünecek';

  @override
  String get browseByLetter => 'Harfe Göre Gözat';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Alfabetik göz atma burada görünecek';

  @override
  String get suggestions => 'Öneriler';

  @override
  String get suggestionsPlaceholder => 'Önerilen öğeler burada görünecek';

  @override
  String get failedToLoadLibraries => 'Kitaplıklar yüklenemedi';

  @override
  String get noLibrariesFound => 'Hiçbir kitaplık bulunamadı';

  @override
  String get library => 'Kütüphane';

  @override
  String get displaySettings => 'Ekran Ayarları';

  @override
  String get allGenres => 'Tüm Türler';

  @override
  String get noGenresFound => 'Tür bulunamadı';

  @override
  String failedToLoadFolderError(String error) {
    return 'Klasör yüklenemedi: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Bu klasör boş';

  @override
  String itemCountLabel(int count) {
    return '$count öğe';
  }

  @override
  String get failedToLoadFavorites => 'Favoriler yüklenemedi';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get noFavoritesYet => 'Henüz favori yok';

  @override
  String get favorites => 'Favoriler';

  @override
  String totalCountItems(int count) {
    return '$count Öğe';
  }

  @override
  String get continuing => 'Devam ediyor';

  @override
  String get ended => 'Sona erdi';

  @override
  String get sortAndFilter => 'Sırala ve Filtrele';

  @override
  String get sortBy => 'Sıralama Ölçütü';

  @override
  String get display => 'Ekran';

  @override
  String get small => 'Küçük';

  @override
  String get medium => 'Orta';

  @override
  String get large => 'Büyük';

  @override
  String get scrollDirection => 'Kaydırma Yönü';

  @override
  String get scrollDirectionVertical => 'Dikey';

  @override
  String get scrollDirectionHorizontal => 'Yatay';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Türler';
  }

  @override
  String get views => 'Görünümler';

  @override
  String get albums => 'Albümler';

  @override
  String get albumArtists => 'Albüm Sanatçıları';

  @override
  String get artists => 'Sanatçılar';

  @override
  String get bookmarks => 'Yer imleri';

  @override
  String get noSavedBookmarks =>
      'Bu başlık için henüz kayıtlı yer işareti yok.';

  @override
  String get openBook => 'Kitabı Aç';

  @override
  String get chapter => 'Bölüm';

  @override
  String get page => 'Sayfa';

  @override
  String get bookmark => 'Yer imi';

  @override
  String get justNow => 'Şu anda';

  @override
  String minutesAgo(int count) {
    return '${count}dk önce';
  }

  @override
  String hoursAgo(int count) {
    return '${count}sa önce';
  }

  @override
  String daysAgo(int count) {
    return '${count}g önce';
  }

  @override
  String get discoverySubjects => 'Keşif Kategorileri';

  @override
  String get pickDiscoverySubjects =>
      'Keşfet bölümünde hangi konu akışlarının gösterileceğini seçin.';

  @override
  String get apply => 'Uygula';

  @override
  String get openLink => 'Bağlantıyı Aç';

  @override
  String get scanWithYourPhone => 'Telefonunuzla tarayın';

  @override
  String get audiobookGenres => 'Sesli Kitap Türleri';

  @override
  String get pickAudiobookGenres =>
      'Sesli Kitap Keşfet\'te hangi türlerin gösterileceğini seçin.';

  @override
  String get discoverAudiobooks => 'Sesli Kitapları Keşfedin';

  @override
  String get librivoxDescription =>
      'LibriVox adresinden popüler kamu alanı başlıkları.';

  @override
  String titlesCount(int count) {
    return '$count başlıklar';
  }

  @override
  String get scrollLeft => 'Sola kaydır';

  @override
  String get scrollRight => 'Sağa kaydır';

  @override
  String get scrollToTop => 'En Başa Kaydır';

  @override
  String get couldNotLoadGenre => 'Bu tür şu anda yüklenemedi.';

  @override
  String get continueReading => 'Okumaya Devam Et';

  @override
  String get savedHighlights => 'Kaydedilen Öne Çıkanlar';

  @override
  String get continueListening => 'Dinlemeye Devam Et';

  @override
  String get listen => 'Dinle';

  @override
  String get resume => 'Devam et';

  @override
  String get failedToLoadLibrary => 'Kitaplık yüklenemedi';

  @override
  String get popularNow => 'Şimdi Popüler';

  @override
  String get savedForLater => 'Sonrası İçin Kaydedildi';

  @override
  String get topListens => 'En Çok Dinlenenler';

  @override
  String get unreadDiscoveries => 'Okunmamış Keşifler';

  @override
  String get pickUpAgain => 'Kaldığın Yerden Devam Et';

  @override
  String get bookHighlightsDescription =>
      'Öne çıkanlar, favoriler veya okuma ilerleme durumu içeren kitaplarınız.';

  @override
  String get handPickedFromLibrary => 'Kütüphanenizden özenle seçilmiştir.';

  @override
  String get handPickedFromListeningQueue =>
      'Dinleme kuyruğunuzdan özenle seçilmiş.';

  @override
  String get booksWithHighlights =>
      'Öne çıkanlar, favoriler veya okuma ilerlemesi içeren kitaplar.';

  @override
  String get jumpBackNarration =>
      'Kaldığınız yeri aramakla uğraşmadan anlatıya hemen geri dönün.';

  @override
  String get unreadBooksReady =>
      'Okunmamış kitaplar bir sonraki sessiz saate hazır.';

  @override
  String get quickAccessFavorites =>
      'Sürekli geri döndüğünüz kitaplara hızlı erişim.';

  @override
  String get searchAudiobooks => 'Sesli kitap ara';

  @override
  String get searchYourLibrary => 'Kütüphanenizde arama yapın';

  @override
  String get pickUpStory => 'Hikayeye kaldığınız yerden devam edin';

  @override
  String get savedPlacesChapters =>
      'Kaydedilen yerleriniz ve tamamlanmamış bölümleriniz';

  @override
  String authorsCount(int count) {
    return '$count yazar';
  }

  @override
  String genresCount(int count) {
    return '$count tür';
  }

  @override
  String percentCompleted(int percent) {
    return '%$percent tamamlandı';
  }

  @override
  String get readyWhenYouAre => 'Sen hazır olduğunda hazırız';

  @override
  String get details => 'Detaylar';

  @override
  String get listeningRoom => 'Dinleme Odası';

  @override
  String get bookmarksAndProgress => 'Yer İmleri ve İlerleme';

  @override
  String titlesArrangedForBrowsing(int count) {
    return 'Okuma odaklı göz atma için düzenlenmiş $count başlık.';
  }

  @override
  String get titles => 'Başlıklar';

  @override
  String get allTitles => 'Tüm Başlıklar';

  @override
  String get authors => 'Yazarlar';

  @override
  String get browseByAuthor => 'Yazara Göre Gözat';

  @override
  String get browseByGenre => 'Türe Göre Göz At';

  @override
  String get discover => 'Keşfet';

  @override
  String get trendingTitlesOpenLibrary =>
      'Open Library\'den konularına göre popüler kitaplar.';

  @override
  String get noBookmarkedItems => 'Henüz favorilere eklenmiş öğe yok';

  @override
  String get nothingMatchesSection =>
      'Henüz bu bölümle eşleşen bir şey yok. Başka bir sekme deneyin veya kitaplık senkronizasyonu bittikten sonra tekrar gelin.';

  @override
  String noLabelFound(String label) {
    return '$label bulunamadı';
  }

  @override
  String get folder => 'Dosya';

  @override
  String get filters => 'Filtreler';

  @override
  String get readingStatus => 'Okuma Durumu';

  @override
  String get playedStatus => 'Oynanma Durumu';

  @override
  String get readStatus => 'Oku';

  @override
  String get watched => 'İzlendi';

  @override
  String get unwatched => 'İzlenmedi';

  @override
  String get seriesStatus => 'Dizi Durumu';

  @override
  String get allLibraries => 'Tüm Kütüphaneler';

  @override
  String get books => 'Kitaplar';

  @override
  String get latestBooks => 'Son Eklenen Kitaplar';

  @override
  String get latestAudiobooks => 'Son Eklenen Sesli Kitaplar';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kitap',
      one: '1 kitap',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Kitap';

  @override
  String get bookFormatAudiobook => 'Sesli Kitap';

  @override
  String bookPercentRead(int percent) {
    return '%$percent okundu';
  }

  @override
  String bookTimeLeft(String time) {
    return '$time kaldı';
  }

  @override
  String get bookHeroRead => 'Oku';

  @override
  String get bookHeroListen => 'Dinle';

  @override
  String get author => 'Yazar';

  @override
  String get unknownAuthor => 'Bilinmeyen Yazar';

  @override
  String get uncategorized => 'Kategorize edilmemiş';

  @override
  String get overview => 'Genel Bakış';

  @override
  String get noLibrivoxDescription =>
      'LibriVox tarafından bu kitap için henüz bir açıklama girilmedi.';

  @override
  String get readers => 'Okuyucular';

  @override
  String get openLinks => 'Bağlantıları Aç';

  @override
  String get librivoxPage => 'LibriVox Sayfası';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'RSS Akışı';

  @override
  String get downloadZip => 'Zip\'i İndir';

  @override
  String sectionCountLabel(int count) {
    return '$count bölüm';
  }

  @override
  String get noOpenLibraryOverview =>
      'Open Library\'de bu kitap için henüz bir özet bulunmuyor.';

  @override
  String get subjects => 'Konular';

  @override
  String get all => 'Tümü';

  @override
  String booksCount(int count) {
    return '$count kitap';
  }

  @override
  String get couldNotLoadSubject => 'Bu konu şu anda yüklenemiyor.';

  @override
  String get audiobookDetails => 'Sesli Kitap Ayrıntıları';

  @override
  String authorsCountTitle(int count) {
    return '$count Yazar';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesli kitap',
      one: '1 sesli kitap',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Parça Listesi';

  @override
  String get itemListPlaceholder => 'Öğe listesi burada görünecek';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Sil';

  @override
  String get save => 'Kaydet';

  @override
  String get moreLikeThis => 'Benzerleri';

  @override
  String get castAndCrew => 'Oyuncular ve Ekip';

  @override
  String get collection => 'Koleksiyon';

  @override
  String get episodes => 'Bölümler';

  @override
  String get seasons => 'Sezonlar';

  @override
  String get chapters => 'Bölümler';

  @override
  String get features => 'Özel Özellikler';

  @override
  String get movies => 'Filmler';

  @override
  String get musicVideos => 'Müzik Videoları';

  @override
  String get series => 'Diziler';

  @override
  String get other => 'Diğer';

  @override
  String get discography => 'Diskografi';

  @override
  String get similarArtists => 'Benzer Sanatçılar';

  @override
  String get tableOfContents => 'İçindekiler';

  @override
  String get tracklist => 'Şarkı listesi';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Biyografi';

  @override
  String get authorDetails => 'Yazar Detayları';

  @override
  String get noOverviewAvailable =>
      'Bu başlık için henüz bir genel bakış mevcut değil.';

  @override
  String get noBiographyAvailable => 'Bu yazara ait biyografi mevcut değil.';

  @override
  String get noBooksFound => 'Bu yazara ait kitap bulunamadı.';

  @override
  String get unableToLoadAuthorDetails =>
      'Yazar ayrıntıları şu anda yüklenemiyor.';

  @override
  String firstPublished(int year) {
    return 'İlk Yayınlanma $year';
  }

  @override
  String published(int year) {
    return 'Yayınlanma yılı: $year';
  }

  @override
  String get publicationDateUnknown => 'Yayınlanma tarihi bilinmiyor';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sezon',
      one: '1 Sezon',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Bitiş saati: $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Ögeler';

  @override
  String get extras => 'Özel Özellikler';

  @override
  String get behindTheScenes => 'Kamera Arkası';

  @override
  String get deletedScenes => 'Silinmiş Sahneler';

  @override
  String get featurettes => 'Özel Özellikler';

  @override
  String get interviews => 'Röportaj';

  @override
  String get scenes => 'Sahneler';

  @override
  String get shorts => 'Kısa Videolar';

  @override
  String timeRemaining(String time) {
    return '$time kaldı';
  }

  @override
  String endsIn(String time) {
    return '$time içinde sona eriyor';
  }

  @override
  String get view => 'Bak';

  @override
  String get resumeReading => 'Okumaya Devam Et';

  @override
  String get read => 'Oku';

  @override
  String resumeFrom(String position) {
    return '$position konumundan devam et';
  }

  @override
  String get startOver => 'Yeniden Başla';

  @override
  String get restart => 'Yeniden başlat';

  @override
  String get readOffline => 'Çevrimdışı Oku';

  @override
  String get playOffline => 'Çevrimdışı Oyna';

  @override
  String get audio => 'Ses';

  @override
  String get subtitles => 'Altyazılar';

  @override
  String get version => 'Sürüm';

  @override
  String get cast => 'Yayınla';

  @override
  String get castMembers => 'Oyuncular';

  @override
  String get trailer => 'Fragman';

  @override
  String get finished => 'Bitti';

  @override
  String get unread => 'Okunmamış';

  @override
  String get favorited => 'Favorilere eklendi';

  @override
  String get favorite => 'Favori';

  @override
  String get playlist => 'Çalma listesi';

  @override
  String get downloaded => 'İndirildi';

  @override
  String get finalizingDownload => 'Tamamlanıyor…';

  @override
  String get queuedDownload => 'Sırada';

  @override
  String get downloadAll => 'Tümünü İndir';

  @override
  String get download => 'İndir';

  @override
  String get deleteDownloaded => 'İndirilenleri Sil';

  @override
  String get goToSeries => 'Diziye Git';

  @override
  String get editMetadata => 'Meta Verileri Düzenle';

  @override
  String get less => 'Daha Az';

  @override
  String get more => 'Daha Fazla';

  @override
  String get deleteItem => 'Öğeyi Sil';

  @override
  String get deletePlaylist => 'Oynatma Listesini Sil';

  @override
  String get deletePlaylistMessage =>
      'Bu oynatma listesi sunucudan silinsin mi?';

  @override
  String get deleteItemMessage => 'Bu öğe sunucudan silinsin mi?';

  @override
  String get failedToDeletePlaylist => 'Oynatma listesi silinemedi';

  @override
  String get failedToDeleteItem => 'Öğe silinemedi';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Silme işlemi şu hata nedeniyle başarısız oldu: $error';
  }

  @override
  String get renamePlaylist => 'Oynatma Listesini Yeniden Adlandır';

  @override
  String get playlistName => 'Oynatma listesi adı';

  @override
  String get deleteDownloadedAlbum => 'İndirilen Albümü Sil';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return '\"$title\" için indirilen parçalar silinsin mi?';
  }

  @override
  String get downloadedTracksDeleted => 'İndirilen parçalar silindi';

  @override
  String get downloadedTracksDeleteFailed =>
      'İndirilen parçaların bazıları silinemedi';

  @override
  String get noTracksLoaded => 'Hiçbir parça yüklenmedi';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Yüklü $itemLabel yok';
  }

  @override
  String downloadingTitle(String title, int count) {
    return '$title indiriliyor ($count öge)…';
  }

  @override
  String deleteConfirmMessage(String name) {
    return '\"$name\" isimli ögeyi sunucudan silmek istediğinize emin misiniz? Bu işlem geri alınamaz.';
  }

  @override
  String get itemDeleted => 'Öğe silindi';

  @override
  String get noPlayableTrailerFound => 'Oynanabilir fragman bulunamadı.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Geçersiz kitap formatı: .$extension';
  }

  @override
  String get audioTrack => 'Ses Parçası';

  @override
  String get subtitleTrack => 'Altyazı Parçası';

  @override
  String get none => 'Hiçbiri';

  @override
  String get downloadSubtitlesLabel => 'Altyazıları indir…';

  @override
  String get searchOpenSubtitlesPlugin =>
      'OpenSubtitles eklentisini kullanarak arama yapın';

  @override
  String get downloadSubtitles => 'Altyazıları İndir';

  @override
  String get searchingSubtitles => 'Altyazı aranıyor…';

  @override
  String get downloadingSubtitle => 'Altyazı indiriliyor…';

  @override
  String get selectedSubtitleInvalid => 'Seçilen altyazı geçersiz.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Altyazı indirildi ve seçildi: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Altyazı indirildi. Jellyfin öğeyi yenilerken görünmesi biraz zaman alabilir.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return '$language dili için çevrimiçi altyazı bulunamadı.';
  }

  @override
  String get selectVersion => 'Sürüm Seç';

  @override
  String versionNumber(int number) {
    return 'Sürüm $number';
  }

  @override
  String get downloadAllQuality => 'Tümünü İndir — Kalite';

  @override
  String get downloadQuality => 'İndirme Kalitesi';

  @override
  String get originalFileNoReencoding => 'Orijinal dosya, yeniden kodlama yok';

  @override
  String get originalFilesNoReencoding =>
      'Orijinal dosyalar, yeniden kodlama yok';

  @override
  String get noEpisodesLoaded => 'Hiçbir bölüm yüklenmedi';

  @override
  String downloadingItem(String name, String quality) {
    return '$name indiriliyor ($quality)…';
  }

  @override
  String get deleteDownloadedFiles => 'İndirilen Dosyaları Sil';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return '$typeLabel için yerel dosyalar silinsin mi?\n\nBu işlem depolama alanında yer açacaktır. Daha sonra tekrar indirebilirsiniz.';
  }

  @override
  String get downloadedFilesDeleted => 'İndirilen dosyalar silindi';

  @override
  String get failedToDeleteFiles => 'Dosyalar silinemedi';

  @override
  String get deleteFiles => 'Dosyaları Sil';

  @override
  String get director => 'YÖNETMEN';

  @override
  String get starring => 'BAŞROLDE';

  @override
  String get directors => 'YÖNETMENLER';

  @override
  String get writer => 'YAZAR';

  @override
  String get writers => 'SENARİSTLER';

  @override
  String get studio => 'STÜDYO';

  @override
  String studioMoreCount(int count) {
    return '+$count daha';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Bölüm';
  }

  @override
  String episodeProgress(int watched, int total) {
    return '$watched / $total';
  }

  @override
  String episodeLabel(int number) {
    return '$number. bölüm';
  }

  @override
  String chapterNumber(int number) {
    return '$number. kısım';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parça',
      one: '1 parça',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bölüm',
      one: '1 bölüm',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Doğum Tarihi: $date';
  }

  @override
  String died(String date) {
    return 'Ölüm Tarihi: $date';
  }

  @override
  String age(int age) {
    return 'Yaş: $age';
  }

  @override
  String get showLess => 'Daha Az Göster';

  @override
  String get readMore => 'Devamını oku';

  @override
  String get shuffle => 'Karıştır';

  @override
  String get shuffleAll => 'Tümünü Karıştır';

  @override
  String get shuffleAllMusic => 'Tüm müzikleri karıştır';

  @override
  String get carSignInPrompt => 'Moon TV\'e telefon üzerinden giriş yap';

  @override
  String get carServerUnreachable => 'Sunucuya erişilemiyor';

  @override
  String downloadsCount(int count) {
    return '$count indirme';
  }

  @override
  String get perfectMatch => 'Mükemmel eşleşme';

  @override
  String get aiTranslated => 'Yapay Zeka Çevirisi';

  @override
  String get machineTranslated => 'Makine Çevirisi';

  @override
  String get hearingImpaired => 'SDH';

  @override
  String framerateFps(String rate) {
    return '$rate fps';
  }

  @override
  String channelsCount(int count) {
    return '$count kanal';
  }

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String remoteSubtitlePermissionError(String action) {
    return 'Çevrimiçi altyazı $action işlemi, bu kullanıcı için Jellyfin altyazı yönetimi izni gerektirir.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Altyazı $action işlemi yapılamadı: bu içerik bulunamadı.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Çevrimiçi altyazı $action işlemi başarısız oldu: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Altyazı $action işlemi şu anda yapılamadı. Birazdan tekrar deneyin.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Çevrimiçi altyazı $action işlemi başarısız oldu.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return '\"$name\" için indirilen tüm bölümler';
  }

  @override
  String get deleteSeasonFiles => 'bu sezondaki indirilen tüm bölümler';

  @override
  String get stillWatching => 'Hala izliyor musun?';

  @override
  String get unableToLoadTrailerStream => 'Fragman akışı yüklenemiyor.';

  @override
  String get trailerTimedOut => 'Fragman yüklenirken zaman aşımına uğradı.';

  @override
  String get playbackFailedForTrailer =>
      'Bu fragman için oynatma başarısız oldu.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Çevrimdışı oynatma sırasında yayın yapılamaz.';

  @override
  String castActionFailed(String label, String error) {
    return '$label işlemi başarısız oldu: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Yansıtma ses düzeyi ayarlanamadı: $error';
  }

  @override
  String castControlsTitle(String label) {
    return '$label Kontroller';
  }

  @override
  String get deviceVolume => 'Cihaz Sesi';

  @override
  String get unavailable => 'Kullanılamıyor';

  @override
  String get syncPosition => 'Senkronizasyon Konumu';

  @override
  String stopCast(String label) {
    return '$label durdur';
  }

  @override
  String get queueIsEmpty => 'Sıra boş';

  @override
  String trackNumber(int number) {
    return 'Parça $number';
  }

  @override
  String get remotePlayback => 'Uzaktan Oynatma';

  @override
  String get castingToGoogleCast => 'Google Cast\'e yansıtılıyor';

  @override
  String get castingViaAirPlay => 'AirPlay ile yansıtılıyor';

  @override
  String get castingViaDlna => 'DLNA ile yansıtılıyor';

  @override
  String secondsCount(int seconds) {
    return '$seconds saniye';
  }

  @override
  String get longPressToUnlock => 'Kilidi açmak için uzun basın';

  @override
  String get off => 'Kapalı';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Otomatik';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Bit Hızı Geçersiz Kılma';

  @override
  String get audioDelay => 'Ses Gecikmesi';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Altyazı Gecikmesi';

  @override
  String get reset => 'Sıfırla';

  @override
  String get playbackInformation => 'Oynatma Bilgileri';

  @override
  String get showMpvStats => 'MPV İstatistiklerini Göster (Shift+I)';

  @override
  String get hideMpvStats => 'MPV İstatistiklerini Gizle (Shift+I)';

  @override
  String get playback => 'Oynatma';

  @override
  String get playMethod => 'Oynatma Yöntemi';

  @override
  String get directPlay => 'Doğrudan Oynatma';

  @override
  String get transcoding => 'Kod dönüştürme';

  @override
  String get transcodeReasons => 'Kod Dönüştürme Nedenleri';

  @override
  String get player => 'Oynatıcı';

  @override
  String get container => 'Kapsayıcı';

  @override
  String get bitrate => 'Bit hızı';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Çözünürlük';

  @override
  String get hdr => 'HDR';

  @override
  String get hdrOutput => 'HDR çıkışı';

  @override
  String hdrOutputActive(String format) {
    return 'Aktif— $format';
  }

  @override
  String get hdrOutputActiveTonemapped =>
      'Aktif — bu ekran için SDR\'a ton eşlemesi yapıldı';

  @override
  String get hdrOutputDisplayNotHdr => 'Devre dışı — ekran HDR modunda değil';

  @override
  String get hdrOutputContentSdr => 'Devre dışı — içerik SDR';

  @override
  String get hdrOutputDisabled => 'Devre dışı — ayarlardan kapatıldı';

  @override
  String get hdrOutputFailed =>
      'Devre dışı — başlatılamadı, standart yol kullanılıyor';

  @override
  String get nativeHdrOutput => 'Yerel HDR çıkışı';

  @override
  String get nativeHdrOutputDescription =>
      'HDR videoyu SDR\'a dönüştürmek yerine ekrana olduğu gibi gönderir. Yalnızca ekran zaten HDR modundayken ve oynatılan içerik HDR olduğunda kullanılır.';

  @override
  String get codec => 'Kodek';

  @override
  String get videoBitrate => 'Video Bit Hızı';

  @override
  String get track => 'Parça';

  @override
  String get channels => 'Kanallar';

  @override
  String get audioBitrate => 'Ses Bit Hızı';

  @override
  String get sampleRate => 'Örnekleme Hızı';

  @override
  String get format => 'Format';

  @override
  String get type => 'Tür';

  @override
  String get external => 'Harici';

  @override
  String get embedded => 'Gömülü';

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
    return '$protocol oturum hatası';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Kitap detayları yüklenemedi: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Uygulama içi EPUB görüntüleme henüz bu platformda desteklenmiyor.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Bu format (.$extension) henüz uygulama içinde görüntülenemiyor.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Gömülü belge oluşturma bu platformda kullanılamıyor.';

  @override
  String get couldNotOpenExternalViewer => 'Harici görüntüleyici açılamadı.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Uygulama içi okuyucu açılamadı: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return '$label konumunda zaten bir yer imi kayıtlı.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Yer imi eklendi: $label';
  }

  @override
  String get noBookmarksYet =>
      'Henüz yer işareti yok.\nKonumunuzu kaydetmek için okurken yer imi simgesine dokunun.';

  @override
  String get noTableOfContentsAvailable => 'İçindekiler tablosu mevcut değil';

  @override
  String pageLabel(int number) {
    return '$number. Sayfa';
  }

  @override
  String get position => 'Konum';

  @override
  String get bookReader => 'Kitap Okuyucu';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '%$percent okundu';
  }

  @override
  String get updating => 'Güncelleniyor…';

  @override
  String get markUnread => 'Okunmadı Olarak İşaretle';

  @override
  String get markAsRead => 'Okundu Olarak İşaretle';

  @override
  String get reloadReader => 'Okuyucuyu Yeniden Yükle';

  @override
  String get noPagesFound => 'Hiçbir sayfa bulunamadı.';

  @override
  String get failedToDecodePageImage => 'Sayfa resmi yüklenemedi.';

  @override
  String resetZoom(String zoom) {
    return 'Yakınlaştırmaya sıfırla (${zoom}x)';
  }

  @override
  String get singlePage => 'Tek Sayfa';

  @override
  String get twoPageSpread => 'İki Sayfaya Yayılmış';

  @override
  String get addBookmark => 'Yer İşareti Ekle';

  @override
  String get bookmarksEllipsis => 'Yer imleri…';

  @override
  String get markedAsRead => 'Okundu olarak işaretlendi';

  @override
  String get markedAsUnread => 'Okunmadı olarak işaretlendi';

  @override
  String failedToUpdateReadState(String error) {
    return 'Okuma durumu güncellenemedi: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistem';

  @override
  String get themeLight => 'Tema: Aydınlık';

  @override
  String get themeDark => 'Tema: Karanlık';

  @override
  String get themeSepia => 'Tema: Sepya';

  @override
  String get invertColorsFixedLayout => 'Renkleri Ters Çevir (sabit düzen)';

  @override
  String get invertColorsPdf => 'Renkleri Tersine Çevir (PDF)';

  @override
  String get preparingInAppReader => 'Uygulama içi okuyucu hazırlanıyor…';

  @override
  String get pdfDataNotAvailable => 'PDF verileri mevcut değil.';

  @override
  String get readerFallbackModeActive => 'Okuyucu geri dönüş modu etkin';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Bu platform, $extension dosyaları için yerleşik doküman motorunu desteklemiyor.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Desteklenen bir platform hedefine (Android, iOS, macOS) geçiş yaptıktan sonra Okuyucuyu Yeniden Yükle seçeneğini kullanın.';

  @override
  String get openExternally => 'Dışarıdan Aç';

  @override
  String get noEpubChaptersFound => 'EPUB bölümü bulunamadı.';

  @override
  String get readerNotReady => 'Okuyucu hazır değil.';

  @override
  String get seriesRecordings => 'Dizi Kayıtları';

  @override
  String get now => 'Şimdi';

  @override
  String get sports => 'Spor';

  @override
  String get news => 'Haberler';

  @override
  String get kids => 'Çocuklar';

  @override
  String get premiere => 'Prömiyer';

  @override
  String get guideTimeline => 'Kılavuz Zaman Çizelgesi';

  @override
  String failedToLoadGuide(String error) {
    return 'Rehber yüklenemedi: $error';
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
  String get noChannelsFound => 'Hiçbir kanal bulunamadı';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'CANLI';

  @override
  String guideNextProgram(String time, String title) {
    return 'Sıradaki: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return '$minutes dk kaldı';
  }

  @override
  String guideHoursLeft(int hours) {
    return '$hours sa kaldı';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return '$hours sa $minutes dk kaldı';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Favori kanallardan kaldırıldı';

  @override
  String get addedToFavoriteChannels => 'Favori kanallara eklendi';

  @override
  String get failedToUpdateFavoriteChannel => 'Favori kanal güncellenemedi';

  @override
  String get unfavoriteChannel => 'Kanalı Favorilerden Çıkar';

  @override
  String get favoriteChannel => 'Favori Kanal';

  @override
  String get record => 'Kaydet';

  @override
  String get cancelRecordingAction => 'Kaydı iptal et';

  @override
  String get programSetToRecord => 'Program kaydedilmek üzere ayarlandı';

  @override
  String get recordingCancelled => 'Kayıt iptal edildi';

  @override
  String get unableToCreateRecording => 'Kayıt oluşturulamadı';

  @override
  String get recordSeries => 'Diziyi Kaydet';

  @override
  String get seriesSetToRecord => 'Dizi kaydedilmek üzere ayarlandı';

  @override
  String get seriesRecordingCancelled => 'Dizi kaydı iptal edildi';

  @override
  String get unableToCreateSeriesRecording => 'Dizi kaydı oluşturulamıyor';

  @override
  String get watch => 'İzle';

  @override
  String get close => 'Kapat';

  @override
  String failedToPlayChannel(String name) {
    return '$name oynatılamadı';
  }

  @override
  String get failedToLoadRecordings => 'Kayıtlar yüklenemedi';

  @override
  String get scheduledInNext24Hours => 'Önümüzdeki 24 Saat İçinde Planlandı';

  @override
  String get recentRecordings => 'Son Kayıtlar';

  @override
  String get tvSeries => 'Dizi';

  @override
  String get failedToLoadSchedule => 'Program yüklenemedi';

  @override
  String get noScheduledRecordings => 'Planlanmış kayıt yok';

  @override
  String get cancelRecording => 'Kayıt İptal Edilsin mi?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return '\"$name\" için zamanlanmış kayıt iptal edilsin mi?';
  }

  @override
  String get no => 'Hayır';

  @override
  String get yesCancel => 'Evet, İptal';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Kayıt iptal edilemedi';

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
  String get failedToLoadSeriesRecordings => 'Seri kayıtları yüklenemedi';

  @override
  String get noSeriesRecordings => 'Dizi kaydı yok';

  @override
  String get cancelSeriesRecording => 'Dizi Kaydını İptal Et';

  @override
  String get cancelSeriesRecordingQuestion => 'Dizi Kaydı İptal Edilsin mi?';

  @override
  String stopRecordingName(String name) {
    return '\"$name\" kaydı durdurulsun mu?';
  }

  @override
  String get failedToCancelSeriesRecording => 'Dizi kaydı iptal edilemedi';

  @override
  String get searchThisLibrary => 'Bu kütüphaneyi arayın…';

  @override
  String get searchEllipsis => 'Ara…';

  @override
  String noResultsForQuery(String query) {
    return '\"$query\" için sonuç bulunamadı';
  }

  @override
  String searchFailedError(String error) {
    return 'Arama hata verdi: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Keşfet Hesap Türü';

  @override
  String get jellyfinAccount => 'Sunucu hesabı';

  @override
  String get localAccount => 'Yerel';

  @override
  String get savedMedia => 'Kayıtlı Medya';

  @override
  String get tvShows => 'Diziler';

  @override
  String get music => 'Müzik';

  @override
  String get musicAlbums => 'Müzik Albümleri';

  @override
  String get noMediaInFilter => 'Bu filtrede medya yok';

  @override
  String get noDownloadedMediaYet => 'Henüz indirilmiş medya yok';

  @override
  String get browseLibrary => 'Kütüphaneye Göz Atın';

  @override
  String get deleteDownload => 'İndirmeyi Sil';

  @override
  String removeItemAndFiles(String name) {
    return '\"$name\" ve dosyaları kaldırılsın mı?';
  }

  @override
  String tracksCount(int count) {
    return '$count parça';
  }

  @override
  String get album => 'Albüm';

  @override
  String get playAlbum => 'Albümü Çal';

  @override
  String failedToLoadAlbum(String error) {
    return 'Albüm yüklenemedi: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return '$name için indirilmiş parça bulunamadı.';
  }

  @override
  String get season => 'Sezon';

  @override
  String get errorLoadingEpisodes => 'Bölümler yüklenirken hata oluştu';

  @override
  String get noDownloadedEpisodes => 'İndirilen bölüm yok';

  @override
  String get deleteEpisode => 'Bölümü Sil';

  @override
  String removeName(String name) {
    return '\"$name\" kaldırılsın mı?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'S$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return '$number. Bölüm';
  }

  @override
  String get seriesNotFound => 'Dizi bulunamadı';

  @override
  String get errorLoadingSeries => 'Dizi yüklenirken hata oluştu';

  @override
  String get downloadedEpisodes => 'İndirilen Bölümler';

  @override
  String seasonNumber(int number) {
    return '$number. Sezon';
  }

  @override
  String seasonChip(int number) {
    return 'S$number';
  }

  @override
  String get specials => 'Özel Bölümler';

  @override
  String get deleteSeason => 'Sezonu Sil';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return '$season içindeki tüm indirilmiş bölümler silinsin mi?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bölüm',
      one: '1 bölüm',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Depolama Yönetimi';

  @override
  String get storageBreakdown => 'Depolama Dağılımı';

  @override
  String get downloadedItems => 'İndirilen Öğeler';

  @override
  String get deleteAllDownloads => 'Tüm İndirilenleri Sil';

  @override
  String get deleteAllDownloadsWarning =>
      'Bu, indirilen tüm medya dosyalarını kaldıracaktır ve bu işlem geri alınamaz.';

  @override
  String get deleteAll => 'Tümünü Sil';

  @override
  String get deleteSelected => 'Seçileni Sil';

  @override
  String deleteSelectedCount(int count) {
    return 'İndirilen $count öge silinsin mi?';
  }

  @override
  String get musicAndAudiobooks => 'Müzik ve Sesli Kitaplar';

  @override
  String get images => 'Görseller';

  @override
  String get database => 'Veritabanı';

  @override
  String ofStorageLimit(String limit) {
    return '/ $limit';
  }

  @override
  String get settings => 'Ayarlar';

  @override
  String get settingsSearchHint => 'Arama ayarları';

  @override
  String get authentication => 'Kimlik doğrulama';

  @override
  String get autoLoginServerManagement => 'Otomatik giriş, sunucu yönetimi';

  @override
  String get pinCode => 'PIN Kodu';

  @override
  String get setUpPinCodeProtection => 'PIN kodu korumasını ayarlama';

  @override
  String get parentalControls => 'Ebeveyn Denetimleri';

  @override
  String get contentRatingRestrictions => 'İçerik derecelendirme kısıtlamaları';

  @override
  String get bitRateResolutionBehavior => 'Bit hızı, çözünürlük, davranış';

  @override
  String get languageSizeAppearance => 'Dil, boyut, görünüm';

  @override
  String get qualityStorage => 'Kalite, depolama';

  @override
  String get serverSyncAndPluginStatus =>
      'Sunucu senkronizasyonu ve eklenti durumu';

  @override
  String get mediaRequestIntegration => 'Medya isteği entegrasyonu';

  @override
  String get switchServer => 'Sunucuyu Değiştir';

  @override
  String get signOut => 'Oturumu Kapat';

  @override
  String get versionLicenses => 'Sürüm, lisanslar';

  @override
  String get account => 'Hesap';

  @override
  String get signInAndSecurity => 'Oturum açma ve güvenlik';

  @override
  String get administration => 'Yönetim';

  @override
  String get serverSettingsUsersLibraries =>
      'Sunucu ayarları, kullanıcılar, kitaplıklar';

  @override
  String get customization => 'Özelleştirme';

  @override
  String get themeAndLayout => 'Tema ve düzen';

  @override
  String get videoAndSubtitles => 'Video ve altyazılar';

  @override
  String get integrations => 'Entegrasyonlar';

  @override
  String get pluginAndRequests => 'Eklenti ve istekler';

  @override
  String get customizeAccountPlaybackInterface =>
      'Hesabı, oynatmayı ve arayüz davranışını özelleştirin';

  @override
  String optionsCount(int count) {
    return '$count seçenek';
  }

  @override
  String get themeAndAppearance => 'Tema & Görünüm';

  @override
  String get focusBorderColor => 'Odak Kenarlığı Rengi';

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
  String get watchedIndicators => 'İzlenen Göstergeler';

  @override
  String get always => 'Her zaman';

  @override
  String get mixedRowsOnly => 'Yalnızca karışık satırlar';

  @override
  String get hideUnwatched => 'İzlenmeyenleri Gizle';

  @override
  String get episodesOnly => 'Yalnızca Bölümler';

  @override
  String get never => 'Asla';

  @override
  String get focusExpansionAnimation => 'Odak Genişletme Animasyonu';

  @override
  String get desktopUiScale => 'Arayüz Ölçeklendirme';

  @override
  String get scaleFocusedCards =>
      'Ölçek odaklı veya fareyle üzerine gelinen kartlar ve kutucuklar';

  @override
  String get backgroundBackdrops => 'Arka Plan Görselleri';

  @override
  String get showBackdropImages =>
      'İçeriğin arkasındaki arka plan resimlerini göster';

  @override
  String get seriesThumbnails => 'Dizi Küçük Resimlerini Göster';

  @override
  String get seriesThumbnailsDescription =>
      'Diziler için bölüm küçük resmi yerine ana dizi görselini kullan.';

  @override
  String get homeRowInfoOverlay => 'Ana Sayfa Satır Bilgi Yer Paylaşımı';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Ana satırlara göz atarken başlığı ve meta verileri göster';

  @override
  String get clockDisplay => 'Saat Göstergesi';

  @override
  String get inMenus => 'Menülerde';

  @override
  String get inVideo => 'Videoda';

  @override
  String get seasonalEffects => 'Mevsim Efektleri';

  @override
  String get seasonalEffectsDescription =>
      'Görsel efektler ve mevsimsel dekorasyonlar';

  @override
  String get snow => 'Kar';

  @override
  String get fireworks => 'Havai fişek';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Düşen Yapraklar';

  @override
  String get themeMusic => 'Tema Müziği';

  @override
  String get playThemeMusicOnDetailPages =>
      'Detay sayfalarında tema müziği çalın';

  @override
  String get themeMusicVolume => 'Tema Müziği Sesi';

  @override
  String get themeMusicSettingsSubtitle =>
      'Detay sayfaları, ana sayfa satırları ve ses seviyesi';

  @override
  String percentValue(int value) {
    return '%$value';
  }

  @override
  String get themeMusicOnHomeRows => 'Ana Sayfalarda Tema Müziği';

  @override
  String get playWhenBrowsingHomeScreen => 'Ana ekrana göz atarken oynat';

  @override
  String get loopThemeMusic => 'Tema Müziğini Sürekli Çal';

  @override
  String get loopThemeMusicSubtitle =>
      'Parçayı bir kez oynatmak yerine döngüye al';

  @override
  String get detailsBackgroundBlur => 'Detay Arka Plan Bulanıklığı';

  @override
  String get detailsBackgroundOpacity => 'Detay Arka Plan Opaklığı';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Gezinme Arka Plan Bulanıklığı';

  @override
  String get maxStreamingBitrate => 'Maksimum Akış Bit Hızı';

  @override
  String get maxResolution => 'Maksimum Çözünürlük';

  @override
  String get playerZoomMode => 'Oynatıcı Yakınlaştırma Modu';

  @override
  String get settingsScrollWheelAction => 'Fare tekerleği';

  @override
  String get settingsScrollWheelActionDescription =>
      'Oynatma sırasında video üzerinde fare tekerleğini kaydırmanın ne işe yarayacağını seçin.';

  @override
  String get scrollWheelActionOff => 'Kapalı';

  @override
  String get scrollWheelActionSeek => 'Sar (İleri / Geri)';

  @override
  String get scrollWheelActionVolume => 'Ses düzeyi';

  @override
  String get playerTooltipVolume => 'Ses düzeyi';

  @override
  String get fit => 'Sığdır';

  @override
  String get autoCrop => 'Otomatik Kırp';

  @override
  String get stretch => 'Uzat';

  @override
  String get refreshRateSwitching => 'Yenileme Hızını Değiştir';

  @override
  String get manual => 'Elle';

  @override
  String get autoDetect => 'Otomatik Tespit Et';

  @override
  String get scaleOnTv => 'TV\'de Ölçekle';

  @override
  String get scaleOnDevice => 'Cihazda Ölçekle';

  @override
  String get trickPlay => 'Hızlı Oynatma Görselleri';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Sararken önizleme küçük resimlerini göster';

  @override
  String get trickplayDisplayStyleSingle => 'Tek Küçük Resim';

  @override
  String get trickplayDisplayStyleStrip => 'Film Şeridi';

  @override
  String get trickplayModeFull => 'Tam Ekran';

  @override
  String get trickplaySettingsPreviewHint =>
      'Gezinmek için kaydırıcıyı sürükleyin';

  @override
  String get trickplayPreviewScale => 'Önizleme Boyutu';

  @override
  String get trickplayVerticalOffset => 'Arama Çubuğundan Uzaklık';

  @override
  String get trickplayFollowScrubPosition => 'Arama Konumunu Takip Et';

  @override
  String get trickplayFollowScrubPositionSubtitle =>
      'Ortada sabit kalmak yerine, sarma yaparken arama çubuğu boyunca slaytları önizle';

  @override
  String get showDescriptionOnPause => 'Duraklatıldığında Açıklamayı Göster';

  @override
  String get dimVideoShowOverview =>
      'Duraklatıldığında videoyu karart ve özet metnini göster';

  @override
  String get osdLockButton => 'Ekran Kilidi Butonu';

  @override
  String get osdLockButtonDescription =>
      'Uzun basılana kadar dokunma girişini engelleyen bir kilitleme düğmesi göster';

  @override
  String get playerLockControls => 'Lock the controls';

  @override
  String get playerSwipeGestures => 'Ses ve Parlaklık Kaydırma Hareketleri';

  @override
  String get playerSwipeGesturesDescription =>
      'Parlaklığı değiştirmek için sol tarafta, sesi değiştirmek için sağ tarafta oynatıcı üzerinde yukarı veya aşağı kaydırın';

  @override
  String get osdButtons => 'Oynatıcı butonları';

  @override
  String get osdButtonsDescription => 'Gösterilecek oynatıcı düğmelerini seç';

  @override
  String get osdButtonsSectionDescription =>
      'Oynatma kontrolleri her zaman gösterilir. Aşağıdaki her şey size kalmıştır ve her cihaz türü kendi listesini ayrı ayrı tutar.';

  @override
  String get detailButtons => 'İşlem Düğmeleri';

  @override
  String get detailButtonsDescription =>
      'Detay ekranında gösterilecek düğmeleri seç';

  @override
  String get detailButtonsSectionDescription =>
      'Oynat her zaman ilk sıradadır ve kilitli düğmeler her zaman gösterilir. Geri kalan her şey size kalmıştır ve her cihaz türü kendi listesini ayrı tutar.';

  @override
  String get moveUp => 'Yukarı Taşı';

  @override
  String get moveDown => 'Aşağı Taşı';

  @override
  String get buttonOrderHint =>
      'Sıralamayı değiştirmek için okları kullanın. Kumandada sol ve sağ tuşları vurgulanan düğmeyi hareket ettirir. Bir düğmeyi kapatmak, onu diğerlerinin altına düşürür.';

  @override
  String get orientationLock => 'Döndürme Kiliti';

  @override
  String get fullscreen => 'Tam Ekran';

  @override
  String get audioBehavior => 'Ses Davranışı';

  @override
  String get directStream => 'Doğrudan Akış';

  @override
  String get downmixToStereo => 'Stereo\'ya Dönüştür';

  @override
  String get defaultAudioLanguage => 'Varsayılan Ses Dili';

  @override
  String get fallbackAudioLanguage => 'Yedek Ses Dili';

  @override
  String get preferDefaultAudioTrack => 'Varsayılan Ses Parçasına Öncelik Ver';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Yerel dublaj yerine orijinal ses parçasına öncelik ver.';

  @override
  String get preferAudioDescription =>
      'Sesli Betimlemeli Parçalara Öncelik Ver';

  @override
  String get preferAudioDescriptionDescription =>
      'Normal ses yerine sesli betimlemeli parçalara öncelik ver.';

  @override
  String get transcodingAudio => 'Anlık Dönüştürme (Ses)';

  @override
  String get directStreamRemux => 'Doğrudan Akış (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Dönüştürme (Bit hızı veya Çözünürlük)';

  @override
  String get transcodingVideoAndAudio => 'Dönüştürme (Video ve Ses)';

  @override
  String get transcodingVideo => 'Dönüştürme (Video)';

  @override
  String get autoServerDefault => 'Otomatik (Sunucu Varsayılanı)';

  @override
  String get english => 'İngilizce';

  @override
  String get spanish => 'İspanyolca';

  @override
  String get french => 'Fransızca';

  @override
  String get german => 'Almanca';

  @override
  String get italian => 'İtalyanca';

  @override
  String get portuguese => 'Portekizce';

  @override
  String get japanese => 'Japonca';

  @override
  String get korean => 'Korece';

  @override
  String get chinese => 'Çince';

  @override
  String get russian => 'Rusça';

  @override
  String get arabic => 'Arapça';

  @override
  String get hindi => 'Hintçe';

  @override
  String get dutch => 'Flemenkçe';

  @override
  String get swedish => 'İsveççe';

  @override
  String get norwegian => 'Norveççe';

  @override
  String get danish => 'Danca';

  @override
  String get finnish => 'Fince';

  @override
  String get polish => 'Lehçe';

  @override
  String get ac3Passthrough => 'AC3 Doğrudan Geçiş (Passthrough)';

  @override
  String get dtsPassthrough => 'DTS Doğrudan Geçiş (Passthrough)';

  @override
  String get trueHdSupport => 'TrueHD Desteği';

  @override
  String get enableDtsPassthrough =>
      'DTS sesi yalnızca AVR\'ye bitstream olarak aktar; alıcı desteği ve DTS kaynak izi gerektirir';

  @override
  String get settingsAudioFallbackCodec => 'Yedek Ses Kodeki';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Kaynak akış doğrudan oynatılamadığında veya doğrudan geçiş (passthrough) yapılamadığında, çok kanallı sesin dönüştürüleceği hedef formatı seçin.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Otomatik Algıla\n(Önerilen)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Varsayılan)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Sadece Stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Verimli)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Kayıpsız)';

  @override
  String get settingsMaxAudioChannels => 'Maksimum Kanal Sayısı';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Ses sisteminizin maksimum kanal sayısını yapılandırın. Daha fazla kanalı olan her şey sığacak şekilde azaltılır (downmix) veya dönüştürülür.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Otomatik Algıla\n(Donanım Varsayılanı)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Kuadrafonik';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced =>
      'Doğrudan Geçiş (Passthrough) (Gelişmiş)';

  @override
  String get settingsAudioCodecPassthrough =>
      'Kodek Doğrudan Geçiş (Passthrough)';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Yalnızca AVR veya HDMI alıcınızın desteklediği formatları etkinleştirin.';

  @override
  String get settingsAudioEac3Passthrough =>
      'EAC3 Doğrudan Geçiş (Passthrough)';

  @override
  String get settingsAudioDtsCorePassthrough =>
      'DTS Core Doğrudan Geçiş (Passthrough)';

  @override
  String get settingsAudioDtsHdPassthrough =>
      'DTS-HD MA Doğrudan Geçiş (Passthrough)';

  @override
  String get settingsAudioPassthroughMode => 'Doğrudan Geçiş (Passthrough)';

  @override
  String get settingsAudioPassthroughModeDescription =>
      'Sıkıştırılmış surround sesinin TV\'nize veya alıcınıza nasıl ulaştığı.';

  @override
  String get settingsAudioPassthroughModeDisabled =>
      'Devre dışı (her zaman bu cihazda çözülecek)';

  @override
  String get settingsAudioPassthroughModeAuto =>
      'Otomatik (algılanan cihaz desteğiyle eşleştir)';

  @override
  String get settingsAudioPassthroughModeManual =>
      'Manuel (aşağıdaki formatları seçin)';

  @override
  String get settingsDownmixToStereoDescription =>
      'Çözülen tüm sesleri iki kanala (stereo) dönüştür.';

  @override
  String get settingsAudioEac3IncludesAtmos =>
      'Bitstream E-AC-3, Dolby Atmos (JOC) dahil.';

  @override
  String get settingsAudioDtsHdIncludesDtsX => 'Bitstream DTS-HD, DTS:X dahil.';

  @override
  String get settingsAudioTrueHdIncludesAtmos =>
      'Bitstream TrueHD, Dolby Atmos dahil.';

  @override
  String get settingsAudioTrueHdPassthrough =>
      'TrueHD Doğrudan Geçiş (Passthrough)';

  @override
  String get settingsDetectedAudioCapabilities => 'Algılanan Ses Özellikleri';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Henüz çalışma zamanı yetenek profili mevcut değil.';

  @override
  String get settingsAudioRouteLabel => 'Ses Çıkışı';

  @override
  String get settingsAudioDecodeLabel => 'Kod Çözme';

  @override
  String get settingsAudioPassthroughLabel => 'Doğrudan Geçiş (Passthrough)';

  @override
  String get settingsAudioHdRoute => 'HD Ses Çıkısı';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Hoparlör';

  @override
  String get settingsAudioRouteHeadphones => 'Kulaklık';

  @override
  String settingsAudioPcmChannels(int count) {
    return '$count kanal PCM';
  }

  @override
  String get settingsAudioDiagnostics => 'Tanılama';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Video Seviyesi';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Video Aralığı';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Altyazı Kodeki';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'İzin Verilen Ses Kodekleri';

  @override
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs =>
      'HLS MPEG-TS Ses Kodekleri';

  @override
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs =>
      'HLS fMP4 Ses Kodekleri';

  @override
  String get settingsAudioDiagnosticsAudioSpdifPassthrough =>
      'audio-spdif doğrudan geçiş (passthrough)';

  @override
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Aktif Ses Çıkışı';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'HD Ses Çıkışı Desteği';

  @override
  String get nightMode => 'Gece Modu';

  @override
  String get compressDynamicRange => 'Dinamik aralığı sıkıştır';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'Gelişmiş mpv';

  @override
  String get enableCustomMpvConf => 'Özel mpv.conf\'u Etkinleştir';

  @override
  String get applyMpvConfBeforePlayback =>
      'Oynatma başlamadan önce kullanıcı tarafından belirlenen bir mpv.conf uygulayın';

  @override
  String get unsafeAdvancedMpvOptions =>
      'Güvenli Olmayan Gelişmiş mpv Seçenekleri';

  @override
  String get unsafeMpvOptionsDescription =>
      'Daha geniş bir mpv seçenek kümesine izin verin. Oynatma davranışını bozabilir.';

  @override
  String get hardwareDecoding => 'Donanım kod çözme';

  @override
  String get hardwareDecodingSubtitle =>
      'Performansı artırabilir ancak bazı cihazlarda oynatma sorunlarına neden olabilir.';

  @override
  String get nextUpAndQueuing => 'Sıradaki Bölümler ve Sıraya Alma';

  @override
  String get nextUpDisplay => 'Sıradaki Bölümler Görünümü';

  @override
  String get extended => 'Uzatılmış';

  @override
  String get minimal => 'Sade';

  @override
  String get nextUpTimeout => 'Sıradaki Bölümler Zaman Aşımı';

  @override
  String secondsValue(int value) {
    return '${value}sn';
  }

  @override
  String get mediaQueuing => 'Medya Kuyruğa Alma';

  @override
  String get autoQueueNextEpisodes =>
      'Sonraki bölümleri otomatik olarak sıraya koy';

  @override
  String get stillWatchingPrompt => 'Hâlâ İzliyor musunuz? Uyarısı';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return '$episodes bölüm / $hours saat sonra';
  }

  @override
  String get resumeAndSkip => 'Devam Et ve Atla';

  @override
  String get resumeRewind => 'Geri Sarmaya Devam Et';

  @override
  String get unpauseRewind => 'Geri Sarmayı Duraklat';

  @override
  String get fiveSeconds => '5 saniye';

  @override
  String get tenSeconds => '10 saniye';

  @override
  String get fifteenSeconds => '15 saniye';

  @override
  String get thirtySeconds => '30 saniye';

  @override
  String get skipBackLength => 'Geri Sarma Uzunluğu';

  @override
  String get skipForwardLength => 'İleri Sarma Uzunluğu';

  @override
  String get customMpvConfPath => 'Özel mpv.conf Yolu';

  @override
  String get notSetMpvConf =>
      'Ayarlanmadı. Moon TV, uygulama/veri klasörlerinde varsayılan bir mpv.conf dosyasını deneyecektir.';

  @override
  String get selectMpvConf => 'mpv.conf\'u seçin';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Stil ayarları (boyut, renk, ofset) metin tabanlı altyazılara (SRT, VTT, TTML) uygulanır. ASS/SSA altyazıları, \"ASS/SSA Direct Play\" kapatılmadığı sürece kendi gömülü stillerini kullanır. Bitmap altyazıları (PGS, DVB, VobSub) yeniden biçimlendirilemez.';

  @override
  String get defaultSubtitleLanguage => 'Varsayılan Altyazı Dili';

  @override
  String get defaultToNoSubtitles => 'Varsayılan olarak Altyazı Yok';

  @override
  String get turnOffSubtitlesByDefault => 'Altyazıları varsayılan olarak kapat';

  @override
  String get subtitleSize => 'Altyazı Boyutu';

  @override
  String get textFillColor => 'Metin Dolgu Rengi';

  @override
  String get backgroundColor => 'Arka Plan Rengi';

  @override
  String get textStrokeColor => 'Metin Kontur Rengi';

  @override
  String get subtitleCustomization => 'Altyazı Özelleştirme';

  @override
  String get subtitleCustomizationDescription =>
      'Altyazı görünümünü özelleştirin';

  @override
  String get subtitleMode => 'Altyazı Modu';

  @override
  String get subtitleModeFlagged => 'İşaretli';

  @override
  String get subtitleModeAlways => 'Her zaman';

  @override
  String get subtitleModeForeign => 'Yabancı Diller';

  @override
  String get subtitleModeForced => 'Zorunlu';

  @override
  String get subtitleModeFlaggedDescription =>
      'Medya dosyasının meta verilerinde \'varsayılan\' veya \'zorunlu\' olarak işaretlenmiş parçaları oynatır.';

  @override
  String get subtitleModeAlwaysDescription =>
      'Her video başladığında altyazıları otomatik olarak yükler ve görüntüler.';

  @override
  String get subtitleModeForeignDescription =>
      'Varsayılan ses parçası yabancı bir dildeyse altyazıları otomatik olarak açar.';

  @override
  String get subtitleModeForcedDescription =>
      'Yalnızca meta verilerinde açıkça zorunlu olarak işaretlenmiş altyazıları yükler.';

  @override
  String get subtitleModeNoneDescription =>
      'Otomatik altyazı yüklemeyi tamamen devre dışı bırakır.';

  @override
  String get fallbackSubtitleLanguage => 'Yedek Altyazı Dili';

  @override
  String get subtitleStream => 'Altyazı Parçası';

  @override
  String get subtitlePreviewText =>
      'Hızlı kahverengi tilki tembel köpeğin üzerinden atlıyor';

  @override
  String get verticalOffset => 'Dikey Hizalama';

  @override
  String get pgsDirectPlay => 'PGS Doğrudan Oynatma';

  @override
  String get directPlayPgsSubtitles => 'Doğrudan oynatılan PGS altyazıları';

  @override
  String get assSsaDirectPlay => 'ASS/SSA Doğrudan Oynatma';

  @override
  String get directPlayAssSsaSubtitles =>
      'Doğrudan oynatılan ASS/SSA altyazıları';

  @override
  String get white => 'Beyaz';

  @override
  String get black => 'Siyah';

  @override
  String get yellow => 'Sarı';

  @override
  String get green => 'Yeşil';

  @override
  String get cyan => 'Camgöbeği';

  @override
  String get red => 'Kırmızı';

  @override
  String get transparent => 'Şeffaf';

  @override
  String get semiTransparentBlack => 'Yarı şeffaf Siyah';

  @override
  String get global => 'Evrensel';

  @override
  String get desktop => 'Masaüstü';

  @override
  String get mobile => 'Mobil';

  @override
  String get tv => 'Televizyon';

  @override
  String loadedProfileSettings(String profile) {
    return '$profile profil ayarları yüklendi.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return '$profile profil ayarları yüklenemedi.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Yerel ayarlar $profile profiliyle senkronize edildi.';
  }

  @override
  String get customizationProfile => 'Özelleştirme Profili';

  @override
  String get customizationProfileDescription =>
      'Yüklenecek, düzenlenecek ve senkronize edilecek profili seçin. Global, bir cihaz profili onu geçersiz kılmadığı sürece her yerde geçerlidir. Yeşil nokta mevcut cihaz profilinizi işaretler.';

  @override
  String get loadProfile => 'Profili Yükle';

  @override
  String get syncing => 'Senkronize ediliyor…';

  @override
  String get syncToProfile => 'Profili Senkronize Et';

  @override
  String get resetProfile => 'Profili Sıfırla';

  @override
  String resetProfileTitle(String profile) {
    return '$profile sıfırlansın mı?';
  }

  @override
  String resetProfileDescription(String profile) {
    return 'Bu işlem $profile profilini sunucudan siler ve bu cihazdaki tüm eşitlenmiş ayarları varsayılan değerlerine döndürür.';
  }

  @override
  String get resetGlobalProfileDescription =>
      'Bu işlem sunucudaki tüm kayıtlı profilleri siler ve bu cihazdaki tüm eşitlenmiş ayarları varsayılan değerlerine döndürür.';

  @override
  String profileReset(String profile) {
    return '$profile profilini varsayılana sıfırla.';
  }

  @override
  String get resetRatingsTitle => 'Puanları sıfırla?';

  @override
  String get resetRatingsDescription =>
      'Bu işlem, hangi kaynakların görüneceği ve görünüm sıralaması dahil olmak üzere tüm puanlama ayarlarını varsayılan değerlerine döndürür.';

  @override
  String get ratingsReset => 'Puanları varsayılana sıfırla.';

  @override
  String failedToResetProfile(String profile) {
    return '$profile profili sıfırlanamadı.';
  }

  @override
  String get profileSyncHidden => 'Profil Senkronizasyonunu Gizle';

  @override
  String get enablePluginSyncDescription =>
      'Profil kontrollerini burada göstermek için Eklenti ayarlarında Sunucu Eklenti Senkronizasyonunu etkinleştirin.';

  @override
  String get quality => 'Kalite';

  @override
  String get defaultDownloadQuality => 'Varsayılan İndirme Kalitesi';

  @override
  String get network => 'Ağ';

  @override
  String get wifiOnlyDownloads => 'Yalnızca WiFi İndirmeleri';

  @override
  String get tvOfflineDownloads => 'Çevrimdışı indirmeleri etkinleştir';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Öğe sayfalarında indirme işlemlerini göster';

  @override
  String get reportDownloadsActivity => 'İndirmeleri sunucuda göster';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Sunucu yöneticisinin, kodu dönüştürülmüş indirmelerinizi panelde görmesine izin verin';

  @override
  String get onlyDownloadOnWifi => 'Yalnızca Wi-Fi\'ye bağlanıldığında indir';

  @override
  String get storage => 'Depolama';

  @override
  String get storageUsed => 'Kullanılan Depolama';

  @override
  String get manage => 'Yönet';

  @override
  String get calculating => 'Hesaplanıyor…';

  @override
  String get downloadLocation => 'İndirme Konumu';

  @override
  String get defaultLabel => 'Varsayılan';

  @override
  String get sdCard => 'SD Kart';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android, Moon TV uygulamasının yalnızca kendi sahip olduğu klasörlere yazmasına izin veriyor ve bu cihazda çıkarılabilir depolama alanı yok. İndirmelerin diğer uygulamaların erişebileceği bir yere kaydedilmesi için yukarıdaki \'İndirilenler klasörüne kaydet\' seçeneğini açın.';

  @override
  String get saveToDownloadsFolder => 'İndirilenler klasörüne kaydet';

  @override
  String get downloadsVisibleToOtherApps =>
      'İndirilenler/MoonTV, diğer uygulamalar tarafından görülebilir';

  @override
  String get dangerZone => 'Tehlikeli Bölge';

  @override
  String get clearAllDownloads => 'Tüm İndirilenleri Temizle';

  @override
  String get original => 'Orijinal';

  @override
  String get changeDownloadLocation => 'İndirme Konumunu Değiştir';

  @override
  String get changeDownloadLocationDescription =>
      'Yeni indirilenler seçilen klasöre kaydedilecektir. Mevcut indirilenler mevcut konumlarında kalacak ve Depolama ayarlarından yönetilebilecek.';

  @override
  String get confirm => 'Onaylama';

  @override
  String get cannotWriteToFolder =>
      'Seçilen klasöre yazılamıyor. Lütfen farklı bir konum seçin veya depolama izinleri verin.';

  @override
  String get saveToDownloadsFolderQuestion =>
      'İndirilenler klasörüne kaydedilsin mi?';

  @override
  String get saveToDownloadsFolderDescription =>
      'İndirilen medya cihazınızda İndirilenler/MoonTV klasörüne kaydedilecektir. Bu dosyalar galeriniz veya müzik çalarınız gibi diğer uygulamalar tarafından görülebilecektir.\n\nMevcut indirilenler mevcut konumlarında kalacaktır.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Kod Dönüştürme: Kalan Süre Bilinmiyor';

  @override
  String get enable => 'Etkinleştir';

  @override
  String get clearAllDownloadsWarning =>
      'Bu, indirilen tüm medyayı silecektir ve bu işlem geri alınamaz.';

  @override
  String get clearAll => 'Tümünü Temizle';

  @override
  String get navigationStyle => 'Gezinme Stili';

  @override
  String get topBar => 'Üst Bar';

  @override
  String get leftSidebar => 'Sol Kenar Çubuğu';

  @override
  String get showShuffleButton => 'Karıştır Butonunu Göster';

  @override
  String get showGenresButton => 'Türleri Butonunu Göster';

  @override
  String get showFavoritesButton => 'Favoriler Butonunu Göster';

  @override
  String get showLibrariesInToolbar => 'Kitaplıkları Araç Çubuğunda Göster';

  @override
  String get navbarAlwaysExpanded =>
      'Gezinti Çubuğu Etiketlerini Her Zaman Göster';

  @override
  String get showSeerrButton => 'Keşfet Butonunu Göster';

  @override
  String get navbarOpacity => 'Gezinti Çubuğunun Opaklığı';

  @override
  String get navbarColor => 'Gezinti Çubuğu Rengi';

  @override
  String get gray => 'Gri';

  @override
  String get darkBlue => 'Koyu Mavi';

  @override
  String get purple => 'Mor';

  @override
  String get teal => 'Ördekbaşı';

  @override
  String get navy => 'Lacivert';

  @override
  String get charcoal => 'Kömür';

  @override
  String get brown => 'Kahverengi';

  @override
  String get darkRed => 'Koyu Kırmızı';

  @override
  String get darkGreen => 'Koyu Yeşil';

  @override
  String get slate => 'Arduvaz';

  @override
  String get indigo => 'Çivit Mavisi';

  @override
  String get libraryDisplay => 'Kütüphane Gösterimi';

  @override
  String get posterSize => 'Poster Boyutu';

  @override
  String get extraLarge => 'Ekstra Büyük';

  @override
  String get imageType => 'Resim Türü';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Küçük resim';

  @override
  String get bannerLabel => 'Afiş';

  @override
  String get overridePerLibrarySettings =>
      'Kütüphane Bazlı Ayarları Geçersiz Kıl';

  @override
  String get applyImageTypeToAllLibraries =>
      'Görüntü türünü tüm kitaplıklara uygula';

  @override
  String get multiServerLibraries => 'Çoklu Sunucu Kütüphaneleri';

  @override
  String get showLibrariesFromAllServers =>
      'Bağlı tüm sunuculardaki kitaplıkları göster';

  @override
  String get mergeRecentRowsByType => 'Son Satırları Türe Göre Birleştir';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Son Eklenenler ve Son Çıkanlar ana sayfa satırları için aynı türdeki ayrı kütüphaneleri birleştirin.';

  @override
  String get libraryView => 'Kütüphane Görünümü';

  @override
  String get enableFolderView => 'Klasör Görünümünü Etkinleştir';

  @override
  String get showFolderBrowsingOption => 'Klasöre göz atma seçeneğini göster';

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
      'Ögeleri Koleksiyonlar Halinde Grupla';

  @override
  String get hideCollectionAssociatedItems =>
      'Kitaplıklarda gezinirken koleksiyona dahil olan ögeleri gizle';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Kitaplık Gruplandırma Bildirimi';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Bu özellikten yararlanabilmek için sunucudaki kitaplığınızın Görüntüleme ayarları altındaki \'Filmleri koleksiyonlar halinde grupla\' ve/veya \'Dizileri koleksiyonlar halinde grupla\' seçeneklerinin açık olduğundan emin olun.';

  @override
  String get libraryVisibility => 'Kütüphane Görünürlüğü';

  @override
  String get libraryVisibilityDescription =>
      'Kitaplık başına ana sayfa görünürlüğünü değiştirin. Değişikliklerin etkili olması için Moon TV yeniden başlatın.';

  @override
  String get showInNavigation => 'Menüde Göster';

  @override
  String get showInLatestMedia => 'Son eklenen/yayınlanan medyalarda göster';

  @override
  String get sourceLibraries => 'Kaynak Kütüphaneler';

  @override
  String get unknown => 'Bilinmiyor';

  @override
  String get sourceCollections => 'Kaynak Koleksiyonlar';

  @override
  String get excludedGenres => 'Hariç Tutulan Türler';

  @override
  String get selectAll => 'Tümünü Seç';

  @override
  String itemsSelected(int count) {
    return '$count öge seçildi';
  }

  @override
  String get mediaBar => 'Medya Çubuğu';

  @override
  String get mediaSources => 'Medya Kaynakları';

  @override
  String get behavior => 'Davranış';

  @override
  String get seconds => 'saniye';

  @override
  String get localPreviews => 'Yerel Önizlemeler';

  @override
  String get localPreviewsDescription =>
      'Fragmanı, medyayı ve ses önizlemelerini yapılandırın.';

  @override
  String get mediaBarMode => 'Medya Çubuğu Stili';

  @override
  String get mediaBarModeDescription =>
      'Çeşitli medya çubuğu stilleri arasından seçim yapın veya medya çubuğunu kapatın';

  @override
  String get mediaBarModeMoonfin => 'Klasik';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Kapalı';

  @override
  String get mediaBarModeBookshelf => 'Kitaplık';

  @override
  String get mediaBarModeGallery => 'Galeri';

  @override
  String get mediaBarModeBanner => 'Afiş';

  @override
  String get mediaBarModeAya => 'Aya';

  @override
  String get enableMediaBar => 'Medya Çubuğunu Etkinleştir';

  @override
  String get showFeaturedContentSlideshow =>
      'Ana Sayfada Öne Çıkanlar Slaytını Göster';

  @override
  String get contentType => 'İçerik Türü';

  @override
  String get mediaBarSourceType => 'Kaynak';

  @override
  String get mediaBarSourceRandom => 'Rastgele';

  @override
  String get moviesAndTvShows => 'Filmler ve TV Programları';

  @override
  String get moviesOnly => 'Yalnızca Filmler';

  @override
  String get tvShowsOnly => 'Yalnızca TV Programları';

  @override
  String get itemCount => 'Öğe Sayısı';

  @override
  String get noneSelected => 'Hiçbiri seçilmedi';

  @override
  String get noneExcluded => 'Hiçbiri hariç tutulmadı';

  @override
  String get autoAdvance => 'Otomatik İlerleme';

  @override
  String get autoAdvanceSlides => 'Otomatik olarak sonraki slayta geç';

  @override
  String get autoAdvanceInterval => 'Otomatik İlerleme Aralığı';

  @override
  String get trailerPreview => 'Fragman Önizlemesi';

  @override
  String get autoPlayTrailers =>
      'Fragmanları medya çubuğunda 3 saniye sonra otomatik oynat';

  @override
  String get trailerAudio => 'Fragman Sesi';

  @override
  String get enableTrailerAudio =>
      'Medya çubuğundaki fragmanlar için sesi etkinleştir';

  @override
  String get trailerCaptions => 'Fragman Altyazıları';

  @override
  String get trailerCaptionsDescription =>
      'YouTube fragmanlarında medya çubuğunda altyazıları göster';

  @override
  String get episodePreview => 'Bölüm Önizlemesi';

  @override
  String get mediaPreview => 'Medya Önizlemesi';

  @override
  String get episodePreviewDescription =>
      'Odaklanılan, üzerine gelinen veya uzun süre basılan kartlarda 30 saniyelik satır içi önizleme oynatın';

  @override
  String get mediaPreviewDescription =>
      'Odaklanılan, üzerine gelinen veya uzun süre basılan kartlarda 30 saniyelik satır içi önizleme oynatın';

  @override
  String get previewAudio => 'Sesi Önizle';

  @override
  String get enablePreviewAudio => 'Medya önizlemeleri için sesi aç';

  @override
  String get latestMedia => 'En Son Eklenen Medya';

  @override
  String get recentlyReleased => 'Son Çıkanlar';

  @override
  String get recentlyReleasedSeriesType => 'Son Çıkan Diziler Göre Sırala';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Son çıkan diziler ana sayfa satırlarını diziye, son sezona veya son bölüm yayın tarihine göre sırala';

  @override
  String get myMedia => 'Medyam';

  @override
  String get myMediaSmall => 'Medyam (Küçük)';

  @override
  String get continueWatching => 'İzlemeye Devam Et';

  @override
  String get resumeAudio => 'Sesi Devam Ettir';

  @override
  String get resumeBooks => 'Kitapları Devam Ettir';

  @override
  String get activeRecordings => 'Aktif Kayıtlar';

  @override
  String get nextUp => 'Sıradaki Bölümler';

  @override
  String get playlists => 'Çalma listeleri';

  @override
  String get liveTV => 'Canlı TV';

  @override
  String get favoriteChannels => 'Favori Kanallar';

  @override
  String get homeSections => 'Ana Sayfa Bölümleri';

  @override
  String get resetToDefaults => 'Varsayılanlara sıfırla';

  @override
  String get homeRowPosterSize => 'Ana Sayfa Satır Poster Boyutu';

  @override
  String get perRowImageTypeSelection => 'Satır Başına Görüntü Türü Seçimi';

  @override
  String get configureImageTypeForEachRow =>
      'Etkinleştirilen her ana satır için görüntü türünü yapılandırın';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'İzlemeye Devam Et ve Sıradaki Bölümleri Birleştir';

  @override
  String get combineBothRows =>
      'Her iki satırı tek bir ana bölümde birleştirin';

  @override
  String get nextUpMaxDays => 'Sıradaki Bölümler için maksimum gün';

  @override
  String get nextUpMaxDaysDescription =>
      'Bir dizinin, son izlemenizden sonra Sıradaki Bölümlerde kalacağı süre';

  @override
  String daysValue(int days) {
    return '$days gün';
  }

  @override
  String get fullScreenRows => 'Genişletilmiş Ana Sayfa Satırları';

  @override
  String get fullScreenRowsDescription =>
      'Ana sayfa satırlarını ekran başına 1 satırla sınırla';

  @override
  String get homeRowsPadding => 'Ana Sayfa Satır Boşluğu';

  @override
  String get homeRowsPaddingDescription =>
      'Ana sayfa satırları arasındaki boşluğu özelleştir';

  @override
  String get perRowImageType => 'Satır Başına Görüntü Türü';

  @override
  String get perRowSettings => 'Satır Başına Ayarlar';

  @override
  String get autoLogin => 'Otomatik Giriş';

  @override
  String get lastUser => 'Son Kullanıcı';

  @override
  String get currentUser => 'Mevcut Kullanıcı';

  @override
  String get alwaysAuthenticate => 'Daima Kimlik Doğrula';

  @override
  String get requirePasswordWithToken => 'Saklanan jetonla bile şifre iste';

  @override
  String get confirmExit => 'Çıkışı Onayla';

  @override
  String get showConfirmationBeforeExiting => 'Çıkmadan önce onayı göster';

  @override
  String get blockContentWithRatings =>
      'Aşağıdaki derecelendirmelere sahip içeriği engelleyin:';

  @override
  String get noContentRatingsFound =>
      'Bu sunucuda henüz içerik derecelendirmesi bulunamadı.';

  @override
  String get couldNotLoadServerRatings =>
      'Sunucu derecelendirmeleri yüklenemedi. Yalnızca kayıtlı derecelendirmeler gösteriliyor.';

  @override
  String get couldNotRefreshRatings =>
      'Sunucudan derecelendirmeler yenilenemedi. Kaydedilen derecelendirmeler gösteriliyor.';

  @override
  String get enablePinCode => 'PIN Kodunu Etkinleştir';

  @override
  String get requirePinToAccess => 'Hesabınıza erişmek için PIN isteyin';

  @override
  String get changePin => 'PIN\'i değiştir';

  @override
  String get setNewPinCode => 'Yeni bir PIN kodu belirleyin';

  @override
  String get removePin => 'PIN\'i kaldır';

  @override
  String get removePinProtection => 'PIN kodu korumasını kaldır';

  @override
  String get screensaver => 'Ekran Koruyucu';

  @override
  String get inAppScreensaver => 'Uygulama İçi Ekran Koruyucu';

  @override
  String get enableBuiltInScreensaver =>
      'Yerleşik ekran koruyucuyu etkinleştirin';

  @override
  String get mode => 'Mod';

  @override
  String get libraryArt => 'Kütüphane Görselleri';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Saat';

  @override
  String get timeout => 'Zaman aşımı';

  @override
  String minutesShort(int minutes) {
    return '$minutes dk';
  }

  @override
  String get dimmingLevel => 'Karartma Seviyesi';

  @override
  String get maxAgeRating => 'Maksimum Yaş Derecelendirmesi';

  @override
  String get any => 'Herhangi';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Yaş Derecelendirmesi Gerektir';

  @override
  String get onlyShowRatedContent =>
      'Yalnızca derecelendirilmiş içeriği göster';

  @override
  String get showClock => 'Saati Göster';

  @override
  String get displayClockDuringScreensaver =>
      'Ekran koruyucu sırasında saati göster';

  @override
  String get clockModeStatic => 'Statik';

  @override
  String get clockModeBouncing => 'Zıplayan';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Eleştirmenler)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Seyirci)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (Kullanıcı)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Topluluk Puanı';

  @override
  String get ratings => 'Puanlar';

  @override
  String get additionalRatings => 'Ek Derecelendirmeler';

  @override
  String get showMdbListAndTmdbRatings => 'MDBList ve TMDB puanlarını göster';

  @override
  String get ratingLabels => 'Puan Etiketleri';

  @override
  String get showLabelsNextToIcons =>
      'Puan simgelerinin yanında etiketleri göster';

  @override
  String get ratingBadges => 'Puan Rozetleri';

  @override
  String get showDecorativeBadges =>
      'Puanların arkasında dekoratif rozetler göster';

  @override
  String get episodeRatings => 'Bölüm Puanları';

  @override
  String get showRatingsOnEpisodes =>
      'Ayrı bölümlerdeki derecelendirmeleri göster';

  @override
  String get ratingSources => 'Derecelendirme Kaynakları';

  @override
  String get ratingSourcesDescription =>
      'Uygulama genelinde gösterilen puan kaynaklarını etkinleştirin ve yeniden sıralayın';

  @override
  String get pluginLabel => 'Moonbase Eklentisi';

  @override
  String get pluginDetected => 'Eklenti Algılandı';

  @override
  String get pluginNotDetected => 'Eklenti Algılanmadı';

  @override
  String get pluginDetectedDescription =>
      'Sunucu eklentisi algılandı. Eklenti ilk bulunduğunda senkronizasyon otomatik olarak etkinleştirilir.';

  @override
  String get pluginNotDetectedDescription =>
      'Sunucu eklentisi şu anda algılanmıyor. Yerel ayarlar hâlâ kayıtlı değerlerini veya yerleşik varsayılanları kullanır.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nSürüm: $version';
  }

  @override
  String get availableServices => 'Mevcut Hizmetler';

  @override
  String get serverPluginSync => 'Sunucu Eklenti Senkronizasyonu';

  @override
  String get syncSettingsWithPlugin =>
      'Ayarları sunucu eklentisiyle senkronize edin';

  @override
  String get whatSyncControls => 'Hangi senkronizasyon kontrolleri';

  @override
  String get syncControlsDescription =>
      'Senkronizasyon yalnızca eklenti destekli ayarların sunucuya aktarılıp aktarılmayacağını ve sunucudan çekilip çekilmeyeceğini kontrol eder. Profil seçimi ve profil senkronizasyon işlemleri, eklenti senkronizasyonu etkinleştirildiğinde Özelleştirme ayarlarında bulunur.';

  @override
  String get recentRequests => 'Son İstekler';

  @override
  String get recentlyAdded => 'Son Eklenenler';

  @override
  String get trending => 'Trend olan';

  @override
  String get popularMovies => 'Popüler Filmler';

  @override
  String get movieGenres => 'Film Türleri';

  @override
  String get upcomingMovies => 'Gelecek Filmler';

  @override
  String get studios => 'Stüdyolar';

  @override
  String get popularSeries => 'Popüler Diziler';

  @override
  String get seriesGenres => 'Dizi Türleri';

  @override
  String get upcomingSeries => 'Gelecek Diziler';

  @override
  String get networks => 'Yayıncılar';

  @override
  String get tags => 'Etiketler';

  @override
  String get genresAndTags => 'Türler ve Etiketler';

  @override
  String get seerrDiscoveryRows => 'Keşfet';

  @override
  String get yourWatchlist => 'İzleme Listen';

  @override
  String get resetRowsToDefaults => 'Satırları varsayılanlara sıfırla';

  @override
  String get enableSeerr => 'Keşfet\'i etkinleştir';

  @override
  String get showSeerrInNavigation =>
      'Gezinmede Keşfet\'i göster (sunucuda kurulması gerekir)';

  @override
  String get seerrUnavailable =>
      'Keşfet sunucuda kapalı olduğundan kullanılamıyor.';

  @override
  String get nsfwFilter => 'Hassas İçerik Filtresi';

  @override
  String get hideAdultContent =>
      'Sonuçlardaki yetişkinlere uygun içeriği gizle';

  @override
  String get seerrNotificationsSection => 'Bildirimler';

  @override
  String get seerrNotifyNewRequestsTitle => 'Yeni keşfet bildirimleri';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Birisi talep gönderdiğinde bana bildirim gönder';

  @override
  String get seerrNotifyLibraryAddedTitle => 'İstek güncellemeleri';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Onaylandı, reddedildi ve kütüphanenize eklendi';

  @override
  String get seerrNotifyIssuesTitle => 'Sorun Güncellemeleri';

  @override
  String get seerrNotifyIssuesSubtitle => 'Yeni sorunlar, yanıtlar ve çözümler';

  @override
  String get seerrNotifyNewMediaTitle => 'Yeni medya eklendi';

  @override
  String get seerrNotifyNewMediaSubtitle =>
      'Kütüphaneye eklenen tüm yeni içerikler';

  @override
  String loggedInAs(String username) {
    return '$username olarak oturum açıldı';
  }

  @override
  String get discoverRows => 'Keşfet Sayfası';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Keşfet sayfasında gösterilecek satırları seçin. Yeniden sıralamak için sürükleyin. Sıralamanız diğer cihazlarınızda da geçerli olur.';

  @override
  String get discoverRowsDescription =>
      'Keşfet sayfasında gösterilecek satırları seçin. Yeniden sıralamak için sürükleyin.';

  @override
  String get enabled => 'Etkin';

  @override
  String get hidden => 'Gizli';

  @override
  String get aboutTitle => 'Hakkında';

  @override
  String versionValue(String version) {
    return 'Sürüm $version';
  }

  @override
  String get openSourceLicenses => 'Açık Kaynak Lisansları';

  @override
  String get sourceCode => 'Kaynak Kodu';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Güncellemeleri Şimdi Kontrol Edin';

  @override
  String get checksLatestDesktopRelease =>
      'Bu platform için en son masaüstü sürümünü kontrol eder';

  @override
  String get youAreUpToDate => 'Güncelsiniz.';

  @override
  String get couldNotCheckForUpdates =>
      'Güncellemeler şu anda kontrol edilemiyor.';

  @override
  String get noCompatibleUpdate =>
      'Bu platform için uyumlu bir güncelleme paketi bulunamadı.';

  @override
  String get updateChecksNotSupported =>
      'Güncelleme kontrolleri bu platformda desteklenmiyor.';

  @override
  String get updateNotificationsDisabled =>
      'Güncelleme bildirimleri devre dışı bırakıldı.';

  @override
  String get pleaseWaitBeforeChecking =>
      'Tekrar kontrol etmeden önce lütfen bekleyin.';

  @override
  String get latestUpdateAlreadyShown => 'En son güncelleme zaten gösterildi.';

  @override
  String get updateAvailable => 'Güncelleme mevcut.';

  @override
  String updateAvailableVersion(String version) {
    return 'Güncelleme mevcut: v$version';
  }

  @override
  String get updateNotifications => 'Bildirimleri Güncelle';

  @override
  String get showWhenUpdatesAvailable =>
      'Güncellemelerin ne zaman mevcut olduğunu göster';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Mevcut';
  }

  @override
  String get readReleaseNotes => 'Sürüm Notlarını Okuyun';

  @override
  String get downloadingUpdate => 'Güncelleme indiriliyor…';

  @override
  String get updateDownloadFailed =>
      'Güncelleme indirme işlemi başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get openReleasesPage => 'Sürümler Sayfasını Aç';

  @override
  String get navigation => 'Menü';

  @override
  String get watchedIndicatorsBackdrops => 'İzlendi İşaretleri, Arka Planlar';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Odaklanma rengi, izlenen göstergeler, arka planlar';

  @override
  String get navbarStyleToolbarAppearance =>
      'Gezinme çubuğu stili, araç çubuğu düğmeleri, görünüm';

  @override
  String get reorderToggleHomeRows =>
      'Hem kütüphane hem de harici kaynaklı ana sayfa satırlarını yeniden sıralayın ve açıp kapatın';

  @override
  String get featuredContentAppearance => 'Öne çıkan içerik, görünüm';

  @override
  String get posterSizeImageTypeFolderView =>
      'Poster boyutu, resim türü, klasör görünümü';

  @override
  String get mdbListTmdbRatingSources =>
      'MDBList, TMDB ve derecelendirme kaynakları';

  @override
  String get storageLimit => 'Depolama Sınırı';

  @override
  String get noLimit => 'Sınır yok';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Görsel önbelleği sınırı';

  @override
  String get clearImageCache => 'Görsel önbelleğini temizle';

  @override
  String get imageCacheCleared => 'Görsel önbelleği temizlendi';

  @override
  String get clear => 'Temizle';

  @override
  String get browse => 'Göz at';

  @override
  String get seerr => 'Keşfet';

  @override
  String get noResults => 'Sonuç yok';

  @override
  String get seerrAvailableStatus => 'Mevcut';

  @override
  String get seerrRequestedStatus => 'İstendi';

  @override
  String get seerrDownloading => 'İndiriliyor';

  @override
  String seerrDownloadingSize(String done, String total) {
    return 'İndiriliyor · $done / $total';
  }

  @override
  String seerrDownloadedOfTotal(String done, String total) {
    return '$done / $total';
  }

  @override
  String seerrPercentValue(int percent) {
    return '%$percent';
  }

  @override
  String seerrDownloadingPercent(int percent) {
    return 'İndiriliyor · %$percent';
  }

  @override
  String get seerrImportingStatus => 'İçe Aktarılıyor';

  @override
  String itemsCount(int count) {
    return '$count Öğe';
  }

  @override
  String get seerrSettings => 'Keşfet Ayarları';

  @override
  String get requestMore => 'Daha Fazla Talep Et';

  @override
  String get requestMore4k => '4K Olarak Daha Fazla İste';

  @override
  String get request => 'İste';

  @override
  String get request4k => '4K İste';

  @override
  String get requested4k => '4K İstendi';

  @override
  String get cancelRequest => 'İsteği İptal Et';

  @override
  String get cancelRequest4k => '4K İsteğini İptal Et';

  @override
  String get playInMoonfin => 'Moon TV\'da oynat';

  @override
  String requestedByName(String name) {
    return '$name tarafından istendi';
  }

  @override
  String get manageRequests => 'İstekleri Yönet';

  @override
  String get watchlist => 'İzleme Listesi';

  @override
  String get onWatchlist => 'İzleme Listesinde';

  @override
  String get approve => 'Onayla';

  @override
  String get declineAction => 'Reddet';

  @override
  String get similar => 'Benzer';

  @override
  String get recommendations => 'Öneriler';

  @override
  String cancelRequestForTitle(String title) {
    return '\"$title\" isteği iptal edilsin mi?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return '\"$title\" için yapılan $count istek iptal edilsin mi?';
  }

  @override
  String get keep => 'Sakla';

  @override
  String get itemNotFoundInLibrary => 'Öğe Moon TV kitaplığınızda bulunamadı';

  @override
  String get errorSearchingLibrary => 'Kitaplık aranırken hata oluştu';

  @override
  String budgetAmount(String amount) {
    return 'Bütçe: $amount \$';
  }

  @override
  String revenueAmount(String amount) {
    return 'Hasılat: $amount \$';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'İste $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return '4K $type İste';
  }

  @override
  String get submitRequest => 'Talebi Gönder';

  @override
  String get allSeasons => 'Tüm Sezonlar';

  @override
  String get seerrSeriesContinuing =>
      'Dizi Devam Ediyor · Gelecek Sezonlar Talep Edilebilir';

  @override
  String get advancedOptions => 'Gelişmiş Seçenekler';

  @override
  String get noServiceServersConfigured =>
      'Hiçbir hizmet sunucusu yapılandırılmadı';

  @override
  String get server => 'Sunucu';

  @override
  String get qualityProfile => 'Kalite Profili';

  @override
  String get rootFolder => 'Kök Klasör';

  @override
  String get showMore => 'Daha Fazla Göster';

  @override
  String get appearances => 'Rol aldığı yapımlar';

  @override
  String get crewSection => 'Ekip';

  @override
  String ageValue(int age) {
    return 'yaş $age';
  }

  @override
  String get noRequests => 'Talep yok';

  @override
  String get pendingStatus => 'Bekleniyor';

  @override
  String get declinedStatus => 'Reddedildi';

  @override
  String get partiallyAvailable => 'Kısmen Mevcut';

  @override
  String get downloadingStatus => 'İndiriliyor';

  @override
  String get approvedStatus => 'Onaylı';

  @override
  String get notRequestedStatus => 'Talep Edilmedi';

  @override
  String get blocklistedStatus => 'Engellenenler listesinde';

  @override
  String get deletedStatus => 'Silindi';

  @override
  String get failedStatus => 'Başarısız Oldu';

  @override
  String get processingStatus => 'İşleniyor';

  @override
  String modifiedByName(String name) {
    return '$name tarafından değiştirildi';
  }

  @override
  String get completedStatus => 'Tamamlandı';

  @override
  String get requestErrorDuplicate => 'Bu içerik zaten talep edilmiş';

  @override
  String get requestErrorQuota => 'İstek sınırına ulaşıldı';

  @override
  String get requestErrorBlocklisted => 'Bu içerik kara listede';

  @override
  String get requestErrorNoSeasons => 'Talep edilecek sezon kalmadı';

  @override
  String get requestErrorPermission =>
      'Bu talebi gerçekleştirmek için izniniz yok';

  @override
  String get seerrRequestsTitle => 'İstekler';

  @override
  String get seerrIssuesTitle => 'Sorunlar';

  @override
  String get sortNewest => 'En Yeni';

  @override
  String get sortLastModified => 'Son Düzenlenen';

  @override
  String get noIssues => 'Sorun Yok';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Kalan film talebi: $remaining / $limit';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Kalan sezon talebi: $remaining / $limit';
  }

  @override
  String partOfCollectionName(String name) {
    return '$name koleksiyonunun parçası';
  }

  @override
  String get viewCollection => 'Koleksiyonu Görüntüle';

  @override
  String get requestCollection => 'Koleksiyonu İste';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total film · $available mevcut';
  }

  @override
  String requestMoviesCount(int count) {
    return '$count film iste';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'İsteniyor: $current / $total…';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count film istendi';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return 'İstenen film: $ok / $total';
  }

  @override
  String get collectionAllRequested => 'Tüm filmler zaten mevcut veya istenmiş';

  @override
  String get reportIssue => 'Sorun Bildir';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Ses';

  @override
  String get whatsWrong => 'Sorun ne?';

  @override
  String get allEpisodes => 'Tüm Bölümler';

  @override
  String get episode => 'Bölüm';

  @override
  String get openStatus => 'Açık';

  @override
  String get resolvedStatus => 'Çözüldü';

  @override
  String get resolveAction => 'Çöz';

  @override
  String get reopenAction => 'Tekrar aç';

  @override
  String reportedByName(String name) {
    return '$name tarafından bildirildi';
  }

  @override
  String commentsCount(int count) {
    return '$count yorum';
  }

  @override
  String get addComment => 'Yorum ekle';

  @override
  String get deleteIssueConfirm => 'Sorun silinsin mi?';

  @override
  String get submitReport => 'Raporu Gönder';

  @override
  String get tmdbScore => 'TMDB Puanı';

  @override
  String get releaseDateLabel => 'Yayın tarihi';

  @override
  String get firstAirDateLabel => 'İlk Yayın Tarihi';

  @override
  String get revenueLabel => 'Hasılat';

  @override
  String get runtimeLabel => 'Süre';

  @override
  String get budgetLabel => 'Bütçe';

  @override
  String get originalLanguageLabel => 'Orijinal Dil';

  @override
  String get seasonsLabel => 'Sezonlar';

  @override
  String get episodesLabel => 'Bölümler';

  @override
  String get access => 'Erişim';

  @override
  String get add => 'Ekle';

  @override
  String get address => 'Adres';

  @override
  String get analytics => 'Analizler';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'İçerik';

  @override
  String get copy => 'Kopyala';

  @override
  String get create => 'Oluştur';

  @override
  String get disable => 'Devre dışı bırak';

  @override
  String get done => 'Bitti';

  @override
  String get edit => 'Düzenle';

  @override
  String get encoding => 'Kodlama';

  @override
  String get error => 'Hata';

  @override
  String get forward => 'İleri sar';

  @override
  String get general => 'Genel';

  @override
  String get go => 'Git';

  @override
  String get install => 'Kur';

  @override
  String get installed => 'Yüklendi';

  @override
  String get interval => 'Aralık';

  @override
  String get name => 'İsim';

  @override
  String get networking => 'Ağ Ayarları';

  @override
  String get next => 'Sonraki';

  @override
  String get path => 'Yol';

  @override
  String get paused => 'Duraklatıldı';

  @override
  String get permissions => 'İzinler';

  @override
  String get play => 'Oynat';

  @override
  String get pause => 'Duraklat';

  @override
  String get processing => 'İşleme';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Sağlayıcı';

  @override
  String get refresh => 'Yenile';

  @override
  String get remote => 'Kumanda';

  @override
  String get rename => 'Yeniden adlandır';

  @override
  String get revoke => 'Geri çek';

  @override
  String get role => 'Rol';

  @override
  String get root => 'Kök';

  @override
  String get run => 'Çalıştır';

  @override
  String get search => 'Ara';

  @override
  String get select => 'Seç';

  @override
  String get send => 'Gönder';

  @override
  String get sessions => 'Oturumlar';

  @override
  String get set => 'Ayarla';

  @override
  String get status => 'Durum';

  @override
  String get stop => 'Durdur';

  @override
  String get streaming => 'Akış';

  @override
  String get time => 'Zaman';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Kaldır';

  @override
  String get up => 'Yukarı';

  @override
  String get update => 'Güncelleme';

  @override
  String get upload => 'Yükle';

  @override
  String get unmute => 'Sesini aç';

  @override
  String get mute => 'Sessize al';

  @override
  String get branding => 'Markalaşma';

  @override
  String get adminDrawerDashboard => 'Kontrol Paneli';

  @override
  String get adminDrawerAnalytics => 'Analizler';

  @override
  String get adminDrawerSettings => 'Ayarlar';

  @override
  String get adminDrawerBranding => 'Markalaşma';

  @override
  String get adminDrawerUsers => 'Kullanıcılar';

  @override
  String get adminDrawerLibraries => 'Kütüphaneler';

  @override
  String get adminDrawerDisplay => 'Görünüm';

  @override
  String get adminDrawerMetadata => 'Meta Veri';

  @override
  String get adminDrawerNfo => 'NFO Ayarları';

  @override
  String get adminDrawerTranscoding => 'Kod dönüştür';

  @override
  String get adminDrawerResume => 'Devam et';

  @override
  String get adminDrawerStreaming => 'Akış';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Cihazlar';

  @override
  String get adminDrawerActivity => 'Etkinlik';

  @override
  String get adminDrawerNetworking => 'Ağ oluşturma';

  @override
  String get adminDrawerApiKeys => 'API Anahtarları';

  @override
  String get adminDrawerBackups => 'Yedeklemeler';

  @override
  String get adminDrawerLogs => 'Günlükler';

  @override
  String get adminDrawerScheduledTasks => 'Zamanlanmış Görevler';

  @override
  String get adminDrawerPlugins => 'Eklentiler';

  @override
  String get adminDrawerRepositories => 'Depolar';

  @override
  String get adminDrawerLiveTv => 'Canlı TV';

  @override
  String get adminExitTooltip => 'Yöneticiden çık';

  @override
  String get adminDashboardLoadFailed => 'Kontrol paneli yüklenemedi';

  @override
  String get adminMediaOverview => 'Medyaya Genel Bakış';

  @override
  String get adminMediaTotalsError => 'Sunucu medya toplamları yüklenemedi.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Bu sunucuda ne kadar içerik olduğuna dair hızlı bir okuma.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return '$count eklenti güncellemesi mevcut';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Yeniden başlatılması gereken $count eklenti var';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return '$count zamanlanmış görev başarısız oldu';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Son uyarı/hata kayıtları:$count';
  }

  @override
  String get analyticsMediaDistribution => 'Medya Dağıtımı';

  @override
  String get analyticsVideoCodecs => 'Video Kodekleri';

  @override
  String get analyticsAudioCodecs => 'Ses Kodekleri';

  @override
  String get analyticsContainers => 'Kapsayıcılar';

  @override
  String get analyticsTopGenres => 'En Popüler Türler';

  @override
  String get analyticsReleaseYears => 'Yayın Yılları';

  @override
  String get analyticsContentRatings => 'İçerik Derecelendirmeleri';

  @override
  String get analyticsRuntimeBuckets => 'Süre Grupları';

  @override
  String get analyticsFileFormats => 'Dosya Formatları';

  @override
  String get analyticsNoData => 'Mevcut Veri Yok.';

  @override
  String get adminServerInfo => 'Sunucu Bilgileri';

  @override
  String get adminRestartPending => 'Yeniden Başlatma Bekleniyor';

  @override
  String get adminServerPaths => 'Sunucu Yolları';

  @override
  String get adminServerActions => 'Sunucu Eylemleri';

  @override
  String get adminRestartServer => 'Sunucuyu Yeniden Başlat';

  @override
  String get adminShutdownServer => 'Sunucuyu Kapat';

  @override
  String get adminScanLibraries => 'Kitaplıkları Tara';

  @override
  String get adminLibraryScanStarted => 'Kitaplık taraması başlatıldı';

  @override
  String errorGeneric(String error) {
    return 'Hata: $error';
  }

  @override
  String get adminServerRebootInProgress =>
      'Sunucu yeniden başlatma işlemi devam ediyor';

  @override
  String get adminServerRebootMessage =>
      'Sunucu yeniden başlatılıyor, lütfen Moon TV\'i yeniden başlatın';

  @override
  String get adminActiveSessions => 'Aktif Oturumlar';

  @override
  String get adminSessionsLoadFailed => 'Oturumlar yüklenemedi';

  @override
  String get adminNoActiveSessions => 'Aktif oturum yok';

  @override
  String get adminRecentActivity => 'Son Etkinlik';

  @override
  String get adminNoRecentActivity => 'Yakın zamanda etkinlik yok';

  @override
  String adminCommandFailed(String error) {
    return 'Komut başarısız oldu:$error';
  }

  @override
  String get adminSendMessage => 'Mesaj Gönder';

  @override
  String get adminMessageTextHint => 'Mesaj metni';

  @override
  String get adminSetVolume => 'Sesi Ayarla';

  @override
  String get sessionPrev => 'Önceki';

  @override
  String get sessionRewind => 'Geri sarma';

  @override
  String get sessionForward => 'İleri sar';

  @override
  String get sessionNext => 'Sonraki';

  @override
  String get sessionVolumeDown => 'Ses –';

  @override
  String get sessionVolumeUp => 'Ses +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Şimdi Oynuyor';

  @override
  String get volume => 'Ses düzeyi';

  @override
  String get actions => 'Eylemler';

  @override
  String get videoCodec => 'Video Kodeki';

  @override
  String get audioCodec => 'Ses Kodeki';

  @override
  String get hwAccel => 'Donanım Hızlandırma';

  @override
  String get completion => 'Tamamlama';

  @override
  String get direct => 'Doğrudan';

  @override
  String get adminDisconnect => 'Bağlantıyı kes';

  @override
  String get failedToLoad => 'Yüklenemedi';

  @override
  String get adminClearDates => 'Tarihleri temizle';

  @override
  String get adminActivitySeverityAll => 'Tüm Dereceler';

  @override
  String get adminActivityDateRange => 'Zaman Aralığı';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Etkinlik günlüğü yüklenemedi:$error';
  }

  @override
  String get adminNoActivityEntries => 'Etkinlik girişi yok';

  @override
  String get adminEditDeviceName => 'Cihaz Adını Düzenle';

  @override
  String get adminCustomName => 'Özel Ad';

  @override
  String get adminDeviceNameUpdated => 'Cihaz adı güncellendi';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Cihaz güncellenemedi:$error';
  }

  @override
  String get adminDeleteDevice => 'Cihazı Sil';

  @override
  String get adminDeviceDeleted => 'Cihaz silindi';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Cihaz silinemedi: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return '\'$name\' cihazı kaldırılsın mı? Kullanıcının bu cihazda tekrar oturum açması gerekecektir.';
  }

  @override
  String get adminDeleteAllDevices => 'Tüm cihazları sil';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return '$count cihaz kaldırılsın mı? Etkilenen kullanıcıların tekrar oturum açması gerekecektir. Mevcut cihazınız bu durumdan etkilenmez.';
  }

  @override
  String get adminDevicesDeletedAll => 'Cihazlar silindi';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Bazı cihazlar kaldırıldı; $count cihaz kaldırılamadı.';
  }

  @override
  String get adminDevicesLoadFailed => 'Cihazlar yüklenemedi';

  @override
  String get adminSearchDevices => 'Cihazları arayın';

  @override
  String get adminThisDevice => 'Bu Cihaz';

  @override
  String get adminEditName => 'Adı Düzenle';

  @override
  String get adminLibrariesLoadFailed => 'Kitaplıklar yüklenemedi';

  @override
  String get adminNoLibraries => 'Hiçbir kitaplık yapılandırılmadı';

  @override
  String get adminScanAllLibraries => 'Tüm Kütüphaneleri Tara';

  @override
  String get adminAddLibrary => 'Kitaplık Ekle';

  @override
  String adminScanFailed(String error) {
    return 'Tarama başlatılamadı: $error';
  }

  @override
  String get adminRenameLibrary => 'Kitaplığı Yeniden Adlandır';

  @override
  String get adminNewName => 'Yeni isim';

  @override
  String adminLibraryRenamed(String name) {
    return 'Kitaplık adı \"$name\" olarak değiştirildi';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Yeniden adlandırılamadı: $error';
  }

  @override
  String get adminDeleteLibrary => 'Kitaplığı Sil';

  @override
  String adminLibraryDeleted(String name) {
    return '\"$name\" kitaplığı silindi';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Kitaplık silinemedi: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Yol eklenemedi: $error';
  }

  @override
  String get adminRemovePath => 'Yolu Kaldır';

  @override
  String adminRemovePathConfirm(String path) {
    return '\"$path\" yolu bu kitaplıktan kaldırılsın mı?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Yol kaldırılamadı: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Kitaplık seçenekleri kaydedildi';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Seçenekler kaydedilemedi: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Kitaplık yüklenemedi';

  @override
  String get adminNoMediaPaths => 'Hiçbir medya yolu yapılandırılmadı';

  @override
  String get adminAddPath => 'Yol Ekle';

  @override
  String get adminBrowseFilesystem => 'Sunucu dosya sistemine göz atın:';

  @override
  String get adminSaveOptions => 'Kaydetme Seçenekleri';

  @override
  String get adminPreferredMetadataLanguage => 'Tercih edilen meta veri dili';

  @override
  String get adminMetadataLanguageHint => 'Örn. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Meta veri ülke kodu';

  @override
  String get adminMetadataCountryHint => 'Örn. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Yollar';

  @override
  String get adminLibraryTabOptions => 'Seçenekler';

  @override
  String get adminLibraryTabDownloaders => 'İndiriciler';

  @override
  String get adminLibMetadataSavers => 'Meta Veri Kaydediciler';

  @override
  String get adminLibSubtitleDownloaders => 'Altyazı indiriciler';

  @override
  String get adminLibLyricDownloaders => 'Şarkı sözü indiriciler';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Meta Veri İndiriciler: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Görsel İndiriciler: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Bu sunucu, bu kütüphane türü için hiçbir indirici sunmuyor.';

  @override
  String get adminLibrarySectionGeneral => 'Genel';

  @override
  String get adminLibrarySectionMetadata => 'Meta Veri';

  @override
  String get adminLibrarySectionEmbedded => 'Gömülü bilgi';

  @override
  String get adminLibrarySectionSubtitles => 'Altyazılar';

  @override
  String get adminLibrarySectionImages => 'Görseller';

  @override
  String get adminLibrarySectionSeries => 'Diziler';

  @override
  String get adminLibrarySectionMusic => 'Müzik';

  @override
  String get adminLibrarySectionMovies => 'Filmler';

  @override
  String get adminLibRealtimeMonitor => 'Gerçek zamanlı izlemeyi etkinleştir';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Dosya değişikliklerini algıla ve otomatik olarak işle.';

  @override
  String get adminLibArchiveMediaFiles => 'Arşivleri medya dosyası olarak işle';

  @override
  String get adminLibEnablePhotos => 'Görselleri görüntüle';

  @override
  String get adminLibSaveLocalMetadata =>
      'Görselleri medya klasörlerine kaydet';

  @override
  String get adminLibRefreshInterval => 'Otomatik Meta Veri Yenileme';

  @override
  String get adminLibRefreshNever => 'Asla';

  @override
  String get adminLibDefault => 'Varsayılan';

  @override
  String get adminLibDisplayTitle => 'Görünüm';

  @override
  String get adminLibDisplaySection => 'Kütüphane görünümü';

  @override
  String get adminLibFolderView =>
      'Medya klasörlerini olduğu gibi görmek için bir klasör görünümü görüntüle';

  @override
  String get adminLibSpecialsInSeasons =>
      'Özel bölümleri yayınlandıkları sezonların içinde göster';

  @override
  String get adminLibGroupMovies => 'Filmleri koleksiyonlar halinde grupla';

  @override
  String get adminLibGroupShows => 'Dizileri koleksiyonlar halinde grupla';

  @override
  String get adminLibExternalSuggestions =>
      'Önerilerde harici içerikleri göster';

  @override
  String get adminLibDateAddedSection => 'Eklenme Tarihi Davranışı';

  @override
  String get adminLibDateAddedLabel => 'Eklenme tarihini şuradan al';

  @override
  String get adminLibDateAddedImport => 'Kütüphaneye taranma tarihi';

  @override
  String get adminLibDateAddedFile => 'Dosyanın oluşturulma tarihi';

  @override
  String get adminLibMetadataTitle => 'Meta Veri ve Görseller';

  @override
  String get adminLibMetadataLangSection => 'Tercih edilen meta veri dili';

  @override
  String get adminLibChaptersSection => 'Bölümler';

  @override
  String get adminLibDummyChapterDuration => 'Yapay bölüm süresi (saniye)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Bölüm bilgisi olmayan medyalar için oluşturulacak bölümlerin süresi. Devre dışı bırakmak için 0 olarak ayarlayın.';

  @override
  String get adminLibChapterImageResolution => 'Bölüm görsel çözünürlüğü';

  @override
  String get adminLibNfoTitle => 'NFO Ayarları';

  @override
  String get adminLibNfoHelp =>
      'NFO meta verileri Kodi ve benzeri istemcilerle uyumludur. Ayarlar, NFO meta verilerini kaydeden tüm kütüphaneler için geçerlidir.';

  @override
  String get adminLibKodiUser =>
      'İzlenme verileri NFO dosyalarına kaydedilecek kullanıcı';

  @override
  String get adminLibSaveImagePaths =>
      'Görsel yollarını NFO dosyalarının içine kaydet';

  @override
  String get adminLibPathSubstitution =>
      'NFO görsel yolları için yol değiştirmeyi etkinleştir';

  @override
  String get adminLibExtraThumbs =>
      'Extrafanart görsellerini bir extrathumbs klasörüne kopyala';

  @override
  String get adminLibNone => 'Hiçbiri';

  @override
  String adminLibRefreshDays(int days) {
    return '$days gün';
  }

  @override
  String get adminLibEmbeddedTitles => 'Gömülü başlıkları kullan';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Ekstralar için gömülü başlıkları kullan';

  @override
  String get adminLibEmbeddedEpisodeInfos => 'Gömülü bölüm bilgilerini kullan';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Gömülü altyazılara izin ver';

  @override
  String get adminLibEmbeddedAllowAll => 'Tümüne izin ver';

  @override
  String get adminLibEmbeddedAllowText => 'Sadece yazı';

  @override
  String get adminLibEmbeddedAllowImage => 'Sadece görsel';

  @override
  String get adminLibEmbeddedAllowNone => 'Hiçbiri';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Gömülü altyazı varsa indirmeyi atla';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Ses izi indirme diliyle eşleşiyorsa indirmeyi atla';

  @override
  String get adminLibRequirePerfectMatch =>
      'Birebir altyazı eşleşmesi zorunlu olsun';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Altyazıları medya klasörlerine kaydet';

  @override
  String get adminLibChapterImageExtraction => 'Bölüm görsellerini ayıkla';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Kütüphane taraması sırasında bölüm görsellerini ayıkla';

  @override
  String get adminLibTrickplayExtraction =>
      'Trickplay görsel ayıklamayı etkinleştir';

  @override
  String get adminLibTrickplayDuringScan =>
      'Kütüphane taraması sırasında trickplay görsellerini ayıkla';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Trickplay görsellerini medya klasörlerine kaydet';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Birden fazla klasöre dağılmış dizileri otomatik olarak birleştir';

  @override
  String get adminLibSeasonZeroName => '0. Sezon görünen adı';

  @override
  String get adminLibLufsScan =>
      'Ses normalleştirme için LUFS taramasını etkinleştir';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Standart dışı sanatçı etiketlerini tercih et';

  @override
  String get adminLibAutoAddToCollection =>
      'Filmleri koleksiyonlara otomatik olarak ekle';

  @override
  String get adminLibraryNameRequired => 'Kitaplık adı gerekli';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Kitaplık oluşturulamadı: $error';
  }

  @override
  String get adminLibraryName => 'Kütüphane Adı';

  @override
  String get adminSelectedPaths => 'Seçilen Yollar:';

  @override
  String get adminNoPathsAdded => 'Yol eklenmedi (daha sonra eklenebilir)';

  @override
  String get adminCreateLibrary => 'Kütüphane Oluştur';

  @override
  String get paths => 'Yollar:';

  @override
  String get adminDisableUser => 'Kullanıcıyı Devre Dışı Bırak';

  @override
  String get adminEnableUser => 'Kullanıcıyı Etkinleştir';

  @override
  String adminDisableUserConfirm(String name) {
    return '\"$name\" kullanıcısı devre dışı bırakılsın mı? Giriş yapamayacaklar.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return '\"$name\" kullanıcısı etkinleştirilsin mı? Tekrar giriş yapabilecekler.';
  }

  @override
  String adminUserDisabled(String name) {
    return '\"$name\" kullanıcısı devre dışı bırakıldı';
  }

  @override
  String adminUserEnabled(String name) {
    return '\"$name\" kullanıcısı etkinleştirildi';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Kullanıcı politikası güncellenemedi: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Kullanıcılar yüklenemedi';

  @override
  String get adminSearchUsers => 'Kullanıcıları ara';

  @override
  String get adminEditUser => 'Kullanıcıyı Düzenle';

  @override
  String get adminAddUser => 'Kullanıcı Ekle';

  @override
  String adminUserCreateFailed(String error) {
    return 'Kullanıcı oluşturulamadı: $error';
  }

  @override
  String get adminCreateUser => 'Kullanıcı Oluştur';

  @override
  String get adminPasswordOptional => 'Şifre (isteğe bağlı)';

  @override
  String get adminUsernameRequired => 'Kullanıcı adı boş olamaz';

  @override
  String get adminNoProfileChanges => 'Kaydedilecek profil değişikliği yok';

  @override
  String get adminProfileSaved => 'Profil kaydedildi';

  @override
  String adminSaveFailed(String error) {
    return 'Kaydedilemedi: $error';
  }

  @override
  String get adminPermissionsSaved => 'İzinler kaydedildi';

  @override
  String get adminPasswordsMismatch => 'Şifreler eşleşmiyor';

  @override
  String adminFailed(String error) {
    return 'Başarısız oldu: $error';
  }

  @override
  String get adminUserLoadFailed => 'Kullanıcı yüklenemedi';

  @override
  String get adminBackToUsers => 'Kullanıcılara Geri Dön';

  @override
  String get adminSaveProfile => 'Profili Kaydet';

  @override
  String get adminDeleteUser => 'Kullanıcıyı Sil';

  @override
  String get admin => 'Yönetici';

  @override
  String get adminFullAccessWarning =>
      'Yöneticilerin sunucuya tam erişimi vardır. Dikkatli bir şekilde verin.';

  @override
  String get administrator => 'Yönetici';

  @override
  String get adminHiddenUser => 'Gizli kullanıcı';

  @override
  String get disabled => 'Devre dışı';

  @override
  String get adminAllowMediaPlayback => 'Medya oynatmaya izin ver';

  @override
  String get adminAllowAudioTranscoding => 'Ses kod dönüştürmesine izin ver';

  @override
  String get adminAllowVideoTranscoding => 'Video kod dönüştürmeye izin ver';

  @override
  String get adminAllowRemuxing => 'Yeniden düzenlemeye izin ver';

  @override
  String get adminForceRemoteTranscoding =>
      'Uzak kaynak kod dönüştürmesini zorla';

  @override
  String get adminAllowContentDeletion => 'İçeriğin silinmesine izin ver';

  @override
  String get adminAllowContentDownloading => 'İçerik indirmeye izin ver';

  @override
  String get adminAllowPublicSharing => 'Herkese açık paylaşıma izin ver';

  @override
  String get adminAllowRemoteControl =>
      'Diğer kullanıcıların uzaktan kontrolüne izin ver';

  @override
  String get adminAllowSharedDeviceControl =>
      'Paylaşılan cihaz kontrolüne izin ver';

  @override
  String get adminAllowRemoteAccess => 'Uzaktan erişime izin ver';

  @override
  String get adminRemoteBitrateLimit => 'Uzak istemci bit hızı sınırı (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Sınırsız olarak boş bırakın';

  @override
  String get adminMaxActiveSessions => 'Maksimum aktif oturum';

  @override
  String get adminAllowLiveTvAccess => 'Canlı TV erişimine izin ver';

  @override
  String get adminAllowLiveTvManagement => 'Canlı TV yönetimine izin ver';

  @override
  String get adminAllowCollectionManagement => 'Koleksiyon yönetimine izin ver';

  @override
  String get adminAllowSubtitleManagement => 'Altyazı yönetimine izin ver';

  @override
  String get adminAllowLyricManagement => 'Şarkı sözü yönetimine izin ver';

  @override
  String get adminSavePermissions => 'İzinleri Kaydet';

  @override
  String get adminEnableAllLibraryAccess =>
      'Tüm kitaplıklara erişimi etkinleştir';

  @override
  String get adminSaveAccess => 'Erişimi Kaydet';

  @override
  String get adminChangePassword => 'Şifre değiştir';

  @override
  String get adminNewPassword => 'Yeni Şifre';

  @override
  String get adminConfirmPassword => 'Şifreyi Onayla';

  @override
  String get adminSetPassword => 'Şifreyi Ayarla';

  @override
  String get adminResetPassword => 'Şifreyi Sıfırla';

  @override
  String get adminPasswordReset => 'Şifre sıfırlama';

  @override
  String get adminPasswordUpdated => 'Şifre güncellendi';

  @override
  String get adminUserSettings => 'Kullanıcı Ayarları';

  @override
  String get adminLibraryAccess => 'Kütüphane Erişimi';

  @override
  String get adminDeviceAndChannelAccess => 'Cihaz ve Kanal Erişimi';

  @override
  String get adminEnableAllDevices => 'Tüm cihazlara erişimi etkinleştirin';

  @override
  String get adminEnableAllChannels => 'Tüm kanallara erişimi etkinleştir';

  @override
  String get adminParentalControl => 'Ebeveyn Kontrolü';

  @override
  String get adminMaxParentalRating =>
      'İzin verilen en yüksek ebeveyn derecelendirmesi';

  @override
  String get adminMaxParentalRatingHint =>
      'Bu derecelendirmenin üzerindeki içerikler bu kullanıcıdan gizlenecektir.';

  @override
  String get adminParentalRatingNone => 'Hiçbiri';

  @override
  String get adminBlockUnratedItems =>
      'Derecelendirme bilgisi olmayan veya tanınmayan içerikleri engelle';

  @override
  String get adminUnratedBook => 'Kitaplar';

  @override
  String get adminUnratedChannelContent => 'Kanallar';

  @override
  String get adminUnratedLiveTvChannel => 'Canlı TV';

  @override
  String get adminUnratedMovie => 'Filmler';

  @override
  String get adminUnratedMusic => 'Müzik';

  @override
  String get adminUnratedTrailer => 'Fragmanlar';

  @override
  String get adminUnratedSeries => 'Diziler';

  @override
  String get adminAccessSchedules => 'Erişim Programları';

  @override
  String get adminAccessSchedulesHint =>
      'Erişime yalnızca aşağıdaki programlanan saatlerde izin verilir. Herhangi bir program ayarlanmadığında erişim tüm gün serbesttir.';

  @override
  String get adminAddSchedule => 'Program Ekle';

  @override
  String get adminScheduleDay => 'Gün';

  @override
  String get adminScheduleStart => 'Başlangıç';

  @override
  String get adminScheduleEnd => 'Bitiş';

  @override
  String get adminDayEveryday => 'Her Gün';

  @override
  String get adminDayWeekday => 'Hafta içi';

  @override
  String get adminDayWeekend => 'Hafta Sonu';

  @override
  String get adminDaySunday => 'Pazar';

  @override
  String get adminDayMonday => 'Pazartesi';

  @override
  String get adminDayTuesday => 'Salı';

  @override
  String get adminDayWednesday => 'Çarşamba';

  @override
  String get adminDayThursday => 'Perşembe';

  @override
  String get adminDayFriday => 'Cuma';

  @override
  String get adminDaySaturday => 'Cumartesi';

  @override
  String get adminAllowedTags => 'Etiketlere izin ver';

  @override
  String get adminAllowedTagsHint =>
      'Yalnızca bu etiketlere sahip içerikler gösterilir. Tümüne izin vermek için boş bırakın.';

  @override
  String get adminBlockedTags => 'Engellenen Etiketler';

  @override
  String get adminBlockedTagsHint =>
      'Bu etiketlere sahip içerikler bu kullanıcıdan gizlenir.';

  @override
  String get adminAddTag => 'Etiket ekle';

  @override
  String get adminEnabledDevices => 'Aktif edilen cihazlar';

  @override
  String get adminEnabledChannels => 'Aktif edilen kanallar';

  @override
  String get adminAuthProvider => 'Kimlik doğrulama sağlayıcısı';

  @override
  String get adminPasswordResetProvider => 'Parola sıfırlama sağlayıcısı';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Kilitlenme öncesi maksimum hatalı giriş denemesi';

  @override
  String get adminLoginAttemptsHint =>
      'Varsayılan değer için 0, kilitlenmeyi devre dışı bırakmak için -1 yazın.';

  @override
  String get adminSyncPlayAccess => 'SyncPlay erişimi';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Grup oluşturulmasına ve katılımına izin ver';

  @override
  String get adminSyncPlayJoin => 'Gruplara katılmaya izin ver';

  @override
  String get adminSyncPlayNone => 'İzin yok';

  @override
  String get adminContentDeletionFolders =>
      'İçerik silme izni verilecek kaynaklar';

  @override
  String get adminResetPasswordWarning =>
      'Bu şifreyi kaldıracaktır. Kullanıcı şifreye ihtiyaç duymadan giriş yapabilecektir.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Sunucu yanıtı: HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return '$name öğesini silmek istediğinizden emin misiniz?';
  }

  @override
  String adminUserDeleted(String name) {
    return '\"$name\" kullanıcısı silindi';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Kullanıcı silinemedi: $error';
  }

  @override
  String get adminCreateApiKey => 'API Anahtarı Oluştur';

  @override
  String get adminAppName => 'Uygulama adı';

  @override
  String get adminApiKeyCreated => 'API Anahtarı Oluşturuldu';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Anahtar başarıyla oluşturuldu. Sunucu jetonu iade etmedi. Sunucu API anahtarlarını kontrol edin.';

  @override
  String get adminKeyCopied => 'Anahtar panoya kopyalandı';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Anahtar oluşturulamadı: $error';
  }

  @override
  String get adminKeyTokenMissing => 'Sunucu yanıtında anahtar belirteci eksik';

  @override
  String get adminRevokeApiKey => 'API Anahtarını İptal Et';

  @override
  String adminRevokeKeyConfirm(String name) {
    return '$name için anahtar iptal edilsin mi?';
  }

  @override
  String get adminApiKeyRevoked => 'API anahtarı iptal edildi';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Anahtar iptal edilemedi: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'API anahtarları yüklenemedi';

  @override
  String get adminApiKeysTitle => 'API Anahtarları';

  @override
  String get adminCreateKey => 'Anahtar Oluştur';

  @override
  String get adminNoApiKeys => 'API anahtarı bulunamadı';

  @override
  String get adminUnknownApp => 'Bilinmeyen Uygulama';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Jeton: $token\\nOluşturulma tarihi: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Yedek Oluştur';

  @override
  String get adminBackupInclude => 'Yedeğe nelerin dahil edileceğini seçin.';

  @override
  String get adminBackupDatabase => 'Veri tabanı';

  @override
  String get adminBackupDatabaseAlways => 'Her zaman dahil edilenler';

  @override
  String get adminBackupMetadata => 'Meta Veri';

  @override
  String get adminBackupSubtitles => 'Altyazılar';

  @override
  String get adminBackupTrickplay => 'Trickplay görselleri';

  @override
  String get adminCreatingBackup => 'Yedek oluşturuluyor…';

  @override
  String get adminBackupCreated => 'Yedekleme başarıyla oluşturuldu';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Yedek oluşturulamadı: $error';
  }

  @override
  String get adminBackupPathMissing => 'Sunucu yanıtında yedekleme yolu eksik';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Manifest yüklenemedi: $error';
  }

  @override
  String get adminConfirmRestore => 'Geri Yüklemeyi Onayla';

  @override
  String get adminRestoringBackup => 'Yedekleme geri yükleniyor…';

  @override
  String adminRestoreFailed(String error) {
    return 'Yedek geri yüklenemedi: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Yedeklemeler yüklenemedi';

  @override
  String get adminCreateBackup => 'Yedekleme Oluştur';

  @override
  String get adminNoBackups => 'Yedek bulunamadı';

  @override
  String get adminViewDetails => 'Ayrıntıları Görüntüle';

  @override
  String get restore => 'Geri Yükle';

  @override
  String get adminLogsLoadFailed => 'Sunucu günlükleri yüklenemedi';

  @override
  String get adminNoLogFiles => 'Günlük dosyası bulunamadı';

  @override
  String get adminLogCopied => 'Günlük panoya kopyalandı';

  @override
  String get adminSaveLogFile => 'Günlük dosyasını kaydet';

  @override
  String adminSavedTo(String path) {
    return '$path konumuna kaydedildi';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Dosya kaydedilemedi: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Dosya yüklenemedi: $fileName';
  }

  @override
  String get adminSearchInLog => 'Günlükte ara';

  @override
  String get adminNoMatchingLines => 'Eşleşen çizgi yok';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Görevler yüklenemedi: $error';
  }

  @override
  String get adminNoScheduledTasks => 'Zamanlanmış görev bulunamadı';

  @override
  String get adminNoTasksMatchFilter => 'Geçerli filtreyle eşleşen görev yok';

  @override
  String adminTaskStartFailed(String error) {
    return 'Görev başlatılamadı: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Görev durdurulamadı: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Görev yüklenemedi: $error';
  }

  @override
  String get adminRunNow => 'Şimdi Çalıştır';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Tetikleyici kaldırılamadı: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Tetikleyici eklenemedi: $error';
  }

  @override
  String get adminLastExecution => 'Son Yürütme';

  @override
  String get adminTriggers => 'Tetikleyiciler';

  @override
  String get adminAddTrigger => 'Tetikleyici Ekle';

  @override
  String get adminNoTriggers => 'Yapılandırılmış tetikleyici yok';

  @override
  String get adminTriggerType => 'Tetikleyici Türü';

  @override
  String get adminTimeLimit => 'Zaman sınırı (isteğe bağlı)';

  @override
  String get adminNoLimit => 'Sınır yok';

  @override
  String adminHours(String hours) {
    return '$hours saat';
  }

  @override
  String get adminDayOfWeek => 'Haftanın günü';

  @override
  String get adminSearchPlugins => 'Eklentileri ara…';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Eklenti durumu değiştirilemedi: $error';
  }

  @override
  String get adminUninstallPlugin => 'Eklentiyi Kaldır';

  @override
  String adminUninstallPluginConfirm(String name) {
    return '\"$name\" eklentisini kaldırmak istediğinize emin misiniz?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Eklenti kaldırılamadı: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Paket yüklenemedi: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Güncelleme yüklenemedi: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Eklentiler yüklenemedi: $error';
  }

  @override
  String get adminNoPluginsMatchSearch => 'Aramanızla eşleşen eklenti yok';

  @override
  String get adminNoPluginsInstalled => 'Hiçbir eklenti yüklü değil';

  @override
  String adminInstallUpdate(String version) {
    return 'Güncellemeyi yükle (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Katalog yüklenemedi: $error';
  }

  @override
  String get adminNoPackagesMatchSearch => 'Aramanızla eşleşen paket yok';

  @override
  String get adminNoPackagesAvailable => 'Mevcut paket yok';

  @override
  String get adminExperimentalIntegration => 'Deneysel Entegrasyon';

  @override
  String get adminExperimentalWarning =>
      'Eklenti ayarları entegrasyonu hala deneyseldir. Bazı ayar sayfaları doğru şekilde oluşturulmayabilir.';

  @override
  String get continueAction => 'Devam et';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" sunucu yeniden başlatıldıktan sonra kaldırılacak';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Kaldırılamadı: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return '\"$name\", v$version sürümüne güncelleniyor…';
  }

  @override
  String get adminMissingAuthToken =>
      'Ayarlar açılamıyor: Kimlik doğrulama jetonu eksik.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Eklenti yüklenemedi: $error';
  }

  @override
  String get adminPluginNotFound => 'Eklenti bulunamadı';

  @override
  String adminPluginVersion(String version) {
    return 'Sürüm $version';
  }

  @override
  String get adminEnablePlugin => 'Eklentiyi Etkinleştir';

  @override
  String get adminPluginSettingsPage => 'Eklenti ayarları sayfası';

  @override
  String get adminRevisionHistory => 'Revizyon Geçmişi';

  @override
  String get adminNoChangelog => 'Değişiklik günlüğü mevcut değil.';

  @override
  String get adminRemoveRepository => 'Depoyu Kaldır';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return '\"$name\" ögesini kaldırmak istediğinize emin misiniz?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Depolar kaydedilemedi: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Depolar yüklenemedi: $error';
  }

  @override
  String get adminRepositoryNameHint => 'Örn. Jellyfin Kararlı';

  @override
  String get adminRepositoryUrl => 'Depo URL\'si';

  @override
  String get adminAddEntry => 'Giriş ekle';

  @override
  String get adminInvalidUrl => 'Geçersiz URL';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Eklenti ayarları yüklenemedi: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return '$uri açılamadı';
  }

  @override
  String get adminOpenInBrowser => 'Tarayıcıda Aç';

  @override
  String get adminOpenExternally => 'Harici olarak aç';

  @override
  String get adminGeneralSettings => 'Genel Ayarlar';

  @override
  String get adminServerName => 'Sunucu adı';

  @override
  String get adminPreferredMetadataCountry => 'Tercih edilen meta veri ülkesi';

  @override
  String get adminCachePath => 'Önbellek yolu';

  @override
  String get adminMetadataPath => 'Meta veri yolu';

  @override
  String get adminLibraryScanConcurrency => 'Kitaplık taraması eşzamanlılığı';

  @override
  String get adminParallelImageEncodingLimit =>
      'Paralel görüntü kodlama sınırı';

  @override
  String get adminSlowResponseThreshold => 'Yavaş yanıt eşiği (ms)';

  @override
  String get adminBrandingSaved => 'Markalama ayarları kaydedildi';

  @override
  String get adminBrandingLoadFailed => 'Markalama ayarları yüklenemedi';

  @override
  String get adminLoginDisclaimer => 'Giriş Uyarı Metni';

  @override
  String get adminLoginDisclaimerHint =>
      'Giriş formunun altında görüntülenen HTML';

  @override
  String get adminCustomCss => 'Özel CSS';

  @override
  String get adminCustomCssHint => 'Web arayüzüne uygulanan özel CSS';

  @override
  String get adminEnableSplashScreen => 'Açılış ekranını etkinleştir';

  @override
  String get adminStreamingSaved => 'Akış ayarları kaydedildi';

  @override
  String get adminStreamingLoadFailed => 'Akış ayarları yüklenemedi';

  @override
  String get adminStreamingDescription =>
      'Uzak bağlantılar için genel akış bit hızı sınırlarını ayarlayın.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Uzak istemci bit hızı sınırı (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited => 'Sınırsız için boş veya 0 bırakın';

  @override
  String get adminPlaybackSaved => 'Oynatma ayarları kaydedildi';

  @override
  String get adminPlaybackLoadFailed => 'Oynatma ayarları yüklenemedi';

  @override
  String get adminPlaybackTranscoding => 'Oynatma / Kod Dönüştürme';

  @override
  String get adminHardwareAcceleration => 'Donanım hızlandırma';

  @override
  String get adminVaapiDevice => 'VA-API cihazı';

  @override
  String get adminEnableHardwareEncoding => 'Donanım kodlamayı etkinleştir';

  @override
  String get adminEnableHardwareDecoding =>
      'Aşağıdakiler için donanım kod çözmeyi etkinleştirin:';

  @override
  String get adminEncodingThreads => 'Kod Dönüştürme İş Parçacıkları';

  @override
  String get adminAutomatic => '0 = otomatik';

  @override
  String get adminTranscodingTempPath => 'Geçici yolu kod dönüştürme';

  @override
  String get adminEnableFallbackFont => 'Yedek yazı tipini etkinleştir';

  @override
  String get adminFallbackFontPath => 'Yedek yazı tipi yolu';

  @override
  String get adminAllowSegmentDeletion => 'Parça silmeye izin ver';

  @override
  String get adminSegmentKeepSeconds => 'Parça saklama süresi (saniye)';

  @override
  String get adminThrottleBuffering => 'Arabelleğe almayı sınırla';

  @override
  String get adminTrickplaySaved => 'Trickplay ayarları kaydedildi';

  @override
  String get adminTrickplayLoadFailed => 'Trickplay ayarları yüklenemedi';

  @override
  String get adminEnableHardwareAcceleration =>
      'Donanım hızlandırmayı etkinleştir';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Yalnızca anahtar kare çıkartmayı etkinleştir';

  @override
  String get adminKeyFrameSubtitle => 'Daha hızlı ancak daha düşük doğruluk';

  @override
  String get adminScanBehavior => 'Tarama davranışı';

  @override
  String get adminProcessPriority => 'Süreç önceliği';

  @override
  String get adminImageSettings => 'Görüntü Ayarları';

  @override
  String get adminIntervalMs => 'Aralık (ms)';

  @override
  String get adminCaptureFrameSubtitle =>
      'Çerçevelerin ne sıklıkla yakalanacağı';

  @override
  String get adminWidthResolutions => 'Genişlik çözünürlükleri';

  @override
  String get adminTileWidth => 'Döşeme genişliği';

  @override
  String get adminTileHeight => 'Döşeme yüksekliği';

  @override
  String get adminQualitySubtitle =>
      'Daha düşük değerler = daha iyi kalite, daha büyük dosyalar';

  @override
  String get adminProcessThreads => 'İş parçacıkları';

  @override
  String get adminResumeSaved => 'Kaydedilen ayarları devam ettir';

  @override
  String get adminResumeLoadFailed => 'Devam etme ayarları yüklenemedi';

  @override
  String get adminResumeDescription =>
      'İçeriğin ne zaman kısmen oynatıldı veya tamamen oynatıldı olarak işaretlenmesi gerektiğini yapılandırın.';

  @override
  String get adminMinResumePercentage => 'Minimum devam etme yüzdesi';

  @override
  String get adminMinResumeSubtitle =>
      'İlerlemenin kaydedilmesi için içeriğin bu yüzdeyi aşacak şekilde oynatılması gerekir';

  @override
  String get adminMaxResumePercentage => 'Maksimum devam etme yüzdesi';

  @override
  String get adminMaxResumeSubtitle =>
      'Bu yüzdeden sonra içerik tamamen oynatılmış sayılır';

  @override
  String get adminMinResumeDuration => 'Minimum devam etme süresi (saniye)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Bundan daha kısa öğeler devam ettirilemez';

  @override
  String get audiobooks => 'Sesli kitaplar';

  @override
  String get adminMinAudiobookResume =>
      'Minimum sesli kitap devam etme yüzdesi';

  @override
  String get adminMaxAudiobookResume =>
      'Maksimum sesli kitap devam ettirme yüzdesi';

  @override
  String get adminNetworkingSaved =>
      'Ağ ayarları kaydedildi. Sunucunun yeniden başlatılması gerekebilir.';

  @override
  String get adminNetworkingLoadFailed => 'Ağ ayarları yüklenemedi';

  @override
  String get adminNetworkingWarning =>
      'Ağ ayarlarında yapılan değişiklikler sunucunun yeniden başlatılmasını gerektirebilir.';

  @override
  String get adminEnableRemoteAccess => 'Uzaktan erişimi etkinleştir';

  @override
  String get ports => 'Portlar';

  @override
  String get adminHttpPort => 'HTTP bağlantı noktası';

  @override
  String get adminHttpsPort => 'HTTPS bağlantı noktası';

  @override
  String get adminPublicHttpsPort => 'Genel HTTPS bağlantı noktası';

  @override
  String get adminBaseUrl => 'Temel URL';

  @override
  String get adminBaseUrlHint => 'Örn. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'HTTPS\'yi etkinleştir';

  @override
  String get adminLocalNetwork => 'Yerel Ağ';

  @override
  String get adminLocalNetworkAddresses => 'Yerel ağ adresleri';

  @override
  String get adminKnownProxies => 'Bilinen proxy\'ler';

  @override
  String get adminRemoteIpFilter => 'Uzak IP Filtresi';

  @override
  String get adminRemoteIpFilterEntries => 'Uzak IP filtresi';

  @override
  String get adminCertificatePath => 'Sertifika yolu';

  @override
  String get whitelist => 'Beyaz liste';

  @override
  String get blacklist => 'Kara liste';

  @override
  String get notSet => 'Ayarlanmadı';

  @override
  String get adminMetadataSaved => 'Meta veriler kaydedildi';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Meta veriler yüklenemedi: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Meta veriler kaydedilemedi: $error';
  }

  @override
  String get adminRefreshMetadata => 'Meta Verileri Yenile';

  @override
  String get recursive => 'Alt klasörlerle birlikte';

  @override
  String get adminReplaceAllMetadata => 'Tüm meta verileri değiştir';

  @override
  String get adminReplaceAllImages => 'Tüm resimleri değiştir';

  @override
  String get adminMetadataRefreshRequested => 'Meta veri yenileme istendi';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Meta veriler yenilenemedi: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Uzak eşleşme bulunamadı';

  @override
  String get adminRemoteResults => 'Uzak Sonuçlar';

  @override
  String get adminRemoteMetadataApplied => 'Uzak meta veriler uygulandı';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Uzaktan arama başarısız oldu: $error';
  }

  @override
  String get adminUpdateContentType => 'İçerik Türünü Güncelle';

  @override
  String get adminContentType => 'İçerik türü';

  @override
  String get adminContentTypeUpdated => 'İçerik türü güncellendi';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'İçerik türü güncellenemedi: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed =>
      'Meta veri düzenleyici yüklenemedi';

  @override
  String get adminNoPeopleEntries => 'Kişi girişi yok';

  @override
  String get adminNoExternalIds => 'Harici kimlik yok';

  @override
  String adminImageUpdated(String imageType) {
    return '$imageType görseli güncellendi';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Görsel indirilemedi: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Desteklenmeyen resim formatı';

  @override
  String get adminImageReadFailed => 'Seçilen resim okunamadı';

  @override
  String adminImageUploaded(String imageType) {
    return '$imageType görseli yüklendi';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Görsel yüklenemedi: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return '$imageType görselini sil';
  }

  @override
  String adminImageDeleted(String imageType) {
    return '$imageType görseli silindi';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Görsel silinemedi: $error';
  }

  @override
  String get adminAllProviders => 'Tüm sağlayıcılar';

  @override
  String get adminNoRemoteImages => 'Uzak resim bulunamadı';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Tuner taraması başarısız oldu: $error';
  }

  @override
  String get adminAddTuner => 'Tuner Ekle';

  @override
  String get adminEditTuner => 'Tuner\'i Düzenle';

  @override
  String get adminTunerTypeM3u => 'M3U Tuner';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Dosya veya URL';

  @override
  String get adminTunerIpAddress => 'Tuner IP Adresi';

  @override
  String get adminTunerFriendlyName => 'Görünen Ad';

  @override
  String get adminTunerUserAgent => 'Kullanıcı Aracısı';

  @override
  String get adminTunerCount => 'Eşzamanlı Bağlantı Sınırı';

  @override
  String get adminTunerCountHelp =>
      'Alıcının aynı anda izin verdiği maksimum akış sayısı. Sınırsız yapmak için 0 olarak ayarlayın.';

  @override
  String get adminTunerFallbackBitrate => 'Yedek Maksimum Akış Hızı';

  @override
  String get adminTunerImportFavoritesOnly => 'Sadece favori kanalları aktar';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Donanım kod dönüştürmeye izin ver';

  @override
  String get adminTunerAllowFmp4 => 'fMP4 kod dönüştürme taşıyıcısına izin ver';

  @override
  String get adminTunerAllowStreamSharing => 'Yayın paylaşımına izin ver';

  @override
  String get adminTunerEnableStreamLooping => 'Yayın döngüsünü etkinleştir';

  @override
  String get adminTunerIgnoreDts => 'DTS Ses Desteğini Yok Say';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Girdiyi yerel kare hızında oku';

  @override
  String get adminEditProvider => 'Sağlayıcıyı Düzenle';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Dosya veya URL';

  @override
  String get adminXmltvMoviePrefix => 'Film Ön Adı';

  @override
  String get adminXmltvMovieCategories => 'Film Kategorileri';

  @override
  String get adminXmltvCategoriesHelp =>
      'Birden çok kategoriyi dikey çizgi ile ayırın.';

  @override
  String get adminXmltvKidsCategories => 'Çocuk Kategorileri';

  @override
  String get adminXmltvNewsCategories => 'Haber Kategorileri';

  @override
  String get adminXmltvSportsCategories => 'Spor Kategorileri';

  @override
  String get adminSdUsername => 'Kullanıcı Adı';

  @override
  String get adminSdPassword => 'Şifre';

  @override
  String get adminSdCountry => 'Ülke';

  @override
  String get adminSdCountrySelect => 'Ülke Seç';

  @override
  String get adminSdPostalCode => 'Posta Kodu';

  @override
  String get adminSdGetListings => 'Yayın Akışını Al';

  @override
  String get adminSdListings => 'Yayın Akışları';

  @override
  String get adminEnableAllTuners => 'Tüm tunerleri aktif et';

  @override
  String get adminTunerType => 'Tuner Türü';

  @override
  String get adminTunerAdded => 'Ayarlayıcı eklendi';

  @override
  String adminTunerAddFailed(String error) {
    return 'Tuner eklenemedi: $error';
  }

  @override
  String get adminAddGuideProvider => 'Rehber Sağlayıcı Ekle';

  @override
  String get adminProviderType => 'Sağlayıcı Türü';

  @override
  String get adminProviderAdded => 'Sağlayıcı eklendi';

  @override
  String adminProviderAddFailed(String error) {
    return 'Sağlayıcı eklenemedi: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Tuner kaldırılamadı: $error';
  }

  @override
  String get adminTunerResetRequested => 'Ayarlayıcının sıfırlanması istendi';

  @override
  String adminTunerResetFailed(String error) {
    return 'Tuner sıfırlanamadı: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Bu alıcı türü sıfırlamayı desteklemiyor.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Sağlayıcı kaldırılamadı: $error';
  }

  @override
  String get adminRecordingSettings => 'Kayıt Ayarları';

  @override
  String get adminPrePadding => 'Ön doldurma (dakika)';

  @override
  String get adminPostPadding => 'Sonradan doldurma (dakika)';

  @override
  String get adminRecordingPath => 'Kayıt yolu';

  @override
  String get adminSeriesRecordingPath => 'Dizi kayıt yolu';

  @override
  String get adminMovieRecordingPath => 'Film kayıt yolu';

  @override
  String get adminGuideDays => 'Rehber verisi gün sayısı';

  @override
  String get adminGuideDaysAuto => 'Otomatik';

  @override
  String adminGuideDaysValue(int days) {
    return '$days gün';
  }

  @override
  String get adminRecordingPostProcessor => 'Son işleme uygulaması yolu';

  @override
  String get adminRecordingPostProcessorArgs => 'Son işleme argümanları';

  @override
  String get adminSaveRecordingNfo => 'Kayıt NFO meta verilerini kaydet';

  @override
  String get adminSaveRecordingImages => 'Kayıt görsellerini kaydet';

  @override
  String get adminLiveTvSectionTiming => 'Zamanlama';

  @override
  String get adminLiveTvSectionPaths => 'Kayıt yolları';

  @override
  String get adminLiveTvSectionPostProcessing => 'Son işleme';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Rehber verisi: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Kayıt ayarları kaydedildi';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Ayarlar kaydedilemedi: $error';
  }

  @override
  String get adminSetChannelMappings => 'Kanal Eşlemelerini Ayarlama';

  @override
  String get adminMappingJson => 'JSON Eşleme';

  @override
  String get adminMappingJsonHint => 'Örnek: JSON yükünü eşleme';

  @override
  String get adminChannelMappingsUpdated => 'Kanal eşlemeleri güncellendi';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Eşleştirmeler güncellenemedi: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Canlı TV yönetimi yüklenemedi';

  @override
  String get adminTunerDevices => 'Ayarlama Cihazları';

  @override
  String get adminNoTunerHosts =>
      'Hiçbir ayarlayıcı ana bilgisayarı yapılandırılmadı';

  @override
  String get adminGuideProviders => 'Rehber Sağlayıcılar';

  @override
  String get adminRefreshGuideData => 'Rehber Verisini Yenile';

  @override
  String get adminGuideRefreshStarted =>
      'Rehber verisi yenileme işlemi başladı';

  @override
  String get adminGuideRefreshUnavailable =>
      'Rehber yenileme görevi bu sunucuda mevcut değil.';

  @override
  String get adminAddProvider => 'Sağlayıcı Ekle';

  @override
  String get adminNoListingProviders =>
      'Hiçbir listeleme sağlayıcısı yapılandırılmadı';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Kayıt yolu: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Dizi yolu: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Kayıt öncesi süre: $minutes dk';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Kayıt sonrası süre: $minutes dk';
  }

  @override
  String get adminTunerDiscovery => 'Tuner Keşfeti';

  @override
  String get adminChannelMappings => 'Kanal Eşlemeleri';

  @override
  String get adminNoDiscoveredTuners => 'Henüz keşfedilen tuner yok';

  @override
  String get adminSettingsSaved => 'Ayarlar kaydedildi';

  @override
  String get adminBackupsNotAvailable =>
      'Bu sunucu yapısında yedeklemeler mevcut değil.';

  @override
  String get adminRestoreWarning1 =>
      'Geri yükleme işlemi, TÜM mevcut sunucu verilerini yedek verilerle değiştirecektir.';

  @override
  String get adminRestoreWarning2 =>
      'Mevcut sunucu ayarlarının, kullanıcıların ve kütüphane verilerinin üzerine yazılacaktır.';

  @override
  String get adminRestoreWarning3 =>
      'Sunucu restorasyondan sonra yeniden başlatılacaktır.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return '$name yedeği şimdi geri yüklensin mi?';
  }

  @override
  String get adminRestoreRequested =>
      'Geri yükleme istendi. Sunucunun yeniden başlatılması bu oturumun bağlantısını kesebilir.';

  @override
  String get adminBackupsTitle => 'Yedeklemeler';

  @override
  String get adminUnknownDate => 'Bilinmeyen tarih';

  @override
  String get adminUnnamedBackup => 'Adsız Yedekleme';

  @override
  String get adminLiveTvNotAvailable =>
      'Bu sunucu yapısında canlı TV yönetimi mevcut değildir.';

  @override
  String get adminLiveTvTitle => 'Canlı TV Yönetimi';

  @override
  String get adminApply => 'Uygula';

  @override
  String get adminNotSet => 'Ayarlanmadı';

  @override
  String get adminReset => 'Sıfırla';

  @override
  String get adminLogsTitle => 'Sunucu Günlükleri';

  @override
  String get adminLogsNewestFirst => 'Önce en yeniler';

  @override
  String get adminLogsOldestFirst => 'Önce en eskiler';

  @override
  String get adminLogsJustNow => 'Şu anda';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes dk önce';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours sa önce';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '${days}g önce';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return '$fileName yüklenemedi';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count eşleşme';
  }

  @override
  String get adminLogViewerNoMatches => 'Eşleşen çizgi yok';

  @override
  String get adminMetadataEditorTitle => 'Meta Veri Düzenleyici';

  @override
  String get adminMetadataIdentify => 'Tanımla';

  @override
  String get adminMetadataType => 'Tür';

  @override
  String get adminMetadataDetails => 'Detaylar';

  @override
  String get adminMetadataExternalIds => 'Harici Kimlikler';

  @override
  String get adminMetadataImages => 'Görseller';

  @override
  String get adminMetadataFieldTitle => 'Başlık';

  @override
  String get adminMetadataFieldSortTitle => 'Başlığı sırala';

  @override
  String get adminMetadataFieldOriginalTitle => 'Orijinal başlık';

  @override
  String get adminMetadataFieldPremiereDate =>
      'İlk gösterim tarihi (YYYY-AA-GG)';

  @override
  String get adminMetadataFieldEndDate => 'Bitiş tarihi (YYYY-AA-GG)';

  @override
  String get adminMetadataFieldProductionYear => 'Üretim yılı';

  @override
  String get adminMetadataFieldOfficialRating => 'Resmi Puanı';

  @override
  String get adminMetadataFieldCommunityRating => 'Topluluk Puanı';

  @override
  String get adminMetadataFieldCriticRating => 'Eleştirmen puanı';

  @override
  String get adminMetadataFieldCustomRating => 'Özel derecelendirme';

  @override
  String get adminMetadataFieldTagline => 'Slogan';

  @override
  String get adminMetadataFieldOverview => 'Genel Bakış';

  @override
  String get adminMetadataFieldDisplayOrder => 'Görüntüleme sırası';

  @override
  String get adminMetadataDisplayOrderAired => 'Yayın tarihi';

  @override
  String get adminMetadataDisplayOrderOriginalAirDate =>
      'Orijinal yayın tarihi';

  @override
  String get adminMetadataDisplayOrderAbsolute => 'Mutlak Sıralama';

  @override
  String get adminMetadataDisplayOrderDvd => 'DVD';

  @override
  String get adminMetadataDisplayOrderDigital => 'Dijital';

  @override
  String get adminMetadataDisplayOrderStoryArc => 'Hikaye Örgüsü';

  @override
  String get adminMetadataDisplayOrderProduction => 'Yapım Sırası';

  @override
  String get adminMetadataDisplayOrderTv => 'TV';

  @override
  String get adminMetadataDisplayOrderAlternate => 'Alternatif';

  @override
  String get adminMetadataDisplayOrderRegional => 'Bölgesel';

  @override
  String get adminMetadataDisplayOrderAlternateDvd => 'Alternatif DVD';

  @override
  String get adminMetadataDisplayOrderDateModified => 'Değiştirilme Tarihi';

  @override
  String get adminMetadataDisplayOrderSortName => 'Sıralama Adı';

  @override
  String get adminMetadataDisplayOrderReleaseDate => 'Yayınlanma Tarihi';

  @override
  String get adminMetadataSettings => 'Metaveri Ayarları';

  @override
  String get adminMetadataDownloadLanguage => 'Tercih edilen indirme dili';

  @override
  String get adminMetadataCountryRegion => 'Ülke / Bölge';

  @override
  String get adminMetadataInheritHelp =>
      'Ayarı üst öğeden veya sunucu varsayılanından devralmak için bunu Varsayılan olarak bırakın.';

  @override
  String get adminMetadataField3DFormat => '3D format';

  @override
  String get adminMetadataPersonKindUnknown => 'Bilinmeyen';

  @override
  String get adminMetadataPersonKindActor => 'Aktör';

  @override
  String get adminMetadataPersonKindDirector => 'Yönetmen';

  @override
  String get adminMetadataPersonKindComposer => 'Besteci';

  @override
  String get adminMetadataPersonKindWriter => 'Yazar';

  @override
  String get adminMetadataPersonKindGuestStar => 'Konuk Oyuncu';

  @override
  String get adminMetadataPersonKindProducer => 'Yapımcı';

  @override
  String get adminMetadataPersonKindConductor => 'Şef';

  @override
  String get adminMetadataPersonKindLyricist => 'Söz Yazarı';

  @override
  String get adminMetadataPersonKindArranger => 'Aranjör';

  @override
  String get adminMetadataPersonKindEngineer => 'Mühendis';

  @override
  String get adminMetadataPersonKindMixer => 'Miksaj';

  @override
  String get adminMetadataPersonKindRemixer => 'Remiks Yapan';

  @override
  String get adminMetadataPersonKindCreator => 'Yaratıcı';

  @override
  String get adminMetadataPersonKindArtist => 'Sanatçı';

  @override
  String get adminMetadataPersonKindAlbumArtist => 'Albüm Sanatçısı';

  @override
  String get adminMetadataPersonKindAuthor => 'Yazar';

  @override
  String get adminMetadataPersonKindIllustrator => 'Çizer';

  @override
  String get adminMetadataPersonKindPenciller => 'Kurşun Kalem Çizeri';

  @override
  String get adminMetadataPersonKindInker => 'Mürekkep Çizeri';

  @override
  String get adminMetadataPersonKindColorist => 'Renklendirici';

  @override
  String get adminMetadataPersonKindLetterer => 'Harf Dizgici';

  @override
  String get adminMetadataPersonKindCoverArtist => 'Kapak Çizeri';

  @override
  String get adminMetadataPersonKindEditor => 'Editör';

  @override
  String get adminMetadataPersonKindTranslator => 'Çevirmen';

  @override
  String get adminMetadataPersonKindNarrator => 'Anlatıcı';

  @override
  String get adminMetadataAirDays => 'Yayın Günleri';

  @override
  String get adminMetadataLockItem =>
      'Gelecekteki üstveri değişikliklerini önlemek için bu öğeyi kilitle';

  @override
  String get adminMetadataEnabledFields => 'Etkin Alanlar';

  @override
  String get adminMetadataEnabledFieldsHelp =>
      'Bir alanı kilitlemek ve verilerinin değiştirilmesini önlemek için tikini kaldırın.';

  @override
  String get adminMetadataLockFieldName => 'İsim';

  @override
  String get adminMetadataLockFieldOverview => 'Özet';

  @override
  String get adminMetadataLockFieldGenres => 'Türler';

  @override
  String get adminMetadataLockFieldOfficialRating => 'Ebeveyn Derecelendirmesi';

  @override
  String get adminMetadataLockFieldCast => 'Kişiler';

  @override
  String get adminMetadataLockFieldProductionLocations => 'Çekim Yerleri';

  @override
  String get adminMetadataLockFieldBirthLocation => 'Doğum Yeri';

  @override
  String get adminMetadataLockFieldRuntime => 'Süre';

  @override
  String get adminMetadataLockFieldStudios => 'Stüdyolar';

  @override
  String get adminMetadataLockFieldTags => 'Etiketler';

  @override
  String get adminMetadataGenres => 'Türler';

  @override
  String get adminMetadataTags => 'Etiketler';

  @override
  String get adminMetadataStudios => 'Stüdyolar';

  @override
  String get adminMetadataPeople => 'İnsanlar';

  @override
  String get adminMetadataAddGenre => 'Tür ekle';

  @override
  String get adminMetadataAddTag => 'Etiket ekle';

  @override
  String get adminMetadataAddStudio => 'Stüdyo ekle';

  @override
  String get adminMetadataAddPerson => 'Kişi Ekle';

  @override
  String get adminMetadataEditPerson => 'Kişiyi Düzenle';

  @override
  String get adminMetadataRole => 'Rol';

  @override
  String get adminMetadataImagePrimary => 'Birincil';

  @override
  String get adminMetadataImageBackdrop => 'Arka plan';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Afiş';

  @override
  String get adminMetadataImageThumb => 'Küçük Resim';

  @override
  String get adminMetadataRecursive => 'Alt klasörlerle birlikte';

  @override
  String get adminMetadataProvider => 'Sağlayıcı';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return '$imageType görseli güncellendi';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return '$imageType görseli yüklendi';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return '$imageType görseli silindi';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Görsel indirilemedi: $error';
  }

  @override
  String get adminMetadataImageReadFailed => 'Seçilen resim okunamadı';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Görsel yüklenemedi: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return '$imageType görselini sil';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Bu, geçerli resmi öğeden kaldırır.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Görsel silinemedi: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return '$imageType görseli seçin';
  }

  @override
  String get adminMetadataUpload => 'Yükle';

  @override
  String get adminMetadataUpdate => 'Güncelle';

  @override
  String get adminMetadataRemoteImage => 'Uzak görüntü';

  @override
  String get adminPluginsInstalled => 'Yüklendi';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktif';

  @override
  String get adminPluginsRestart => 'Tekrar başlat';

  @override
  String get adminPluginsRestartRequired => 'Yeniden başlatma gerekli';

  @override
  String get adminPluginsNoSearchResults => 'Aramanızla eşleşen eklenti yok';

  @override
  String get adminPluginsNoneInstalled => 'Hiçbir eklenti yüklü değil';

  @override
  String get adminPluginsNoneActive => 'Etkin eklenti yok';

  @override
  String get adminPluginsNoneRequireRestart =>
      'Hiçbir eklenti sunucunun yeniden başlatılmasını gerektirmiyor';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Güncelleme mevcut: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Güncelleme mevcut';

  @override
  String get adminPluginsPendingRemoval =>
      'Yeniden başlatmanın ardından kaldırılma bekleniyor';

  @override
  String get adminPluginsChangesPending =>
      'Yeniden başlatmayı bekleyen değişiklikler';

  @override
  String get adminPluginsEnable => 'Etkinleştir';

  @override
  String get adminPluginsDisable => 'Devre dışı bırakmak';

  @override
  String get adminPluginsInstallUpdate => 'Güncellemeyi yükle';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Güncellemeyi yükle (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Aramanızla eşleşen paket yok';

  @override
  String get adminPluginsCatalogEmpty => 'Mevcut paket yok';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" yükleniyor…';
  }

  @override
  String get adminPluginDetailExperimental => 'Deneysel Entegrasyon';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Eklenti ayarları entegrasyonu hala deneyseldir. Bazı alanlar veya düzenler henüz doğru şekilde oluşturulamayabilir.';

  @override
  String get adminPluginDetailToggle404 =>
      'Eklenti değiştirilemedi. Sunucu bu eklenti sürümünü bulamadı. Eklentileri yenilemeyi deneyin ve ardından yeniden deneyin.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Eklenti değiştirilemedi. Ayrıntılar için lütfen sunucu günlüklerini kontrol edin.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return '$name Ayarları';
  }

  @override
  String get adminPluginDetailDetails => 'Detaylar';

  @override
  String get adminPluginDetailDeveloper => 'Geliştirici';

  @override
  String get adminPluginDetailRepository => 'Depo';

  @override
  String get adminPluginDetailBundled => 'Paketlenmiş';

  @override
  String get adminPluginDetailEnablePlugin => 'Eklentiyi Etkinleştir';

  @override
  String get adminPluginDetailRestartRequired =>
      'Değişikliklerin etkili olması için sunucunun yeniden başlatılması gerekir.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Bu eklenti sunucu yeniden başlatıldıktan sonra kaldırılacaktır.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Bu eklenti arızalandı ve düzgün çalışmayabilir.';

  @override
  String get adminPluginDetailNotSupported =>
      'Bu eklenti mevcut sunucu sürümü tarafından desteklenmiyor.';

  @override
  String get adminPluginDetailSuperseded =>
      'Bu eklentinin yerini daha yeni bir sürüm aldı.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Depolar yüklenemedi: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Depoyu Kaldır';

  @override
  String adminReposRemoveConfirm(String name) {
    return '\"$name\" ögesini kaldırmak istediğinize emin misiniz?';
  }

  @override
  String get adminReposRemove => 'Kaldır';

  @override
  String adminReposSaveFailed(String error) {
    return 'Depolar kaydedilemedi: $error';
  }

  @override
  String get adminReposEmpty => 'Yapılandırılmış depo yok';

  @override
  String get adminReposEmptySubtitle =>
      'Mevcut eklentilere göz atmak için bir depo ekleyin';

  @override
  String get adminReposUnnamed => '(isimsiz)';

  @override
  String get adminReposEditTitle => 'Depoyu Düzenle';

  @override
  String get adminReposAddTitle => 'Depo Ekle';

  @override
  String get adminReposUrl => 'Depo URL\'si';

  @override
  String get adminReposNameHint => 'örneğin Jellyfin Kararlı';

  @override
  String get adminPluginSettingsInvalidUrl => 'Geçersiz URL';

  @override
  String get adminGeneralSettingsTitle => 'Genel Ayarlar';

  @override
  String get adminGeneralMetadataLanguage => 'Tercih edilen meta veri dili';

  @override
  String get adminGeneralMetadataLanguageHint => 'Örn. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Tercih edilen meta veri ülkesi';

  @override
  String get adminGeneralMetadataCountryHint => 'Örn. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Kitaplık taraması eşzamanlılığı';

  @override
  String get adminGeneralImageEncodingLimit => 'Eşzamanlı görsel işleme sınırı';

  @override
  String get adminUnknownError => 'Bilinmeyen hata';

  @override
  String get adminBrowse => 'Göz at';

  @override
  String get adminCloseBrowser => 'Tarayıcıyı kapat';

  @override
  String get adminNetworkingTitle => 'Ağ';

  @override
  String get adminNetworkingRestartWarning =>
      'Ağ ayarlarında yapılan değişiklikler sunucunun yeniden başlatılmasını gerektirebilir.';

  @override
  String get adminNetworkingRemoteAccess => 'Uzaktan erişimi etkinleştir';

  @override
  String get adminNetworkingPorts => 'Portlar';

  @override
  String get adminNetworkingHttpPort => 'HTTP bağlantı noktası';

  @override
  String get adminNetworkingHttpsPort => 'HTTPS bağlantı noktası';

  @override
  String get adminNetworkingEnableHttps => 'HTTPS\'yi etkinleştir';

  @override
  String get adminNetworkingLocalNetwork => 'Yerel Ağ';

  @override
  String get adminNetworkingLocalAddresses => 'Yerel ağ adresleri';

  @override
  String get adminNetworkingAddressHint => 'Örn. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Bilinen proxy\'ler';

  @override
  String get adminNetworkingProxyHint => 'Örn. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Beyaz liste';

  @override
  String get adminNetworkingBlacklist => 'Kara liste';

  @override
  String get adminNetworkingAddEntry => 'Giriş ekle';

  @override
  String get adminBrandingTitle => 'Markalaşma';

  @override
  String get adminBrandingLoginDisclaimer => 'Giriş uyarısı';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'Giriş formunun altında görüntülenen HTML';

  @override
  String get adminBrandingCustomCss => 'Özel CSS';

  @override
  String get adminBrandingCustomCssHint => 'Web arayüzüne uygulanan özel CSS';

  @override
  String get adminBrandingEnableSplash => 'Açılış ekranını etkinleştir';

  @override
  String get adminBrandingSplashUpload => 'Görsel Yükle';

  @override
  String get adminBrandingSplashUploaded => 'Açılış ekranı güncellendi';

  @override
  String get adminBrandingSplashUploadFailed => 'Açılış ekranı yüklenemedi';

  @override
  String get adminBrandingSplashDeleted => 'Açılış ekranı silindi';

  @override
  String get adminBrandingNoSplash => 'Özel açılış ekranı yok';

  @override
  String get adminPlaybackHwAccel => 'Donanım Hızlandırma';

  @override
  String get adminPlaybackHwAccelLabel => 'Donanım hızlandırma';

  @override
  String get adminPlaybackEnableHwEncoding => 'Donanım kodlamasını etkinleştir';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Aşağıdakiler için donanım kod çözmeyi etkinleştirin:';

  @override
  String get adminPlaybackQsvDevice => 'QSV cihazı';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Gelişmiş NVDEC kod çözücüyü etkinleştir';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Sistemin yerel donanım kod çözücüsünü tercih et';

  @override
  String get adminPlaybackColorDepth => 'Donanım kod çözme renk derinliği';

  @override
  String get adminPlaybackColorDepth10Hevc => '10-bit HEVC kod çözme';

  @override
  String get adminPlaybackColorDepth10Vp9 => '10-bit VP9 kod çözme';

  @override
  String get adminPlaybackColorDepth10HevcRext =>
      'HEVC RExt 8/10-bit kod çözme';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'HEVC RExt 12-bit kod çözme';

  @override
  String get adminPlaybackHwEncodingSection => 'Donanım kodlama';

  @override
  String get adminPlaybackAllowHevcEncoding => 'HEVC kodlamaya izin ver';

  @override
  String get adminPlaybackAllowAv1Encoding => 'AV1 kodlamaya izin ver';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Intel düşük güç tüketimli H.264 kodlayıcıyı etkinleştir';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Intel düşük güç tüketimli HEVC kodlayıcıyı etkinleştir';

  @override
  String get adminPlaybackToneMapping => 'Ton Eşleme';

  @override
  String get adminPlaybackEnableTonemapping => 'Ton eşlemeyi aktif et';

  @override
  String get adminPlaybackEnableVppTonemapping => 'VPP ton eşlemeyi aktif et';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'VideoToolbox ton eşlemeyi aktif et';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Ton Eşleme Algoritması';

  @override
  String get adminPlaybackTonemappingMode => 'Ton eşleme modu';

  @override
  String get adminPlaybackTonemappingRange => 'Ton eşleme aralığı';

  @override
  String get adminPlaybackTonemappingDesat => 'Ton eşleme doygunluk azaltma';

  @override
  String get adminPlaybackTonemappingPeak => 'Ton eşleme tepe değeri';

  @override
  String get adminPlaybackTonemappingParam => 'Ton eşleme parametresi';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'VPP ton haritalama parlaklığı';

  @override
  String get adminPlaybackVppTonemappingContrast =>
      'VPP ton haritalama kontrastı';

  @override
  String get adminPlaybackPresetsQuality => 'Ön Ayar & Kalite';

  @override
  String get adminPlaybackEncoderPreset => 'Kodlama ön ayarı';

  @override
  String get adminPlaybackH264Crf => 'H.264 kodlama CRF';

  @override
  String get adminPlaybackH265Crf => 'H.265 (HEVC) kodlama CRF';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Tarama giderme yöntemi';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Taramasızlaştırma yaparken kare hızını ikiye katla';

  @override
  String get adminPlaybackAudioSection => 'Ses';

  @override
  String get adminPlaybackEnableAudioVbr => 'Ses VBR kodlamasını etkinleştir';

  @override
  String get adminPlaybackDownmixBoost => 'Ses downmix artışı';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Stereo downmix algoritması';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Maksimum muxing kuyruk boyutu';

  @override
  String get adminPlaybackAutoOption => 'Otomatik';

  @override
  String get adminPlaybackEncoding => 'Kodlama';

  @override
  String get adminPlaybackEncodingThreads => 'Kodlama konuları';

  @override
  String get adminPlaybackFallbackFont => 'Yedek yazı tipini etkinleştir';

  @override
  String get adminPlaybackFallbackFontPath => 'Yedek yazı tipi yolu';

  @override
  String get adminPlaybackStreaming => 'Akış';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Sesli kitaplar';

  @override
  String get adminResumeMinAudiobookPct =>
      'Minimum sesli kitap devam etme yüzdesi';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Maksimum sesli kitap devam ettirme yüzdesi';

  @override
  String get adminStreamingBitrateLimit =>
      'Uzak istemci bit hızı sınırı (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Sınırsız için boş veya 0 bırakın';

  @override
  String get adminTrickplayHwAccel => 'Donanım hızlandırmayı etkinleştir';

  @override
  String get adminTrickplayHwEncoding => 'Donanım kodlamasını etkinleştir';

  @override
  String get adminTrickplayKeyFrameOnly =>
      'Yalnızca anahtar kare çıkartmayı etkinleştir';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Daha hızlı ancak daha düşük doğruluk';

  @override
  String get adminTrickplayNonBlocking => 'Engellenmeyen';

  @override
  String get adminTrickplayBlocking => 'Engelleme';

  @override
  String get adminTrickplayPriorityHigh => 'Yüksek';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Normalin üstünde';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Normalin Altında';

  @override
  String get adminTrickplayPriorityIdle => 'Boşta';

  @override
  String get adminTrickplayImageSettings => 'Görüntü Ayarları';

  @override
  String get adminTrickplayInterval => 'Aralık (ms)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Çerçevelerin ne sıklıkla yakalanacağı';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Virgülle ayrılmış piksel genişlikleri (ör. 320)';

  @override
  String get adminTrickplayQuality => 'Kalite';

  @override
  String get adminTrickplayQScale => 'Kalite ölçeği';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Daha düşük değerler = daha iyi kalite, daha büyük dosyalar';

  @override
  String get adminTrickplayJpegQuality => 'JPEG kalitesi';

  @override
  String get adminTrickplayProcessing => 'İşleme';

  @override
  String get adminTasksEmpty => 'Zamanlanmış görev bulunamadı';

  @override
  String get adminTasksNoFilterMatch => 'Geçerli filtreyle eşleşen görev yok';

  @override
  String get adminTaskCancelling => 'İptal Ediliyor…';

  @override
  String get adminTaskRunning => 'Çalışıyor…';

  @override
  String get adminTaskNeverRun => 'Asla çalışma';

  @override
  String get adminTaskStop => 'Durdur';

  @override
  String get adminRunningTasks => 'Çalışan Görevler';

  @override
  String get adminTaskRun => 'Çalıştır';

  @override
  String get adminTaskDetailLastExecution => 'Son Yürütme';

  @override
  String get adminTaskDetailStarted => 'Başlatıldı';

  @override
  String get adminTaskDetailEnded => 'Sona erdi';

  @override
  String get adminTaskDetailDuration => 'Süre';

  @override
  String get adminTaskDetailErrorLabel => 'Hata:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Her gün $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Her $day saat $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Her $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Uygulama başlangıcında';

  @override
  String get adminTaskTriggerTypeDaily => 'Günlük';

  @override
  String get adminTaskTriggerTypeWeekly => 'Haftalık';

  @override
  String get adminTaskTriggerTypeInterval => 'Bir aralıkta';

  @override
  String get adminTaskTriggerIntervalLabel => 'Aralık';

  @override
  String get adminTaskTriggerEveryHour => 'Her saat';

  @override
  String get adminTaskTriggerEvery6Hours => 'Her 6 saatte bir';

  @override
  String get adminTaskTriggerEvery12Hours => 'Her 12 saatte bir';

  @override
  String get adminTaskTriggerEvery24Hours => 'Her 24 saatte bir';

  @override
  String get adminTaskTriggerEvery2Days => 'Her 2 günde bir';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat',
      one: '1 saat',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Zaman';

  @override
  String get adminTaskTriggerNoLimit => 'Sınır yok';

  @override
  String get adminActivityJustNow => 'Şu anda';

  @override
  String get adminActivityLastHour => 'Son saat';

  @override
  String get adminActivityToday => 'Bugün';

  @override
  String get adminActivityYesterday => 'Dün';

  @override
  String get adminActivityOlder => 'Daha Eski';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days g önce';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours sa önce';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes dk önce';
  }

  @override
  String get adminActivityNow => 'Şimdi';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes dk';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours sa';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days g';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$month/$day';
  }

  @override
  String get adminTrickplayDescription =>
      'İleri sarma önizleme küçük resimleri için Trickplay görüntü oluşturmayı yapılandırın.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Genel HTTPS bağlantı noktası';

  @override
  String get adminNetworkingBaseUrl => 'Temel URL';

  @override
  String get adminNetworkingBaseUrlHint => 'Örn. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Genel HTTP bağlantı noktası';

  @override
  String get adminNetworkingRequireHttps => 'HTTPS Gerekli';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Tüm uzak istekleri HTTPS\'e yönlendir. Sunucunun geçerli bir sertifikası yoksa hiçbir etkisi olmaz.';

  @override
  String get adminNetworkingCertPassword => 'Sertifika şifresi';

  @override
  String get adminNetworkingIpSettings => 'IP Ayarları';

  @override
  String get adminNetworkingEnableIpv4 => 'IPv4 Etkinleştir';

  @override
  String get adminNetworkingEnableIpv6 => 'IPv6 Etkinleştir';

  @override
  String get adminNetworkingAutoDiscovery =>
      'Otomatik port eşlemeyi etkinleştir';

  @override
  String get adminNetworkingLocalSubnets => 'Yerel Ağlar';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Yerel ağda kabul edilecek IP adreslerinin veya CIDR alt ağlarının virgül veya yeni satırla ayrılmış listesi.';

  @override
  String get adminNetworkingPublishedUris => 'Yayınlanan Sunucu URI\'leri';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Bir alt ağı veya adresi yayınlanan bir URL ile eşleyin, örn. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Sertifika yolu';

  @override
  String get adminNetworkingRemoteIpFilter => 'Uzak IP Filtresi';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Uzak IP filtresi';

  @override
  String get adminPlaybackVaapiDevice => 'VA-API cihazı';

  @override
  String get adminPlaybackAutomatic => '0 = otomatik';

  @override
  String get adminPlaybackTranscodeTempPath => 'Geçici yolu kod dönüştürme';

  @override
  String get adminPlaybackSegmentDeletion => 'Parça silinmesine izin ver';

  @override
  String get adminPlaybackSegmentKeep => 'Parça tutma süresi (saniye)';

  @override
  String get adminPlaybackThrottleBuffering => 'Önbelleğe almayı sınırla';

  @override
  String get adminPlaybackThrottleDelay => 'Sınırlama gecikmesi (saniye)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Anında altyazı çıkarılmasına izin ver';

  @override
  String get adminResumeMinPct => 'Minimum devam etme yüzdesi';

  @override
  String get adminResumeMinPctSubtitle =>
      'İlerlemenin kaydedilmesi için içeriğin bu yüzdeyi aşacak şekilde oynatılması gerekir';

  @override
  String get adminResumeMaxPct => 'Maksimum devam etme yüzdesi';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Bu yüzdeden sonra içerik tamamen oynatılmış sayılır';

  @override
  String get adminResumeMinDuration => 'Minimum devam etme süresi (saniye)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Bundan daha kısa öğeler devam ettirilemez';

  @override
  String get adminTrickplayScanBehavior => 'Tarama davranışı';

  @override
  String get adminTrickplayProcessPriority => 'Süreç önceliği';

  @override
  String get adminTrickplayTileWidth => 'Döşeme genişliği';

  @override
  String get adminTrickplayTileHeight => 'Döşeme yüksekliği';

  @override
  String get adminTrickplayProcessThreads => 'İş parçacıkları';

  @override
  String get adminTrickplayWidthResolutions => 'Genişlik çözünürlükleri';

  @override
  String get adminMetadataDefault => 'Varsayılan';

  @override
  String get adminMetadataContentTypeUpdated => 'İçerik türü güncellendi';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'İçerik türü güncellenemedi: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Yavaş yanıt eşiği (ms)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Yavaş yanıt uyarılarını etkinleştir';

  @override
  String get adminGeneralQuickConnect => 'Quick Connect\'i Etkinleştir';

  @override
  String get adminGeneralSectionServer => 'Sunucu';

  @override
  String get adminGeneralSectionMetadata => 'Meta Veri';

  @override
  String get adminGeneralSectionPaths => 'Yollar';

  @override
  String get adminGeneralSectionPerformance => 'Performans';

  @override
  String get adminGeneralCachePath => 'Önbellek yolu';

  @override
  String get adminGeneralMetadataPath => 'Meta veri yolu';

  @override
  String get adminGeneralServerName => 'Sunucu adı';

  @override
  String get adminGeneralDisplayLanguage => 'Tercih edilen görünüm dili';

  @override
  String get adminSettingsLoadFailed => 'Ayarlar yüklenemedi';

  @override
  String get adminDiscover => 'Keşfet';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Eşleştirmeler güncellenemedi: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Süre sınırı: $duration';
  }

  @override
  String get folders => 'Klasörler';

  @override
  String get libraries => 'Kütüphaneler';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay devre dışı';

  @override
  String get syncPlayDisabledMessage =>
      'Senkronize oynatmayı kullanmak için Ayarlar\'da SyncPlay seçeneğini etkinleştirin.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Sunucu desteklenmiyor';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay bir Jellyfin sunucusu gerektirir. Mevcut sunucu bunu desteklemiyor.';

  @override
  String get syncPlayGroupFallbackName => 'SyncPlay Grup';

  @override
  String get syncPlayGroupTooltip => 'SyncPlay grubu';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# katılımcı',
      one: '# katılımcı',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Beklemeyi yoksay';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Bu cihaz arabelleğe alınırken grubu bekletmeyin';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Yavaş üyeleri beklemeden yerel olarak devam edin';

  @override
  String get syncPlayRepeat => 'Tekrarla';

  @override
  String get syncPlayRepeatOne => 'Tek Sefer';

  @override
  String get syncPlayShuffleModeShuffled => 'Karıştır';

  @override
  String get syncPlayShuffleModeSorted => 'Sıralanmış';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Geçerli oynatma sırasını senkronize et';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Grup kuyruğunu yerel olarak oynatılanlarla değiştirin';

  @override
  String get syncPlayLeaveGroup => 'Gruptan ayrıl';

  @override
  String get syncPlayGroupQueue => 'Grup kuyruğu';

  @override
  String syncPlayQueueItemFallback(int index) {
    return '$index. Öge';
  }

  @override
  String get syncPlayPlayNow => 'Şimdi oyna';

  @override
  String get syncPlayCreateNewGroup => 'Yeni bir grup oluştur';

  @override
  String get syncPlayGroupName => 'Grup adı';

  @override
  String get syncPlayDefaultGroupName => 'SyncPlay Grubum';

  @override
  String get syncPlayCreateGroup => 'Grup oluştur';

  @override
  String get syncPlayAvailableGroups => 'Mevcut gruplar';

  @override
  String get syncPlayNoGroupsAvailable => 'Grup mevcut değil';

  @override
  String get syncPlayJoinGroupQuestion =>
      'SyncPlay grubuna katılmak ister misiniz?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Bir SyncPlay grubuna katılmak mevcut oynatma sıranızın yerini alabilir. Devam etmek?';

  @override
  String get syncPlayJoin => 'Katıl';

  @override
  String get syncPlayStateIdle => 'Boşta';

  @override
  String get syncPlayStateWaiting => 'Bekliyor';

  @override
  String get syncPlayStatePaused => 'Duraklatıldı';

  @override
  String get syncPlayStatePlaying => 'Oynanıyor';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName SyncPlay grubuna katıldı';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName SyncPlay grubundan ayrıldı';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'SyncPlay erişim reddedildi';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Bu SyncPlay grubundaki bir veya daha fazla öğeye erişiminiz yok. Grup sahibinden kitaplık izinlerini doğrulamasını veya farklı bir sıra seçmesini isteyin.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Oynatma durumu $groupName ile eşitleniyor';
  }

  @override
  String get voiceSearchUnavailable => 'Sesli arama kullanılamıyor.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Bu Video Başlamadı';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Bu Dolby Vision video bu cihazda başlamadı. Bu cihaz için hazırlanmış bir sürümle yeniden denensin mi?';

  @override
  String get retryWithTranscode => 'Uyumlu sürümü oynat';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Desteklenmiyor';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Bu cihaz Dolby Vision\'ı doğrudan gösteremez. Bunun yerine HDR10 ile oynatın veya bu cihaz için hazırlanmış bir sürümü oynatın.';

  @override
  String get rememberMyChoice => 'Seçimimi hatırla';

  @override
  String get playHdr10Fallback => 'HDR10 yedeğini oynat';

  @override
  String get requestTranscode => 'Uyumlu sürümü oynat';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# satır keşfedildi',
      one: '# satır keşfedildi',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Tümünü Gör';

  @override
  String get noItems => 'Öğe yok';

  @override
  String get switchUser => 'Kullanıcıyı Değiştir';

  @override
  String get remoteControl => 'Uzaktan kumanda';

  @override
  String get mediaBarLoading => 'Medya çubuğu yükleniyor…';

  @override
  String get mediaBarError => 'Medya çubuğu yüklenemedi';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'İnternete bağlı, ancak mevcut sunucu kullanılamıyor.';

  @override
  String get offlineNoInternet =>
      'Çevrimdışısınız. Yalnızca indirilen içerik kullanılabilir.';

  @override
  String get offlineFileNotAvailable => 'Dosya mevcut değil';

  @override
  String get offlineSwitchServer => 'Sunucuyu Değiştir';

  @override
  String get offlineSavedMedia => 'Kayıtlı Medya';

  @override
  String get offlineBannerTitle => 'Çevrimdışısın';

  @override
  String get offlineBannerSubtitle => 'İndirdikleriniz gösteriliyor';

  @override
  String get offlineBannerAction => 'İndirilenler';

  @override
  String get serverUnreachableBannerTitle => 'Sunucuya erişilemiyor';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Bağlantı geri gelene kadar indirilenlerden oynatılıyor';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Uzaktan Oynatma';

  @override
  String castControlFailed(String error) {
    return 'Yansıtma kontrolü başarısız oldu: $error';
  }

  @override
  String castKindControls(String kind) {
    return '$kind Kontrolleri';
  }

  @override
  String get castDeviceVolume => 'Cihaz Sesi';

  @override
  String get castVolumeUnavailable => 'Kullanılamıyor';

  @override
  String castStopKind(String kind) {
    return '$kind işlemini durdur';
  }

  @override
  String get audioLabel => 'Ses';

  @override
  String get subtitlesLabel => 'Altyazılar';

  @override
  String get pinConfirmTitle => 'PIN\'i onayla';

  @override
  String get pinSetTitle => 'PIN\'i ayarla';

  @override
  String get pinEnterTitle => 'PIN\'i girin';

  @override
  String get pinReenterToConfirm => 'Onaylamak için PIN\'inizi tekrar girin';

  @override
  String pinEnterNDigit(int length) {
    return '$length haneli bir PIN girin';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return '$length haneli PIN\'inizi girin';
  }

  @override
  String get pinIncorrect => 'Yanlış PIN';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN\'ler eşleşmiyor';

  @override
  String get pinForgot => 'PIN\'inizi mi unuttunuz?';

  @override
  String get pinClear => 'Temizle';

  @override
  String get pinBackspace => 'Geri tuşu';

  @override
  String get quickConnectAuthorized => 'Quick Connect isteği onaylandı.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Quick Connect kodu geçersiz veya süresi dolmuş.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect bu sunucuda desteklenmiyor.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Quick Connect kodu yetkilendirilemedi.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect bu sunucuda devre dışı bırakıldı.';

  @override
  String get quickConnectForbidden =>
      'Hesabınız bu Quick Connect isteğine yetki veremez.';

  @override
  String get quickConnectNotFound =>
      'Quick Connect kodu bulunamadı. Yeni bir kod deneyin.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect başarısız oldu: $message';
  }

  @override
  String get quickConnectEnterCode => 'Kodu girin';

  @override
  String get quickConnectAuthorize => 'Yetkilendir';

  @override
  String remoteCommandFailed(String error) {
    return 'Komut başarısız oldu: $error';
  }

  @override
  String get remoteControlTitle => 'Uzaktan kumanda';

  @override
  String get remoteFailedToLoadSessions => 'Oturumlar yüklenemedi';

  @override
  String get remoteNoSessions => 'Kontrol edilebilir oturum yok';

  @override
  String get remoteStartPlayback => 'Başka bir cihazda oynatmayı başlat';

  @override
  String get unknownUser => 'Bilinmiyor';

  @override
  String get unknownItem => 'Bilinmiyor';

  @override
  String get remoteNothingPlaying => 'Bu oturumda oynatılan hiçbir şey yok';

  @override
  String get castingStarted => 'Seçilen cihazda yayınlama başladı';

  @override
  String castingFailed(String error) {
    return 'Yansıtma başlatılamadı: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices => 'Uzaktan oynatma cihazı mevcut değil.';

  @override
  String get noRemoteDevicesIos =>
      'Uzaktan oynatma cihazı mevcut değil.\n\niOS\'ta AirPlay hedefleri simülatörde kullanılamayabilir.';

  @override
  String get trackActionPlayNext => 'Sonrakini Oynat';

  @override
  String get trackActionAddToQueue => 'Kuyruğa Ekle';

  @override
  String get trackActionAddToPlaylist => 'Oynatma Listesine Ekle';

  @override
  String get trackActionCancelDownload => 'İndirmeyi İptal Et';

  @override
  String get trackActionDeleteFromPlaylist => 'Oynatma Listesinden Sil';

  @override
  String get trackActionMoveUp => 'Yukarı Taşı';

  @override
  String get trackActionMoveDown => 'Aşağı Taşı';

  @override
  String get trackActionRemoveFromFavorites => 'Favorilerden Kaldır';

  @override
  String get trackActionAddToFavorites => 'Favorilere Ekle';

  @override
  String get trackActionGoToAlbum => 'Albüme Git';

  @override
  String get trackActionGoToArtist => 'Sanatçıya Git';

  @override
  String trackActionDownloading(String name) {
    return '$name indiriliyor…';
  }

  @override
  String get trackActionDeletedFile => 'İndirilen dosya silindi';

  @override
  String get trackActionDeleteFileFailed => 'İndirilen dosya silinemedi';

  @override
  String get shuffleBy => 'Karıştır';

  @override
  String get shuffleSelectLibrary => 'Kütüphaneyi Seçin';

  @override
  String get shuffleSelectGenre => 'Tür Seçin';

  @override
  String get shuffleLibrary => 'Kütüphane';

  @override
  String get shuffleGenre => 'Tür';

  @override
  String get shuffleNoLibraries => 'Uyumlu kitaplık yok.';

  @override
  String get shuffleNoGenres => 'Bu karışık mod için tür bulunamadı.';

  @override
  String get posterDisplayTitle => 'Göster';

  @override
  String get posterImageType => 'Resim Türü';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Küçük resim';

  @override
  String get imageTypeBanner => 'Afiş';

  @override
  String get playlistAddFailed => 'Çalma listesine eklenemedi';

  @override
  String get playlistCreateFailed => 'Oynatma listesi oluşturulamadı';

  @override
  String get playlistNew => 'Yeni Oynatma Listesi';

  @override
  String get playlistCreate => 'Oluştur';

  @override
  String get playlistCreateNew => 'Yeni Çalma Listesi Oluştur';

  @override
  String get playlistNoneFound => 'Oynatma listesi bulunamadı';

  @override
  String get addToPlaylist => 'Oynatma Listesine Ekle';

  @override
  String get lyricsNotAvailable => 'Şarkı sözü mevcut değil';

  @override
  String get upNext => 'Sonraki';

  @override
  String get playNext => 'Sonrakini Oynat';

  @override
  String get stillWatchingContent =>
      'Oynatma duraklatıldı. Hala izliyor musun?';

  @override
  String get stillWatchingStop => 'Durdur';

  @override
  String get stillWatchingContinue => 'Devam et';

  @override
  String skipSegment(String segment) {
    return '$segment geç';
  }

  @override
  String get liveTv => 'Canlı TV';

  @override
  String get continueWatchingAndNextUp =>
      'İzlemeye Devam Et & Sıradaki Bölümler';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'İndiriliyor: $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return '$fileName indiriliyor';
  }

  @override
  String get nextEpisode => 'Sonraki Bölüm';

  @override
  String get moreFromThisSeason => 'Bu Sezondan Daha Fazla';

  @override
  String get playerTooltipPlaybackSpeed => 'Oynatma hızı';

  @override
  String get playerTooltipCastControls => 'Yayın kontrolleri';

  @override
  String get playerTooltipPlaybackQuality => 'Bit hızı';

  @override
  String get playerTooltipEnterFullscreen => 'Tam ekrana girin';

  @override
  String get playerTooltipExitFullscreen => 'Tam ekrandan çık';

  @override
  String get playerTooltipFloatOnTop => 'Her zaman üstte tut';

  @override
  String get playerTooltipExitFloatOnTop =>
      'Her zaman üstte tutmayı devre dışı bırak';

  @override
  String get playerTooltipLockLandscape => 'Yatay moda kilitle';

  @override
  String get playerTooltipUnlockOrientation => 'Ekran döndürmeye izin ver';

  @override
  String get playerTooltipPrevious => 'Önceki';

  @override
  String get playerTooltipSeekBack => 'Geri ara';

  @override
  String get playerTooltipSeekForward => 'İleriye doğru ara';

  @override
  String get contextMenuMarkWatched => 'İzlendi olarak işaretle';

  @override
  String get contextMenuMarkUnwatched => 'İzlenmedi olarak işaretle';

  @override
  String get contextMenuAddToFavorites => 'Favorilere ekle';

  @override
  String get contextMenuRemoveFromFavorites => 'Favorilerden kaldır';

  @override
  String get contextMenuGoToSeries => 'Diziye git';

  @override
  String get contextMenuHideFromContinueWatching =>
      'İzlemeye Devam Et\'ten Gizle';

  @override
  String get contextMenuHideFromNextUp => 'Sıradaki Bölümlerden Gizle';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Koleksiyona ekle';

  @override
  String get settingsAdministrationSubtitle => 'Sunucu yönetim paneline erişin';

  @override
  String get settingsAccountSecurity => 'Hesap ve Güvenlik';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Kimlik doğrulama, PIN kodu ve ebeveyn denetimleri';

  @override
  String get settingsPersonalization => 'Kişiselleştirme';

  @override
  String get settingsPersonalizationSubtitle =>
      'Tema, gezinme, ana sayfa satırları ve kitaplık görünürlüğü';

  @override
  String get settingsDynamicContent => 'Dinamik İçerik';

  @override
  String get settingsDynamicContentSubtitle =>
      'Medya Çubuğu ve görsel katmanlar';

  @override
  String get settingsPlaybackSyncplay => 'Oynatma & SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Ses/video ayarları, altyazılar, indirmeler ve SyncPlay kontrolleri';

  @override
  String get settingsIntegrationsSubtitle =>
      'Ayar senkronizasyonu, Keşfet, derecelendirmeler ve daha fazlası';

  @override
  String get settingsAboutSubtitle =>
      'Uygulama sürümü, yasal bilgiler ve krediler';

  @override
  String get settingsAuthenticationSection => 'DOĞRULAMA';

  @override
  String get settingsSortServersBy => 'Sunucuları Şuna Göre Sırala';

  @override
  String get settingsLastUsed => 'Son Kullanılan';

  @override
  String get settingsAlphabetical => 'Alfabetik';

  @override
  String get settingsConnectionSection => 'BAĞLANTI';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Kendinden imzalı sertifikalara izin ver';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Kendinden imzalı veya özel CA (Sertifika Yetkilisi) TLS sertifikaları kullanan sunuculara güvenin. Bunu yalnızca kontrolünüz altındaki sunucular için etkinleştirin. Bu işlem, tüm bağlantılar için sertifika doğrulamasını devre dışı bırakır.';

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
  String get settingsPrivacyAndSafetySection => 'GİZLİLİK & GÜVENLİK';

  @override
  String get settingsBlockedRatings => 'Engellenen Derecelendirmeler';

  @override
  String get settingsGeneralStyle => 'Genel Stil';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Tema vurguları, arka planlar ve izlendi göstergeleri';

  @override
  String get settingsDetailsScreen => 'Detay Ekranı';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Stil, arka plan bulanıklığı ve sekme davranışı';

  @override
  String get settingsHomePage => 'Ana Sayfa';

  @override
  String get settingsHomePageSubtitle =>
      'Bölümler, görüntü türleri, kaplamalar ve medya önizlemeleri';

  @override
  String get settingsLibrariesSubtitle =>
      'Kütüphane görünürlüğü, klasör görünümü ve çoklu sunucu davranışı';

  @override
  String get settingsTwentyFourHourClock => '24 Saat Biçimi';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Saatin gösterildiği her yerde 24 saat biçimini kullan';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Gezinme çubuğunda karıştır butonun göster';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Gezinme çubuğunda türler butonunu göster';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Gezinme çubuğunda favoriler butonunu göster';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Gezinti çubuğunda kütüphaneler butonunu göster';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Gezinti çubuğunda Keşfet butonunu göster';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Üst gezinti çubuğundaki metin etiketlerini her zaman göster';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Kitaplık başına ana sayfa görünürlüğünü değiştirin. Değişikliklerin etkili olması için Moon TV yeniden başlatın.';

  @override
  String get settingsMediaBarAndLocalPreviews =>
      'Medya Çubuğu ve Yerel Önizlemeler';

  @override
  String get settingsVisualOverlays => 'Görsel Kaplamalar';

  @override
  String get settingsSeasonalSurprise => 'Sezonluk Sürpriz';

  @override
  String get settingsMetadataAndRatings => 'Meta Veriler ve Derecelendirmeler';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase, ek puan kaynakları, Keşfet istekleri ve senkronize edilmiş tercihler dahil olmak üzere sunucu tarafı entegrasyonlarını destekler.';

  @override
  String get settingsOfflineDownloads => 'Çevrimdışı İndirmeler';

  @override
  String get useNativeEmulator => 'Yerel Emülasyon';

  @override
  String get useNativeEmulatorSubtitle =>
      'Oyunları EmulatorJS web oynatıcısı yerine yerel çekirdeklerle oynayın';

  @override
  String get emulatorCores => 'Emülatör Çekirdekleri';

  @override
  String get emulatorCoresSubtitle =>
      'Oyunları yerel olarak oynamak için sistemleri indirin';

  @override
  String get emulatorCoresDescription =>
      'Yüklenecek sistemleri seçin. Çekirdekler Libretro projesi tarafından sağlanır ve oyunların bir tarayıcı görünümü yerine yerel olarak çalışmasını sağlar.';

  @override
  String get emulatorCoreDownloading => 'İndiriliyor';

  @override
  String get emulatorCoreUnavailable => 'Bu cihaz için kullanılabilir değil';

  @override
  String get emulatorCoreDownloadFailed =>
      'Çekirdek indirilemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String emulatorCoreResetSettings(String system) {
    return '$system ayarlarını varsayılana sıfırla';
  }

  @override
  String get emulatorCoreSettingsReset => 'Ayarlar varsayılana sıfırlandı.';

  @override
  String get emulatorCoreResetSettingsFailed =>
      'Ayarlar sıfırlanamadı. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get downloadedGames => 'İndirilen Oyunlar';

  @override
  String get downloadedGamesSubtitle =>
      'Oyun dosyaları tarafından kullanılan alanı boşaltın';

  @override
  String get downloadedGamesDescription =>
      'Oyunlar oynatılmadan önce bu cihaza kopyalanır. Alan boşaltmak için bitirdiğiniz oyunları kaldırın. Kayıt dosyaları sunucuda saklanır ve silinmez.';

  @override
  String get downloadedGamesEmpty => 'Bu cihaza henüz hiç oyun indirilmedi.';

  @override
  String downloadedGamesTotal(int count, String size) {
    return '$count oyun, $size';
  }

  @override
  String get removeAllDownloadedGames => 'Hepsini Sil';

  @override
  String removeDownloadedGameConfirm(String title) {
    return '$title bu cihazdan kaldırılsın mı? Bir sonraki oynayışınızda tekrar indirilecektir.';
  }

  @override
  String get removeAllDownloadedGamesConfirm =>
      'İndirilen tüm oyunlar bu cihazdan kaldırılsın mı? Bir sonraki oynayışınızda tekrar indirileceklerdir.';

  @override
  String get settingsHigh => 'Yüksek';

  @override
  String get settingsLow => 'Düşük';

  @override
  String get settingsCustomPath => 'Özel Yol';

  @override
  String get settingsEnterDownloadFolderPath => 'İndirme klasörü yolunu girin';

  @override
  String get settingsConcurrentDownloads => 'Eşzamanlı İndirmeler';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Tek seferde indirilebilecek maksimum öğe sayısı.';

  @override
  String get settingsAppInfo => 'UYGULAMA BİLGİSİ';

  @override
  String get settingsJoinDiscord => 'Discord\'a Katıl';

  @override
  String get settingsJoinDiscordSubtitle => 'Toplulukla sohbet et';

  @override
  String get settingsJoinTheDiscord => 'Discord\'a Katıl';

  @override
  String get settingsSupportMoonfin => 'Moon TV\'e Destek Ol';

  @override
  String get settingsSupportMoonfinSubtitle =>
      'Geliştiriciye bir kahve ısmarla';

  @override
  String get settingsLegal => 'YASAL';

  @override
  String get settingsLicenses => 'Lisanslar';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Açık kaynak lisans bildirimleri';

  @override
  String get settingsPrivacyPolicy => 'Gizlilik Politikası';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Moon TV verilerinizi nasıl işler';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Güncellemeleri Kontrol Et';

  @override
  String get settingsCheckForUpdatesSubtitle =>
      'En son Moon TV sürümünü kontrol edin';

  @override
  String get settingsPoweredByFlutter => 'Flutter tarafından desteklenmektedir';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# lisans bildirimi',
      one: '# lisans bildirimi',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter =>
      'İçerik Türü Filtresini Karıştır';

  @override
  String get settingsVideoPlaybackPreferences => 'Video Oynatma Tercihleri';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Temel video motoru ve akış kalitesi ayarları';

  @override
  String get settingsAudioPreferences => 'Ses Tercihleri';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Ses parçaları, işleme ve geçiş seçenekleri';

  @override
  String get settingsAutomationAndQueue => 'Otomasyon ve Kuyruk';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Otomatik oynatma ve sıralama';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'İndirme kalitesi, depolama sınırları ve kuyruk boyutu';

  @override
  String get settingsSyncplaySubtitle =>
      'Grup oturumları için senkronizasyon mantığı';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Özel oynatıcı özellikleri. Bazı seçenekler oynatma sorunlarına neden olabileceğinden dikkatli kullanın';

  @override
  String get settingsSkipIntrosAndOutros => 'Giriş ve Jenerikleri atlansın mı?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Bölüm';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Medya Bölümü Geri Sayımı';

  @override
  String get settingsProgressBar => 'İlerleme Çubuğu';

  @override
  String get settingsTimer => 'Zamanlayıcı';

  @override
  String get settingsBoth => 'İkisi birden';

  @override
  String get settingsNone => 'Hiçbiri';

  @override
  String get settingsSkipButtonAutoHide => 'Atla Butonunu Otomatik Gizle';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'İntro ve jenerik atlama butonunu birkaç saniye sonra otomatik olarak gizle.';

  @override
  String get settingsPromptUser => 'Kullanıcıya Sor';

  @override
  String get settingsSkip => 'Atla';

  @override
  String get settingsDoNothing => 'Hiçbir şey yapma';

  @override
  String get settingsMaxBitrateDescription =>
      'Akış bit hızını sınırlayın. Bunun üzerindeki her şey sığacak şekilde dönüştürülür.';

  @override
  String get settingsMaxResolutionDescription =>
      'Oynatıcının isteyeceği maksimum çözünürlüğü sınırlayın. Daha keskin olan her şey bu çözünürlüğe dönüştürülür.';

  @override
  String get settingsPlayerZoomDescription =>
      'Videonun ekrana sığacak şekilde nasıl ölçeklendirilmesi gerektiği.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Oynatma Motoru (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Android TV cihazlarında varsayılan oynatma motorunu seçin. Değişiklikler bir sonraki oynatma oturumuna uygulanır.';

  @override
  String get settingsPlaybackEngineMedia3Recommended => 'Media3 (önerilir)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (eski)';

  @override
  String get settingsDolbyVisionFallback => 'Dolby Vision Yedek Modu';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Dolby Vision kod çözme özelliği olmayan cihazlarda Dolby Vision başlıkların davranışı.';

  @override
  String get settingsAskEachTime => 'Her seferinde sor';

  @override
  String get settingsPreferHdr10Fallback => 'HDR10 geri dönüşünü tercih et';

  @override
  String get settingsPreferServerTranscode => 'Uyumlu bir sürümü tercih et';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Dolby Vision Profil 7 Doğrudan Oynatma';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Dolby Vision profil 7 geliştirme katmanı akışlarının oynatmayı yönlendirmesi gerekip gerekmediğini kontrol eder.';

  @override
  String get settingsAutoAftkrtEnabled => 'Otomatik';

  @override
  String get settingsEnabledOnThisDevice => 'Etkinleştirildi';

  @override
  String get settingsDisabledPreferTranscode => 'Devre dışı';

  @override
  String get settingsResumeRewindDescription =>
      'Oynatmayı devam ettirirken (İzlemeye Devam Et\'ten veya bir medya öğesi sayfasından), kaç saniye geri sarılmalıdır?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Duraklatma tuşuna bastıktan sonra oynatmaya devam edilirken kaç saniye geri sarılmalıdır?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Geri sarma tuşuna bastıktan sonra kaç saniye geri atlanır.';

  @override
  String get settingsOneSecond => '1 saniye';

  @override
  String get settingsThreeSeconds => '3 saniye';

  @override
  String get settingsFortyFiveSeconds => '45 saniye';

  @override
  String get settingsSixtySeconds => '60 saniye';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Hızlı ileri sarma tuşuna bastıktan sonra kaç saniye ileri atlanır.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3\'ü harici dekodere aktar';

  @override
  String get settingsCinemaMode => 'Sinema Modu';

  @override
  String get settingsCinemaModeSubtitle =>
      'Ana özellikten önce fragmanları/ön gösterimleri oynatın';

  @override
  String get settingsCinemaModeEpisodes => 'Bölümler için Sinema Modu';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Ayrıca TV bölümlerinden önce tanıtım videoları (ön gösterimler) oynat';

  @override
  String get settingsNextUpDisplayDescription =>
      'Genişletilmiş, bölümün resmini ve açıklamasını içeren tam bir kart gösterir. Minimal, kompakt bir geri sayım katmanını gösterir. Devre Dışı istemi tamamen gizler.';

  @override
  String get settingsShort => 'Kısa';

  @override
  String get settingsLong => 'Uzun';

  @override
  String get settingsVeryLong => 'Çok Uzun';

  @override
  String get settingsVideoStartDelay => 'Video Başlatma Gecikmesi';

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
  String get settingsLiveTvDirect => 'Canlı TV Doğrudan';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Canlı TV için doğrudan oynatmayı etkinleştirin';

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
  String get settingsOpenGroups => 'Grupları Aç';

  @override
  String get settingsOpenGroupsSubtitle =>
      'SyncPlay grupları oluşturun, katılın veya yönetin';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Etkin';

  @override
  String get settingsSyncplayEnabledSubtitle =>
      'Grup izleme özelliklerini etkinleştirin';

  @override
  String get settingsSyncplayButton => 'SyncPlay Düğmesi';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Gezinme çubuğunda SyncPlay düğmesini göster';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Gelişmiş Düzeltme';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Ayrıntılı senkronizasyon mantığını etkinleştirin';

  @override
  String get settingsSyncplaySyncCorrection => 'Senkronizasyon Düzeltmesi';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Senkronize kalmak için oynatmayı otomatik olarak ayarlayın';

  @override
  String get settingsSyncplaySpeedToSync => 'Senkronizasyon Hızı';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Senkronize etmek için oynatma hızı ayarını kullanın';

  @override
  String get settingsSyncplaySkipToSync => 'Senkronizasyona Geç';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Senkronize etmek için aramayı kullanın';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Minimum Hız Gecikmesi';

  @override
  String get settingsSyncplayMaximumSpeedDelay => 'Maksimum Hız Gecikmesi';

  @override
  String get settingsSyncplaySpeedDuration => 'Hız Süresi';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Minimum Atlama Gecikmesi';

  @override
  String get settingsSyncplayExtraOffset => 'SyncPlay Ek Gecikme Süresi';

  @override
  String get onNow => 'Şimdi';

  @override
  String get collections => 'Koleksiyonlar';

  @override
  String get lastPlayed => 'Son Oynanan';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'En Son Eklenen $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return 'Yeni Çıkan $libraryName';
  }

  @override
  String get autoplayNextEpisode => 'Sonraki Bölümü Otomatik Oynat';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Mevcut olduğunda sonraki bölümü otomatik oynat.';

  @override
  String get skipSilenceTitle => 'Sessizce Atla';

  @override
  String get skipSilenceSubtitle =>
      'Akış desteklediğinde, sessiz ses bölümlerini otomatik olarak atla.';

  @override
  String get allowExternalAudioEffectsTitle =>
      'Harici ses efektlerine izin ver';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Ekolayzer ve efekt uygulamalarının (örn. Wavelet) Media3 oynatma oturumlarına bağlanmasına izin ver.';

  @override
  String get disableTunnelingTitle => 'Tünellemeyi devre dışı bırak';

  @override
  String get disableTunnelingSubtitle =>
      'Tünelsiz oynatmaya zorla. Tünelleme kaynaklı ses/video kopmaları yaşanan cihazlarda yararlıdır.';

  @override
  String get enableTunnelingTitle => 'Tünellemeyi etkinleştir';

  @override
  String get enableTunnelingSubtitle =>
      'Gelişmiş. Sesi ve videoyu birbirine bağlı bir donanım yolu üzerinden iletir. Bazı cihazlarda ses/video kesintilerine neden olabileceği için varsayılan olarak kapalıdır.';

  @override
  String get mapDolbyVisionP7Title =>
      'Dolby Vision profil 7\'yi her zaman HDR10 olarak oynat';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Profil 8 dönüşümünü atla ve Dolby Vision profil 7 akışlarını HDR10 uyumlu HEVC formatına indirge. Dönüştürülen akışlar hatalı görünüyorsa bunu kullanın.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Gömülü altyazı stillerini kullan';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Altyazı parçasında gömülü olan renk, yazı tipi ve konumlandırmayı uygula. Kendi altyazı stili tercihlerinizi kullanmak için devre dışı bırakın.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Gömülü altyazı boyutlarını kullan';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Altyazı parçasında gömülü olan yazı tipi boyutu ipuçlarını uygula. Kendi stili tercihlerinizdeki altyazı boyutunu kullanmak için devre dışı bırakın.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Medya Ayrıntılarını Göster';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Kütüphane sayfalarında, seçilen ögenin detaylarını üst kısımda göster.';

  @override
  String get hideBackdropsInLibraries =>
      'Göz atarken arka plan resimleri gizlensin mi?';

  @override
  String get useDetailedSubHeadings => 'Detaylı alt başlıklar kullan';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Kütüphane sayfalarında detaylı veya sade bir alt satır göster.';

  @override
  String get savedThemesDeleteDialogTitle => 'Kaydedilen tema silinsin mi?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return '\"$themeName\" bu cihazın önbelleğinden kaldırılsın mı?';
  }

  @override
  String get themeStore => 'Tema Mağazası';

  @override
  String get themeStoreSubtitle => 'Topluluk temalarına göz at ve kaydet';

  @override
  String get themeStoreDescription =>
      'Bir temayı kaydederek diğer kayıtlı temalarınız gibi kullanabilirsiniz.';

  @override
  String get themeStoreEmpty => 'Şu anda hiç tema bulunmuyor.';

  @override
  String get themeStoreLoadFailed =>
      'Tema Mağazası yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get themeStoreSave => 'Kaydet';

  @override
  String get themeStoreSaveAndApply => 'Kaydet & Uygula';

  @override
  String get themeStoreSaved => 'Kayıtlı';

  @override
  String get themeStoreInvalidMessage => 'Bu tema yüklenemedi.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" kaydedildi.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" bu cihazdan silindi.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return '\"$themeName\" silinemedi.';
  }

  @override
  String get savedThemesTitle => 'Kayıtlı temalar';

  @override
  String get savedThemesDescription =>
      'Bunlar, mevcut sunucudan indirilen temalardır. Silme işlemi yalnızca bu yerel kopyayı kaldırır.';

  @override
  String get savedThemesEmpty => 'Bu sunucu için kayıtlı tema bulunamadı.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId • Şu an aktif';
  }

  @override
  String get savedThemesDeleteTooltip => 'Kayıtlı temayı sil';

  @override
  String get savedThemesManageSubtitle =>
      'Bu cihaza indirilen temaları yönetin';

  @override
  String get themeEditor => 'Tema Editörü';

  @override
  String get themeEditorSubtitle => 'Moonfin Tema Editörünü tarayıcınızda açın';

  @override
  String get homeScreen => 'Ana Sayfa';

  @override
  String get bottomBar => 'Alt Bar';

  @override
  String get homeRowsStyleClassic => 'Klasik';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsSection => 'Ana Sayfa Satırları';

  @override
  String get homeRowDisplay => 'Ana Sayfa Satır Gösterimi';

  @override
  String get homeRowSections => 'Ana Sayfa Satır Bölümleri';

  @override
  String get homeRowToggles => 'Ana Sayfa Satır Ayarları';

  @override
  String get homeRowTogglesSubtitle =>
      'Kütüphane kaynaklı ana sayfa satır kategorilerini etkinleştirin veya devre dışı bırakın';

  @override
  String get homeRowTogglesDescription =>
      'Satırları Ana Sayfa Bölümleri\'nde göstermek için aşağıdaki anahtarları etkinleştirin.';

  @override
  String get rowsType => 'Satır Tipi';

  @override
  String get rowsTypeDescription =>
      'Klasik mod, satır başına görsel türünü ve bilgi katmanını korur. Modern mod ise dikey görsellerden yatay arka planlara uzanan satırlar kullanır.';

  @override
  String get sortOrder => 'Sıralama Düzeni';

  @override
  String get ascending => 'Artan';

  @override
  String get descending => 'Azalan';

  @override
  String get displayFavoritesRows => 'Favoriler Satırlarını Görüntüle';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Favori Filmleri, Dizileri ve diğer favori satırlarını Ana Sayfa Bölümlerinde göster.';

  @override
  String get favoritesRowSorting => 'Favoriler Satırı Sıralaması';

  @override
  String get favoritesRowSortingDescription =>
      'Favori satırlarını eklenme tarihine, çıkış tarihine, alfabetik sıraya ve daha fazlasına göre sıralayın.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Favoriler satırlarını artan veya azalan sırada sıralayın.';

  @override
  String get displayCollectionsRows => 'Koleksiyon Satırlarını Göster';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Koleksiyon satırlarını Ana Sayfa Bölümlerinde göster.';

  @override
  String get collectionsRowSorting => 'Koleksiyon Satırı Sıralaması';

  @override
  String get collectionsRowSortingDescription =>
      'Koleksiyonlar satırlarını ekleme tarihine, çıkış tarihine, alfabetik sıraya ve daha fazlasına göre sıralayın.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Koleksiyonlar satırlarını artan veya azalan sırada sıralayın.';

  @override
  String get collectionsRowShowEpisodes => 'Tekil Bölümleri Göster';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Her bölümü ayrı ayrı göstermek için dizileri genişlet.';

  @override
  String get displayGenresRows => 'Tür Satırlarını Göster';

  @override
  String get displayGenresRowsSubtitle =>
      'Ana Sayfa Bölümlerinde Türler satırlarını göster.';

  @override
  String get genresRowSorting => 'Türler Satırı Sıralaması';

  @override
  String get genresRowSortingDescription =>
      'Türler satırlarını ekleme tarihine, çıkış tarihine, alfabetik sıraya ve daha fazlasına göre sıralayın.';

  @override
  String get genresRowSortOrderDescription =>
      'Türler satırlarını artan veya azalan sırada sıralayın.';

  @override
  String get genresRowItems => 'Türler Satırı Ögeleri';

  @override
  String get genresRowItemsDescription =>
      'Türler satırlarında Filmleri, Dizileri veya her ikisini birden göster.';

  @override
  String get displayStudiosRows => 'Stüdyo Satırını Göster';

  @override
  String get displayStudiosRowsSubtitle =>
      'Stüdyo satırını Ana Sayfa Bölümlerinde göster.';

  @override
  String get studiosRowSorting => 'Stüdyo Satırı Sıralaması';

  @override
  String get studiosRowSortingDescription =>
      'Stüdyo satırı isme göre, son eklenenlere göre ve daha fazlasına göre sıralanır.';

  @override
  String get studiosRowSortOrderDescription =>
      'Artan veya azalan sıralama düzenini seçin.';

  @override
  String get selectStudiosToInclude => 'Dahil Edilecek Stüdyoları Seçin';

  @override
  String get selectStudiosToIncludeDescription =>
      'Ana satıra hangi stüdyoların dahil edileceğini seçin.';

  @override
  String get selectAllStudios => 'Tümünü Seç';

  @override
  String get deselectAllStudios => 'Tümünün Seçimini Kaldır';

  @override
  String get tvStudiosFilter => 'TV Stüdyoları';

  @override
  String get movieStudiosFilter => 'Film Stüdyoları';

  @override
  String get selectedStudiosFilter => 'Seçilen Stüdyolar';

  @override
  String get unselectedStudiosFilter => 'Seçilmemiş Stüdyolar';

  @override
  String get filtersHeader => 'Filtreler';

  @override
  String get showHeader => 'Göster';

  @override
  String get displayPlaylistsRows => 'Oynatma Listesi Satırlarını Göster';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Oynatma listesi satırlarını Ana Sayfa Bölümleri\'nde göster.';

  @override
  String get playlistsRowSorting => 'Oynatma Listesi Satır Sıralaması';

  @override
  String get playlistsRowSortingDescription =>
      'Oynatma listesi satırlarını ekleme tarihi, yayınlanma tarihi, alfabetik ve daha fazlasına göre sıralayın.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Oynatma listesi satırlarını artan veya azalan sırada sıralayın.';

  @override
  String get playlistsRowShowEpisodes => 'Tekil Bölümleri Göster';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Her bölümü ayrı ayrı göstermek için dizileri genişlet.';

  @override
  String get displayAudioRows => 'Ses Satırlarını Göster';

  @override
  String get displayAudioRowsSubtitle =>
      'Ana Sayfa Bölümlerinde Ses Satırlarını Göster.';

  @override
  String get audioRowsSorting => 'Ses Satırları Sıralaması';

  @override
  String get audioRowsSortingDescription =>
      'Ses satırlarını eklenme tarihine, çıkış tarihine, alfabetik sıraya ve daha fazlasına göre sıralayın.';

  @override
  String get audioRowsSortOrderDescription =>
      'Ses satırlarını artan veya azalan sırada sıralayın.';

  @override
  String get audioPlaylists => 'Ses Oynatma Listeleri';

  @override
  String get appearance => 'Görünüm';

  @override
  String get layout => 'Düzen';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Klavye';

  @override
  String get navButtons => 'Butonlar';

  @override
  String get rendering => 'Render Etme';

  @override
  String get mpvConfiguration => 'MPV ayarı';

  @override
  String get cardSize => 'Ana Sayfa Satırı Kart Gösterim Boyutu';

  @override
  String get externalPlayerApp => 'Harici oynatıcı';

  @override
  String get externalPlayerAppDescription =>
      'Üzerine uzun basarak oynatma seçeneğini etkinleştirmek için harici oynatıcıyı ayarlayın';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Oynatma başladığında uygulama seçiciyi göster.';

  @override
  String get loadingInstalledPlayers => 'Yüklü oynatıcılar yükleniyor…';

  @override
  String get connection => 'Bağlantı';

  @override
  String get audioTranscodeTarget => 'Ses Yeniden Kodlama Hedefi';

  @override
  String get passthrough => 'Doğrudan Geçiş (Passthrough)';

  @override
  String get supportedOnThisDevice => 'Bu cihazda destekleniyor';

  @override
  String get notSupportedOnThisDevice => 'Bu cihazda desteklenmiyor';

  @override
  String get mediaPlayerBehavior => 'Medya Oynatıcı Davranışı';

  @override
  String get playbackEnhancements => 'Oynatma İyileştirmeleri';

  @override
  String get alwaysOn => 'Her zaman açık.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      '\"Jeneriği Atla\" yerine \"Sıradaki Bölüm Ekranını\" yerleştir';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      '\"Jeneriği Atla\" butonu yerine \"Sıradaki Bölüm\" ekranını göster.';

  @override
  String get playerRouting => 'Oynatıcı Yönlendirme';

  @override
  String get preferSoftwareDecoders => 'Yazılımsal kod çözücüleri tercih et';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Donanımsal kod çözücülerden önce FFmpeg (ses) ve libgav1 (AV1) kullan. HDMI ses doğrudan geçişi (passthrough) bozulursa devre dışı bırak.';

  @override
  String get useExternalPlayer => 'Her zaman harici oynatıcı kullan';

  @override
  String get useExternalPlayerSubtitle =>
      'Android TV\'de video oynatmayı seçtiğiniz harici uygulamada açın.';

  @override
  String get automaticQueuing => 'Otomatik Sıraya Ekleme';

  @override
  String get preferSdhSubtitles => 'SDH altyazıları tercih et';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Otomatik seçim yaparken SDH/CC altyazı parçalarına öncelik ver.';

  @override
  String get webDiagnostics => 'Web Tanılama';

  @override
  String get webDiagnosticsTitle => 'Moon TV Web Tanılama';

  @override
  String get webDiagnosticsIntro =>
      'Tarayıcı bağlantı sorunlarını (CORS, karma içerik ve keşif ayarları) tanılamak için bu sayfayı kullanın.';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Karma İçerik Hatası Tespit Edildi';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'CORS/Ön Kontrol Hatası Tespit Edildi';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV, bir HTTPS sayfasının HTTP sunucu URL\'sini çağırmaya çalıştığını tespit etti. Tarayıcılar, bu isteği henüz sunucunuza ulaşmadan engeller.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV, genellikle medya sunucusundaki eksik CORS veya ön kontrol (preflight) üst bilgilerinden kaynaklanan, tarayıcı düzeyinde bir istek hatası tespit etti.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'Hedef URL: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detay: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext =>
      'Mevcut Çalışma Zamanı Bağlamı';

  @override
  String get webDiagnosticsOrigin => 'Kaynak';

  @override
  String get webDiagnosticsScheme => 'Protokol';

  @override
  String get webDiagnosticsPluginMode => 'Eklenti Modu';

  @override
  String get webDiagnosticsWebRtcScan => 'WebRTC Taraması';

  @override
  String get webDiagnosticsForcedServerUrl => 'Zorunlu Sunucu URL\'si';

  @override
  String get webDiagnosticsDefaultServerUrl => 'Varsayılan Sunucu URL\'si';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'Keşif Vekil Sunucu URL\'si';

  @override
  String get notConfigured => 'Yapılandırılmadı';

  @override
  String get webDiagnosticsMixedContent => 'Karma İçerik';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Bu sayfa HTTPS üzerinden yüklendi, ancak yapılandırılan URL\'lerden biri veya daha fazlası HTTP. Tarayıcılar, HTTPS sayfalarının HTTP API\'lerini çağırmasını engeller.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Çözüm: Medya sunucunuzu veya vekil sunucu (proxy) uç noktanızı HTTPS üzerinden sunun ya da Moon TV\'i yalnızca güvenilir yerel ağlarda HTTP üzerinden yükleyin.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Mevcut çalışma zamanı ayarlarında bariz bir karma içerik yapılandırması tespit edilmedi.';

  @override
  String get webDiagnosticsCorsChecklist => 'CORS Kontrol Listesi';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '• Access-Control-Allow-Origin üst bilgisinde tarayıcı kaynağına izin verin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '• Access-Control-Allow-Headers üst bilgisine Authorization, X-Emby-Authorization ve X-Emby-Token değerlerini dahil edin.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '• Akış ve sarma işlevleri için Content-Range ve Accept-Ranges üst bilgilerini dışa aktarın (expose).';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '• OPTIONS ön kontrol (preflight) isteklerine 204 yanıtı döndürün.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Örnek Üst Bilgi Parçacığı (nginx tarzı)';

  @override
  String get note => 'Not';

  @override
  String get webDiagnosticsNonWebNote =>
      'Bu tanılama rotası web sürümleri için tasarlanmıştır. Eğer bunu başka bir platformda görüyorsanız, yapılan kontroller sizin için geçerli olmayabilir.';

  @override
  String get backToServerSelect => 'Sunucu Seçimine Dön';

  @override
  String get signOutAllUsers => 'Tüm Kullanıcıların Oturumunu Kapat';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Mikrofon izni kalıcı olarak reddedildi. Sistem ayarlarından izni etkinleştirin.';

  @override
  String get voiceSearchPermissionRequired =>
      'Sesli arama için mikrofon izni gereklidir.';

  @override
  String get voiceSearchNoMatch => 'Anlaşılamadı. Tekrar deneyin.';

  @override
  String get voiceSearchNoSpeechDetected => 'Konuşma algılanmadı.';

  @override
  String get voiceSearchMicrophoneError => 'Mikrofon hatası.';

  @override
  String get voiceSearchNeedsInternet =>
      'Sesli arama için internet bağlantısı gereklidir.';

  @override
  String get voiceSearchServiceBusy =>
      'Sesli arama servisi meşgul. Tekrar deneyin.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Mikrofon izni kalıcı olarak reddedildi.';

  @override
  String get microphonePermissionDenied => 'Mikrofon izni reddedildi.';

  @override
  String get speechRecognitionUnavailable =>
      'Ses tanıma özelliği bu cihazda kullanılamıyor.';

  @override
  String get openIosRoutePicker => 'iOS Ses/Video Aktarımını Aç';

  @override
  String get airPlayRoutePickerUnavailable =>
      'AirPlay özelliği bu cihazda kullanılamıyor.';

  @override
  String get videos => 'Videolar';

  @override
  String get trailers => 'Fragmanlar';

  @override
  String get programs => 'Programlar';

  @override
  String get songs => 'Şarkılar';

  @override
  String get photoAlbums => 'Fotoğraf Albümleri';

  @override
  String get photos => 'Fotoğraflar';

  @override
  String get people => 'Kişiler';

  @override
  String get recentlyReleasedEpisodes => 'Son Yayınlanan Bölümler';

  @override
  String get watchAgain => 'Yeniden İzle';

  @override
  String get guestAppearances => 'Konuk Olduğu Bölümler';

  @override
  String get appearancesSeerr => 'Rol Aldığı Yapımlar';

  @override
  String get crewContributionsSeerr => 'Ekip Katkıları';

  @override
  String get watchWithGroup => 'Grupça İzle';

  @override
  String get errors => 'Hatalar';

  @override
  String get warnings => 'Uyarılar';

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Tarayıcıda Aç';

  @override
  String get embeddedBrowserNotAvailable =>
      'Gömülü tarayıcı bu platformda kullanılamıyor.';

  @override
  String get adminRestartServerConfirmation =>
      'Sunucuyu yeniden başlatmak istediğinize emin misiniz?';

  @override
  String get adminShutdownServerConfirmation =>
      'Sunucuyu kapatmak istediğinize emin misiniz? Sunucuyu daha sonra manuel olarak yeniden başlatmanız gerekecektir.';

  @override
  String get internal => 'Dahili';

  @override
  String get idle => 'Boşta';

  @override
  String get os => 'İşletim Sistemi';

  @override
  String get adminNoUsersFound => 'Kullanıcı Bulunamadı';

  @override
  String get adminNoUsersMatchSearch =>
      'Aramanızla eşleşen kullanıcı bulunamadı';

  @override
  String get adminNoDevicesFound => 'Cihaz bulunamadı';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Mevcut filtrelere uygun cihaz bulunamadı';

  @override
  String get passwordSet => 'Şifre belirlendi';

  @override
  String get noPasswordConfigured => 'Şifre belirlenmedi';

  @override
  String get remoteAccess => 'Uzaktan Erişim';

  @override
  String get localOnly => 'Sadece Yerel Ağ';

  @override
  String get adminMediaAnalyticsLoadFailed => 'Medya analizleri yüklenemedi';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Tüm medya kütüphanelerinin ortak istatistikleri.';

  @override
  String get analyticsTopArtists => 'En Çok Dinlenen Sanatçılar';

  @override
  String get analyticsTopAuthors => 'En Çok Okunan Yazarlar';

  @override
  String get analyticsTopContributors => 'En Çok Katkıda Bulunanlar';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kütüphane',
      one: '1 Kütüphane',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Bu seçim için henüz dizine eklenmiş medya toplamı bulunmuyor.';

  @override
  String get analyticsLibraryDetails => 'Kütüphane Detayları';

  @override
  String get analyticsLibraryBreakdown => 'Kütüphane Dağılımı';

  @override
  String get analyticsNoLibrariesAvailable => 'Kullanılabilir kütüphane yok.';

  @override
  String get adminServerAdministrationTitle => 'Sunucu Yönetimi';

  @override
  String get adminServerPathData => 'Veri';

  @override
  String get adminServerPathImageCache => 'Görsel Önbelleği';

  @override
  String get adminServerPathCache => 'Önbellek';

  @override
  String get adminServerPathLogs => 'Günlükler';

  @override
  String get adminServerPathMetadata => 'Meta Veri';

  @override
  String get adminServerPathTranscode => 'Dönüştür';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Bu sunucu tarafından hiçbir sunucu yolu döndürülmedi.';

  @override
  String adminPercentUsed(int percent) {
    return '%$percent kullanıldı';
  }

  @override
  String get userActivity => 'Kullanıcı Hareketleri';

  @override
  String get systemEvents => 'Sistem Olayları';

  @override
  String get needsAttention => 'İşlem Gerekiyor';

  @override
  String get adminDrawerSectionServer => 'Sunucu';

  @override
  String get adminDrawerSectionPlayback => 'Oynatma';

  @override
  String get adminDrawerSectionDevices => 'Cihazlar';

  @override
  String get adminDrawerSectionAdvanced => 'Gelişmiş';

  @override
  String get adminDrawerSectionPlugins => 'Eklentiler';

  @override
  String get adminDrawerSectionLiveTv => 'Canlı TV';

  @override
  String get homeVideos => 'Kişisel Videolar';

  @override
  String get mixedContent => 'Karma İçerik';

  @override
  String get homeVideosAndPhotos => 'Kişisel Videolar & Fotoğraflar';

  @override
  String get mixedMoviesAndShows => 'Karışık Film & Diziler';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Kayıt bulunamadı';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return '.$extension arşivi içinde hiç resim sayfası bulunamadı.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Gömülü oynatıcı hatası ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'EPUB okuyucu hatası ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'Okuyucu için yerel dosya bulunamadı: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return '$uri adresinden kitap verileri açılırken HTTP $status hatası alındı';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Okunabilir bir kitap bağlantı noktası bulunamadı';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Desteklenmeyen çizgi roman arşiv formatı: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'CBR çıkarma eklentisi bu platformda mevcut değil.';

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
  String get failedToExtractCbrArchive => '.cbr arşivi çıkarılamadı.';

  @override
  String get cb7ExtractionUnavailable =>
      'CB7 çıkarma işlemi bu platformda mevcut değil.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'CB7 çıkarma eklentisi bu platformda mevcut değil.';

  @override
  String get closeGenrePanel => 'Tür panelini kapat';

  @override
  String get loadingShuffle => 'Karışık liste yükleniyor…';

  @override
  String get libraryShuffleLabel => 'KÜTÜPHANEYİ KARIŞTIR';

  @override
  String get randomShuffleLabel => 'RASTGELE KARIŞTIR';

  @override
  String get genresShuffleLabel => 'TÜRLERİ KARIŞTIR';

  @override
  String get autoHdrSwitching => 'Otomatik HDR Geçişi';

  @override
  String get autoHdrSwitchingDescription =>
      'HDR video oynatılırken HDR\'ı otomatik olarak etkinleştirir ve çıkışta ekran modunu eski haline getirir.';

  @override
  String get whenFullscreen => 'Tam ekrandayken';

  @override
  String get changeArtwork => 'Görseli Değiştir';

  @override
  String get missing => 'Kayıp';

  @override
  String get transcodingLimits => 'Dönüştürme Sınırları';

  @override
  String get clearAllArtworkButton => 'Tüm görseller silinsin mi?';

  @override
  String get clearAllArtworkWarning =>
      'İndirilen tüm görselleri temizlemek istediğinize emin misiniz?';

  @override
  String get confirmClear => 'Silmeyi Onayla';

  @override
  String confirmClearMessage(String itemType) {
    return 'Bu nesneyi ($itemType) temizlemek istediğinize emin misiniz?';
  }

  @override
  String get uploadButton => 'Yükle?';

  @override
  String get resolutionLabel => 'Çözünürlük: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Görselleri yalnızca arayüz dilinde göster';

  @override
  String get confirmClearAll => 'Tümünü Temizlemeyi Onayla';

  @override
  String get imageUploadSuccess => 'Görsel başarıyla yüklendi!';

  @override
  String imageUploadFailed(String error) {
    return 'Görsel yüklenemedi: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Görsel ayarlanamadı: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Görsel silinemedi: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Tüm görseller temizlenemedi: $error';
  }

  @override
  String get yes => 'Evet';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Arka Planlar';

  @override
  String get bannerCategory => 'Afiş';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Küçük Resim';

  @override
  String get artCategory => 'Görsel';

  @override
  String get discArtCategory => 'Disk Görseli';

  @override
  String get screenshotCategory => 'Ekran Görüntüsü';

  @override
  String get boxCoverCategory => 'Kutu Kapağı';

  @override
  String get boxRearCoverCategory => 'Kutu Arka Kapağı';

  @override
  String get menuArtCategory => 'Menü Görseli';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'arka plan';

  @override
  String get confirmItemBanner => 'afiş';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'küçük resim';

  @override
  String get confirmItemArt => 'görsel';

  @override
  String get confirmItemDiscArt => 'disk görseli';

  @override
  String get confirmItemScreenshot => 'ekran görüntüsü';

  @override
  String get confirmItemBoxCover => 'kutu kapağı';

  @override
  String get confirmItemBoxRearCover => 'kutu arka kapağı';

  @override
  String get confirmItemMenuArt => 'menü görseli';

  @override
  String get resolutionAll => 'Tümü';

  @override
  String get resolutionHigh => 'Yüksek (1080p+)';

  @override
  String get resolutionMedium => 'Orta (720p)';

  @override
  String get resolutionLow => 'Düşük (<720p)';

  @override
  String get sources => 'Kaynaklar';

  @override
  String get audiobookChapters => 'Bölümler';

  @override
  String get audiobookBookmarks => 'Yer İmleri';

  @override
  String get audiobookNotes => 'Notlar';

  @override
  String get audiobookQueue => 'Sıra';

  @override
  String get audiobookTimeline => 'Zaman Çizelgesi';

  @override
  String get audiobookTimelineEmpty => 'Zaman Çizelgesi boş';

  @override
  String get audiobookFocusedTimeline => 'Odaklanmış Zaman Çizelgesi';

  @override
  String get audiobookExportBookmarks => 'Yer İmlerini Dışarı Aktar';

  @override
  String get audiobookExportNotes => 'Notları Dışarı Aktar';

  @override
  String get audiobookExportAll => 'Hepsini Dışarı Aktar';

  @override
  String audiobookExportSuccess(String path) {
    return '$path konumuna aktarıldı';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Dışarı aktarma başarısız: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Şarkı Sözleri';

  @override
  String get audiobookAddBookmark => 'Yer İmi Ekle';

  @override
  String get audiobookAddNote => 'Not Ekle';

  @override
  String get audiobookEditNote => 'Notu Düzenle';

  @override
  String get audiobookNoteHint => 'Bu ana not ekle';

  @override
  String get audiobookSleepTimer => 'Uyku Zamanlayıcısı';

  @override
  String get audiobookSleepOff => 'Kapalı';

  @override
  String get audiobookSleepEndOfChapter => 'Bölüm sonunda';

  @override
  String get audiobookSleepCustom => 'Özel';

  @override
  String audiobookSleepRemaining(String remaining) {
    return '$remaining kaldı';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk',
      one: '1 dk',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Oynatma Hızı';

  @override
  String get audiobookRemainingTime => 'Kalan Süre';

  @override
  String get audiobookElapsedTime => 'Geçen Süre';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return '$seconds sn geri';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return '$seconds sn ileri';
  }

  @override
  String get audiobookPreviousChapter => 'Bir Önceki Bölüm';

  @override
  String get audiobookNextChapter => 'Bir Sonraki Bölüm';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Bölüm: $current / $total';
  }

  @override
  String get audiobookNoChapters => 'Bölüm bulunamadı';

  @override
  String get audiobookNoBookmarks => 'Henüz yer işareti yok';

  @override
  String get audiobookNoNotes => 'Henüz not yok';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Yer işareti $position konumuna eklendi';
  }

  @override
  String get audiobookSpeedReset => '1.0x hızına sıfırla';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Kaydet';

  @override
  String get audiobookCancel => 'İptal Et';

  @override
  String get audiobookDelete => 'Sil';

  @override
  String get subtitlePreferences => 'Altyazı Ayarları';

  @override
  String get subtitlePreferencesDescription =>
      'Altyazı modlarını, varsayılan dilleri, görünümü ve oluşturma seçeneklerini değiştirin.';

  @override
  String get subtitleRendering => 'Altyazı Oluşturma';

  @override
  String get displayOptions => 'Görüntüleme Seçenekleri';

  @override
  String get releaseDateAscending => 'Çıkış Tarihi (Eskiden Yeniye)';

  @override
  String get releaseDateDescending => 'Çıkış Tarihi (Yeniden Eskiye)';

  @override
  String get groupContributions => 'Grup Katkıları';

  @override
  String get groupMultipleRoles => 'Birden Fazla Rolü Grupla';

  @override
  String get libraryWriteAccessWarningTitle => 'Kitaplık Yazma İzni Uyarısı';

  @override
  String get libraryWriteAccessHowToFix => 'Bu sorun nasıl çözülür:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Sunucudaki medya kitaplığı klasörleriniz için Jellyfin hizmet kullanıcısına (örn. jellyfin veya Docker PUID/PGID) yazma izinleri tanımlayın.\n\n2. Veya Jellyfin Kontrol Paneli -> Kitaplıklar bölümüne gidin, bu kitaplığı düzenleyin ve görselleri Jellyfin\'in dahili veritabanında saklamak için \'Görselleri medya klasörlerine kaydet\' seçeneğini devre dışı bırakın.';

  @override
  String get dismiss => 'Yoksay';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return '\'$libraryName\' kütüphaneniz, görselleri doğrudan medya klasörlerine kaydedecek şekilde yapılandırılmış (\'Görselleri medya klasörlerine kaydet\' seçeneği etkin). Ancak Jellyfin yazma erişimini test etti ve bu dizine dosya yazma izni olmadığını belirledi:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Jellyfin görselleri güncelleyemedi. Kütüphaneniz, görselleri doğrudan medya klasörlerine kaydedecek şekilde yapılandırılmış (\'Görselleri medya klasörlerine kaydet\' seçeneği etkin). Bu hata genellikle Jellyfin sunucu işleminin, medya dizinlerinize dosya yazma izni olmadığında meydana gelir.';

  @override
  String get externalLists => 'Harici Listeler';

  @override
  String get replay => 'Tekrar';

  @override
  String get fileInformation => 'Dosya Bilgisi';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Boyut: $size  •  Format: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Tüm Ses Parçalarını Göster ($count)';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Tüm Altyazıları Göster ($count)';
  }

  @override
  String get checkingDirectPlay =>
      'Doğrudan Oynatma uyumluluğu kontrol ediliyor…';

  @override
  String get directPlayCapabilityLabel => 'Doğrudan Oynatma Uyumluluğu: ';

  @override
  String get forced => 'Zorunlu';

  @override
  String get transcodeContainerNotSupported =>
      'Kapsayıcı biçimi oynatıcı tarafından desteklenmiyor.';

  @override
  String get transcodeVideoCodecNotSupported => 'Video kodeki desteklenmiyor.';

  @override
  String get transcodeAudioCodecNotSupported => 'Ses kodeki desteklenmiyor.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Altyazı biçimi desteklenmiyor (videoya gömülmesi gerekiyor).';

  @override
  String get transcodeAudioProfileNotSupported => 'Ses profili desteklenmiyor.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Video profili desteklenmiyor.';

  @override
  String get transcodeVideoLevelNotSupported =>
      'Video seviyesi desteklenmiyor.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Video çözünürlüğü bu cihaz tarafından desteklenmiyor.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Video bit derinliği desteklenmiyor.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Video kare hızı desteklenmiyor.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Dosya bit hızı, oynatıcının akış sınırını aşıyor.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Video bit hızı, akış sınırını aşıyor.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Ses bit hızı, akış sınırını aşıyor.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Ses kanalı sayısı desteklenmiyor.';

  @override
  String get sortAlphabetical => 'Alfabetik';

  @override
  String get sortReleaseAscending => 'Yayın Tarihine Göre (Eskiden Yeniye)';

  @override
  String get sortReleaseDescending => 'Yayın Tarihine Göre (Yeniden Eskiye)';

  @override
  String get sortCustomDragDrop => 'Özel (Sürükle-Bırak)';

  @override
  String get playlistSortOptions => 'Oynatma Listesi Sıralama Seçenekleri';

  @override
  String get resetSort => 'Sıralamayı Sıfırla';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'S$season:E$episode Bölümünü Yeniden İzle';
  }

  @override
  String get rewatchPlaylist => 'Oynatma Listesini Yeniden İzle';

  @override
  String get noSubtitlesFound => 'Altyazı bulunamadı.';

  @override
  String get adminControls => 'Yönetici Kontrolleri';

  @override
  String get impellerRendering => 'İşleme motoru (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller, daha akıcı animasyonlar ve daha az takılma sağlayan Flutter\'ın modern GPU işleme motorudur. Bazı TV kutularında (TV Box) ve eski grafik işlemcilerde (GPU) ekran bozulmalarına veya siyah ekrana neden olabilir; bu gibi durumlarla karşılaşırsanız özelliği Kapatın. Otomatik seçeneği, cihazınız için en iyi varsayılanı belirler. Değişiklikleri uygulamak için Moon TV\'i yeniden başlatın.';

  @override
  String get impellerAuto => 'Otomatik';

  @override
  String get impellerOn => 'Açık';

  @override
  String get impellerOff => 'Kapalı';

  @override
  String get impellerRestartTitle => 'Yeniden Başlatma Gerekiyor';

  @override
  String get impellerRestartMessage =>
      'İşleme motorunu değiştirmek için Moon TV\'in yeniden başlatılması gerekiyor. Değişiklikleri uygulamak için uygulamayı şimdi kapatın ve ardından tekrar açın.';

  @override
  String get impellerCloseNow => 'Uygulamayı Şimdi Kapat';

  @override
  String get adminRefreshLibrary => 'Kütüphaneyi Yenile';

  @override
  String get adminRefreshAllLibraries => 'Bütün Kütüphaneleri Yenile';

  @override
  String get adminRepoSortDateOldest => 'Ekleme Tarihi (Önce En Eski)';

  @override
  String get adminRepoSortDateNewest => 'Ekleme Tarihi (Önce En Yeni)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetik (A\'dan Z\'ye)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetik (Z\'den A\'ya)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Sunucu Analizleri Yükleniyor... %$percentage';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource => 'Kaynağa göre eşle';

  @override
  String get imdbTop250Movies => 'IMDB En İyi 250 Film';

  @override
  String get imdbTop250TvShows => 'IMDB En İyi 250 Dizi';

  @override
  String get imdbMostPopularMovies => 'IMDB En Popüler Filmler';

  @override
  String get imdbMostPopularTvShows => 'IMDB En Popüler Diziler';

  @override
  String get imdbLowestRatedMovies => 'IMDB En Düşük Puanlı Filmler';

  @override
  String get imdbTopEnglishMovies => 'IMDB En Yüksek Puanlı İngilizce Filmler';

  @override
  String get addToWatchlist => 'İzleme Listesine Ekle';

  @override
  String get removeFromWatchlist => 'İzleme Listesinden Sil';

  @override
  String get watchlistUpdateFailed => 'İzleme listesi güncellenemedi';

  @override
  String get adminSearchParameters => 'Arama Parametreleri';

  @override
  String get adminCurrentMetadata => 'Mevcut Metaveri';

  @override
  String get adminLabelYear => 'Yıl';

  @override
  String get adminLabelImdbId => 'IMDb Id';

  @override
  String get adminLabelTmdbMovieId => 'TheMovieDb Film ID';

  @override
  String get adminLabelTmdbBoxSetId => 'TheMovieDb Koleksiyon Id';

  @override
  String get adminLabelTvdbBoxSetId => 'TheTVDB Koleksiyon Id';

  @override
  String get adminLabelTvdbId => 'TheTVDB Sayısal ID';

  @override
  String get adminLabelTvdbSlug => 'TheTVDB Slug Film ID';

  @override
  String get adminReplaceImages => 'Mevcut görselleri değiştir';

  @override
  String get adminBackToSearch => 'Arama Kriterlerine Dön';

  @override
  String get grouping => 'Gruplama';

  @override
  String get groupByType => 'Türe Göre Grupla';

  @override
  String get playlistTypes => 'Oynatma Listesi Türleri';

  @override
  String get playlistTypeVideo => 'Video';

  @override
  String get playlistTypeAudio => 'Ses (Müzik)';

  @override
  String get playlistTypeAudiobook => 'Sesli Kitap';

  @override
  String get playlistTypeBook => 'Kitap';

  @override
  String get playlistTypePhoto => 'Resim';

  @override
  String get playlistTypeMixed => 'Karışık';

  @override
  String get videoPlaylistsSection => 'Video Oynatma Listeleri';

  @override
  String get audioPlaylistsSection => 'Ses Oynatma Listesi';

  @override
  String get audiobookPlaylistsSection => 'Sesli Kitap Oynatma Listesi';

  @override
  String get bookPlaylistsSection => 'Kitap Oynatma Listesi';

  @override
  String get photoPlaylistsSection => 'Resim Oynatma Listesi';

  @override
  String get mixedPlaylistsSection => 'Karışık Oynatma Listesi';

  @override
  String get playbackTimeDisplay => 'İlerleme Çubuğu Süresi';

  @override
  String get settingsPlaybackTimeDisplayDescription =>
      'Oynatma ilerleme çubuğunun etrafında hangi zaman etiketlerinin görüneceğini seçin.';

  @override
  String get playbackTimeTotal => 'Toplam süre';

  @override
  String get playbackTimeRemaining => 'Kalan süre';

  @override
  String get playbackTimeEndsAt => 'Bitiş Saati';

  @override
  String get playbackTimeElapsed => 'Geçen süre';

  @override
  String get playbackTimeVideoSection => 'Video Oynatıcı';

  @override
  String get playbackTimeMusicSection => 'Müzik Oynatıcı';

  @override
  String get playbackTimeSlotDescription =>
      'Burada ne gösterileceğini seçin veya gizleyin.';

  @override
  String get playbackTimeAboveBarLeft => 'Çubuğun üstünde, sol';

  @override
  String get playbackTimeAboveBarCenter => 'Çubuğun üstünde, orta';

  @override
  String get playbackTimeAboveBarRight => 'Çubuğun üstünde, sağ';

  @override
  String get playbackTimeBelowBarLeft => 'Çubuğun altında, sol';

  @override
  String get playbackTimeBelowBarCenter => 'Çubuğun altında, orta';

  @override
  String get playbackTimeBelowBarRight => 'Çubuğun altında, sağ';

  @override
  String get settingsMusicPlaybackTimeDescription =>
      'Müzik ilerleme çubuğunun sağ tarafında ne gösterileceğini seçin.';

  @override
  String get groupByTitle => 'Grupla';

  @override
  String get groupByDecade => 'On yıl (Yıl)';

  @override
  String get groupByParentalRating => 'Ebeveyn Derecelendirmesi';

  @override
  String get groupByStudio => 'Stüdyo';

  @override
  String get showAlphabeticalFilters => 'Alfabeyi Göster';

  @override
  String get personalRatingStyle => 'Kişisel derecelendirme tarzı';

  @override
  String get personalRatingThumbs => 'Beğen / Beğenme';

  @override
  String get personalRatingStars => '5 yıldız';

  @override
  String get personalRatingNumeric => '10 üzerinden sayısal puan';

  @override
  String get rate => 'Puan';

  @override
  String get like => 'Beğen';

  @override
  String get dislike => 'Beğenme';

  @override
  String get personalRatingClear => 'Derecelendirmeyi Sil';

  @override
  String get personalRatingRated => 'Derecelendirilmiş';

  @override
  String get personalRatingMine => 'Derecelendirmem';

  @override
  String get personalRatingSaveFailed => 'Derecelendirme kaydedilemedi';

  @override
  String get increase => 'Yükselme';

  @override
  String get decrease => 'Azalma';

  @override
  String personalRatingOutOfTen(String rating) {
    return '$rating / 10';
  }

  @override
  String personalRatingOutOfFive(String rating) {
    return '$rating / 5';
  }

  @override
  String get filterInProgress => 'Devam Ediyor';

  @override
  String get filterUnreleased => 'Yayınlanmadı';

  @override
  String get filterTrailers => 'Fragmanlar';

  @override
  String get filterExtras => 'Özel Özellikler';

  @override
  String get filterThemeSongs => 'Tema Şarkıları';

  @override
  String get filterThemeVideos => 'Tema Videoları';

  @override
  String get source => 'Kaynak';

  @override
  String get years => 'Yıllar';

  @override
  String get audioLanguage => 'Ses Dili';

  @override
  String get subtitleLanguage => 'Altyazı Dili';

  @override
  String get clearFilters => 'Filtreyi Temizle';

  @override
  String get seerrShortcutsRow => 'Göz At';

  @override
  String get seerrReleased => 'Yayınlandı';

  @override
  String get seerrMinRating => 'Minimum Decerelendirme';

  @override
  String get seerrMinVotes => 'Minimum Oy';

  @override
  String get seerrOriginalLanguage => 'Orijinal Dil';

  @override
  String get seerrRuntime => 'Süre';

  @override
  String get subtitleHdrSeparate => 'Ayrı HDR Stili';

  @override
  String get subtitleHdrSeparateSubtitle =>
      'HDR\'de beyaz renkler SDR\'ye göre çok daha parlaktır; bu nedenle buradaki daha sönük bir stil göz almasını (parlama yapar) engeller';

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
  String get scrollSensitivity => 'Kaydırma Hassasiyeti';

  @override
  String get scrollSensitivitySubtitle =>
      'Fare tekerleğinin bir çentik (tık) hareketle ne kadar kaydıracağı';

  @override
  String get mediaDetailsAndSpoilers => 'Medya Ayrıntıları ve Spoiler\'lar';

  @override
  String get openTrailersExternally => 'Fragmanları Harici Uygulamada Aç';

  @override
  String get openTrailersExternallySubtitle =>
      'Fragmanlar yerleşik oynatıcı yerine YouTube uygulamasında veya tarayıcıda açılır';

  @override
  String get hideDetailsMediaDescription =>
      'Ayrıntılar Sayfasında Medya Açıklamasını Gizle';

  @override
  String get hideDetailsMediaDescriptionSubtitle =>
      'Film veya bölüm açıklama metnini gizler.';

  @override
  String get detailUseSeriesThumbnails =>
      'Ayrıntılar Sayfasında Dizi Küçük Resimlerini Kullan';

  @override
  String get detailUseSeriesThumbnailsSubtitle =>
      'Klasik ayrıntılar sayfasındaki tüm küçük resimleri dizi küçük resmiyle değiştir';

  @override
  String get hideHomeMediaDescription => 'Ana Sayfada Medya Açıklamasını Gizle';

  @override
  String get hideHomeMediaDescriptionSubtitle =>
      'Film veya bölüm açıklama metnini gizler.';

  @override
  String get continueWatchingAndNextUpHeader =>
      'İzlemeye Devam Et ve Sonraki Bölümler';

  @override
  String get setupSkip => 'Kurulumu Atla';

  @override
  String get setupNavbarQuestion => 'Gezinme çubuğu nereye gitsin?';

  @override
  String get setupMediaBarQuestion =>
      'Ana ekranınızın üst kısmı nasıl görünmeli?';

  @override
  String get setupHomeRowsQuestion => 'Satırlarınız nasıl görünmeli?';

  @override
  String get setupDetailQuestion =>
      'Bir film veya dizi açıldığında nasıl görünmeli?';

  @override
  String get setupTourQuestion =>
      'Hazırsınız. İşte burada yer alan diğer şeyler.';

  @override
  String get setupStyleClassic => 'Klasik';

  @override
  String get setupStyleModern => 'Modern';

  @override
  String get setupRowsClassicHint =>
      'Kompakt. Ekranda aynı anda daha fazla satır.';

  @override
  String get setupRowsModernHint =>
      'Başlıkları altında olan daha büyük kartlar.';

  @override
  String get setupDetailClassicHint =>
      'Her şey tek bir yığın halinde ortalanmış.';

  @override
  String get setupDetailModernHint =>
      'Sinematik, oyuncu kadrosu ve ekstralar için sekmelerle birlikte.';

  @override
  String get setupPickALook => 'Bir görünüm seçin';

  @override
  String get setupTourMoreHeader => 'Ayarlarda bekleyen daha çok şey var';

  @override
  String get setupTourBulletRequests => 'Film ve dizi istekleri';

  @override
  String get setupTourBulletSyncPlay => 'SyncPlay birlikte izleme etkinlikleri';

  @override
  String get setupTourBulletThemes => 'Özel Temalar';

  @override
  String get setupTourBulletDownloads => 'Çevrimdışı indirmeler';

  @override
  String get setupTourBulletMore => 'Ve çok daha fazlası';

  @override
  String get runSetupAgain => 'Kurulumu yeniden çalıştır';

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
  String get serverMessages => 'Mesajlar';

  @override
  String get serverMessagesEmpty => 'Sunucunuzdan henüz mesaj yok';

  @override
  String get serverMessagesMarkAllRead => 'Hepsini okundu işaretle';

  @override
  String get serverMessagesShowButton => 'Mesajlar butonunu göster';

  @override
  String get serverMessagesShowButtonSubtitle =>
      'Sunucu yöneticiniz tarafından gönderilen mesajlar için menüye bir düğme ekler';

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
