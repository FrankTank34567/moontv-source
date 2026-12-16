// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Moon TV';

  @override
  String get accountPreferences => 'PREFERENSI AKUN';

  @override
  String get interfaceLanguage => 'Bahasa Antarmuka';

  @override
  String get systemLanguageDefault => 'Default Sistem';

  @override
  String get signIn => 'Masuk';

  @override
  String get empty => 'Kosong';

  @override
  String connectingToServer(String serverName) {
    return 'Menghubungkan ke $serverName';
  }

  @override
  String get quickConnect => 'Quick Connect';

  @override
  String get password => 'Kata Sandi';

  @override
  String get username => 'Nama Pengguna';

  @override
  String get email => 'Email';

  @override
  String get quickConnectInstruction =>
      'Masukkan kode ini di dashboard web server Anda:';

  @override
  String get waitingForAuthorization => 'Menunggu otorisasi...';

  @override
  String get back => 'Kembali';

  @override
  String get serverUnavailable => 'Server tidak tersedia';

  @override
  String get loginFailed => 'Gagal masuk';

  @override
  String quickConnectUnavailable(String detail) {
    return 'QuickConnect tidak tersedia: $detail';
  }

  @override
  String quickConnectUnavailableWithStatus(String status, String detail) {
    return 'QuickConnect tidak tersedia ($status): $detail';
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
  String get whosWatching => 'Siapa yang menonton?';

  @override
  String get addUser => 'Tambah Pengguna';

  @override
  String get selectServer => 'Pilih Server';

  @override
  String appVersionFooter(String version) {
    return 'Moon TV versi $version';
  }

  @override
  String get savedServers => 'Server Tersimpan';

  @override
  String get discoveredServers => 'Server yang Ditemukan';

  @override
  String get noneFound => 'Tidak ada yang ditemukan';

  @override
  String get unableToConnectToServer => 'Tidak dapat terhubung ke server';

  @override
  String get addServerConnectFailed =>
      'Couldn\'t connect to that address. Check it and try again.';

  @override
  String get addServerEncryptedConnectFailed =>
      'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.';

  @override
  String get serverNotEncrypted => 'Not encrypted';

  @override
  String get addServer => 'Tambah Server';

  @override
  String get embyConnect => 'Emby Connect';

  @override
  String get removeServer => 'Hapus Server';

  @override
  String removeServerConfirmation(String serverName) {
    return 'Hapus \"$serverName\" dari daftar server Anda?';
  }

  @override
  String get cancel => 'Batal';

  @override
  String get remove => 'Hapus';

  @override
  String get connectToServer => 'Hubungkan ke Server';

  @override
  String get serverAddress => 'Alamat Server';

  @override
  String get serverAddressHint => 'https://your-server.example.com';

  @override
  String get connect => 'Hubungkan';

  @override
  String get secureStorageUnavailable => 'Penyimpanan Aman Tidak Tersedia';

  @override
  String get secureStorageUnavailableMessage =>
      'Moon TV tidak dapat mengakses keyring sistem Anda. Login tetap dapat dilanjutkan, tetapi penyimpanan token aman mungkin tidak tersedia sampai keyring dibuka.';

  @override
  String get ok => 'OK';

  @override
  String get settingsAppearanceTheme => 'Tema Aplikasi';

  @override
  String get detailScreenStyle => 'Gaya layar detail';

  @override
  String get detailScreenStyleSubtitle =>
      'Klasik adalah tata letak Moon TV asli yang terpusat. Modern adalah tata letak sinematik yang responsif.';

  @override
  String get detailScreenStyleMoonfin => 'Klasik';

  @override
  String get detailScreenStyleModern => 'Modern';

  @override
  String get expandedTabs => 'Tab Diperluas';

  @override
  String get expandedTabsSubtitle =>
      'Tampilkan konten tab secara otomatis saat menjelajahi tab. Matikan untuk membuka dan menutup setiap tab secara manual.';

  @override
  String get showTechnicalDetails => 'Tampilkan Detail Teknis?';

  @override
  String get showTechnicalDetailsSubtitle =>
      'Tampilkan informasi codec, resolusi, dan stream pada ringkasan banner';

  @override
  String get recommendationSystem => 'Sistem Rekomendasi';

  @override
  String get recommendationSystemSubtitle =>
      'Gunakan algoritme pustaka lokal Moon TV Recommends atau metrik kemiripan TMDb online. Catatan: rekomendasi online memerlukan Jelajahi yang sudah disiapkan.';

  @override
  String get recommendationSystemMoonfin => 'Moon TV Recommends';

  @override
  String get recommendationSystemTmdb => 'Kemiripan TMDb';

  @override
  String get recommendationsApplyParentalRatingCap =>
      'Terapkan Batas Rating Orang Tua?';

  @override
  String get recommendationsApplyParentalRatingCapSubtitle =>
      'Batasi saran Moon TV Recommends berdasarkan rating orang tua dari media yang dituju';

  @override
  String get interfaceStyle => 'Gaya Antarmuka';

  @override
  String get interfaceStyleSubtitle =>
      'Otomatis menyesuaikan dengan perangkat Anda. Pilih Apple atau Material untuk memaksa tampilan tertentu.';

  @override
  String get interfaceStyleAutomatic => 'Otomatis';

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
  String get glassQuality => 'Kualitas Efek Kaca';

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
      'Otomatis memilih efek kaca terbaik untuk perangkat ini. Penuh memaksa blur asli; Ringan menggunakan efek kaca sederhana yang menghemat daya GPU.';

  @override
  String get glassQualityAuto => 'Otomatis';

  @override
  String get glassQualityFull => 'Penuh';

  @override
  String get glassQualityReduced => 'Ringan';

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
      'Beralih antara Moonfin dan Neon Pulse tanpa memulai ulang aplikasi';

  @override
  String get customThemeTitle => 'Tema Kustom';

  @override
  String get customThemeSubtitle =>
      'Tema kustom mengubah elemen visual di seluruh Moon TV. Pilih salah satu opsi berikut yang sesuai dengan gaya Anda.';

  @override
  String get keyboardPreferSystemIme => 'Utamakan keyboard sistem';

  @override
  String get keyboardPreferSystemImeDescription =>
      'Gunakan metode input perangkat Anda secara default untuk entri teks';

  @override
  String get controller => 'Controller';

  @override
  String get gamepadNavigation => 'Gamepad navigation';

  @override
  String get gamepadNavigationDescription =>
      'Let a connected game controller move focus and select items';

  @override
  String get themeMoonfin => 'Klasik';

  @override
  String get themeMoonfinSubtitle => 'Tampilan bawaan asli yang bersih.';

  @override
  String get themeNeonPulse => 'Neon Pulse';

  @override
  String get themeNeonPulseSubtitle =>
      'Gaya synthwave dengan cahaya magenta, teks sian, dan kontras chrome yang lebih kuat';

  @override
  String get themeGlass => 'Glass';

  @override
  String get themeGlassSubtitle =>
      'Gaya liquid-glass dengan latar gradien mengalun, permukaan frosted, dan aksen biru Apple';

  @override
  String get theme8BitHero => '8-bit Hero';

  @override
  String get theme8BitHeroSubtitle =>
      'Gaya pixel-art retro dengan palet tebal, bingkai kotak, bayangan tajam, dan font piksel';

  @override
  String get embyConnectSignInSubtitle => 'Masuk dengan akun Emby Connect Anda';

  @override
  String get emailOrUsername => 'Email atau Nama Pengguna';

  @override
  String get selectAServer => 'Pilih Server';

  @override
  String get tryAgain => 'Coba Lagi';

  @override
  String get noLinkedServers =>
      'Tidak ada server yang terhubung ke akun Emby Connect ini';

  @override
  String get invalidEmbyConnectCredentials =>
      'Kredensial Emby Connect tidak valid';

  @override
  String get invalidEmbyConnectLogin =>
      'Nama pengguna atau kata sandi Emby Connect tidak valid';

  @override
  String get embyConnectExchangeNotSupported =>
      'Server tidak mendukung pertukaran Emby Connect';

  @override
  String get embyConnectNetworkError =>
      'Terjadi kesalahan jaringan saat menghubungi Emby Connect atau server yang dipilih';

  @override
  String get loadingLinkedServers => 'Memuat server yang terhubung...';

  @override
  String get connectingToServerEllipsis => 'Menghubungkan ke server...';

  @override
  String get noReachableAddress => 'Tidak ada alamat yang dapat dijangkau';

  @override
  String get invalidServerExchangeResponse =>
      'Respons tidak valid dari endpoint pertukaran server';

  @override
  String unableToConnectTo(String target) {
    return 'Tidak dapat terhubung ke $target';
  }

  @override
  String get exitApp => 'Keluar dari Moon TV?';

  @override
  String get exitAppConfirmation => 'Apakah Anda yakin ingin keluar?';

  @override
  String get exitAppAppleTvTitle => 'Leaving Moon TV';

  @override
  String get exitAppAppleTvMessage =>
      'Press and hold the Back button on your remote to go to the Apple TV Home Screen.';

  @override
  String get exit => 'Keluar';

  @override
  String get gameMenu => 'Menu';

  @override
  String get gamePaused => 'Dijeda';

  @override
  String get gameSaveState => 'Simpan state';

  @override
  String get games => 'Game';

  @override
  String get gameLoadState => 'Muat state';

  @override
  String get gameFastForward => 'Percepat';

  @override
  String get gameEmulatorSettings => 'Pengaturan emulator';

  @override
  String get gameNoCoreOptions =>
      'Core ini tidak memiliki opsi yang dapat diatur.';

  @override
  String get gameHoldToOpenMenu => 'Tahan untuk membuka menu';

  @override
  String get gamePlaybackUnsupported =>
      'Bermain game belum didukung di perangkat ini.';

  @override
  String get gameSystemNotSupported =>
      'Moon TV does not play games for this system.';

  @override
  String get noHomeRowsLoaded => 'Tidak ada baris beranda yang dapat dimuat';

  @override
  String get noHomeRowsHint =>
      'Coba segarkan atau kurangi bagian beranda yang aktif.';

  @override
  String get retryHomeRows => 'Coba Lagi Muat Baris Beranda';

  @override
  String get guide => 'Panduan';

  @override
  String get recordings => 'Rekaman';

  @override
  String get recordingManager => 'Recording Manager';

  @override
  String get schedule => 'Jadwal';

  @override
  String get noItemsFound => 'Tidak ada item yang ditemukan';

  @override
  String get home => 'Beranda';

  @override
  String get browseAll => 'Lihat Semua';

  @override
  String get genres => 'Genre';

  @override
  String get collectionPlaceholder => 'Item koleksi akan muncul di sini';

  @override
  String get browseByLetter => 'Telusuri berdasarkan Huruf';

  @override
  String get alphabeticalBrowsePlaceholder =>
      'Daftar alfabetis akan muncul di sini';

  @override
  String get suggestions => 'Saran';

  @override
  String get suggestionsPlaceholder =>
      'Item yang disarankan akan muncul di sini';

  @override
  String get failedToLoadLibraries => 'Gagal memuat pustaka';

  @override
  String get noLibrariesFound => 'Tidak ada pustaka yang ditemukan';

  @override
  String get library => 'Pustaka';

  @override
  String get displaySettings => 'Pengaturan Tampilan';

  @override
  String get allGenres => 'Semua Genre';

  @override
  String get noGenresFound => 'Tidak ada genre yang ditemukan';

  @override
  String failedToLoadFolderError(String error) {
    return 'Gagal memuat folder: $error';
  }

  @override
  String get thisFolderIsEmpty => 'Folder ini kosong';

  @override
  String itemCountLabel(int count) {
    return '$count item';
  }

  @override
  String get failedToLoadFavorites => 'Gagal memuat favorit';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get noFavoritesYet => 'Belum ada favorit';

  @override
  String get favorites => 'Favorit';

  @override
  String totalCountItems(int count) {
    return '$count Item';
  }

  @override
  String get continuing => 'Sedang Berlangsung';

  @override
  String get ended => 'Berakhir';

  @override
  String get sortAndFilter => 'Urutkan & Filter';

  @override
  String get sortBy => 'Urutkan Berdasarkan';

  @override
  String get display => 'Tampilan';

  @override
  String get small => 'Kecil';

  @override
  String get medium => 'Sedang';

  @override
  String get large => 'Besar';

  @override
  String get scrollDirection => 'Scroll Direction';

  @override
  String get scrollDirectionVertical => 'Vertical';

  @override
  String get scrollDirectionHorizontal => 'Horizontal';

  @override
  String libraryGenresTitle(String name) {
    return '$name — Genre';
  }

  @override
  String get views => 'Tampilan';

  @override
  String get albums => 'Album';

  @override
  String get albumArtists => 'Artis Album';

  @override
  String get artists => 'Artis';

  @override
  String get bookmarks => 'Penanda';

  @override
  String get noSavedBookmarks =>
      'Belum ada penanda yang disimpan untuk judul ini.';

  @override
  String get openBook => 'Buka Buku';

  @override
  String get chapter => 'Bab';

  @override
  String get page => 'Halaman';

  @override
  String get bookmark => 'Penanda';

  @override
  String get justNow => 'Baru saja';

  @override
  String minutesAgo(int count) {
    return '${count}m lalu';
  }

  @override
  String hoursAgo(int count) {
    return '${count}j lalu';
  }

  @override
  String daysAgo(int count) {
    return '${count}h lalu';
  }

  @override
  String get discoverySubjects => 'Subjek Discovery';

  @override
  String get pickDiscoverySubjects =>
      'Pilih feed subjek yang ingin ditampilkan di Discover.';

  @override
  String get apply => 'Terapkan';

  @override
  String get openLink => 'Buka Tautan';

  @override
  String get scanWithYourPhone => 'Pindai dengan ponsel Anda';

  @override
  String get audiobookGenres => 'Genre Audiobook';

  @override
  String get pickAudiobookGenres =>
      'Pilih genre yang ingin ditampilkan di Discover Audiobook.';

  @override
  String get discoverAudiobooks => 'Temukan Audiobook';

  @override
  String get librivoxDescription =>
      'Judul domain publik populer dari LibriVox.';

  @override
  String titlesCount(int count) {
    return '$count judul';
  }

  @override
  String get scrollLeft => 'Gulir ke kiri';

  @override
  String get scrollRight => 'Gulir ke kanan';

  @override
  String get scrollToTop => 'Scroll to top';

  @override
  String get couldNotLoadGenre => 'Genre ini tidak dapat dimuat saat ini.';

  @override
  String get continueReading => 'Lanjut Membaca';

  @override
  String get savedHighlights => 'Sorotan Tersimpan';

  @override
  String get continueListening => 'Lanjut Mendengarkan';

  @override
  String get listen => 'Dengarkan';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get failedToLoadLibrary => 'Gagal memuat pustaka';

  @override
  String get popularNow => 'Sedang Populer';

  @override
  String get savedForLater => 'Disimpan untuk Nanti';

  @override
  String get topListens => 'Paling Banyak Didengarkan';

  @override
  String get unreadDiscoveries => 'Temuan Belum Dibaca';

  @override
  String get pickUpAgain => 'Lanjutkan Lagi';

  @override
  String get bookHighlightsDescription =>
      'Buku Anda dengan sorotan, favorit, atau progres membaca.';

  @override
  String get handPickedFromLibrary => 'Dipilih khusus dari pustaka Anda.';

  @override
  String get handPickedFromListeningQueue =>
      'Dipilih khusus dari antrean dengar Anda.';

  @override
  String get booksWithHighlights =>
      'Buku dengan sorotan, favorit, atau progres membaca.';

  @override
  String get jumpBackNarration =>
      'Kembali ke narasi tanpa harus mencari posisi Anda.';

  @override
  String get unreadBooksReady =>
      'Buku yang belum dibaca dan siap untuk jam tenang berikutnya.';

  @override
  String get quickAccessFavorites =>
      'Akses cepat ke buku yang terus Anda kunjungi kembali.';

  @override
  String get searchAudiobooks => 'Cari audiobook';

  @override
  String get searchYourLibrary => 'Cari di pustaka Anda';

  @override
  String get pickUpStory =>
      'Lanjutkan cerita dari tempat terakhir Anda berhenti';

  @override
  String get savedPlacesChapters =>
      'Tempat tersimpan dan bab yang belum selesai';

  @override
  String authorsCount(int count) {
    return '$count penulis';
  }

  @override
  String genresCount(int count) {
    return '$count genre';
  }

  @override
  String percentCompleted(int percent) {
    return '$percent% selesai';
  }

  @override
  String get readyWhenYouAre => 'Siap saat Anda siap';

  @override
  String get details => 'Detail';

  @override
  String get listeningRoom => 'Ruang Dengarkan';

  @override
  String get bookmarksAndProgress => 'Penanda & Progres';

  @override
  String titlesArrangedForBrowsing(int count) {
    return '$count judul disusun untuk penelusuran yang mengutamakan membaca.';
  }

  @override
  String get titles => 'Judul';

  @override
  String get allTitles => 'Semua Judul';

  @override
  String get authors => 'Penulis';

  @override
  String get browseByAuthor => 'Telusuri berdasarkan Penulis';

  @override
  String get browseByGenre => 'Telusuri berdasarkan Genre';

  @override
  String get discover => 'Jelajahi';

  @override
  String get trendingTitlesOpenLibrary =>
      'Judul yang sedang tren berdasarkan subjek dari Open Library.';

  @override
  String get noBookmarkedItems => 'Belum ada item yang ditandai';

  @override
  String get nothingMatchesSection =>
      'Belum ada yang cocok dengan bagian ini. Coba tab lain atau kembali setelah sinkronisasi pustaka selesai.';

  @override
  String noLabelFound(String label) {
    return 'Tidak ada $label yang ditemukan';
  }

  @override
  String get folder => 'Folder';

  @override
  String get filters => 'Filter';

  @override
  String get readingStatus => 'Status Baca';

  @override
  String get playedStatus => 'Status Putar';

  @override
  String get readStatus => 'Sudah Dibaca';

  @override
  String get watched => 'Sudah Ditonton';

  @override
  String get unwatched => 'Belum Ditonton';

  @override
  String get seriesStatus => 'Status Seri';

  @override
  String get allLibraries => 'Semua Pustaka';

  @override
  String get books => 'Buku';

  @override
  String get latestBooks => 'Buku Terbaru';

  @override
  String get latestAudiobooks => 'Audiobook Terbaru';

  @override
  String bookSeriesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buku',
      one: '1 buku',
    );
    return '$_temp0';
  }

  @override
  String get bookFormatBook => 'Buku';

  @override
  String get bookFormatAudiobook => 'Audiobook';

  @override
  String bookPercentRead(int percent) {
    return '$percent% dibaca';
  }

  @override
  String bookTimeLeft(String time) {
    return 'tersisa $time';
  }

  @override
  String get bookHeroRead => 'Baca';

  @override
  String get bookHeroListen => 'Dengarkan';

  @override
  String get author => 'Penulis';

  @override
  String get unknownAuthor => 'Penulis Tidak Diketahui';

  @override
  String get uncategorized => 'Tanpa Kategori';

  @override
  String get overview => 'Ikhtisar';

  @override
  String get noLibrivoxDescription =>
      'Belum ada deskripsi yang disediakan oleh LibriVox untuk judul ini.';

  @override
  String get readers => 'Pembaca';

  @override
  String get openLinks => 'Buka Tautan';

  @override
  String get librivoxPage => 'Halaman LibriVox';

  @override
  String get internetArchive => 'Internet Archive';

  @override
  String get rssFeed => 'Feed RSS';

  @override
  String get downloadZip => 'Unduh Zip';

  @override
  String sectionCountLabel(int count) {
    return '$count bagian';
  }

  @override
  String get noOpenLibraryOverview =>
      'Belum ada ikhtisar yang tersedia dari Open Library untuk judul ini.';

  @override
  String get subjects => 'Subjek';

  @override
  String get all => 'Semua';

  @override
  String booksCount(int count) {
    return '$count buku';
  }

  @override
  String get couldNotLoadSubject => 'Subjek ini tidak dapat dimuat saat ini.';

  @override
  String get audiobookDetails => 'Detail Audiobook';

  @override
  String authorsCountTitle(int count) {
    return '$count Penulis';
  }

  @override
  String audiobookCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count audiobook',
      one: '1 audiobook',
    );
    return '$_temp0';
  }

  @override
  String get trackList => 'Daftar Trek';

  @override
  String get itemListPlaceholder => 'Daftar item akan muncul di sini';

  @override
  String get itemDetailCouldNotLoad =>
      'This page couldn\'t be loaded from the server. Try again in a moment.';

  @override
  String get delete => 'Hapus';

  @override
  String get save => 'Simpan';

  @override
  String get moreLikeThis => 'Lainnya Seperti Ini';

  @override
  String get castAndCrew => 'Pemeran & Kru';

  @override
  String get collection => 'Koleksi';

  @override
  String get episodes => 'Episode';

  @override
  String get seasons => 'Musim';

  @override
  String get chapters => 'Bab';

  @override
  String get features => 'Fitur';

  @override
  String get movies => 'Film';

  @override
  String get musicVideos => 'Video Musik';

  @override
  String get series => 'Serial';

  @override
  String get other => 'Lainnya';

  @override
  String get discography => 'Diskografi';

  @override
  String get similarArtists => 'Artis Serupa';

  @override
  String get tableOfContents => 'Daftar Isi';

  @override
  String get tracklist => 'Daftar Trek';

  @override
  String discNumber(int number) {
    return 'Disk $number';
  }

  @override
  String get biography => 'Biografi';

  @override
  String get authorDetails => 'Detail Penulis';

  @override
  String get noOverviewAvailable =>
      'Belum ada ikhtisar yang tersedia untuk judul ini.';

  @override
  String get noBiographyAvailable =>
      'Belum ada biografi yang tersedia untuk penulis ini.';

  @override
  String get noBooksFound => 'Tidak ada buku yang ditemukan untuk penulis ini.';

  @override
  String get unableToLoadAuthorDetails =>
      'Detail penulis tidak dapat dimuat saat ini.';

  @override
  String firstPublished(int year) {
    return 'Pertama kali diterbitkan $year';
  }

  @override
  String published(int year) {
    return 'Diterbitkan $year';
  }

  @override
  String get publicationDateUnknown => 'Tanggal terbit tidak diketahui';

  @override
  String seasonCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Musim',
      one: '1 Musim',
    );
    return '$_temp0';
  }

  @override
  String endsAt(String time) {
    return 'Berakhir pada $time';
  }

  @override
  String firstAired(String date) {
    return 'First aired $date';
  }

  @override
  String get items => 'Item';

  @override
  String get extras => 'Ekstra';

  @override
  String get behindTheScenes => 'Di Balik Layar';

  @override
  String get deletedScenes => 'Adegan yang Dihapus';

  @override
  String get featurettes => 'Featurette';

  @override
  String get interviews => 'Wawancara';

  @override
  String get scenes => 'Adegan';

  @override
  String get shorts => 'Film Pendek';

  @override
  String timeRemaining(String time) {
    return 'tersisa $time';
  }

  @override
  String endsIn(String time) {
    return 'Berakhir dalam $time';
  }

  @override
  String get view => 'Lihat';

  @override
  String get resumeReading => 'Lanjutkan Membaca';

  @override
  String get read => 'Baca';

  @override
  String resumeFrom(String position) {
    return 'Lanjutkan dari $position';
  }

  @override
  String get startOver => 'Mulai Ulang';

  @override
  String get restart => 'Mulai Lagi';

  @override
  String get readOffline => 'Baca Offline';

  @override
  String get playOffline => 'Putar Offline';

  @override
  String get audio => 'Audio';

  @override
  String get subtitles => 'Subtitle';

  @override
  String get version => 'Versi';

  @override
  String get cast => 'Transmisikan';

  @override
  String get castMembers => 'Cast';

  @override
  String get trailer => 'Trailer';

  @override
  String get finished => 'Selesai';

  @override
  String get unread => 'Belum Dibaca';

  @override
  String get favorited => 'Difavoritkan';

  @override
  String get favorite => 'Favorit';

  @override
  String get playlist => 'Playlist';

  @override
  String get downloaded => 'Terunduh';

  @override
  String get finalizingDownload => 'Finalizing…';

  @override
  String get queuedDownload => 'Queued';

  @override
  String get downloadAll => 'Unduh Semua';

  @override
  String get download => 'Unduh';

  @override
  String get deleteDownloaded => 'Hapus Hasil Unduhan';

  @override
  String get goToSeries => 'Buka ke Seri';

  @override
  String get editMetadata => 'Edit Metadata';

  @override
  String get less => 'Lebih Sedikit';

  @override
  String get more => 'Lebih Banyak';

  @override
  String get deleteItem => 'Hapus Item';

  @override
  String get deletePlaylist => 'Hapus Playlist';

  @override
  String get deletePlaylistMessage => 'Hapus playlist ini dari server?';

  @override
  String get deleteItemMessage => 'Hapus item ini dari server?';

  @override
  String get failedToDeletePlaylist => 'Gagal menghapus playlist';

  @override
  String get failedToDeleteItem => 'Gagal menghapus item';

  @override
  String failedToDeleteItemWithError(String error) {
    return 'Deletion operation failed with the following error: $error';
  }

  @override
  String get renamePlaylist => 'Ubah Nama Playlist';

  @override
  String get playlistName => 'Nama playlist';

  @override
  String get deleteDownloadedAlbum => 'Hapus Album yang Diunduh';

  @override
  String deleteDownloadedTracksMessage(String title) {
    return 'Hapus trek yang diunduh untuk \"$title\"?';
  }

  @override
  String get downloadedTracksDeleted => 'Trek yang diunduh telah dihapus';

  @override
  String get downloadedTracksDeleteFailed =>
      'Beberapa trek yang diunduh tidak dapat dihapus';

  @override
  String get noTracksLoaded => 'Tidak ada trek yang dimuat';

  @override
  String noItemsLoaded(String itemLabel) {
    return 'Tidak ada $itemLabel yang dimuat';
  }

  @override
  String downloadingTitle(String title, int count) {
    return 'Mengunduh $title ($count item)...';
  }

  @override
  String deleteConfirmMessage(String name) {
    return 'Apakah Anda yakin ingin menghapus \"$name\" dari server? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get itemDeleted => 'Item dihapus';

  @override
  String get noPlayableTrailerFound =>
      'Trailer yang dapat diputar tidak ditemukan.';

  @override
  String unsupportedBookFormat(String extension) {
    return 'Format buku tidak didukung: .$extension';
  }

  @override
  String get audioTrack => 'Trek Audio';

  @override
  String get subtitleTrack => 'Trek Subtitle';

  @override
  String get none => 'Tidak ada';

  @override
  String get downloadSubtitlesLabel => 'Unduh subtitle...';

  @override
  String get searchOpenSubtitlesPlugin =>
      'Cari menggunakan plugin OpenSubtitles';

  @override
  String get downloadSubtitles => 'Unduh Subtitle';

  @override
  String get searchingSubtitles => 'Searching for subtitles…';

  @override
  String get downloadingSubtitle => 'Downloading subtitle…';

  @override
  String get selectedSubtitleInvalid => 'Subtitle yang dipilih tidak valid.';

  @override
  String subtitleDownloadedSelected(String name) {
    return 'Subtitle berhasil diunduh dan dipilih: $name';
  }

  @override
  String get subtitleDownloadedPending =>
      'Subtitle berhasil diunduh. Mungkin perlu beberapa saat sampai muncul saat Jellyfin menyegarkan item ini.';

  @override
  String noRemoteSubtitlesFound(String language) {
    return 'Tidak ada subtitle jarak jauh yang ditemukan untuk $language.';
  }

  @override
  String get selectVersion => 'Pilih Versi';

  @override
  String versionNumber(int number) {
    return 'Versi $number';
  }

  @override
  String get downloadAllQuality => 'Unduh Semua — Kualitas';

  @override
  String get downloadQuality => 'Kualitas Unduhan';

  @override
  String get originalFileNoReencoding => 'File asli, tanpa re-encoding';

  @override
  String get originalFilesNoReencoding => 'File asli, tanpa re-encoding';

  @override
  String get noEpisodesLoaded => 'Tidak ada episode yang dimuat';

  @override
  String downloadingItem(String name, String quality) {
    return 'Mengunduh $name ($quality)...';
  }

  @override
  String get deleteDownloadedFiles => 'Hapus File yang Diunduh';

  @override
  String deleteLocalFilesMessage(String typeLabel) {
    return 'Hapus file lokal untuk $typeLabel?\n\nIni akan mengosongkan ruang penyimpanan. Anda dapat mengunduhnya lagi nanti.';
  }

  @override
  String get downloadedFilesDeleted => 'File yang diunduh telah dihapus';

  @override
  String get failedToDeleteFiles => 'Gagal menghapus file';

  @override
  String get deleteFiles => 'Hapus File';

  @override
  String get director => 'SUTRADARA';

  @override
  String get starring => 'STARRING';

  @override
  String get directors => 'PARA SUTRADARA';

  @override
  String get writer => 'PENULIS';

  @override
  String get writers => 'PENULIS';

  @override
  String get studio => 'STUDIO';

  @override
  String studioMoreCount(int count) {
    return '+$count lagi';
  }

  @override
  String totalEpisodes(int count) {
    return '$count Episode';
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
    return 'Bab $number';
  }

  @override
  String trackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trek',
      one: '1 trek',
    );
    return '$_temp0';
  }

  @override
  String chapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bab',
      one: '1 bab',
    );
    return '$_temp0';
  }

  @override
  String born(String date) {
    return 'Lahir $date';
  }

  @override
  String died(String date) {
    return 'Meninggal $date';
  }

  @override
  String age(int age) {
    return 'Usia $age';
  }

  @override
  String get showLess => 'Tampilkan Lebih Sedikit';

  @override
  String get readMore => 'Baca Selengkapnya';

  @override
  String get shuffle => 'Acak';

  @override
  String get shuffleAll => 'Shuffle All';

  @override
  String get shuffleAllMusic => 'Acak semua musik';

  @override
  String get carSignInPrompt => 'Masuk ke Moon TV di ponsel Anda';

  @override
  String get carServerUnreachable => 'Tidak dapat menjangkau server Anda';

  @override
  String downloadsCount(int count) {
    return '$count unduhan';
  }

  @override
  String get perfectMatch => 'Cocok sempurna';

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
    return 'Tindakan $action subtitle jarak jauh memerlukan izin pengelolaan subtitle Jellyfin untuk pengguna ini.';
  }

  @override
  String remoteSubtitleNotFoundError(String action) {
    return 'Tidak dapat $action subtitle: judul ini tidak ditemukan.';
  }

  @override
  String remoteSubtitleDetailError(String action, String detail) {
    return 'Tindakan $action subtitle jarak jauh gagal: $detail';
  }

  @override
  String remoteSubtitleHttpError(String action, int status) {
    return 'Tidak dapat $action subtitle saat ini. Coba lagi sebentar lagi.';
  }

  @override
  String remoteSubtitleGenericError(String action) {
    return 'Gagal melakukan $action subtitle jarak jauh.';
  }

  @override
  String deleteSeriesFiles(String name) {
    return 'semua episode yang diunduh untuk \"$name\"';
  }

  @override
  String get deleteSeasonFiles => 'semua episode yang diunduh di musim ini';

  @override
  String get stillWatching => 'Masih Menonton?';

  @override
  String get unableToLoadTrailerStream => 'Tidak dapat memuat stream trailer.';

  @override
  String get trailerTimedOut => 'Waktu tunggu habis saat memuat trailer.';

  @override
  String get playbackFailedForTrailer => 'Pemutaran trailer ini gagal.';

  @override
  String photoCountOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get castingUnavailableOffline =>
      'Casting tidak tersedia selama pemutaran offline.';

  @override
  String castActionFailed(String label, String error) {
    return 'Tindakan $label gagal: $error';
  }

  @override
  String failedToSetCastVolume(String error) {
    return 'Gagal mengatur volume cast: $error';
  }

  @override
  String castControlsTitle(String label) {
    return 'Kontrol $label';
  }

  @override
  String get deviceVolume => 'Volume Perangkat';

  @override
  String get unavailable => 'Tidak Tersedia';

  @override
  String get syncPosition => 'Sinkronkan Posisi';

  @override
  String stopCast(String label) {
    return 'Hentikan $label';
  }

  @override
  String get queueIsEmpty => 'Antrean kosong';

  @override
  String trackNumber(int number) {
    return 'Trek $number';
  }

  @override
  String get remotePlayback => 'Pemutaran Jarak Jauh';

  @override
  String get castingToGoogleCast => 'Casting ke Google Cast';

  @override
  String get castingViaAirPlay => 'Casting melalui AirPlay';

  @override
  String get castingViaDlna => 'Casting melalui DLNA';

  @override
  String secondsCount(int seconds) {
    return '$seconds detik';
  }

  @override
  String get longPressToUnlock => 'Tekan lama untuk membuka kunci';

  @override
  String get off => 'Nonaktif';

  @override
  String streamTypeFallback(String streamType, int number) {
    return '$streamType $number';
  }

  @override
  String get auto => 'Otomatis';

  @override
  String bitrateValueMbps(int mbps) {
    return '$mbps Mbps';
  }

  @override
  String get bitrateOverride => 'Penggantian Bitrate';

  @override
  String get audioDelay => 'Penundaan Audio';

  @override
  String delayMinusMs(int value) {
    return '-${value}ms';
  }

  @override
  String delayPlusMs(int value) {
    return '+${value}ms';
  }

  @override
  String get subtitleDelay => 'Penundaan Subtitle';

  @override
  String get reset => 'Atur Ulang';

  @override
  String get playbackInformation => 'Informasi Pemutaran';

  @override
  String get showMpvStats => 'Show mpv Statistics (Shift+I)';

  @override
  String get hideMpvStats => 'Hide mpv Statistics (Shift+I)';

  @override
  String get playback => 'Pemutaran';

  @override
  String get playMethod => 'Metode Putar';

  @override
  String get directPlay => 'Direct Play';

  @override
  String get transcoding => 'Transcoding';

  @override
  String get transcodeReasons => 'Alasan Transcode';

  @override
  String get player => 'Pemutar';

  @override
  String get container => 'Kontainer';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get video => 'Video';

  @override
  String get resolution => 'Resolusi';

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
  String get track => 'Trek';

  @override
  String get channels => 'Kanal';

  @override
  String get audioBitrate => 'Bitrate Audio';

  @override
  String get sampleRate => 'Sample Rate';

  @override
  String get format => 'Format';

  @override
  String get type => 'Tipe';

  @override
  String get external => 'Eksternal';

  @override
  String get embedded => 'Tersemat';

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
    return 'Kesalahan sesi $protocol';
  }

  @override
  String failedToLoadBookDetails(String error) {
    return 'Gagal memuat detail buku: $error';
  }

  @override
  String get epubUnavailableOnPlatform =>
      'Rendering EPUB di dalam aplikasi belum tersedia di platform ini.';

  @override
  String formatCannotRenderInApp(String extension) {
    return 'Format ini (.$extension) belum dapat dirender di dalam aplikasi.';
  }

  @override
  String get embeddedRenderingUnavailable =>
      'Rendering dokumen tersemat tidak tersedia di platform ini.';

  @override
  String get couldNotOpenExternalViewer =>
      'Tidak dapat membuka penampil eksternal.';

  @override
  String failedToOpenInAppReader(String error) {
    return 'Gagal membuka pembaca di dalam aplikasi: $error';
  }

  @override
  String bookmarkAlreadySaved(String label) {
    return 'Penanda sudah disimpan di $label.';
  }

  @override
  String bookmarkAdded(String label) {
    return 'Penanda ditambahkan: $label';
  }

  @override
  String get noBookmarksYet =>
      'Belum ada penanda.\nKetuk ikon penanda saat membaca untuk menyimpan posisi Anda.';

  @override
  String get noTableOfContentsAvailable => 'Tidak ada daftar isi yang tersedia';

  @override
  String pageLabel(int number) {
    return 'Halaman $number';
  }

  @override
  String get position => 'Posisi';

  @override
  String get bookReader => 'Pembaca Buku';

  @override
  String formatExtension(String extension) {
    return 'Format: .$extension';
  }

  @override
  String percentRead(String percent) {
    return '$percent% telah dibaca';
  }

  @override
  String get updating => 'Memperbarui...';

  @override
  String get markUnread => 'Tandai Belum Dibaca';

  @override
  String get markAsRead => 'Tandai sebagai Sudah Dibaca';

  @override
  String get reloadReader => 'Muat Ulang Pembaca';

  @override
  String get noPagesFound => 'Tidak ada halaman yang ditemukan.';

  @override
  String get failedToDecodePageImage => 'Gagal mendekode gambar halaman.';

  @override
  String resetZoom(String zoom) {
    return 'Atur Ulang Zoom (${zoom}x)';
  }

  @override
  String get singlePage => 'Halaman Tunggal';

  @override
  String get twoPageSpread => 'Tampilan Dua Halaman';

  @override
  String get addBookmark => 'Tambah Penanda';

  @override
  String get bookmarksEllipsis => 'Penanda...';

  @override
  String get markedAsRead => 'Ditandai sebagai sudah dibaca';

  @override
  String get markedAsUnread => 'Ditandai sebagai belum dibaca';

  @override
  String failedToUpdateReadState(String error) {
    return 'Gagal memperbarui status baca: $error';
  }

  @override
  String get themeSystem => 'Tema: Sistem';

  @override
  String get themeLight => 'Tema: Terang';

  @override
  String get themeDark => 'Tema: Gelap';

  @override
  String get themeSepia => 'Tema: Sepia';

  @override
  String get invertColorsFixedLayout => 'Balikkan Warna (layout tetap)';

  @override
  String get invertColorsPdf => 'Balikkan Warna (PDF)';

  @override
  String get preparingInAppReader => 'Menyiapkan pembaca di dalam aplikasi...';

  @override
  String get pdfDataNotAvailable => 'Data PDF tidak tersedia.';

  @override
  String get readerFallbackModeActive => 'Mode fallback pembaca aktif';

  @override
  String platformCannotHostDocumentEngine(String extension) {
    return 'Platform ini tidak dapat menjalankan engine dokumen tersemat untuk file $extension.';
  }

  @override
  String get reloadReaderPlatformHint =>
      'Gunakan Muat Ulang Pembaca setelah beralih ke target platform yang didukung (Android, iOS, macOS).';

  @override
  String get openExternally => 'Buka Secara Eksternal';

  @override
  String get noEpubChaptersFound => 'Tidak ada bab EPUB yang ditemukan.';

  @override
  String get readerNotReady => 'Pembaca belum siap.';

  @override
  String get seriesRecordings => 'Rekaman Serial';

  @override
  String get now => 'Sekarang';

  @override
  String get sports => 'Olahraga';

  @override
  String get news => 'Berita';

  @override
  String get kids => 'Anak-anak';

  @override
  String get premiere => 'Perdana';

  @override
  String get guideTimeline => 'Linimasa Panduan';

  @override
  String failedToLoadGuide(String error) {
    return 'Gagal memuat panduan: $error';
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
  String get noChannelsFound => 'Tidak ada saluran yang ditemukan';

  @override
  String get noChannelsYet =>
      'No channels are here yet. Try again in a moment.';

  @override
  String get liveBadge => 'LANGSUNG';

  @override
  String guideNextProgram(String time, String title) {
    return 'Berikutnya: $time  $title';
  }

  @override
  String guideMinutesLeft(int minutes) {
    return 'tersisa ${minutes}m';
  }

  @override
  String guideHoursLeft(int hours) {
    return 'tersisa ${hours}j';
  }

  @override
  String guideHoursMinutesLeft(int hours, int minutes) {
    return 'tersisa ${hours}j ${minutes}m';
  }

  @override
  String get movie => 'Film';

  @override
  String get removedFromFavoriteChannels => 'Dihapus dari saluran favorit';

  @override
  String get addedToFavoriteChannels => 'Ditambahkan ke saluran favorit';

  @override
  String get failedToUpdateFavoriteChannel =>
      'Gagal memperbarui saluran favorit';

  @override
  String get unfavoriteChannel => 'Batalkan Favorit Saluran';

  @override
  String get favoriteChannel => 'Favoritkan Saluran';

  @override
  String get record => 'Rekam';

  @override
  String get cancelRecordingAction => 'Batalkan Rekaman';

  @override
  String get programSetToRecord => 'Program dijadwalkan untuk direkam';

  @override
  String get recordingCancelled => 'Rekaman dibatalkan';

  @override
  String get unableToCreateRecording => 'Tidak dapat membuat rekaman';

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
  String get watch => 'Tonton';

  @override
  String get close => 'Tutup';

  @override
  String failedToPlayChannel(String name) {
    return 'Gagal memutar $name';
  }

  @override
  String get failedToLoadRecordings => 'Gagal memuat rekaman';

  @override
  String get scheduledInNext24Hours => 'Dijadwalkan dalam 24 Jam ke Depan';

  @override
  String get recentRecordings => 'Rekaman Terbaru';

  @override
  String get tvSeries => 'Serial TV';

  @override
  String get failedToLoadSchedule => 'Gagal memuat jadwal';

  @override
  String get noScheduledRecordings => 'Tidak ada rekaman terjadwal';

  @override
  String get cancelRecording => 'Batalkan Rekaman?';

  @override
  String cancelScheduledRecordingOf(String name) {
    return 'Batalkan rekaman terjadwal untuk \"$name\"?';
  }

  @override
  String get no => 'Tidak';

  @override
  String get yesCancel => 'Ya, Batalkan';

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get failedToCancelRecording => 'Gagal membatalkan rekaman';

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
  String get failedToLoadSeriesRecordings => 'Gagal memuat rekaman serial';

  @override
  String get noSeriesRecordings => 'Tidak ada rekaman serial';

  @override
  String get cancelSeriesRecording => 'Batalkan Rekaman Serial';

  @override
  String get cancelSeriesRecordingQuestion => 'Batalkan Rekaman Serial?';

  @override
  String stopRecordingName(String name) {
    return 'Hentikan rekaman \"$name\"?';
  }

  @override
  String get failedToCancelSeriesRecording =>
      'Gagal membatalkan rekaman serial';

  @override
  String get searchThisLibrary => 'Cari di pustaka ini...';

  @override
  String get searchEllipsis => 'Cari...';

  @override
  String noResultsForQuery(String query) {
    return 'Tidak ada hasil untuk \"$query\"';
  }

  @override
  String searchFailedError(String error) {
    return 'Pencarian gagal: $error';
  }

  @override
  String get searchDidNotWork =>
      'Search didn\'t work just now. Try again in a moment.';

  @override
  String get seerrAccountType => 'Tipe Akun Jelajahi';

  @override
  String get jellyfinAccount => 'Akun server';

  @override
  String get localAccount => 'Lokal';

  @override
  String get savedMedia => 'Media Tersimpan';

  @override
  String get tvShows => 'Acara TV';

  @override
  String get music => 'Musik';

  @override
  String get musicAlbums => 'Album Musik';

  @override
  String get noMediaInFilter => 'Tidak ada media dalam filter ini';

  @override
  String get noDownloadedMediaYet => 'Belum ada media yang diunduh';

  @override
  String get browseLibrary => 'Telusuri Pustaka';

  @override
  String get deleteDownload => 'Hapus Unduhan';

  @override
  String removeItemAndFiles(String name) {
    return 'Hapus \"$name\" beserta file-filenya?';
  }

  @override
  String tracksCount(int count) {
    return '$count trek';
  }

  @override
  String get album => 'Album';

  @override
  String get playAlbum => 'Putar Album';

  @override
  String failedToLoadAlbum(String error) {
    return 'Gagal memuat album: $error';
  }

  @override
  String noDownloadedTracksForAlbum(String name) {
    return 'Tidak ada trek yang diunduh untuk $name.';
  }

  @override
  String get season => 'Musim';

  @override
  String get errorLoadingEpisodes => 'Kesalahan saat memuat episode';

  @override
  String get noDownloadedEpisodes => 'Tidak ada episode yang diunduh';

  @override
  String get deleteEpisode => 'Hapus Episode';

  @override
  String removeName(String name) {
    return 'Hapus \"$name\"?';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes menit';
  }

  @override
  String seasonEpisodeLabel(int season, int episode) {
    return 'M$season E$episode';
  }

  @override
  String episodeNumber(int number) {
    return 'Episode $number';
  }

  @override
  String get seriesNotFound => 'Serial tidak ditemukan';

  @override
  String get errorLoadingSeries => 'Kesalahan saat memuat serial';

  @override
  String get downloadedEpisodes => 'Episode yang Diunduh';

  @override
  String seasonNumber(int number) {
    return 'Musim $number';
  }

  @override
  String seasonChip(int number) {
    return 'M$number';
  }

  @override
  String get specials => 'Spesial';

  @override
  String get deleteSeason => 'Hapus Musim';

  @override
  String deleteAllEpisodesInSeason(String season) {
    return 'Hapus semua episode yang diunduh di $season?';
  }

  @override
  String episodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episode',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String get storageManagement => 'Manajemen Penyimpanan';

  @override
  String get storageBreakdown => 'Rincian Penyimpanan';

  @override
  String get downloadedItems => 'Item yang Diunduh';

  @override
  String get deleteAllDownloads => 'Hapus Semua Unduhan';

  @override
  String get deleteAllDownloadsWarning =>
      'Ini akan menghapus semua file media yang diunduh dan tidak dapat dibatalkan.';

  @override
  String get deleteAll => 'Hapus Semua';

  @override
  String get deleteSelected => 'Hapus yang Dipilih';

  @override
  String deleteSelectedCount(int count) {
    return 'Hapus $count item yang diunduh?';
  }

  @override
  String get musicAndAudiobooks => 'Musik & Audiobook';

  @override
  String get images => 'Gambar';

  @override
  String get database => 'Basis Data';

  @override
  String ofStorageLimit(String limit) {
    return 'dari batas $limit';
  }

  @override
  String get settings => 'Pengaturan';

  @override
  String get settingsSearchHint => 'Search settings';

  @override
  String get authentication => 'Autentikasi';

  @override
  String get autoLoginServerManagement => 'Login otomatis, manajemen server';

  @override
  String get pinCode => 'Kode PIN';

  @override
  String get setUpPinCodeProtection => 'Atur perlindungan kode PIN';

  @override
  String get parentalControls => 'Kontrol Orang Tua';

  @override
  String get contentRatingRestrictions => 'Pembatasan rating konten';

  @override
  String get bitRateResolutionBehavior => 'Bitrate, resolusi, perilaku';

  @override
  String get languageSizeAppearance => 'Bahasa, ukuran, tampilan';

  @override
  String get qualityStorage => 'Kualitas, penyimpanan';

  @override
  String get serverSyncAndPluginStatus =>
      'Sinkronisasi server dan status plugin';

  @override
  String get mediaRequestIntegration => 'Integrasi permintaan media';

  @override
  String get switchServer => 'Ganti Server';

  @override
  String get signOut => 'Keluar';

  @override
  String get versionLicenses => 'Versi, lisensi';

  @override
  String get account => 'Akun';

  @override
  String get signInAndSecurity => 'Masuk dan keamanan';

  @override
  String get administration => 'Administrasi';

  @override
  String get serverSettingsUsersLibraries =>
      'Pengaturan server, pengguna, pustaka';

  @override
  String get customization => 'Kustomisasi';

  @override
  String get themeAndLayout => 'Tema dan tata letak';

  @override
  String get videoAndSubtitles => 'Video dan subtitle';

  @override
  String get integrations => 'Integrasi';

  @override
  String get pluginAndRequests => 'Plugin dan permintaan';

  @override
  String get customizeAccountPlaybackInterface =>
      'Sesuaikan akun, pemutaran, dan perilaku antarmuka';

  @override
  String optionsCount(int count) {
    return '$count opsi';
  }

  @override
  String get themeAndAppearance => 'Tema & Tampilan';

  @override
  String get focusBorderColor => 'Warna Border Fokus';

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
  String get watchedIndicators => 'Indikator Tontonan';

  @override
  String get always => 'Selalu';

  @override
  String get mixedRowsOnly => 'Mixed rows only';

  @override
  String get hideUnwatched => 'Sembunyikan yang Belum Ditonton';

  @override
  String get episodesOnly => 'Hanya Episode';

  @override
  String get never => 'Tidak Pernah';

  @override
  String get focusExpansionAnimation => 'Animasi Ekspansi Fokus';

  @override
  String get desktopUiScale => 'Skala UI';

  @override
  String get scaleFocusedCards =>
      'Perbesar kartu dan ubin yang difokuskan atau diarahkan kursor';

  @override
  String get backgroundBackdrops => 'Backdrop Latar Belakang';

  @override
  String get showBackdropImages =>
      'Tampilkan gambar backdrop di belakang konten';

  @override
  String get seriesThumbnails => 'Tampilkan Thumbnail Serial';

  @override
  String get seriesThumbnailsDescription =>
      'Untuk serial TV, gunakan artwork serial utama alih-alih thumbnail episode.';

  @override
  String get homeRowInfoOverlay => 'Overlay Info Baris Beranda';

  @override
  String get showTitleMetadataOnHomeRows =>
      'Tampilkan judul dan metadata saat menelusuri baris beranda';

  @override
  String get clockDisplay => 'Tampilan Jam';

  @override
  String get inMenus => 'Di Menu';

  @override
  String get inVideo => 'Di Video';

  @override
  String get seasonalEffects => 'Efek Musiman';

  @override
  String get seasonalEffectsDescription => 'Efek visual dan dekorasi musiman';

  @override
  String get snow => 'Salju';

  @override
  String get fireworks => 'Kembang Api';

  @override
  String get confetti => 'Konfeti';

  @override
  String get fallingLeaves => 'Daun Berguguran';

  @override
  String get themeMusic => 'Musik Tema';

  @override
  String get playThemeMusicOnDetailPages =>
      'Putar musik tema di halaman detail';

  @override
  String get themeMusicVolume => 'Volume Musik Tema';

  @override
  String get themeMusicSettingsSubtitle =>
      'Halaman detail, baris beranda, dan volume';

  @override
  String percentValue(int value) {
    return '$value%';
  }

  @override
  String get themeMusicOnHomeRows => 'Musik Tema di Baris Beranda';

  @override
  String get playWhenBrowsingHomeScreen =>
      'Putar saat menelusuri layar beranda';

  @override
  String get loopThemeMusic => 'Ulangi Musik Tema';

  @override
  String get loopThemeMusicSubtitle =>
      'Ulangi trek terus-menerus, bukan memutarnya sekali saja';

  @override
  String get detailsBackgroundBlur => 'Blur Latar Belakang Detail';

  @override
  String get detailsBackgroundOpacity => 'Details Background Opacity';

  @override
  String pixelValue(int value) {
    return '${value}px';
  }

  @override
  String get browsingBackgroundBlur => 'Blur Latar Belakang Penelusuran';

  @override
  String get maxStreamingBitrate => 'Bitrate Streaming Maksimum';

  @override
  String get maxResolution => 'Resolusi Maksimum';

  @override
  String get playerZoomMode => 'Mode Zoom Player';

  @override
  String get settingsScrollWheelAction => 'Roda gulir mouse';

  @override
  String get settingsScrollWheelActionDescription =>
      'Pilih fungsi guliran roda mouse di atas video selama pemutaran.';

  @override
  String get scrollWheelActionOff => 'Nonaktif';

  @override
  String get scrollWheelActionSeek => 'Seek (maju / mundur)';

  @override
  String get scrollWheelActionVolume => 'Volume';

  @override
  String get playerTooltipVolume => 'Volume';

  @override
  String get fit => 'Sesuai';

  @override
  String get autoCrop => 'Crop Otomatis';

  @override
  String get stretch => 'Rentangkan';

  @override
  String get refreshRateSwitching => 'Peralihan Refresh Rate';

  @override
  String get manual => 'Manual';

  @override
  String get autoDetect => 'Auto Detect';

  @override
  String get scaleOnTv => 'Skalakan di TV';

  @override
  String get scaleOnDevice => 'Skalakan di Perangkat';

  @override
  String get trickPlay => 'Trick Play';

  @override
  String get showPreviewThumbnailsWhenSeeking =>
      'Tampilkan thumbnail pratinjau saat seek';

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
  String get showDescriptionOnPause => 'Tampilkan Deskripsi saat Jeda';

  @override
  String get dimVideoShowOverview =>
      'Redupkan video dan tampilkan teks ikhtisar saat dijeda';

  @override
  String get osdLockButton => 'Tombol Kunci OSD';

  @override
  String get osdLockButtonDescription =>
      'Tampilkan tombol kunci yang memblokir input sentuh hingga ditekan lama';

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
  String get audioBehavior => 'Perilaku Audio';

  @override
  String get directStream => 'Direct Stream';

  @override
  String get downmixToStereo => 'Downmix ke Stereo';

  @override
  String get defaultAudioLanguage => 'Bahasa Audio Default';

  @override
  String get fallbackAudioLanguage => 'Bahasa Audio Cadangan';

  @override
  String get preferDefaultAudioTrack => 'Utamakan Trek Audio Bawaan';

  @override
  String get preferDefaultAudioTrackDescription =>
      'Utamakan trek audio asli daripada sulih suara terlokalisasi.';

  @override
  String get preferAudioDescription => 'Utamakan Trek Deskripsi Audio';

  @override
  String get preferAudioDescriptionDescription =>
      'Utamakan trek deskripsi audio daripada trek biasa.';

  @override
  String get transcodingAudio => 'Transcoding (Audio)';

  @override
  String get directStreamRemux => 'Direct Stream (Remux)';

  @override
  String get transcodingBitrateOrResolution =>
      'Transcoding (Bitrate atau Resolusi)';

  @override
  String get transcodingVideoAndAudio => 'Transcoding (Video & Audio)';

  @override
  String get transcodingVideo => 'Transcoding (Video)';

  @override
  String get autoServerDefault => 'Otomatis (Default Server)';

  @override
  String get english => 'Inggris';

  @override
  String get spanish => 'Spanyol';

  @override
  String get french => 'Prancis';

  @override
  String get german => 'Jerman';

  @override
  String get italian => 'Italia';

  @override
  String get portuguese => 'Portugis';

  @override
  String get japanese => 'Jepang';

  @override
  String get korean => 'Korea';

  @override
  String get chinese => 'Tionghoa';

  @override
  String get russian => 'Rusia';

  @override
  String get arabic => 'Arab';

  @override
  String get hindi => 'Hindi';

  @override
  String get dutch => 'Belanda';

  @override
  String get swedish => 'Swedia';

  @override
  String get norwegian => 'Norwegia';

  @override
  String get danish => 'Denmark';

  @override
  String get finnish => 'Finlandia';

  @override
  String get polish => 'Polandia';

  @override
  String get ac3Passthrough => 'Passthrough AC3';

  @override
  String get dtsPassthrough => 'Passthrough DTS';

  @override
  String get trueHdSupport => 'Dukungan TrueHD';

  @override
  String get enableDtsPassthrough =>
      'Bitstream audio DTS ke AVR saja; memerlukan dukungan receiver dan trek sumber DTS';

  @override
  String get settingsAudioFallbackCodec => 'Codec Fallback Audio';

  @override
  String get settingsAudioFallbackCodecDescription =>
      'Pilih format target untuk transcode audio multi-kanal saat stream sumber tidak dapat di-direct play atau di-passthrough.';

  @override
  String get settingsAudioFallbackCodecAuto => 'Deteksi Otomatis\n(Disarankan)';

  @override
  String get settingsAudioFallbackCodecAac => 'AAC\n(Bawaan)';

  @override
  String get settingsAudioFallbackCodecAc3 => 'AC3\n(Dolby Digital)';

  @override
  String get settingsAudioFallbackCodecEac3 => 'EAC3\n(Dolby Digital Plus)';

  @override
  String get settingsAudioFallbackCodecMp3 => 'MP3\n(Hanya Stereo)';

  @override
  String get settingsAudioFallbackCodecOpus => 'Opus\n(Efisien)';

  @override
  String get settingsAudioFallbackCodecFlac => 'FLAC\n(Lossless)';

  @override
  String get settingsMaxAudioChannels => 'Kanal Audio Maksimum';

  @override
  String get settingsMaxAudioChannelsDescription =>
      'Konfigurasikan jumlah kanal maksimum pada pengaturan audio Anda. Konten dengan kanal lebih banyak akan di-downmix atau dikonversi agar sesuai.';

  @override
  String get settingsMaxAudioChannelsAuto =>
      'Deteksi Otomatis\n(Default Perangkat Keras)';

  @override
  String get settingsMaxAudioChannelsMono => '1.0 Mono';

  @override
  String get settingsMaxAudioChannelsStereo => '2.0 Stereo';

  @override
  String get settingsMaxAudioChannels3_0 => '3.0 / 2.1 Surround';

  @override
  String get settingsMaxAudioChannels4_0 => '4.0 / 3.1 Quadraphonic';

  @override
  String get settingsMaxAudioChannels5_0 => '5.0 / 4.1 Surround';

  @override
  String get settingsMaxAudioChannels5_1 => '5.1 Surround';

  @override
  String get settingsMaxAudioChannels6_1 => '6.1 Surround';

  @override
  String get settingsMaxAudioChannels7_1 => '7.1 Surround';

  @override
  String get settingsAudioPassthroughAdvanced => 'Passthrough (Lanjutan)';

  @override
  String get settingsAudioCodecPassthrough => 'Passthrough Codec';

  @override
  String get settingsAudioCodecPassthroughDescription =>
      'Aktifkan hanya format yang didukung oleh AVR atau sink HDMI Anda.';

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
      'Kemampuan Audio yang Terdeteksi';

  @override
  String get settingsDetectedAudioCapabilitiesUnavailable =>
      'Belum ada snapshot kemampuan runtime yang tersedia.';

  @override
  String get settingsAudioRouteLabel => 'Rute';

  @override
  String get settingsAudioDecodeLabel => 'Dekode';

  @override
  String get settingsAudioPassthroughLabel => 'Passthrough';

  @override
  String get settingsAudioHdRoute => 'Rute audio HD';

  @override
  String get settingsAudioRouteHdmi => 'HDMI';

  @override
  String get settingsAudioRouteArc => 'ARC';

  @override
  String get settingsAudioRouteEarc => 'eARC';

  @override
  String get settingsAudioRouteBluetooth => 'Bluetooth';

  @override
  String get settingsAudioRouteSpeaker => 'Speaker';

  @override
  String get settingsAudioRouteHeadphones => 'Headphone';

  @override
  String settingsAudioPcmChannels(int count) {
    return 'PCM ${count}ch';
  }

  @override
  String get settingsAudioDiagnostics => 'Diagnostik';

  @override
  String get settingsAudioDiagnosticsVideoLevel => 'Level Video';

  @override
  String get settingsAudioDiagnosticsVideoRange => 'Rentang Video';

  @override
  String get settingsAudioDiagnosticsSubtitleCodec => 'Codec Subtitle';

  @override
  String get settingsAudioDiagnosticsAllowedAudioCodecs =>
      'Codec Audio yang Diizinkan';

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
  String get settingsAudioDiagnosticsActiveAudioRoute => 'Rute Audio Aktif';

  @override
  String get settingsAudioDiagnosticsRouteHdAudioSupport =>
      'Dukungan Audio HD Rute';

  @override
  String get nightMode => 'Mode Malam';

  @override
  String get compressDynamicRange => 'Kompres rentang dinamis';

  @override
  String get nightModeSubtitle =>
      'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.';

  @override
  String get advancedMpv => 'mpv lanjutan';

  @override
  String get enableCustomMpvConf => 'Aktifkan mpv.conf Kustom';

  @override
  String get applyMpvConfBeforePlayback =>
      'Terapkan mpv.conf yang ditentukan pengguna sebelum pemutaran dimulai';

  @override
  String get unsafeAdvancedMpvOptions => 'Opsi mpv Lanjutan yang Tidak Aman';

  @override
  String get unsafeMpvOptionsDescription =>
      'Izinkan kumpulan opsi mpv yang lebih luas. Dapat merusak perilaku pemutaran.';

  @override
  String get hardwareDecoding => 'Dekode perangkat keras';

  @override
  String get hardwareDecodingSubtitle =>
      'Dapat meningkatkan performa tetapi bisa menyebabkan masalah pemutaran pada beberapa perangkat.';

  @override
  String get nextUpAndQueuing => 'Berikutnya & Antrean';

  @override
  String get nextUpDisplay => 'Tampilan Berikutnya';

  @override
  String get extended => 'Diperluas';

  @override
  String get minimal => 'Minimal';

  @override
  String get nextUpTimeout => 'Batas Waktu Berikutnya';

  @override
  String secondsValue(int value) {
    return '${value}d';
  }

  @override
  String get mediaQueuing => 'Antrean Media';

  @override
  String get autoQueueNextEpisodes =>
      'Masukkan episode berikutnya ke antrean secara otomatis';

  @override
  String get stillWatchingPrompt => 'Prompt Masih Menonton';

  @override
  String afterEpisodesAndHours(int episodes, double hours) {
    return 'Setelah $episodes episode / ${hours}j';
  }

  @override
  String get resumeAndSkip => 'Lanjutkan & Lewati';

  @override
  String get resumeRewind => 'Mundur saat Melanjutkan';

  @override
  String get unpauseRewind => 'Mundur saat Lepas Jeda';

  @override
  String get fiveSeconds => '5 detik';

  @override
  String get tenSeconds => '10 detik';

  @override
  String get fifteenSeconds => '15 detik';

  @override
  String get thirtySeconds => '30 detik';

  @override
  String get skipBackLength => 'Durasi Lewat Mundur';

  @override
  String get skipForwardLength => 'Durasi Lewat Maju';

  @override
  String get customMpvConfPath => 'Path mpv.conf Kustom';

  @override
  String get notSetMpvConf =>
      'Belum diatur. Moon TV akan mencoba mpv.conf default di folder app/data.';

  @override
  String get selectMpvConf => 'Pilih mpv.conf';

  @override
  String get pathToMpvConf => '/path/to/mpv.conf';

  @override
  String get subtitleStyleDescription =>
      'Pengaturan gaya (ukuran, warna, offset) berlaku untuk subtitle berbasis teks (SRT, VTT, TTML). Subtitle ASS/SSA menggunakan gaya tersematnya sendiri kecuali \"ASS/SSA Direct Play\" dinonaktifkan. Subtitle bitmap (PGS, DVB, VobSub) tidak dapat diubah gayanya.';

  @override
  String get defaultSubtitleLanguage => 'Bahasa Subtitle Default';

  @override
  String get defaultToNoSubtitles => 'Default tanpa Subtitle';

  @override
  String get turnOffSubtitlesByDefault => 'Nonaktifkan subtitle secara default';

  @override
  String get subtitleSize => 'Ukuran Subtitle';

  @override
  String get textFillColor => 'Warna Isi Teks';

  @override
  String get backgroundColor => 'Warna Latar Belakang';

  @override
  String get textStrokeColor => 'Warna Stroke Teks';

  @override
  String get subtitleCustomization => 'Kustomisasi Subtitle';

  @override
  String get subtitleCustomizationDescription => 'Sesuaikan tampilan subtitle';

  @override
  String get subtitleMode => 'Mode Subtitle';

  @override
  String get subtitleModeFlagged => 'Ditandai';

  @override
  String get subtitleModeAlways => 'Selalu';

  @override
  String get subtitleModeForeign => 'Bahasa Asing';

  @override
  String get subtitleModeForced => 'Paksa';

  @override
  String get subtitleModeFlaggedDescription =>
      'Memutar trek yang ditandai di dalam metadata berkas media sebagai \"default\" atau \"forced\".';

  @override
  String get subtitleModeAlwaysDescription =>
      'Memuat dan menampilkan subtitle secara otomatis setiap kali video dimulai.';

  @override
  String get subtitleModeForeignDescription =>
      'Otomatis menyalakan subtitle jika trek audio bawaan menggunakan bahasa asing.';

  @override
  String get subtitleModeForcedDescription =>
      'Hanya memuat subtitle yang secara eksplisit ditandai dengan flag metadata forced.';

  @override
  String get subtitleModeNoneDescription =>
      'Menonaktifkan pemuatan subtitle otomatis sepenuhnya.';

  @override
  String get fallbackSubtitleLanguage => 'Bahasa Subtitle Cadangan';

  @override
  String get subtitleStream => 'Stream Subtitle';

  @override
  String get subtitlePreviewText =>
      'Musang cokelat lincah melompati anjing pemalas';

  @override
  String get verticalOffset => 'Offset Vertikal';

  @override
  String get pgsDirectPlay => 'Direct Play PGS';

  @override
  String get directPlayPgsSubtitles => 'Direct play subtitle PGS';

  @override
  String get assSsaDirectPlay => 'Direct Play ASS/SSA';

  @override
  String get directPlayAssSsaSubtitles => 'Direct play subtitle ASS/SSA';

  @override
  String get white => 'Putih';

  @override
  String get black => 'Hitam';

  @override
  String get yellow => 'Kuning';

  @override
  String get green => 'Hijau';

  @override
  String get cyan => 'Sian';

  @override
  String get red => 'Merah';

  @override
  String get transparent => 'Transparan';

  @override
  String get semiTransparentBlack => 'Hitam semi-transparan';

  @override
  String get global => 'Global';

  @override
  String get desktop => 'Desktop';

  @override
  String get mobile => 'Seluler';

  @override
  String get tv => 'TV';

  @override
  String loadedProfileSettings(String profile) {
    return 'Pengaturan profil $profile berhasil dimuat.';
  }

  @override
  String failedToLoadProfileSettings(String profile) {
    return 'Gagal memuat pengaturan profil $profile.';
  }

  @override
  String syncedSettingsToProfile(String profile) {
    return 'Pengaturan lokal berhasil disinkronkan ke profil $profile.';
  }

  @override
  String get customizationProfile => 'Profil Kustomisasi';

  @override
  String get customizationProfileDescription =>
      'Pilih profil untuk dimuat, diedit, dan disinkronkan. Global berlaku di semua tempat kecuali ditimpa oleh profil perangkat. Titik hijau menandai profil perangkat Anda saat ini.';

  @override
  String get loadProfile => 'Muat Profil';

  @override
  String get syncing => 'Menyinkronkan...';

  @override
  String get syncToProfile => 'Sinkronkan Profil';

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
  String get profileSyncHidden => 'Sinkronisasi Profil Disembunyikan';

  @override
  String get enablePluginSyncDescription =>
      'Aktifkan Sinkronisasi Plugin Server di pengaturan Plugin untuk menampilkan kontrol profil di sini.';

  @override
  String get quality => 'Kualitas';

  @override
  String get defaultDownloadQuality => 'Kualitas Unduhan Default';

  @override
  String get network => 'Jaringan';

  @override
  String get wifiOnlyDownloads => 'Unduhan Hanya WiFi';

  @override
  String get tvOfflineDownloads => 'Enable offline downloads';

  @override
  String get tvOfflineDownloadsSubtitle =>
      'Show download actions on item pages';

  @override
  String get reportDownloadsActivity => 'Tampilkan unduhan di server';

  @override
  String get reportDownloadsActivitySubtitle =>
      'Izinkan admin server melihat unduhan hasil transcoding Anda di dasbor';

  @override
  String get onlyDownloadOnWifi => 'Unduh hanya saat terhubung ke WiFi';

  @override
  String get storage => 'Penyimpanan';

  @override
  String get storageUsed => 'Penyimpanan Terpakai';

  @override
  String get manage => 'Kelola';

  @override
  String get calculating => 'Menghitung...';

  @override
  String get downloadLocation => 'Lokasi Unduhan';

  @override
  String get defaultLabel => 'Bawaan';

  @override
  String get sdCard => 'SD card';

  @override
  String get downloadLocationLimitedByAndroid =>
      'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.';

  @override
  String get saveToDownloadsFolder => 'Simpan ke folder Unduhan';

  @override
  String get downloadsVisibleToOtherApps =>
      'Downloads/MoonTV, terlihat oleh aplikasi lain';

  @override
  String get dangerZone => 'Zona Berbahaya';

  @override
  String get clearAllDownloads => 'Hapus Semua Unduhan';

  @override
  String get original => 'Asli';

  @override
  String get changeDownloadLocation => 'Ubah Lokasi Unduhan';

  @override
  String get changeDownloadLocationDescription =>
      'Unduhan baru akan disimpan ke folder yang dipilih. Unduhan yang sudah ada akan tetap berada di lokasi saat ini dan dapat dikelola dari pengaturan Penyimpanan.';

  @override
  String get confirm => 'Konfirmasi';

  @override
  String get cannotWriteToFolder =>
      'Tidak dapat menulis ke folder yang dipilih. Silakan pilih lokasi lain atau berikan izin penyimpanan.';

  @override
  String get saveToDownloadsFolderQuestion => 'Simpan ke folder Unduhan?';

  @override
  String get saveToDownloadsFolderDescription =>
      'Media yang diunduh akan disimpan ke Downloads/MoonTV di perangkat Anda. File-file ini akan terlihat oleh aplikasi lain seperti galeri atau pemutar musik Anda.\n\nUnduhan yang sudah ada akan tetap berada di lokasi saat ini.';

  @override
  String get transcodingTimeRemainingUnavailable =>
      'Transcoding: Time Remaining Unavailable';

  @override
  String get enable => 'Aktifkan';

  @override
  String get clearAllDownloadsWarning =>
      'Ini akan menghapus semua media yang diunduh dan tidak dapat dibatalkan.';

  @override
  String get clearAll => 'Hapus Semua';

  @override
  String get navigationStyle => 'Gaya Navigasi';

  @override
  String get topBar => 'Bar Atas';

  @override
  String get leftSidebar => 'Sidebar Kiri';

  @override
  String get showShuffleButton => 'Tampilkan Tombol Acak';

  @override
  String get showGenresButton => 'Tampilkan Tombol Genre';

  @override
  String get showFavoritesButton => 'Tampilkan Tombol Favorit';

  @override
  String get showLibrariesInToolbar => 'Tampilkan Pustaka di Toolbar';

  @override
  String get navbarAlwaysExpanded => 'Selalu Tampilkan Label Bilah Navigasi';

  @override
  String get showSeerrButton => 'Tampilkan Tombol Jelajahi';

  @override
  String get navbarOpacity => 'Opasitas Navbar';

  @override
  String get navbarColor => 'Warna Navbar';

  @override
  String get gray => 'Abu-abu';

  @override
  String get darkBlue => 'Biru Tua';

  @override
  String get purple => 'Ungu';

  @override
  String get teal => 'Tosca';

  @override
  String get navy => 'Navy';

  @override
  String get charcoal => 'Arang';

  @override
  String get brown => 'Cokelat';

  @override
  String get darkRed => 'Merah Tua';

  @override
  String get darkGreen => 'Hijau Tua';

  @override
  String get slate => 'Slate';

  @override
  String get indigo => 'Indigo';

  @override
  String get libraryDisplay => 'Tampilan Pustaka';

  @override
  String get posterSize => 'Ukuran Poster';

  @override
  String get extraLarge => 'Sangat Besar';

  @override
  String get imageType => 'Tipe Gambar';

  @override
  String get posterLabel => 'Poster';

  @override
  String get thumbnailLabel => 'Thumbnail';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get overridePerLibrarySettings => 'Timpa Pengaturan per Pustaka';

  @override
  String get applyImageTypeToAllLibraries =>
      'Terapkan tipe gambar ke semua pustaka';

  @override
  String get multiServerLibraries => 'Pustaka Multi-Server';

  @override
  String get showLibrariesFromAllServers =>
      'Tampilkan pustaka dari semua server yang terhubung';

  @override
  String get mergeRecentRowsByType => 'Merge Recent Rows by Type';

  @override
  String get mergeRecentRowsByTypeDescription =>
      'Combine separate libraries of the same type for Recently Added and Recently Released home rows.';

  @override
  String get libraryView => 'Library View';

  @override
  String get enableFolderView => 'Aktifkan Tampilan Folder';

  @override
  String get showFolderBrowsingOption => 'Tampilkan opsi penelusuran folder';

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
  String get groupItemsIntoCollections => 'Kelompokkan Item ke dalam Koleksi';

  @override
  String get hideCollectionAssociatedItems =>
      'Sembunyikan item pustaka yang terkait koleksi saat menjelajahi pustaka';

  @override
  String get groupItemsIntoCollectionsDialogTitle =>
      'Pemberitahuan Pengelompokan Pustaka';

  @override
  String get groupItemsIntoCollectionsDialogMessage =>
      'Untuk menggunakan pengaturan ini, pastikan pengaturan pustaka \"Kelompokkan film ke dalam koleksi\" dan/atau \"Kelompokkan serial ke dalam koleksi\" telah diaktifkan pada pengaturan Tampilan pustaka Anda di server.';

  @override
  String get libraryVisibility => 'Visibilitas Pustaka';

  @override
  String get libraryVisibilityDescription =>
      'Atur visibilitas halaman beranda untuk tiap pustaka. Mulai ulang Moon TV agar perubahan berlaku.';

  @override
  String get showInNavigation => 'Tampilkan di navigasi';

  @override
  String get showInLatestMedia => 'Tampilkan di media terbaru';

  @override
  String get sourceLibraries => 'Pustaka Sumber';

  @override
  String get unknown => 'Tidak Diketahui';

  @override
  String get sourceCollections => 'Koleksi Sumber';

  @override
  String get excludedGenres => 'Genre yang Dikecualikan';

  @override
  String get selectAll => 'Pilih Semua';

  @override
  String itemsSelected(int count) {
    return '$count dipilih';
  }

  @override
  String get mediaBar => 'Bar Media';

  @override
  String get mediaSources => 'Sumber Media';

  @override
  String get behavior => 'Perilaku';

  @override
  String get seconds => 'detik';

  @override
  String get localPreviews => 'Pratinjau Lokal';

  @override
  String get localPreviewsDescription =>
      'Konfigurasikan pratinjau trailer, media, dan audio.';

  @override
  String get mediaBarMode => 'Gaya Bar Media';

  @override
  String get mediaBarModeDescription =>
      'Pilih di antara berbagai gaya bar media, atau nonaktifkan bar media';

  @override
  String get mediaBarModeMoonfin => 'Klasik';

  @override
  String get mediaBarModeMakd => 'MakD';

  @override
  String get mediaBarModeOff => 'Nonaktif';

  @override
  String get mediaBarModeBookshelf => 'Bookshelf';

  @override
  String get mediaBarModeGallery => 'Gallery';

  @override
  String get mediaBarModeBanner => 'Banner';

  @override
  String get mediaBarModeAya => 'Card';

  @override
  String get enableMediaBar => 'Aktifkan Bar Media';

  @override
  String get showFeaturedContentSlideshow =>
      'Tampilkan slideshow konten unggulan di beranda';

  @override
  String get contentType => 'Tipe Konten';

  @override
  String get mediaBarSourceType => 'Source';

  @override
  String get mediaBarSourceRandom => 'Random';

  @override
  String get moviesAndTvShows => 'Film & Acara TV';

  @override
  String get moviesOnly => 'Hanya Film';

  @override
  String get tvShowsOnly => 'Hanya Acara TV';

  @override
  String get itemCount => 'Jumlah Item';

  @override
  String get noneSelected => 'Tidak ada yang dipilih';

  @override
  String get noneExcluded => 'Tidak ada yang dikecualikan';

  @override
  String get autoAdvance => 'Maju Otomatis';

  @override
  String get autoAdvanceSlides => 'Maju otomatis ke slide berikutnya';

  @override
  String get autoAdvanceInterval => 'Interval Maju Otomatis';

  @override
  String get trailerPreview => 'Pratinjau Trailer';

  @override
  String get autoPlayTrailers =>
      'Putar trailer secara otomatis di bar media setelah 3 detik';

  @override
  String get trailerAudio => 'Audio Trailer';

  @override
  String get enableTrailerAudio =>
      'Aktifkan audio untuk trailer di bilah media';

  @override
  String get trailerCaptions => 'Trailer Captions';

  @override
  String get trailerCaptionsDescription =>
      'Show captions on YouTube trailers in the media bar';

  @override
  String get episodePreview => 'Pratinjau Episode';

  @override
  String get mediaPreview => 'Pratinjau Media';

  @override
  String get episodePreviewDescription =>
      'Putar pratinjau inline 30 detik pada kartu yang difokuskan, diarahkan kursor, atau ditekan lama';

  @override
  String get mediaPreviewDescription =>
      'Putar pratinjau inline 30 detik pada kartu yang difokuskan, diarahkan kursor, atau ditekan lama';

  @override
  String get previewAudio => 'Pratinjau Audio';

  @override
  String get enablePreviewAudio =>
      'Aktifkan audio untuk pratinjau trailer dan episode';

  @override
  String get latestMedia => 'Media Terbaru';

  @override
  String get recentlyReleased => 'Baru Dirilis';

  @override
  String get recentlyReleasedSeriesType => 'Recently Released Series Sort By';

  @override
  String get recentlyReleasedSeriesTypeDescription =>
      'Sort Recently Released Series home rows by series, latest season, or latest episode air date';

  @override
  String get myMedia => 'Media Saya';

  @override
  String get myMediaSmall => 'Media Saya (Kecil)';

  @override
  String get continueWatching => 'Lanjut Menonton';

  @override
  String get resumeAudio => 'Lanjutkan Audio';

  @override
  String get resumeBooks => 'Lanjutkan Buku';

  @override
  String get activeRecordings => 'Rekaman Aktif';

  @override
  String get nextUp => 'Berikutnya';

  @override
  String get playlists => 'Playlist';

  @override
  String get liveTV => 'TV Langsung';

  @override
  String get favoriteChannels => 'Favorite Channels';

  @override
  String get homeSections => 'Bagian Beranda';

  @override
  String get resetToDefaults => 'Reset ke default';

  @override
  String get homeRowPosterSize => 'Ukuran Poster Baris Beranda';

  @override
  String get perRowImageTypeSelection => 'Pemilihan Tipe Gambar per Baris';

  @override
  String get configureImageTypeForEachRow =>
      'Konfigurasikan tipe gambar untuk setiap baris beranda yang diaktifkan';

  @override
  String get mergeContinueWatchingAndNextUp =>
      'Gabungkan Lanjut Menonton dan Berikutnya';

  @override
  String get combineBothRows =>
      'Gabungkan kedua baris menjadi satu bagian beranda';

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
  String get fullScreenRows => 'Baris Beranda Diperluas';

  @override
  String get fullScreenRowsDescription =>
      'Batasi baris beranda ke 1 baris per layar';

  @override
  String get homeRowsPadding => 'Home Row Padding';

  @override
  String get homeRowsPaddingDescription =>
      'Customize padding between home rows';

  @override
  String get perRowImageType => 'Tipe Gambar per Baris';

  @override
  String get perRowSettings => 'Pengaturan per Baris';

  @override
  String get autoLogin => 'Login Otomatis';

  @override
  String get lastUser => 'Pengguna Terakhir';

  @override
  String get currentUser => 'Pengguna Saat Ini';

  @override
  String get alwaysAuthenticate => 'Selalu Autentikasi';

  @override
  String get requirePasswordWithToken =>
      'Wajibkan kata sandi meskipun token tersimpan';

  @override
  String get confirmExit => 'Konfirmasi Keluar';

  @override
  String get showConfirmationBeforeExiting =>
      'Tampilkan konfirmasi sebelum keluar';

  @override
  String get blockContentWithRatings => 'Blokir konten dengan rating berikut:';

  @override
  String get noContentRatingsFound =>
      'Belum ada rating konten yang ditemukan di server ini.';

  @override
  String get couldNotLoadServerRatings =>
      'Tidak dapat memuat rating server. Hanya menampilkan rating yang tersimpan.';

  @override
  String get couldNotRefreshRatings =>
      'Tidak dapat menyegarkan rating dari server. Menampilkan rating yang tersimpan.';

  @override
  String get enablePinCode => 'Aktifkan Kode PIN';

  @override
  String get requirePinToAccess => 'Wajibkan PIN untuk mengakses akun Anda';

  @override
  String get changePin => 'Ubah PIN';

  @override
  String get setNewPinCode => 'Tetapkan kode PIN baru';

  @override
  String get removePin => 'Hapus PIN';

  @override
  String get removePinProtection => 'Hapus perlindungan kode PIN';

  @override
  String get screensaver => 'Screen saver';

  @override
  String get inAppScreensaver => 'Screen saver Dalam Aplikasi';

  @override
  String get enableBuiltInScreensaver => 'Aktifkan screen saver bawaan';

  @override
  String get mode => 'Mode';

  @override
  String get libraryArt => 'Art Pustaka';

  @override
  String get logo => 'Logo';

  @override
  String get clock => 'Jam';

  @override
  String get timeout => 'Batas Waktu';

  @override
  String minutesShort(int minutes) {
    return '$minutes menit';
  }

  @override
  String get dimmingLevel => 'Tingkat Peredupan';

  @override
  String get maxAgeRating => 'Rating Usia Maksimum';

  @override
  String get any => 'Apa pun';

  @override
  String agePlusValue(int age) {
    return '$age+';
  }

  @override
  String get requireAgeRating => 'Wajibkan Rating Usia';

  @override
  String get onlyShowRatedContent =>
      'Tampilkan hanya konten yang memiliki rating';

  @override
  String get showClock => 'Tampilkan Jam';

  @override
  String get displayClockDuringScreensaver =>
      'Tampilkan jam selama screen saver';

  @override
  String get clockModeStatic => 'Statis';

  @override
  String get clockModeBouncing => 'Memantul';

  @override
  String get rottenTomatoesCritics => 'Rotten Tomatoes (Kritikus)';

  @override
  String get rottenTomatoesAudience => 'Rotten Tomatoes (Penonton)';

  @override
  String get imdb => 'IMDb';

  @override
  String get tmdb => 'TMDB';

  @override
  String get metacritic => 'Metacritic';

  @override
  String get metacriticUser => 'Metacritic (Pengguna)';

  @override
  String get trakt => 'Trakt';

  @override
  String get letterboxd => 'Letterboxd';

  @override
  String get myAnimeList => 'MyAnimeList';

  @override
  String get aniList => 'AniList';

  @override
  String get communityRating => 'Rating Komunitas';

  @override
  String get ratings => 'Rating';

  @override
  String get additionalRatings => 'Rating Tambahan';

  @override
  String get showMdbListAndTmdbRatings => 'Tampilkan rating MDBList dan TMDB';

  @override
  String get ratingLabels => 'Label Rating';

  @override
  String get showLabelsNextToIcons => 'Tampilkan label di samping ikon rating';

  @override
  String get ratingBadges => 'Lencana Rating';

  @override
  String get showDecorativeBadges =>
      'Tampilkan lencana dekoratif di belakang rating';

  @override
  String get episodeRatings => 'Rating Episode';

  @override
  String get showRatingsOnEpisodes =>
      'Tampilkan rating pada episode individual';

  @override
  String get ratingSources => 'Sumber Rating';

  @override
  String get ratingSourcesDescription =>
      'Aktifkan dan atur ulang urutan sumber rating yang ditampilkan di seluruh aplikasi';

  @override
  String get pluginLabel => 'Plugin Moonbase';

  @override
  String get pluginDetected => 'Plugin Terdeteksi';

  @override
  String get pluginNotDetected => 'Plugin Tidak Terdeteksi';

  @override
  String get pluginDetectedDescription =>
      'Plugin server terdeteksi. Sinkronisasi diaktifkan secara otomatis saat plugin pertama kali ditemukan.';

  @override
  String get pluginNotDetectedDescription =>
      'Plugin server saat ini tidak terdeteksi. Pengaturan lokal tetap menggunakan nilai tersimpan atau default bawaan.';

  @override
  String pluginStatusVersion(String status, String version) {
    return '$status\nVersi: $version';
  }

  @override
  String get availableServices => 'Layanan Tersedia';

  @override
  String get serverPluginSync => 'Sinkronisasi Plugin Server';

  @override
  String get syncSettingsWithPlugin =>
      'Sinkronkan pengaturan dengan plugin server';

  @override
  String get whatSyncControls => 'Apa yang dikendalikan sinkronisasi';

  @override
  String get syncControlsDescription =>
      'Sinkronisasi hanya mengendalikan apakah pengaturan berbasis plugin didorong ke dan ditarik dari server. Pemilihan profil dan tindakan sinkronisasi profil ada di pengaturan Kustomisasi saat sinkronisasi plugin diaktifkan.';

  @override
  String get recentRequests => 'Permintaan Terbaru';

  @override
  String get recentlyAdded => 'Baru Ditambahkan';

  @override
  String get trending => 'Sedang Tren';

  @override
  String get popularMovies => 'Film Populer';

  @override
  String get movieGenres => 'Genre Film';

  @override
  String get upcomingMovies => 'Film Mendatang';

  @override
  String get studios => 'Studio';

  @override
  String get popularSeries => 'Serial Populer';

  @override
  String get seriesGenres => 'Genre Serial';

  @override
  String get upcomingSeries => 'Serial Mendatang';

  @override
  String get networks => 'Jaringan';

  @override
  String get tags => 'Tags';

  @override
  String get genresAndTags => 'Genres and Tags';

  @override
  String get seerrDiscoveryRows => 'Jelajahi';

  @override
  String get yourWatchlist => 'Your Watchlist';

  @override
  String get resetRowsToDefaults => 'Reset baris ke default';

  @override
  String get enableSeerr => 'Aktifkan Jelajahi';

  @override
  String get showSeerrInNavigation =>
      'Tampilkan Jelajahi di navigasi (perlu disiapkan di server)';

  @override
  String get seerrUnavailable =>
      'Tidak tersedia karena Jelajahi dinonaktifkan di server.';

  @override
  String get nsfwFilter => 'Filter NSFW';

  @override
  String get hideAdultContent => 'Sembunyikan konten dewasa dari hasil';

  @override
  String get seerrNotificationsSection => 'Notifikasi';

  @override
  String get seerrNotifyNewRequestsTitle => 'Notifikasi permintaan baru';

  @override
  String get seerrNotifyNewRequestsSubtitle =>
      'Beri tahu saya saat seseorang mengirim permintaan';

  @override
  String get seerrNotifyLibraryAddedTitle => 'Pembaruan permintaan';

  @override
  String get seerrNotifyLibraryAddedSubtitle =>
      'Disetujui, ditolak, dan ditambahkan ke pustaka Anda';

  @override
  String get seerrNotifyIssuesTitle => 'Pembaruan masalah';

  @override
  String get seerrNotifyIssuesSubtitle =>
      'Masalah baru, balasan, dan penyelesaian';

  @override
  String get seerrNotifyNewMediaTitle => 'New media added';

  @override
  String get seerrNotifyNewMediaSubtitle => 'Anything new added to the library';

  @override
  String loggedInAs(String username) {
    return 'Masuk sebagai: $username';
  }

  @override
  String get discoverRows => 'Halaman Jelajahi';

  @override
  String get discoverRowsDescriptionPlugin =>
      'Pilih baris yang ditampilkan di halaman Jelajahi. Seret untuk mengubah urutan. Urutan Anda ikut diterapkan di perangkat Anda yang lain.';

  @override
  String get discoverRowsDescription =>
      'Pilih baris yang ditampilkan di halaman Jelajahi. Seret untuk mengubah urutan.';

  @override
  String get enabled => 'Diaktifkan';

  @override
  String get hidden => 'Disembunyikan';

  @override
  String get aboutTitle => 'Tentang';

  @override
  String versionValue(String version) {
    return 'Versi $version';
  }

  @override
  String get openSourceLicenses => 'Lisensi Open Source';

  @override
  String get sourceCode => 'Kode Sumber';

  @override
  String get sourceCodeUrl => 'https://github.com/Moonfin-Client/Moonfin-Core';

  @override
  String get checkForUpdatesNow => 'Periksa Pembaruan Sekarang';

  @override
  String get checksLatestDesktopRelease =>
      'Memeriksa rilis desktop terbaru untuk platform ini';

  @override
  String get youAreUpToDate => 'Anda sudah menggunakan versi terbaru.';

  @override
  String get couldNotCheckForUpdates =>
      'Tidak dapat memeriksa pembaruan saat ini.';

  @override
  String get noCompatibleUpdate =>
      'Tidak ditemukan paket pembaruan yang kompatibel untuk platform ini.';

  @override
  String get updateChecksNotSupported =>
      'Pemeriksaan pembaruan tidak didukung di platform ini.';

  @override
  String get updateNotificationsDisabled =>
      'Notifikasi pembaruan dinonaktifkan.';

  @override
  String get pleaseWaitBeforeChecking => 'Harap tunggu sebelum memeriksa lagi.';

  @override
  String get latestUpdateAlreadyShown => 'Pembaruan terbaru sudah ditampilkan.';

  @override
  String get updateAvailable => 'Pembaruan tersedia.';

  @override
  String updateAvailableVersion(String version) {
    return 'Pembaruan tersedia: v$version';
  }

  @override
  String get updateNotifications => 'Notifikasi Pembaruan';

  @override
  String get showWhenUpdatesAvailable => 'Tampilkan saat pembaruan tersedia';

  @override
  String updateAvailableTitle(String version) {
    return 'v$version Tersedia';
  }

  @override
  String get readReleaseNotes => 'Baca Catatan Rilis';

  @override
  String get downloadingUpdate => 'Mengunduh pembaruan...';

  @override
  String get updateDownloadFailed =>
      'Pengunduhan pembaruan gagal. Silakan coba lagi.';

  @override
  String get openReleasesPage => 'Buka Halaman Rilis';

  @override
  String get navigation => 'Navigasi';

  @override
  String get watchedIndicatorsBackdrops => 'Indikator tontonan, backdrop';

  @override
  String get focusColorWatchedIndicatorsBackdrops =>
      'Warna fokus, indikator tontonan, backdrop';

  @override
  String get navbarStyleToolbarAppearance =>
      'Gaya navbar, tombol toolbar, tampilan';

  @override
  String get reorderToggleHomeRows =>
      'Atur ulang urutan dan aktif/nonaktifkan baris beranda';

  @override
  String get featuredContentAppearance => 'Konten unggulan, tampilan';

  @override
  String get posterSizeImageTypeFolderView =>
      'Ukuran poster, tipe gambar, tampilan folder';

  @override
  String get mdbListTmdbRatingSources => 'MDBList, TMDB, dan sumber rating';

  @override
  String get storageLimit => 'Batas Penyimpanan';

  @override
  String get noLimit => 'Tanpa batas';

  @override
  String gbValue(String value) {
    return '$value GB';
  }

  @override
  String mbValue(int value) {
    return '$value MB';
  }

  @override
  String get imageCacheLimit => 'Batas cache gambar';

  @override
  String get clearImageCache => 'Bersihkan cache gambar';

  @override
  String get imageCacheCleared => 'Cache gambar telah dibersihkan';

  @override
  String get clear => 'Hapus';

  @override
  String get browse => 'Telusuri';

  @override
  String get seerr => 'Jelajahi';

  @override
  String get noResults => 'Tidak ada hasil';

  @override
  String get seerrAvailableStatus => 'Tersedia';

  @override
  String get seerrRequestedStatus => 'Diminta';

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
    return 'Mengunduh · $percent%';
  }

  @override
  String get seerrImportingStatus => 'Mengimpor';

  @override
  String itemsCount(int count) {
    return '$count Item';
  }

  @override
  String get seerrSettings => 'Pengaturan Jelajahi';

  @override
  String get requestMore => 'Minta Lagi';

  @override
  String get requestMore4k => 'Request More in 4K';

  @override
  String get request => 'Minta';

  @override
  String get request4k => 'Request 4K';

  @override
  String get requested4k => '4K Requested';

  @override
  String get cancelRequest => 'Batalkan Permintaan';

  @override
  String get cancelRequest4k => 'Cancel 4K Request';

  @override
  String get playInMoonfin => 'Putar di Moon TV';

  @override
  String requestedByName(String name) {
    return 'Diminta oleh $name';
  }

  @override
  String get manageRequests => 'Manage Requests';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get onWatchlist => 'On Watchlist';

  @override
  String get approve => 'Setujui';

  @override
  String get declineAction => 'Tolak';

  @override
  String get similar => 'Serupa';

  @override
  String get recommendations => 'Rekomendasi';

  @override
  String cancelRequestForTitle(String title) {
    return 'Batalkan permintaan untuk \"$title\"?';
  }

  @override
  String cancelCountRequestsForTitle(int count, String title) {
    return 'Batalkan $count permintaan untuk \"$title\"?';
  }

  @override
  String get keep => 'Simpan';

  @override
  String get itemNotFoundInLibrary =>
      'Item tidak ditemukan di pustaka Moon TV Anda';

  @override
  String get errorSearchingLibrary => 'Kesalahan saat mencari pustaka';

  @override
  String budgetAmount(String amount) {
    return 'Anggaran: \$$amount';
  }

  @override
  String revenueAmount(String amount) {
    return 'Pendapatan: \$$amount';
  }

  @override
  String seasonsCount(int count, String label) {
    return '$count $label';
  }

  @override
  String requestSeriesOrMovie(String type) {
    return 'Minta $type';
  }

  @override
  String requestSeriesOrMovie4k(String type) {
    return 'Request 4K $type';
  }

  @override
  String get submitRequest => 'Kirim Permintaan';

  @override
  String get allSeasons => 'Semua Musim';

  @override
  String get seerrSeriesContinuing =>
      'Series Continuing · Future Seasons Can Be Requested';

  @override
  String get advancedOptions => 'Opsi Lanjutan';

  @override
  String get noServiceServersConfigured =>
      'Tidak ada server layanan yang dikonfigurasi';

  @override
  String get server => 'Server';

  @override
  String get qualityProfile => 'Profil Kualitas';

  @override
  String get rootFolder => 'Folder Root';

  @override
  String get showMore => 'Tampilkan Lebih Banyak';

  @override
  String get appearances => 'Filmografi';

  @override
  String get crewSection => 'Kru';

  @override
  String ageValue(int age) {
    return 'usia $age';
  }

  @override
  String get noRequests => 'Tidak ada permintaan';

  @override
  String get pendingStatus => 'Tertunda';

  @override
  String get declinedStatus => 'Ditolak';

  @override
  String get partiallyAvailable => 'Tersedia Sebagian';

  @override
  String get downloadingStatus => 'Mengunduh';

  @override
  String get approvedStatus => 'Disetujui';

  @override
  String get notRequestedStatus => 'Belum Diminta';

  @override
  String get blocklistedStatus => 'Masuk daftar blokir';

  @override
  String get deletedStatus => 'Dihapus';

  @override
  String get failedStatus => 'Gagal';

  @override
  String get processingStatus => 'Diproses';

  @override
  String modifiedByName(String name) {
    return 'Diubah oleh $name';
  }

  @override
  String get completedStatus => 'Selesai';

  @override
  String get requestErrorDuplicate => 'Judul ini sudah pernah diminta';

  @override
  String get requestErrorQuota => 'Batas permintaan tercapai';

  @override
  String get requestErrorBlocklisted => 'Judul ini masuk daftar blokir';

  @override
  String get requestErrorNoSeasons => 'Tidak ada musim tersisa untuk diminta';

  @override
  String get requestErrorPermission =>
      'Anda tidak memiliki izin untuk membuat permintaan ini';

  @override
  String get seerrRequestsTitle => 'Permintaan';

  @override
  String get seerrIssuesTitle => 'Masalah';

  @override
  String get sortNewest => 'Terbaru';

  @override
  String get sortLastModified => 'Terakhir Diubah';

  @override
  String get noIssues => 'Tidak ada masalah';

  @override
  String movieQuotaRemaining(int remaining, int limit) {
    return 'Tersisa $remaining dari $limit permintaan film';
  }

  @override
  String seasonQuotaRemaining(int remaining, int limit) {
    return 'Tersisa $remaining dari $limit permintaan musim';
  }

  @override
  String partOfCollectionName(String name) {
    return 'Bagian dari $name';
  }

  @override
  String get viewCollection => 'Lihat Koleksi';

  @override
  String get requestCollection => 'Minta Koleksi';

  @override
  String collectionMoviesSummary(int total, int available) {
    return '$total film · $available tersedia';
  }

  @override
  String requestMoviesCount(int count) {
    return 'Minta $count film';
  }

  @override
  String requestingProgress(int current, int total) {
    return 'Meminta $current dari $total...';
  }

  @override
  String requestedMoviesCount(int count) {
    return '$count film telah diminta';
  }

  @override
  String requestedMoviesPartial(int ok, int total) {
    return '$ok dari $total film telah diminta';
  }

  @override
  String get collectionAllRequested =>
      'Semua film sudah tersedia atau telah diminta';

  @override
  String get reportIssue => 'Laporkan Masalah';

  @override
  String get issueTypeVideo => 'Video';

  @override
  String get issueTypeAudio => 'Audio';

  @override
  String get whatsWrong => 'Apa masalahnya?';

  @override
  String get allEpisodes => 'Semua Episode';

  @override
  String get episode => 'Episode';

  @override
  String get openStatus => 'Terbuka';

  @override
  String get resolvedStatus => 'Selesai';

  @override
  String get resolveAction => 'Selesaikan';

  @override
  String get reopenAction => 'Buka Kembali';

  @override
  String reportedByName(String name) {
    return 'Dilaporkan oleh $name';
  }

  @override
  String commentsCount(int count) {
    return '$count komentar';
  }

  @override
  String get addComment => 'Tambahkan komentar';

  @override
  String get deleteIssueConfirm => 'Hapus masalah ini?';

  @override
  String get submitReport => 'Kirim Laporan';

  @override
  String get tmdbScore => 'Skor TMDB';

  @override
  String get releaseDateLabel => 'Tanggal Rilis';

  @override
  String get firstAirDateLabel => 'Tanggal Tayang Perdana';

  @override
  String get revenueLabel => 'Pendapatan';

  @override
  String get runtimeLabel => 'Durasi';

  @override
  String get budgetLabel => 'Anggaran';

  @override
  String get originalLanguageLabel => 'Bahasa Asli';

  @override
  String get seasonsLabel => 'Musim';

  @override
  String get episodesLabel => 'Episode';

  @override
  String get access => 'Akses';

  @override
  String get add => 'Tambah';

  @override
  String get address => 'Alamat';

  @override
  String get analytics => 'Analitik';

  @override
  String get catalog => 'Katalog';

  @override
  String get content => 'Konten';

  @override
  String get copy => 'Salin';

  @override
  String get create => 'Buat';

  @override
  String get disable => 'Nonaktifkan';

  @override
  String get done => 'Selesai';

  @override
  String get edit => 'Edit';

  @override
  String get encoding => 'Encoding';

  @override
  String get error => 'Kesalahan';

  @override
  String get forward => 'Maju';

  @override
  String get general => 'Umum';

  @override
  String get go => 'Buka';

  @override
  String get install => 'Instal';

  @override
  String get installed => 'Terinstal';

  @override
  String get interval => 'Interval';

  @override
  String get name => 'Nama';

  @override
  String get networking => 'Jaringan';

  @override
  String get next => 'Berikutnya';

  @override
  String get path => 'Jalur';

  @override
  String get paused => 'Dijeda';

  @override
  String get permissions => 'Izin';

  @override
  String get play => 'Putar';

  @override
  String get pause => 'Jeda';

  @override
  String get processing => 'Memproses';

  @override
  String get profile => 'Profil';

  @override
  String get provider => 'Penyedia';

  @override
  String get refresh => 'Segarkan';

  @override
  String get remote => 'Jarak jauh';

  @override
  String get rename => 'Ubah Nama';

  @override
  String get revoke => 'Cabut';

  @override
  String get role => 'Peran';

  @override
  String get root => 'Root';

  @override
  String get run => 'Jalankan';

  @override
  String get search => 'Cari';

  @override
  String get select => 'Pilih';

  @override
  String get send => 'Kirim';

  @override
  String get sessions => 'Sesi';

  @override
  String get set => 'Atur';

  @override
  String get status => 'Status';

  @override
  String get stop => 'Hentikan';

  @override
  String get streaming => 'Streaming';

  @override
  String get time => 'Waktu';

  @override
  String get trickplay => 'Trickplay';

  @override
  String get uninstall => 'Copot Instalasi';

  @override
  String get up => 'Naik';

  @override
  String get update => 'Perbarui';

  @override
  String get upload => 'Unggah';

  @override
  String get unmute => 'Bunyikan';

  @override
  String get mute => 'Bisukan';

  @override
  String get branding => 'Branding';

  @override
  String get adminDrawerDashboard => 'Dasbor';

  @override
  String get adminDrawerAnalytics => 'Analitik';

  @override
  String get adminDrawerSettings => 'Pengaturan';

  @override
  String get adminDrawerBranding => 'Branding';

  @override
  String get adminDrawerUsers => 'Pengguna';

  @override
  String get adminDrawerLibraries => 'Pustaka';

  @override
  String get adminDrawerDisplay => 'Tampilan';

  @override
  String get adminDrawerMetadata => 'Metadata';

  @override
  String get adminDrawerNfo => 'Pengaturan NFO';

  @override
  String get adminDrawerTranscoding => 'Transcoding';

  @override
  String get adminDrawerResume => 'Lanjutkan';

  @override
  String get adminDrawerStreaming => 'Streaming';

  @override
  String get adminDrawerTrickplay => 'Trickplay';

  @override
  String get adminDrawerDevices => 'Perangkat';

  @override
  String get adminDrawerActivity => 'Aktivitas';

  @override
  String get adminDrawerNetworking => 'Jaringan';

  @override
  String get adminDrawerApiKeys => 'Kunci API';

  @override
  String get adminDrawerBackups => 'Cadangan';

  @override
  String get adminDrawerLogs => 'Log';

  @override
  String get adminDrawerScheduledTasks => 'Tugas Terjadwal';

  @override
  String get adminDrawerPlugins => 'Plugin';

  @override
  String get adminDrawerRepositories => 'Repositori';

  @override
  String get adminDrawerLiveTv => 'TV Langsung';

  @override
  String get adminExitTooltip => 'Keluar Admin';

  @override
  String get adminDashboardLoadFailed => 'Gagal memuat dashboard';

  @override
  String get adminMediaOverview => 'Ikhtisar Media';

  @override
  String get adminMediaTotalsError => 'Tidak dapat memuat total media server.';

  @override
  String get adminMediaOverviewSubtitle =>
      'Gambaran singkat tentang jumlah konten di server ini.';

  @override
  String adminPluginUpdatesAvailable(int count) {
    return 'Pembaruan plugin tersedia: $count';
  }

  @override
  String adminPluginsRequiringRestart(int count) {
    return 'Plugin yang memerlukan restart: $count';
  }

  @override
  String adminFailedScheduledTasks(int count) {
    return 'Tugas terjadwal gagal: $count';
  }

  @override
  String adminRecentAlertEntries(int count) {
    return 'Entri peringatan/kesalahan terbaru: $count';
  }

  @override
  String get analyticsMediaDistribution => 'Distribusi Media';

  @override
  String get analyticsVideoCodecs => 'Codec Video';

  @override
  String get analyticsAudioCodecs => 'Codec Audio';

  @override
  String get analyticsContainers => 'Kontainer';

  @override
  String get analyticsTopGenres => 'Genre Teratas';

  @override
  String get analyticsReleaseYears => 'Tahun Rilis';

  @override
  String get analyticsContentRatings => 'Rating Konten';

  @override
  String get analyticsRuntimeBuckets => 'Kelompok Durasi';

  @override
  String get analyticsFileFormats => 'Format File';

  @override
  String get analyticsNoData => 'Tidak Ada Data Tersedia.';

  @override
  String get adminServerInfo => 'Info Server';

  @override
  String get adminRestartPending => 'Menunggu Restart';

  @override
  String get adminServerPaths => 'Path Server';

  @override
  String get adminServerActions => 'Tindakan Server';

  @override
  String get adminRestartServer => 'Mulai Ulang Server';

  @override
  String get adminShutdownServer => 'Matikan Server';

  @override
  String get adminScanLibraries => 'Pindai Pustaka';

  @override
  String get adminLibraryScanStarted => 'Pemindaian pustaka dimulai';

  @override
  String errorGeneric(String error) {
    return 'Kesalahan: $error';
  }

  @override
  String get adminServerRebootInProgress => 'Restart server sedang berlangsung';

  @override
  String get adminServerRebootMessage =>
      'Restart server sedang berlangsung, silakan mulai ulang Moon TV';

  @override
  String get adminActiveSessions => 'Sesi Aktif';

  @override
  String get adminSessionsLoadFailed => 'Gagal memuat sesi';

  @override
  String get adminNoActiveSessions => 'Tidak ada sesi aktif';

  @override
  String get adminRecentActivity => 'Aktivitas Terbaru';

  @override
  String get adminNoRecentActivity => 'Tidak ada aktivitas terbaru';

  @override
  String adminCommandFailed(String error) {
    return 'Perintah gagal: $error';
  }

  @override
  String get adminSendMessage => 'Kirim Pesan';

  @override
  String get adminMessageTextHint => 'Teks pesan';

  @override
  String get adminSetVolume => 'Atur Volume';

  @override
  String get sessionPrev => 'Sebelumnya';

  @override
  String get sessionRewind => 'Mundur';

  @override
  String get sessionForward => 'Maju cepat';

  @override
  String get sessionNext => 'Berikutnya';

  @override
  String get sessionVolumeDown => 'Vol –';

  @override
  String get sessionVolumeUp => 'Vol +';

  @override
  String get uhd4k => '4K';

  @override
  String get nowPlaying => 'Sedang Diputar';

  @override
  String get volume => 'Volume';

  @override
  String get actions => 'Tindakan';

  @override
  String get videoCodec => 'Codec Video';

  @override
  String get audioCodec => 'Codec Audio';

  @override
  String get hwAccel => 'Akselerasi HW';

  @override
  String get completion => 'Penyelesaian';

  @override
  String get direct => 'Langsung';

  @override
  String get adminDisconnect => 'Putuskan';

  @override
  String get failedToLoad => 'Gagal memuat';

  @override
  String get adminClearDates => 'Hapus tanggal';

  @override
  String get adminActivitySeverityAll => 'Semua tingkat keparahan';

  @override
  String get adminActivityDateRange => 'Rentang tanggal';

  @override
  String adminActivityLoadFailed(String error) {
    return 'Gagal memuat log aktivitas: $error';
  }

  @override
  String get adminNoActivityEntries => 'Tidak ada entri aktivitas';

  @override
  String get adminEditDeviceName => 'Edit Nama Perangkat';

  @override
  String get adminCustomName => 'Nama Kustom';

  @override
  String get adminDeviceNameUpdated => 'Nama perangkat diperbarui';

  @override
  String adminDeviceUpdateFailed(String error) {
    return 'Gagal memperbarui perangkat: $error';
  }

  @override
  String get adminDeleteDevice => 'Hapus Perangkat';

  @override
  String get adminDeviceDeleted => 'Perangkat dihapus';

  @override
  String adminDeviceDeleteFailed(String error) {
    return 'Gagal menghapus perangkat: $error';
  }

  @override
  String adminRemoveDeviceConfirm(String name) {
    return 'Hapus perangkat \'$name\'? Pengguna harus masuk kembali di perangkat ini.';
  }

  @override
  String get adminDeleteAllDevices => 'Hapus semua perangkat';

  @override
  String adminDeleteAllDevicesConfirm(int count) {
    return 'Hapus $count perangkat? Pengguna yang terdampak harus masuk kembali. Perangkat Anda saat ini tidak terdampak.';
  }

  @override
  String get adminDevicesDeletedAll => 'Perangkat telah dihapus';

  @override
  String adminDevicesDeletedPartial(int count) {
    return 'Sebagian perangkat telah dihapus; $count tidak dapat dihapus.';
  }

  @override
  String get adminDevicesLoadFailed => 'Gagal memuat perangkat';

  @override
  String get adminSearchDevices => 'Cari perangkat';

  @override
  String get adminThisDevice => 'Perangkat Ini';

  @override
  String get adminEditName => 'Edit Nama';

  @override
  String get adminLibrariesLoadFailed => 'Gagal memuat pustaka';

  @override
  String get adminNoLibraries => 'Tidak ada pustaka yang dikonfigurasi';

  @override
  String get adminScanAllLibraries => 'Pindai Semua Pustaka';

  @override
  String get adminAddLibrary => 'Tambah Pustaka';

  @override
  String adminScanFailed(String error) {
    return 'Gagal memulai pemindaian: $error';
  }

  @override
  String get adminRenameLibrary => 'Ubah Nama Pustaka';

  @override
  String get adminNewName => 'Nama baru';

  @override
  String adminLibraryRenamed(String name) {
    return 'Pustaka diubah namanya menjadi \"$name\"';
  }

  @override
  String adminRenameFailed(String error) {
    return 'Gagal mengubah nama: $error';
  }

  @override
  String get adminDeleteLibrary => 'Hapus Pustaka';

  @override
  String adminLibraryDeleted(String name) {
    return 'Pustaka \"$name\" dihapus';
  }

  @override
  String adminLibraryDeleteFailed(String error) {
    return 'Gagal menghapus pustaka: $error';
  }

  @override
  String adminAddPathFailed(String error) {
    return 'Gagal menambahkan path: $error';
  }

  @override
  String get adminRemovePath => 'Hapus Path';

  @override
  String adminRemovePathConfirm(String path) {
    return 'Hapus \"$path\" dari pustaka ini?';
  }

  @override
  String adminRemovePathFailed(String error) {
    return 'Gagal menghapus path: $error';
  }

  @override
  String get adminLibraryOptionsSaved => 'Opsi pustaka disimpan';

  @override
  String adminLibraryOptionsSaveFailed(String error) {
    return 'Gagal menyimpan opsi: $error';
  }

  @override
  String get adminLibraryLoadFailed => 'Gagal memuat pustaka';

  @override
  String get adminNoMediaPaths => 'Tidak ada path media yang dikonfigurasi';

  @override
  String get adminAddPath => 'Tambah Path';

  @override
  String get adminBrowseFilesystem => 'Telusuri sistem file server:';

  @override
  String get adminSaveOptions => 'Simpan Opsi';

  @override
  String get adminPreferredMetadataLanguage => 'Bahasa metadata yang dipilih';

  @override
  String get adminMetadataLanguageHint => 'mis. en, de, fr';

  @override
  String get adminMetadataCountryCode => 'Kode negara metadata';

  @override
  String get adminMetadataCountryHint => 'mis. US, DE, FR';

  @override
  String get adminLibraryTabPaths => 'Jalur';

  @override
  String get adminLibraryTabOptions => 'Opsi';

  @override
  String get adminLibraryTabDownloaders => 'Pengunduh';

  @override
  String get adminLibMetadataSavers => 'Penyimpan metadata';

  @override
  String get adminLibSubtitleDownloaders => 'Pengunduh subtitle';

  @override
  String get adminLibLyricDownloaders => 'Pengunduh lirik';

  @override
  String adminLibMetadataDownloadersFor(String type) {
    return 'Pengunduh metadata: $type';
  }

  @override
  String adminLibImageFetchersFor(String type) {
    return 'Pengambil gambar: $type';
  }

  @override
  String get adminLibNoDownloaders =>
      'Server ini tidak menyediakan pengunduh untuk jenis pustaka ini.';

  @override
  String get adminLibrarySectionGeneral => 'Umum';

  @override
  String get adminLibrarySectionMetadata => 'Metadata';

  @override
  String get adminLibrarySectionEmbedded => 'Info Tertanam';

  @override
  String get adminLibrarySectionSubtitles => 'Subtitle';

  @override
  String get adminLibrarySectionImages => 'Gambar';

  @override
  String get adminLibrarySectionSeries => 'Serial';

  @override
  String get adminLibrarySectionMusic => 'Musik';

  @override
  String get adminLibrarySectionMovies => 'Film';

  @override
  String get adminLibRealtimeMonitor => 'Aktifkan pemantauan waktu nyata';

  @override
  String get adminLibRealtimeMonitorHint =>
      'Deteksi perubahan berkas dan proses secara otomatis.';

  @override
  String get adminLibArchiveMediaFiles =>
      'Perlakukan arsip sebagai berkas media';

  @override
  String get adminLibEnablePhotos => 'Tampilkan foto';

  @override
  String get adminLibSaveLocalMetadata =>
      'Simpan artwork ke dalam folder media';

  @override
  String get adminLibRefreshInterval => 'Penyegaran metadata otomatis';

  @override
  String get adminLibRefreshNever => 'Tidak pernah';

  @override
  String get adminLibDefault => 'Bawaan';

  @override
  String get adminLibDisplayTitle => 'Tampilan';

  @override
  String get adminLibDisplaySection => 'Tampilan pustaka';

  @override
  String get adminLibFolderView =>
      'Tampilkan tampilan folder untuk folder media biasa';

  @override
  String get adminLibSpecialsInSeasons =>
      'Tampilkan episode spesial di dalam musim saat episode itu ditayangkan';

  @override
  String get adminLibGroupMovies => 'Kelompokkan film ke dalam koleksi';

  @override
  String get adminLibGroupShows => 'Kelompokkan serial ke dalam koleksi';

  @override
  String get adminLibExternalSuggestions =>
      'Tampilkan konten eksternal dalam saran';

  @override
  String get adminLibDateAddedSection => 'Perilaku tanggal ditambahkan';

  @override
  String get adminLibDateAddedLabel => 'Gunakan tanggal ditambahkan dari';

  @override
  String get adminLibDateAddedImport => 'Tanggal dipindai ke dalam pustaka';

  @override
  String get adminLibDateAddedFile => 'Tanggal berkas dibuat';

  @override
  String get adminLibMetadataTitle => 'Metadata dan Gambar';

  @override
  String get adminLibMetadataLangSection => 'Bahasa metadata pilihan';

  @override
  String get adminLibChaptersSection => 'Bab';

  @override
  String get adminLibDummyChapterDuration => 'Durasi bab bawaan (detik)';

  @override
  String get adminLibDummyChapterDurationHint =>
      'Durasi bab yang dibuat untuk media yang tidak memilikinya. Setel ke 0 untuk menonaktifkan.';

  @override
  String get adminLibChapterImageResolution => 'Resolusi gambar bab';

  @override
  String get adminLibNfoTitle => 'Pengaturan NFO';

  @override
  String get adminLibNfoHelp =>
      'Metadata NFO kompatibel dengan Kodi dan klien serupa. Pengaturan berlaku untuk semua pustaka yang menyimpan metadata NFO.';

  @override
  String get adminLibKodiUser =>
      'Pengguna yang data tontonannya disimpan dalam berkas NFO';

  @override
  String get adminLibSaveImagePaths =>
      'Simpan jalur gambar di dalam berkas NFO';

  @override
  String get adminLibPathSubstitution =>
      'Aktifkan substitusi jalur untuk jalur gambar NFO';

  @override
  String get adminLibExtraThumbs =>
      'Salin gambar extrafanart ke dalam folder extrathumbs';

  @override
  String get adminLibNone => 'Tidak ada';

  @override
  String adminLibRefreshDays(int days) {
    return '$days hari';
  }

  @override
  String get adminLibEmbeddedTitles => 'Gunakan judul tertanam';

  @override
  String get adminLibEmbeddedExtrasTitles =>
      'Gunakan judul tertanam untuk ekstra';

  @override
  String get adminLibEmbeddedEpisodeInfos =>
      'Gunakan informasi episode tertanam';

  @override
  String get adminLibAllowEmbeddedSubtitles => 'Izinkan subtitle tertanam';

  @override
  String get adminLibEmbeddedAllowAll => 'Izinkan semua';

  @override
  String get adminLibEmbeddedAllowText => 'Hanya teks';

  @override
  String get adminLibEmbeddedAllowImage => 'Hanya gambar';

  @override
  String get adminLibEmbeddedAllowNone => 'Tidak ada';

  @override
  String get adminLibSkipIfEmbeddedSubs =>
      'Lewati unduhan jika sudah ada subtitle tertanam';

  @override
  String get adminLibSkipIfAudioMatches =>
      'Lewati unduhan jika trek audio sesuai dengan bahasa unduhan';

  @override
  String get adminLibRequirePerfectMatch =>
      'Wajibkan kecocokan subtitle yang sempurna';

  @override
  String get adminLibSaveSubtitlesWithMedia =>
      'Simpan subtitle ke dalam folder media';

  @override
  String get adminLibChapterImageExtraction => 'Ekstrak gambar bab';

  @override
  String get adminLibChapterImagesDuringScan =>
      'Ekstrak gambar bab saat pemindaian pustaka';

  @override
  String get adminLibTrickplayExtraction =>
      'Aktifkan ekstraksi gambar Trickplay';

  @override
  String get adminLibTrickplayDuringScan =>
      'Ekstrak gambar Trickplay saat pemindaian pustaka';

  @override
  String get adminLibSaveTrickplayWithMedia =>
      'Simpan gambar Trickplay ke dalam folder media';

  @override
  String get adminLibAutomaticSeriesGrouping =>
      'Gabungkan otomatis serial yang tersebar di beberapa folder';

  @override
  String get adminLibSeasonZeroName => 'Nama tampilan musim nol';

  @override
  String get adminLibLufsScan =>
      'Aktifkan pemindaian LUFS untuk normalisasi audio';

  @override
  String get adminLibPreferNonstandardArtist =>
      'Utamakan tag artis non-standar';

  @override
  String get adminLibAutoAddToCollection =>
      'Tambahkan film ke koleksi secara otomatis';

  @override
  String get adminLibraryNameRequired => 'Nama pustaka wajib diisi';

  @override
  String adminLibraryCreateFailed(String error) {
    return 'Gagal membuat pustaka: $error';
  }

  @override
  String get adminLibraryName => 'Nama Pustaka';

  @override
  String get adminSelectedPaths => 'Path yang Dipilih:';

  @override
  String get adminNoPathsAdded =>
      'Belum ada path yang ditambahkan (dapat ditambahkan nanti)';

  @override
  String get adminCreateLibrary => 'Buat Pustaka';

  @override
  String get paths => 'Path:';

  @override
  String get adminDisableUser => 'Nonaktifkan Pengguna';

  @override
  String get adminEnableUser => 'Aktifkan Pengguna';

  @override
  String adminDisableUserConfirm(String name) {
    return 'Nonaktifkan $name? Mereka tidak akan dapat masuk.';
  }

  @override
  String adminEnableUserConfirm(String name) {
    return 'Aktifkan $name? Mereka akan dapat masuk lagi.';
  }

  @override
  String adminUserDisabled(String name) {
    return 'Pengguna \"$name\" dinonaktifkan';
  }

  @override
  String adminUserEnabled(String name) {
    return 'Pengguna \"$name\" diaktifkan';
  }

  @override
  String adminUserPolicyUpdateFailed(String error) {
    return 'Gagal memperbarui kebijakan pengguna: $error';
  }

  @override
  String get adminUsersLoadFailed => 'Gagal memuat pengguna';

  @override
  String get adminSearchUsers => 'Cari pengguna';

  @override
  String get adminEditUser => 'Edit Pengguna';

  @override
  String get adminAddUser => 'Tambah Pengguna';

  @override
  String adminUserCreateFailed(String error) {
    return 'Gagal membuat pengguna: $error';
  }

  @override
  String get adminCreateUser => 'Buat Pengguna';

  @override
  String get adminPasswordOptional => 'Kata sandi (opsional)';

  @override
  String get adminUsernameRequired => 'Nama pengguna tidak boleh kosong';

  @override
  String get adminNoProfileChanges =>
      'Tidak ada perubahan profil untuk disimpan';

  @override
  String get adminProfileSaved => 'Profil disimpan';

  @override
  String adminSaveFailed(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String get adminPermissionsSaved => 'Izin disimpan';

  @override
  String get adminPasswordsMismatch => 'Kata sandi tidak cocok';

  @override
  String adminFailed(String error) {
    return 'Gagal: $error';
  }

  @override
  String get adminUserLoadFailed => 'Gagal memuat pengguna';

  @override
  String get adminBackToUsers => 'Kembali ke Pengguna';

  @override
  String get adminSaveProfile => 'Simpan Profil';

  @override
  String get adminDeleteUser => 'Hapus Pengguna';

  @override
  String get admin => 'Admin';

  @override
  String get adminFullAccessWarning =>
      'Administrator memiliki akses penuh ke server. Berikan dengan hati-hati.';

  @override
  String get administrator => 'Administrator';

  @override
  String get adminHiddenUser => 'Pengguna tersembunyi';

  @override
  String get disabled => 'Dinonaktifkan';

  @override
  String get adminAllowMediaPlayback => 'Izinkan pemutaran media';

  @override
  String get adminAllowAudioTranscoding => 'Izinkan transcoding audio';

  @override
  String get adminAllowVideoTranscoding => 'Izinkan transcoding video';

  @override
  String get adminAllowRemuxing => 'Izinkan remuxing';

  @override
  String get adminForceRemoteTranscoding =>
      'Paksa transcoding sumber jarak jauh';

  @override
  String get adminAllowContentDeletion => 'Izinkan penghapusan konten';

  @override
  String get adminAllowContentDownloading => 'Izinkan pengunduhan konten';

  @override
  String get adminAllowPublicSharing => 'Izinkan berbagi publik';

  @override
  String get adminAllowRemoteControl =>
      'Izinkan kendali jarak jauh atas pengguna lain';

  @override
  String get adminAllowSharedDeviceControl =>
      'Izinkan kontrol perangkat bersama';

  @override
  String get adminAllowRemoteAccess => 'Izinkan akses jarak jauh';

  @override
  String get adminRemoteBitrateLimit => 'Batas bitrate klien jarak jauh (bps)';

  @override
  String get adminLeaveEmptyNoLimit => 'Biarkan kosong untuk tanpa batas';

  @override
  String get adminMaxActiveSessions => 'Maksimum sesi aktif';

  @override
  String get adminAllowLiveTvAccess => 'Izinkan akses TV Langsung';

  @override
  String get adminAllowLiveTvManagement => 'Izinkan pengelolaan TV Langsung';

  @override
  String get adminAllowCollectionManagement => 'Izinkan pengelolaan koleksi';

  @override
  String get adminAllowSubtitleManagement => 'Izinkan pengelolaan subtitle';

  @override
  String get adminAllowLyricManagement => 'Izinkan pengelolaan lirik';

  @override
  String get adminSavePermissions => 'Simpan Izin';

  @override
  String get adminEnableAllLibraryAccess => 'Aktifkan akses ke semua pustaka';

  @override
  String get adminSaveAccess => 'Simpan Akses';

  @override
  String get adminChangePassword => 'Ubah Kata Sandi';

  @override
  String get adminNewPassword => 'Kata Sandi Baru';

  @override
  String get adminConfirmPassword => 'Konfirmasi Kata Sandi';

  @override
  String get adminSetPassword => 'Tetapkan Kata Sandi';

  @override
  String get adminResetPassword => 'Reset Kata Sandi';

  @override
  String get adminPasswordReset => 'Kata sandi direset';

  @override
  String get adminPasswordUpdated => 'Kata sandi diperbarui';

  @override
  String get adminUserSettings => 'Pengaturan Pengguna';

  @override
  String get adminLibraryAccess => 'Akses Pustaka';

  @override
  String get adminDeviceAndChannelAccess => 'Akses Perangkat & Kanal';

  @override
  String get adminEnableAllDevices => 'Aktifkan akses ke semua perangkat';

  @override
  String get adminEnableAllChannels => 'Aktifkan akses ke semua kanal';

  @override
  String get adminParentalControl => 'Kontrol Orang Tua';

  @override
  String get adminMaxParentalRating =>
      'Rating orang tua maksimum yang diizinkan';

  @override
  String get adminMaxParentalRatingHint =>
      'Konten dengan rating lebih tinggi akan disembunyikan dari pengguna ini.';

  @override
  String get adminParentalRatingNone => 'Tidak ada';

  @override
  String get adminBlockUnratedItems =>
      'Blokir item tanpa informasi rating atau dengan rating yang tidak dikenali';

  @override
  String get adminUnratedBook => 'Buku';

  @override
  String get adminUnratedChannelContent => 'Kanal';

  @override
  String get adminUnratedLiveTvChannel => 'TV Langsung';

  @override
  String get adminUnratedMovie => 'Film';

  @override
  String get adminUnratedMusic => 'Musik';

  @override
  String get adminUnratedTrailer => 'Trailer';

  @override
  String get adminUnratedSeries => 'Serial';

  @override
  String get adminAccessSchedules => 'Jadwal Akses';

  @override
  String get adminAccessSchedulesHint =>
      'Izinkan akses hanya pada waktu terjadwal di bawah ini. Akses diizinkan sepanjang hari jika tidak ada jadwal yang disetel.';

  @override
  String get adminAddSchedule => 'Tambah Jadwal';

  @override
  String get adminScheduleDay => 'Hari';

  @override
  String get adminScheduleStart => 'Mulai';

  @override
  String get adminScheduleEnd => 'Selesai';

  @override
  String get adminDayEveryday => 'Setiap hari';

  @override
  String get adminDayWeekday => 'Hari kerja';

  @override
  String get adminDayWeekend => 'Akhir pekan';

  @override
  String get adminDaySunday => 'Minggu';

  @override
  String get adminDayMonday => 'Senin';

  @override
  String get adminDayTuesday => 'Selasa';

  @override
  String get adminDayWednesday => 'Rabu';

  @override
  String get adminDayThursday => 'Kamis';

  @override
  String get adminDayFriday => 'Jumat';

  @override
  String get adminDaySaturday => 'Sabtu';

  @override
  String get adminAllowedTags => 'Tag yang diizinkan';

  @override
  String get adminAllowedTagsHint =>
      'Hanya konten dengan tag ini yang ditampilkan. Kosongkan untuk mengizinkan semua.';

  @override
  String get adminBlockedTags => 'Tag yang diblokir';

  @override
  String get adminBlockedTagsHint =>
      'Konten dengan tag ini disembunyikan dari pengguna ini.';

  @override
  String get adminAddTag => 'Tambah tag';

  @override
  String get adminEnabledDevices => 'Perangkat yang diaktifkan';

  @override
  String get adminEnabledChannels => 'Kanal yang diaktifkan';

  @override
  String get adminAuthProvider => 'Penyedia autentikasi';

  @override
  String get adminPasswordResetProvider => 'Penyedia reset kata sandi';

  @override
  String get adminLoginAttemptsBeforeLockout =>
      'Jumlah maksimum percobaan masuk yang gagal sebelum penguncian';

  @override
  String get adminLoginAttemptsHint =>
      'Setel ke 0 untuk nilai bawaan, atau -1 untuk menonaktifkan penguncian.';

  @override
  String get adminSyncPlayAccess => 'Akses SyncPlay';

  @override
  String get adminSyncPlayCreateAndJoin =>
      'Izinkan membuat dan bergabung ke grup';

  @override
  String get adminSyncPlayJoin => 'Izinkan bergabung ke grup';

  @override
  String get adminSyncPlayNone => 'Tanpa akses';

  @override
  String get adminContentDeletionFolders => 'Izinkan penghapusan konten dari';

  @override
  String get adminResetPasswordWarning =>
      'Ini akan menghapus kata sandi. Pengguna akan dapat masuk tanpa kata sandi.';

  @override
  String adminServerReturnedHttp(int status) {
    return 'Server mengembalikan HTTP $status';
  }

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Apakah Anda yakin ingin menghapus $name?';
  }

  @override
  String adminUserDeleted(String name) {
    return 'Pengguna \"$name\" dihapus';
  }

  @override
  String adminUserDeleteFailed(String error) {
    return 'Gagal menghapus pengguna: $error';
  }

  @override
  String get adminCreateApiKey => 'Buat Kunci API';

  @override
  String get adminAppName => 'Nama aplikasi';

  @override
  String get adminApiKeyCreated => 'Kunci API Dibuat';

  @override
  String get adminApiKeyCreatedNoToken =>
      'Kunci berhasil dibuat. Server tidak mengembalikan token. Periksa kunci API server.';

  @override
  String get adminKeyCopied => 'Kunci disalin ke clipboard';

  @override
  String adminApiKeyCreateFailed(String error) {
    return 'Gagal membuat kunci: $error';
  }

  @override
  String get adminKeyTokenMissing =>
      'Token kunci tidak ada dalam respons server';

  @override
  String get adminRevokeApiKey => 'Cabut Kunci API';

  @override
  String adminRevokeKeyConfirm(String name) {
    return 'Cabut kunci untuk $name?';
  }

  @override
  String get adminApiKeyRevoked => 'Kunci API dicabut';

  @override
  String adminApiKeyRevokeFailed(String error) {
    return 'Gagal mencabut kunci: $error';
  }

  @override
  String get adminApiKeysLoadFailed => 'Gagal memuat kunci API';

  @override
  String get adminApiKeysTitle => 'Kunci API';

  @override
  String get adminCreateKey => 'Buat Kunci';

  @override
  String get adminNoApiKeys => 'Tidak ada kunci API yang ditemukan';

  @override
  String get adminUnknownApp => 'Aplikasi Tidak Diketahui';

  @override
  String adminApiKeyTokenCreated(String token, String created) {
    return 'Token: $token\nDibuat: $created';
  }

  @override
  String get adminBackupOptionsTitle => 'Buat Cadangan';

  @override
  String get adminBackupInclude =>
      'Pilih apa saja yang disertakan dalam cadangan.';

  @override
  String get adminBackupDatabase => 'Basis Data';

  @override
  String get adminBackupDatabaseAlways => 'Selalu disertakan';

  @override
  String get adminBackupMetadata => 'Metadata';

  @override
  String get adminBackupSubtitles => 'Subtitle';

  @override
  String get adminBackupTrickplay => 'Gambar Trickplay';

  @override
  String get adminCreatingBackup => 'Membuat cadangan...';

  @override
  String get adminBackupCreated => 'Cadangan berhasil dibuat';

  @override
  String adminBackupCreateFailed(String error) {
    return 'Gagal membuat cadangan: $error';
  }

  @override
  String get adminBackupPathMissing =>
      'Path cadangan tidak ada dalam respons server';

  @override
  String adminBackupManifest(String name) {
    return 'Manifest: $name';
  }

  @override
  String adminManifestLoadFailed(String error) {
    return 'Gagal memuat manifest: $error';
  }

  @override
  String get adminConfirmRestore => 'Konfirmasi Pemulihan';

  @override
  String get adminRestoringBackup => 'Memulihkan cadangan...';

  @override
  String adminRestoreFailed(String error) {
    return 'Gagal memulihkan cadangan: $error';
  }

  @override
  String get adminBackupsLoadFailed => 'Gagal memuat cadangan';

  @override
  String get adminCreateBackup => 'Buat Cadangan';

  @override
  String get adminNoBackups => 'Tidak ada cadangan yang ditemukan';

  @override
  String get adminViewDetails => 'Lihat Detail';

  @override
  String get restore => 'Pulihkan';

  @override
  String get adminLogsLoadFailed => 'Gagal memuat log server';

  @override
  String get adminNoLogFiles => 'Tidak ada file log yang ditemukan';

  @override
  String get adminLogCopied => 'Log disalin ke clipboard';

  @override
  String get adminSaveLogFile => 'Simpan file log';

  @override
  String adminSavedTo(String path) {
    return 'Disimpan ke $path';
  }

  @override
  String adminFileSaveFailed(String error) {
    return 'Gagal menyimpan file: $error';
  }

  @override
  String adminLogFileLoadFailed(String fileName) {
    return 'Gagal memuat $fileName';
  }

  @override
  String get adminSearchInLog => 'Cari di log';

  @override
  String get adminNoMatchingLines => 'Tidak ada baris yang cocok';

  @override
  String adminTasksLoadFailed(String error) {
    return 'Gagal memuat tugas: $error';
  }

  @override
  String get adminNoScheduledTasks =>
      'Tidak ada tugas terjadwal yang ditemukan';

  @override
  String get adminNoTasksMatchFilter =>
      'Tidak ada tugas yang cocok dengan filter saat ini';

  @override
  String adminTaskStartFailed(String error) {
    return 'Gagal memulai tugas: $error';
  }

  @override
  String adminTaskStopFailed(String error) {
    return 'Gagal menghentikan tugas: $error';
  }

  @override
  String adminTaskLoadFailed(String error) {
    return 'Gagal memuat tugas: $error';
  }

  @override
  String get adminRunNow => 'Jalankan Sekarang';

  @override
  String adminTriggerRemoveFailed(String error) {
    return 'Gagal menghapus pemicu: $error';
  }

  @override
  String adminTriggerAddFailed(String error) {
    return 'Gagal menambahkan pemicu: $error';
  }

  @override
  String get adminLastExecution => 'Eksekusi Terakhir';

  @override
  String get adminTriggers => 'Pemicu';

  @override
  String get adminAddTrigger => 'Tambah Pemicu';

  @override
  String get adminNoTriggers => 'Tidak ada pemicu yang dikonfigurasi';

  @override
  String get adminTriggerType => 'Tipe Pemicu';

  @override
  String get adminTimeLimit => 'Batas waktu (opsional)';

  @override
  String get adminNoLimit => 'Tanpa batas';

  @override
  String adminHours(String hours) {
    return '$hours jam';
  }

  @override
  String get adminDayOfWeek => 'Hari dalam seminggu';

  @override
  String get adminSearchPlugins => 'Cari plugin...';

  @override
  String adminPluginToggleFailed(String error) {
    return 'Gagal mengaktifkan/nonaktifkan plugin: $error';
  }

  @override
  String get adminUninstallPlugin => 'Copot Plugin';

  @override
  String adminUninstallPluginConfirm(String name) {
    return 'Apakah Anda yakin ingin mencopot \"$name\"?';
  }

  @override
  String adminPluginUninstallFailed(String error) {
    return 'Gagal mencopot plugin: $error';
  }

  @override
  String adminPackageInstallFailed(String error) {
    return 'Gagal menginstal paket: $error';
  }

  @override
  String adminPluginUpdateFailed(String error) {
    return 'Gagal menginstal pembaruan: $error';
  }

  @override
  String adminPluginsLoadFailed(String error) {
    return 'Gagal memuat plugin: $error';
  }

  @override
  String get adminNoPluginsMatchSearch =>
      'Tidak ada plugin yang cocok dengan pencarian Anda';

  @override
  String get adminNoPluginsInstalled => 'Tidak ada plugin yang terinstal';

  @override
  String adminInstallUpdate(String version) {
    return 'Instal pembaruan (v$version)';
  }

  @override
  String adminCatalogLoadFailed(String error) {
    return 'Gagal memuat katalog: $error';
  }

  @override
  String get adminNoPackagesMatchSearch =>
      'Tidak ada paket yang cocok dengan pencarian Anda';

  @override
  String get adminNoPackagesAvailable => 'Tidak ada paket yang tersedia';

  @override
  String get adminExperimentalIntegration => 'Integrasi Eksperimental';

  @override
  String get adminExperimentalWarning =>
      'Integrasi pengaturan plugin masih bersifat eksperimental. Beberapa halaman pengaturan mungkin tidak dirender dengan benar.';

  @override
  String get continueAction => 'Lanjutkan';

  @override
  String adminPluginRemoveAfterRestart(String name) {
    return '\"$name\" akan dihapus setelah server dimulai ulang';
  }

  @override
  String adminUninstallFailed(String error) {
    return 'Gagal mencopot: $error';
  }

  @override
  String adminPluginUpdating(String name, String version) {
    return 'Memperbarui \"$name\" ke v$version...';
  }

  @override
  String get adminMissingAuthToken =>
      'Tidak dapat membuka pengaturan: token autentikasi tidak ada.';

  @override
  String adminPluginLoadFailed(String error) {
    return 'Gagal memuat plugin: $error';
  }

  @override
  String get adminPluginNotFound => 'Plugin tidak ditemukan';

  @override
  String adminPluginVersion(String version) {
    return 'Versi $version';
  }

  @override
  String get adminEnablePlugin => 'Aktifkan Plugin';

  @override
  String get adminPluginSettingsPage => 'Halaman pengaturan plugin';

  @override
  String get adminRevisionHistory => 'Riwayat Revisi';

  @override
  String get adminNoChangelog => 'Tidak ada changelog yang tersedia.';

  @override
  String get adminRemoveRepository => 'Hapus Repositori';

  @override
  String adminRemoveRepositoryConfirm(String name) {
    return 'Apakah Anda yakin ingin menghapus \"$name\"?';
  }

  @override
  String adminRepositoriesSaveFailed(String error) {
    return 'Gagal menyimpan repositori: $error';
  }

  @override
  String adminRepositoriesLoadFailed(String error) {
    return 'Gagal memuat repositori: $error';
  }

  @override
  String get adminRepositoryNameHint => 'mis. Jellyfin Stable';

  @override
  String get adminRepositoryUrl => 'URL Repositori';

  @override
  String get adminAddEntry => 'Tambah entri';

  @override
  String get adminInvalidUrl => 'URL tidak valid';

  @override
  String adminPluginSettingsLoadFailed(String error) {
    return 'Tidak dapat memuat pengaturan plugin: $error';
  }

  @override
  String adminCouldNotOpenUrl(String uri) {
    return 'Tidak dapat membuka $uri';
  }

  @override
  String get adminOpenInBrowser => 'Buka di Browser';

  @override
  String get adminOpenExternally => 'Buka secara eksternal';

  @override
  String get adminGeneralSettings => 'Pengaturan Umum';

  @override
  String get adminServerName => 'Nama server';

  @override
  String get adminPreferredMetadataCountry => 'Negara metadata yang dipilih';

  @override
  String get adminCachePath => 'Path cache';

  @override
  String get adminMetadataPath => 'Path metadata';

  @override
  String get adminLibraryScanConcurrency => 'Konkruensi pemindaian pustaka';

  @override
  String get adminParallelImageEncodingLimit => 'Batas encoding gambar paralel';

  @override
  String get adminSlowResponseThreshold => 'Ambang respons lambat (ms)';

  @override
  String get adminBrandingSaved => 'Pengaturan branding disimpan';

  @override
  String get adminBrandingLoadFailed => 'Gagal memuat pengaturan branding';

  @override
  String get adminLoginDisclaimer => 'Disclaimer login';

  @override
  String get adminLoginDisclaimerHint =>
      'HTML ditampilkan di bawah formulir login';

  @override
  String get adminCustomCss => 'CSS Kustom';

  @override
  String get adminCustomCssHint => 'CSS kustom diterapkan ke antarmuka web';

  @override
  String get adminEnableSplashScreen => 'Aktifkan splash screen';

  @override
  String get adminStreamingSaved => 'Pengaturan streaming disimpan';

  @override
  String get adminStreamingLoadFailed => 'Gagal memuat pengaturan streaming';

  @override
  String get adminStreamingDescription =>
      'Tetapkan batas bitrate streaming global untuk koneksi jarak jauh.';

  @override
  String get adminRemoteBitrateLimitMbps =>
      'Batas bitrate klien jarak jauh (Mbps)';

  @override
  String get adminLeaveEmptyForUnlimited =>
      'Biarkan kosong atau 0 untuk tanpa batas';

  @override
  String get adminPlaybackSaved => 'Pengaturan pemutaran disimpan';

  @override
  String get adminPlaybackLoadFailed => 'Gagal memuat pengaturan pemutaran';

  @override
  String get adminPlaybackTranscoding => 'Pemutaran / Transcoding';

  @override
  String get adminHardwareAcceleration => 'Akselerasi perangkat keras';

  @override
  String get adminVaapiDevice => 'Perangkat VA-API';

  @override
  String get adminEnableHardwareEncoding => 'Aktifkan encoding perangkat keras';

  @override
  String get adminEnableHardwareDecoding =>
      'Aktifkan decoding perangkat keras untuk:';

  @override
  String get adminEncodingThreads => 'Thread encoding';

  @override
  String get adminAutomatic => '0 = otomatis';

  @override
  String get adminTranscodingTempPath => 'Path sementara transcoding';

  @override
  String get adminEnableFallbackFont => 'Aktifkan font fallback';

  @override
  String get adminFallbackFontPath => 'Path font fallback';

  @override
  String get adminAllowSegmentDeletion => 'Izinkan penghapusan segmen';

  @override
  String get adminSegmentKeepSeconds => 'Durasi simpan segmen (detik)';

  @override
  String get adminThrottleBuffering => 'Batasi buffering';

  @override
  String get adminTrickplaySaved => 'Pengaturan trickplay disimpan';

  @override
  String get adminTrickplayLoadFailed => 'Gagal memuat pengaturan trickplay';

  @override
  String get adminEnableHardwareAcceleration =>
      'Aktifkan akselerasi perangkat keras';

  @override
  String get adminEnableKeyFrameExtraction =>
      'Aktifkan ekstraksi key frame saja';

  @override
  String get adminKeyFrameSubtitle =>
      'Lebih cepat tetapi akurasinya lebih rendah';

  @override
  String get adminScanBehavior => 'Perilaku pemindaian';

  @override
  String get adminProcessPriority => 'Prioritas proses';

  @override
  String get adminImageSettings => 'Pengaturan Gambar';

  @override
  String get adminIntervalMs => 'Interval (md)';

  @override
  String get adminCaptureFrameSubtitle => 'Seberapa sering mengambil frame';

  @override
  String get adminWidthResolutions => 'Resolusi lebar';

  @override
  String get adminTileWidth => 'Lebar tile';

  @override
  String get adminTileHeight => 'Tinggi tile';

  @override
  String get adminQualitySubtitle =>
      'Nilai lebih rendah = kualitas lebih baik, file lebih besar';

  @override
  String get adminProcessThreads => 'Thread proses';

  @override
  String get adminResumeSaved => 'Pengaturan resume disimpan';

  @override
  String get adminResumeLoadFailed => 'Gagal memuat pengaturan resume';

  @override
  String get adminResumeDescription =>
      'Atur kapan konten harus ditandai sebagai diputar sebagian atau diputar penuh.';

  @override
  String get adminMinResumePercentage => 'Persentase minimum resume';

  @override
  String get adminMinResumeSubtitle =>
      'Konten harus diputar melewati persentase ini untuk menyimpan progres';

  @override
  String get adminMaxResumePercentage => 'Persentase maksimum resume';

  @override
  String get adminMaxResumeSubtitle =>
      'Konten dianggap selesai diputar setelah persentase ini';

  @override
  String get adminMinResumeDuration => 'Durasi minimum resume (detik)';

  @override
  String get adminMinResumeDurationSubtitle =>
      'Item yang lebih pendek dari ini tidak dapat dilanjutkan';

  @override
  String get audiobooks => 'Audiobook';

  @override
  String get adminMinAudiobookResume => 'Persentase minimum resume audiobook';

  @override
  String get adminMaxAudiobookResume => 'Persentase maksimum resume audiobook';

  @override
  String get adminNetworkingSaved =>
      'Pengaturan jaringan disimpan. Mungkin diperlukan restart server.';

  @override
  String get adminNetworkingLoadFailed => 'Gagal memuat pengaturan jaringan';

  @override
  String get adminNetworkingWarning =>
      'Perubahan pada pengaturan jaringan mungkin memerlukan restart server.';

  @override
  String get adminEnableRemoteAccess => 'Aktifkan akses jarak jauh';

  @override
  String get ports => 'Port';

  @override
  String get adminHttpPort => 'Port HTTP';

  @override
  String get adminHttpsPort => 'Port HTTPS';

  @override
  String get adminPublicHttpsPort => 'Port HTTPS publik';

  @override
  String get adminBaseUrl => 'URL dasar';

  @override
  String get adminBaseUrlHint => 'mis. /jellyfin';

  @override
  String get https => 'HTTPS';

  @override
  String get adminEnableHttps => 'Aktifkan HTTPS';

  @override
  String get adminLocalNetwork => 'Jaringan Lokal';

  @override
  String get adminLocalNetworkAddresses => 'Alamat jaringan lokal';

  @override
  String get adminKnownProxies => 'Proxy yang dikenal';

  @override
  String get adminRemoteIpFilter => 'Filter IP Jarak Jauh';

  @override
  String get adminRemoteIpFilterEntries => 'Filter IP jarak jauh';

  @override
  String get adminCertificatePath => 'Path sertifikat';

  @override
  String get whitelist => 'Daftar putih';

  @override
  String get blacklist => 'Daftar hitam';

  @override
  String get notSet => 'Tidak diatur';

  @override
  String get adminMetadataSaved => 'Metadata disimpan';

  @override
  String adminMetadataLoadFailed(String error) {
    return 'Gagal memuat metadata: $error';
  }

  @override
  String adminMetadataSaveFailed(String error) {
    return 'Gagal menyimpan metadata: $error';
  }

  @override
  String get adminRefreshMetadata => 'Segarkan Metadata';

  @override
  String get recursive => 'Rekursif';

  @override
  String get adminReplaceAllMetadata => 'Ganti semua metadata';

  @override
  String get adminReplaceAllImages => 'Ganti semua gambar';

  @override
  String get adminMetadataRefreshRequested => 'Penyegaran metadata diminta';

  @override
  String adminMetadataRefreshFailed(String error) {
    return 'Gagal menyegarkan metadata: $error';
  }

  @override
  String get adminNoRemoteMatches => 'Tidak ditemukan kecocokan jarak jauh';

  @override
  String get adminRemoteResults => 'Hasil Jarak Jauh';

  @override
  String get adminRemoteMetadataApplied => 'Metadata jarak jauh diterapkan';

  @override
  String adminRemoteSearchFailed(String error) {
    return 'Pencarian jarak jauh gagal: $error';
  }

  @override
  String get adminUpdateContentType => 'Perbarui Tipe Konten';

  @override
  String get adminContentType => 'Tipe konten';

  @override
  String get adminContentTypeUpdated => 'Tipe konten diperbarui';

  @override
  String adminContentTypeUpdateFailed(String error) {
    return 'Gagal memperbarui tipe konten: $error';
  }

  @override
  String get adminMetadataEditorLoadFailed => 'Gagal memuat editor metadata';

  @override
  String get adminNoPeopleEntries => 'Tidak ada entri orang';

  @override
  String get adminNoExternalIds => 'Tidak ada ID eksternal yang tersedia';

  @override
  String adminImageUpdated(String imageType) {
    return 'Gambar $imageType diperbarui';
  }

  @override
  String adminImageDownloadFailed(String error) {
    return 'Gagal mengunduh gambar: $error';
  }

  @override
  String get adminUnsupportedImageFormat => 'Format gambar tidak didukung';

  @override
  String get adminImageReadFailed => 'Gagal membaca gambar yang dipilih';

  @override
  String adminImageUploaded(String imageType) {
    return 'Gambar $imageType diunggah';
  }

  @override
  String adminImageUploadFailed(String error) {
    return 'Gagal mengunggah gambar: $error';
  }

  @override
  String adminDeleteImage(String imageType) {
    return 'Hapus gambar $imageType';
  }

  @override
  String adminImageDeleted(String imageType) {
    return 'Gambar $imageType dihapus';
  }

  @override
  String adminImageDeleteFailed(String error) {
    return 'Gagal menghapus gambar: $error';
  }

  @override
  String get adminAllProviders => 'Semua penyedia';

  @override
  String get adminNoRemoteImages =>
      'Tidak ada gambar jarak jauh yang ditemukan';

  @override
  String adminTunerDiscoveryFailed(String error) {
    return 'Penemuan tuner gagal: $error';
  }

  @override
  String get adminAddTuner => 'Tambah Tuner';

  @override
  String get adminEditTuner => 'Edit Tuner';

  @override
  String get adminTunerTypeM3u => 'Tuner M3U';

  @override
  String get adminTunerTypeHdHomerun => 'HDHomeRun';

  @override
  String get adminTunerFileOrUrl => 'Berkas atau URL';

  @override
  String get adminTunerIpAddress => 'Alamat IP tuner';

  @override
  String get adminTunerFriendlyName => 'Nama ramah';

  @override
  String get adminTunerUserAgent => 'User agent';

  @override
  String get adminTunerCount => 'Batas koneksi bersamaan';

  @override
  String get adminTunerCountHelp =>
      'Jumlah maksimum stream yang diizinkan tuner secara bersamaan. Setel ke 0 untuk tanpa batas.';

  @override
  String get adminTunerFallbackBitrate => 'Bitrate streaming maksimum cadangan';

  @override
  String get adminTunerImportFavoritesOnly => 'Impor hanya kanal favorit';

  @override
  String get adminTunerAllowHwTranscoding =>
      'Izinkan transcoding perangkat keras';

  @override
  String get adminTunerAllowFmp4 => 'Izinkan kontainer transcoding fMP4';

  @override
  String get adminTunerAllowStreamSharing => 'Izinkan berbagi stream';

  @override
  String get adminTunerEnableStreamLooping => 'Aktifkan pengulangan stream';

  @override
  String get adminTunerIgnoreDts => 'Abaikan DTS';

  @override
  String get adminTunerReadAtNativeFramerate =>
      'Baca masukan pada frame rate asli';

  @override
  String get adminEditProvider => 'Edit Penyedia';

  @override
  String get adminProviderXmltv => 'XMLTV';

  @override
  String get adminProviderSchedulesDirect => 'Schedules Direct';

  @override
  String get adminXmltvPath => 'Berkas atau URL';

  @override
  String get adminXmltvMoviePrefix => 'Prefiks film';

  @override
  String get adminXmltvMovieCategories => 'Kategori film';

  @override
  String get adminXmltvCategoriesHelp =>
      'Pisahkan beberapa kategori dengan garis vertikal.';

  @override
  String get adminXmltvKidsCategories => 'Kategori anak';

  @override
  String get adminXmltvNewsCategories => 'Kategori berita';

  @override
  String get adminXmltvSportsCategories => 'Kategori olahraga';

  @override
  String get adminSdUsername => 'Nama pengguna';

  @override
  String get adminSdPassword => 'Kata sandi';

  @override
  String get adminSdCountry => 'Negara';

  @override
  String get adminSdCountrySelect => 'Pilih negara';

  @override
  String get adminSdPostalCode => 'Kode pos';

  @override
  String get adminSdGetListings => 'Ambil daftar acara';

  @override
  String get adminSdListings => 'Daftar acara';

  @override
  String get adminEnableAllTuners => 'Aktifkan semua tuner';

  @override
  String get adminTunerType => 'Tipe Tuner';

  @override
  String get adminTunerAdded => 'Tuner ditambahkan';

  @override
  String adminTunerAddFailed(String error) {
    return 'Gagal menambahkan tuner: $error';
  }

  @override
  String get adminAddGuideProvider => 'Tambah Penyedia Panduan';

  @override
  String get adminProviderType => 'Tipe Penyedia';

  @override
  String get adminProviderAdded => 'Penyedia ditambahkan';

  @override
  String adminProviderAddFailed(String error) {
    return 'Gagal menambahkan penyedia: $error';
  }

  @override
  String adminTunerRemoveFailed(String error) {
    return 'Gagal menghapus tuner: $error';
  }

  @override
  String get adminTunerResetRequested => 'Reset tuner diminta';

  @override
  String adminTunerResetFailed(String error) {
    return 'Gagal mereset tuner: $error';
  }

  @override
  String get adminTunerResetNotSupported =>
      'Jenis tuner ini tidak mendukung pengaturan ulang.';

  @override
  String adminProviderRemoveFailed(String error) {
    return 'Gagal menghapus penyedia: $error';
  }

  @override
  String get adminRecordingSettings => 'Pengaturan Rekaman';

  @override
  String get adminPrePadding => 'Pra-padding (menit)';

  @override
  String get adminPostPadding => 'Pascapadding (menit)';

  @override
  String get adminRecordingPath => 'Path rekaman';

  @override
  String get adminSeriesRecordingPath => 'Path rekaman serial';

  @override
  String get adminMovieRecordingPath => 'Jalur rekaman film';

  @override
  String get adminGuideDays => 'Jumlah hari data panduan';

  @override
  String get adminGuideDaysAuto => 'Otomatis';

  @override
  String adminGuideDaysValue(int days) {
    return '$days hari';
  }

  @override
  String get adminRecordingPostProcessor => 'Jalur aplikasi pascaproses';

  @override
  String get adminRecordingPostProcessorArgs => 'Argumen pascaproses';

  @override
  String get adminSaveRecordingNfo => 'Simpan metadata NFO rekaman';

  @override
  String get adminSaveRecordingImages => 'Simpan gambar rekaman';

  @override
  String get adminLiveTvSectionTiming => 'Waktu';

  @override
  String get adminLiveTvSectionPaths => 'Jalur rekaman';

  @override
  String get adminLiveTvSectionPostProcessing => 'Pascaproses';

  @override
  String adminGuideDaysDisplay(String value) {
    return 'Data panduan: $value';
  }

  @override
  String get adminRecordingSettingsSaved => 'Pengaturan rekaman disimpan';

  @override
  String adminSettingsSaveFailed(String error) {
    return 'Gagal menyimpan pengaturan: $error';
  }

  @override
  String get adminSetChannelMappings => 'Atur Pemetaan Kanal';

  @override
  String get adminMappingJson => 'JSON Pemetaan';

  @override
  String get adminMappingJsonHint => 'Contoh: payload JSON pemetaan';

  @override
  String get adminChannelMappingsUpdated => 'Pemetaan kanal diperbarui';

  @override
  String adminMappingsUpdateFailed(String error) {
    return 'Gagal memperbarui pemetaan: $error';
  }

  @override
  String get adminLiveTvLoadFailed => 'Gagal memuat administrasi TV Langsung';

  @override
  String get adminTunerDevices => 'Perangkat Tuner';

  @override
  String get adminNoTunerHosts => 'Tidak ada host tuner yang dikonfigurasi';

  @override
  String get adminGuideProviders => 'Penyedia Panduan';

  @override
  String get adminRefreshGuideData => 'Segarkan Data Panduan';

  @override
  String get adminGuideRefreshStarted => 'Penyegaran data panduan dimulai';

  @override
  String get adminGuideRefreshUnavailable =>
      'Tugas penyegaran panduan tidak tersedia di server ini.';

  @override
  String get adminAddProvider => 'Tambah Penyedia';

  @override
  String get adminNoListingProviders =>
      'Tidak ada penyedia listing yang dikonfigurasi';

  @override
  String adminRecordingPathDisplay(String path) {
    return 'Path rekaman: $path';
  }

  @override
  String adminSeriesPathDisplay(String path) {
    return 'Path serial: $path';
  }

  @override
  String adminPrePaddingDisplay(int minutes) {
    return 'Pra-padding: $minutes menit';
  }

  @override
  String adminPostPaddingDisplay(int minutes) {
    return 'Pascapadding: $minutes menit';
  }

  @override
  String get adminTunerDiscovery => 'Penemuan Tuner';

  @override
  String get adminChannelMappings => 'Pemetaan Kanal';

  @override
  String get adminNoDiscoveredTuners => 'Belum ada tuner yang ditemukan';

  @override
  String get adminSettingsSaved => 'Pengaturan disimpan';

  @override
  String get adminBackupsNotAvailable =>
      'Cadangan tidak tersedia pada build server ini.';

  @override
  String get adminRestoreWarning1 =>
      'Pemulihan akan mengganti SEMUA data server saat ini dengan data cadangan.';

  @override
  String get adminRestoreWarning2 =>
      'Pengaturan server, pengguna, dan data pustaka saat ini akan ditimpa.';

  @override
  String get adminRestoreWarning3 =>
      'Server akan dimulai ulang setelah pemulihan.';

  @override
  String adminRestoreConfirmMessage(String name) {
    return 'Pulihkan cadangan $name sekarang?';
  }

  @override
  String get adminRestoreRequested =>
      'Permintaan pemulihan dikirim. Restart server dapat memutus sesi ini.';

  @override
  String get adminBackupsTitle => 'Cadangan';

  @override
  String get adminUnknownDate => 'Tanggal tidak diketahui';

  @override
  String get adminUnnamedBackup => 'Cadangan Tanpa Nama';

  @override
  String get adminLiveTvNotAvailable =>
      'Administrasi TV Langsung tidak tersedia pada build server ini.';

  @override
  String get adminLiveTvTitle => 'Administrasi TV Langsung';

  @override
  String get adminApply => 'Terapkan';

  @override
  String get adminNotSet => 'Tidak diatur';

  @override
  String get adminReset => 'Atur Ulang';

  @override
  String get adminLogsTitle => 'Log Server';

  @override
  String get adminLogsNewestFirst => 'Terbaru Dulu';

  @override
  String get adminLogsOldestFirst => 'Terlama Dulu';

  @override
  String get adminLogsJustNow => 'Baru saja';

  @override
  String adminLogsMinutesAgo(int minutes) {
    return '$minutes m lalu';
  }

  @override
  String adminLogsHoursAgo(int hours) {
    return '$hours jam lalu';
  }

  @override
  String adminLogsDaysAgo(int days) {
    return '$days h lalu';
  }

  @override
  String adminLogViewerLoadFailed(String fileName) {
    return 'Gagal memuat $fileName';
  }

  @override
  String adminLogViewerMatches(int count) {
    return '$count kecocokan';
  }

  @override
  String get adminLogViewerNoMatches => 'Tidak ada baris yang cocok';

  @override
  String get adminMetadataEditorTitle => 'Editor Metadata';

  @override
  String get adminMetadataIdentify => 'Identifikasi';

  @override
  String get adminMetadataType => 'Tipe';

  @override
  String get adminMetadataDetails => 'Detail';

  @override
  String get adminMetadataExternalIds => 'ID Eksternal';

  @override
  String get adminMetadataImages => 'Gambar';

  @override
  String get adminMetadataFieldTitle => 'Judul';

  @override
  String get adminMetadataFieldSortTitle => 'Judul urut';

  @override
  String get adminMetadataFieldOriginalTitle => 'Judul asli';

  @override
  String get adminMetadataFieldPremiereDate =>
      'Tanggal tayang perdana (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldEndDate => 'Tanggal berakhir (YYYY-MM-DD)';

  @override
  String get adminMetadataFieldProductionYear => 'Tahun produksi';

  @override
  String get adminMetadataFieldOfficialRating => 'Rating resmi';

  @override
  String get adminMetadataFieldCommunityRating => 'Rating komunitas';

  @override
  String get adminMetadataFieldCriticRating => 'Rating kritikus';

  @override
  String get adminMetadataFieldCustomRating => 'Custom rating';

  @override
  String get adminMetadataFieldTagline => 'Tagline';

  @override
  String get adminMetadataFieldOverview => 'Ikhtisar';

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
  String get adminMetadataGenres => 'Genre';

  @override
  String get adminMetadataTags => 'Tag';

  @override
  String get adminMetadataStudios => 'Studio';

  @override
  String get adminMetadataPeople => 'Orang';

  @override
  String get adminMetadataAddGenre => 'Tambah genre';

  @override
  String get adminMetadataAddTag => 'Tambah tag';

  @override
  String get adminMetadataAddStudio => 'Tambah studio';

  @override
  String get adminMetadataAddPerson => 'Tambah Orang';

  @override
  String get adminMetadataEditPerson => 'Edit Orang';

  @override
  String get adminMetadataRole => 'Peran';

  @override
  String get adminMetadataImagePrimary => 'Utama';

  @override
  String get adminMetadataImageBackdrop => 'Backdrop';

  @override
  String get adminMetadataImageLogo => 'Logo';

  @override
  String get adminMetadataImageBanner => 'Banner';

  @override
  String get adminMetadataImageThumb => 'Thumb';

  @override
  String get adminMetadataRecursive => 'Rekursif';

  @override
  String get adminMetadataProvider => 'Penyedia';

  @override
  String adminMetadataImageUpdated(String imageType) {
    return 'Gambar $imageType diperbarui';
  }

  @override
  String adminMetadataImageUploaded(String imageType) {
    return 'Gambar $imageType diunggah';
  }

  @override
  String adminMetadataImageDeleted(String imageType) {
    return 'Gambar $imageType dihapus';
  }

  @override
  String adminMetadataImageDownloadFailed(String error) {
    return 'Gagal mengunduh gambar: $error';
  }

  @override
  String get adminMetadataImageReadFailed =>
      'Gagal membaca gambar yang dipilih';

  @override
  String adminMetadataImageUploadFailed(String error) {
    return 'Gagal mengunggah gambar: $error';
  }

  @override
  String adminMetadataDeleteImageTitle(String imageType) {
    return 'Hapus gambar $imageType';
  }

  @override
  String get adminMetadataDeleteImageContent =>
      'Ini akan menghapus gambar saat ini dari item.';

  @override
  String adminMetadataImageDeleteFailed(String error) {
    return 'Gagal menghapus gambar: $error';
  }

  @override
  String adminMetadataChooseImage(String imageType) {
    return 'Pilih gambar $imageType';
  }

  @override
  String get adminMetadataUpload => 'Unggah';

  @override
  String get adminMetadataUpdate => 'Perbarui';

  @override
  String get adminMetadataRemoteImage => 'Gambar jarak jauh';

  @override
  String get adminPluginsInstalled => 'Terinstal';

  @override
  String get adminPluginsCatalog => 'Katalog';

  @override
  String get adminPluginsActive => 'Aktif';

  @override
  String get adminPluginsRestart => 'Mulai Ulang';

  @override
  String get adminPluginsRestartRequired => 'Restart required';

  @override
  String get adminPluginsNoSearchResults =>
      'Tidak ada plugin yang cocok dengan pencarian Anda';

  @override
  String get adminPluginsNoneInstalled => 'Tidak ada plugin yang terinstal';

  @override
  String get adminPluginsNoneActive => 'No active plugins';

  @override
  String get adminPluginsNoneRequireRestart =>
      'No plugins require a server restart';

  @override
  String adminPluginsUpdateAvailable(String version) {
    return 'Pembaruan tersedia: v$version';
  }

  @override
  String get adminPluginsUpdateAvailableGeneric => 'Pembaruan tersedia';

  @override
  String get adminPluginsPendingRemoval =>
      'Menunggu penghapusan setelah restart';

  @override
  String get adminPluginsChangesPending => 'Perubahan menunggu restart';

  @override
  String get adminPluginsEnable => 'Aktifkan';

  @override
  String get adminPluginsDisable => 'Nonaktifkan';

  @override
  String get adminPluginsInstallUpdate => 'Instal pembaruan';

  @override
  String adminPluginsInstallUpdateVersioned(String version) {
    return 'Instal pembaruan (v$version)';
  }

  @override
  String get adminPluginsCatalogNoSearchResults =>
      'Tidak ada paket yang cocok dengan pencarian Anda';

  @override
  String get adminPluginsCatalogEmpty => 'Tidak ada paket yang tersedia';

  @override
  String adminPluginsInstalling(String name) {
    return '\"$name\" sedang diinstal...';
  }

  @override
  String get adminPluginDetailExperimental => 'Integrasi Eksperimental';

  @override
  String get adminPluginDetailExperimentalContent =>
      'Integrasi pengaturan plugin masih bersifat eksperimental. Beberapa field atau tata letak mungkin belum dirender dengan benar.';

  @override
  String get adminPluginDetailToggle404 =>
      'Gagal mengaktifkan/nonaktifkan plugin. Server tidak dapat menemukan versi plugin ini. Coba segarkan plugin, lalu coba lagi.';

  @override
  String get adminPluginDetailToggleDioError =>
      'Gagal mengaktifkan/nonaktifkan plugin. Silakan periksa log server untuk detailnya.';

  @override
  String adminPluginDetailSettingsTitle(String name) {
    return 'Pengaturan $name';
  }

  @override
  String get adminPluginDetailDetails => 'Detail';

  @override
  String get adminPluginDetailDeveloper => 'Pengembang';

  @override
  String get adminPluginDetailRepository => 'Repositori';

  @override
  String get adminPluginDetailBundled => 'Bundel';

  @override
  String get adminPluginDetailEnablePlugin => 'Aktifkan Plugin';

  @override
  String get adminPluginDetailRestartRequired =>
      'Restart server diperlukan agar perubahan berlaku.';

  @override
  String get adminPluginDetailRemovalPending =>
      'Plugin ini akan dihapus setelah restart server.';

  @override
  String get adminPluginDetailMalfunctioned =>
      'Plugin ini mengalami malfungsi dan mungkin tidak berfungsi dengan benar.';

  @override
  String get adminPluginDetailNotSupported =>
      'Plugin ini tidak didukung oleh versi server saat ini.';

  @override
  String get adminPluginDetailSuperseded =>
      'Plugin ini telah digantikan oleh versi yang lebih baru.';

  @override
  String adminReposLoadFailed(String error) {
    return 'Gagal memuat repositori: $error';
  }

  @override
  String get adminReposRemoveTitle => 'Hapus Repositori';

  @override
  String adminReposRemoveConfirm(String name) {
    return 'Apakah Anda yakin ingin menghapus \"$name\"?';
  }

  @override
  String get adminReposRemove => 'Hapus';

  @override
  String adminReposSaveFailed(String error) {
    return 'Gagal menyimpan repositori: $error';
  }

  @override
  String get adminReposEmpty => 'Tidak ada repositori yang dikonfigurasi';

  @override
  String get adminReposEmptySubtitle =>
      'Tambahkan repositori untuk menelusuri plugin yang tersedia';

  @override
  String get adminReposUnnamed => '(tanpa nama)';

  @override
  String get adminReposEditTitle => 'Edit Repositori';

  @override
  String get adminReposAddTitle => 'Tambah Repositori';

  @override
  String get adminReposUrl => 'URL Repositori';

  @override
  String get adminReposNameHint => 'mis. Jellyfin Stable';

  @override
  String get adminPluginSettingsInvalidUrl => 'URL tidak valid';

  @override
  String get adminGeneralSettingsTitle => 'Pengaturan Umum';

  @override
  String get adminGeneralMetadataLanguage => 'Bahasa metadata yang dipilih';

  @override
  String get adminGeneralMetadataLanguageHint => 'mis. en, de, fr';

  @override
  String get adminGeneralMetadataCountry => 'Negara metadata yang dipilih';

  @override
  String get adminGeneralMetadataCountryHint => 'mis. US, DE, FR';

  @override
  String get adminGeneralLibraryScanConcurrency =>
      'Konkruensi pemindaian pustaka';

  @override
  String get adminGeneralImageEncodingLimit => 'Batas encoding gambar paralel';

  @override
  String get adminUnknownError => 'Kesalahan tidak diketahui';

  @override
  String get adminBrowse => 'Telusuri';

  @override
  String get adminCloseBrowser => 'Tutup browser';

  @override
  String get adminNetworkingTitle => 'Jaringan';

  @override
  String get adminNetworkingRestartWarning =>
      'Perubahan pada pengaturan jaringan mungkin memerlukan restart server.';

  @override
  String get adminNetworkingRemoteAccess => 'Aktifkan akses jarak jauh';

  @override
  String get adminNetworkingPorts => 'Port';

  @override
  String get adminNetworkingHttpPort => 'Port HTTP';

  @override
  String get adminNetworkingHttpsPort => 'Port HTTPS';

  @override
  String get adminNetworkingEnableHttps => 'Aktifkan HTTPS';

  @override
  String get adminNetworkingLocalNetwork => 'Jaringan Lokal';

  @override
  String get adminNetworkingLocalAddresses => 'Alamat jaringan lokal';

  @override
  String get adminNetworkingAddressHint => 'mis. 192.168.1.0/24';

  @override
  String get adminNetworkingKnownProxies => 'Proxy yang dikenal';

  @override
  String get adminNetworkingProxyHint => 'mis. 10.0.0.1';

  @override
  String get adminNetworkingWhitelist => 'Daftar putih';

  @override
  String get adminNetworkingBlacklist => 'Daftar hitam';

  @override
  String get adminNetworkingAddEntry => 'Tambah entri';

  @override
  String get adminBrandingTitle => 'Branding';

  @override
  String get adminBrandingLoginDisclaimer => 'Disclaimer login';

  @override
  String get adminBrandingLoginDisclaimerHint =>
      'HTML ditampilkan di bawah formulir login';

  @override
  String get adminBrandingCustomCss => 'CSS Kustom';

  @override
  String get adminBrandingCustomCssHint =>
      'CSS kustom diterapkan ke antarmuka web';

  @override
  String get adminBrandingEnableSplash => 'Aktifkan splash screen';

  @override
  String get adminBrandingSplashUpload => 'Unggah gambar';

  @override
  String get adminBrandingSplashUploaded => 'Splashscreen diperbarui';

  @override
  String get adminBrandingSplashUploadFailed => 'Gagal mengunggah splashscreen';

  @override
  String get adminBrandingSplashDeleted => 'Splashscreen dihapus';

  @override
  String get adminBrandingNoSplash => 'Tidak ada splashscreen kustom';

  @override
  String get adminPlaybackHwAccel => 'Akselerasi Perangkat Keras';

  @override
  String get adminPlaybackHwAccelLabel => 'Akselerasi perangkat keras';

  @override
  String get adminPlaybackEnableHwEncoding =>
      'Aktifkan encoding perangkat keras';

  @override
  String get adminPlaybackEnableHwDecoding =>
      'Aktifkan decoding perangkat keras untuk:';

  @override
  String get adminPlaybackQsvDevice => 'Perangkat QSV';

  @override
  String get adminPlaybackEnhancedNvdec =>
      'Aktifkan dekoder NVDEC yang disempurnakan';

  @override
  String get adminPlaybackPreferNativeDecoder =>
      'Utamakan dekoder perangkat keras asli sistem';

  @override
  String get adminPlaybackColorDepth =>
      'Kedalaman warna dekoding perangkat keras';

  @override
  String get adminPlaybackColorDepth10Hevc => 'Dekoding HEVC 10-bit';

  @override
  String get adminPlaybackColorDepth10Vp9 => 'Dekoding VP9 10-bit';

  @override
  String get adminPlaybackColorDepth10HevcRext => 'Dekoding HEVC RExt 8/10-bit';

  @override
  String get adminPlaybackColorDepth12HevcRext => 'Dekoding HEVC RExt 12-bit';

  @override
  String get adminPlaybackHwEncodingSection => 'Encoding perangkat keras';

  @override
  String get adminPlaybackAllowHevcEncoding => 'Izinkan encoding HEVC';

  @override
  String get adminPlaybackAllowAv1Encoding => 'Izinkan encoding AV1';

  @override
  String get adminPlaybackIntelLowPowerH264 =>
      'Aktifkan encoder Intel H.264 berdaya rendah';

  @override
  String get adminPlaybackIntelLowPowerHevc =>
      'Aktifkan encoder Intel HEVC berdaya rendah';

  @override
  String get adminPlaybackToneMapping => 'Tone Mapping';

  @override
  String get adminPlaybackEnableTonemapping => 'Aktifkan tone mapping';

  @override
  String get adminPlaybackEnableVppTonemapping => 'Aktifkan tone mapping VPP';

  @override
  String get adminPlaybackEnableVtTonemapping =>
      'Aktifkan tone mapping VideoToolbox';

  @override
  String get adminPlaybackTonemappingAlgorithm => 'Algoritme tone mapping';

  @override
  String get adminPlaybackTonemappingMode => 'Mode tone mapping';

  @override
  String get adminPlaybackTonemappingRange => 'Rentang tone mapping';

  @override
  String get adminPlaybackTonemappingDesat => 'Desaturasi tone mapping';

  @override
  String get adminPlaybackTonemappingPeak => 'Puncak tone mapping';

  @override
  String get adminPlaybackTonemappingParam => 'Parameter tone mapping';

  @override
  String get adminPlaybackVppTonemappingBrightness =>
      'Kecerahan tone mapping VPP';

  @override
  String get adminPlaybackVppTonemappingContrast => 'Kontras tone mapping VPP';

  @override
  String get adminPlaybackPresetsQuality => 'Preset & Kualitas';

  @override
  String get adminPlaybackEncoderPreset => 'Preset encoder';

  @override
  String get adminPlaybackH264Crf => 'CRF encoding H.264';

  @override
  String get adminPlaybackH265Crf => 'CRF encoding H.265 (HEVC)';

  @override
  String get adminPlaybackDeinterlaceMethod => 'Metode deinterlace';

  @override
  String get adminPlaybackDeinterlaceDoubleRate =>
      'Gandakan frame rate saat deinterlace';

  @override
  String get adminPlaybackAudioSection => 'Audio';

  @override
  String get adminPlaybackEnableAudioVbr => 'Aktifkan encoding audio VBR';

  @override
  String get adminPlaybackDownmixBoost => 'Penguatan downmix audio';

  @override
  String get adminPlaybackDownmixAlgorithm => 'Algoritme downmix stereo';

  @override
  String get adminPlaybackMaxMuxingQueue => 'Ukuran maksimum antrean muxing';

  @override
  String get adminPlaybackAutoOption => 'Otomatis';

  @override
  String get adminPlaybackEncoding => 'Encoding';

  @override
  String get adminPlaybackEncodingThreads => 'Thread encoding';

  @override
  String get adminPlaybackFallbackFont => 'Aktifkan font fallback';

  @override
  String get adminPlaybackFallbackFontPath => 'Path font fallback';

  @override
  String get adminPlaybackStreaming => 'Streaming';

  @override
  String get adminResumeVideo => 'Video';

  @override
  String get adminResumeAudiobooks => 'Audiobook';

  @override
  String get adminResumeMinAudiobookPct =>
      'Persentase minimum resume audiobook';

  @override
  String get adminResumeMaxAudiobookPct =>
      'Persentase maksimum resume audiobook';

  @override
  String get adminStreamingBitrateLimit =>
      'Batas bitrate klien jarak jauh (Mbps)';

  @override
  String get adminStreamingBitrateLimitHint =>
      'Biarkan kosong atau 0 untuk tanpa batas';

  @override
  String get adminTrickplayHwAccel => 'Aktifkan akselerasi perangkat keras';

  @override
  String get adminTrickplayHwEncoding => 'Aktifkan encoding perangkat keras';

  @override
  String get adminTrickplayKeyFrameOnly => 'Aktifkan ekstraksi key frame saja';

  @override
  String get adminTrickplayKeyFrameOnlySubtitle =>
      'Lebih cepat tetapi akurasinya lebih rendah';

  @override
  String get adminTrickplayNonBlocking => 'Non-Blokir';

  @override
  String get adminTrickplayBlocking => 'Blokir';

  @override
  String get adminTrickplayPriorityHigh => 'Tinggi';

  @override
  String get adminTrickplayPriorityAboveNormal => 'Di Atas Normal';

  @override
  String get adminTrickplayPriorityNormal => 'Normal';

  @override
  String get adminTrickplayPriorityBelowNormal => 'Di Bawah Normal';

  @override
  String get adminTrickplayPriorityIdle => 'Saat menganggur';

  @override
  String get adminTrickplayImageSettings => 'Pengaturan Gambar';

  @override
  String get adminTrickplayInterval => 'Interval (md)';

  @override
  String get adminTrickplayIntervalSubtitle =>
      'Seberapa sering mengambil frame';

  @override
  String get adminTrickplayWidthResolutionsHint =>
      'Lebar piksel dipisahkan koma (mis. 320)';

  @override
  String get adminTrickplayQuality => 'Kualitas';

  @override
  String get adminTrickplayQScale => 'Skala kualitas';

  @override
  String get adminTrickplayQScaleSubtitle =>
      'Nilai lebih rendah = kualitas lebih baik, file lebih besar';

  @override
  String get adminTrickplayJpegQuality => 'Kualitas JPEG';

  @override
  String get adminTrickplayProcessing => 'Pemrosesan';

  @override
  String get adminTasksEmpty => 'Tidak ada tugas terjadwal yang ditemukan';

  @override
  String get adminTasksNoFilterMatch =>
      'Tidak ada tugas yang cocok dengan filter saat ini';

  @override
  String get adminTaskCancelling => 'Membatalkan...';

  @override
  String get adminTaskRunning => 'Sedang berjalan...';

  @override
  String get adminTaskNeverRun => 'Tidak pernah dijalankan';

  @override
  String get adminTaskStop => 'Hentikan';

  @override
  String get adminRunningTasks => 'Tugas Berjalan';

  @override
  String get adminTaskRun => 'Jalankan';

  @override
  String get adminTaskDetailLastExecution => 'Eksekusi Terakhir';

  @override
  String get adminTaskDetailStarted => 'Dimulai';

  @override
  String get adminTaskDetailEnded => 'Berakhir';

  @override
  String get adminTaskDetailDuration => 'Durasi';

  @override
  String get adminTaskDetailErrorLabel => 'Kesalahan:';

  @override
  String adminTaskTriggerDaily(String time) {
    return 'Setiap hari pada $time';
  }

  @override
  String adminTaskTriggerWeekly(String day, String time) {
    return 'Setiap $day pada $time';
  }

  @override
  String adminTaskTriggerInterval(String duration) {
    return 'Setiap $duration';
  }

  @override
  String get adminTaskTriggerStartup => 'Saat aplikasi dimulai';

  @override
  String get adminTaskTriggerTypeDaily => 'Harian';

  @override
  String get adminTaskTriggerTypeWeekly => 'Mingguan';

  @override
  String get adminTaskTriggerTypeInterval => 'Pada interval tertentu';

  @override
  String get adminTaskTriggerIntervalLabel => 'Interval';

  @override
  String get adminTaskTriggerEveryHour => 'Setiap jam';

  @override
  String get adminTaskTriggerEvery6Hours => 'Setiap 6 jam';

  @override
  String get adminTaskTriggerEvery12Hours => 'Setiap 12 jam';

  @override
  String get adminTaskTriggerEvery24Hours => 'Setiap 24 jam';

  @override
  String get adminTaskTriggerEvery2Days => 'Setiap 2 hari';

  @override
  String adminTaskTriggerHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam',
      one: '1 jam',
    );
    return '$_temp0';
  }

  @override
  String get adminTaskTriggerTime => 'Waktu';

  @override
  String get adminTaskTriggerNoLimit => 'Tanpa batas';

  @override
  String get adminActivityJustNow => 'Baru saja';

  @override
  String get adminActivityLastHour => 'Satu jam terakhir';

  @override
  String get adminActivityToday => 'Hari ini';

  @override
  String get adminActivityYesterday => 'Kemarin';

  @override
  String get adminActivityOlder => 'Lebih lama';

  @override
  String adminActivityDaysAgo(int days) {
    return '$days h lalu';
  }

  @override
  String adminActivityHoursAgo(int hours) {
    return '$hours jam lalu';
  }

  @override
  String adminActivityMinutesAgo(int minutes) {
    return '$minutes m lalu';
  }

  @override
  String get adminActivityNow => 'sekarang';

  @override
  String adminActivityMinutesShort(int minutes) {
    return '$minutes m';
  }

  @override
  String adminActivityHoursShort(int hours) {
    return '$hours jam';
  }

  @override
  String adminActivityDaysShort(int days) {
    return '$days h';
  }

  @override
  String adminActivityDateShort(int month, int day) {
    return '$day/$month';
  }

  @override
  String get adminTrickplayDescription =>
      'Konfigurasikan pembuatan gambar trickplay untuk thumbnail pratinjau saat seek.';

  @override
  String get adminNetworkingPublicHttpsPort => 'Port HTTPS publik';

  @override
  String get adminNetworkingBaseUrl => 'URL dasar';

  @override
  String get adminNetworkingBaseUrlHint => 'mis. /jellyfin';

  @override
  String get adminNetworkingHttps => 'HTTPS';

  @override
  String get adminNetworkingPublicHttpPort => 'Port HTTP publik';

  @override
  String get adminNetworkingRequireHttps => 'Wajibkan HTTPS';

  @override
  String get adminNetworkingRequireHttpsHint =>
      'Alihkan semua permintaan jarak jauh ke HTTPS. Tidak berpengaruh jika server tidak memiliki sertifikat yang valid.';

  @override
  String get adminNetworkingCertPassword => 'Kata sandi sertifikat';

  @override
  String get adminNetworkingIpSettings => 'Pengaturan IP';

  @override
  String get adminNetworkingEnableIpv4 => 'Aktifkan IPv4';

  @override
  String get adminNetworkingEnableIpv6 => 'Aktifkan IPv6';

  @override
  String get adminNetworkingAutoDiscovery => 'Aktifkan pemetaan port otomatis';

  @override
  String get adminNetworkingLocalSubnets => 'Jaringan LAN';

  @override
  String get adminNetworkingLocalSubnetsHint =>
      'Daftar alamat IP atau subnet CIDR yang dianggap berada di jaringan lokal, dipisahkan dengan koma atau baris baru.';

  @override
  String get adminNetworkingPublishedUris => 'URI server yang dipublikasikan';

  @override
  String get adminNetworkingPublishedUriHint =>
      'Petakan subnet atau alamat ke URL yang dipublikasikan, mis. all=https://example.com';

  @override
  String get adminNetworkingCertPath => 'Path sertifikat';

  @override
  String get adminNetworkingRemoteIpFilter => 'Filter IP Jarak Jauh';

  @override
  String get adminNetworkingRemoteIpFilterLabel => 'Filter IP jarak jauh';

  @override
  String get adminPlaybackVaapiDevice => 'Perangkat VA-API';

  @override
  String get adminPlaybackAutomatic => '0 = otomatis';

  @override
  String get adminPlaybackTranscodeTempPath => 'Path sementara transcoding';

  @override
  String get adminPlaybackSegmentDeletion => 'Izinkan penghapusan segmen';

  @override
  String get adminPlaybackSegmentKeep => 'Durasi simpan segmen (detik)';

  @override
  String get adminPlaybackThrottleBuffering => 'Batasi buffering';

  @override
  String get adminPlaybackThrottleDelay => 'Jeda pembatasan (detik)';

  @override
  String get adminPlaybackEnableSubtitleExtraction =>
      'Izinkan ekstraksi subtitle secara langsung';

  @override
  String get adminResumeMinPct => 'Persentase minimum resume';

  @override
  String get adminResumeMinPctSubtitle =>
      'Konten harus diputar melewati persentase ini untuk menyimpan progres';

  @override
  String get adminResumeMaxPct => 'Persentase maksimum resume';

  @override
  String get adminResumeMaxPctSubtitle =>
      'Konten dianggap selesai diputar setelah persentase ini';

  @override
  String get adminResumeMinDuration => 'Durasi minimum resume (detik)';

  @override
  String get adminResumeMinDurationSubtitle =>
      'Item yang lebih pendek dari ini tidak dapat dilanjutkan';

  @override
  String get adminTrickplayScanBehavior => 'Perilaku pemindaian';

  @override
  String get adminTrickplayProcessPriority => 'Prioritas proses';

  @override
  String get adminTrickplayTileWidth => 'Lebar tile';

  @override
  String get adminTrickplayTileHeight => 'Tinggi tile';

  @override
  String get adminTrickplayProcessThreads => 'Thread proses';

  @override
  String get adminTrickplayWidthResolutions => 'Resolusi lebar';

  @override
  String get adminMetadataDefault => 'Bawaan';

  @override
  String get adminMetadataContentTypeUpdated => 'Tipe konten diperbarui';

  @override
  String adminMetadataContentTypeFailed(String error) {
    return 'Gagal memperbarui tipe konten: $error';
  }

  @override
  String get adminGeneralSlowResponseThreshold => 'Ambang respons lambat (md)';

  @override
  String get adminGeneralEnableSlowResponse =>
      'Aktifkan peringatan respons lambat';

  @override
  String get adminGeneralQuickConnect => 'Aktifkan Quick Connect';

  @override
  String get adminGeneralSectionServer => 'Server';

  @override
  String get adminGeneralSectionMetadata => 'Metadata';

  @override
  String get adminGeneralSectionPaths => 'Jalur';

  @override
  String get adminGeneralSectionPerformance => 'Performa';

  @override
  String get adminGeneralCachePath => 'Path cache';

  @override
  String get adminGeneralMetadataPath => 'Path metadata';

  @override
  String get adminGeneralServerName => 'Nama server';

  @override
  String get adminGeneralDisplayLanguage => 'Bahasa tampilan pilihan';

  @override
  String get adminSettingsLoadFailed => 'Gagal memuat pengaturan';

  @override
  String get adminDiscover => 'Temukan';

  @override
  String adminChannelMappingsUpdateFailed(String error) {
    return 'Gagal memperbarui pemetaan: $error';
  }

  @override
  String adminTimeLimitDuration(String duration) {
    return 'Batas waktu: $duration';
  }

  @override
  String get folders => 'Folder';

  @override
  String get libraries => 'Pustaka';

  @override
  String get syncPlay => 'SyncPlay';

  @override
  String get syncPlayDisabledTitle => 'SyncPlay dinonaktifkan';

  @override
  String get syncPlayDisabledMessage =>
      'Aktifkan SyncPlay di Pengaturan untuk menggunakan pemutaran tersinkronisasi.';

  @override
  String get syncPlayServerUnsupportedTitle => 'Server tidak didukung';

  @override
  String get syncPlayServerUnsupportedMessage =>
      'SyncPlay memerlukan server Jellyfin. Server saat ini tidak mendukungnya.';

  @override
  String get syncPlayGroupFallbackName => 'Grup SyncPlay';

  @override
  String get syncPlayGroupTooltip => 'grup SyncPlay';

  @override
  String syncPlayParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# peserta',
      one: '# peserta',
    );
    return '$_temp0';
  }

  @override
  String get syncPlayIgnoreWait => 'Abaikan tunggu';

  @override
  String get syncPlayIgnoreWaitSubtitle =>
      'Jangan menahan grup saat perangkat ini melakukan buffering';

  @override
  String get syncPlayContinueLocallyNoWait =>
      'Lanjutkan secara lokal tanpa menunggu anggota yang lambat';

  @override
  String get syncPlayRepeat => 'Ulangi';

  @override
  String get syncPlayRepeatOne => 'Satu';

  @override
  String get syncPlayShuffleModeShuffled => 'Diacak';

  @override
  String get syncPlayShuffleModeSorted => 'Diurutkan';

  @override
  String get syncPlaySyncCurrentQueue =>
      'Sinkronkan antrean pemutaran saat ini';

  @override
  String get syncPlaySyncCurrentQueueSubtitle =>
      'Ganti antrean grup dengan yang sedang diputar secara lokal';

  @override
  String get syncPlayLeaveGroup => 'Keluar dari grup';

  @override
  String get syncPlayGroupQueue => 'Antrean grup';

  @override
  String syncPlayQueueItemFallback(int index) {
    return 'Item $index';
  }

  @override
  String get syncPlayPlayNow => 'Putar sekarang';

  @override
  String get syncPlayCreateNewGroup => 'Buat grup baru';

  @override
  String get syncPlayGroupName => 'Nama grup';

  @override
  String get syncPlayDefaultGroupName => 'Grup SyncPlay Saya';

  @override
  String get syncPlayCreateGroup => 'Buat grup';

  @override
  String get syncPlayAvailableGroups => 'Grup yang tersedia';

  @override
  String get syncPlayNoGroupsAvailable => 'Tidak ada grup yang tersedia';

  @override
  String get syncPlayJoinGroupQuestion => 'Gabung ke grup SyncPlay?';

  @override
  String get syncPlayJoinGroupWarning =>
      'Bergabung ke grup SyncPlay dapat mengganti antrean pemutaran Anda saat ini. Lanjutkan?';

  @override
  String get syncPlayJoin => 'Gabung';

  @override
  String get syncPlayStateIdle => 'Diam';

  @override
  String get syncPlayStateWaiting => 'Menunggu';

  @override
  String get syncPlayStatePaused => 'Dijeda';

  @override
  String get syncPlayStatePlaying => 'Memutar';

  @override
  String syncPlayUserJoinedGroup(String userName) {
    return '$userName bergabung ke grup SyncPlay';
  }

  @override
  String syncPlayUserLeftGroup(String userName) {
    return '$userName keluar dari grup SyncPlay';
  }

  @override
  String get syncPlayAccessDeniedTitle => 'Akses SyncPlay ditolak';

  @override
  String get syncPlayAccessDeniedMessage =>
      'Anda tidak memiliki akses ke satu atau beberapa item di grup SyncPlay ini. Minta pemilik grup memeriksa izin pustaka atau pilih antrean lain.';

  @override
  String syncPlaySyncingPlaybackToGroup(String groupName) {
    return 'Menyinkronkan pemutaran ke $groupName';
  }

  @override
  String get voiceSearchUnavailable => 'Pencarian suara tidak tersedia.';

  @override
  String get dolbyVisionDirectPlayFailedTitle => 'Video Ini Gagal Dimulai';

  @override
  String get dolbyVisionDirectPlayFailedMessage =>
      'Video Dolby Vision ini gagal dimulai di perangkat ini. Coba lagi dengan versi yang dibuat untuk perangkat ini?';

  @override
  String get retryWithTranscode => 'Putar versi yang kompatibel';

  @override
  String get dolbyVisionNotSupportedTitle => 'Dolby Vision Tidak Didukung';

  @override
  String get dolbyVisionNotSupportedMessage =>
      'Perangkat ini tidak dapat menampilkan Dolby Vision secara langsung. Putar dalam HDR10, atau putar versi yang dibuat untuk perangkat ini.';

  @override
  String get rememberMyChoice => 'Ingat pilihan saya';

  @override
  String get playHdr10Fallback => 'Putar fallback HDR10';

  @override
  String get requestTranscode => 'Putar versi yang kompatibel';

  @override
  String integrationRowsDiscoveredCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# baris ditemukan',
      one: '# baris ditemukan',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Lihat Semua';

  @override
  String get noItems => 'Tidak ada item';

  @override
  String get switchUser => 'Ganti Pengguna';

  @override
  String get remoteControl => 'Kontrol Jarak Jauh';

  @override
  String get mediaBarLoading => 'Memuat bilah media...';

  @override
  String get mediaBarError => 'Gagal memuat bilah media';

  @override
  String get mediaBarCouldNotLoad => 'Featured titles couldn\'t be loaded.';

  @override
  String get offlineServerUnavailable =>
      'Terhubung ke internet, tetapi server saat ini tidak tersedia.';

  @override
  String get offlineNoInternet =>
      'Anda sedang offline. Hanya konten yang diunduh yang tersedia.';

  @override
  String get offlineFileNotAvailable => 'File tidak tersedia';

  @override
  String get offlineSwitchServer => 'Ganti Server';

  @override
  String get offlineSavedMedia => 'Media Tersimpan';

  @override
  String get offlineBannerTitle => 'Anda sedang offline';

  @override
  String get offlineBannerSubtitle => 'Menampilkan unduhan Anda';

  @override
  String get offlineBannerAction => 'Unduhan';

  @override
  String get serverUnreachableBannerTitle =>
      'Tidak dapat menjangkau server Anda';

  @override
  String get serverUnreachableBannerSubtitle =>
      'Memutar dari unduhan hingga server kembali tersedia';

  @override
  String get castGoogleCast => 'Google Cast';

  @override
  String get castAirPlay => 'AirPlay';

  @override
  String get castDlna => 'DLNA';

  @override
  String get castRemotePlayback => 'Pemutaran Jarak Jauh';

  @override
  String castControlFailed(String error) {
    return 'Kontrol cast gagal: $error';
  }

  @override
  String castKindControls(String kind) {
    return 'Kontrol $kind';
  }

  @override
  String get castDeviceVolume => 'Volume Perangkat';

  @override
  String get castVolumeUnavailable => 'Tidak tersedia';

  @override
  String castStopKind(String kind) {
    return 'Hentikan $kind';
  }

  @override
  String get audioLabel => 'Audio';

  @override
  String get subtitlesLabel => 'Subtitle';

  @override
  String get pinConfirmTitle => 'Konfirmasi PIN';

  @override
  String get pinSetTitle => 'Tetapkan PIN';

  @override
  String get pinEnterTitle => 'Masukkan PIN';

  @override
  String get pinReenterToConfirm => 'Masukkan ulang PIN Anda untuk konfirmasi';

  @override
  String pinEnterNDigit(int length) {
    return 'Masukkan PIN $length digit';
  }

  @override
  String pinEnterYourNDigit(int length) {
    return 'Masukkan PIN $length digit Anda';
  }

  @override
  String get pinIncorrect => 'PIN salah';

  @override
  String get pinTooManyTries => 'Too many wrong tries. Try again in a moment.';

  @override
  String get pinMismatch => 'PIN tidak cocok';

  @override
  String get pinForgot => 'Lupa PIN?';

  @override
  String get pinClear => 'Hapus';

  @override
  String get pinBackspace => 'Backspace';

  @override
  String get quickConnectAuthorized => 'Permintaan Quick Connect diotorisasi.';

  @override
  String get quickConnectInvalidOrExpired =>
      'Kode Quick Connect tidak valid atau kedaluwarsa.';

  @override
  String get quickConnectNotSupported =>
      'Quick Connect tidak didukung di server ini.';

  @override
  String get quickConnectAuthorizeFailed =>
      'Gagal mengotorisasi kode Quick Connect.';

  @override
  String get quickConnectDisabled =>
      'Quick Connect dinonaktifkan di server ini.';

  @override
  String get quickConnectForbidden =>
      'Akun Anda tidak dapat mengotorisasi permintaan Quick Connect ini.';

  @override
  String get quickConnectNotFound =>
      'Kode Quick Connect tidak ditemukan. Coba kode baru.';

  @override
  String quickConnectFailedWithMessage(String message) {
    return 'Quick Connect gagal: $message';
  }

  @override
  String get quickConnectEnterCode => 'Masukkan kode';

  @override
  String get quickConnectAuthorize => 'Otorisasi';

  @override
  String remoteCommandFailed(String error) {
    return 'Perintah gagal: $error';
  }

  @override
  String get remoteControlTitle => 'Kontrol Jarak Jauh';

  @override
  String get remoteFailedToLoadSessions => 'Gagal memuat sesi';

  @override
  String get remoteNoSessions => 'Tidak ada sesi yang dapat dikontrol';

  @override
  String get remoteStartPlayback => 'Mulai pemutaran di perangkat lain';

  @override
  String get unknownUser => 'Tidak diketahui';

  @override
  String get unknownItem => 'Tidak diketahui';

  @override
  String get remoteNothingPlaying => 'Tidak ada yang diputar pada sesi ini';

  @override
  String get castingStarted => 'Casting dimulai pada perangkat yang dipilih';

  @override
  String castingFailed(String error) {
    return 'Gagal memulai casting: $error';
  }

  @override
  String get castingDidNotWork =>
      'Playing on the other device didn\'t work. Try again in a moment.';

  @override
  String get castDeviceDidNotRespond =>
      'The other device didn\'t respond. Try again in a moment.';

  @override
  String get noRemoteDevices =>
      'Tidak ada perangkat pemutaran jarak jauh yang tersedia.';

  @override
  String get noRemoteDevicesIos =>
      'Tidak ada perangkat pemutaran jarak jauh yang tersedia.\n\nPada iOS, target AirPlay mungkin tidak tersedia di simulator.';

  @override
  String get trackActionPlayNext => 'Putar Berikutnya';

  @override
  String get trackActionAddToQueue => 'Tambahkan ke Antrean';

  @override
  String get trackActionAddToPlaylist => 'Tambahkan ke Playlist';

  @override
  String get trackActionCancelDownload => 'Batalkan Unduhan';

  @override
  String get trackActionDeleteFromPlaylist => 'Hapus dari Playlist';

  @override
  String get trackActionMoveUp => 'Naikkan';

  @override
  String get trackActionMoveDown => 'Turunkan';

  @override
  String get trackActionRemoveFromFavorites => 'Hapus dari Favorit';

  @override
  String get trackActionAddToFavorites => 'Tambahkan ke Favorit';

  @override
  String get trackActionGoToAlbum => 'Buka Album';

  @override
  String get trackActionGoToArtist => 'Buka Artis';

  @override
  String trackActionDownloading(String name) {
    return 'Mengunduh $name...';
  }

  @override
  String get trackActionDeletedFile => 'File unduhan dihapus';

  @override
  String get trackActionDeleteFileFailed =>
      'Tidak dapat menghapus file unduhan';

  @override
  String get shuffleBy => 'Acak Berdasarkan';

  @override
  String get shuffleSelectLibrary => 'Pilih Pustaka';

  @override
  String get shuffleSelectGenre => 'Pilih Genre';

  @override
  String get shuffleLibrary => 'Pustaka';

  @override
  String get shuffleGenre => 'Genre';

  @override
  String get shuffleNoLibraries => 'Tidak ada pustaka yang kompatibel.';

  @override
  String get shuffleNoGenres =>
      'Tidak ada genre yang ditemukan untuk mode acak ini.';

  @override
  String get posterDisplayTitle => 'Tampilan';

  @override
  String get posterImageType => 'Tipe Gambar';

  @override
  String get imageTypePoster => 'Poster';

  @override
  String get imageTypeThumbnail => 'Thumbnail';

  @override
  String get imageTypeBanner => 'Banner';

  @override
  String get playlistAddFailed => 'Gagal menambahkan ke playlist';

  @override
  String get playlistCreateFailed => 'Gagal membuat playlist';

  @override
  String get playlistNew => 'Playlist Baru';

  @override
  String get playlistCreate => 'Buat';

  @override
  String get playlistCreateNew => 'Buat Playlist Baru';

  @override
  String get playlistNoneFound => 'Tidak ada playlist yang ditemukan';

  @override
  String get addToPlaylist => 'Tambahkan ke Playlist';

  @override
  String get lyricsNotAvailable => 'Tidak ada lirik yang tersedia';

  @override
  String get upNext => 'Berikutnya';

  @override
  String get playNext => 'Putar Berikutnya';

  @override
  String get stillWatchingContent =>
      'Pemutaran telah dijeda. Apakah Anda masih menonton?';

  @override
  String get stillWatchingStop => 'Hentikan';

  @override
  String get stillWatchingContinue => 'Lanjutkan';

  @override
  String skipSegment(String segment) {
    return 'Lewati $segment';
  }

  @override
  String get liveTv => 'TV Langsung';

  @override
  String get continueWatchingAndNextUp => 'Lanjut Menonton & Berikutnya';

  @override
  String downloadingBatchProgress(int current, int total, String fileName) {
    return 'Mengunduh $current/$total — $fileName';
  }

  @override
  String downloadingFile(String fileName) {
    return 'Mengunduh $fileName';
  }

  @override
  String get nextEpisode => 'Episode Berikutnya';

  @override
  String get moreFromThisSeason => 'Lebih Banyak dari Musim Ini';

  @override
  String get playerTooltipPlaybackSpeed => 'Kecepatan pemutaran';

  @override
  String get playerTooltipCastControls => 'Kontrol cast';

  @override
  String get playerTooltipPlaybackQuality => 'Bitrate';

  @override
  String get playerTooltipEnterFullscreen => 'Masuk layar penuh';

  @override
  String get playerTooltipExitFullscreen => 'Keluar dari layar penuh';

  @override
  String get playerTooltipFloatOnTop => 'Tetap di atas';

  @override
  String get playerTooltipExitFloatOnTop => 'Nonaktifkan tetap di atas';

  @override
  String get playerTooltipLockLandscape => 'Kunci lanskap';

  @override
  String get playerTooltipUnlockOrientation => 'Izinkan rotasi';

  @override
  String get playerTooltipPrevious => 'Sebelumnya';

  @override
  String get playerTooltipSeekBack => 'Mundur';

  @override
  String get playerTooltipSeekForward => 'Maju';

  @override
  String get contextMenuMarkWatched => 'Tandai sebagai Ditonton';

  @override
  String get contextMenuMarkUnwatched => 'Tandai sebagai Belum Ditonton';

  @override
  String get contextMenuAddToFavorites => 'Tambahkan ke Favorit';

  @override
  String get contextMenuRemoveFromFavorites => 'Hapus dari Favorit';

  @override
  String get contextMenuGoToSeries => 'Buka Serial';

  @override
  String get contextMenuHideFromContinueWatching =>
      'Sembunyikan dari Lanjut Menonton';

  @override
  String get contextMenuHideFromNextUp => 'Sembunyikan dari Berikutnya';

  @override
  String get contextMenuRemoveFromHomeScreen => 'Remove from Home';

  @override
  String get contextMenuAddToCollection => 'Tambahkan ke Koleksi';

  @override
  String get settingsAdministrationSubtitle =>
      'Akses panel administrasi server';

  @override
  String get settingsAccountSecurity => 'Akun & Keamanan';

  @override
  String get settingsAccountSecuritySubtitle =>
      'Autentikasi, kode PIN, dan kontrol orang tua';

  @override
  String get settingsPersonalization => 'Personalisasi';

  @override
  String get settingsPersonalizationSubtitle =>
      'Tema, navigasi, baris beranda, dan visibilitas pustaka';

  @override
  String get settingsDynamicContent => 'Konten Dinamis';

  @override
  String get settingsDynamicContentSubtitle => 'Media Bar dan overlay visual';

  @override
  String get settingsPlaybackSyncplay => 'Pemutaran & SyncPlay';

  @override
  String get settingsPlaybackSyncplaySubtitle =>
      'Pengaturan audio/video, subtitle, unduhan, dan kontrol SyncPlay';

  @override
  String get settingsIntegrationsSubtitle =>
      'Sinkronisasi pengaturan, Jelajahi, rating, dan lainnya';

  @override
  String get settingsAboutSubtitle =>
      'Versi aplikasi, informasi hukum, dan kredit';

  @override
  String get settingsAuthenticationSection => 'AUTENTIKASI';

  @override
  String get settingsSortServersBy => 'Urutkan Server Berdasarkan';

  @override
  String get settingsLastUsed => 'Terakhir Digunakan';

  @override
  String get settingsAlphabetical => 'Alfabetis';

  @override
  String get settingsConnectionSection => 'KONEKSI';

  @override
  String get settingsAllowSelfSignedCerts =>
      'Izinkan sertifikat yang ditandatangani sendiri';

  @override
  String get settingsAllowSelfSignedCertsSubtitle =>
      'Percayai server yang menggunakan sertifikat TLS yang ditandatangani sendiri atau dari CA privat. Aktifkan hanya untuk server yang Anda kendalikan. Opsi ini menonaktifkan validasi sertifikat untuk semua koneksi.';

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
  String get settingsPrivacyAndSafetySection => 'PRIVASI & KEAMANAN';

  @override
  String get settingsBlockedRatings => 'Rating Diblokir';

  @override
  String get settingsGeneralStyle => 'Gaya Umum';

  @override
  String get settingsGeneralStyleSubtitle =>
      'Aksen tema, backdrop, indikator tontonan, dan musik tema';

  @override
  String get settingsDetailsScreen => 'Layar Detail';

  @override
  String get settingsDetailsScreenSubtitle =>
      'Gaya, blur latar belakang, dan perilaku tab';

  @override
  String get settingsHomePage => 'Halaman Beranda';

  @override
  String get settingsHomePageSubtitle =>
      'Bagian, tipe gambar, overlay, dan pratinjau media';

  @override
  String get settingsLibrariesSubtitle =>
      'Visibilitas pustaka, tampilan folder, dan perilaku multi-server';

  @override
  String get settingsTwentyFourHourClock => 'Jam 24';

  @override
  String get settingsTwentyFourHourClockSubtitle =>
      'Gunakan format waktu 24 jam di mana pun jam ditampilkan';

  @override
  String get settingsShowShuffleButtonInNavigation =>
      'Tampilkan tombol acak di bilah navigasi';

  @override
  String get settingsShowGenresButtonInNavigation =>
      'Tampilkan tombol genre di bilah navigasi';

  @override
  String get settingsShowFavoritesButtonInNavigation =>
      'Tampilkan tombol favorit di bilah navigasi';

  @override
  String get settingsShowLibrariesButtonInNavigation =>
      'Tampilkan tombol pustaka di bilah navigasi';

  @override
  String get settingsShowSeerrButtonInNavigation =>
      'Tampilkan tombol Jelajahi di bilah navigasi';

  @override
  String get settingsAlwaysExpandNavbarLabels =>
      'Selalu tampilkan label teks di bilah navigasi atas';

  @override
  String get settingsLibraryVisibilitySubtitle =>
      'Atur visibilitas halaman beranda per pustaka. Mulai ulang Moon TV agar perubahan berlaku.';

  @override
  String get settingsMediaBarAndLocalPreviews => 'Media Bar & Pratinjau Lokal';

  @override
  String get settingsVisualOverlays => 'Overlay Visual';

  @override
  String get settingsSeasonalSurprise => 'Kejutan Musiman';

  @override
  String get settingsMetadataAndRatings => 'Metadata & Rating';

  @override
  String get settingsPluginScreenDescription =>
      'Moonbase mendukung integrasi sisi server termasuk sumber rating tambahan, permintaan melalui Jelajahi, dan preferensi tersinkronisasi.';

  @override
  String get settingsOfflineDownloads => 'Unduhan Offline';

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
  String get settingsHigh => 'Tinggi';

  @override
  String get settingsLow => 'Rendah';

  @override
  String get settingsCustomPath => 'Path Kustom';

  @override
  String get settingsEnterDownloadFolderPath => 'Masukkan path folder unduhan';

  @override
  String get settingsConcurrentDownloads => 'Unduhan Bersamaan';

  @override
  String get settingsConcurrentDownloadsDescription =>
      'Jumlah maksimum item yang diunduh sekaligus.';

  @override
  String get settingsAppInfo => 'INFO APLIKASI';

  @override
  String get settingsJoinDiscord => 'Gabung Discord';

  @override
  String get settingsJoinDiscordSubtitle => 'Mengobrol dengan komunitas';

  @override
  String get settingsJoinTheDiscord => 'Gabung ke Discord';

  @override
  String get settingsSupportMoonfin => 'Dukung Moon TV';

  @override
  String get settingsSupportMoonfinSubtitle => 'Belikan kopi untuk pengembang';

  @override
  String get settingsLegal => 'HUKUM';

  @override
  String get settingsLicenses => 'Lisensi';

  @override
  String get settingsOpenSourceLicenseNotices =>
      'Pemberitahuan lisensi open source';

  @override
  String get settingsPrivacyPolicy => 'Kebijakan Privasi';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'Cara Moon TV menangani data Anda';

  @override
  String get privacyPolicyBody =>
      'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.';

  @override
  String get settingsCheckForUpdates => 'Periksa Pembaruan';

  @override
  String get settingsCheckForUpdatesSubtitle => 'Periksa rilis Moon TV terbaru';

  @override
  String get settingsPoweredByFlutter => 'Didukung oleh Flutter';

  @override
  String settingsLicenseNoticesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# pemberitahuan lisensi',
      one: '# pemberitahuan lisensi',
    );
    return '$_temp0';
  }

  @override
  String get settingsShuffleContentTypeFilter => 'Filter Tipe Konten Acak';

  @override
  String get settingsVideoPlaybackPreferences => 'Preferensi Pemutaran Video';

  @override
  String get settingsVideoPlaybackPreferencesSubtitle =>
      'Mesin video inti dan pengaturan kualitas streaming';

  @override
  String get settingsAudioPreferences => 'Preferensi Audio';

  @override
  String get settingsAudioPreferencesSubtitle =>
      'Track audio, pemrosesan, dan opsi passthrough';

  @override
  String get settingsAutomationAndQueue => 'Otomatisasi & Antrean';

  @override
  String get settingsAutomationAndQueueSubtitle =>
      'Pemutaran otomatis dan pengurutan';

  @override
  String get settingsOfflineDownloadsSubtitle =>
      'Kualitas unduhan, batas penyimpanan, dan ukuran antrean';

  @override
  String get settingsSyncplaySubtitle => 'Logika sinkronisasi untuk sesi grup';

  @override
  String get settingsAdvancedOptionsSubtitle =>
      'Fitur pemutar khusus. Gunakan dengan hati-hati, karena beberapa opsi dapat menyebabkan masalah pemutaran';

  @override
  String get settingsSkipIntrosAndOutros => 'Lewati Intro dan Outro?';

  @override
  String settingsMediaSegmentTypeAction(String segment) {
    return '$segment Segments';
  }

  @override
  String get settingsMediaSegmentCountdown => 'Hitung Mundur Segmen Media';

  @override
  String get settingsProgressBar => 'Bilah Progres';

  @override
  String get settingsTimer => 'Pengatur Waktu';

  @override
  String get settingsBoth => 'Keduanya';

  @override
  String get settingsNone => 'Tidak ada';

  @override
  String get settingsSkipButtonAutoHide => 'Auto Hide Skip Button';

  @override
  String get settingsSkipButtonAutoHideDescription =>
      'Automatically dismiss the skip intro and outro button after a few seconds.';

  @override
  String get settingsPromptUser => 'Minta Pengguna';

  @override
  String get settingsSkip => 'Lewati';

  @override
  String get settingsDoNothing => 'Jangan Lakukan Apa-apa';

  @override
  String get settingsMaxBitrateDescription =>
      'Batasi bitrate streaming. Konten di atas batas ini akan dikonversi agar sesuai.';

  @override
  String get settingsMaxResolutionDescription =>
      'Batasi resolusi maksimum yang akan diminta pemutar. Konten yang lebih tajam akan dikonversi turun ke resolusi ini.';

  @override
  String get settingsPlayerZoomDescription =>
      'Cara video diskalakan agar sesuai dengan layar.';

  @override
  String get settingsPlaybackEngineAndroidTv => 'Mesin Pemutaran (Android TV)';

  @override
  String get settingsPlaybackEngineAndroidTvDescription =>
      'Pilih mesin pemutaran default pada perangkat Android TV. Perubahan berlaku pada sesi pemutaran berikutnya.';

  @override
  String get settingsPlaybackEngineMedia3Recommended =>
      'Media3 (direkomendasikan)';

  @override
  String get settingsPlaybackEngineMpvLegacy => 'mpv (lawas)';

  @override
  String get settingsDolbyVisionFallback => 'Fallback Dolby Vision';

  @override
  String get settingsDolbyVisionFallbackDescription =>
      'Perilaku untuk judul Dolby Vision pada perangkat tanpa dekode Dolby Vision.';

  @override
  String get settingsAskEachTime => 'Tanya setiap kali';

  @override
  String get settingsPreferHdr10Fallback => 'Utamakan fallback HDR10';

  @override
  String get settingsPreferServerTranscode => 'Utamakan versi yang kompatibel';

  @override
  String get settingsDolbyVisionProfile7DirectPlay =>
      'Direct Play Dolby Vision Profile 7';

  @override
  String get settingsDolbyVisionProfile7DirectPlayDescription =>
      'Mengontrol apakah stream enhancement-layer Dolby Vision profile 7 harus diputar dengan direct play.';

  @override
  String get settingsAutoAftkrtEnabled => 'Otomatis (AFTKRT diaktifkan)';

  @override
  String get settingsEnabledOnThisDevice => 'Diaktifkan pada perangkat ini';

  @override
  String get settingsDisabledPreferTranscode =>
      'Dinonaktifkan (utamakan transcode)';

  @override
  String get settingsResumeRewindDescription =>
      'Saat melanjutkan pemutaran (dari Lanjut Menonton atau halaman item media), berapa detik yang harus dimundurkan?';

  @override
  String get settingsUnpauseRewindDescription =>
      'Saat melanjutkan pemutaran setelah menekan tombol jeda, berapa detik yang harus dimundurkan?';

  @override
  String get settingsSkipBackLengthDescription =>
      'Berapa detik untuk melompat mundur setelah menekan tombol rewind.';

  @override
  String get settingsOneSecond => '1 detik';

  @override
  String get settingsThreeSeconds => '3 detik';

  @override
  String get settingsFortyFiveSeconds => '45 detik';

  @override
  String get settingsSixtySeconds => '60 detik';

  @override
  String get settingsSkipForwardLengthDescription =>
      'Berapa detik untuk melompat maju setelah menekan tombol fast forward.';

  @override
  String get settingsBitstreamAc3ToExternalDecoder =>
      'Bitstream AC3 ke dekoder eksternal';

  @override
  String get settingsCinemaMode => 'Mode Sinema';

  @override
  String get settingsCinemaModeSubtitle =>
      'Putar trailer/preroll sebelum fitur utama';

  @override
  String get settingsCinemaModeEpisodes => 'Cinema Mode for episodes';

  @override
  String get settingsCinemaModeEpisodesSubtitle =>
      'Also play prerolls before TV episodes';

  @override
  String get settingsNextUpDisplayDescription =>
      'Extended menampilkan kartu penuh dengan artwork episode dan deskripsi. Minimal menampilkan overlay hitung mundur yang ringkas. Disabled menyembunyikan prompt sepenuhnya.';

  @override
  String get settingsShort => 'Pendek';

  @override
  String get settingsLong => 'Panjang';

  @override
  String get settingsVeryLong => 'Sangat Panjang';

  @override
  String get settingsVideoStartDelay => 'Penundaan Mulai Video';

  @override
  String get nextUpTimeoutNoCountdown => 'No countdown';

  @override
  String get settingsVideoStartDelaySubtitle =>
      'A film or episode waits this long before it starts, so a TV or sound system that is still switching on does not miss the opening. Live TV and music start at once.';

  @override
  String settingsMillisecondsValue(int value) {
    return '$value md';
  }

  @override
  String get settingsLiveTvDirect => 'TV Langsung Direct';

  @override
  String get settingsLiveTvDirectSubtitle =>
      'Aktifkan direct play untuk Live TV';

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
  String get settingsOpenGroups => 'Buka Grup';

  @override
  String get settingsOpenGroupsSubtitle =>
      'Buat, gabung, atau kelola grup SyncPlay';

  @override
  String get settingsSyncplayEnabled => 'SyncPlay Diaktifkan';

  @override
  String get settingsSyncplayEnabledSubtitle => 'Aktifkan fitur menonton grup';

  @override
  String get settingsSyncplayButton => 'Tombol SyncPlay';

  @override
  String get settingsSyncplayButtonSubtitle =>
      'Tampilkan tombol SyncPlay pada bilah navigasi';

  @override
  String get houseSyncButtonSetting => 'Sync screens button';

  @override
  String get houseSyncButtonSettingSubtitle =>
      'In the playback drawer: keep other screens in the house watching this with you.';

  @override
  String get settingsSyncplayAdvancedCorrection => 'Koreksi Lanjutan';

  @override
  String get settingsSyncplayAdvancedCorrectionSubtitle =>
      'Aktifkan logika sinkronisasi yang lebih terperinci';

  @override
  String get settingsSyncplaySyncCorrection => 'Koreksi Sinkronisasi';

  @override
  String get settingsSyncplaySyncCorrectionSubtitle =>
      'Sesuaikan pemutaran secara otomatis agar tetap sinkron';

  @override
  String get settingsSyncplaySpeedToSync => 'Kecepatan untuk Sinkronisasi';

  @override
  String get settingsSyncplaySpeedToSyncSubtitle =>
      'Gunakan penyesuaian kecepatan pemutaran untuk sinkronisasi';

  @override
  String get settingsSyncplaySkipToSync => 'Lewati untuk Sinkronisasi';

  @override
  String get settingsSyncplaySkipToSyncSubtitle =>
      'Gunakan seek untuk sinkronisasi';

  @override
  String get settingsSyncplayMinimumSpeedDelay => 'Penundaan Kecepatan Minimum';

  @override
  String get settingsSyncplayMaximumSpeedDelay =>
      'Penundaan Kecepatan Maksimum';

  @override
  String get settingsSyncplaySpeedDuration => 'Durasi Kecepatan';

  @override
  String get settingsSyncplayMinimumSkipDelay => 'Penundaan Lewati Minimum';

  @override
  String get settingsSyncplayExtraOffset => 'Offset Ekstra SyncPlay';

  @override
  String get onNow => 'Sedang Tayang';

  @override
  String get collections => 'Koleksi';

  @override
  String get lastPlayed => 'Terakhir Diputar';

  @override
  String libraryNameWithServer(String libraryName, String serverName) {
    return '$libraryName ($serverName)';
  }

  @override
  String latestLibraryName(String libraryName) {
    return 'Terbaru $libraryName';
  }

  @override
  String recentlyReleasedLibraryName(String libraryName) {
    return '$libraryName yang Baru Rilis';
  }

  @override
  String get autoplayNextEpisode => 'Putar Otomatis Episode Berikutnya';

  @override
  String get autoplayNextEpisodeSubtitle =>
      'Putar otomatis episode berikutnya jika tersedia.';

  @override
  String get skipSilenceTitle => 'Lewati keheningan';

  @override
  String get skipSilenceSubtitle =>
      'Lewati segmen audio hening secara otomatis saat didukung oleh stream.';

  @override
  String get allowExternalAudioEffectsTitle => 'Izinkan efek audio eksternal';

  @override
  String get allowExternalAudioEffectsSubtitle =>
      'Izinkan equalizer dan aplikasi efek (mis. Wavelet) terhubung ke sesi pemutaran Media3.';

  @override
  String get disableTunnelingTitle => 'Nonaktifkan tunneling';

  @override
  String get disableTunnelingSubtitle =>
      'Paksa pemutaran non-tunneled. Berguna pada perangkat dengan diskontinuitas audio/video tunneling.';

  @override
  String get enableTunnelingTitle => 'Aktifkan tunneling';

  @override
  String get enableTunnelingSubtitle =>
      'Lanjutan. Merutekan audio dan video melalui jalur perangkat keras yang terhubung. Nonaktif secara default karena menyebabkan dropout audio/video pada beberapa perangkat.';

  @override
  String get mapDolbyVisionP7Title => 'Petakan Dolby Vision profile 7 ke HEVC';

  @override
  String get mapDolbyVisionP7Subtitle =>
      'Putar stream Dolby Vision profile 7 sebagai HEVC yang kompatibel dengan HDR10 pada perangkat non-DV.';

  @override
  String get subtitlesUseEmbeddedStyles => 'Gunakan gaya subtitle tertanam';

  @override
  String get subtitlesUseEmbeddedStylesSubtitle =>
      'Terapkan warna, font, dan posisi yang tertanam di track subtitle. Nonaktifkan untuk menggunakan preferensi gaya caption Anda.';

  @override
  String get subtitlesUseEmbeddedFontSizes =>
      'Gunakan ukuran font subtitle tertanam';

  @override
  String get subtitlesUseEmbeddedFontSizesSubtitle =>
      'Terapkan petunjuk ukuran font yang tertanam di track subtitle. Nonaktifkan untuk menggunakan ukuran subtitle dari preferensi gaya Anda.';

  @override
  String get showMediaDetailsOnLibraryPage => 'Tampilkan Detail Media';

  @override
  String get showMediaDetailsOnLibraryPageDescription =>
      'Tampilkan detail item yang dipilih di bagian atas halaman Pustaka.';

  @override
  String get hideBackdropsInLibraries =>
      'Sembunyikan Backdrop saat Menjelajah?';

  @override
  String get useDetailedSubHeadings => 'Gunakan Subjudul Terperinci';

  @override
  String get useDetailedSubHeadingsDescription =>
      'Tampilkan subbaris terperinci atau minimal pada halaman Pustaka.';

  @override
  String get savedThemesDeleteDialogTitle => 'Hapus tema tersimpan?';

  @override
  String savedThemesDeleteDialogMessage(String themeName) {
    return 'Hapus \"$themeName\" dari cache perangkat ini?';
  }

  @override
  String get themeStore => 'Toko Tema';

  @override
  String get themeStoreSubtitle => 'Telusuri dan simpan tema komunitas';

  @override
  String get themeStoreDescription =>
      'Simpan tema untuk menggunakannya seperti tema tersimpan lainnya.';

  @override
  String get themeStoreEmpty => 'Tidak ada tema yang tersedia saat ini.';

  @override
  String get themeStoreLoadFailed =>
      'Tidak dapat memuat Toko Tema. Periksa koneksi Anda dan coba lagi.';

  @override
  String get themeStoreSave => 'Simpan';

  @override
  String get themeStoreSaveAndApply => 'Simpan & terapkan';

  @override
  String get themeStoreSaved => 'Tersimpan';

  @override
  String get themeStoreInvalidMessage => 'Tema ini tidak dapat dimuat.';

  @override
  String themeStoreSavedMessage(String themeName) {
    return '\"$themeName\" disimpan.';
  }

  @override
  String savedThemesDeletedMessage(String themeName) {
    return '\"$themeName\" dihapus dari perangkat ini.';
  }

  @override
  String savedThemesDeleteFailedMessage(String themeName) {
    return 'Tidak dapat menghapus \"$themeName\".';
  }

  @override
  String get savedThemesTitle => 'Tema tersimpan';

  @override
  String get savedThemesDescription =>
      'Ini adalah tema yang diunduh dari server saat ini. Menghapusnya hanya menghapus salinan lokal ini.';

  @override
  String get savedThemesEmpty =>
      'Tidak ada tema tersimpan yang ditemukan untuk server ini.';

  @override
  String savedThemesCurrentThemeId(String themeId) {
    return '$themeId -  Saat ini aktif';
  }

  @override
  String get savedThemesDeleteTooltip => 'Hapus tema tersimpan';

  @override
  String get savedThemesManageSubtitle =>
      'Kelola tema yang diunduh ke perangkat ini';

  @override
  String get themeEditor => 'Editor Tema';

  @override
  String get themeEditorSubtitle => 'Buka Editor Tema Moonfin di browser Anda';

  @override
  String get homeScreen => 'Layar Beranda';

  @override
  String get bottomBar => 'Bilah Bawah';

  @override
  String get homeRowsStyleClassic => 'Klasik';

  @override
  String get homeRowsStyleModern => 'Modern';

  @override
  String get homeRowsSection => 'Baris Beranda';

  @override
  String get homeRowDisplay => 'Tampilan Baris Beranda';

  @override
  String get homeRowSections => 'Bagian Baris Beranda';

  @override
  String get homeRowToggles => 'Toggle Baris Beranda';

  @override
  String get homeRowTogglesSubtitle =>
      'Aktifkan atau nonaktifkan berbagai kategori baris beranda';

  @override
  String get homeRowTogglesDescription =>
      'Aktifkan toggle berikut untuk menampilkan baris di Bagian Beranda.';

  @override
  String get rowsType => 'Tipe Baris';

  @override
  String get rowsTypeDescription =>
      'Klasik mempertahankan tipe gambar per baris dan overlay info. Modern menggunakan baris potret-ke-backdrop.';

  @override
  String get sortOrder => 'Sort Order';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get displayFavoritesRows => 'Tampilkan Baris Favorit';

  @override
  String get displayFavoritesRowsSubtitle =>
      'Tampilkan baris Film Favorit, Serial Favorit, dan baris favorit lainnya di Bagian Beranda.';

  @override
  String get favoritesRowSorting => 'Pengurutan Baris Favorit';

  @override
  String get favoritesRowSortingDescription =>
      'Urutkan baris Favorit berdasarkan tanggal ditambahkan, tanggal rilis, alfabetis, dan lainnya.';

  @override
  String get favoritesRowSortOrderDescription =>
      'Sort Favorites rows in ascending or descending order.';

  @override
  String get displayCollectionsRows => 'Tampilkan Baris Koleksi';

  @override
  String get displayCollectionsRowsSubtitle =>
      'Tampilkan baris Koleksi di Bagian Beranda.';

  @override
  String get collectionsRowSorting => 'Pengurutan Baris Koleksi';

  @override
  String get collectionsRowSortingDescription =>
      'Urutkan baris Koleksi berdasarkan tanggal ditambahkan, tanggal rilis, alfabetis, dan lainnya.';

  @override
  String get collectionsRowSortOrderDescription =>
      'Sort Collections rows in ascending or descending order.';

  @override
  String get collectionsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get collectionsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayGenresRows => 'Tampilkan Baris Genre';

  @override
  String get displayGenresRowsSubtitle =>
      'Tampilkan baris Genre di Bagian Beranda.';

  @override
  String get genresRowSorting => 'Pengurutan Baris Genre';

  @override
  String get genresRowSortingDescription =>
      'Urutkan baris Genre berdasarkan tanggal ditambahkan, tanggal rilis, alfabetis, dan lainnya.';

  @override
  String get genresRowSortOrderDescription =>
      'Sort Genres rows in ascending or descending order.';

  @override
  String get genresRowItems => 'Item Baris Genre';

  @override
  String get genresRowItemsDescription =>
      'Tampilkan Film, Serial, atau keduanya di baris Genre.';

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
  String get displayPlaylistsRows => 'Tampilkan Baris Playlist';

  @override
  String get displayPlaylistsRowsSubtitle =>
      'Tampilkan baris Playlist di Bagian Beranda.';

  @override
  String get playlistsRowSorting => 'Pengurutan Baris Playlist';

  @override
  String get playlistsRowSortingDescription =>
      'Urutkan baris Playlist berdasarkan tanggal ditambahkan, tanggal rilis, alfabetis, dan lainnya.';

  @override
  String get playlistsRowSortOrderDescription =>
      'Sort Playlist rows in ascending or descending order.';

  @override
  String get playlistsRowShowEpisodes => 'Show Individual Episodes';

  @override
  String get playlistsRowShowEpisodesSubtitle =>
      'Expand TV shows to display each episode separately.';

  @override
  String get displayAudioRows => 'Tampilkan Baris Audio';

  @override
  String get displayAudioRowsSubtitle =>
      'Tampilkan baris Audio di Bagian Beranda.';

  @override
  String get audioRowsSorting => 'Pengurutan Baris Audio';

  @override
  String get audioRowsSortingDescription =>
      'Urutkan baris Audio berdasarkan tanggal ditambahkan, tanggal rilis, alfabetis, dan lainnya.';

  @override
  String get audioRowsSortOrderDescription =>
      'Sort Audio rows in ascending or descending order.';

  @override
  String get audioPlaylists => 'Playlist Audio';

  @override
  String get appearance => 'Tampilan';

  @override
  String get layout => 'Tata Letak';

  @override
  String get theme => 'Tema';

  @override
  String get keyboard => 'Papan Ketik';

  @override
  String get navButtons => 'Tombol';

  @override
  String get rendering => 'Rendering';

  @override
  String get mpvConfiguration => 'Konfigurasi MPV';

  @override
  String get cardSize => 'Ukuran Tampilan Kartu Baris Beranda';

  @override
  String get externalPlayerApp => 'Aplikasi pemutar eksternal';

  @override
  String get externalPlayerAppDescription =>
      'Atur pemutar eksternal untuk mengaktifkan opsi putar dengan tekan lama';

  @override
  String get externalPlayerAskEachTimeSubtitle =>
      'Tampilkan pemilih aplikasi saat pemutaran dimulai.';

  @override
  String get loadingInstalledPlayers => 'Memuat pemutar yang terinstal...';

  @override
  String get connection => 'Koneksi';

  @override
  String get audioTranscodeTarget => 'Target Transcode Audio';

  @override
  String get passthrough => 'Passthrough';

  @override
  String get supportedOnThisDevice => 'Didukung pada perangkat ini';

  @override
  String get notSupportedOnThisDevice => 'Tidak Didukung pada perangkat ini';

  @override
  String get mediaPlayerBehavior => 'Perilaku Pemutar Media';

  @override
  String get playbackEnhancements => 'Peningkatan Pemutaran';

  @override
  String get alwaysOn => 'Selalu aktif.';

  @override
  String get replaceSkipOutroWithNextUpDisplay =>
      'Ganti Skip Outro dengan Tampilan Next Up';

  @override
  String get replaceSkipOutroWithNextUpDisplaySubtitle =>
      'Tampilkan overlay Next Up alih-alih tombol Skip Outro.';

  @override
  String get playerRouting => 'Perutean Pemutar';

  @override
  String get preferSoftwareDecoders => 'Utamakan dekoder perangkat lunak';

  @override
  String get preferSoftwareDecodersSubtitle =>
      'Gunakan FFmpeg (audio) dan libgav1 (AV1) sebelum dekoder perangkat keras. Nonaktifkan jika passthrough audio HDMI bermasalah.';

  @override
  String get useExternalPlayer => 'Selalu gunakan pemutar eksternal';

  @override
  String get useExternalPlayerSubtitle =>
      'Buka pemutaran video di aplikasi eksternal yang Anda pilih pada Android TV.';

  @override
  String get automaticQueuing => 'Pengantrean Otomatis';

  @override
  String get preferSdhSubtitles => 'Utamakan subtitle SDH';

  @override
  String get preferSdhSubtitlesSubtitle =>
      'Prioritaskan track subtitle SDH/CC saat memilih otomatis.';

  @override
  String get webDiagnostics => 'Diagnostik web';

  @override
  String get webDiagnosticsTitle => 'Diagnostik Web Moon TV';

  @override
  String get webDiagnosticsIntro =>
      'Gunakan halaman ini untuk mendiagnosis masalah konektivitas browser (CORS, mixed content, dan pengaturan discovery).';

  @override
  String get webDiagnosticsDetectedMixedContentFailure =>
      'Kegagalan Mixed Content Terdeteksi';

  @override
  String get webDiagnosticsDetectedCorsPreflightFailure =>
      'Kegagalan CORS/Preflight Terdeteksi';

  @override
  String get webDiagnosticsMixedContentFailureBody =>
      'Moon TV mendeteksi halaman HTTPS yang mencoba memanggil URL server HTTP. Browser memblokir permintaan ini sebelum mencapai server Anda.';

  @override
  String get webDiagnosticsCorsFailureBody =>
      'Moon TV mendeteksi kegagalan permintaan pada tingkat browser yang umumnya disebabkan oleh header CORS atau preflight yang tidak ada pada server media.';

  @override
  String webDiagnosticsTargetUrl(String url) {
    return 'URL Target: $url';
  }

  @override
  String webDiagnosticsDetail(String detail) {
    return 'Detail: $detail';
  }

  @override
  String get webDiagnosticsCurrentRuntimeContext => 'Konteks Runtime Saat Ini';

  @override
  String get webDiagnosticsOrigin => 'Origin';

  @override
  String get webDiagnosticsScheme => 'Skema';

  @override
  String get webDiagnosticsPluginMode => 'Mode Plugin';

  @override
  String get webDiagnosticsWebRtcScan => 'Pemindaian WebRTC';

  @override
  String get webDiagnosticsForcedServerUrl => 'URL Server Paksa';

  @override
  String get webDiagnosticsDefaultServerUrl => 'URL Server Default';

  @override
  String get webDiagnosticsDiscoveryProxyUrl => 'URL Proxy Discovery';

  @override
  String get notConfigured => 'tidak dikonfigurasi';

  @override
  String get webDiagnosticsMixedContent => 'Konten Campuran';

  @override
  String get webDiagnosticsMixedContentDetected =>
      'Halaman ini dimuat melalui HTTPS, tetapi satu atau lebih URL yang dikonfigurasi menggunakan HTTP. Browser memblokir halaman HTTPS untuk memanggil API HTTP.';

  @override
  String get webDiagnosticsMixedContentFix =>
      'Perbaikan: sajikan server media atau endpoint proxy Anda melalui HTTPS, atau muat Moon TV melalui HTTP hanya pada jaringan lokal tepercaya.';

  @override
  String get webDiagnosticsNoMixedContentDetected =>
      'Tidak ada konfigurasi mixed content yang jelas terdeteksi dari pengaturan runtime saat ini.';

  @override
  String get webDiagnosticsCorsChecklist => 'Daftar Periksa CORS';

  @override
  String get webDiagnosticsCorsChecklistItem1 =>
      '-  Izinkan origin browser di Access-Control-Allow-Origin.';

  @override
  String get webDiagnosticsCorsChecklistItem2 =>
      '-  Sertakan Authorization, X-Emby-Authorization, dan X-Emby-Token di Access-Control-Allow-Headers.';

  @override
  String get webDiagnosticsCorsChecklistItem3 =>
      '-  Ekspos Content-Range dan Accept-Ranges untuk perilaku streaming dan seek.';

  @override
  String get webDiagnosticsCorsChecklistItem4 =>
      '-  Kembalikan 204 untuk permintaan preflight OPTIONS.';

  @override
  String get webDiagnosticsHeaderSnippetTitle =>
      'Contoh Potongan Header (gaya nginx)';

  @override
  String get note => 'Catatan';

  @override
  String get webDiagnosticsNonWebNote =>
      'Rute diagnostik ini ditujukan untuk build web. Jika Anda melihat ini di platform lain, pemeriksaan ini mungkin tidak berlaku.';

  @override
  String get backToServerSelect => 'Kembali ke Pilih Server';

  @override
  String get signOutAllUsers => 'Keluar dari Semua Pengguna';

  @override
  String get voiceSearchPermissionPermanentlyDenied =>
      'Izin mikrofon ditolak secara permanen. Aktifkan di pengaturan sistem.';

  @override
  String get voiceSearchPermissionRequired =>
      'Izin mikrofon diperlukan untuk pencarian suara.';

  @override
  String get voiceSearchNoMatch => 'Tidak tertangkap. Coba lagi.';

  @override
  String get voiceSearchNoSpeechDetected => 'Tidak ada ucapan yang terdeteksi.';

  @override
  String get voiceSearchMicrophoneError => 'Kesalahan mikrofon.';

  @override
  String get voiceSearchNeedsInternet => 'Pencarian suara memerlukan internet.';

  @override
  String get voiceSearchServiceBusy => 'Layanan suara sedang sibuk. Coba lagi.';

  @override
  String get microphonePermissionPermanentlyDenied =>
      'Izin mikrofon ditolak secara permanen.';

  @override
  String get microphonePermissionDenied => 'Izin mikrofon ditolak.';

  @override
  String get speechRecognitionUnavailable =>
      'Pengenalan suara tidak tersedia di perangkat ini.';

  @override
  String get openIosRoutePicker => 'Buka pemilih rute iOS';

  @override
  String get airPlayRoutePickerUnavailable =>
      'Pemilih rute AirPlay tidak tersedia di perangkat ini.';

  @override
  String get videos => 'Video';

  @override
  String get trailers => 'Trailer';

  @override
  String get programs => 'Program';

  @override
  String get songs => 'Lagu';

  @override
  String get photoAlbums => 'Album Foto';

  @override
  String get photos => 'Foto';

  @override
  String get people => 'Orang';

  @override
  String get recentlyReleasedEpisodes => 'Episode yang Baru Dirilis';

  @override
  String get watchAgain => 'Tonton Lagi';

  @override
  String get guestAppearances => 'Penampilan Tamu';

  @override
  String get appearancesSeerr => 'Filmografi';

  @override
  String get crewContributionsSeerr => 'Kontribusi Kru';

  @override
  String get watchWithGroup => 'Tonton bersama grup';

  @override
  String get errors => 'Kesalahan';

  @override
  String get warnings => 'Peringatan';

  @override
  String get disk => 'Disk';

  @override
  String get openInBrowser => 'Buka di Browser';

  @override
  String get embeddedBrowserNotAvailable =>
      'Browser tertanam tidak tersedia di platform ini.';

  @override
  String get adminRestartServerConfirmation =>
      'Apakah Anda yakin ingin memulai ulang server?';

  @override
  String get adminShutdownServerConfirmation =>
      'Apakah Anda yakin ingin mematikan server? Anda harus menyalakannya kembali secara manual.';

  @override
  String get internal => 'Internal';

  @override
  String get idle => 'Diam';

  @override
  String get os => 'OS';

  @override
  String get adminNoUsersFound => 'Tidak ada pengguna yang ditemukan';

  @override
  String get adminNoUsersMatchSearch =>
      'Tidak ada pengguna yang cocok dengan pencarian Anda';

  @override
  String get adminNoDevicesFound => 'Tidak ada perangkat yang ditemukan';

  @override
  String get adminNoDevicesMatchCurrentFilters =>
      'Tidak ada perangkat yang cocok dengan filter saat ini';

  @override
  String get passwordSet => 'Kata sandi ditetapkan';

  @override
  String get noPasswordConfigured => 'Tidak ada kata sandi yang dikonfigurasi';

  @override
  String get remoteAccess => 'Akses Jarak Jauh';

  @override
  String get localOnly => 'Hanya Lokal';

  @override
  String get adminMediaAnalyticsLoadFailed => 'Gagal memuat analitik media';

  @override
  String get analyticsCombinedAcrossLibraries =>
      'Analitik gabungan di seluruh pustaka media.';

  @override
  String get analyticsTopArtists => 'Artis Teratas';

  @override
  String get analyticsTopAuthors => 'Penulis Teratas';

  @override
  String get analyticsTopContributors => 'Kontributor Teratas';

  @override
  String analyticsLibrariesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pustaka',
      one: '1 Pustaka',
    );
    return '$_temp0';
  }

  @override
  String get analyticsNoIndexedMediaTotals =>
      'Belum ada total media terindeks yang tersedia untuk pilihan ini.';

  @override
  String get analyticsLibraryDetails => 'Detail Pustaka';

  @override
  String get analyticsLibraryBreakdown => 'Rincian Pustaka';

  @override
  String get analyticsNoLibrariesAvailable =>
      'Tidak ada pustaka yang tersedia.';

  @override
  String get adminServerAdministrationTitle => 'Administrasi Server';

  @override
  String get adminServerPathData => 'Data';

  @override
  String get adminServerPathImageCache => 'Cache Gambar';

  @override
  String get adminServerPathCache => 'Cache';

  @override
  String get adminServerPathLogs => 'Log';

  @override
  String get adminServerPathMetadata => 'Metadata';

  @override
  String get adminServerPathTranscode => 'Transcode';

  @override
  String get adminServerPathWeb => 'Web';

  @override
  String get adminNoServerPathsReturned =>
      'Server ini tidak mengembalikan path server.';

  @override
  String adminPercentUsed(int percent) {
    return '$percent% terpakai';
  }

  @override
  String get userActivity => 'Aktivitas Pengguna';

  @override
  String get systemEvents => 'Peristiwa Sistem';

  @override
  String get needsAttention => 'Perlu Perhatian';

  @override
  String get adminDrawerSectionServer => 'Server';

  @override
  String get adminDrawerSectionPlayback => 'Pemutaran';

  @override
  String get adminDrawerSectionDevices => 'Perangkat';

  @override
  String get adminDrawerSectionAdvanced => 'Lanjutan';

  @override
  String get adminDrawerSectionPlugins => 'Plugin';

  @override
  String get adminDrawerSectionLiveTv => 'TV Langsung';

  @override
  String get homeVideos => 'Video Rumahan';

  @override
  String get mixedContent => 'Konten Campuran';

  @override
  String get homeVideosAndPhotos => 'Video Rumahan & Foto';

  @override
  String get mixedMoviesAndShows => 'Film & Acara Campuran';

  @override
  String get intelQuickSync => 'Intel Quick Sync';

  @override
  String get rockchipMpp => 'Rockchip MPP';

  @override
  String get dolbyVision => 'Dolby Vision';

  @override
  String get noRecordingsFound => 'Tidak ada rekaman yang ditemukan';

  @override
  String noImagePagesFoundInArchive(String extension) {
    return 'Tidak ada halaman gambar yang ditemukan di dalam arsip .$extension.';
  }

  @override
  String embeddedRendererFailed(int code, String description) {
    return 'Renderer tertanam gagal ($code): $description';
  }

  @override
  String epubRendererFailed(int code, String description) {
    return 'Renderer EPUB gagal ($code): $description';
  }

  @override
  String missingLocalFileForReader(String uri) {
    return 'File lokal untuk pembaca tidak ditemukan: $uri';
  }

  @override
  String httpStatusWhileOpeningBookData(int status, String uri) {
    return 'HTTP $status saat membuka data buku dari $uri';
  }

  @override
  String get noReadableBookEndpointAvailable =>
      'Tidak ada endpoint buku yang dapat dibaca';

  @override
  String unsupportedComicArchiveFormat(String extension) {
    return 'Format arsip komik tidak didukung: .$extension';
  }

  @override
  String get cbrExtractionPluginUnavailable =>
      'Plugin ekstraksi CBR tidak tersedia di platform ini.';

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
  String get failedToExtractCbrArchive => 'Gagal mengekstrak arsip .cbr.';

  @override
  String get cb7ExtractionUnavailable =>
      'Ekstraksi CB7 tidak tersedia di platform ini.';

  @override
  String get cb7ExtractionPluginUnavailable =>
      'Plugin ekstraksi CB7 tidak tersedia di platform ini.';

  @override
  String get closeGenrePanel => 'Tutup panel genre';

  @override
  String get loadingShuffle => 'Memuat acak...';

  @override
  String get libraryShuffleLabel => 'ACAK PUSTAKA';

  @override
  String get randomShuffleLabel => 'ACAK RANDUM';

  @override
  String get genresShuffleLabel => 'ACAK BERDASARKAN GENRE';

  @override
  String get autoHdrSwitching => 'Peralihan HDR Otomatis';

  @override
  String get autoHdrSwitchingDescription =>
      'Aktifkan HDR secara otomatis untuk pemutaran video HDR dan pulihkan mode tampilan saat keluar.';

  @override
  String get whenFullscreen => 'Saat layar penuh';

  @override
  String get changeArtwork => 'Ubah Artwork';

  @override
  String get missing => 'Tidak ada';

  @override
  String get transcodingLimits => 'Batas Transcoding';

  @override
  String get clearAllArtworkButton => 'Hapus semua artwork?';

  @override
  String get clearAllArtworkWarning =>
      'Apakah Anda yakin ingin menghapus semua artwork yang diunduh?';

  @override
  String get confirmClear => 'Konfirmasi Hapus';

  @override
  String confirmClearMessage(String itemType) {
    return 'Apakah Anda yakin ingin menghapus $itemType ini?';
  }

  @override
  String get uploadButton => 'Unggah?';

  @override
  String get resolutionLabel => 'Resolusi: ';

  @override
  String get onlyShowInterfaceLanguage =>
      'Tampilkan artwork hanya dalam bahasa antarmuka';

  @override
  String get confirmClearAll => 'Konfirmasi Hapus Semua';

  @override
  String get imageUploadSuccess => 'Gambar berhasil diunggah!';

  @override
  String imageUploadFailed(String error) {
    return 'Gagal mengunggah gambar: $error';
  }

  @override
  String imageDownloadFailed(String error) {
    return 'Gagal menetapkan gambar: $error';
  }

  @override
  String imageDeleteFailed(String error) {
    return 'Gagal menghapus gambar: $error';
  }

  @override
  String clearAllArtworkFailed(String error) {
    return 'Gagal menghapus semua artwork: $error';
  }

  @override
  String get yes => 'Ya';

  @override
  String get posterCategory => 'Poster';

  @override
  String get backdropsCategory => 'Backdrop';

  @override
  String get bannerCategory => 'Banner';

  @override
  String get logoCategory => 'Logo';

  @override
  String get thumbnailCategory => 'Thumbnail';

  @override
  String get artCategory => 'Art';

  @override
  String get discArtCategory => 'Gambar Cakram';

  @override
  String get screenshotCategory => 'Tangkapan Layar';

  @override
  String get boxCoverCategory => 'Sampul Kotak';

  @override
  String get boxRearCoverCategory => 'Sampul Belakang Kotak';

  @override
  String get menuArtCategory => 'Gambar Menu';

  @override
  String get confirmItemPoster => 'poster';

  @override
  String get confirmItemBackdrop => 'backdrop';

  @override
  String get confirmItemBanner => 'banner';

  @override
  String get confirmItemLogo => 'logo';

  @override
  String get confirmItemThumbnail => 'thumbnail';

  @override
  String get confirmItemArt => 'art';

  @override
  String get confirmItemDiscArt => 'gambar cakram';

  @override
  String get confirmItemScreenshot => 'tangkapan layar';

  @override
  String get confirmItemBoxCover => 'sampul kotak';

  @override
  String get confirmItemBoxRearCover => 'sampul belakang kotak';

  @override
  String get confirmItemMenuArt => 'gambar menu';

  @override
  String get resolutionAll => 'Semua';

  @override
  String get resolutionHigh => 'Tinggi (1080p+)';

  @override
  String get resolutionMedium => 'Sedang (720p)';

  @override
  String get resolutionLow => 'Rendah (<720p)';

  @override
  String get sources => 'Sumber';

  @override
  String get audiobookChapters => 'Bab';

  @override
  String get audiobookBookmarks => 'Markah';

  @override
  String get audiobookNotes => 'Catatan';

  @override
  String get audiobookQueue => 'Antrean';

  @override
  String get audiobookTimeline => 'Lini Masa';

  @override
  String get audiobookTimelineEmpty => 'Lini masa kosong';

  @override
  String get audiobookFocusedTimeline => 'Lini Masa Terfokus';

  @override
  String get audiobookExportBookmarks => 'Ekspor Markah';

  @override
  String get audiobookExportNotes => 'Ekspor Catatan';

  @override
  String get audiobookExportAll => 'Ekspor Semua';

  @override
  String audiobookExportSuccess(String path) {
    return 'Diekspor ke $path';
  }

  @override
  String audiobookExportFailed(String error) {
    return 'Ekspor gagal: $error';
  }

  @override
  String get audiobookExportDidNotWork =>
      'The export didn\'t work. Try again in a moment.';

  @override
  String get audiobookLyrics => 'Lirik';

  @override
  String get audiobookAddBookmark => 'Tambah markah';

  @override
  String get audiobookAddNote => 'Tambah catatan';

  @override
  String get audiobookEditNote => 'Edit catatan';

  @override
  String get audiobookNoteHint => 'Tulis catatan untuk momen ini';

  @override
  String get audiobookSleepTimer => 'Pengatur waktu tidur';

  @override
  String get audiobookSleepOff => 'Nonaktif';

  @override
  String get audiobookSleepEndOfChapter => 'Akhir bab';

  @override
  String get audiobookSleepCustom => 'Kustom';

  @override
  String audiobookSleepRemaining(String remaining) {
    return 'tersisa $remaining';
  }

  @override
  String audiobookSleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
      one: '1 mnt',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPlaybackSpeed => 'Kecepatan pemutaran';

  @override
  String get audiobookRemainingTime => 'Tersisa';

  @override
  String get audiobookElapsedTime => 'Berlalu';

  @override
  String audiobookSkipBackSeconds(int seconds) {
    return 'Mundur ${seconds}d';
  }

  @override
  String audiobookSkipForwardSeconds(int seconds) {
    return 'Maju ${seconds}d';
  }

  @override
  String get audiobookPreviousChapter => 'Bab sebelumnya';

  @override
  String get audiobookNextChapter => 'Bab berikutnya';

  @override
  String audiobookChapterIndicator(int current, int total) {
    return 'Bab $current dari $total';
  }

  @override
  String get audiobookNoChapters => 'Tidak ada bab';

  @override
  String get audiobookNoBookmarks => 'Belum ada markah';

  @override
  String get audiobookNoNotes => 'Belum ada catatan';

  @override
  String audiobookBookmarkAdded(String position) {
    return 'Markah ditambahkan pada $position';
  }

  @override
  String get audiobookSpeedReset => 'Atur ulang ke 1.0x';

  @override
  String audiobookSpeedCustomLabel(String value) {
    return '${value}x';
  }

  @override
  String get audiobookSave => 'Simpan';

  @override
  String get audiobookCancel => 'Batal';

  @override
  String get audiobookDelete => 'Hapus';

  @override
  String get subtitlePreferences => 'Preferensi Subtitle';

  @override
  String get subtitlePreferencesDescription =>
      'Ubah mode subtitle, bahasa bawaan, tampilan, dan opsi rendering.';

  @override
  String get subtitleRendering => 'Rendering Subtitle';

  @override
  String get displayOptions => 'Opsi Tampilan';

  @override
  String get releaseDateAscending => 'Tanggal Rilis (Menaik)';

  @override
  String get releaseDateDescending => 'Tanggal Rilis (Menurun)';

  @override
  String get groupContributions => 'Kelompokkan Kontribusi';

  @override
  String get groupMultipleRoles => 'Kelompokkan beberapa peran';

  @override
  String get libraryWriteAccessWarningTitle => 'Peringatan Akses Tulis Pustaka';

  @override
  String get libraryWriteAccessHowToFix => 'Cara memperbaikinya:';

  @override
  String get libraryWriteAccessFixSteps =>
      '1. Berikan izin tulis kepada pengguna layanan Jellyfin (mis. jellyfin atau PUID/PGID Docker) untuk folder pustaka media Anda di server.\n\n2. Atau, buka Dasbor Jellyfin -> Pustaka, edit pustaka ini, lalu nonaktifkan \'Simpan artwork ke dalam folder media\' agar artwork disimpan di basis data internal Jellyfin.';

  @override
  String get dismiss => 'Tutup';

  @override
  String libraryWriteAccessProactiveBody(
    String libraryName,
    String failedPath,
  ) {
    return 'Pustaka \'$libraryName\' Anda dikonfigurasi untuk menyimpan artwork langsung ke dalam folder media (opsi \'Simpan artwork ke dalam folder media\' aktif). Namun, Jellyfin telah menguji akses tulis dan tidak memiliki izin untuk menulis berkas ke direktori ini:\n\n$failedPath';
  }

  @override
  String get libraryWriteAccessReactiveBody =>
      'Sepertinya Jellyfin gagal memperbarui artwork. Pustaka Anda dikonfigurasi untuk menyimpan artwork langsung ke dalam folder media (opsi \'Simpan artwork ke dalam folder media\' aktif). Kesalahan ini biasanya terjadi ketika proses server Jellyfin tidak memiliki izin untuk menulis berkas ke direktori media Anda.';

  @override
  String get externalLists => 'Daftar Eksternal';

  @override
  String get replay => 'Putar Ulang';

  @override
  String get fileInformation => 'Informasi Berkas';

  @override
  String fileSizeFormat(Object size, Object format) {
    return 'Ukuran: $size  •  Format: $format';
  }

  @override
  String showAllAudioTracks(int count) {
    return 'Tampilkan Semua ($count) Trek Audio';
  }

  @override
  String showAllSubtitleTracks(int count) {
    return 'Tampilkan Semua ($count) Trek Subtitle';
  }

  @override
  String get checkingDirectPlay => 'Memeriksa kemampuan Direct Play...';

  @override
  String get directPlayCapabilityLabel => 'Kemampuan Direct Play: ';

  @override
  String get forced => 'Dipaksa';

  @override
  String get transcodeContainerNotSupported =>
      'Format kontainer tidak didukung oleh pemutar.';

  @override
  String get transcodeVideoCodecNotSupported => 'Codec video tidak didukung.';

  @override
  String get transcodeAudioCodecNotSupported => 'Codec audio tidak didukung.';

  @override
  String get transcodeSubtitleCodecNotSupported =>
      'Format subtitle tidak didukung (perlu dibakar ke gambar).';

  @override
  String get transcodeAudioProfileNotSupported =>
      'Profil audio tidak didukung.';

  @override
  String get transcodeVideoProfileNotSupported =>
      'Profil video tidak didukung.';

  @override
  String get transcodeVideoLevelNotSupported => 'Level video tidak didukung.';

  @override
  String get transcodeVideoResolutionNotSupported =>
      'Resolusi video tidak didukung oleh perangkat ini.';

  @override
  String get transcodeVideoBitDepthNotSupported =>
      'Kedalaman bit video tidak didukung.';

  @override
  String get transcodeVideoFramerateNotSupported =>
      'Frame rate video tidak didukung.';

  @override
  String get transcodeContainerBitrateExceedsLimit =>
      'Bitrate berkas melebihi batas streaming pemutar.';

  @override
  String get transcodeVideoBitrateExceedsLimit =>
      'Bitrate video melebihi batas streaming.';

  @override
  String get transcodeAudioBitrateExceedsLimit =>
      'Bitrate audio melebihi batas streaming.';

  @override
  String get transcodeAudioChannelsNotSupported =>
      'Jumlah kanal audio tidak didukung.';

  @override
  String get sortAlphabetical => 'Alfabetis';

  @override
  String get sortReleaseAscending => 'Urutan Rilis (Menaik)';

  @override
  String get sortReleaseDescending => 'Urutan Rilis (Menurun)';

  @override
  String get sortCustomDragDrop => 'Kustom (Seret dan Lepas)';

  @override
  String get playlistSortOptions => 'Opsi Urutan Playlist';

  @override
  String get resetSort => 'Atur Ulang Urutan';

  @override
  String rewatchSeasonEpisode(int season, int episode) {
    return 'Tonton Ulang S$season:E$episode';
  }

  @override
  String get rewatchPlaylist => 'Tonton Ulang Playlist';

  @override
  String get noSubtitlesFound => 'Subtitle tidak ditemukan.';

  @override
  String get adminControls => 'Kontrol Admin';

  @override
  String get impellerRendering => 'Mesin rendering (Impeller)';

  @override
  String get impellerRenderingSubtitle =>
      'Impeller adalah perender GPU modern dari Flutter untuk animasi yang lebih mulus dan minim patah-patah. Pada sebagian TV box dan GPU lama, Impeller dapat menyebabkan gangguan tampilan atau video hitam; matikan jika Anda mengalaminya. Otomatis memilih nilai bawaan terbaik untuk perangkat Anda. Mulai ulang Moon TV untuk menerapkannya.';

  @override
  String get impellerAuto => 'Otomatis';

  @override
  String get impellerOn => 'Aktif';

  @override
  String get impellerOff => 'Nonaktif';

  @override
  String get impellerRestartTitle => 'Perlu dimulai ulang';

  @override
  String get impellerRestartMessage =>
      'Moon TV perlu dimulai ulang untuk mengubah mesin rendering. Tutup aplikasi sekarang, lalu buka kembali untuk menerapkannya.';

  @override
  String get impellerCloseNow => 'Tutup aplikasi sekarang';

  @override
  String get adminRefreshLibrary => 'Segarkan Pustaka';

  @override
  String get adminRefreshAllLibraries => 'Segarkan Semua Pustaka';

  @override
  String get adminRepoSortDateOldest => 'Tanggal Ditambahkan (Terlama Dulu)';

  @override
  String get adminRepoSortDateNewest => 'Tanggal Ditambahkan (Terbaru Dulu)';

  @override
  String get adminRepoSortNameAsc => 'Alfabetis (A ke Z)';

  @override
  String get adminRepoSortNameDesc => 'Alfabetis (Z ke A)';

  @override
  String adminAnalyticsLoadingProgress(int percentage) {
    return 'Memuat Analitik Server... $percentage%';
  }

  @override
  String get adminLibChapterImageResolutionMatchSource =>
      'Samakan dengan sumber';

  @override
  String get imdbTop250Movies => 'IMDb Top 250 Film';

  @override
  String get imdbTop250TvShows => 'IMDb Top 250 Serial TV';

  @override
  String get imdbMostPopularMovies => 'Film Terpopuler IMDb';

  @override
  String get imdbMostPopularTvShows => 'Serial TV Terpopuler IMDb';

  @override
  String get imdbLowestRatedMovies => 'Film dengan Rating Terendah IMDb';

  @override
  String get imdbTopEnglishMovies =>
      'Film Berbahasa Inggris dengan Rating Tertinggi IMDb';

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
