import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_be.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_cy.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_eo.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gl.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mk.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mn.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_si.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tl.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ug.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_yue.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('af'),
    Locale('ar'),
    Locale('be'),
    Locale('bg'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('cy'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('en', 'GB'),
    Locale('eo'),
    Locale('es'),
    Locale('es', '419'),
    Locale('es', 'AR'),
    Locale('es', 'DO'),
    Locale('es', 'MX'),
    Locale('et'),
    Locale('fa'),
    Locale('fi'),
    Locale('fr'),
    Locale('gl'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('kk'),
    Locale('kn'),
    Locale('ko'),
    Locale('lt'),
    Locale('lv'),
    Locale('mk'),
    Locale('ml'),
    Locale('mn'),
    Locale('nb'),
    Locale('nl'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('pt', 'PT'),
    Locale('ro'),
    Locale('ru'),
    Locale('si'),
    Locale('sk'),
    Locale('sl'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('sw'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tl'),
    Locale('tr'),
    Locale('ug'),
    Locale('uk'),
    Locale('vi'),
    Locale('yue'),
    Locale('yue', 'CN'),
    Locale('yue', 'HK'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// The application title
  ///
  /// In en, this message translates to:
  /// **'Moon TV'**
  String get appTitle;

  /// Section header for account preferences settings
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT PREFERENCES'**
  String get accountPreferences;

  /// Label for the app interface language setting
  ///
  /// In en, this message translates to:
  /// **'Interface Language'**
  String get interfaceLanguage;

  /// Label for using the system default language in settings
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemLanguageDefault;

  /// Sign in heading and button label
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// Label indicating a section or category is empty
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get empty;

  /// Subtitle showing which server the user is connecting to
  ///
  /// In en, this message translates to:
  /// **'Connecting to {serverName}'**
  String connectingToServer(String serverName);

  /// Quick Connect toggle button label
  ///
  /// In en, this message translates to:
  /// **'Quick Connect'**
  String get quickConnect;

  /// Password field label and toggle button
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Username field label
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// Email field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Instruction text for Quick Connect code entry
  ///
  /// In en, this message translates to:
  /// **'Enter this code on your server\'s web dashboard:'**
  String get quickConnectInstruction;

  /// Quick Connect polling status text
  ///
  /// In en, this message translates to:
  /// **'Waiting for authorization...'**
  String get waitingForAuthorization;

  /// Back button label
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Error message when server cannot be reached
  ///
  /// In en, this message translates to:
  /// **'Server is unavailable'**
  String get serverUnavailable;

  /// Generic login failure message
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// Quick Connect generic error message
  ///
  /// In en, this message translates to:
  /// **'QuickConnect unavailable: {detail}'**
  String quickConnectUnavailable(String detail);

  /// Quick Connect error message with HTTP status info
  ///
  /// In en, this message translates to:
  /// **'QuickConnect unavailable ({status}): {detail}'**
  String quickConnectUnavailableWithStatus(String status, String detail);

  /// Sign-in card, under the fields, when the server refused the username and password. Standing rule 13: plain words, no status codes, no error text.
  ///
  /// In en, this message translates to:
  /// **'That username and password didn\'t match. Please try again.'**
  String get loginWrongPassword;

  /// Sign-in card, when the household server could not be reached or timed out (connection refused, timeout, a gateway error). Replaces text such as 'Connection failed (connectionError): HTTP 502'. No status codes, no error text.
  ///
  /// In en, this message translates to:
  /// **'The server isn\'t answering right now. Please try again in a moment.'**
  String get loginServerNotAnswering;

  /// Sign-in card, for any other sign-in failure. The raw error goes to the diagnostic log, never to the screen.
  ///
  /// In en, this message translates to:
  /// **'Signing in didn\'t work. Please try again.'**
  String get loginDidNotWork;

  /// Sign-in card, after the viewer chose Quick Connect and it is switched off for this household. The card has already moved to the username form below this line.
  ///
  /// In en, this message translates to:
  /// **'Quick Connect is turned off. You can sign in below instead.'**
  String get quickConnectOffUseForm;

  /// Sign-in card, when Quick Connect could not start for any other reason. The card has already moved to the username form below this line. Never add the server's reply or a status code.
  ///
  /// In en, this message translates to:
  /// **'Quick Connect isn\'t working right now. You can sign in below instead.'**
  String get quickConnectNotWorkingUseForm;

  /// Start-up screen, under the spinner, shown when connecting has taken more than about 8 seconds (for example the box and the router were powered on together). Plain words, no error text.
  ///
  /// In en, this message translates to:
  /// **'Still connecting to your server. This can take a moment.'**
  String get startupStillConnecting;

  /// Server user selection heading
  ///
  /// In en, this message translates to:
  /// **'Who\'s watching?'**
  String get whosWatching;

  /// Button to add a new user on the server screen
  ///
  /// In en, this message translates to:
  /// **'Add User'**
  String get addUser;

  /// Button to navigate back to server selection
  ///
  /// In en, this message translates to:
  /// **'Select Server'**
  String get selectServer;

  /// App version shown in footer
  ///
  /// In en, this message translates to:
  /// **'Moon TV version {version}'**
  String appVersionFooter(String version);

  /// Section heading for previously saved servers
  ///
  /// In en, this message translates to:
  /// **'Saved Servers'**
  String get savedServers;

  /// Section heading for auto-discovered local servers
  ///
  /// In en, this message translates to:
  /// **'Discovered Servers'**
  String get discoveredServers;

  /// Shown when no servers are discovered on the network
  ///
  /// In en, this message translates to:
  /// **'None found'**
  String get noneFound;

  /// Shown when the television cannot reach the household's shows: the error state on library browse, on favorites and on the shuffle overlay, and the launch path when a saved connection does not answer. Rule 13: plain words only. Never put 'server', a host name, an address, a status code or an exception back in this string. The household does not know there is a server and must not learn. For the Add Server setup screen, which may name the address, use addServerConnectFailed instead.
  ///
  /// In en, this message translates to:
  /// **'Your shows aren\'t available just now. Try again in a moment.'**
  String get unableToConnectToServer;

  /// Error under the Add Server address field when the address typed in does not answer. Setup screen only, never a household surface, so it may talk about the address. Do not reuse it on a viewer screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect to that address. Check it and try again.'**
  String get addServerConnectFailed;

  /// Error under the Add Server address field when the address was typed with https:// and nothing answered over https. The app never switches to unencrypted http on its own (security review 2026-11-17, M1); this tells the person how to choose it themselves. Setup screen only. Keep http:// exactly as written.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t make an encrypted connection to that address. If the server has no encryption, type http:// in front of the address instead.'**
  String get addServerEncryptedConnectFailed;

  /// Quiet marker beside a saved server whose address is plain http (security review 2026-11-17, M3): the connection, and the sign-in on it, can be read by anyone on the same network. Keep it short and plain.
  ///
  /// In en, this message translates to:
  /// **'Not encrypted'**
  String get serverNotEncrypted;

  /// Button to manually add a server address
  ///
  /// In en, this message translates to:
  /// **'Add server'**
  String get addServer;

  /// Emby Connect sign-in option label
  ///
  /// In en, this message translates to:
  /// **'Emby Connect'**
  String get embyConnect;

  /// Dialog title for removing a saved server
  ///
  /// In en, this message translates to:
  /// **'Remove Server'**
  String get removeServer;

  /// Confirmation message when removing a saved server
  ///
  /// In en, this message translates to:
  /// **'Remove \"{serverName}\" from your servers?'**
  String removeServerConfirmation(String serverName);

  /// Generic cancel button label
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Remove button label in confirmation dialogs
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// Dialog title for adding a server by address
  ///
  /// In en, this message translates to:
  /// **'Connect to Server'**
  String get connectToServer;

  /// Label for the server URL input field
  ///
  /// In en, this message translates to:
  /// **'Server Address'**
  String get serverAddress;

  /// Hint text for the server URL input field
  ///
  /// In en, this message translates to:
  /// **'https://your-server.example.com'**
  String get serverAddressHint;

  /// Button to initiate connection to a server
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// Dialog title when system keyring is inaccessible
  ///
  /// In en, this message translates to:
  /// **'Secure Storage Unavailable'**
  String get secureStorageUnavailable;

  /// Explanation when secure storage is not available
  ///
  /// In en, this message translates to:
  /// **'Moon TV could not access your system keyring. Login can continue, but secure token storage may be unavailable until the keyring is unlocked.'**
  String get secureStorageUnavailableMessage;

  /// Generic OK button label
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// Title for the theme selection screen and theme settings entry
  ///
  /// In en, this message translates to:
  /// **'App Theme'**
  String get settingsAppearanceTheme;

  /// Label for the media detail screen layout style setting
  ///
  /// In en, this message translates to:
  /// **'Details Screen Style'**
  String get detailScreenStyle;

  /// Explanation under the detail screen style setting
  ///
  /// In en, this message translates to:
  /// **'Classic is the original centered Moon TV layout. Modern is a responsive cinematic layout.'**
  String get detailScreenStyleSubtitle;

  /// Detail screen style option: the classic centered layout
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get detailScreenStyleMoonfin;

  /// Detail screen style option: the responsive cinematic layout
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get detailScreenStyleModern;

  /// Label for the detail screen expanded tabs setting
  ///
  /// In en, this message translates to:
  /// **'Expanded Tabs'**
  String get expandedTabs;

  /// Explanation under the expanded tabs setting
  ///
  /// In en, this message translates to:
  /// **'Automatically show tab content while browsing tabs. Turn off to open and close each tab manually.'**
  String get expandedTabsSubtitle;

  /// Label for the detail screen setting to show stream/codec technical details
  ///
  /// In en, this message translates to:
  /// **'Show Technical Details?'**
  String get showTechnicalDetails;

  /// Explanation under the show technical details setting
  ///
  /// In en, this message translates to:
  /// **'Show codec, resolution, and stream information in banner summary'**
  String get showTechnicalDetailsSubtitle;

  /// Label for the Recommendation System setting
  ///
  /// In en, this message translates to:
  /// **'Recommendation System'**
  String get recommendationSystem;

  /// Explanation under the recommendation system setting
  ///
  /// In en, this message translates to:
  /// **'Where recommendations come from: Moon TV Recommends picks from what is already in this home\'s library, and Online looks further with TMDB. Online works only where Discover is offered.'**
  String get recommendationSystemSubtitle;

  /// Recommendation system option: Moon TV Recommends
  ///
  /// In en, this message translates to:
  /// **'Moon TV Recommends'**
  String get recommendationSystemMoonfin;

  /// Recommendation system option: TMDb Similarity
  ///
  /// In en, this message translates to:
  /// **'TMDb Similarity'**
  String get recommendationSystemTmdb;

  /// Label for the toggle that controls whether similar suggestions are capped by target media parental rating
  ///
  /// In en, this message translates to:
  /// **'Apply Parental Rating Cap?'**
  String get recommendationsApplyParentalRatingCap;

  /// Explanation under the parental rating cap setting toggle
  ///
  /// In en, this message translates to:
  /// **'Limit Moon TV Recommends suggestions by parental rating of target media'**
  String get recommendationsApplyParentalRatingCapSubtitle;

  /// Label for the Automatic/Apple/Material interface style setting
  ///
  /// In en, this message translates to:
  /// **'Interface Style'**
  String get interfaceStyle;

  /// Explanation under the interface style setting
  ///
  /// In en, this message translates to:
  /// **'Automatic matches your device. Choose Apple or Material to force a look.'**
  String get interfaceStyleSubtitle;

  /// Interface style option: follow the platform
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get interfaceStyleAutomatic;

  /// Interface style option: Apple native look
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get interfaceStyleApple;

  /// Interface style option: Material look
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get interfaceStyleMaterial;

  /// Setting to override which UI layout the app uses
  ///
  /// In en, this message translates to:
  /// **'Interface Layout'**
  String get interfaceLayout;

  /// Subtitle for the interface layout setting
  ///
  /// In en, this message translates to:
  /// **'Override the detected layout when this device is read wrong. Restart Moon TV for changes to take effect.'**
  String get interfaceLayoutSubtitle;

  /// Interface layout option: detect from the device
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get interfaceLayoutAutomatic;

  /// Interface layout option: 10-foot TV layout
  ///
  /// In en, this message translates to:
  /// **'TV'**
  String get interfaceLayoutTv;

  /// Interface layout option: desktop layout
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get interfaceLayoutDesktop;

  /// Interface layout option: phone layout
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get interfaceLayoutPhone;

  /// Label for the glass rendering quality setting
  ///
  /// In en, this message translates to:
  /// **'Glass Quality'**
  String get glassQuality;

  /// Label for the setting that deepens blacks and enriches artwork on OLED displays
  ///
  /// In en, this message translates to:
  /// **'OLED Mode'**
  String get oledMode;

  /// Explanation under the OLED Mode setting
  ///
  /// In en, this message translates to:
  /// **'Deepen blacks and enrich artwork. Best on OLED displays.'**
  String get oledModeSubtitle;

  /// OLED Mode level that darkens surfaces gently and lightly enriches artwork
  ///
  /// In en, this message translates to:
  /// **'Subtle'**
  String get oledModeSubtle;

  /// OLED Mode level that uses pure black surfaces and the strongest artwork enrichment
  ///
  /// In en, this message translates to:
  /// **'Vivid'**
  String get oledModeVivid;

  /// Explanation under the glass quality setting
  ///
  /// In en, this message translates to:
  /// **'Auto picks the best glass effect for this device. Full forces real blur; Reduced uses a lightweight glass that saves GPU power.'**
  String get glassQualitySubtitle;

  /// Glass quality option: per-device default
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get glassQualityAuto;

  /// Glass quality option: force real blur
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get glassQualityFull;

  /// Glass quality option: lightweight zero-blur glass
  ///
  /// In en, this message translates to:
  /// **'Reduced'**
  String get glassQualityReduced;

  /// Label for the device performance setting
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get performanceMode;

  /// Explanation under the device performance setting
  ///
  /// In en, this message translates to:
  /// **'Auto measures this device and holds back on the ones short on memory, which keeps fewer images in memory and leaves trailers as still images. Takes full effect on the next launch.'**
  String get performanceModeSubtitle;

  /// Performance option: measure the device
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get performanceModeAuto;

  /// Performance option: never hold back
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get performanceModeStandard;

  /// Performance option: always hold back
  ///
  /// In en, this message translates to:
  /// **'Reduced'**
  String get performanceModeReduced;

  /// Shown under the trailer preview switch when the device tier suppresses trailers
  ///
  /// In en, this message translates to:
  /// **'Off because Performance is set to Reduced for this device'**
  String get trailerPreviewHeldBack;

  /// Subtitle for the theme selection screen and theme settings entry
  ///
  /// In en, this message translates to:
  /// **'Choose the app\'s theme: its colors, and how its buttons and menus look.'**
  String get settingsAppearanceThemeSubtitle;

  /// Title for the custom theme settings section
  ///
  /// In en, this message translates to:
  /// **'Custom Theme'**
  String get customThemeTitle;

  /// Description under custom themes section
  ///
  /// In en, this message translates to:
  /// **'Custom themes alter visual elements across Moon TV. Choose one of these options to suit your style.'**
  String get customThemeSubtitle;

  /// Settings label for preferring the native system keyboard instead of the custom TV keyboard
  ///
  /// In en, this message translates to:
  /// **'Prefer system keyboard'**
  String get keyboardPreferSystemIme;

  /// Settings subtitle for the system keyboard preference
  ///
  /// In en, this message translates to:
  /// **'Use your device input method by default for text entry'**
  String get keyboardPreferSystemImeDescription;

  /// Settings section header for game controller options
  ///
  /// In en, this message translates to:
  /// **'Controller'**
  String get controller;

  /// Settings label for the switch that lets a game controller move focus and select items
  ///
  /// In en, this message translates to:
  /// **'Gamepad navigation'**
  String get gamepadNavigation;

  /// Settings subtitle for the gamepad navigation switch
  ///
  /// In en, this message translates to:
  /// **'Let a connected game controller move focus and select items'**
  String get gamepadNavigationDescription;

  /// Display name for the Moonfin theme
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get themeMoonfin;

  /// Preview description for the Moonfin theme
  ///
  /// In en, this message translates to:
  /// **'The original clean default.'**
  String get themeMoonfinSubtitle;

  /// Display name for the Neon Pulse theme
  ///
  /// In en, this message translates to:
  /// **'Neon Pulse'**
  String get themeNeonPulse;

  /// Preview description for the Neon Pulse theme
  ///
  /// In en, this message translates to:
  /// **'Synthwave styling with magenta glow, cyan text, and stronger chrome contrast'**
  String get themeNeonPulseSubtitle;

  /// Display name for the Glass theme
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get themeGlass;

  /// Preview description for the Glass theme
  ///
  /// In en, this message translates to:
  /// **'Apple\'s Liquid Glass look: clear panels that bend the light at their edges and brighten where you are'**
  String get themeGlassSubtitle;

  /// Display name for the 8-bit Hero theme
  ///
  /// In en, this message translates to:
  /// **'8-bit Hero'**
  String get theme8BitHero;

  /// Preview description for the 8-bit Hero theme
  ///
  /// In en, this message translates to:
  /// **'Retro pixel-art styling with a chunky palette, blocky borders, hard drop-shadows, and a pixel font'**
  String get theme8BitHeroSubtitle;

  /// Subtitle on the Emby Connect sign-in screen
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Emby Connect account'**
  String get embyConnectSignInSubtitle;

  /// Label for the Emby Connect username/email field
  ///
  /// In en, this message translates to:
  /// **'Email or Username'**
  String get emailOrUsername;

  /// Heading for the Emby Connect server list
  ///
  /// In en, this message translates to:
  /// **'Select a Server'**
  String get selectAServer;

  /// Button to retry a failed operation
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// Error when Emby Connect account has no linked servers
  ///
  /// In en, this message translates to:
  /// **'No servers linked to this Emby Connect account'**
  String get noLinkedServers;

  /// Error when Emby Connect auth response is invalid
  ///
  /// In en, this message translates to:
  /// **'Invalid Emby Connect credentials'**
  String get invalidEmbyConnectCredentials;

  /// Error for wrong Emby Connect credentials
  ///
  /// In en, this message translates to:
  /// **'Invalid Emby Connect username or password'**
  String get invalidEmbyConnectLogin;

  /// Error when server lacks Emby Connect exchange endpoint
  ///
  /// In en, this message translates to:
  /// **'Server does not support Emby Connect exchange'**
  String get embyConnectExchangeNotSupported;

  /// Generic network error during Emby Connect flow
  ///
  /// In en, this message translates to:
  /// **'Network error while contacting Emby Connect or the selected server'**
  String get embyConnectNetworkError;

  /// Status text while fetching Emby Connect server list
  ///
  /// In en, this message translates to:
  /// **'Loading linked servers...'**
  String get loadingLinkedServers;

  /// Status text while connecting to a selected server
  ///
  /// In en, this message translates to:
  /// **'Connecting to server...'**
  String get connectingToServerEllipsis;

  /// Shown when a discovered server has no usable address
  ///
  /// In en, this message translates to:
  /// **'No reachable address provided'**
  String get noReachableAddress;

  /// Error when server exchange returns invalid data
  ///
  /// In en, this message translates to:
  /// **'Invalid response from server exchange endpoint'**
  String get invalidServerExchangeResponse;

  /// Error when connection to a specific server or address fails
  ///
  /// In en, this message translates to:
  /// **'Unable to connect to {target}'**
  String unableToConnectTo(String target);

  /// Title of exit confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Exit Moon TV?'**
  String get exitApp;

  /// Body text of exit confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit?'**
  String get exitAppConfirmation;

  /// Apple TV only. Title of the sheet shown when Back is pressed on the app's first screen.
  ///
  /// In en, this message translates to:
  /// **'Leaving Moon TV'**
  String get exitAppAppleTvTitle;

  /// Apple TV only. tvOS has no API for an app to quit itself, so the sheet tells the viewer which button does it. Holding Back goes to the Home Screen from anywhere (Apple HIG, Remotes); holding the TV button opens Control Center instead, so do not name the TV button.
  ///
  /// In en, this message translates to:
  /// **'Press and hold the Back button on your remote to go to the Apple TV Home Screen.'**
  String get exitAppAppleTvMessage;

  /// Exit button label
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// Tooltip for the in-game menu button
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get gameMenu;

  /// Status shown in the in-game menu while the game is paused
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get gamePaused;

  /// In-game menu action to save the game state
  ///
  /// In en, this message translates to:
  /// **'Save state'**
  String get gameSaveState;

  /// Label for the games category tab in search results
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get games;

  /// In-game menu action to load the saved game state
  ///
  /// In en, this message translates to:
  /// **'Load state'**
  String get gameLoadState;

  /// In-game menu action to toggle fast-forward
  ///
  /// In en, this message translates to:
  /// **'Fast-forward'**
  String get gameFastForward;

  /// In-game menu action opening the emulator settings
  ///
  /// In en, this message translates to:
  /// **'Emulator settings'**
  String get gameEmulatorSettings;

  /// Shown when a game core exposes no settings
  ///
  /// In en, this message translates to:
  /// **'This core has no adjustable options.'**
  String get gameNoCoreOptions;

  /// Hint shown while holding the gamepad combo to open the in-game menu
  ///
  /// In en, this message translates to:
  /// **'Hold to open menu'**
  String get gameHoldToOpenMenu;

  /// Shown when the device cannot run the retro-game emulator
  ///
  /// In en, this message translates to:
  /// **'Game playback is not supported on this device yet.'**
  String get gamePlaybackUnsupported;

  /// Shown when a game is for a system the app no longer plays on any device (Super Nintendo, Sega Genesis, Master System, Game Gear), 2026-11-16
  ///
  /// In en, this message translates to:
  /// **'Moon TV does not play games for this system.'**
  String get gameSystemNotSupported;

  /// Heading when Home has nothing to show because nothing could be loaded. Plain words: no "home rows" or "sections" (standing rule 13).
  ///
  /// In en, this message translates to:
  /// **'Nothing could be loaded.'**
  String get noHomeRowsLoaded;

  /// The line under noHomeRowsLoaded: what to do. Never asks the viewer to change settings.
  ///
  /// In en, this message translates to:
  /// **'Try again in a moment.'**
  String get noHomeRowsHint;

  /// Button under noHomeRowsLoaded that loads Home again. The same words as every other Try Again in the app.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get retryHomeRows;

  /// Live TV guide button label
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get guide;

  /// Live TV recordings button label
  ///
  /// In en, this message translates to:
  /// **'Recordings'**
  String get recordings;

  /// No description provided for @recordingManager.
  ///
  /// In en, this message translates to:
  /// **'Recording Manager'**
  String get recordingManager;

  /// Live TV schedule button label
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// Empty state when no items match the current view
  ///
  /// In en, this message translates to:
  /// **'Nothing is here yet.'**
  String get noItemsFound;

  /// Home navigation tooltip
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Button to browse all items in a library
  ///
  /// In en, this message translates to:
  /// **'Browse All'**
  String get browseAll;

  /// Genres navigation label
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get genres;

  /// Placeholder text for empty collection screen
  ///
  /// In en, this message translates to:
  /// **'Collection items will appear here'**
  String get collectionPlaceholder;

  /// Title for alphabetical browse screen
  ///
  /// In en, this message translates to:
  /// **'Browse by Letter'**
  String get browseByLetter;

  /// Placeholder text for alphabetical browse screen
  ///
  /// In en, this message translates to:
  /// **'Alphabetical browse will appear here'**
  String get alphabeticalBrowsePlaceholder;

  /// Title for suggestions screen
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get suggestions;

  /// Placeholder text for suggestions screen
  ///
  /// In en, this message translates to:
  /// **'Suggested items will appear here'**
  String get suggestionsPlaceholder;

  /// Error when library list cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Failed to load libraries'**
  String get failedToLoadLibraries;

  /// Empty state when no libraries are available
  ///
  /// In en, this message translates to:
  /// **'No libraries are here yet. Try again in a moment.'**
  String get noLibrariesFound;

  /// Library label used in navigation and fallback subtitle
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// Tooltip for display settings button
  ///
  /// In en, this message translates to:
  /// **'Display Settings'**
  String get displaySettings;

  /// Title for the all genres screen
  ///
  /// In en, this message translates to:
  /// **'All Genres'**
  String get allGenres;

  /// Empty state when no genres are available
  ///
  /// In en, this message translates to:
  /// **'No genres are here yet. Try another library.'**
  String get noGenresFound;

  /// Error when a folder cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Failed to load folder: {error}'**
  String failedToLoadFolderError(String error);

  /// Empty state for folder browse screen
  ///
  /// In en, this message translates to:
  /// **'This folder is empty'**
  String get thisFolderIsEmpty;

  /// Subtitle showing number of items in a folder or collection
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String itemCountLabel(int count);

  /// Error when favorites cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Failed to load favorites'**
  String get failedToLoadFavorites;

  /// Button label to retry a failed operation
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Empty state when user has no favorites
  ///
  /// In en, this message translates to:
  /// **'Nothing is in Favorites yet. Press and hold on a show or movie, then choose Add to Favorites.'**
  String get noFavoritesYet;

  /// Favorites section heading and filter label
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// Header showing total item count
  ///
  /// In en, this message translates to:
  /// **'{count} Items'**
  String totalCountItems(int count);

  /// Series status badge for ongoing series
  ///
  /// In en, this message translates to:
  /// **'Continuing'**
  String get continuing;

  /// Series status badge for ended series
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get ended;

  /// Dialog title for sort and filter options
  ///
  /// In en, this message translates to:
  /// **'Sort & Filter'**
  String get sortAndFilter;

  /// Section header for sort options
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// Dialog title for display settings
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get display;

  /// Poster size option
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get small;

  /// Poster size option
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// Poster size option
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get large;

  /// Section header for scroll direction selection in library display settings
  ///
  /// In en, this message translates to:
  /// **'Scroll Direction'**
  String get scrollDirection;

  /// Library scroll direction option: vertical grid (default)
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get scrollDirectionVertical;

  /// Library scroll direction option: horizontal grid for ultrawide displays
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get scrollDirectionHorizontal;

  /// Header title showing library name with genres suffix
  ///
  /// In en, this message translates to:
  /// **'{name}: Genres'**
  String libraryGenresTitle(String name);

  /// Section header for music browse view buttons
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get views;

  /// Music browse view button label
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get albums;

  /// Music browse view button label
  ///
  /// In en, this message translates to:
  /// **'Album Artists'**
  String get albumArtists;

  /// Music browse view button label
  ///
  /// In en, this message translates to:
  /// **'Artists'**
  String get artists;

  /// Bookmarks dialog title and navigation label
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks;

  /// Empty state in book bookmarks dialog
  ///
  /// In en, this message translates to:
  /// **'No saved bookmarks for this title yet.'**
  String get noSavedBookmarks;

  /// Button to open a book for reading
  ///
  /// In en, this message translates to:
  /// **'Open Book'**
  String get openBook;

  /// Bookmark mode label for epub format
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// Bookmark mode label for pdf/comic format
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get page;

  /// Generic bookmark mode label
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmark;

  /// Relative time for less than a minute ago
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// Relative time in minutes
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String minutesAgo(int count);

  /// Relative time in hours
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String hoursAgo(int count);

  /// Relative time in days
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String daysAgo(int count);

  /// Title for the book discovery subject picker panel
  ///
  /// In en, this message translates to:
  /// **'Discovery Subjects'**
  String get discoverySubjects;

  /// Instruction text in discovery subject picker
  ///
  /// In en, this message translates to:
  /// **'Pick which subject feeds to show in Discover.'**
  String get pickDiscoverySubjects;

  /// Button label to apply selected options
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// Action label to open a URL externally
  ///
  /// In en, this message translates to:
  /// **'Open Link'**
  String get openLink;

  /// Instruction shown above a QR code
  ///
  /// In en, this message translates to:
  /// **'Scan with your phone'**
  String get scanWithYourPhone;

  /// Title for audiobook genre picker panel
  ///
  /// In en, this message translates to:
  /// **'Audiobook Genres'**
  String get audiobookGenres;

  /// Instruction text in audiobook genre picker
  ///
  /// In en, this message translates to:
  /// **'Pick which genres to show in Audiobook Discover.'**
  String get pickAudiobookGenres;

  /// Section title for audiobook discovery
  ///
  /// In en, this message translates to:
  /// **'Discover Audiobooks'**
  String get discoverAudiobooks;

  /// Subtitle for audiobook discovery section
  ///
  /// In en, this message translates to:
  /// **'Popular public domain titles from LibriVox.'**
  String get librivoxDescription;

  /// Label showing number of titles
  ///
  /// In en, this message translates to:
  /// **'{count} titles'**
  String titlesCount(int count);

  /// Tooltip for scroll left button
  ///
  /// In en, this message translates to:
  /// **'Scroll left'**
  String get scrollLeft;

  /// Tooltip for scroll right button
  ///
  /// In en, this message translates to:
  /// **'Scroll right'**
  String get scrollRight;

  /// Tooltip for the button that returns a scrolled list to the top
  ///
  /// In en, this message translates to:
  /// **'Scroll to top'**
  String get scrollToTop;

  /// Error when a genre row fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load this genre right now.'**
  String get couldNotLoadGenre;

  /// Section title for books in progress
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReading;

  /// Section title for bookmarked content
  ///
  /// In en, this message translates to:
  /// **'Saved Highlights'**
  String get savedHighlights;

  /// Section title for audiobooks in progress
  ///
  /// In en, this message translates to:
  /// **'Continue Listening'**
  String get continueListening;

  /// Primary action label for audiobooks
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listen;

  /// Primary action label for resuming reading
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// Error when a library cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Failed to load library'**
  String get failedToLoadLibrary;

  /// Book rail title for popular items
  ///
  /// In en, this message translates to:
  /// **'Popular Now'**
  String get popularNow;

  /// Book rail title for bookmarked items
  ///
  /// In en, this message translates to:
  /// **'Saved For Later'**
  String get savedForLater;

  /// Book rail title for popular audiobooks
  ///
  /// In en, this message translates to:
  /// **'Top Listens'**
  String get topListens;

  /// Book rail title for unread items
  ///
  /// In en, this message translates to:
  /// **'Unread Discoveries'**
  String get unreadDiscoveries;

  /// Book rail title for in-progress bookmarked items
  ///
  /// In en, this message translates to:
  /// **'Pick Up Again'**
  String get pickUpAgain;

  /// Subtitle for saved highlights section
  ///
  /// In en, this message translates to:
  /// **'Your books with highlights, favorites, or reading progress.'**
  String get bookHighlightsDescription;

  /// Subtitle for primary book rail from library
  ///
  /// In en, this message translates to:
  /// **'Hand-picked from your library.'**
  String get handPickedFromLibrary;

  /// Subtitle for primary book rail from audiobooks
  ///
  /// In en, this message translates to:
  /// **'Hand-picked from your listening queue.'**
  String get handPickedFromListeningQueue;

  /// Subtitle for bookmarks secondary rail
  ///
  /// In en, this message translates to:
  /// **'Books with highlights, favorites, or reading progress.'**
  String get booksWithHighlights;

  /// Subtitle for audiobook continue listening rail
  ///
  /// In en, this message translates to:
  /// **'Jump back into narration without hunting for your place.'**
  String get jumpBackNarration;

  /// Subtitle for unread discoveries rail
  ///
  /// In en, this message translates to:
  /// **'Unread books ready for the next quiet hour.'**
  String get unreadBooksReady;

  /// Subtitle for favorites book rail
  ///
  /// In en, this message translates to:
  /// **'Quick access to the books you keep coming back to.'**
  String get quickAccessFavorites;

  /// Placeholder text in audiobook search bar
  ///
  /// In en, this message translates to:
  /// **'Search audiobooks'**
  String get searchAudiobooks;

  /// Placeholder text in library search bar
  ///
  /// In en, this message translates to:
  /// **'Search your library'**
  String get searchYourLibrary;

  /// Hero card subtitle for library and audiobook sections
  ///
  /// In en, this message translates to:
  /// **'Pick up the story where you left off'**
  String get pickUpStory;

  /// Hero card subtitle for bookmarks section
  ///
  /// In en, this message translates to:
  /// **'Your saved places and unfinished chapters'**
  String get savedPlacesChapters;

  /// Metric pill showing author count
  ///
  /// In en, this message translates to:
  /// **'{count} authors'**
  String authorsCount(int count);

  /// Metric pill showing genre count
  ///
  /// In en, this message translates to:
  /// **'{count} genres'**
  String genresCount(int count);

  /// Reading progress percentage label
  ///
  /// In en, this message translates to:
  /// **'{percent}% completed'**
  String percentCompleted(int percent);

  /// Label shown when no reading progress exists
  ///
  /// In en, this message translates to:
  /// **'Ready when you are'**
  String get readyWhenYouAre;

  /// Button and title label for detail views
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// Panel header for audiobook section
  ///
  /// In en, this message translates to:
  /// **'Listening Room'**
  String get listeningRoom;

  /// Panel header for bookmarks section
  ///
  /// In en, this message translates to:
  /// **'Bookmarks & Progress'**
  String get bookmarksAndProgress;

  /// Panel subtitle showing total titles
  ///
  /// In en, this message translates to:
  /// **'{count} titles arranged for reading-first browsing.'**
  String titlesArrangedForBrowsing(int count);

  /// Stat card label for total titles
  ///
  /// In en, this message translates to:
  /// **'Titles'**
  String get titles;

  /// Collection picker dialog title for all titles
  ///
  /// In en, this message translates to:
  /// **'All Titles'**
  String get allTitles;

  /// Stat card label for author count
  ///
  /// In en, this message translates to:
  /// **'Authors'**
  String get authors;

  /// Collection picker dialog title for author browse
  ///
  /// In en, this message translates to:
  /// **'Browse By Author'**
  String get browseByAuthor;

  /// Collection picker dialog title for genre browse
  ///
  /// In en, this message translates to:
  /// **'Browse By Genre'**
  String get browseByGenre;

  /// Section title for book discovery
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// Subtitle for book discovery section
  ///
  /// In en, this message translates to:
  /// **'Trending titles by subject from Open Library.'**
  String get trendingTitlesOpenLibrary;

  /// Empty state for bookmarks grid
  ///
  /// In en, this message translates to:
  /// **'No bookmarked items yet'**
  String get noBookmarkedItems;

  /// Empty state for book experience when no items match
  ///
  /// In en, this message translates to:
  /// **'Nothing matches this section yet. Try another tab or come back after the library sync finishes.'**
  String get nothingMatchesSection;

  /// Empty state with dynamic label like books or audiobooks
  ///
  /// In en, this message translates to:
  /// **'No {label} found'**
  String noLabelFound(String label);

  /// Fallback subtitle for navigable folder items
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get folder;

  /// Section header for filter options
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// Section header for book reading status filter
  ///
  /// In en, this message translates to:
  /// **'Reading Status'**
  String get readingStatus;

  /// Section header for played status filter
  ///
  /// In en, this message translates to:
  /// **'Played Status'**
  String get playedStatus;

  /// Filter label for read/watched items in book libraries
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get readStatus;

  /// Filter label for watched items
  ///
  /// In en, this message translates to:
  /// **'Watched'**
  String get watched;

  /// Filter label for unwatched items
  ///
  /// In en, this message translates to:
  /// **'Unwatched'**
  String get unwatched;

  /// Section header for series status filter
  ///
  /// In en, this message translates to:
  /// **'Series Status'**
  String get seriesStatus;

  /// Label when all libraries are selected
  ///
  /// In en, this message translates to:
  /// **'All Libraries'**
  String get allLibraries;

  /// Book media tab label
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get books;

  /// Row title for recently added books in the book library
  ///
  /// In en, this message translates to:
  /// **'Latest Books'**
  String get latestBooks;

  /// Row title for recently added audiobooks in the book library
  ///
  /// In en, this message translates to:
  /// **'Latest Audiobooks'**
  String get latestAudiobooks;

  /// Subtitle for a book series shelf entry showing how many books it contains
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book} other{{count} books}}'**
  String bookSeriesItemCount(int count);

  /// Semantic label for the book format badge on library cards
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get bookFormatBook;

  /// Semantic label for the audiobook format badge on library cards
  ///
  /// In en, this message translates to:
  /// **'Audiobook'**
  String get bookFormatAudiobook;

  /// Reading progress label on book cards
  ///
  /// In en, this message translates to:
  /// **'{percent}% read'**
  String bookPercentRead(int percent);

  /// Short remaining-duration chip on audiobook cards, e.g. '6h 12m left'
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String bookTimeLeft(String time);

  /// Hero CTA label to start reading a book
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get bookHeroRead;

  /// Hero CTA label to start listening to an audiobook
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get bookHeroListen;

  /// Organize mode label for grouping by author
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// Fallback text when book author is not available
  ///
  /// In en, this message translates to:
  /// **'Unknown Author'**
  String get unknownAuthor;

  /// Fallback text when genre is not available
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get uncategorized;

  /// Section header for content overview/description
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// Fallback when LibriVox title has no description
  ///
  /// In en, this message translates to:
  /// **'No description provided by LibriVox for this title yet.'**
  String get noLibrivoxDescription;

  /// Section header for LibriVox audiobook readers
  ///
  /// In en, this message translates to:
  /// **'Readers'**
  String get readers;

  /// Section header for external links
  ///
  /// In en, this message translates to:
  /// **'Open Links'**
  String get openLinks;

  /// Button label for LibriVox external link
  ///
  /// In en, this message translates to:
  /// **'LibriVox Page'**
  String get librivoxPage;

  /// Button label for Internet Archive external link
  ///
  /// In en, this message translates to:
  /// **'Internet Archive'**
  String get internetArchive;

  /// Button label for RSS feed external link
  ///
  /// In en, this message translates to:
  /// **'RSS Feed'**
  String get rssFeed;

  /// Button label for zip download external link
  ///
  /// In en, this message translates to:
  /// **'Download Zip'**
  String get downloadZip;

  /// Detail chip showing number of sections in audiobook
  ///
  /// In en, this message translates to:
  /// **'{count} sections'**
  String sectionCountLabel(int count);

  /// Fallback when Open Library has no description
  ///
  /// In en, this message translates to:
  /// **'No overview available from Open Library for this title yet.'**
  String get noOpenLibraryOverview;

  /// Section header for Open Library subjects
  ///
  /// In en, this message translates to:
  /// **'Subjects'**
  String get subjects;

  /// Filter option for showing all items
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Label showing number of books in a discover row
  ///
  /// In en, this message translates to:
  /// **'{count} books'**
  String booksCount(int count);

  /// Error when a discover subject row fails to load
  ///
  /// In en, this message translates to:
  /// **'Could not load this subject right now.'**
  String get couldNotLoadSubject;

  /// AppBar title for LibriVox audiobook detail screen
  ///
  /// In en, this message translates to:
  /// **'Audiobook Details'**
  String get audiobookDetails;

  /// AppBar title for LibriVox authors list screen
  ///
  /// In en, this message translates to:
  /// **'{count} Authors'**
  String authorsCountTitle(int count);

  /// Subtitle showing number of audiobooks by an author
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 audiobook} other{{count} audiobooks}}'**
  String audiobookCountLabel(int count);

  /// AppBar title for the item list screen
  ///
  /// In en, this message translates to:
  /// **'Track List'**
  String get trackList;

  /// Placeholder text for an empty item list screen
  ///
  /// In en, this message translates to:
  /// **'Item list will appear here'**
  String get itemListPlaceholder;

  /// Shown in place of a title's page (a film, series, episode, person or collection) when the server could not be read for it, above a Try Again button. Plain words in the guide's house style (guideCouldNotLoad): what failed and what to do; the technical cause goes to the log, never the screen. the owner 2026-12-06: the old 'Failed to load' said neither.
  ///
  /// In en, this message translates to:
  /// **'This page couldn\'t be loaded from the server. Try again in a moment.'**
  String get itemDetailCouldNotLoad;

  /// Delete action button label
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Save action button label
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Section header for similar items
  ///
  /// In en, this message translates to:
  /// **'More Like This'**
  String get moreLikeThis;

  /// Section header for cast and crew section
  ///
  /// In en, this message translates to:
  /// **'Cast & Crew'**
  String get castAndCrew;

  /// Section header for collection items
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collection;

  /// Section header for episodes
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get episodes;

  /// Section header for seasons
  ///
  /// In en, this message translates to:
  /// **'Seasons'**
  String get seasons;

  /// Section header for chapters
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chapters;

  /// Section header for special features
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get features;

  /// Section header for movies
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get movies;

  /// Section header for music videos filmography row
  ///
  /// In en, this message translates to:
  /// **'Music Videos'**
  String get musicVideos;

  /// Section header for TV series
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get series;

  /// Section header for other items
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// Section header for artist discography
  ///
  /// In en, this message translates to:
  /// **'Discography'**
  String get discography;

  /// Section header for similar artists
  ///
  /// In en, this message translates to:
  /// **'Similar Artists'**
  String get similarArtists;

  /// Section header for audiobook chapters
  ///
  /// In en, this message translates to:
  /// **'Table of Contents'**
  String get tableOfContents;

  /// Section header for album track listing
  ///
  /// In en, this message translates to:
  /// **'Tracklist'**
  String get tracklist;

  /// Label for an album disc section in a multi-disc track list
  ///
  /// In en, this message translates to:
  /// **'Disc {number}'**
  String discNumber(int number);

  /// Section header for person biography
  ///
  /// In en, this message translates to:
  /// **'Biography'**
  String get biography;

  /// AppBar title for author detail screen
  ///
  /// In en, this message translates to:
  /// **'Author Details'**
  String get authorDetails;

  /// Placeholder when no overview text is available
  ///
  /// In en, this message translates to:
  /// **'No overview available for this title yet.'**
  String get noOverviewAvailable;

  /// Placeholder when no biography text is available
  ///
  /// In en, this message translates to:
  /// **'No biography available for this author.'**
  String get noBiographyAvailable;

  /// Placeholder when no books are found for an author
  ///
  /// In en, this message translates to:
  /// **'No books found for this author.'**
  String get noBooksFound;

  /// Error message when author details fail to load
  ///
  /// In en, this message translates to:
  /// **'Unable to load author details right now.'**
  String get unableToLoadAuthorDetails;

  /// Publication year for a book
  ///
  /// In en, this message translates to:
  /// **'First published {year}'**
  String firstPublished(int year);

  /// Publication year for an author book tile
  ///
  /// In en, this message translates to:
  /// **'Published {year}'**
  String published(int year);

  /// Placeholder when publication date is unknown
  ///
  /// In en, this message translates to:
  /// **'Publication date unknown'**
  String get publicationDateUnknown;

  /// Number of seasons for a series
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Season} other{{count} Seasons}}'**
  String seasonCount(int count);

  /// Label showing when media will end
  ///
  /// In en, this message translates to:
  /// **'Ends at {time}'**
  String endsAt(String time);

  /// Original broadcast date on a recording detail screen. {date} is a calendar date only, e.g. "June 9, 2026", never a time and never the date it was recorded.
  ///
  /// In en, this message translates to:
  /// **'First aired {date}'**
  String firstAired(String date);

  /// Tab label for the items in a collection/box set
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get items;

  /// Tab label for special features / extras
  ///
  /// In en, this message translates to:
  /// **'Extras'**
  String get extras;

  /// Tab label for behind the scenes special features
  ///
  /// In en, this message translates to:
  /// **'Behind the Scenes'**
  String get behindTheScenes;

  /// Tab label for deleted scenes special features
  ///
  /// In en, this message translates to:
  /// **'Deleted Scenes'**
  String get deletedScenes;

  /// Tab label for featurettes special features
  ///
  /// In en, this message translates to:
  /// **'Featurettes'**
  String get featurettes;

  /// Tab label for interviews special features
  ///
  /// In en, this message translates to:
  /// **'Interviews'**
  String get interviews;

  /// Tab label for scenes special features
  ///
  /// In en, this message translates to:
  /// **'Scenes'**
  String get scenes;

  /// Tab label for shorts special features
  ///
  /// In en, this message translates to:
  /// **'Shorts'**
  String get shorts;

  /// Label showing remaining playback time, e.g. '42m remaining'
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String timeRemaining(String time);

  /// Label showing remaining time for segment or timeout
  ///
  /// In en, this message translates to:
  /// **'Ends in {time}'**
  String endsIn(String time);

  /// Action button label for viewing a photo
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// Action button label to resume reading a book
  ///
  /// In en, this message translates to:
  /// **'Resume Reading'**
  String get resumeReading;

  /// Action button label to start reading a book
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get read;

  /// Action button label showing resume position
  ///
  /// In en, this message translates to:
  /// **'Resume from {position}'**
  String resumeFrom(String position);

  /// Action button that plays from the beginning. "Start over" is the one wording for playing from the start everywhere in the app (2026-09-26), in sentence case.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get startOver;

  /// Action button label to restart playing media
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// Action button label to read offline
  ///
  /// In en, this message translates to:
  /// **'Read Offline'**
  String get readOffline;

  /// Action button label to play offline
  ///
  /// In en, this message translates to:
  /// **'Play Offline'**
  String get playOffline;

  /// Action button label for audio track selection
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get audio;

  /// Action button label for subtitle selection
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get subtitles;

  /// Action button label for version/media source selection
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// Action button label for casting to a device
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get cast;

  /// Section title for the list of actors and performers in movie and TV metadata. Not the casting-to-a-device action
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get castMembers;

  /// Action button label for trailer playback
  ///
  /// In en, this message translates to:
  /// **'Trailer'**
  String get trailer;

  /// Status label for a finished book
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// Status label for an unread book
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get unread;

  /// Status label for a favorited item
  ///
  /// In en, this message translates to:
  /// **'Favorited'**
  String get favorited;

  /// Action button label to favorite an item
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// Action button label for adding to a playlist
  ///
  /// In en, this message translates to:
  /// **'Playlist'**
  String get playlist;

  /// Status label for a downloaded item
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloaded;

  /// Status label shown while a finished download is being moved to its final location and validated
  ///
  /// In en, this message translates to:
  /// **'Finalizing…'**
  String get finalizingDownload;

  /// Status label for a download waiting in the queue for a free download slot
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get queuedDownload;

  /// Action button label to download all items
  ///
  /// In en, this message translates to:
  /// **'Download All'**
  String get downloadAll;

  /// Action button label to download an item
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// Action button label to delete downloaded album tracks
  ///
  /// In en, this message translates to:
  /// **'Delete Downloaded'**
  String get deleteDownloaded;

  /// Action button label to navigate to the parent series
  ///
  /// In en, this message translates to:
  /// **'Go to Series'**
  String get goToSeries;

  /// Action button label to edit item metadata
  ///
  /// In en, this message translates to:
  /// **'Edit Metadata'**
  String get editMetadata;

  /// Action button label to collapse extra buttons
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get less;

  /// Action button label to expand extra buttons
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// Dialog title for deleting an item
  ///
  /// In en, this message translates to:
  /// **'Delete Item'**
  String get deleteItem;

  /// Dialog title for deleting a playlist
  ///
  /// In en, this message translates to:
  /// **'Delete Playlist'**
  String get deletePlaylist;

  /// Confirmation message for deleting a playlist
  ///
  /// In en, this message translates to:
  /// **'Delete this playlist from the server?'**
  String get deletePlaylistMessage;

  /// Confirmation message for deleting an item
  ///
  /// In en, this message translates to:
  /// **'Delete this item from the server?'**
  String get deleteItemMessage;

  /// Error message when playlist deletion fails
  ///
  /// In en, this message translates to:
  /// **'Failed to delete playlist'**
  String get failedToDeletePlaylist;

  /// Error message when item deletion fails
  ///
  /// In en, this message translates to:
  /// **'Failed to delete item'**
  String get failedToDeleteItem;

  /// Error message when item deletion fails, including the specific error details
  ///
  /// In en, this message translates to:
  /// **'Deletion operation failed with the following error: {error}'**
  String failedToDeleteItemWithError(String error);

  /// Dialog title for renaming a playlist
  ///
  /// In en, this message translates to:
  /// **'Rename Playlist'**
  String get renamePlaylist;

  /// Hint text for playlist name input field
  ///
  /// In en, this message translates to:
  /// **'Playlist name'**
  String get playlistName;

  /// Dialog title for deleting downloaded album tracks
  ///
  /// In en, this message translates to:
  /// **'Delete Downloaded Album'**
  String get deleteDownloadedAlbum;

  /// Confirmation message for deleting downloaded album tracks
  ///
  /// In en, this message translates to:
  /// **'Delete downloaded tracks for \"{title}\"?'**
  String deleteDownloadedTracksMessage(String title);

  /// Success message after deleting downloaded tracks
  ///
  /// In en, this message translates to:
  /// **'Downloaded tracks deleted'**
  String get downloadedTracksDeleted;

  /// Error message when some downloaded tracks could not be deleted
  ///
  /// In en, this message translates to:
  /// **'Some downloaded tracks could not be deleted'**
  String get downloadedTracksDeleteFailed;

  /// Message when no tracks are available
  ///
  /// In en, this message translates to:
  /// **'No tracks loaded'**
  String get noTracksLoaded;

  /// Message when no items are loaded for download
  ///
  /// In en, this message translates to:
  /// **'No {itemLabel} loaded'**
  String noItemsLoaded(String itemLabel);

  /// Snackbar message when downloading album tracks
  ///
  /// In en, this message translates to:
  /// **'Downloading {title} ({count} items)...'**
  String downloadingTitle(String title, int count);

  /// Confirmation message for permanently deleting an item
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\" from the server? This action cannot be undone.'**
  String deleteConfirmMessage(String name);

  /// Success message after deleting an item
  ///
  /// In en, this message translates to:
  /// **'Item deleted'**
  String get itemDeleted;

  /// Error message when no trailer can be played
  ///
  /// In en, this message translates to:
  /// **'No playable trailer found.'**
  String get noPlayableTrailerFound;

  /// Error message for unsupported book file format
  ///
  /// In en, this message translates to:
  /// **'Unsupported book format: .{extension}'**
  String unsupportedBookFormat(String extension);

  /// Dialog title for audio track selection
  ///
  /// In en, this message translates to:
  /// **'Audio Track'**
  String get audioTrack;

  /// Dialog title for subtitle track selection
  ///
  /// In en, this message translates to:
  /// **'Subtitle Track'**
  String get subtitleTrack;

  /// Option label for no subtitle selected
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// Label for the download subtitles option
  ///
  /// In en, this message translates to:
  /// **'Download subtitles...'**
  String get downloadSubtitlesLabel;

  /// Subtitle for the download subtitles option
  ///
  /// In en, this message translates to:
  /// **'Search OpenSubtitles'**
  String get searchOpenSubtitlesPlugin;

  /// Dialog title for downloading remote subtitles
  ///
  /// In en, this message translates to:
  /// **'Download Subtitles'**
  String get downloadSubtitles;

  /// Shown while a remote subtitle search is running
  ///
  /// In en, this message translates to:
  /// **'Searching for subtitles…'**
  String get searchingSubtitles;

  /// Shown while a chosen subtitle is downloaded and the server is picking it up
  ///
  /// In en, this message translates to:
  /// **'Downloading subtitle…'**
  String get downloadingSubtitle;

  /// Error message when a selected subtitle is invalid
  ///
  /// In en, this message translates to:
  /// **'The selected subtitle is invalid.'**
  String get selectedSubtitleInvalid;

  /// Success message after downloading and selecting a subtitle
  ///
  /// In en, this message translates to:
  /// **'Subtitle downloaded and selected: {name}'**
  String subtitleDownloadedSelected(String name);

  /// Message when subtitle was downloaded but not yet visible
  ///
  /// In en, this message translates to:
  /// **'Subtitle downloaded. It may take a moment to appear while the item refreshes.'**
  String get subtitleDownloadedPending;

  /// Message when no remote subtitles were found
  ///
  /// In en, this message translates to:
  /// **'No remote subtitles found for {language}.'**
  String noRemoteSubtitlesFound(String language);

  /// Dialog title for selecting a media version
  ///
  /// In en, this message translates to:
  /// **'Select Version'**
  String get selectVersion;

  /// Default label for a media version
  ///
  /// In en, this message translates to:
  /// **'Version {number}'**
  String versionNumber(int number);

  /// Title for download quality picker when downloading all
  ///
  /// In en, this message translates to:
  /// **'Download All: Quality'**
  String get downloadAllQuality;

  /// Title for download quality picker for a single item
  ///
  /// In en, this message translates to:
  /// **'Download Quality'**
  String get downloadQuality;

  /// Subtitle for original quality download option
  ///
  /// In en, this message translates to:
  /// **'Original file, no re-encoding'**
  String get originalFileNoReencoding;

  /// Subtitle for original quality batch download option
  ///
  /// In en, this message translates to:
  /// **'Original files, no re-encoding'**
  String get originalFilesNoReencoding;

  /// Message when no episodes are available for download
  ///
  /// In en, this message translates to:
  /// **'No episodes loaded'**
  String get noEpisodesLoaded;

  /// Snackbar message when downloading an item
  ///
  /// In en, this message translates to:
  /// **'Downloading {name} ({quality})...'**
  String downloadingItem(String name, String quality);

  /// Dialog title for deleting downloaded files
  ///
  /// In en, this message translates to:
  /// **'Delete Downloaded Files'**
  String get deleteDownloadedFiles;

  /// Confirmation message for deleting local downloaded files
  ///
  /// In en, this message translates to:
  /// **'Delete local files for {typeLabel}?\n\nThis will free up storage space. You can re-download later.'**
  String deleteLocalFilesMessage(String typeLabel);

  /// Success message after deleting downloaded files
  ///
  /// In en, this message translates to:
  /// **'Downloaded files deleted'**
  String get downloadedFilesDeleted;

  /// Error message when file deletion fails
  ///
  /// In en, this message translates to:
  /// **'Failed to delete files'**
  String get failedToDeleteFiles;

  /// Action button label for deleting downloaded files
  ///
  /// In en, this message translates to:
  /// **'Delete Files'**
  String get deleteFiles;

  /// Metadata label for director
  ///
  /// In en, this message translates to:
  /// **'DIRECTOR'**
  String get director;

  /// Metadata label for the leading cast
  ///
  /// In en, this message translates to:
  /// **'STARRING'**
  String get starring;

  /// Metadata label for directors
  ///
  /// In en, this message translates to:
  /// **'DIRECTORS'**
  String get directors;

  /// Metadata label for writer
  ///
  /// In en, this message translates to:
  /// **'WRITER'**
  String get writer;

  /// Metadata label for writers
  ///
  /// In en, this message translates to:
  /// **'WRITERS'**
  String get writers;

  /// Metadata label for studio
  ///
  /// In en, this message translates to:
  /// **'STUDIO'**
  String get studio;

  /// Label showing additional studio count
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String studioMoreCount(int count);

  /// Season progress label showing total episodes
  ///
  /// In en, this message translates to:
  /// **'{count} Episodes'**
  String totalEpisodes(int count);

  /// Season progress label showing watched vs total
  ///
  /// In en, this message translates to:
  /// **'{watched} / {total}'**
  String episodeProgress(int watched, int total);

  /// Label for an episode number
  ///
  /// In en, this message translates to:
  /// **'Episode {number}'**
  String episodeLabel(int number);

  /// Default name for a chapter
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String chapterNumber(int number);

  /// Label showing number of tracks in an album
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 track} other{{count} tracks}}'**
  String trackCount(int count);

  /// Label showing number of chapters in an audiobook
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chapter} other{{count} chapters}}'**
  String chapterCount(int count);

  /// Person birth date label
  ///
  /// In en, this message translates to:
  /// **'Born {date}'**
  String born(String date);

  /// Person death date label
  ///
  /// In en, this message translates to:
  /// **'Died {date}'**
  String died(String date);

  /// Person age label
  ///
  /// In en, this message translates to:
  /// **'Age {age}'**
  String age(int age);

  /// Toggle label to collapse expanded biography
  ///
  /// In en, this message translates to:
  /// **'Show Less'**
  String get showLess;

  /// Toggle label to expand biography
  ///
  /// In en, this message translates to:
  /// **'Read More'**
  String get readMore;

  /// Action button label for shuffle playback
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get shuffle;

  /// Action button label for shuffling all tracks of an artist
  ///
  /// In en, this message translates to:
  /// **'Shuffle All'**
  String get shuffleAll;

  /// Car browse action that shuffles the whole music library
  ///
  /// In en, this message translates to:
  /// **'Shuffle all music'**
  String get shuffleAllMusic;

  /// Shown in the car when no account is signed in
  ///
  /// In en, this message translates to:
  /// **'Sign in to Moon TV on your phone'**
  String get carSignInPrompt;

  /// Shown on the car head unit when the shows cannot be reached. Rule 13: a passenger reads this, so no 'server' and no error detail. Kept in step with serverUnreachableBannerTitle, which says the same thing on the television.
  ///
  /// In en, this message translates to:
  /// **'Your shows aren\'t available just now'**
  String get carServerUnreachable;

  /// Subtitle showing number of downloads for a remote subtitle
  ///
  /// In en, this message translates to:
  /// **'{count} downloads'**
  String downloadsCount(int count);

  /// Label for a subtitle that is a hash match
  ///
  /// In en, this message translates to:
  /// **'Perfect match'**
  String get perfectMatch;

  /// Label for a remote subtitle the provider marked as AI translated
  ///
  /// In en, this message translates to:
  /// **'AI Translated'**
  String get aiTranslated;

  /// Label for a remote subtitle the provider marked as machine translated
  ///
  /// In en, this message translates to:
  /// **'Machine Translated'**
  String get machineTranslated;

  /// Label for a remote subtitle marked as hearing impaired
  ///
  /// In en, this message translates to:
  /// **'SDH'**
  String get hearingImpaired;

  /// Framerate of a remote subtitle, shown in its detail line
  ///
  /// In en, this message translates to:
  /// **'{rate} fps'**
  String framerateFps(String rate);

  /// Audio channel count label
  ///
  /// In en, this message translates to:
  /// **'{count}ch'**
  String channelsCount(int count);

  /// Audio channel layout label for mono
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get mono;

  /// Audio channel layout label for stereo
  ///
  /// In en, this message translates to:
  /// **'Stereo'**
  String get stereo;

  /// Error message when user lacks subtitle management permission
  ///
  /// In en, this message translates to:
  /// **'Remote subtitle {action} requires the subtitle management permission for this user.'**
  String remoteSubtitlePermissionError(String action);

  /// Error message when item not found for subtitle operation
  ///
  /// In en, this message translates to:
  /// **'Subtitle {action} didn\'t work: this title wasn\'t found.'**
  String remoteSubtitleNotFoundError(String action);

  /// Error message with detail for subtitle operation
  ///
  /// In en, this message translates to:
  /// **'Remote subtitle {action} failed: {detail}'**
  String remoteSubtitleDetailError(String action, String detail);

  /// Error message with HTTP status for subtitle operation
  ///
  /// In en, this message translates to:
  /// **'Subtitle {action} didn\'t work just now. Try again in a moment.'**
  String remoteSubtitleHttpError(String action, int status);

  /// Generic error message for subtitle operation
  ///
  /// In en, this message translates to:
  /// **'Failed to {action} remote subtitles.'**
  String remoteSubtitleGenericError(String action);

  /// Type label for series file deletion
  ///
  /// In en, this message translates to:
  /// **'all downloaded episodes for \"{name}\"'**
  String deleteSeriesFiles(String name);

  /// Type label for season file deletion
  ///
  /// In en, this message translates to:
  /// **'all downloaded episodes in this season'**
  String get deleteSeasonFiles;

  /// Title for the still watching screen
  ///
  /// In en, this message translates to:
  /// **'Still Watching?'**
  String get stillWatching;

  /// Error when trailer stream cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Unable to load trailer stream.'**
  String get unableToLoadTrailerStream;

  /// Error when trailer loading times out
  ///
  /// In en, this message translates to:
  /// **'Trailer timed out while loading.'**
  String get trailerTimedOut;

  /// Error when trailer playback fails
  ///
  /// In en, this message translates to:
  /// **'Playback failed for this trailer.'**
  String get playbackFailedForTrailer;

  /// Photo counter showing current and total
  ///
  /// In en, this message translates to:
  /// **'{current} / {total}'**
  String photoCountOf(int current, int total);

  /// Snackbar message when casting is unavailable offline
  ///
  /// In en, this message translates to:
  /// **'Casting is unavailable during offline playback.'**
  String get castingUnavailableOffline;

  /// Error when a cast action fails
  ///
  /// In en, this message translates to:
  /// **'{label} action failed: {error}'**
  String castActionFailed(String label, String error);

  /// Error when setting cast volume fails
  ///
  /// In en, this message translates to:
  /// **'Failed to set cast volume: {error}'**
  String failedToSetCastVolume(String error);

  /// Title for cast controls dialog
  ///
  /// In en, this message translates to:
  /// **'{label} Controls'**
  String castControlsTitle(String label);

  /// Label for device volume control in cast dialog
  ///
  /// In en, this message translates to:
  /// **'Device Volume'**
  String get deviceVolume;

  /// Label when a feature is unavailable
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// Cast control action to sync playback position
  ///
  /// In en, this message translates to:
  /// **'Sync Position'**
  String get syncPosition;

  /// Cast control action to stop casting
  ///
  /// In en, this message translates to:
  /// **'Stop {label}'**
  String stopCast(String label);

  /// Empty state text for playback queue
  ///
  /// In en, this message translates to:
  /// **'Queue is empty'**
  String get queueIsEmpty;

  /// Fallback track name in queue
  ///
  /// In en, this message translates to:
  /// **'Track {number}'**
  String trackNumber(int number);

  /// Label for Jellyfin session remote playback
  ///
  /// In en, this message translates to:
  /// **'Remote Playback'**
  String get remotePlayback;

  /// Cast mini bar label for Google Cast
  ///
  /// In en, this message translates to:
  /// **'Casting to Google Cast'**
  String get castingToGoogleCast;

  /// Cast mini bar label for AirPlay
  ///
  /// In en, this message translates to:
  /// **'Casting via AirPlay'**
  String get castingViaAirPlay;

  /// Cast mini bar label for DLNA
  ///
  /// In en, this message translates to:
  /// **'Casting via DLNA'**
  String get castingViaDlna;

  /// Double-tap skip overlay duration label
  ///
  /// In en, this message translates to:
  /// **'{seconds} seconds'**
  String secondsCount(int seconds);

  /// OSD lock overlay hint
  ///
  /// In en, this message translates to:
  /// **'Long press to unlock'**
  String get longPressToUnlock;

  /// Label for subtitle off option
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// Fallback label for unnamed audio or subtitle stream
  ///
  /// In en, this message translates to:
  /// **'{streamType} {number}'**
  String streamTypeFallback(String streamType, int number);

  /// Label for automatic bitrate selection
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get auto;

  /// Bitrate option label in Mbps
  ///
  /// In en, this message translates to:
  /// **'{mbps} Mbps'**
  String bitrateValueMbps(int mbps);

  /// Label shown in stream info when a manual bitrate override is active
  ///
  /// In en, this message translates to:
  /// **'Bitrate Override'**
  String get bitrateOverride;

  /// Title for audio delay adjuster
  ///
  /// In en, this message translates to:
  /// **'Audio Delay'**
  String get audioDelay;

  /// Label for decreasing playback delay in milliseconds
  ///
  /// In en, this message translates to:
  /// **'-{value}ms'**
  String delayMinusMs(int value);

  /// Label for increasing playback delay in milliseconds
  ///
  /// In en, this message translates to:
  /// **'+{value}ms'**
  String delayPlusMs(int value);

  /// Title for subtitle delay adjuster
  ///
  /// In en, this message translates to:
  /// **'Subtitle Delay'**
  String get subtitleDelay;

  /// Button label to reset a value
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// Title for stream info sheet
  ///
  /// In en, this message translates to:
  /// **'Playback Information'**
  String get playbackInformation;

  /// Button in the stream info sheet that shows mpv's own statistics overlay; Shift+I is the keyboard shortcut
  ///
  /// In en, this message translates to:
  /// **'Show mpv Statistics (Shift+I)'**
  String get showMpvStats;

  /// Button in the stream info sheet that hides mpv's own statistics overlay; Shift+I is the keyboard shortcut
  ///
  /// In en, this message translates to:
  /// **'Hide mpv Statistics (Shift+I)'**
  String get hideMpvStats;

  /// Section header in stream info
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get playback;

  /// Stream info label for play method
  ///
  /// In en, this message translates to:
  /// **'Play Method'**
  String get playMethod;

  /// Play method label
  ///
  /// In en, this message translates to:
  /// **'Direct Play'**
  String get directPlay;

  /// Play method label
  ///
  /// In en, this message translates to:
  /// **'Transcoding'**
  String get transcoding;

  /// Stream info label for transcode reasons
  ///
  /// In en, this message translates to:
  /// **'Transcode Reasons'**
  String get transcodeReasons;

  /// Stream info label for player engine
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get player;

  /// Stream info label for media container
  ///
  /// In en, this message translates to:
  /// **'Container'**
  String get container;

  /// Stream info label for bitrate
  ///
  /// In en, this message translates to:
  /// **'Bitrate'**
  String get bitrate;

  /// Section header for video stream info
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// Stream info label for video resolution
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get resolution;

  /// Stream info label for HDR type
  ///
  /// In en, this message translates to:
  /// **'HDR'**
  String get hdr;

  /// Stream info label for whether HDR is reaching the display untouched
  ///
  /// In en, this message translates to:
  /// **'HDR output'**
  String get hdrOutput;

  /// Stream info value when HDR passthrough is running, e.g. 'Active — HDR10 (PQ, BT.2020)'
  ///
  /// In en, this message translates to:
  /// **'Active: {format}'**
  String hdrOutputActive(String format);

  /// Stream info value when native output is engaged but the window sits on a display without HDR, so the renderer is tone-mapping
  ///
  /// In en, this message translates to:
  /// **'Active, tone-mapped to SDR for this display'**
  String get hdrOutputActiveTonemapped;

  /// Stream info value when the display has not been switched into HDR
  ///
  /// In en, this message translates to:
  /// **'Inactive: the display is not in HDR mode'**
  String get hdrOutputDisplayNotHdr;

  /// Stream info value when the title itself is not HDR
  ///
  /// In en, this message translates to:
  /// **'Inactive: this is SDR'**
  String get hdrOutputContentSdr;

  /// Stream info value when the native HDR output preference is off
  ///
  /// In en, this message translates to:
  /// **'Inactive: turned off in Settings'**
  String get hdrOutputDisabled;

  /// Stream info value when the native HDR window could not be created
  ///
  /// In en, this message translates to:
  /// **'Inactive: it could not start, so the standard picture is used'**
  String get hdrOutputFailed;

  /// Settings label for sending HDR to the display untouched
  ///
  /// In en, this message translates to:
  /// **'Native HDR output'**
  String get nativeHdrOutput;

  /// Settings description for native HDR output
  ///
  /// In en, this message translates to:
  /// **'Sends HDR video to the display untouched instead of converting it to SDR. Used only when the display is already in HDR mode and the title is HDR.'**
  String get nativeHdrOutputDescription;

  /// Stream info label for codec
  ///
  /// In en, this message translates to:
  /// **'Codec'**
  String get codec;

  /// Stream info label for video bitrate
  ///
  /// In en, this message translates to:
  /// **'Video Bitrate'**
  String get videoBitrate;

  /// Stream info label for track name
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get track;

  /// Stream info label for audio channels
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get channels;

  /// Stream info label for audio bitrate
  ///
  /// In en, this message translates to:
  /// **'Audio Bitrate'**
  String get audioBitrate;

  /// Stream info label for audio sample rate
  ///
  /// In en, this message translates to:
  /// **'Sample Rate'**
  String get sampleRate;

  /// Stream info label for subtitle format
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get format;

  /// Stream info label for subtitle type
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// Subtitle type label for external subtitles
  ///
  /// In en, this message translates to:
  /// **'External'**
  String get external;

  /// Subtitle type label for embedded subtitles
  ///
  /// In en, this message translates to:
  /// **'Embedded'**
  String get embedded;

  /// A row in the soundtrack picker whose stream names no language. RULE 13: the old row put the codec here - EAC3, AC3, DTS - which is the machinery's name for the file and means nothing to a viewer choosing what to listen to. Never put a codec, a container or a channel-layout string back in this row.
  ///
  /// In en, this message translates to:
  /// **'Soundtrack'**
  String get soundtrackUnnamed;

  /// A row in the subtitle picker whose stream names no language. RULE 13: the old row read SUBRIP - Embedded. The subtitle format and where the file lives are machinery, and a viewer cannot act on either, so neither belongs in this row.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get subtitlesUnnamed;

  /// A row in a subtitle picker whose stream says its language is not known (no language tag, or one meaning undetermined). Such subtitles are always offered, beside the languages chosen in Settings, and labelled with this so the viewer knows why they are there.
  ///
  /// In en, this message translates to:
  /// **'Unknown language'**
  String get subtitlesLanguageUnknown;

  /// Settings > Subtitles: the row, and the page it opens, that choose which languages the subtitle menus list.
  ///
  /// In en, this message translates to:
  /// **'Subtitle languages'**
  String get subtitleLanguages;

  /// Settings > Subtitles > Subtitle languages: the line under the page title saying what the choice does.
  ///
  /// In en, this message translates to:
  /// **'Subtitle menus list only these languages. Subtitles in an unknown language are always listed.'**
  String get subtitleLanguagesDescription;

  /// Settings > Subtitles > Subtitle languages: the first row; on, every subtitle a video has is listed.
  ///
  /// In en, this message translates to:
  /// **'Show all languages'**
  String get subtitleLanguagesShowAll;

  /// Settings > Subtitles > Subtitle languages: the line under Show all languages.
  ///
  /// In en, this message translates to:
  /// **'List every subtitle a video has'**
  String get subtitleLanguagesShowAllSubtitle;

  /// Settings > Subtitles: what the Subtitle languages row shows while Show all languages is on.
  ///
  /// In en, this message translates to:
  /// **'All languages'**
  String get subtitleLanguagesAll;

  /// Settings > Subtitles: what the Subtitle languages row shows when more than three are chosen, as in English, French, Polish and 2 more.
  ///
  /// In en, this message translates to:
  /// **'{names} and {count} more'**
  String subtitleLanguagesSummaryMore(String names, int count);

  /// Settings > Subtitles > Subtitle languages: the line under a language that is always listed because it is the default or fallback subtitle language set above it, and so cannot be turned off here.
  ///
  /// In en, this message translates to:
  /// **'Your default or fallback subtitle language'**
  String get subtitleLanguagesAlwaysShown;

  /// A subtitle picker row for a stream with a title of its own but no known language, as in Signs, unknown language. The same rule as subtitlesLanguageUnknown.
  ///
  /// In en, this message translates to:
  /// **'{title}, unknown language'**
  String subtitlesLanguageUnknownNamed(String title);

  /// Added after the language on a soundtrack or subtitle row that carries commentary, as in English, commentary. Lower case on purpose: it runs on after the language in the same phrase.
  ///
  /// In en, this message translates to:
  /// **'commentary'**
  String get trackCommentary;

  /// Added after the language on a soundtrack row that narrates the action for blind and partially sighted viewers, as in English, describes the picture. Said in plain words rather than as Audio Description, which is the broadcaster's term.
  ///
  /// In en, this message translates to:
  /// **'describes the picture'**
  String get trackDescribesThePicture;

  /// Added after the language on a subtitle row for deaf and hard of hearing viewers, as in English, with sounds described. Said in plain words rather than as SDH, CC or Hearing Impaired, none of which a household would recognise.
  ///
  /// In en, this message translates to:
  /// **'with sounds described'**
  String get trackWithSoundsDescribed;

  /// Added after the language on a forced subtitle row, which shows only where somebody on screen speaks a different language, as in English, for other languages. Said in plain words rather than as Forced.
  ///
  /// In en, this message translates to:
  /// **'for other languages'**
  String get trackForOtherLanguages;

  /// Counts off two or more soundtrack or subtitle rows that would otherwise read exactly the same, as in English (1) and English (2). RULE 13: a number is the disambiguator because it is something anyone can follow. Never tell two rows apart by their codec, their bitrate or their file name.
  ///
  /// In en, this message translates to:
  /// **'{label} ({number})'**
  String trackChoiceNumbered(String label, int number);

  /// Fallback error message for cast session errors
  ///
  /// In en, this message translates to:
  /// **'{protocol} session error'**
  String castSessionError(String protocol);

  /// Error when loading book details fails
  ///
  /// In en, this message translates to:
  /// **'Failed to load book details: {error}'**
  String failedToLoadBookDetails(String error);

  /// Fallback message when EPUB cannot render on current platform
  ///
  /// In en, this message translates to:
  /// **'EPUB rendering in-app is not available on this platform yet.'**
  String get epubUnavailableOnPlatform;

  /// Fallback message for unsupported document format
  ///
  /// In en, this message translates to:
  /// **'This format (.{extension}) cannot be rendered in-app yet.'**
  String formatCannotRenderInApp(String extension);

  /// Fallback message when embedded renderer unavailable
  ///
  /// In en, this message translates to:
  /// **'Embedded document rendering is unavailable on this platform.'**
  String get embeddedRenderingUnavailable;

  /// Error when external viewer fails to open
  ///
  /// In en, this message translates to:
  /// **'Could not open external viewer.'**
  String get couldNotOpenExternalViewer;

  /// Error when in-app reader fails to open
  ///
  /// In en, this message translates to:
  /// **'Failed to open in-app reader: {error}'**
  String failedToOpenInAppReader(String error);

  /// Snackbar when bookmark already exists
  ///
  /// In en, this message translates to:
  /// **'Bookmark already saved at {label}.'**
  String bookmarkAlreadySaved(String label);

  /// Snackbar confirming bookmark was added
  ///
  /// In en, this message translates to:
  /// **'Bookmark added: {label}'**
  String bookmarkAdded(String label);

  /// Empty state for bookmarks sheet
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet.\nTap the bookmark icon while reading to save your position.'**
  String get noBookmarksYet;

  /// Empty state for table of contents panel
  ///
  /// In en, this message translates to:
  /// **'No table of contents available'**
  String get noTableOfContentsAvailable;

  /// Page number label in TOC or position
  ///
  /// In en, this message translates to:
  /// **'Page {number}'**
  String pageLabel(int number);

  /// Generic position label
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get position;

  /// Default title for book reader screen
  ///
  /// In en, this message translates to:
  /// **'Book Reader'**
  String get bookReader;

  /// Chip label showing file format
  ///
  /// In en, this message translates to:
  /// **'Format: .{extension}'**
  String formatExtension(String extension);

  /// Chip label showing reading progress
  ///
  /// In en, this message translates to:
  /// **'{percent}% read'**
  String percentRead(String percent);

  /// Button label while updating
  ///
  /// In en, this message translates to:
  /// **'Updating...'**
  String get updating;

  /// Button or menu item to mark as unread
  ///
  /// In en, this message translates to:
  /// **'Mark Unread'**
  String get markUnread;

  /// Button or menu item to mark as read
  ///
  /// In en, this message translates to:
  /// **'Mark as Read'**
  String get markAsRead;

  /// Button or menu item to reload the reader
  ///
  /// In en, this message translates to:
  /// **'Reload Reader'**
  String get reloadReader;

  /// Empty state for comic reader
  ///
  /// In en, this message translates to:
  /// **'No pages found.'**
  String get noPagesFound;

  /// Error when comic page image cannot be decoded
  ///
  /// In en, this message translates to:
  /// **'Failed to decode page image.'**
  String get failedToDecodePageImage;

  /// Tooltip for reset zoom button
  ///
  /// In en, this message translates to:
  /// **'Reset Zoom ({zoom}x)'**
  String resetZoom(String zoom);

  /// Tooltip for single page spread mode
  ///
  /// In en, this message translates to:
  /// **'Single Page'**
  String get singlePage;

  /// Tooltip for two-page spread mode
  ///
  /// In en, this message translates to:
  /// **'Two-Page Spread'**
  String get twoPageSpread;

  /// Tooltip for add bookmark button
  ///
  /// In en, this message translates to:
  /// **'Add Bookmark'**
  String get addBookmark;

  /// Menu item to view bookmarks
  ///
  /// In en, this message translates to:
  /// **'Bookmarks...'**
  String get bookmarksEllipsis;

  /// Snackbar confirming item marked as read
  ///
  /// In en, this message translates to:
  /// **'Marked as read'**
  String get markedAsRead;

  /// Snackbar confirming item marked as unread
  ///
  /// In en, this message translates to:
  /// **'Marked as unread'**
  String get markedAsUnread;

  /// Error when marking read/unread fails
  ///
  /// In en, this message translates to:
  /// **'Failed to update read state: {error}'**
  String failedToUpdateReadState(String error);

  /// Reader theme option for system default
  ///
  /// In en, this message translates to:
  /// **'Theme: System'**
  String get themeSystem;

  /// Reader theme option for light mode
  ///
  /// In en, this message translates to:
  /// **'Theme: Light'**
  String get themeLight;

  /// Reader theme option for dark mode
  ///
  /// In en, this message translates to:
  /// **'Theme: Dark'**
  String get themeDark;

  /// Reader theme option for sepia mode
  ///
  /// In en, this message translates to:
  /// **'Theme: Sepia'**
  String get themeSepia;

  /// Menu item to invert colors for fixed layout
  ///
  /// In en, this message translates to:
  /// **'Invert Colors (fixed layout)'**
  String get invertColorsFixedLayout;

  /// Menu item to invert colors for PDF
  ///
  /// In en, this message translates to:
  /// **'Invert Colors (PDF)'**
  String get invertColorsPdf;

  /// Loading text while reader is being prepared
  ///
  /// In en, this message translates to:
  /// **'Preparing in-app reader...'**
  String get preparingInAppReader;

  /// Error when PDF data cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'PDF data not available.'**
  String get pdfDataNotAvailable;

  /// Title for fallback reader mode
  ///
  /// In en, this message translates to:
  /// **'Reader fallback mode active'**
  String get readerFallbackModeActive;

  /// Fallback description when platform lacks document engine
  ///
  /// In en, this message translates to:
  /// **'This platform cannot host the embedded document engine for {extension} files.'**
  String platformCannotHostDocumentEngine(String extension);

  /// Hint text in fallback reader mode
  ///
  /// In en, this message translates to:
  /// **'Use Reload Reader after switching to a supported platform target (Android, iOS, macOS).'**
  String get reloadReaderPlatformHint;

  /// Button to open document in external viewer
  ///
  /// In en, this message translates to:
  /// **'Open Externally'**
  String get openExternally;

  /// Error when no EPUB chapters are found
  ///
  /// In en, this message translates to:
  /// **'No EPUB chapters found.'**
  String get noEpubChaptersFound;

  /// Error when reader has not finished initializing
  ///
  /// In en, this message translates to:
  /// **'Reader not ready.'**
  String get readerNotReady;

  /// Live TV series recordings label
  ///
  /// In en, this message translates to:
  /// **'Series Recordings'**
  String get seriesRecordings;

  /// Button label to jump to current time in guide
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get now;

  /// Sports category filter label
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get sports;

  /// News category filter label
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get news;

  /// Kids category filter label
  ///
  /// In en, this message translates to:
  /// **'Kids'**
  String get kids;

  /// Premiere category filter label
  ///
  /// In en, this message translates to:
  /// **'Premiere'**
  String get premiere;

  /// The guide's own name where no program or channel is focused yet. The guide is called Guide everywhere (2026-09-26); never "Guide Timeline" or "the grid".
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get guideTimeline;

  /// Error when guide data fails to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load guide: {error}'**
  String failedToLoadGuide(String error);

  /// Shown in place of the guide grid when loading fails. Fixed wording; the technical cause goes to the log, never the screen.
  ///
  /// In en, this message translates to:
  /// **'The guide couldn\'t be loaded. Try again in a moment.'**
  String get guideCouldNotLoad;

  /// Headline over the picture when a live channel's stream has stopped. {channel} is the number and name, e.g. 'N.1 KAAA'.
  ///
  /// In en, this message translates to:
  /// **'{channel} isn\'t coming through right now.'**
  String channelNotComingThrough(String channel);

  /// Headline over the picture when an antenna channel is not coming through because the aerial is getting nothing for it. {number} is the broadcast number without the sub-channel, e.g. '16' for N.1. Plain words for a viewer; never name the tuner or the server.
  ///
  /// In en, this message translates to:
  /// **'Channel {number} has no signal right now.'**
  String channelNoSignal(String number);

  /// Second line under channelNotComingThrough on the player, where a Try again button has focus.
  ///
  /// In en, this message translates to:
  /// **'Press Select to try again, or Guide to pick another channel.'**
  String get channelNotComingThroughRetryHint;

  /// Second line under channelNotComingThrough when the guide is open over the stopped picture.
  ///
  /// In en, this message translates to:
  /// **'Pick another channel, or press Menu to go back and try again.'**
  String get channelNotComingThroughGuideHint;

  /// Shown over the test card while a live channel is coming up, before the first frame. Replaces a black screen.
  ///
  /// In en, this message translates to:
  /// **'Tuning {channel}…'**
  String channelTuning(String channel);

  /// Second line of the tuning card for an ordinary channel.
  ///
  /// In en, this message translates to:
  /// **'This takes a moment on a big picture.'**
  String get channelTuningHint;

  /// The tuning card headline for CALM! TV. the owner asked for something witty rather than a channel number: the joke is that calm is the one thing that cannot be hurried.
  ///
  /// In en, this message translates to:
  /// **'Your calm is on its way.'**
  String get calmTuning;

  /// Second line of the CALM! TV tuning card.
  ///
  /// In en, this message translates to:
  /// **'It will not be hurried.'**
  String get calmTuningHint;

  /// Large first line on the test-card failure screen when an antenna channel's picture (or a recording still being made off the antenna) has stopped and the TV server answers, so the tuner's stream is what broke. Never for a film, an episode, an internet channel or a server that is down. Two short lines at most; household words only, never a component name.
  ///
  /// In en, this message translates to:
  /// **'Signal lost.'**
  String get failureSignalLostHeadline;

  /// Second line under failureSignalLostHeadline.
  ///
  /// In en, this message translates to:
  /// **'Check the antenna.'**
  String get failureSignalLostDetail;

  /// Large first line on the failure card when the picture stopped and nothing more specific is known: for a moment while the app asks the TV server, and for a film, an episode or a finished recording whose server answers. Never names the antenna or the internet, because neither has anything to do with a file from the library (the owner, 2026-10-24).
  ///
  /// In en, this message translates to:
  /// **'The picture stopped.'**
  String get failureStalledHeadline;

  /// Second line under failureStalledHeadline. The player keeps trying by itself; this says so.
  ///
  /// In en, this message translates to:
  /// **'Trying to get it back.'**
  String get failureStalledDetail;

  /// Large first line when the household's TV server (the media server) stopped answering during playback, for any source: a film, an episode, a recording, an internet channel, CALM! TV or an antenna channel. 'TV server' is the household's own word for it.
  ///
  /// In en, this message translates to:
  /// **'Lost the connection to the TV server.'**
  String get failureServerLostHeadline;

  /// Second line under failureServerLostHeadline, beside a slow spinner. The app asks the server again by itself and puts the picture back where it was the moment it answers; the viewer does nothing.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting…'**
  String get failureServerLostDetail;

  /// Second line under failureServerLostHeadline once the server has not answered for about two minutes; the Try again and Back buttons appear under it.
  ///
  /// In en, this message translates to:
  /// **'The TV server isn\'t answering yet. Still trying.'**
  String get failureServerLostWaitingDetail;

  /// Button on the lost-connection card after about two minutes: ask the TV server again now.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get failureTryAgainButton;

  /// Large first line when a channel that comes from the internet will not play while the TV server answers and the data allowance is not the reason: the fault is the channel's own source on the internet. failureChannelDownDetail follows.
  ///
  /// In en, this message translates to:
  /// **'This internet channel isn\'t answering.'**
  String get failureInternetChannelDownHeadline;

  /// Large first line on the test-card failure screen when a channel made in the house (CALM! TV, anything the server tags local) will not play but the TV server answers, so the fault is the channel itself; an internet channel says failureInternetChannelDownHeadline instead. Says nothing about the internet, because the previous wording blamed it and was wrong. Two short lines at most; household words only, never a component name.
  ///
  /// In en, this message translates to:
  /// **'This channel isn\'t coming through.'**
  String get failureChannelDownHeadline;

  /// Second line under failureChannelDownHeadline. Tells the viewer not to go and reset anything, and that the player keeps trying by itself.
  ///
  /// In en, this message translates to:
  /// **'Everything else is working. Trying again.'**
  String get failureChannelDownDetail;

  /// Large first line on the test-card failure screen when the household's internet-television allowance for the month is used up.
  ///
  /// In en, this message translates to:
  /// **'Data limit reached.'**
  String get failureDataLimitHeadline;

  /// Second line under failureDataLimitHeadline. {date} is a day and date only, e.g. 'Thursday, October 1'; never a time of day.
  ///
  /// In en, this message translates to:
  /// **'Back on {date}.'**
  String failureDataLimitDetail(String date);

  /// Second line under failureDataLimitHeadline when the date the allowance resets is not known.
  ///
  /// In en, this message translates to:
  /// **'Back next month.'**
  String get failureDataLimitNoDate;

  /// Under a playback failure: how to leave. The remote's button is called Back everywhere in the app (the exit sheet, the Remote buttons page); never Menu.
  ///
  /// In en, this message translates to:
  /// **'Press Back to go back.'**
  String get failureBackHint;

  /// Over a free internet channel that keeps stopping because the channel itself is sending its picture slower than it plays (not the home's connection, not the TV). Shown in the failure cards' style; the picture is kept at its size, since a smaller one would not help. No architecture words.
  ///
  /// In en, this message translates to:
  /// **'This internet channel is slow right now.'**
  String get failureSourceSlowHeadline;

  /// Second line under failureSourceSlowHeadline. Pausing lets the picture build up a lead; the card goes by itself once it plays smoothly.
  ///
  /// In en, this message translates to:
  /// **'It isn\'t sending fast enough. Pausing for a minute can help.'**
  String get failureSourceSlowDetail;

  /// Shown over black when a film, episode or recording could not be started, whatever the reason; failureBackHint follows on the next line. One plain sentence: never the player's or the server's own error text, a code, or a component name.
  ///
  /// In en, this message translates to:
  /// **'This couldn\'t be played right now.'**
  String get playbackCouldNotPlay;

  /// Shown when the viewer picks an Apple TV in the system AirPlay sheet while the phone reaches the server through the app's own tunnel and has no Wi-Fi address the Apple TV could fetch from (round 19: with one, the phone relays the picture). Household words; Screen Mirroring and Control Center are Apple's own names for them.
  ///
  /// In en, this message translates to:
  /// **'Away from home, the Apple TV needs this phone on the same Wi-Fi to show the picture. The sound still plays there. Join the Wi-Fi, or use Screen Mirroring in Control Center.'**
  String get airPlayAwayFromHome;

  /// Shown when, away from home, the Apple TV is handed the phone's own relay address and fetches the picture through the phone's connection to home (round 19).
  ///
  /// In en, this message translates to:
  /// **'Playing on the Apple TV through this phone. The picture is sized to what your connection to home can carry.'**
  String get airPlayThroughPhone;

  /// As airPlayThroughPhone, when the measured connection only carries the two smallest sizes (480p and under).
  ///
  /// In en, this message translates to:
  /// **'Playing on the Apple TV through this phone. Your connection to home is slow, so the picture will be small and may pause.'**
  String get airPlayThroughPhoneSmall;

  /// Shown when a hand-off through the phone's relay never started and the Apple TV never fetched anything from the phone: a hotel or guest network that isolates devices, or an Apple TV reached peer to peer with no route to the phone's Wi-Fi address.
  ///
  /// In en, this message translates to:
  /// **'The Apple TV could not reach this phone over this Wi-Fi. Some networks keep devices apart. Playing here instead. To show the picture, use Screen Mirroring in Control Center.'**
  String get airPlayReceiverCannotReachPhone;

  /// Shown when the picture handed to an Apple TV over AirPlay has not started within twenty seconds; the film goes on on the phone from the same place.
  ///
  /// In en, this message translates to:
  /// **'The Apple TV did not start playing. Playing here instead.'**
  String get airPlayDidNotStart;

  /// Shown when the viewer picks an Apple TV in the system AirPlay sheet while a downloaded item is playing: the television cannot fetch a file from the phone's storage.
  ///
  /// In en, this message translates to:
  /// **'A download plays on this phone only. To show it on the Apple TV, use Screen Mirroring in Control Center.'**
  String get airPlayNotFromThisPhone;

  /// In place of playbackCouldNotPlay (and of the channel notice headline) when the Apple TV itself cannot play: either it refused two plays in a row at the first frame with CoreMedia 'nope', or the picture stayed frozen on its first frame while the player said it was playing. Household words: what to do, never a code or a component name. Back and TV are the two buttons on the Siri Remote.
  ///
  /// In en, this message translates to:
  /// **'This Apple TV cannot play video right now. Restart it: hold Back and TV together until the light blinks. Then turn the TV and the receiver off and on.'**
  String get appleTvCannotPlay;

  /// The one button on the data-limit failure card; opens the channel guide.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get failureGuideButton;

  /// The live picture stopped coming while its sound went on, and opening the channel again did not bring it back (a broadcaster's stream breaking up overnight). Said of the channel, never of the television, the antenna or the connection.
  ///
  /// In en, this message translates to:
  /// **'This channel\'s picture has dropped out.'**
  String get failurePictureLostHeadline;

  /// As failurePictureLostHeadline, for a finished recording, a film or an episode, which is not a channel.
  ///
  /// In en, this message translates to:
  /// **'The picture has dropped out.'**
  String get failurePictureLostRecordingHeadline;

  /// Second line under failurePictureLostHeadline; the two buttons below it are failureTryAgainButton and failurePictureLostChannelsButton.
  ///
  /// In en, this message translates to:
  /// **'Try again, or change to another channel.'**
  String get failurePictureLostDetail;

  /// The second button on the picture-dropped-out notice; opens the channel guide to pick another channel.
  ///
  /// In en, this message translates to:
  /// **'Change channel'**
  String get failurePictureLostChannelsButton;

  /// Shown by the channel loader when the channel list or the channel itself cannot be fetched, or the fetch times out.
  ///
  /// In en, this message translates to:
  /// **'This channel couldn\'t be opened right now.'**
  String get channelCouldNotOpen;

  /// Second line under channelCouldNotOpen; a Try again button has focus.
  ///
  /// In en, this message translates to:
  /// **'Press Select to try again, or Menu to go back.'**
  String get channelCouldNotOpenHint;

  /// The guide when its filter matches no channel. Says what is here and the one thing to do next, in a sentence; All is the filter's own name for every channel.
  ///
  /// In en, this message translates to:
  /// **'No channels match this. Choose All to see every channel.'**
  String get noChannelsFound;

  /// The guide when the lineup has no channel at all. Says what is here and what to do, in a sentence.
  ///
  /// In en, this message translates to:
  /// **'No channels are here yet. Try again in a moment.'**
  String get noChannelsYet;

  /// Badge label shown on currently airing programs
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get liveBadge;

  /// Guide card line for the upcoming program, e.g. 'Next: 9:00 PM  The News'
  ///
  /// In en, this message translates to:
  /// **'Next: {time}  {title}'**
  String guideNextProgram(String time, String title);

  /// Remaining time of the current program, under an hour
  ///
  /// In en, this message translates to:
  /// **'{minutes}m left'**
  String guideMinutesLeft(int minutes);

  /// Remaining time of the current program, whole hours
  ///
  /// In en, this message translates to:
  /// **'{hours}h left'**
  String guideHoursLeft(int hours);

  /// Remaining time of the current program, hours and minutes
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m left'**
  String guideHoursMinutesLeft(int hours, int minutes);

  /// Movie category chip label
  ///
  /// In en, this message translates to:
  /// **'Movie'**
  String get movie;

  /// Snackbar confirmation after removing a channel from favorites
  ///
  /// In en, this message translates to:
  /// **'Removed from favorite channels'**
  String get removedFromFavoriteChannels;

  /// Snackbar confirmation after adding a channel to favorites
  ///
  /// In en, this message translates to:
  /// **'Added to favorite channels'**
  String get addedToFavoriteChannels;

  /// Error when toggling channel favorite fails
  ///
  /// In en, this message translates to:
  /// **'Failed to update favorite channel'**
  String get failedToUpdateFavoriteChannel;

  /// Button label to remove a channel from favorites
  ///
  /// In en, this message translates to:
  /// **'Unfavorite Channel'**
  String get unfavoriteChannel;

  /// Button label to add a channel to favorites
  ///
  /// In en, this message translates to:
  /// **'Favorite Channel'**
  String get favoriteChannel;

  /// Button label to schedule a live TV recording
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get record;

  /// Button label to cancel one scheduled live TV recording. The one wording for cancelling one showing (2026-09-26).
  ///
  /// In en, this message translates to:
  /// **'Cancel this recording'**
  String get cancelRecordingAction;

  /// Snackbar confirmation after scheduling a live TV program recording
  ///
  /// In en, this message translates to:
  /// **'Program set to record'**
  String get programSetToRecord;

  /// Snackbar confirmation after cancelling a live TV recording
  ///
  /// In en, this message translates to:
  /// **'Recording canceled'**
  String get recordingCancelled;

  /// Error when creating a live TV recording fails
  ///
  /// In en, this message translates to:
  /// **'Unable to create recording'**
  String get unableToCreateRecording;

  /// Button label to record every showing of a live TV series. The same words as the record sheet and the long-press menu (2026-09-26).
  ///
  /// In en, this message translates to:
  /// **'Record every episode'**
  String get recordSeries;

  /// Snackbar confirmation after scheduling a live TV series recording
  ///
  /// In en, this message translates to:
  /// **'Series set to record'**
  String get seriesSetToRecord;

  /// Snackbar confirmation after cancelling a live TV series recording
  ///
  /// In en, this message translates to:
  /// **'Series recording canceled'**
  String get seriesRecordingCancelled;

  /// Error when creating a live TV series recording fails
  ///
  /// In en, this message translates to:
  /// **'Unable to create series recording'**
  String get unableToCreateSeriesRecording;

  /// Button label to start watching a channel
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get watch;

  /// Button label to close a dialog
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Error when live TV channel playback fails
  ///
  /// In en, this message translates to:
  /// **'Failed to play {name}'**
  String failedToPlayChannel(String name);

  /// Error when recordings fail to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load recordings'**
  String get failedToLoadRecordings;

  /// Section title for upcoming scheduled recordings
  ///
  /// In en, this message translates to:
  /// **'Scheduled in Next 24 Hours'**
  String get scheduledInNext24Hours;

  /// Section title for recently completed recordings
  ///
  /// In en, this message translates to:
  /// **'Recent Recordings'**
  String get recentRecordings;

  /// Section title for TV series recordings
  ///
  /// In en, this message translates to:
  /// **'TV Series'**
  String get tvSeries;

  /// Error when schedule fails to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load schedule'**
  String get failedToLoadSchedule;

  /// Empty state when no recordings are scheduled. Says what is here (nothing yet) and the one thing to do next, in a sentence, the way the Recording Manager's empty state does.
  ///
  /// In en, this message translates to:
  /// **'Nothing is scheduled to record yet. Find a program in the Guide and press Record, and it will show up here.'**
  String get noScheduledRecordings;

  /// Dialog title for cancelling one scheduled recording.
  ///
  /// In en, this message translates to:
  /// **'Cancel this recording?'**
  String get cancelRecording;

  /// Confirmation message for cancelling a scheduled recording
  ///
  /// In en, this message translates to:
  /// **'Cancel scheduled recording of \"{name}\"?'**
  String cancelScheduledRecordingOf(String name);

  /// Negative dialog button label
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// Confirmation button to cancel a recording
  ///
  /// In en, this message translates to:
  /// **'Yes, Cancel'**
  String get yesCancel;

  /// The safe answer in the Cancel this recording? question: leaves the scheduled recording booked. A verb, the way the other answer, Cancel this recording, is one. Sentence case, like every "Keep ..." answer in the app.
  ///
  /// In en, this message translates to:
  /// **'Keep recording'**
  String get keepRecording;

  /// Error when cancelling a recording fails
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel recording'**
  String get failedToCancelRecording;

  /// Shown in place of the Recordings list when loading fails, above a Try Again button. Fixed wording in the guide's house style (guideCouldNotLoad); the technical cause never reaches the screen.
  ///
  /// In en, this message translates to:
  /// **'Recordings couldn\'t be loaded. Try again in a moment.'**
  String get recordingsCouldNotLoad;

  /// Shown in place of the list of upcoming recordings when loading fails, above a Try Again button. Fixed wording; the technical cause never reaches the screen.
  ///
  /// In en, this message translates to:
  /// **'The schedule couldn\'t be loaded. Try again in a moment.'**
  String get scheduleCouldNotLoad;

  /// Brief notice when cancelling an upcoming recording fails. Fixed wording; the technical cause never reaches the screen.
  ///
  /// In en, this message translates to:
  /// **'That recording couldn\'t be canceled. Try again in a moment.'**
  String get recordingCouldNotCancel;

  /// Brief notice when asking to record a programme fails. Fixed wording; the technical cause never reaches the screen.
  ///
  /// In en, this message translates to:
  /// **'That recording couldn\'t be set up. Try again in a moment.'**
  String get recordingCouldNotSet;

  /// Brief notice when asking to record every episode of a series fails. Fixed wording; the technical cause never reaches the screen.
  ///
  /// In en, this message translates to:
  /// **'The series couldn\'t be set to record. Try again in a moment.'**
  String get seriesRecordingCouldNotSet;

  /// Brief notice when cancelling a series recording fails. Fixed wording; the technical cause never reaches the screen.
  ///
  /// In en, this message translates to:
  /// **'The series recording couldn\'t be canceled. Try again in a moment.'**
  String get seriesRecordingCouldNotCancel;

  /// Brief notice when adding a channel to, or removing it from, the favorite channels fails. Fixed wording; the technical cause never reaches the screen.
  ///
  /// In en, this message translates to:
  /// **'Favorite channels couldn\'t be changed. Try again in a moment.'**
  String get favoriteChannelsCouldNotChange;

  /// Error when series recordings fail to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load series recordings'**
  String get failedToLoadSeriesRecordings;

  /// Empty state when no series recordings exist
  ///
  /// In en, this message translates to:
  /// **'No series recordings'**
  String get noSeriesRecordings;

  /// Button label to cancel a series recording
  ///
  /// In en, this message translates to:
  /// **'Cancel Series Recording'**
  String get cancelSeriesRecording;

  /// Dialog title for cancelling a series recording
  ///
  /// In en, this message translates to:
  /// **'Cancel Series Recording?'**
  String get cancelSeriesRecordingQuestion;

  /// Confirmation message for stopping a series recording
  ///
  /// In en, this message translates to:
  /// **'Stop recording \"{name}\"?'**
  String stopRecordingName(String name);

  /// Error when cancelling a series recording fails
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel series recording'**
  String get failedToCancelSeriesRecording;

  /// Search hint when scoped to a specific library
  ///
  /// In en, this message translates to:
  /// **'Search this library...'**
  String get searchThisLibrary;

  /// Search hint placeholder
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get searchEllipsis;

  /// Shown when search returns no results
  ///
  /// In en, this message translates to:
  /// **'Nothing matched \"{query}\". Try fewer or different words.'**
  String noResultsForQuery(String query);

  /// DEAD STRING, DO NOT USE. It printed the raw exception (host names, HTTP codes, Dio text) on the television, which is a standing rule 13 violation. The search screen now draws searchDidNotWork instead. Kept only because every translation file still carries it with its placeholder; removing it here would make gen-l10n emit 'Search failed: null' in sixty-odd locales.
  ///
  /// In en, this message translates to:
  /// **'Search failed: {error}'**
  String searchFailedError(String error);

  /// Shown in place of the search results when the search itself fails. Replaces searchFailedError, which printed the raw exception on the television. Deliberately carries NO placeholder: standing rule 13 says the viewer never meets the machinery. SearchViewModel.errorMessage still holds the exception for the log.
  ///
  /// In en, this message translates to:
  /// **'Search didn\'t work just now. Try again in a moment.'**
  String get searchDidNotWork;

  /// Header for selecting Seerr authentication account type
  ///
  /// In en, this message translates to:
  /// **'Discover Account Type'**
  String get seerrAccountType;

  /// Auth option label for Seerr sign in using Jellyfin credentials
  ///
  /// In en, this message translates to:
  /// **'Server account'**
  String get jellyfinAccount;

  /// Auth option label for Seerr sign in using local Seerr credentials
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get localAccount;

  /// Header title for saved/downloaded media screen
  ///
  /// In en, this message translates to:
  /// **'Saved Media'**
  String get savedMedia;

  /// Filter label for TV shows
  ///
  /// In en, this message translates to:
  /// **'TV Shows'**
  String get tvShows;

  /// Filter label for music
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get music;

  /// Section title for downloaded music albums
  ///
  /// In en, this message translates to:
  /// **'Music Albums'**
  String get musicAlbums;

  /// Shown when no items match the selected filter
  ///
  /// In en, this message translates to:
  /// **'No media in this filter'**
  String get noMediaInFilter;

  /// Shown when no media has been downloaded
  ///
  /// In en, this message translates to:
  /// **'No downloaded media yet'**
  String get noDownloadedMediaYet;

  /// Button to navigate to the library
  ///
  /// In en, this message translates to:
  /// **'Browse Library'**
  String get browseLibrary;

  /// Dialog title for deleting a download
  ///
  /// In en, this message translates to:
  /// **'Delete Download'**
  String get deleteDownload;

  /// Confirmation to delete a downloaded item and its files
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\" and its files?'**
  String removeItemAndFiles(String name);

  /// Number of tracks in an album
  ///
  /// In en, this message translates to:
  /// **'{count} tracks'**
  String tracksCount(int count);

  /// Fallback name for an album
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get album;

  /// Button to play an album
  ///
  /// In en, this message translates to:
  /// **'Play Album'**
  String get playAlbum;

  /// Error when loading an album fails
  ///
  /// In en, this message translates to:
  /// **'Failed to load album: {error}'**
  String failedToLoadAlbum(String error);

  /// Shown when an album has no downloaded tracks
  ///
  /// In en, this message translates to:
  /// **'No downloaded tracks found for {name}.'**
  String noDownloadedTracksForAlbum(String name);

  /// Fallback name for a season
  ///
  /// In en, this message translates to:
  /// **'Season'**
  String get season;

  /// Error when loading episodes fails
  ///
  /// In en, this message translates to:
  /// **'Error loading episodes'**
  String get errorLoadingEpisodes;

  /// Shown when no episodes have been downloaded
  ///
  /// In en, this message translates to:
  /// **'No downloaded episodes'**
  String get noDownloadedEpisodes;

  /// Dialog title for deleting an episode
  ///
  /// In en, this message translates to:
  /// **'Delete Episode'**
  String get deleteEpisode;

  /// Confirmation to remove an item by name
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\"?'**
  String removeName(String name);

  /// Duration in minutes
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String durationMinutes(int minutes);

  /// Season and episode label like S1 E2
  ///
  /// In en, this message translates to:
  /// **'S{season} E{episode}'**
  String seasonEpisodeLabel(int season, int episode);

  /// Episode label with number
  ///
  /// In en, this message translates to:
  /// **'Episode {number}'**
  String episodeNumber(int number);

  /// Shown when a series cannot be found
  ///
  /// In en, this message translates to:
  /// **'Series not found'**
  String get seriesNotFound;

  /// Error when loading a series fails
  ///
  /// In en, this message translates to:
  /// **'Error loading series'**
  String get errorLoadingSeries;

  /// Section title for downloaded episodes
  ///
  /// In en, this message translates to:
  /// **'Downloaded Episodes'**
  String get downloadedEpisodes;

  /// Season label with number
  ///
  /// In en, this message translates to:
  /// **'Season {number}'**
  String seasonNumber(int number);

  /// Compact season chip label
  ///
  /// In en, this message translates to:
  /// **'S{number}'**
  String seasonChip(int number);

  /// Label for special episodes
  ///
  /// In en, this message translates to:
  /// **'Specials'**
  String get specials;

  /// Dialog title for deleting a season
  ///
  /// In en, this message translates to:
  /// **'Delete Season'**
  String get deleteSeason;

  /// Confirmation to delete all episodes in a season
  ///
  /// In en, this message translates to:
  /// **'Delete all downloaded episodes in {season}?'**
  String deleteAllEpisodesInSeason(String season);

  /// Number of episodes with pluralization
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 episode} other{{count} episodes}}'**
  String episodeCount(int count);

  /// Title for the storage management screen
  ///
  /// In en, this message translates to:
  /// **'Storage Management'**
  String get storageManagement;

  /// Section title for storage breakdown
  ///
  /// In en, this message translates to:
  /// **'Storage Breakdown'**
  String get storageBreakdown;

  /// Section title for downloaded items list
  ///
  /// In en, this message translates to:
  /// **'Downloaded Items'**
  String get downloadedItems;

  /// Button and dialog title for deleting all downloads
  ///
  /// In en, this message translates to:
  /// **'Delete All Downloads'**
  String get deleteAllDownloads;

  /// Warning message when deleting all downloads
  ///
  /// In en, this message translates to:
  /// **'This will remove all downloaded media files and cannot be undone.'**
  String get deleteAllDownloadsWarning;

  /// Button to confirm deleting all items
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get deleteAll;

  /// Dialog title for deleting selected items
  ///
  /// In en, this message translates to:
  /// **'Delete Selected'**
  String get deleteSelected;

  /// Confirmation to delete selected downloaded items
  ///
  /// In en, this message translates to:
  /// **'Delete {count} downloaded items?'**
  String deleteSelectedCount(int count);

  /// Storage breakdown label for music and audiobooks
  ///
  /// In en, this message translates to:
  /// **'Music & Audiobooks'**
  String get musicAndAudiobooks;

  /// Storage breakdown label for images
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get images;

  /// Storage breakdown label for database
  ///
  /// In en, this message translates to:
  /// **'Database'**
  String get database;

  /// Text showing storage used of total limit
  ///
  /// In en, this message translates to:
  /// **'of {limit} limit'**
  String ofStorageLimit(String limit);

  /// Settings screen title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Hint text in the settings search field
  ///
  /// In en, this message translates to:
  /// **'Search settings'**
  String get settingsSearchHint;

  /// Auth settings section title
  ///
  /// In en, this message translates to:
  /// **'Authentication'**
  String get authentication;

  /// Auth settings description
  ///
  /// In en, this message translates to:
  /// **'Auto login, server management'**
  String get autoLoginServerManagement;

  /// PIN code settings title
  ///
  /// In en, this message translates to:
  /// **'PIN Code'**
  String get pinCode;

  /// PIN code settings description
  ///
  /// In en, this message translates to:
  /// **'Set up PIN code protection'**
  String get setUpPinCodeProtection;

  /// Parental controls settings title
  ///
  /// In en, this message translates to:
  /// **'Parental Controls'**
  String get parentalControls;

  /// Parental controls description
  ///
  /// In en, this message translates to:
  /// **'Ratings this profile never sees'**
  String get contentRatingRestrictions;

  /// Playback settings description
  ///
  /// In en, this message translates to:
  /// **'Bitrate, resolution, behavior'**
  String get bitRateResolutionBehavior;

  /// Subtitle settings description
  ///
  /// In en, this message translates to:
  /// **'Language, size, appearance'**
  String get languageSizeAppearance;

  /// Download settings description
  ///
  /// In en, this message translates to:
  /// **'Quality, storage'**
  String get qualityStorage;

  /// Plugin settings description
  ///
  /// In en, this message translates to:
  /// **'Server sync and plugin status'**
  String get serverSyncAndPluginStatus;

  /// Seerr settings description
  ///
  /// In en, this message translates to:
  /// **'Media request integration'**
  String get mediaRequestIntegration;

  /// Button to switch to a different server
  ///
  /// In en, this message translates to:
  /// **'Switch Server'**
  String get switchServer;

  /// Button to sign out
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// About settings description
  ///
  /// In en, this message translates to:
  /// **'Version, licenses'**
  String get versionLicenses;

  /// Account section title
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// Account section description
  ///
  /// In en, this message translates to:
  /// **'Sign-in and security'**
  String get signInAndSecurity;

  /// Administration section title
  ///
  /// In en, this message translates to:
  /// **'Administration'**
  String get administration;

  /// Administration section description
  ///
  /// In en, this message translates to:
  /// **'Server settings, users, libraries'**
  String get serverSettingsUsersLibraries;

  /// Customization section title
  ///
  /// In en, this message translates to:
  /// **'Customization'**
  String get customization;

  /// Customization section description
  ///
  /// In en, this message translates to:
  /// **'Theme and layout'**
  String get themeAndLayout;

  /// Playback section description variant
  ///
  /// In en, this message translates to:
  /// **'Video and subtitles'**
  String get videoAndSubtitles;

  /// Integrations section title
  ///
  /// In en, this message translates to:
  /// **'Integrations'**
  String get integrations;

  /// Integrations section description
  ///
  /// In en, this message translates to:
  /// **'Plugin and requests'**
  String get pluginAndRequests;

  /// Settings screen subtitle
  ///
  /// In en, this message translates to:
  /// **'Customize account, playback, and interface behavior'**
  String get customizeAccountPlaybackInterface;

  /// Number of options in a settings section
  ///
  /// In en, this message translates to:
  /// **'{count} options'**
  String optionsCount(int count);

  /// Appearance settings title
  ///
  /// In en, this message translates to:
  /// **'Theme & Appearance'**
  String get themeAndAppearance;

  /// Setting for focus border color
  ///
  /// In en, this message translates to:
  /// **'Focus Border Color'**
  String get focusBorderColor;

  /// Setting controlling whether a focus outline is drawn on top of the focus lift
  ///
  /// In en, this message translates to:
  /// **'Focus Outline'**
  String get focusOutline;

  /// Explanation under the focus outline setting
  ///
  /// In en, this message translates to:
  /// **'Apple TV shows what is selected by lifting it. Turn the outline on if you would rather also see a border around it.'**
  String get focusOutlineDescription;

  /// Focus outline mode that follows the system accessibility settings
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get focusOutlineAuto;

  /// Focus outline mode that always draws the outline
  ///
  /// In en, this message translates to:
  /// **'Always Show'**
  String get focusOutlineAlways;

  /// Focus outline mode that never draws the outline
  ///
  /// In en, this message translates to:
  /// **'Never Show'**
  String get focusOutlineNever;

  /// Setting for watched indicator display
  ///
  /// In en, this message translates to:
  /// **'Watched Indicators'**
  String get watchedIndicators;

  /// Option: always
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get always;

  /// Option: only show the label on rows holding both movies and series
  ///
  /// In en, this message translates to:
  /// **'Mixed rows only'**
  String get mixedRowsOnly;

  /// Option: hide unwatched indicators
  ///
  /// In en, this message translates to:
  /// **'Hide Unwatched'**
  String get hideUnwatched;

  /// Option: episodes only
  ///
  /// In en, this message translates to:
  /// **'Episodes Only'**
  String get episodesOnly;

  /// Option: never
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get never;

  /// Setting for focus expansion animation
  ///
  /// In en, this message translates to:
  /// **'Focus Expansion Animation'**
  String get focusExpansionAnimation;

  /// Setting for UI scaling
  ///
  /// In en, this message translates to:
  /// **'UI Scaling'**
  String get desktopUiScale;

  /// Description for focus expansion animation
  ///
  /// In en, this message translates to:
  /// **'Scale focused or hovered cards and tiles'**
  String get scaleFocusedCards;

  /// Setting for background backdrops
  ///
  /// In en, this message translates to:
  /// **'Background Backdrops'**
  String get backgroundBackdrops;

  /// Description for background backdrops
  ///
  /// In en, this message translates to:
  /// **'Show backdrop images behind content'**
  String get showBackdropImages;

  /// Setting for series thumbnails
  ///
  /// In en, this message translates to:
  /// **'Display Series Thumbnails'**
  String get seriesThumbnails;

  /// Description for series thumbnails setting
  ///
  /// In en, this message translates to:
  /// **'For TV series, use the main series artwork instead of the episode thumbnail.'**
  String get seriesThumbnailsDescription;

  /// Setting for home row info overlay
  ///
  /// In en, this message translates to:
  /// **'Home Row Info Overlay'**
  String get homeRowInfoOverlay;

  /// Description for home row info overlay
  ///
  /// In en, this message translates to:
  /// **'Show title and metadata when browsing home rows'**
  String get showTitleMetadataOnHomeRows;

  /// Setting for clock display
  ///
  /// In en, this message translates to:
  /// **'Clock Display'**
  String get clockDisplay;

  /// Option: show in menus
  ///
  /// In en, this message translates to:
  /// **'In Menus'**
  String get inMenus;

  /// Option: show in video
  ///
  /// In en, this message translates to:
  /// **'In Video'**
  String get inVideo;

  /// Setting for seasonal visual effects
  ///
  /// In en, this message translates to:
  /// **'Seasonal Effects'**
  String get seasonalEffects;

  /// Description for seasonal effects settings
  ///
  /// In en, this message translates to:
  /// **'Visual effects and seasonal decorations'**
  String get seasonalEffectsDescription;

  /// Seasonal effect: snow
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get snow;

  /// Seasonal effect: fireworks
  ///
  /// In en, this message translates to:
  /// **'Fireworks'**
  String get fireworks;

  /// Seasonal effect: confetti
  ///
  /// In en, this message translates to:
  /// **'Confetti'**
  String get confetti;

  /// Seasonal effect: falling leaves
  ///
  /// In en, this message translates to:
  /// **'Falling Leaves'**
  String get fallingLeaves;

  /// Setting for theme music
  ///
  /// In en, this message translates to:
  /// **'Theme Music'**
  String get themeMusic;

  /// Description for theme music setting
  ///
  /// In en, this message translates to:
  /// **'Play theme music on detail pages'**
  String get playThemeMusicOnDetailPages;

  /// Setting for theme music volume
  ///
  /// In en, this message translates to:
  /// **'Theme Music Volume'**
  String get themeMusicVolume;

  /// Subtitle for the Theme Music settings sub-category tile
  ///
  /// In en, this message translates to:
  /// **'Detail pages, home rows, and volume'**
  String get themeMusicSettingsSubtitle;

  /// Percentage display
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String percentValue(int value);

  /// Setting for theme music on home rows
  ///
  /// In en, this message translates to:
  /// **'Theme Music on Home Rows'**
  String get themeMusicOnHomeRows;

  /// Description for theme music on home rows
  ///
  /// In en, this message translates to:
  /// **'Play when browsing Home'**
  String get playWhenBrowsingHomeScreen;

  /// Setting to loop the theme music
  ///
  /// In en, this message translates to:
  /// **'Loop Theme Music'**
  String get loopThemeMusic;

  /// Description for the loop theme music setting
  ///
  /// In en, this message translates to:
  /// **'Repeat the track instead of playing it once'**
  String get loopThemeMusicSubtitle;

  /// Setting for details background blur
  ///
  /// In en, this message translates to:
  /// **'Details Background Blur'**
  String get detailsBackgroundBlur;

  /// Setting for details background opacity on modern screens
  ///
  /// In en, this message translates to:
  /// **'Details Background Opacity'**
  String get detailsBackgroundOpacity;

  /// Pixel value display
  ///
  /// In en, this message translates to:
  /// **'{value}px'**
  String pixelValue(int value);

  /// Setting for browsing background blur
  ///
  /// In en, this message translates to:
  /// **'Browsing Background Blur'**
  String get browsingBackgroundBlur;

  /// Setting for max streaming bitrate
  ///
  /// In en, this message translates to:
  /// **'Max Streaming Bitrate'**
  String get maxStreamingBitrate;

  /// Setting for max resolution
  ///
  /// In en, this message translates to:
  /// **'Max Resolution'**
  String get maxResolution;

  /// Setting for player zoom mode
  ///
  /// In en, this message translates to:
  /// **'Player Zoom Mode'**
  String get playerZoomMode;

  /// Setting title for the mouse scroll wheel action during playback
  ///
  /// In en, this message translates to:
  /// **'Mouse scroll wheel'**
  String get settingsScrollWheelAction;

  /// Description for the mouse scroll wheel action setting
  ///
  /// In en, this message translates to:
  /// **'Choose what scrolling the mouse wheel over the video does during playback.'**
  String get settingsScrollWheelActionDescription;

  /// Scroll wheel action option: do nothing
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get scrollWheelActionOff;

  /// Scroll wheel action option: seek forward and back
  ///
  /// In en, this message translates to:
  /// **'Seek (forward / back)'**
  String get scrollWheelActionSeek;

  /// Scroll wheel action option: adjust volume
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get scrollWheelActionVolume;

  /// Tooltip for the volume control button in the player OSD
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get playerTooltipVolume;

  /// Zoom mode: fit
  ///
  /// In en, this message translates to:
  /// **'Fit'**
  String get fit;

  /// Zoom mode: auto crop
  ///
  /// In en, this message translates to:
  /// **'Auto Crop'**
  String get autoCrop;

  /// Zoom mode: stretch
  ///
  /// In en, this message translates to:
  /// **'Stretch'**
  String get stretch;

  /// Setting for refresh rate switching
  ///
  /// In en, this message translates to:
  /// **'Refresh Rate Switching'**
  String get refreshRateSwitching;

  /// Option: manual
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get manual;

  /// Option: detect the value automatically
  ///
  /// In en, this message translates to:
  /// **'Auto Detect'**
  String get autoDetect;

  /// Refresh rate option: scale on TV
  ///
  /// In en, this message translates to:
  /// **'Scale on TV'**
  String get scaleOnTv;

  /// Refresh rate option: scale on device
  ///
  /// In en, this message translates to:
  /// **'Scale on Device'**
  String get scaleOnDevice;

  /// Setting for trick play thumbnails
  ///
  /// In en, this message translates to:
  /// **'Trick Play'**
  String get trickPlay;

  /// Description for trick play
  ///
  /// In en, this message translates to:
  /// **'Show preview thumbnails when seeking'**
  String get showPreviewThumbnailsWhenSeeking;

  /// Trickplay display style option: one thumbnail at the scrub position
  ///
  /// In en, this message translates to:
  /// **'Single Thumbnail'**
  String get trickplayDisplayStyleSingle;

  /// Trickplay display style option: a row of 5 thumbnails around the scrub position
  ///
  /// In en, this message translates to:
  /// **'Filmstrip'**
  String get trickplayDisplayStyleStrip;

  /// Trickplay mode option: temporarily replaces the video with the trickplay image while scrubbing
  ///
  /// In en, this message translates to:
  /// **'Full Screen'**
  String get trickplayModeFull;

  /// Hint shown below the live trickplay settings preview
  ///
  /// In en, this message translates to:
  /// **'Drag the slider to preview scrubbing'**
  String get trickplaySettingsPreviewHint;

  /// Setting for the size of the trickplay seek preview
  ///
  /// In en, this message translates to:
  /// **'Preview Size'**
  String get trickplayPreviewScale;

  /// Setting for the vertical position of the trickplay seek preview relative to the seekbar
  ///
  /// In en, this message translates to:
  /// **'Distance From Seekbar'**
  String get trickplayVerticalOffset;

  /// Setting for whether the trickplay preview horizontally tracks the scrub handle
  ///
  /// In en, this message translates to:
  /// **'Follow Scrub Position'**
  String get trickplayFollowScrubPosition;

  /// Description for the trickplay follow-scrub-position setting
  ///
  /// In en, this message translates to:
  /// **'Preview slides along the seekbar as you scrub, instead of staying centered'**
  String get trickplayFollowScrubPositionSubtitle;

  /// Setting for showing description on pause
  ///
  /// In en, this message translates to:
  /// **'Show Description on Pause'**
  String get showDescriptionOnPause;

  /// Description for show description on pause
  ///
  /// In en, this message translates to:
  /// **'Dim video and show overview text while paused'**
  String get dimVideoShowOverview;

  /// Setting for OSD lock button
  ///
  /// In en, this message translates to:
  /// **'OSD Lock Button'**
  String get osdLockButton;

  /// Description for OSD lock button
  ///
  /// In en, this message translates to:
  /// **'Show a lock button that blocks touch input until long-pressed'**
  String get osdLockButtonDescription;

  /// Spoken name of the player's lock button on iPhone and iPad, which hides the controls and ignores touches until a long press
  ///
  /// In en, this message translates to:
  /// **'Lock the controls'**
  String get playerLockControls;

  /// Setting for player swipe gestures
  ///
  /// In en, this message translates to:
  /// **'Volume and Brightness Swipes'**
  String get playerSwipeGestures;

  /// Description for player swipe gestures
  ///
  /// In en, this message translates to:
  /// **'Slide up or down on the player to change brightness on the left and volume on the right'**
  String get playerSwipeGesturesDescription;

  /// Settings screen for choosing which buttons the player shows
  ///
  /// In en, this message translates to:
  /// **'Player Buttons'**
  String get osdButtons;

  /// Subtitle for the player buttons settings tile
  ///
  /// In en, this message translates to:
  /// **'Choose which buttons the player shows'**
  String get osdButtonsDescription;

  /// Explains that transport controls can't be hidden and that the list is per device kind
  ///
  /// In en, this message translates to:
  /// **'Playback controls are always shown. Everything below is up to you, and each kind of device keeps its own list.'**
  String get osdButtonsSectionDescription;

  /// Settings screen for choosing which buttons the details screen shows
  ///
  /// In en, this message translates to:
  /// **'Action Buttons'**
  String get detailButtons;

  /// Subtitle for the details action buttons settings tile
  ///
  /// In en, this message translates to:
  /// **'Choose which buttons the details screen shows'**
  String get detailButtonsDescription;

  /// Explains that the play buttons can't be hidden and that the list is per device kind
  ///
  /// In en, this message translates to:
  /// **'Play is always first and the locked buttons are always shown. Everything else is up to you, and each kind of device keeps its own list.'**
  String get detailButtonsSectionDescription;

  /// Moves a button one place earlier in its row
  ///
  /// In en, this message translates to:
  /// **'Move Up'**
  String get moveUp;

  /// Moves a button one place later in its row
  ///
  /// In en, this message translates to:
  /// **'Move Down'**
  String get moveDown;

  /// Explains how to reorder the buttons in a row
  ///
  /// In en, this message translates to:
  /// **'Use the arrows to change the order. On a remote, left and right move the highlighted button. Switching one off drops it below the rest.'**
  String get buttonOrderHint;

  /// Player button that locks the screen orientation
  ///
  /// In en, this message translates to:
  /// **'Orientation Lock'**
  String get orientationLock;

  /// Player button that toggles fullscreen
  ///
  /// In en, this message translates to:
  /// **'Fullscreen'**
  String get fullscreen;

  /// Setting for audio behavior
  ///
  /// In en, this message translates to:
  /// **'Audio Behavior'**
  String get audioBehavior;

  /// Audio option: direct stream
  ///
  /// In en, this message translates to:
  /// **'Direct Stream'**
  String get directStream;

  /// Audio option: downmix to stereo
  ///
  /// In en, this message translates to:
  /// **'Downmix to Stereo'**
  String get downmixToStereo;

  /// Setting for default audio language
  ///
  /// In en, this message translates to:
  /// **'Default Audio Language'**
  String get defaultAudioLanguage;

  /// Setting for fallback audio language
  ///
  /// In en, this message translates to:
  /// **'Fallback Audio Language'**
  String get fallbackAudioLanguage;

  /// Setting for preferring default audio track
  ///
  /// In en, this message translates to:
  /// **'Prefer the Main Soundtrack'**
  String get preferDefaultAudioTrack;

  /// Description for preferring default audio track setting
  ///
  /// In en, this message translates to:
  /// **'Play the soundtrack a film or episode marks as its main one, ahead of your language choices.'**
  String get preferDefaultAudioTrackDescription;

  /// Setting for preferring audio description tracks
  ///
  /// In en, this message translates to:
  /// **'Prefer Audio Description Tracks'**
  String get preferAudioDescription;

  /// Description for preferring audio description tracks setting
  ///
  /// In en, this message translates to:
  /// **'Prefer audio description tracks over normal tracks.'**
  String get preferAudioDescriptionDescription;

  /// Label for audio-only transcode playback method
  ///
  /// In en, this message translates to:
  /// **'Transcoding (Audio)'**
  String get transcodingAudio;

  /// Play method label for direct stream with remuxing
  ///
  /// In en, this message translates to:
  /// **'Direct Stream (Remux)'**
  String get directStreamRemux;

  /// Play method label for transcoding due to bitrate or resolution
  ///
  /// In en, this message translates to:
  /// **'Transcoding (Bitrate or Resolution)'**
  String get transcodingBitrateOrResolution;

  /// Play method label for transcoding both video and audio
  ///
  /// In en, this message translates to:
  /// **'Transcoding (Video & Audio)'**
  String get transcodingVideoAndAudio;

  /// Play method label for transcoding video
  ///
  /// In en, this message translates to:
  /// **'Transcoding (Video)'**
  String get transcodingVideo;

  /// Option: auto server default
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get autoServerDefault;

  /// Language: English
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Language: Spanish
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// Language: French
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  /// Language: German
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// Language: Italian
  ///
  /// In en, this message translates to:
  /// **'Italian'**
  String get italian;

  /// Language: Portuguese
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get portuguese;

  /// Language: Japanese
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get japanese;

  /// Language: Korean
  ///
  /// In en, this message translates to:
  /// **'Korean'**
  String get korean;

  /// Language: Chinese
  ///
  /// In en, this message translates to:
  /// **'Chinese'**
  String get chinese;

  /// Language: Russian
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get russian;

  /// Language: Arabic
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// Language: Hindi
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// Language: Dutch
  ///
  /// In en, this message translates to:
  /// **'Dutch'**
  String get dutch;

  /// Language: Swedish
  ///
  /// In en, this message translates to:
  /// **'Swedish'**
  String get swedish;

  /// Language: Norwegian
  ///
  /// In en, this message translates to:
  /// **'Norwegian'**
  String get norwegian;

  /// Language: Danish
  ///
  /// In en, this message translates to:
  /// **'Danish'**
  String get danish;

  /// Language: Finnish
  ///
  /// In en, this message translates to:
  /// **'Finnish'**
  String get finnish;

  /// Language: Polish
  ///
  /// In en, this message translates to:
  /// **'Polish'**
  String get polish;

  /// Setting for AC3 passthrough
  ///
  /// In en, this message translates to:
  /// **'AC3 Passthrough'**
  String get ac3Passthrough;

  /// Setting for DTS passthrough
  ///
  /// In en, this message translates to:
  /// **'DTS Passthrough'**
  String get dtsPassthrough;

  /// Setting for TrueHD support
  ///
  /// In en, this message translates to:
  /// **'TrueHD Support'**
  String get trueHdSupport;

  /// Description for DTS passthrough
  ///
  /// In en, this message translates to:
  /// **'Bitstream DTS audio to AVR only; requires receiver support and DTS source track'**
  String get enableDtsPassthrough;

  /// Setting for fallback audio codec
  ///
  /// In en, this message translates to:
  /// **'Audio Fallback Codec'**
  String get settingsAudioFallbackCodec;

  /// Description for audio fallback codec setting
  ///
  /// In en, this message translates to:
  /// **'The format surround sound is turned into when your speakers cannot take a film\'s own sound as it is.'**
  String get settingsAudioFallbackCodecDescription;

  /// Fallback codec option: Auto
  ///
  /// In en, this message translates to:
  /// **'Auto Detect\n(Recommended)'**
  String get settingsAudioFallbackCodecAuto;

  /// Fallback codec option: AAC
  ///
  /// In en, this message translates to:
  /// **'AAC\n(Default)'**
  String get settingsAudioFallbackCodecAac;

  /// Fallback codec option: AC3
  ///
  /// In en, this message translates to:
  /// **'AC3\n(Dolby Digital)'**
  String get settingsAudioFallbackCodecAc3;

  /// Fallback codec option: EAC3
  ///
  /// In en, this message translates to:
  /// **'EAC3\n(Dolby Digital Plus)'**
  String get settingsAudioFallbackCodecEac3;

  /// Fallback codec option: MP3
  ///
  /// In en, this message translates to:
  /// **'MP3\n(Stereo Only)'**
  String get settingsAudioFallbackCodecMp3;

  /// Fallback codec option: Opus
  ///
  /// In en, this message translates to:
  /// **'Opus\n(Efficient)'**
  String get settingsAudioFallbackCodecOpus;

  /// Fallback codec option: FLAC
  ///
  /// In en, this message translates to:
  /// **'FLAC\n(Lossless)'**
  String get settingsAudioFallbackCodecFlac;

  /// Setting for maximum audio channels capability
  ///
  /// In en, this message translates to:
  /// **'Max Audio Channels'**
  String get settingsMaxAudioChannels;

  /// Description for maximum audio channels setting
  ///
  /// In en, this message translates to:
  /// **'Configure the maximum channels of your audio setup. Anything with more channels is mixed down or converted to fit.'**
  String get settingsMaxAudioChannelsDescription;

  /// Option: Auto detect channels
  ///
  /// In en, this message translates to:
  /// **'Auto Detect\n(Hardware Default)'**
  String get settingsMaxAudioChannelsAuto;

  /// Option: Mono (1 channel)
  ///
  /// In en, this message translates to:
  /// **'1.0 Mono'**
  String get settingsMaxAudioChannelsMono;

  /// Option: Stereo (2 channels)
  ///
  /// In en, this message translates to:
  /// **'2.0 Stereo'**
  String get settingsMaxAudioChannelsStereo;

  /// Option: 3 channels
  ///
  /// In en, this message translates to:
  /// **'3.0 / 2.1 Surround'**
  String get settingsMaxAudioChannels3_0;

  /// Option: 4 channels
  ///
  /// In en, this message translates to:
  /// **'4.0 / 3.1 Quadraphonic'**
  String get settingsMaxAudioChannels4_0;

  /// Option: 5 channels
  ///
  /// In en, this message translates to:
  /// **'5.0 / 4.1 Surround'**
  String get settingsMaxAudioChannels5_0;

  /// Option: 5.1 Surround channels
  ///
  /// In en, this message translates to:
  /// **'5.1 Surround'**
  String get settingsMaxAudioChannels5_1;

  /// Option: 6.1 Surround channels
  ///
  /// In en, this message translates to:
  /// **'6.1 Surround'**
  String get settingsMaxAudioChannels6_1;

  /// Option: 7.1 Surround channels
  ///
  /// In en, this message translates to:
  /// **'7.1 Surround'**
  String get settingsMaxAudioChannels7_1;

  /// Section title for advanced passthrough controls
  ///
  /// In en, this message translates to:
  /// **'Passthrough (Advanced)'**
  String get settingsAudioPassthroughAdvanced;

  /// Title for codec passthrough settings group
  ///
  /// In en, this message translates to:
  /// **'Codec Passthrough'**
  String get settingsAudioCodecPassthrough;

  /// Description for codec passthrough settings group
  ///
  /// In en, this message translates to:
  /// **'Enable only formats your AVR or HDMI sink supports.'**
  String get settingsAudioCodecPassthroughDescription;

  /// Setting for EAC3 passthrough
  ///
  /// In en, this message translates to:
  /// **'EAC3 Passthrough'**
  String get settingsAudioEac3Passthrough;

  /// Setting for DTS core passthrough
  ///
  /// In en, this message translates to:
  /// **'DTS Core Passthrough'**
  String get settingsAudioDtsCorePassthrough;

  /// Setting for DTS-HD MA passthrough
  ///
  /// In en, this message translates to:
  /// **'DTS-HD MA Passthrough'**
  String get settingsAudioDtsHdPassthrough;

  /// Title of the audio passthrough mode selector
  ///
  /// In en, this message translates to:
  /// **'Passthrough'**
  String get settingsAudioPassthroughMode;

  /// No description provided for @settingsAudioPassthroughModeDescription.
  ///
  /// In en, this message translates to:
  /// **'How compressed surround sound reaches your TV or receiver.'**
  String get settingsAudioPassthroughModeDescription;

  /// No description provided for @settingsAudioPassthroughModeDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled (always decode on this device)'**
  String get settingsAudioPassthroughModeDisabled;

  /// No description provided for @settingsAudioPassthroughModeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto (match detected device support)'**
  String get settingsAudioPassthroughModeAuto;

  /// No description provided for @settingsAudioPassthroughModeManual.
  ///
  /// In en, this message translates to:
  /// **'Manual (choose formats below)'**
  String get settingsAudioPassthroughModeManual;

  /// No description provided for @settingsDownmixToStereoDescription.
  ///
  /// In en, this message translates to:
  /// **'Mix all decoded audio down to two channels.'**
  String get settingsDownmixToStereoDescription;

  /// No description provided for @settingsAudioEac3IncludesAtmos.
  ///
  /// In en, this message translates to:
  /// **'Bitstream E-AC-3, including Dolby Atmos (JOC).'**
  String get settingsAudioEac3IncludesAtmos;

  /// No description provided for @settingsAudioDtsHdIncludesDtsX.
  ///
  /// In en, this message translates to:
  /// **'Bitstream DTS-HD, including DTS:X.'**
  String get settingsAudioDtsHdIncludesDtsX;

  /// No description provided for @settingsAudioTrueHdIncludesAtmos.
  ///
  /// In en, this message translates to:
  /// **'Bitstream TrueHD, including Dolby Atmos.'**
  String get settingsAudioTrueHdIncludesAtmos;

  /// Setting for TrueHD passthrough
  ///
  /// In en, this message translates to:
  /// **'TrueHD Passthrough'**
  String get settingsAudioTrueHdPassthrough;

  /// Section title for detected runtime audio capabilities
  ///
  /// In en, this message translates to:
  /// **'Detected Audio Capabilities'**
  String get settingsDetectedAudioCapabilities;

  /// Message shown when runtime audio capability snapshot is missing
  ///
  /// In en, this message translates to:
  /// **'No runtime capability snapshot available yet.'**
  String get settingsDetectedAudioCapabilitiesUnavailable;

  /// Label for active audio route row
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get settingsAudioRouteLabel;

  /// Label for audio decode capability row
  ///
  /// In en, this message translates to:
  /// **'Decode'**
  String get settingsAudioDecodeLabel;

  /// Label for audio passthrough capability row
  ///
  /// In en, this message translates to:
  /// **'Passthrough'**
  String get settingsAudioPassthroughLabel;

  /// Label indicating the active route supports HD audio
  ///
  /// In en, this message translates to:
  /// **'HD audio route'**
  String get settingsAudioHdRoute;

  /// Audio route type HDMI
  ///
  /// In en, this message translates to:
  /// **'HDMI'**
  String get settingsAudioRouteHdmi;

  /// Audio route type ARC
  ///
  /// In en, this message translates to:
  /// **'ARC'**
  String get settingsAudioRouteArc;

  /// Audio route type eARC
  ///
  /// In en, this message translates to:
  /// **'eARC'**
  String get settingsAudioRouteEarc;

  /// Audio route type Bluetooth
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get settingsAudioRouteBluetooth;

  /// Audio route type speaker
  ///
  /// In en, this message translates to:
  /// **'Speaker'**
  String get settingsAudioRouteSpeaker;

  /// Audio route type wired or USB headphones
  ///
  /// In en, this message translates to:
  /// **'Headphones'**
  String get settingsAudioRouteHeadphones;

  /// Audio route subtitle showing max PCM channels
  ///
  /// In en, this message translates to:
  /// **'{count}ch PCM'**
  String settingsAudioPcmChannels(int count);

  /// Section title for playback diagnostics
  ///
  /// In en, this message translates to:
  /// **'Diagnostics'**
  String get settingsAudioDiagnostics;

  /// Diagnostics label for video level
  ///
  /// In en, this message translates to:
  /// **'Video Level'**
  String get settingsAudioDiagnosticsVideoLevel;

  /// Diagnostics label for video range
  ///
  /// In en, this message translates to:
  /// **'Video Range'**
  String get settingsAudioDiagnosticsVideoRange;

  /// Diagnostics label for subtitle codec
  ///
  /// In en, this message translates to:
  /// **'Subtitle Codec'**
  String get settingsAudioDiagnosticsSubtitleCodec;

  /// Diagnostics label for allowed audio codecs
  ///
  /// In en, this message translates to:
  /// **'Allowed Audio Codecs'**
  String get settingsAudioDiagnosticsAllowedAudioCodecs;

  /// Diagnostics label for HLS MPEG-TS audio codecs
  ///
  /// In en, this message translates to:
  /// **'HLS MPEG-TS Audio Codecs'**
  String get settingsAudioDiagnosticsHlsMpegTsAudioCodecs;

  /// Diagnostics label for HLS fMP4 audio codecs
  ///
  /// In en, this message translates to:
  /// **'HLS fMP4 Audio Codecs'**
  String get settingsAudioDiagnosticsHlsFmp4AudioCodecs;

  /// Diagnostics label for audio-spdif passthrough codecs
  ///
  /// In en, this message translates to:
  /// **'audio-spdif passthrough'**
  String get settingsAudioDiagnosticsAudioSpdifPassthrough;

  /// Diagnostics label for active audio route
  ///
  /// In en, this message translates to:
  /// **'Active Audio Route'**
  String get settingsAudioDiagnosticsActiveAudioRoute;

  /// Diagnostics label for route HD audio support
  ///
  /// In en, this message translates to:
  /// **'Route HD Audio Support'**
  String get settingsAudioDiagnosticsRouteHdAudioSupport;

  /// Setting for night mode
  ///
  /// In en, this message translates to:
  /// **'Night Mode'**
  String get nightMode;

  /// Description for night mode
  ///
  /// In en, this message translates to:
  /// **'Compress dynamic range'**
  String get compressDynamicRange;

  /// Settings > Audio > Night Mode: what the switch does, and where it cannot
  ///
  /// In en, this message translates to:
  /// **'Softens loud explosions and music so speech stays clear at a low volume. While it is on, Dolby Atmos plays as ordinary surround sound. Some Dolby Vision films and some internet channels keep their sound as it is.'**
  String get nightModeSubtitle;

  /// Section title for advanced mpv settings
  ///
  /// In en, this message translates to:
  /// **'Advanced mpv'**
  String get advancedMpv;

  /// Setting for custom mpv.conf
  ///
  /// In en, this message translates to:
  /// **'Enable Custom mpv.conf'**
  String get enableCustomMpvConf;

  /// Description for custom mpv.conf
  ///
  /// In en, this message translates to:
  /// **'Apply a user-specified mpv.conf before playback starts'**
  String get applyMpvConfBeforePlayback;

  /// Setting for unsafe mpv options
  ///
  /// In en, this message translates to:
  /// **'Unsafe Advanced mpv Options'**
  String get unsafeAdvancedMpvOptions;

  /// Description for unsafe mpv options
  ///
  /// In en, this message translates to:
  /// **'Allow a wider set of mpv options. May break playback behavior.'**
  String get unsafeMpvOptionsDescription;

  /// Label for hardware decoding toggle
  ///
  /// In en, this message translates to:
  /// **'Hardware decoding'**
  String get hardwareDecoding;

  /// Description for hardware decoding toggle
  ///
  /// In en, this message translates to:
  /// **'May improve performance but can cause playback issues on some devices.'**
  String get hardwareDecodingSubtitle;

  /// Section title for next up and queuing
  ///
  /// In en, this message translates to:
  /// **'Up next and queuing'**
  String get nextUpAndQueuing;

  /// Setting for next up behavior
  ///
  /// In en, this message translates to:
  /// **'Up next display'**
  String get nextUpDisplay;

  /// Option: extended
  ///
  /// In en, this message translates to:
  /// **'Extended'**
  String get extended;

  /// Option: minimal
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get minimal;

  /// Setting for next up timeout
  ///
  /// In en, this message translates to:
  /// **'Up next timeout'**
  String get nextUpTimeout;

  /// Seconds value display
  ///
  /// In en, this message translates to:
  /// **'{value}s'**
  String secondsValue(int value);

  /// Setting for media queuing
  ///
  /// In en, this message translates to:
  /// **'Media Queuing'**
  String get mediaQueuing;

  /// Description for media queuing
  ///
  /// In en, this message translates to:
  /// **'Auto-queue next episodes'**
  String get autoQueueNextEpisodes;

  /// Setting for still watching prompt
  ///
  /// In en, this message translates to:
  /// **'Still Watching Prompt'**
  String get stillWatchingPrompt;

  /// Still watching prompt interval
  ///
  /// In en, this message translates to:
  /// **'After {episodes} episodes / {hours}h'**
  String afterEpisodesAndHours(int episodes, double hours);

  /// Section title for resume and skip settings
  ///
  /// In en, this message translates to:
  /// **'Resume & Skip'**
  String get resumeAndSkip;

  /// Setting for resume rewind
  ///
  /// In en, this message translates to:
  /// **'Resume Rewind'**
  String get resumeRewind;

  /// Setting for rewinding a little when resuming from pause
  ///
  /// In en, this message translates to:
  /// **'Unpause Rewind'**
  String get unpauseRewind;

  /// Duration: 5 seconds
  ///
  /// In en, this message translates to:
  /// **'5 seconds'**
  String get fiveSeconds;

  /// Duration: 10 seconds
  ///
  /// In en, this message translates to:
  /// **'10 seconds'**
  String get tenSeconds;

  /// Duration: 15 seconds
  ///
  /// In en, this message translates to:
  /// **'15 seconds'**
  String get fifteenSeconds;

  /// Duration: 30 seconds
  ///
  /// In en, this message translates to:
  /// **'30 seconds'**
  String get thirtySeconds;

  /// Setting for skip back length
  ///
  /// In en, this message translates to:
  /// **'Skip Back Length'**
  String get skipBackLength;

  /// Setting for skip forward length
  ///
  /// In en, this message translates to:
  /// **'Skip Forward Length'**
  String get skipForwardLength;

  /// Setting for custom mpv.conf path
  ///
  /// In en, this message translates to:
  /// **'Custom mpv.conf Path'**
  String get customMpvConfPath;

  /// Description when no custom mpv.conf is set
  ///
  /// In en, this message translates to:
  /// **'Not set. Moon TV will try a default mpv.conf in app/data folders.'**
  String get notSetMpvConf;

  /// Dialog title for selecting mpv.conf
  ///
  /// In en, this message translates to:
  /// **'Select mpv.conf'**
  String get selectMpvConf;

  /// Hint text for mpv.conf path input
  ///
  /// In en, this message translates to:
  /// **'/path/to/mpv.conf'**
  String get pathToMpvConf;

  /// Info text about subtitle styling
  ///
  /// In en, this message translates to:
  /// **'Style settings (size, color, offset) apply to text-based subtitles (SRT, VTT, TTML). ASS/SSA subtitles use their own embedded styling unless \"ASS/SSA Direct Play\" is turned off. Bitmap subtitles (PGS, DVB, VobSub) cannot be restyled.'**
  String get subtitleStyleDescription;

  /// Setting for default subtitle language
  ///
  /// In en, this message translates to:
  /// **'Default Subtitle Language'**
  String get defaultSubtitleLanguage;

  /// Setting for defaulting to no subtitles
  ///
  /// In en, this message translates to:
  /// **'Default to No Subtitles'**
  String get defaultToNoSubtitles;

  /// Description for default to no subtitles
  ///
  /// In en, this message translates to:
  /// **'Turn off subtitles by default'**
  String get turnOffSubtitlesByDefault;

  /// Setting for subtitle size
  ///
  /// In en, this message translates to:
  /// **'Subtitle Size'**
  String get subtitleSize;

  /// Setting for subtitle text fill color
  ///
  /// In en, this message translates to:
  /// **'Text Fill Color'**
  String get textFillColor;

  /// Setting for background color
  ///
  /// In en, this message translates to:
  /// **'Background Color'**
  String get backgroundColor;

  /// Setting for subtitle text stroke color
  ///
  /// In en, this message translates to:
  /// **'Text Stroke Color'**
  String get textStrokeColor;

  /// Title of the subtitle customization screen
  ///
  /// In en, this message translates to:
  /// **'Subtitle Customization'**
  String get subtitleCustomization;

  /// Subtitle for the subtitle customization tile
  ///
  /// In en, this message translates to:
  /// **'Customize subtitle appearance'**
  String get subtitleCustomizationDescription;

  /// Setting for subtitle mode
  ///
  /// In en, this message translates to:
  /// **'Subtitle Mode'**
  String get subtitleMode;

  /// Subtitle mode: default/flagged
  ///
  /// In en, this message translates to:
  /// **'Flagged'**
  String get subtitleModeFlagged;

  /// Subtitle mode: always play
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get subtitleModeAlways;

  /// Subtitle mode: foreign/smart
  ///
  /// In en, this message translates to:
  /// **'Foreign'**
  String get subtitleModeForeign;

  /// Subtitle mode: only forced
  ///
  /// In en, this message translates to:
  /// **'Forced'**
  String get subtitleModeForced;

  /// Description for flagged subtitle mode
  ///
  /// In en, this message translates to:
  /// **'Plays tracks internally flagged in the media file\'s metadata as \"default\" or \"forced\".'**
  String get subtitleModeFlaggedDescription;

  /// Description for always subtitle mode
  ///
  /// In en, this message translates to:
  /// **'Automatically loads and displays subtitles every time a video starts.'**
  String get subtitleModeAlwaysDescription;

  /// Description for foreign subtitle mode
  ///
  /// In en, this message translates to:
  /// **'Automatically turns on subtitles if the default audio track is in a foreign language.'**
  String get subtitleModeForeignDescription;

  /// Description for forced subtitle mode
  ///
  /// In en, this message translates to:
  /// **'Only loads subtitles explicitly tagged with the forced metadata flag.'**
  String get subtitleModeForcedDescription;

  /// Description for none subtitle mode
  ///
  /// In en, this message translates to:
  /// **'Completely disables automatic subtitle loading.'**
  String get subtitleModeNoneDescription;

  /// Setting for fallback subtitle language
  ///
  /// In en, this message translates to:
  /// **'Fallback Subtitle Language'**
  String get fallbackSubtitleLanguage;

  /// Header for subtitle stream settings
  ///
  /// In en, this message translates to:
  /// **'Subtitle Stream'**
  String get subtitleStream;

  /// Sample text shown in the subtitle live preview
  ///
  /// In en, this message translates to:
  /// **'The quick brown fox jumps over the lazy dog'**
  String get subtitlePreviewText;

  /// Setting for vertical offset
  ///
  /// In en, this message translates to:
  /// **'Vertical Offset'**
  String get verticalOffset;

  /// Setting for PGS direct play
  ///
  /// In en, this message translates to:
  /// **'Picture Subtitles As They Are'**
  String get pgsDirectPlay;

  /// Description for PGS direct play
  ///
  /// In en, this message translates to:
  /// **'Show subtitles that are pictures (PGS) as they are. Off: they are drawn into the picture before it reaches this device.'**
  String get directPlayPgsSubtitles;

  /// Setting for ASS/SSA direct play
  ///
  /// In en, this message translates to:
  /// **'Styled Subtitles As They Are'**
  String get assSsaDirectPlay;

  /// Description for ASS/SSA direct play
  ///
  /// In en, this message translates to:
  /// **'Show styled subtitles (ASS/SSA) with their own fonts and placement. Off: they are drawn into the picture before it reaches this device.'**
  String get directPlayAssSsaSubtitles;

  /// Color: white
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get white;

  /// Color: black
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get black;

  /// Color: yellow
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get yellow;

  /// Color: green
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get green;

  /// Color: cyan
  ///
  /// In en, this message translates to:
  /// **'Cyan'**
  String get cyan;

  /// Color: red
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get red;

  /// Color: transparent
  ///
  /// In en, this message translates to:
  /// **'Transparent'**
  String get transparent;

  /// Color: semi-transparent black
  ///
  /// In en, this message translates to:
  /// **'Semi-transparent Black'**
  String get semiTransparentBlack;

  /// Profile: global
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get global;

  /// Profile: desktop
  ///
  /// In en, this message translates to:
  /// **'Desktop'**
  String get desktop;

  /// Profile: mobile
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobile;

  /// Profile: TV
  ///
  /// In en, this message translates to:
  /// **'TV'**
  String get tv;

  /// Message when profile settings are loaded
  ///
  /// In en, this message translates to:
  /// **'Loaded {profile} profile settings.'**
  String loadedProfileSettings(String profile);

  /// Error when profile settings fail to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load {profile} profile settings.'**
  String failedToLoadProfileSettings(String profile);

  /// Message when settings are synced to a profile
  ///
  /// In en, this message translates to:
  /// **'Synced local settings to {profile} profile.'**
  String syncedSettingsToProfile(String profile);

  /// Setting for customization profile
  ///
  /// In en, this message translates to:
  /// **'Customization Profile'**
  String get customizationProfile;

  /// Description for customization profile
  ///
  /// In en, this message translates to:
  /// **'Choose the profile to load, edit, and sync. Global applies everywhere unless a device profile overrides it. The green dot marks your current device profile.'**
  String get customizationProfileDescription;

  /// Button to load a profile
  ///
  /// In en, this message translates to:
  /// **'Load Profile'**
  String get loadProfile;

  /// Label while syncing
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get syncing;

  /// Button to sync to a profile
  ///
  /// In en, this message translates to:
  /// **'Sync Profile'**
  String get syncToProfile;

  /// Button to reset a profile to defaults
  ///
  /// In en, this message translates to:
  /// **'Reset Profile'**
  String get resetProfile;

  /// Title of the dialog confirming a profile reset
  ///
  /// In en, this message translates to:
  /// **'Reset {profile}?'**
  String resetProfileTitle(String profile);

  /// Body of the dialog confirming a device profile reset
  ///
  /// In en, this message translates to:
  /// **'This deletes the {profile} profile from the server and puts every synced setting on this device back to its default.'**
  String resetProfileDescription(String profile);

  /// Body of the dialog confirming a global profile reset
  ///
  /// In en, this message translates to:
  /// **'This deletes every saved profile from the server and puts every synced setting on this device back to its default.'**
  String get resetGlobalProfileDescription;

  /// Message after a profile was reset
  ///
  /// In en, this message translates to:
  /// **'Reset {profile} profile to defaults.'**
  String profileReset(String profile);

  /// Title of the dialog confirming a ratings reset
  ///
  /// In en, this message translates to:
  /// **'Reset ratings?'**
  String get resetRatingsTitle;

  /// Body of the dialog confirming a ratings reset
  ///
  /// In en, this message translates to:
  /// **'This puts every ratings setting back to its default, including which sources show and the order they appear in.'**
  String get resetRatingsDescription;

  /// Message after the ratings settings were reset
  ///
  /// In en, this message translates to:
  /// **'Reset ratings to defaults.'**
  String get ratingsReset;

  /// Message when a profile reset failed
  ///
  /// In en, this message translates to:
  /// **'Failed to reset {profile} profile.'**
  String failedToResetProfile(String profile);

  /// Title when profile sync is hidden
  ///
  /// In en, this message translates to:
  /// **'Profile Sync Hidden'**
  String get profileSyncHidden;

  /// Description when plugin sync is disabled
  ///
  /// In en, this message translates to:
  /// **'Enable Server Plugin Sync in Plugin settings to show profile controls here.'**
  String get enablePluginSyncDescription;

  /// Section title for quality settings
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get quality;

  /// Setting for default download quality
  ///
  /// In en, this message translates to:
  /// **'Default Download Quality'**
  String get defaultDownloadQuality;

  /// Section title for network settings
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get network;

  /// Setting for wifi-only downloads
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi-Only Downloads'**
  String get wifiOnlyDownloads;

  /// TV-only toggle in the Offline Downloads settings: offer download actions on item pages
  ///
  /// In en, this message translates to:
  /// **'Enable offline downloads'**
  String get tvOfflineDownloads;

  /// Subtitle for the TV-only offline downloads toggle
  ///
  /// In en, this message translates to:
  /// **'Show download actions on item pages'**
  String get tvOfflineDownloadsSubtitle;

  /// No description provided for @reportDownloadsActivity.
  ///
  /// In en, this message translates to:
  /// **'Share Download Activity'**
  String get reportDownloadsActivity;

  /// No description provided for @reportDownloadsActivitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Let whoever looks after this home\'s library see what you download.'**
  String get reportDownloadsActivitySubtitle;

  /// Description for wifi-only downloads
  ///
  /// In en, this message translates to:
  /// **'Only download when connected to Wi-Fi'**
  String get onlyDownloadOnWifi;

  /// Section title for storage settings
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get storage;

  /// Label for storage used
  ///
  /// In en, this message translates to:
  /// **'Storage Used'**
  String get storageUsed;

  /// Button to manage storage
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// Label while calculating
  ///
  /// In en, this message translates to:
  /// **'Calculating...'**
  String get calculating;

  /// Setting for download location
  ///
  /// In en, this message translates to:
  /// **'Download Location'**
  String get downloadLocation;

  /// Option: default
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultLabel;

  /// Download location option for a removable storage volume
  ///
  /// In en, this message translates to:
  /// **'SD card'**
  String get sdCard;

  /// Note shown when the only download location Android allows is the default one
  ///
  /// In en, this message translates to:
  /// **'Android only lets Moon TV write to the folders it owns, and this device has no removable storage. Turn on Save to Downloads folder above to keep downloads somewhere other apps can reach.'**
  String get downloadLocationLimitedByAndroid;

  /// Setting for saving to downloads folder
  ///
  /// In en, this message translates to:
  /// **'Save to Downloads folder'**
  String get saveToDownloadsFolder;

  /// Description for downloads folder visibility
  ///
  /// In en, this message translates to:
  /// **'Downloads/MoonTV, visible to other apps'**
  String get downloadsVisibleToOtherApps;

  /// Section title for dangerous actions
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZone;

  /// Button to clear all downloads
  ///
  /// In en, this message translates to:
  /// **'Clear All Downloads'**
  String get clearAllDownloads;

  /// Quality option: original
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get original;

  /// Dialog title for changing download location
  ///
  /// In en, this message translates to:
  /// **'Change Download Location'**
  String get changeDownloadLocation;

  /// Description for changing download location
  ///
  /// In en, this message translates to:
  /// **'New downloads will be saved to the selected folder. Existing downloads will remain in their current location and can be managed from Storage settings.'**
  String get changeDownloadLocationDescription;

  /// Button to confirm an action
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// Error when cannot write to selected folder
  ///
  /// In en, this message translates to:
  /// **'Cannot write to selected folder. Please choose a different location or grant storage permissions.'**
  String get cannotWriteToFolder;

  /// Dialog title for saving to downloads folder
  ///
  /// In en, this message translates to:
  /// **'Save to Downloads folder?'**
  String get saveToDownloadsFolderQuestion;

  /// Description for saving to downloads folder
  ///
  /// In en, this message translates to:
  /// **'Downloaded media will be saved to Downloads/MoonTV on your device. These files will be visible to other apps such as your gallery or music player.\n\nExisting downloads will remain in their current location.'**
  String get saveToDownloadsFolderDescription;

  /// Notice shown below downloading text when downloading a transcoded stream
  ///
  /// In en, this message translates to:
  /// **'Transcoding: Time Remaining Unavailable'**
  String get transcodingTimeRemainingUnavailable;

  /// Button to enable a feature
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// Warning when clearing all downloads
  ///
  /// In en, this message translates to:
  /// **'This will delete all downloaded media and cannot be undone.'**
  String get clearAllDownloadsWarning;

  /// Button to clear all
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// Setting for navigation style
  ///
  /// In en, this message translates to:
  /// **'Navigation Style'**
  String get navigationStyle;

  /// Navigation style: top bar
  ///
  /// In en, this message translates to:
  /// **'Top Bar'**
  String get topBar;

  /// Navigation style: left sidebar
  ///
  /// In en, this message translates to:
  /// **'Left Sidebar'**
  String get leftSidebar;

  /// Setting for showing shuffle button
  ///
  /// In en, this message translates to:
  /// **'Show Shuffle Button'**
  String get showShuffleButton;

  /// Setting for showing genres button
  ///
  /// In en, this message translates to:
  /// **'Show Genres Button'**
  String get showGenresButton;

  /// Setting for showing favorites button
  ///
  /// In en, this message translates to:
  /// **'Show Favorites Button'**
  String get showFavoritesButton;

  /// Setting for showing libraries in toolbar
  ///
  /// In en, this message translates to:
  /// **'Show Libraries in Toolbar'**
  String get showLibrariesInToolbar;

  /// Setting to keep every top navbar heading's text label visible at all times, tvOS-style
  ///
  /// In en, this message translates to:
  /// **'Always show menu words'**
  String get navbarAlwaysExpanded;

  /// Setting for showing Seerr button
  ///
  /// In en, this message translates to:
  /// **'Show Discover Button'**
  String get showSeerrButton;

  /// Setting for navbar opacity
  ///
  /// In en, this message translates to:
  /// **'Navbar Opacity'**
  String get navbarOpacity;

  /// Setting for navbar color
  ///
  /// In en, this message translates to:
  /// **'Navbar Color'**
  String get navbarColor;

  /// Color: gray
  ///
  /// In en, this message translates to:
  /// **'Gray'**
  String get gray;

  /// Color: dark blue
  ///
  /// In en, this message translates to:
  /// **'Dark Blue'**
  String get darkBlue;

  /// Color: purple
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get purple;

  /// Color: teal
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get teal;

  /// Color: navy
  ///
  /// In en, this message translates to:
  /// **'Navy'**
  String get navy;

  /// Color: charcoal
  ///
  /// In en, this message translates to:
  /// **'Charcoal'**
  String get charcoal;

  /// Color: brown
  ///
  /// In en, this message translates to:
  /// **'Brown'**
  String get brown;

  /// Color: dark red
  ///
  /// In en, this message translates to:
  /// **'Dark Red'**
  String get darkRed;

  /// Color: dark green
  ///
  /// In en, this message translates to:
  /// **'Dark Green'**
  String get darkGreen;

  /// Color: slate
  ///
  /// In en, this message translates to:
  /// **'Slate'**
  String get slate;

  /// Color: indigo
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get indigo;

  /// Section title for library display settings
  ///
  /// In en, this message translates to:
  /// **'Library Display'**
  String get libraryDisplay;

  /// Setting for poster size
  ///
  /// In en, this message translates to:
  /// **'Poster Size'**
  String get posterSize;

  /// Size option: extra large
  ///
  /// In en, this message translates to:
  /// **'Extra Large'**
  String get extraLarge;

  /// Setting for image type
  ///
  /// In en, this message translates to:
  /// **'Image Type'**
  String get imageType;

  /// Image type: poster
  ///
  /// In en, this message translates to:
  /// **'Poster'**
  String get posterLabel;

  /// Image type: thumbnail
  ///
  /// In en, this message translates to:
  /// **'Thumbnail'**
  String get thumbnailLabel;

  /// Image type: banner
  ///
  /// In en, this message translates to:
  /// **'Banner'**
  String get bannerLabel;

  /// Setting for overriding per-library settings
  ///
  /// In en, this message translates to:
  /// **'Override Per-Library Settings'**
  String get overridePerLibrarySettings;

  /// Description for override per-library settings
  ///
  /// In en, this message translates to:
  /// **'Apply image type to all libraries'**
  String get applyImageTypeToAllLibraries;

  /// Setting for multi-server libraries
  ///
  /// In en, this message translates to:
  /// **'Multi-Server Libraries'**
  String get multiServerLibraries;

  /// Description for multi-server libraries
  ///
  /// In en, this message translates to:
  /// **'Show libraries from all connected servers'**
  String get showLibrariesFromAllServers;

  /// Setting for merging recently added and recently released libraries by media type
  ///
  /// In en, this message translates to:
  /// **'Merge Recent Rows by Type'**
  String get mergeRecentRowsByType;

  /// Description for merging recent home rows by media type
  ///
  /// In en, this message translates to:
  /// **'Combine separate libraries of the same type for Recently Added and Recently Released home rows.'**
  String get mergeRecentRowsByTypeDescription;

  /// Section title for library view settings
  ///
  /// In en, this message translates to:
  /// **'Library View'**
  String get libraryView;

  /// Setting for enabling folder view
  ///
  /// In en, this message translates to:
  /// **'Enable Folder View'**
  String get enableFolderView;

  /// Description for folder view
  ///
  /// In en, this message translates to:
  /// **'Show folder browsing option'**
  String get showFolderBrowsingOption;

  /// Setting title: arrange shelves as a row per genre
  ///
  /// In en, this message translates to:
  /// **'Genre Rows'**
  String get genreRows;

  /// Setting subtitle for the genre rows arrangement
  ///
  /// In en, this message translates to:
  /// **'Show a row for each genre instead of one long grid.'**
  String get genreRowsDescription;

  /// Genre rows setting option: movie and series libraries are arranged by genre
  ///
  /// In en, this message translates to:
  /// **'Movies and Shows'**
  String get genreRowsMoviesAndShows;

  /// Explanation of the movies-and-shows option for genre rows
  ///
  /// In en, this message translates to:
  /// **'Recordings keep the arrangement they have.'**
  String get genreRowsMoviesAndShowsDetail;

  /// Explanation of the off option for genre rows
  ///
  /// In en, this message translates to:
  /// **'Everything stays in one grid, in alphabetical order.'**
  String get genreRowsOffDetail;

  /// Setting for grouping items into collections
  ///
  /// In en, this message translates to:
  /// **'Group Items into Collections'**
  String get groupItemsIntoCollections;

  /// Description for grouping items into collections
  ///
  /// In en, this message translates to:
  /// **'Hide Collection associated library items when browsing libraries'**
  String get hideCollectionAssociatedItems;

  /// Title of the alert dialog explaining server settings requirement
  ///
  /// In en, this message translates to:
  /// **'Library Grouping Notice'**
  String get groupItemsIntoCollectionsDialogTitle;

  /// Message of the alert dialog explaining server settings requirement
  ///
  /// In en, this message translates to:
  /// **'This works only for a library set to group films or shows into collections. That is set in the library\'s own display settings, by whoever looks after this home\'s library.'**
  String get groupItemsIntoCollectionsDialogMessage;

  /// Section title for library visibility
  ///
  /// In en, this message translates to:
  /// **'Library Visibility'**
  String get libraryVisibility;

  /// Explanation shown on the library visibility settings screen
  ///
  /// In en, this message translates to:
  /// **'Choose which libraries show on Home. Restart Moon TV for changes to take effect.'**
  String get libraryVisibilityDescription;

  /// Toggle for showing library in navigation
  ///
  /// In en, this message translates to:
  /// **'Show in navigation'**
  String get showInNavigation;

  /// Toggle for showing library in recently added/released media
  ///
  /// In en, this message translates to:
  /// **'Show in recently added/released media'**
  String get showInLatestMedia;

  /// Setting for source libraries
  ///
  /// In en, this message translates to:
  /// **'Source Libraries'**
  String get sourceLibraries;

  /// Fallback label for unknown items
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// Setting for source collections
  ///
  /// In en, this message translates to:
  /// **'Source Collections'**
  String get sourceCollections;

  /// Setting for excluded genres
  ///
  /// In en, this message translates to:
  /// **'Excluded Genres'**
  String get excludedGenres;

  /// Button to select all items
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// Number of selected items
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String itemsSelected(int count);

  /// Media bar section title
  ///
  /// In en, this message translates to:
  /// **'Media Bar'**
  String get mediaBar;

  /// Section heading for media source options
  ///
  /// In en, this message translates to:
  /// **'Media Sources'**
  String get mediaSources;

  /// Section heading for behavior options
  ///
  /// In en, this message translates to:
  /// **'Behavior'**
  String get behavior;

  /// Time unit label in seconds
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// Local previews settings screen title
  ///
  /// In en, this message translates to:
  /// **'Local Previews'**
  String get localPreviews;

  /// Description for local previews settings
  ///
  /// In en, this message translates to:
  /// **'Configure trailer, media, and audio previews.'**
  String get localPreviewsDescription;

  /// Setting for choosing media bar style
  ///
  /// In en, this message translates to:
  /// **'Media Bar Style'**
  String get mediaBarMode;

  /// Description for media bar style setting
  ///
  /// In en, this message translates to:
  /// **'Choose between various media bar styles, or turn the media bar off'**
  String get mediaBarModeDescription;

  /// Media bar style option: Moonfin
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get mediaBarModeMoonfin;

  /// Media bar style option: MakD
  ///
  /// In en, this message translates to:
  /// **'Centered'**
  String get mediaBarModeMakd;

  /// Media bar style option: Off
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get mediaBarModeOff;

  /// Media bar style option: Bookshelf
  ///
  /// In en, this message translates to:
  /// **'Bookshelf'**
  String get mediaBarModeBookshelf;

  /// Media bar style option: Gallery
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get mediaBarModeGallery;

  /// Media bar style option: Banner
  ///
  /// In en, this message translates to:
  /// **'Banner'**
  String get mediaBarModeBanner;

  /// Media bar style option: Aya
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get mediaBarModeAya;

  /// Setting for enabling media bar
  ///
  /// In en, this message translates to:
  /// **'Enable Media Bar'**
  String get enableMediaBar;

  /// Description for enable media bar
  ///
  /// In en, this message translates to:
  /// **'Show featured content slideshow on home'**
  String get showFeaturedContentSlideshow;

  /// Setting for content type
  ///
  /// In en, this message translates to:
  /// **'Content Type'**
  String get contentType;

  /// Setting for which titles the media bar draws from
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get mediaBarSourceType;

  /// Media bar source: any eligible title
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get mediaBarSourceRandom;

  /// Content type: movies and TV shows
  ///
  /// In en, this message translates to:
  /// **'Movies & TV Shows'**
  String get moviesAndTvShows;

  /// Content type: movies only
  ///
  /// In en, this message translates to:
  /// **'Movies Only'**
  String get moviesOnly;

  /// Content type: TV shows only
  ///
  /// In en, this message translates to:
  /// **'TV Shows Only'**
  String get tvShowsOnly;

  /// Setting for item count
  ///
  /// In en, this message translates to:
  /// **'Item Count'**
  String get itemCount;

  /// Label when nothing is selected
  ///
  /// In en, this message translates to:
  /// **'None selected'**
  String get noneSelected;

  /// Label when no genres are excluded
  ///
  /// In en, this message translates to:
  /// **'None excluded'**
  String get noneExcluded;

  /// Setting for auto advance
  ///
  /// In en, this message translates to:
  /// **'Auto Advance'**
  String get autoAdvance;

  /// Description for auto advance
  ///
  /// In en, this message translates to:
  /// **'Automatically advance to next slide'**
  String get autoAdvanceSlides;

  /// Setting for auto advance interval
  ///
  /// In en, this message translates to:
  /// **'Auto Advance Interval'**
  String get autoAdvanceInterval;

  /// Setting for trailer preview
  ///
  /// In en, this message translates to:
  /// **'Trailer Preview'**
  String get trailerPreview;

  /// Description for trailer preview
  ///
  /// In en, this message translates to:
  /// **'Auto-play trailers in the media bar after 3 seconds'**
  String get autoPlayTrailers;

  /// Setting for trailer audio
  ///
  /// In en, this message translates to:
  /// **'Trailer Audio'**
  String get trailerAudio;

  /// Description for trailer audio
  ///
  /// In en, this message translates to:
  /// **'Enable audio for trailers in media bar'**
  String get enableTrailerAudio;

  /// Setting for YouTube trailer captions
  ///
  /// In en, this message translates to:
  /// **'Trailer Captions'**
  String get trailerCaptions;

  /// Description for YouTube trailer captions
  ///
  /// In en, this message translates to:
  /// **'Show captions on YouTube trailers in the media bar'**
  String get trailerCaptionsDescription;

  /// Setting for episode preview
  ///
  /// In en, this message translates to:
  /// **'Episode Preview'**
  String get episodePreview;

  /// Setting for media preview
  ///
  /// In en, this message translates to:
  /// **'Media Preview'**
  String get mediaPreview;

  /// Description for episode preview
  ///
  /// In en, this message translates to:
  /// **'Play a 30-second inline preview on focused, hovered, or long-pressed cards'**
  String get episodePreviewDescription;

  /// Description for media preview
  ///
  /// In en, this message translates to:
  /// **'Play a 30-second inline preview on focused, hovered, or long-pressed cards'**
  String get mediaPreviewDescription;

  /// Setting for preview audio
  ///
  /// In en, this message translates to:
  /// **'Preview Audio'**
  String get previewAudio;

  /// Description for preview audio
  ///
  /// In en, this message translates to:
  /// **'Enable audio for media previews'**
  String get enablePreviewAudio;

  /// Home section: recently added media
  ///
  /// In en, this message translates to:
  /// **'Recently Added Media'**
  String get latestMedia;

  /// Home section: recently released
  ///
  /// In en, this message translates to:
  /// **'Recently Released'**
  String get recentlyReleased;

  /// Setting for sorting series in recently released series row
  ///
  /// In en, this message translates to:
  /// **'Recently Released Series Sort By'**
  String get recentlyReleasedSeriesType;

  /// Description for recently released series type setting
  ///
  /// In en, this message translates to:
  /// **'Sort Recently Released Series home rows by series, latest season, or latest episode air date'**
  String get recentlyReleasedSeriesTypeDescription;

  /// Home section: my media
  ///
  /// In en, this message translates to:
  /// **'My Media'**
  String get myMedia;

  /// Home section: my media small
  ///
  /// In en, this message translates to:
  /// **'My Media (Small)'**
  String get myMediaSmall;

  /// Home section: continue watching
  ///
  /// In en, this message translates to:
  /// **'Continue Watching'**
  String get continueWatching;

  /// Home section: resume audio
  ///
  /// In en, this message translates to:
  /// **'Resume Audio'**
  String get resumeAudio;

  /// Home section: resume books
  ///
  /// In en, this message translates to:
  /// **'Resume Books'**
  String get resumeBooks;

  /// Home section: what is recording and what was recorded. Called Recordings, the one name that place has (2026-09-26); the Home row itself already says Recordings.
  ///
  /// In en, this message translates to:
  /// **'Recordings'**
  String get activeRecordings;

  /// Home section: the next episode of each show being watched. "Up next" is the one wording for what plays next everywhere in the app (2026-09-26).
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get nextUp;

  /// Home section: playlists
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get playlists;

  /// Home section: live TV
  ///
  /// In en, this message translates to:
  /// **'Live TV'**
  String get liveTV;

  /// Home row: favourited live TV channels
  ///
  /// In en, this message translates to:
  /// **'Favorite Channels'**
  String get favoriteChannels;

  /// Settings title for home sections
  ///
  /// In en, this message translates to:
  /// **'Home Sections'**
  String get homeSections;

  /// Tooltip for reset to defaults button
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get resetToDefaults;

  /// Setting for home row poster size
  ///
  /// In en, this message translates to:
  /// **'Home Row Poster Size'**
  String get homeRowPosterSize;

  /// Setting for per-row image type selection
  ///
  /// In en, this message translates to:
  /// **'Per Row Image Type Selection'**
  String get perRowImageTypeSelection;

  /// Description for per-row image type selection
  ///
  /// In en, this message translates to:
  /// **'Configure image type for each enabled home row'**
  String get configureImageTypeForEachRow;

  /// Setting for merging continue watching and next up
  ///
  /// In en, this message translates to:
  /// **'Merge Continue Watching and Up next'**
  String get mergeContinueWatchingAndNextUp;

  /// Description for merge continue watching and next up
  ///
  /// In en, this message translates to:
  /// **'Combine both rows into a single home section'**
  String get combineBothRows;

  /// Setting for how far back the Next Up row reaches
  ///
  /// In en, this message translates to:
  /// **'Max days in Up next'**
  String get nextUpMaxDays;

  /// Description for the Next Up window setting
  ///
  /// In en, this message translates to:
  /// **'How long a show stays in Up next after you last watched it'**
  String get nextUpMaxDaysDescription;

  /// A number of days
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String daysValue(int days);

  /// Setting for full screen home rows
  ///
  /// In en, this message translates to:
  /// **'Expanded Home Rows'**
  String get fullScreenRows;

  /// Description for full screen home rows
  ///
  /// In en, this message translates to:
  /// **'Limit home rows to 1 row per screen'**
  String get fullScreenRowsDescription;

  /// Title for home rows padding setting
  ///
  /// In en, this message translates to:
  /// **'Home Row Padding'**
  String get homeRowsPadding;

  /// Description for home rows padding setting
  ///
  /// In en, this message translates to:
  /// **'Customize padding between home rows'**
  String get homeRowsPaddingDescription;

  /// Title for per-row image type screen
  ///
  /// In en, this message translates to:
  /// **'Per Row Image Type'**
  String get perRowImageType;

  /// Section title for per-row settings
  ///
  /// In en, this message translates to:
  /// **'Per-Row Settings'**
  String get perRowSettings;

  /// Setting for auto login
  ///
  /// In en, this message translates to:
  /// **'Auto Login'**
  String get autoLogin;

  /// Option: last user
  ///
  /// In en, this message translates to:
  /// **'Last User'**
  String get lastUser;

  /// Option: current user
  ///
  /// In en, this message translates to:
  /// **'Current User'**
  String get currentUser;

  /// Setting for always authenticate
  ///
  /// In en, this message translates to:
  /// **'Always Ask for the Password'**
  String get alwaysAuthenticate;

  /// Description for always authenticate
  ///
  /// In en, this message translates to:
  /// **'Ask for the password at every sign-in, even when this device remembers it.'**
  String get requirePasswordWithToken;

  /// Setting for confirm exit
  ///
  /// In en, this message translates to:
  /// **'Confirm Exit'**
  String get confirmExit;

  /// Description for confirm exit
  ///
  /// In en, this message translates to:
  /// **'Show confirmation before exiting'**
  String get showConfirmationBeforeExiting;

  /// Label for parental controls rating selection
  ///
  /// In en, this message translates to:
  /// **'Hide everything with these ratings from this profile, everywhere: the library, search, the guide, recordings and Home. Other profiles keep their own list.'**
  String get blockContentWithRatings;

  /// Shown when no ratings exist on server
  ///
  /// In en, this message translates to:
  /// **'No content ratings were found on this server yet.'**
  String get noContentRatingsFound;

  /// Shown when ratings fail to load
  ///
  /// In en, this message translates to:
  /// **'Could not load the list of ratings. Showing saved ratings only.'**
  String get couldNotLoadServerRatings;

  /// Shown when ratings fail to refresh
  ///
  /// In en, this message translates to:
  /// **'Could not refresh ratings from server. Showing saved ratings.'**
  String get couldNotRefreshRatings;

  /// Setting for enabling PIN code
  ///
  /// In en, this message translates to:
  /// **'Enable PIN Code'**
  String get enablePinCode;

  /// Description for enable PIN code
  ///
  /// In en, this message translates to:
  /// **'Require a PIN to access your account'**
  String get requirePinToAccess;

  /// Setting for changing PIN
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get changePin;

  /// Description for change PIN
  ///
  /// In en, this message translates to:
  /// **'Set a new PIN code'**
  String get setNewPinCode;

  /// Setting for removing PIN
  ///
  /// In en, this message translates to:
  /// **'Remove PIN'**
  String get removePin;

  /// Description for remove PIN
  ///
  /// In en, this message translates to:
  /// **'Remove PIN code protection'**
  String get removePinProtection;

  /// Settings title for screensaver
  ///
  /// In en, this message translates to:
  /// **'Screensaver'**
  String get screensaver;

  /// Setting for in-app screensaver
  ///
  /// In en, this message translates to:
  /// **'In-App Screensaver'**
  String get inAppScreensaver;

  /// Description for in-app screensaver
  ///
  /// In en, this message translates to:
  /// **'Enable the built-in screensaver'**
  String get enableBuiltInScreensaver;

  /// Setting for mode
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get mode;

  /// Screensaver mode: library art
  ///
  /// In en, this message translates to:
  /// **'Library Art'**
  String get libraryArt;

  /// Screensaver mode: logo
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get logo;

  /// Screensaver mode: clock
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get clock;

  /// Setting for timeout
  ///
  /// In en, this message translates to:
  /// **'Timeout'**
  String get timeout;

  /// Minutes duration short format
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// Setting for dimming level
  ///
  /// In en, this message translates to:
  /// **'Dimming Level'**
  String get dimmingLevel;

  /// Setting for max age rating
  ///
  /// In en, this message translates to:
  /// **'Max Age Rating'**
  String get maxAgeRating;

  /// Option: any
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get any;

  /// Age rating display
  ///
  /// In en, this message translates to:
  /// **'{age}+'**
  String agePlusValue(int age);

  /// Setting for requiring age rating
  ///
  /// In en, this message translates to:
  /// **'Require Age Rating'**
  String get requireAgeRating;

  /// Description for require age rating
  ///
  /// In en, this message translates to:
  /// **'Only show rated content'**
  String get onlyShowRatedContent;

  /// Setting for showing clock
  ///
  /// In en, this message translates to:
  /// **'Show Clock'**
  String get showClock;

  /// Description for show clock
  ///
  /// In en, this message translates to:
  /// **'Display clock during screensaver'**
  String get displayClockDuringScreensaver;

  /// Screensaver clock mode: fixed in a corner
  ///
  /// In en, this message translates to:
  /// **'Static'**
  String get clockModeStatic;

  /// Screensaver clock mode: bounces around the screen
  ///
  /// In en, this message translates to:
  /// **'Bouncing'**
  String get clockModeBouncing;

  /// Rating source: Rotten Tomatoes Critics
  ///
  /// In en, this message translates to:
  /// **'Rotten Tomatoes (Critics)'**
  String get rottenTomatoesCritics;

  /// Rating source: Rotten Tomatoes Audience
  ///
  /// In en, this message translates to:
  /// **'Rotten Tomatoes (Audience)'**
  String get rottenTomatoesAudience;

  /// Rating source: IMDb
  ///
  /// In en, this message translates to:
  /// **'IMDb'**
  String get imdb;

  /// Rating source: TMDB
  ///
  /// In en, this message translates to:
  /// **'TMDB'**
  String get tmdb;

  /// Rating source: Metacritic
  ///
  /// In en, this message translates to:
  /// **'Metacritic'**
  String get metacritic;

  /// Rating source: Metacritic User
  ///
  /// In en, this message translates to:
  /// **'Metacritic (User)'**
  String get metacriticUser;

  /// Rating source: Trakt
  ///
  /// In en, this message translates to:
  /// **'Trakt'**
  String get trakt;

  /// Rating source: Letterboxd
  ///
  /// In en, this message translates to:
  /// **'Letterboxd'**
  String get letterboxd;

  /// Rating source: MyAnimeList
  ///
  /// In en, this message translates to:
  /// **'MyAnimeList'**
  String get myAnimeList;

  /// Rating source: AniList
  ///
  /// In en, this message translates to:
  /// **'AniList'**
  String get aniList;

  /// Rating source: Community Rating
  ///
  /// In en, this message translates to:
  /// **'Community Rating'**
  String get communityRating;

  /// Settings title for ratings
  ///
  /// In en, this message translates to:
  /// **'Ratings'**
  String get ratings;

  /// Setting for additional ratings
  ///
  /// In en, this message translates to:
  /// **'Additional Ratings'**
  String get additionalRatings;

  /// Description for additional ratings
  ///
  /// In en, this message translates to:
  /// **'Show MDBList and TMDB ratings'**
  String get showMdbListAndTmdbRatings;

  /// Setting for rating labels
  ///
  /// In en, this message translates to:
  /// **'Rating Labels'**
  String get ratingLabels;

  /// Description for rating labels
  ///
  /// In en, this message translates to:
  /// **'Show labels next to rating icons'**
  String get showLabelsNextToIcons;

  /// Setting for rating badges
  ///
  /// In en, this message translates to:
  /// **'Rating Badges'**
  String get ratingBadges;

  /// Description for rating badges
  ///
  /// In en, this message translates to:
  /// **'Show decorative badges behind ratings'**
  String get showDecorativeBadges;

  /// Setting for episode ratings
  ///
  /// In en, this message translates to:
  /// **'Episode Ratings'**
  String get episodeRatings;

  /// Description for episode ratings
  ///
  /// In en, this message translates to:
  /// **'Show ratings on individual episodes'**
  String get showRatingsOnEpisodes;

  /// Section title for rating sources
  ///
  /// In en, this message translates to:
  /// **'Rating Sources'**
  String get ratingSources;

  /// Description for rating sources
  ///
  /// In en, this message translates to:
  /// **'Enable and reorder the rating sources shown throughout the app'**
  String get ratingSourcesDescription;

  /// Settings title for plugin
  ///
  /// In en, this message translates to:
  /// **'Moonbase Plugin'**
  String get pluginLabel;

  /// Status when plugin is detected
  ///
  /// In en, this message translates to:
  /// **'Plugin Detected'**
  String get pluginDetected;

  /// Status when plugin is not detected
  ///
  /// In en, this message translates to:
  /// **'Plugin Not Detected'**
  String get pluginNotDetected;

  /// Description when plugin is detected
  ///
  /// In en, this message translates to:
  /// **'Server plugin detected. Sync is enabled automatically the first time the plugin is found.'**
  String get pluginDetectedDescription;

  /// Description when plugin is not detected
  ///
  /// In en, this message translates to:
  /// **'Server plugin is not currently detected. Local settings still use their saved values or built-in defaults.'**
  String get pluginNotDetectedDescription;

  /// Plugin status with version
  ///
  /// In en, this message translates to:
  /// **'{status}\nVersion: {version}'**
  String pluginStatusVersion(String status, String version);

  /// Section title for available services
  ///
  /// In en, this message translates to:
  /// **'Available Services'**
  String get availableServices;

  /// Setting for server plugin sync
  ///
  /// In en, this message translates to:
  /// **'Server Plugin Sync'**
  String get serverPluginSync;

  /// Description for server plugin sync
  ///
  /// In en, this message translates to:
  /// **'Sync settings with the server plugin'**
  String get syncSettingsWithPlugin;

  /// Info title for sync explanation
  ///
  /// In en, this message translates to:
  /// **'What sync controls'**
  String get whatSyncControls;

  /// Description of what sync controls
  ///
  /// In en, this message translates to:
  /// **'This decides only whether your settings are kept the same on your other devices. Choosing a profile, and syncing it now, are under Personalization while this is on.'**
  String get syncControlsDescription;

  /// Seerr row: recent requests
  ///
  /// In en, this message translates to:
  /// **'Recent Requests'**
  String get recentRequests;

  /// Seerr row: recently added
  ///
  /// In en, this message translates to:
  /// **'Recently Added'**
  String get recentlyAdded;

  /// Seerr row: trending
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get trending;

  /// Seerr row: popular movies
  ///
  /// In en, this message translates to:
  /// **'Popular Movies'**
  String get popularMovies;

  /// Seerr row: movie genres
  ///
  /// In en, this message translates to:
  /// **'Movie Genres'**
  String get movieGenres;

  /// Seerr row: upcoming movies
  ///
  /// In en, this message translates to:
  /// **'Upcoming Movies'**
  String get upcomingMovies;

  /// Seerr row: studios
  ///
  /// In en, this message translates to:
  /// **'Studios'**
  String get studios;

  /// Seerr row: popular series
  ///
  /// In en, this message translates to:
  /// **'Popular Series'**
  String get popularSeries;

  /// Seerr row: series genres
  ///
  /// In en, this message translates to:
  /// **'Series Genres'**
  String get seriesGenres;

  /// Seerr row: upcoming series
  ///
  /// In en, this message translates to:
  /// **'Upcoming Series'**
  String get upcomingSeries;

  /// Seerr row: networks
  ///
  /// In en, this message translates to:
  /// **'Networks'**
  String get networks;

  /// Heading for the keyword tags a title is filed under
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// Button and dialog title for browsing a title's genres, networks and tags
  ///
  /// In en, this message translates to:
  /// **'Genres and Tags'**
  String get genresAndTags;

  /// Subtitle shown under Seerr discovery home rows
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get seerrDiscoveryRows;

  /// Seerr row: watchlist
  ///
  /// In en, this message translates to:
  /// **'Your Watchlist'**
  String get yourWatchlist;

  /// Tooltip for reset rows to defaults
  ///
  /// In en, this message translates to:
  /// **'Reset rows to defaults'**
  String get resetRowsToDefaults;

  /// Setting for enabling Seerr
  ///
  /// In en, this message translates to:
  /// **'Enable Discover'**
  String get enableSeerr;

  /// Description for enable Seerr
  ///
  /// In en, this message translates to:
  /// **'Show Discover in navigation (needs to be set up on the server)'**
  String get showSeerrInNavigation;

  /// Description when Seerr is unavailable
  ///
  /// In en, this message translates to:
  /// **'Unavailable because Discover is turned off on the server.'**
  String get seerrUnavailable;

  /// Setting for NSFW filter
  ///
  /// In en, this message translates to:
  /// **'NSFW Filter'**
  String get nsfwFilter;

  /// Description for NSFW filter
  ///
  /// In en, this message translates to:
  /// **'Hide adult content in results'**
  String get hideAdultContent;

  /// Header for the Seerr notifications settings section
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get seerrNotificationsSection;

  /// Title for the toggle that notifies approvers of new Seerr requests
  ///
  /// In en, this message translates to:
  /// **'New request notifications'**
  String get seerrNotifyNewRequestsTitle;

  /// Subtitle for the new request notifications toggle
  ///
  /// In en, this message translates to:
  /// **'Alert me when someone submits a request'**
  String get seerrNotifyNewRequestsSubtitle;

  /// Title for the toggle that notifies a requester about approvals, declines, and library availability
  ///
  /// In en, this message translates to:
  /// **'Request updates'**
  String get seerrNotifyLibraryAddedTitle;

  /// Subtitle for the library-added notifications toggle
  ///
  /// In en, this message translates to:
  /// **'Approved, declined, and added to your library'**
  String get seerrNotifyLibraryAddedSubtitle;

  /// Title for the issue notifications toggle
  ///
  /// In en, this message translates to:
  /// **'Issue updates'**
  String get seerrNotifyIssuesTitle;

  /// Subtitle for the issue notifications toggle
  ///
  /// In en, this message translates to:
  /// **'New issues, replies, and resolutions'**
  String get seerrNotifyIssuesSubtitle;

  /// Title for the toggle that notifies about anything newly added to the server library, not just requested media
  ///
  /// In en, this message translates to:
  /// **'New media added'**
  String get seerrNotifyNewMediaTitle;

  /// Subtitle for the new media notifications toggle
  ///
  /// In en, this message translates to:
  /// **'Anything new added to the library'**
  String get seerrNotifyNewMediaSubtitle;

  /// Label showing logged in username
  ///
  /// In en, this message translates to:
  /// **'Logged in as: {username}'**
  String loggedInAs(String username);

  /// Section title for discover rows
  ///
  /// In en, this message translates to:
  /// **'Discover Page'**
  String get discoverRows;

  /// Description for discover rows with plugin
  ///
  /// In en, this message translates to:
  /// **'Choose the rows to show on the Discover page. Drag to reorder. Your order follows you to your other devices.'**
  String get discoverRowsDescriptionPlugin;

  /// Description for discover rows without plugin
  ///
  /// In en, this message translates to:
  /// **'Choose the rows to show on the Discover page. Drag to reorder.'**
  String get discoverRowsDescription;

  /// Status: enabled
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get enabled;

  /// Status: hidden
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get hidden;

  /// About screen title
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// Version display
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionValue(String version);

  /// Link to open source licenses
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get openSourceLicenses;

  /// Link to source code
  ///
  /// In en, this message translates to:
  /// **'Source Code'**
  String get sourceCode;

  /// Displayed source code repository URL
  ///
  /// In en, this message translates to:
  /// **'https://github.com/Moonfin-Client/Moonfin-Core'**
  String get sourceCodeUrl;

  /// Button to check for updates
  ///
  /// In en, this message translates to:
  /// **'Check for Updates Now'**
  String get checkForUpdatesNow;

  /// Description for check for updates
  ///
  /// In en, this message translates to:
  /// **'Checks latest desktop release for this platform'**
  String get checksLatestDesktopRelease;

  /// Message when app is up to date
  ///
  /// In en, this message translates to:
  /// **'You are up to date.'**
  String get youAreUpToDate;

  /// Error when update check fails
  ///
  /// In en, this message translates to:
  /// **'Could not check for updates right now.'**
  String get couldNotCheckForUpdates;

  /// Message when no compatible update is found
  ///
  /// In en, this message translates to:
  /// **'No compatible update package found for this platform.'**
  String get noCompatibleUpdate;

  /// Message when update checks not supported
  ///
  /// In en, this message translates to:
  /// **'Update checks are not supported on this platform.'**
  String get updateChecksNotSupported;

  /// Message when notifications are disabled
  ///
  /// In en, this message translates to:
  /// **'Update notifications are disabled.'**
  String get updateNotificationsDisabled;

  /// Message when checking too soon
  ///
  /// In en, this message translates to:
  /// **'Please wait before checking again.'**
  String get pleaseWaitBeforeChecking;

  /// Message when update was already shown
  ///
  /// In en, this message translates to:
  /// **'Latest update was already shown.'**
  String get latestUpdateAlreadyShown;

  /// Message when an update is available
  ///
  /// In en, this message translates to:
  /// **'Update available.'**
  String get updateAvailable;

  /// Message with specific update version
  ///
  /// In en, this message translates to:
  /// **'Update available: v{version}'**
  String updateAvailableVersion(String version);

  /// Setting for update notifications
  ///
  /// In en, this message translates to:
  /// **'Update Notifications'**
  String get updateNotifications;

  /// Description for update notifications
  ///
  /// In en, this message translates to:
  /// **'Show when updates are available'**
  String get showWhenUpdatesAvailable;

  /// Title of the update dialog showing the new version
  ///
  /// In en, this message translates to:
  /// **'v{version} Available'**
  String updateAvailableTitle(String version);

  /// Option to read the release notes in a browser
  ///
  /// In en, this message translates to:
  /// **'Read Release Notes'**
  String get readReleaseNotes;

  /// Label shown while an update is being downloaded
  ///
  /// In en, this message translates to:
  /// **'Downloading update...'**
  String get downloadingUpdate;

  /// Error shown when the update download fails
  ///
  /// In en, this message translates to:
  /// **'Update download failed. Please try again.'**
  String get updateDownloadFailed;

  /// Option to open the GitHub releases page in a browser (Linux)
  ///
  /// In en, this message translates to:
  /// **'Open Releases Page'**
  String get openReleasesPage;

  /// Navigation settings title
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get navigation;

  /// Appearance settings subtitle on mobile
  ///
  /// In en, this message translates to:
  /// **'Watched indicators, backdrops'**
  String get watchedIndicatorsBackdrops;

  /// Appearance settings subtitle on desktop
  ///
  /// In en, this message translates to:
  /// **'Focus color, watched indicators, backdrops'**
  String get focusColorWatchedIndicatorsBackdrops;

  /// Navigation settings subtitle
  ///
  /// In en, this message translates to:
  /// **'Navbar style, toolbar buttons, appearance'**
  String get navbarStyleToolbarAppearance;

  /// Home sections settings subtitle
  ///
  /// In en, this message translates to:
  /// **'Reorder and toggle both library and external-based home rows'**
  String get reorderToggleHomeRows;

  /// Media bar settings subtitle
  ///
  /// In en, this message translates to:
  /// **'Featured content, appearance'**
  String get featuredContentAppearance;

  /// Library display settings subtitle
  ///
  /// In en, this message translates to:
  /// **'Poster size, image type, folder view'**
  String get posterSizeImageTypeFolderView;

  /// Ratings settings subtitle
  ///
  /// In en, this message translates to:
  /// **'MDBList, TMDB, and rating sources'**
  String get mdbListTmdbRatingSources;

  /// Setting for storage limit
  ///
  /// In en, this message translates to:
  /// **'Storage Limit'**
  String get storageLimit;

  /// Option: no limit
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get noLimit;

  /// Gigabyte value display
  ///
  /// In en, this message translates to:
  /// **'{value} GB'**
  String gbValue(String value);

  /// Megabyte value display
  ///
  /// In en, this message translates to:
  /// **'{value} MB'**
  String mbValue(int value);

  /// No description provided for @imageCacheLimit.
  ///
  /// In en, this message translates to:
  /// **'Image cache limit'**
  String get imageCacheLimit;

  /// No description provided for @clearImageCache.
  ///
  /// In en, this message translates to:
  /// **'Clear image cache'**
  String get clearImageCache;

  /// No description provided for @imageCacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Image cache cleared'**
  String get imageCacheCleared;

  /// Button to clear
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// Button to browse files
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get browse;

  /// Seerr brand name
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get seerr;

  /// Shown when a search or browse returns no items
  ///
  /// In en, this message translates to:
  /// **'Nothing to show here yet. Try another list, or search for it by name.'**
  String get noResults;

  /// Seerr media status when item is available
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get seerrAvailableStatus;

  /// Seerr media status when item has been requested
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get seerrRequestedStatus;

  /// Seerr download bar label when the server reports no usable file sizes
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get seerrDownloading;

  /// Label above the Seerr download progress bar when byte counts are known
  ///
  /// In en, this message translates to:
  /// **'Downloading · {done} / {total}'**
  String seerrDownloadingSize(String done, String total);

  /// Short form of the Seerr download label, used when the card is too narrow for the verb
  ///
  /// In en, this message translates to:
  /// **'{done} / {total}'**
  String seerrDownloadedOfTotal(String done, String total);

  /// Standalone percentage shown at the end of the Seerr download bar label
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String seerrPercentValue(int percent);

  /// Label above the Seerr download progress bar
  ///
  /// In en, this message translates to:
  /// **'Downloading · {percent}%'**
  String seerrDownloadingPercent(int percent);

  /// Label when a Seerr download has finished and is importing
  ///
  /// In en, this message translates to:
  /// **'Importing'**
  String get seerrImportingStatus;

  /// Status bar item count
  ///
  /// In en, this message translates to:
  /// **'{count} Items'**
  String itemsCount(int count);

  /// Dialog title for Seerr browse settings
  ///
  /// In en, this message translates to:
  /// **'Discover Settings'**
  String get seerrSettings;

  /// Button to request more seasons
  ///
  /// In en, this message translates to:
  /// **'Request More'**
  String get requestMore;

  /// Button to request more seasons in 4K, shown next to the non-4K Request More button
  ///
  /// In en, this message translates to:
  /// **'Request More in 4K'**
  String get requestMore4k;

  /// Button to submit a media request
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get request;

  /// Button to submit a 4K media request, shown next to the non-4K Request button
  ///
  /// In en, this message translates to:
  /// **'Request 4K'**
  String get request4k;

  /// Disabled label shown when a 4K request already exists and the user cannot cancel it
  ///
  /// In en, this message translates to:
  /// **'4K Requested'**
  String get requested4k;

  /// Button/dialog title to cancel a media request
  ///
  /// In en, this message translates to:
  /// **'Cancel Request'**
  String get cancelRequest;

  /// Button/dialog title to cancel a 4K media request
  ///
  /// In en, this message translates to:
  /// **'Cancel 4K Request'**
  String get cancelRequest4k;

  /// Button to play available media in Moon TV
  ///
  /// In en, this message translates to:
  /// **'Play in Moon TV'**
  String get playInMoonfin;

  /// Label showing who requested media
  ///
  /// In en, this message translates to:
  /// **'Requested by {name}'**
  String requestedByName(String name);

  /// Details screen button opening the pending requests to approve or decline
  ///
  /// In en, this message translates to:
  /// **'Manage Requests'**
  String get manageRequests;

  /// Details screen button adding the title to the Seerr watchlist
  ///
  /// In en, this message translates to:
  /// **'Watchlist'**
  String get watchlist;

  /// Details screen button label when the title is already on the Seerr watchlist
  ///
  /// In en, this message translates to:
  /// **'On Watchlist'**
  String get onWatchlist;

  /// Tooltip/button to approve a request
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// Tooltip/button to decline a request
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get declineAction;

  /// Section title for similar media
  ///
  /// In en, this message translates to:
  /// **'Similar'**
  String get similar;

  /// Section title for recommended media
  ///
  /// In en, this message translates to:
  /// **'Recommendations'**
  String get recommendations;

  /// Confirmation message for single request cancellation
  ///
  /// In en, this message translates to:
  /// **'Cancel request for \"{title}\"?'**
  String cancelRequestForTitle(String title);

  /// Confirmation message for multiple request cancellation
  ///
  /// In en, this message translates to:
  /// **'Cancel {count} requests for \"{title}\"?'**
  String cancelCountRequestsForTitle(int count, String title);

  /// Button to keep/dismiss a cancel dialog
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get keep;

  /// Snackbar when Seerr item cannot be found in Jellyfin
  ///
  /// In en, this message translates to:
  /// **'Item not found in your Moon TV library'**
  String get itemNotFoundInLibrary;

  /// Snackbar when library search fails
  ///
  /// In en, this message translates to:
  /// **'Error searching library'**
  String get errorSearchingLibrary;

  /// Movie budget display
  ///
  /// In en, this message translates to:
  /// **'Budget: \${amount}'**
  String budgetAmount(String amount);

  /// Movie revenue display
  ///
  /// In en, this message translates to:
  /// **'Revenue: \${amount}'**
  String revenueAmount(String amount);

  /// Number of seasons label
  ///
  /// In en, this message translates to:
  /// **'{count} {label}'**
  String seasonsCount(int count, String label);

  /// Bottom sheet title for requesting media
  ///
  /// In en, this message translates to:
  /// **'Request {type}'**
  String requestSeriesOrMovie(String type);

  /// Bottom sheet title for requesting media in 4K
  ///
  /// In en, this message translates to:
  /// **'Request 4K {type}'**
  String requestSeriesOrMovie4k(String type);

  /// Button to finalize a media request
  ///
  /// In en, this message translates to:
  /// **'Submit Request'**
  String get submitRequest;

  /// Checkbox label for selecting all seasons
  ///
  /// In en, this message translates to:
  /// **'All Seasons'**
  String get allSeasons;

  /// Banner in the Seerr request dialog for a continuing series whose aired seasons are all in the library
  ///
  /// In en, this message translates to:
  /// **'Series Continuing · Future Seasons Can Be Requested'**
  String get seerrSeriesContinuing;

  /// Expansion tile for advanced request options
  ///
  /// In en, this message translates to:
  /// **'Advanced Settings'**
  String get advancedOptions;

  /// Shown when no Radarr/Sonarr servers are set up
  ///
  /// In en, this message translates to:
  /// **'No service servers configured'**
  String get noServiceServersConfigured;

  /// Dropdown label for server selection
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get server;

  /// Dropdown label for quality profile selection
  ///
  /// In en, this message translates to:
  /// **'Quality Profile'**
  String get qualityProfile;

  /// Dropdown label for root folder selection
  ///
  /// In en, this message translates to:
  /// **'Root Folder'**
  String get rootFolder;

  /// Button to expand truncated content
  ///
  /// In en, this message translates to:
  /// **'Show More'**
  String get showMore;

  /// Section title for cast appearances
  ///
  /// In en, this message translates to:
  /// **'Appearances'**
  String get appearances;

  /// Section title for crew credits
  ///
  /// In en, this message translates to:
  /// **'Crew'**
  String get crewSection;

  /// Person age display
  ///
  /// In en, this message translates to:
  /// **'age {age}'**
  String ageValue(int age);

  /// Shown when request list is empty
  ///
  /// In en, this message translates to:
  /// **'No requests'**
  String get noRequests;

  /// Request status label
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingStatus;

  /// Request status label
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get declinedStatus;

  /// Request status label
  ///
  /// In en, this message translates to:
  /// **'Partially Available'**
  String get partiallyAvailable;

  /// Request status label
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get downloadingStatus;

  /// Request status label
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approvedStatus;

  /// Request status label when no request exists
  ///
  /// In en, this message translates to:
  /// **'Not Requested'**
  String get notRequestedStatus;

  /// Request status label for blocklisted media
  ///
  /// In en, this message translates to:
  /// **'Blocklisted'**
  String get blocklistedStatus;

  /// Request status label for deleted media
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get deletedStatus;

  /// Request status label when the request failed to send to Radarr/Sonarr
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failedStatus;

  /// Filter label for approved requests being processed
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get processingStatus;

  /// Label showing which manager acted on a request
  ///
  /// In en, this message translates to:
  /// **'Modified by {name}'**
  String modifiedByName(String name);

  /// Request status label when the request finished
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedStatus;

  /// Error when creating a request that already exists
  ///
  /// In en, this message translates to:
  /// **'This title was already requested'**
  String get requestErrorDuplicate;

  /// Error when the user is out of request quota
  ///
  /// In en, this message translates to:
  /// **'Request limit reached'**
  String get requestErrorQuota;

  /// Error when requesting blocklisted media
  ///
  /// In en, this message translates to:
  /// **'This title is blocklisted'**
  String get requestErrorBlocklisted;

  /// Error when every season is already requested or available
  ///
  /// In en, this message translates to:
  /// **'No seasons left to request'**
  String get requestErrorNoSeasons;

  /// Error when the user lacks request permission
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to make this request'**
  String get requestErrorPermission;

  /// Requests tab and screen title
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get seerrRequestsTitle;

  /// Issues tab title on the requests hub
  ///
  /// In en, this message translates to:
  /// **'Issues'**
  String get seerrIssuesTitle;

  /// Request sort option, most recently added first
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get sortNewest;

  /// Request sort option, most recently updated first
  ///
  /// In en, this message translates to:
  /// **'Last Modified'**
  String get sortLastModified;

  /// Shown when the issue list is empty
  ///
  /// In en, this message translates to:
  /// **'No issues'**
  String get noIssues;

  /// Quota line in the request dialog
  ///
  /// In en, this message translates to:
  /// **'{remaining} of {limit} movie requests remaining'**
  String movieQuotaRemaining(int remaining, int limit);

  /// Quota line in the request dialog for series
  ///
  /// In en, this message translates to:
  /// **'{remaining} of {limit} season requests remaining'**
  String seasonQuotaRemaining(int remaining, int limit);

  /// Banner on a movie that belongs to a collection
  ///
  /// In en, this message translates to:
  /// **'Part of {name}'**
  String partOfCollectionName(String name);

  /// Link to open the collection screen
  ///
  /// In en, this message translates to:
  /// **'View Collection'**
  String get viewCollection;

  /// Button to request movies from a collection
  ///
  /// In en, this message translates to:
  /// **'Request Collection'**
  String get requestCollection;

  /// Collection header summary line
  ///
  /// In en, this message translates to:
  /// **'{total} movies · {available} available'**
  String collectionMoviesSummary(int total, int available);

  /// Submit button on the collection request sheet
  ///
  /// In en, this message translates to:
  /// **'Request {count} movies'**
  String requestMoviesCount(int count);

  /// Progress label while collection requests are submitted
  ///
  /// In en, this message translates to:
  /// **'Requesting {current} of {total}...'**
  String requestingProgress(int current, int total);

  /// Snackbar after a collection request succeeds
  ///
  /// In en, this message translates to:
  /// **'Requested {count} movies'**
  String requestedMoviesCount(int count);

  /// Snackbar when some collection requests failed
  ///
  /// In en, this message translates to:
  /// **'Requested {ok} of {total} movies'**
  String requestedMoviesPartial(int ok, int total);

  /// Shown instead of the request button when nothing is requestable
  ///
  /// In en, this message translates to:
  /// **'All movies are already available or requested'**
  String get collectionAllRequested;

  /// Button on the seerr detail screen to report a media issue
  ///
  /// In en, this message translates to:
  /// **'Report Issue'**
  String get reportIssue;

  /// Issue type option
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get issueTypeVideo;

  /// Issue type option
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get issueTypeAudio;

  /// Label for the issue description field
  ///
  /// In en, this message translates to:
  /// **'What\'s wrong?'**
  String get whatsWrong;

  /// Episode dropdown option covering the whole season
  ///
  /// In en, this message translates to:
  /// **'All Episodes'**
  String get allEpisodes;

  /// Episode dropdown label
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get episode;

  /// Issue status label
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openStatus;

  /// Issue status label
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get resolvedStatus;

  /// Button to resolve an issue
  ///
  /// In en, this message translates to:
  /// **'Resolve'**
  String get resolveAction;

  /// Button to reopen a resolved issue
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get reopenAction;

  /// Label showing who reported an issue
  ///
  /// In en, this message translates to:
  /// **'Reported by {name}'**
  String reportedByName(String name);

  /// Number of comments on an issue
  ///
  /// In en, this message translates to:
  /// **'{count} comments'**
  String commentsCount(int count);

  /// Hint for the issue comment field
  ///
  /// In en, this message translates to:
  /// **'Add a comment'**
  String get addComment;

  /// Confirmation before deleting an issue
  ///
  /// In en, this message translates to:
  /// **'Delete this issue?'**
  String get deleteIssueConfirm;

  /// Button to submit an issue report
  ///
  /// In en, this message translates to:
  /// **'Submit Report'**
  String get submitReport;

  /// Stat label for TMDB user score
  ///
  /// In en, this message translates to:
  /// **'TMDB Score'**
  String get tmdbScore;

  /// Stat label for release date
  ///
  /// In en, this message translates to:
  /// **'Release Date'**
  String get releaseDateLabel;

  /// Stat label for first air date
  ///
  /// In en, this message translates to:
  /// **'First Air Date'**
  String get firstAirDateLabel;

  /// Stat label for revenue
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get revenueLabel;

  /// Stat label for runtime
  ///
  /// In en, this message translates to:
  /// **'Runtime'**
  String get runtimeLabel;

  /// Stat label for budget
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budgetLabel;

  /// Stat label for original language
  ///
  /// In en, this message translates to:
  /// **'Original Language'**
  String get originalLanguageLabel;

  /// Stat label for number of seasons
  ///
  /// In en, this message translates to:
  /// **'Seasons'**
  String get seasonsLabel;

  /// Stat label for number of episodes
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get episodesLabel;

  /// No description provided for @access.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get access;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @catalog.
  ///
  /// In en, this message translates to:
  /// **'Catalog'**
  String get catalog;

  /// No description provided for @content.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get content;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @disable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get disable;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @encoding.
  ///
  /// In en, this message translates to:
  /// **'Encoding'**
  String get encoding;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @forward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get forward;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @go.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get go;

  /// No description provided for @install.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get install;

  /// No description provided for @installed.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get installed;

  /// No description provided for @interval.
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get interval;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @networking.
  ///
  /// In en, this message translates to:
  /// **'Networking'**
  String get networking;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @path.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get path;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get paused;

  /// No description provided for @permissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get permissions;

  /// Action button label to play media
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// Pause action label
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get processing;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @provider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get provider;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @remote.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get remote;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @revoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get revoke;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @root.
  ///
  /// In en, this message translates to:
  /// **'Root'**
  String get root;

  /// No description provided for @run.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get run;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @sessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get sessions;

  /// No description provided for @set.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get set;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @streaming.
  ///
  /// In en, this message translates to:
  /// **'Streaming'**
  String get streaming;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @trickplay.
  ///
  /// In en, this message translates to:
  /// **'Trickplay'**
  String get trickplay;

  /// No description provided for @uninstall.
  ///
  /// In en, this message translates to:
  /// **'Uninstall'**
  String get uninstall;

  /// No description provided for @up.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get up;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// No description provided for @unmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get unmute;

  /// No description provided for @mute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get mute;

  /// No description provided for @branding.
  ///
  /// In en, this message translates to:
  /// **'Branding'**
  String get branding;

  /// No description provided for @adminDrawerDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get adminDrawerDashboard;

  /// No description provided for @adminDrawerAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get adminDrawerAnalytics;

  /// No description provided for @adminDrawerSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get adminDrawerSettings;

  /// No description provided for @adminDrawerBranding.
  ///
  /// In en, this message translates to:
  /// **'Branding'**
  String get adminDrawerBranding;

  /// No description provided for @adminDrawerUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminDrawerUsers;

  /// No description provided for @adminDrawerLibraries.
  ///
  /// In en, this message translates to:
  /// **'Libraries'**
  String get adminDrawerLibraries;

  /// No description provided for @adminDrawerDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get adminDrawerDisplay;

  /// No description provided for @adminDrawerMetadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get adminDrawerMetadata;

  /// No description provided for @adminDrawerNfo.
  ///
  /// In en, this message translates to:
  /// **'NFO Settings'**
  String get adminDrawerNfo;

  /// No description provided for @adminDrawerTranscoding.
  ///
  /// In en, this message translates to:
  /// **'Transcoding'**
  String get adminDrawerTranscoding;

  /// No description provided for @adminDrawerResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get adminDrawerResume;

  /// No description provided for @adminDrawerStreaming.
  ///
  /// In en, this message translates to:
  /// **'Streaming'**
  String get adminDrawerStreaming;

  /// No description provided for @adminDrawerTrickplay.
  ///
  /// In en, this message translates to:
  /// **'Trickplay'**
  String get adminDrawerTrickplay;

  /// No description provided for @adminDrawerDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get adminDrawerDevices;

  /// No description provided for @adminDrawerActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get adminDrawerActivity;

  /// No description provided for @adminDrawerNetworking.
  ///
  /// In en, this message translates to:
  /// **'Networking'**
  String get adminDrawerNetworking;

  /// No description provided for @adminDrawerApiKeys.
  ///
  /// In en, this message translates to:
  /// **'API Keys'**
  String get adminDrawerApiKeys;

  /// No description provided for @adminDrawerBackups.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get adminDrawerBackups;

  /// No description provided for @adminDrawerLogs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get adminDrawerLogs;

  /// No description provided for @adminDrawerScheduledTasks.
  ///
  /// In en, this message translates to:
  /// **'Scheduled Tasks'**
  String get adminDrawerScheduledTasks;

  /// No description provided for @adminDrawerPlugins.
  ///
  /// In en, this message translates to:
  /// **'Plugins'**
  String get adminDrawerPlugins;

  /// No description provided for @adminDrawerRepositories.
  ///
  /// In en, this message translates to:
  /// **'Repositories'**
  String get adminDrawerRepositories;

  /// No description provided for @adminDrawerLiveTv.
  ///
  /// In en, this message translates to:
  /// **'Live TV'**
  String get adminDrawerLiveTv;

  /// No description provided for @adminExitTooltip.
  ///
  /// In en, this message translates to:
  /// **'Exit Admin'**
  String get adminExitTooltip;

  /// No description provided for @adminDashboardLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load dashboard'**
  String get adminDashboardLoadFailed;

  /// No description provided for @adminMediaOverview.
  ///
  /// In en, this message translates to:
  /// **'Media Overview'**
  String get adminMediaOverview;

  /// No description provided for @adminMediaTotalsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load server media totals.'**
  String get adminMediaTotalsError;

  /// No description provided for @adminMediaOverviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A quick read on how much content is on this server.'**
  String get adminMediaOverviewSubtitle;

  /// No description provided for @adminPluginUpdatesAvailable.
  ///
  /// In en, this message translates to:
  /// **'Plugin updates available: {count}'**
  String adminPluginUpdatesAvailable(int count);

  /// No description provided for @adminPluginsRequiringRestart.
  ///
  /// In en, this message translates to:
  /// **'Plugins requiring restart: {count}'**
  String adminPluginsRequiringRestart(int count);

  /// No description provided for @adminFailedScheduledTasks.
  ///
  /// In en, this message translates to:
  /// **'Failed scheduled tasks: {count}'**
  String adminFailedScheduledTasks(int count);

  /// No description provided for @adminRecentAlertEntries.
  ///
  /// In en, this message translates to:
  /// **'Recent warning/error entries: {count}'**
  String adminRecentAlertEntries(int count);

  /// No description provided for @analyticsMediaDistribution.
  ///
  /// In en, this message translates to:
  /// **'Media Distribution'**
  String get analyticsMediaDistribution;

  /// No description provided for @analyticsVideoCodecs.
  ///
  /// In en, this message translates to:
  /// **'Video Codecs'**
  String get analyticsVideoCodecs;

  /// No description provided for @analyticsAudioCodecs.
  ///
  /// In en, this message translates to:
  /// **'Audio Codecs'**
  String get analyticsAudioCodecs;

  /// No description provided for @analyticsContainers.
  ///
  /// In en, this message translates to:
  /// **'Containers'**
  String get analyticsContainers;

  /// No description provided for @analyticsTopGenres.
  ///
  /// In en, this message translates to:
  /// **'Top Genres'**
  String get analyticsTopGenres;

  /// No description provided for @analyticsReleaseYears.
  ///
  /// In en, this message translates to:
  /// **'Release Years'**
  String get analyticsReleaseYears;

  /// No description provided for @analyticsContentRatings.
  ///
  /// In en, this message translates to:
  /// **'Content Ratings'**
  String get analyticsContentRatings;

  /// No description provided for @analyticsRuntimeBuckets.
  ///
  /// In en, this message translates to:
  /// **'Runtime Buckets'**
  String get analyticsRuntimeBuckets;

  /// No description provided for @analyticsFileFormats.
  ///
  /// In en, this message translates to:
  /// **'File Formats'**
  String get analyticsFileFormats;

  /// No description provided for @analyticsNoData.
  ///
  /// In en, this message translates to:
  /// **'No Data Available.'**
  String get analyticsNoData;

  /// No description provided for @adminServerInfo.
  ///
  /// In en, this message translates to:
  /// **'Server Info'**
  String get adminServerInfo;

  /// No description provided for @adminRestartPending.
  ///
  /// In en, this message translates to:
  /// **'Restart Pending'**
  String get adminRestartPending;

  /// No description provided for @adminServerPaths.
  ///
  /// In en, this message translates to:
  /// **'Server Paths'**
  String get adminServerPaths;

  /// No description provided for @adminServerActions.
  ///
  /// In en, this message translates to:
  /// **'Server Actions'**
  String get adminServerActions;

  /// No description provided for @adminRestartServer.
  ///
  /// In en, this message translates to:
  /// **'Restart Server'**
  String get adminRestartServer;

  /// No description provided for @adminShutdownServer.
  ///
  /// In en, this message translates to:
  /// **'Shutdown Server'**
  String get adminShutdownServer;

  /// No description provided for @adminScanLibraries.
  ///
  /// In en, this message translates to:
  /// **'Scan Libraries'**
  String get adminScanLibraries;

  /// No description provided for @adminLibraryScanStarted.
  ///
  /// In en, this message translates to:
  /// **'Library scan started'**
  String get adminLibraryScanStarted;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorGeneric(String error);

  /// No description provided for @adminServerRebootInProgress.
  ///
  /// In en, this message translates to:
  /// **'Server reboot in progress'**
  String get adminServerRebootInProgress;

  /// No description provided for @adminServerRebootMessage.
  ///
  /// In en, this message translates to:
  /// **'Server reboot in progress, please restart Moon TV'**
  String get adminServerRebootMessage;

  /// No description provided for @adminActiveSessions.
  ///
  /// In en, this message translates to:
  /// **'Active Sessions'**
  String get adminActiveSessions;

  /// No description provided for @adminSessionsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load sessions'**
  String get adminSessionsLoadFailed;

  /// No description provided for @adminNoActiveSessions.
  ///
  /// In en, this message translates to:
  /// **'No active sessions'**
  String get adminNoActiveSessions;

  /// No description provided for @adminRecentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get adminRecentActivity;

  /// No description provided for @adminNoRecentActivity.
  ///
  /// In en, this message translates to:
  /// **'No recent activity'**
  String get adminNoRecentActivity;

  /// No description provided for @adminCommandFailed.
  ///
  /// In en, this message translates to:
  /// **'Command failed: {error}'**
  String adminCommandFailed(String error);

  /// No description provided for @adminSendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get adminSendMessage;

  /// No description provided for @adminMessageTextHint.
  ///
  /// In en, this message translates to:
  /// **'Message text'**
  String get adminMessageTextHint;

  /// No description provided for @adminSetVolume.
  ///
  /// In en, this message translates to:
  /// **'Set Volume'**
  String get adminSetVolume;

  /// No description provided for @sessionPrev.
  ///
  /// In en, this message translates to:
  /// **'Prev'**
  String get sessionPrev;

  /// No description provided for @sessionRewind.
  ///
  /// In en, this message translates to:
  /// **'Rewind'**
  String get sessionRewind;

  /// No description provided for @sessionForward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get sessionForward;

  /// No description provided for @sessionNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get sessionNext;

  /// No description provided for @sessionVolumeDown.
  ///
  /// In en, this message translates to:
  /// **'Vol –'**
  String get sessionVolumeDown;

  /// No description provided for @sessionVolumeUp.
  ///
  /// In en, this message translates to:
  /// **'Vol +'**
  String get sessionVolumeUp;

  /// No description provided for @uhd4k.
  ///
  /// In en, this message translates to:
  /// **'4K'**
  String get uhd4k;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get nowPlaying;

  /// No description provided for @volume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volume;

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// No description provided for @videoCodec.
  ///
  /// In en, this message translates to:
  /// **'Video Codec'**
  String get videoCodec;

  /// No description provided for @audioCodec.
  ///
  /// In en, this message translates to:
  /// **'Audio Codec'**
  String get audioCodec;

  /// No description provided for @hwAccel.
  ///
  /// In en, this message translates to:
  /// **'HW Accel'**
  String get hwAccel;

  /// No description provided for @completion.
  ///
  /// In en, this message translates to:
  /// **'Completion'**
  String get completion;

  /// No description provided for @direct.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get direct;

  /// No description provided for @adminDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get adminDisconnect;

  /// Error message when item detail fails to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load'**
  String get failedToLoad;

  /// No description provided for @adminClearDates.
  ///
  /// In en, this message translates to:
  /// **'Clear dates'**
  String get adminClearDates;

  /// No description provided for @adminActivitySeverityAll.
  ///
  /// In en, this message translates to:
  /// **'All severities'**
  String get adminActivitySeverityAll;

  /// No description provided for @adminActivityDateRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get adminActivityDateRange;

  /// No description provided for @adminActivityLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load activity log: {error}'**
  String adminActivityLoadFailed(String error);

  /// No description provided for @adminNoActivityEntries.
  ///
  /// In en, this message translates to:
  /// **'No activity entries'**
  String get adminNoActivityEntries;

  /// No description provided for @adminEditDeviceName.
  ///
  /// In en, this message translates to:
  /// **'Edit Device Name'**
  String get adminEditDeviceName;

  /// No description provided for @adminCustomName.
  ///
  /// In en, this message translates to:
  /// **'Custom Name'**
  String get adminCustomName;

  /// No description provided for @adminDeviceNameUpdated.
  ///
  /// In en, this message translates to:
  /// **'Device name updated'**
  String get adminDeviceNameUpdated;

  /// No description provided for @adminDeviceUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update device: {error}'**
  String adminDeviceUpdateFailed(String error);

  /// No description provided for @adminDeleteDevice.
  ///
  /// In en, this message translates to:
  /// **'Delete Device'**
  String get adminDeleteDevice;

  /// No description provided for @adminDeviceDeleted.
  ///
  /// In en, this message translates to:
  /// **'Device deleted'**
  String get adminDeviceDeleted;

  /// No description provided for @adminDeviceDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete device: {error}'**
  String adminDeviceDeleteFailed(String error);

  /// No description provided for @adminRemoveDeviceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove device \'{name}\'? The user will need to sign in again on this device.'**
  String adminRemoveDeviceConfirm(String name);

  /// No description provided for @adminDeleteAllDevices.
  ///
  /// In en, this message translates to:
  /// **'Delete all devices'**
  String get adminDeleteAllDevices;

  /// No description provided for @adminDeleteAllDevicesConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {count} devices? Affected users will need to sign in again. Your current device is not affected.'**
  String adminDeleteAllDevicesConfirm(int count);

  /// No description provided for @adminDevicesDeletedAll.
  ///
  /// In en, this message translates to:
  /// **'Devices removed'**
  String get adminDevicesDeletedAll;

  /// No description provided for @adminDevicesDeletedPartial.
  ///
  /// In en, this message translates to:
  /// **'Removed some devices; {count} could not be removed.'**
  String adminDevicesDeletedPartial(int count);

  /// No description provided for @adminDevicesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load devices'**
  String get adminDevicesLoadFailed;

  /// No description provided for @adminSearchDevices.
  ///
  /// In en, this message translates to:
  /// **'Search devices'**
  String get adminSearchDevices;

  /// No description provided for @adminThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This Device'**
  String get adminThisDevice;

  /// No description provided for @adminEditName.
  ///
  /// In en, this message translates to:
  /// **'Edit Name'**
  String get adminEditName;

  /// No description provided for @adminLibrariesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load libraries'**
  String get adminLibrariesLoadFailed;

  /// No description provided for @adminNoLibraries.
  ///
  /// In en, this message translates to:
  /// **'No libraries configured'**
  String get adminNoLibraries;

  /// No description provided for @adminScanAllLibraries.
  ///
  /// In en, this message translates to:
  /// **'Scan All Libraries'**
  String get adminScanAllLibraries;

  /// No description provided for @adminAddLibrary.
  ///
  /// In en, this message translates to:
  /// **'Add Library'**
  String get adminAddLibrary;

  /// No description provided for @adminScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to start scan: {error}'**
  String adminScanFailed(String error);

  /// No description provided for @adminRenameLibrary.
  ///
  /// In en, this message translates to:
  /// **'Rename Library'**
  String get adminRenameLibrary;

  /// No description provided for @adminNewName.
  ///
  /// In en, this message translates to:
  /// **'New name'**
  String get adminNewName;

  /// No description provided for @adminLibraryRenamed.
  ///
  /// In en, this message translates to:
  /// **'Library renamed to \"{name}\"'**
  String adminLibraryRenamed(String name);

  /// No description provided for @adminRenameFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to rename: {error}'**
  String adminRenameFailed(String error);

  /// No description provided for @adminDeleteLibrary.
  ///
  /// In en, this message translates to:
  /// **'Delete Library'**
  String get adminDeleteLibrary;

  /// No description provided for @adminLibraryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Library \"{name}\" deleted'**
  String adminLibraryDeleted(String name);

  /// No description provided for @adminLibraryDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete library: {error}'**
  String adminLibraryDeleteFailed(String error);

  /// No description provided for @adminAddPathFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add path: {error}'**
  String adminAddPathFailed(String error);

  /// No description provided for @adminRemovePath.
  ///
  /// In en, this message translates to:
  /// **'Remove Path'**
  String get adminRemovePath;

  /// No description provided for @adminRemovePathConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{path}\" from this library?'**
  String adminRemovePathConfirm(String path);

  /// No description provided for @adminRemovePathFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove path: {error}'**
  String adminRemovePathFailed(String error);

  /// No description provided for @adminLibraryOptionsSaved.
  ///
  /// In en, this message translates to:
  /// **'Library options saved'**
  String get adminLibraryOptionsSaved;

  /// No description provided for @adminLibraryOptionsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save options: {error}'**
  String adminLibraryOptionsSaveFailed(String error);

  /// No description provided for @adminLibraryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load library'**
  String get adminLibraryLoadFailed;

  /// No description provided for @adminNoMediaPaths.
  ///
  /// In en, this message translates to:
  /// **'No media paths configured'**
  String get adminNoMediaPaths;

  /// No description provided for @adminAddPath.
  ///
  /// In en, this message translates to:
  /// **'Add Path'**
  String get adminAddPath;

  /// No description provided for @adminBrowseFilesystem.
  ///
  /// In en, this message translates to:
  /// **'Browse server filesystem:'**
  String get adminBrowseFilesystem;

  /// No description provided for @adminSaveOptions.
  ///
  /// In en, this message translates to:
  /// **'Save Options'**
  String get adminSaveOptions;

  /// No description provided for @adminPreferredMetadataLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred metadata language'**
  String get adminPreferredMetadataLanguage;

  /// No description provided for @adminMetadataLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. en, de, fr'**
  String get adminMetadataLanguageHint;

  /// No description provided for @adminMetadataCountryCode.
  ///
  /// In en, this message translates to:
  /// **'Metadata country code'**
  String get adminMetadataCountryCode;

  /// No description provided for @adminMetadataCountryHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. US, DE, FR'**
  String get adminMetadataCountryHint;

  /// No description provided for @adminLibraryTabPaths.
  ///
  /// In en, this message translates to:
  /// **'Paths'**
  String get adminLibraryTabPaths;

  /// No description provided for @adminLibraryTabOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get adminLibraryTabOptions;

  /// No description provided for @adminLibraryTabDownloaders.
  ///
  /// In en, this message translates to:
  /// **'Downloaders'**
  String get adminLibraryTabDownloaders;

  /// No description provided for @adminLibMetadataSavers.
  ///
  /// In en, this message translates to:
  /// **'Metadata savers'**
  String get adminLibMetadataSavers;

  /// No description provided for @adminLibSubtitleDownloaders.
  ///
  /// In en, this message translates to:
  /// **'Subtitle downloaders'**
  String get adminLibSubtitleDownloaders;

  /// No description provided for @adminLibLyricDownloaders.
  ///
  /// In en, this message translates to:
  /// **'Lyric downloaders'**
  String get adminLibLyricDownloaders;

  /// No description provided for @adminLibMetadataDownloadersFor.
  ///
  /// In en, this message translates to:
  /// **'Metadata downloaders: {type}'**
  String adminLibMetadataDownloadersFor(String type);

  /// No description provided for @adminLibImageFetchersFor.
  ///
  /// In en, this message translates to:
  /// **'Image fetchers: {type}'**
  String adminLibImageFetchersFor(String type);

  /// No description provided for @adminLibNoDownloaders.
  ///
  /// In en, this message translates to:
  /// **'This server exposes no downloaders for this library type.'**
  String get adminLibNoDownloaders;

  /// No description provided for @adminLibrarySectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get adminLibrarySectionGeneral;

  /// No description provided for @adminLibrarySectionMetadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get adminLibrarySectionMetadata;

  /// No description provided for @adminLibrarySectionEmbedded.
  ///
  /// In en, this message translates to:
  /// **'Embedded Info'**
  String get adminLibrarySectionEmbedded;

  /// No description provided for @adminLibrarySectionSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get adminLibrarySectionSubtitles;

  /// No description provided for @adminLibrarySectionImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get adminLibrarySectionImages;

  /// No description provided for @adminLibrarySectionSeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get adminLibrarySectionSeries;

  /// No description provided for @adminLibrarySectionMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get adminLibrarySectionMusic;

  /// No description provided for @adminLibrarySectionMovies.
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get adminLibrarySectionMovies;

  /// No description provided for @adminLibRealtimeMonitor.
  ///
  /// In en, this message translates to:
  /// **'Enable real-time monitoring'**
  String get adminLibRealtimeMonitor;

  /// No description provided for @adminLibRealtimeMonitorHint.
  ///
  /// In en, this message translates to:
  /// **'Detect file changes and process them automatically.'**
  String get adminLibRealtimeMonitorHint;

  /// No description provided for @adminLibArchiveMediaFiles.
  ///
  /// In en, this message translates to:
  /// **'Treat archives as media files'**
  String get adminLibArchiveMediaFiles;

  /// No description provided for @adminLibEnablePhotos.
  ///
  /// In en, this message translates to:
  /// **'Display photos'**
  String get adminLibEnablePhotos;

  /// No description provided for @adminLibSaveLocalMetadata.
  ///
  /// In en, this message translates to:
  /// **'Save artwork into media folders'**
  String get adminLibSaveLocalMetadata;

  /// No description provided for @adminLibRefreshInterval.
  ///
  /// In en, this message translates to:
  /// **'Automatic metadata refresh'**
  String get adminLibRefreshInterval;

  /// No description provided for @adminLibRefreshNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get adminLibRefreshNever;

  /// No description provided for @adminLibDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get adminLibDefault;

  /// No description provided for @adminLibDisplayTitle.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get adminLibDisplayTitle;

  /// No description provided for @adminLibDisplaySection.
  ///
  /// In en, this message translates to:
  /// **'Library display'**
  String get adminLibDisplaySection;

  /// No description provided for @adminLibFolderView.
  ///
  /// In en, this message translates to:
  /// **'Display a folder view to show plain media folders'**
  String get adminLibFolderView;

  /// No description provided for @adminLibSpecialsInSeasons.
  ///
  /// In en, this message translates to:
  /// **'Display specials within seasons they aired in'**
  String get adminLibSpecialsInSeasons;

  /// No description provided for @adminLibGroupMovies.
  ///
  /// In en, this message translates to:
  /// **'Group movies into collections'**
  String get adminLibGroupMovies;

  /// No description provided for @adminLibGroupShows.
  ///
  /// In en, this message translates to:
  /// **'Group shows into collections'**
  String get adminLibGroupShows;

  /// No description provided for @adminLibExternalSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Show external content in suggestions'**
  String get adminLibExternalSuggestions;

  /// No description provided for @adminLibDateAddedSection.
  ///
  /// In en, this message translates to:
  /// **'Date added behavior'**
  String get adminLibDateAddedSection;

  /// No description provided for @adminLibDateAddedLabel.
  ///
  /// In en, this message translates to:
  /// **'Use date added from'**
  String get adminLibDateAddedLabel;

  /// No description provided for @adminLibDateAddedImport.
  ///
  /// In en, this message translates to:
  /// **'Date scanned into the library'**
  String get adminLibDateAddedImport;

  /// No description provided for @adminLibDateAddedFile.
  ///
  /// In en, this message translates to:
  /// **'Date the file was created'**
  String get adminLibDateAddedFile;

  /// No description provided for @adminLibMetadataTitle.
  ///
  /// In en, this message translates to:
  /// **'Metadata and Images'**
  String get adminLibMetadataTitle;

  /// No description provided for @adminLibMetadataLangSection.
  ///
  /// In en, this message translates to:
  /// **'Preferred metadata language'**
  String get adminLibMetadataLangSection;

  /// No description provided for @adminLibChaptersSection.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get adminLibChaptersSection;

  /// No description provided for @adminLibDummyChapterDuration.
  ///
  /// In en, this message translates to:
  /// **'Dummy chapter duration (seconds)'**
  String get adminLibDummyChapterDuration;

  /// No description provided for @adminLibDummyChapterDurationHint.
  ///
  /// In en, this message translates to:
  /// **'Length of chapters generated for media that has none. Set to 0 to disable.'**
  String get adminLibDummyChapterDurationHint;

  /// No description provided for @adminLibChapterImageResolution.
  ///
  /// In en, this message translates to:
  /// **'Chapter image resolution'**
  String get adminLibChapterImageResolution;

  /// No description provided for @adminLibNfoTitle.
  ///
  /// In en, this message translates to:
  /// **'NFO Settings'**
  String get adminLibNfoTitle;

  /// No description provided for @adminLibNfoHelp.
  ///
  /// In en, this message translates to:
  /// **'NFO metadata is compatible with Kodi and similar clients. Settings apply to all libraries that save NFO metadata.'**
  String get adminLibNfoHelp;

  /// No description provided for @adminLibKodiUser.
  ///
  /// In en, this message translates to:
  /// **'User to store watch data for in NFO files'**
  String get adminLibKodiUser;

  /// No description provided for @adminLibSaveImagePaths.
  ///
  /// In en, this message translates to:
  /// **'Save image paths within NFO files'**
  String get adminLibSaveImagePaths;

  /// No description provided for @adminLibPathSubstitution.
  ///
  /// In en, this message translates to:
  /// **'Enable path substitution for NFO image paths'**
  String get adminLibPathSubstitution;

  /// No description provided for @adminLibExtraThumbs.
  ///
  /// In en, this message translates to:
  /// **'Copy extrafanart images into an extrathumbs folder'**
  String get adminLibExtraThumbs;

  /// No description provided for @adminLibNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get adminLibNone;

  /// No description provided for @adminLibRefreshDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String adminLibRefreshDays(int days);

  /// No description provided for @adminLibEmbeddedTitles.
  ///
  /// In en, this message translates to:
  /// **'Use embedded titles'**
  String get adminLibEmbeddedTitles;

  /// No description provided for @adminLibEmbeddedExtrasTitles.
  ///
  /// In en, this message translates to:
  /// **'Use embedded titles for extras'**
  String get adminLibEmbeddedExtrasTitles;

  /// No description provided for @adminLibEmbeddedEpisodeInfos.
  ///
  /// In en, this message translates to:
  /// **'Use embedded episode information'**
  String get adminLibEmbeddedEpisodeInfos;

  /// No description provided for @adminLibAllowEmbeddedSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Allow embedded subtitles'**
  String get adminLibAllowEmbeddedSubtitles;

  /// No description provided for @adminLibEmbeddedAllowAll.
  ///
  /// In en, this message translates to:
  /// **'Allow all'**
  String get adminLibEmbeddedAllowAll;

  /// No description provided for @adminLibEmbeddedAllowText.
  ///
  /// In en, this message translates to:
  /// **'Text only'**
  String get adminLibEmbeddedAllowText;

  /// No description provided for @adminLibEmbeddedAllowImage.
  ///
  /// In en, this message translates to:
  /// **'Image only'**
  String get adminLibEmbeddedAllowImage;

  /// No description provided for @adminLibEmbeddedAllowNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get adminLibEmbeddedAllowNone;

  /// No description provided for @adminLibSkipIfEmbeddedSubs.
  ///
  /// In en, this message translates to:
  /// **'Skip download if embedded subtitles are present'**
  String get adminLibSkipIfEmbeddedSubs;

  /// No description provided for @adminLibSkipIfAudioMatches.
  ///
  /// In en, this message translates to:
  /// **'Skip download if the audio track matches the download language'**
  String get adminLibSkipIfAudioMatches;

  /// No description provided for @adminLibRequirePerfectMatch.
  ///
  /// In en, this message translates to:
  /// **'Require a perfect subtitle match'**
  String get adminLibRequirePerfectMatch;

  /// No description provided for @adminLibSaveSubtitlesWithMedia.
  ///
  /// In en, this message translates to:
  /// **'Save subtitles into media folders'**
  String get adminLibSaveSubtitlesWithMedia;

  /// No description provided for @adminLibChapterImageExtraction.
  ///
  /// In en, this message translates to:
  /// **'Extract chapter images'**
  String get adminLibChapterImageExtraction;

  /// No description provided for @adminLibChapterImagesDuringScan.
  ///
  /// In en, this message translates to:
  /// **'Extract chapter images during the library scan'**
  String get adminLibChapterImagesDuringScan;

  /// No description provided for @adminLibTrickplayExtraction.
  ///
  /// In en, this message translates to:
  /// **'Enable trickplay image extraction'**
  String get adminLibTrickplayExtraction;

  /// No description provided for @adminLibTrickplayDuringScan.
  ///
  /// In en, this message translates to:
  /// **'Extract trickplay images during the library scan'**
  String get adminLibTrickplayDuringScan;

  /// No description provided for @adminLibSaveTrickplayWithMedia.
  ///
  /// In en, this message translates to:
  /// **'Save trickplay images into media folders'**
  String get adminLibSaveTrickplayWithMedia;

  /// No description provided for @adminLibAutomaticSeriesGrouping.
  ///
  /// In en, this message translates to:
  /// **'Automatically merge series that are spread across multiple folders'**
  String get adminLibAutomaticSeriesGrouping;

  /// No description provided for @adminLibSeasonZeroName.
  ///
  /// In en, this message translates to:
  /// **'Season zero display name'**
  String get adminLibSeasonZeroName;

  /// No description provided for @adminLibLufsScan.
  ///
  /// In en, this message translates to:
  /// **'Enable LUFS scan for audio normalization'**
  String get adminLibLufsScan;

  /// No description provided for @adminLibPreferNonstandardArtist.
  ///
  /// In en, this message translates to:
  /// **'Prefer non-standard artists tag'**
  String get adminLibPreferNonstandardArtist;

  /// No description provided for @adminLibAutoAddToCollection.
  ///
  /// In en, this message translates to:
  /// **'Automatically add movies to collections'**
  String get adminLibAutoAddToCollection;

  /// No description provided for @adminLibraryNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Library name is required'**
  String get adminLibraryNameRequired;

  /// No description provided for @adminLibraryCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create library: {error}'**
  String adminLibraryCreateFailed(String error);

  /// No description provided for @adminLibraryName.
  ///
  /// In en, this message translates to:
  /// **'Library Name'**
  String get adminLibraryName;

  /// No description provided for @adminSelectedPaths.
  ///
  /// In en, this message translates to:
  /// **'Selected Paths:'**
  String get adminSelectedPaths;

  /// No description provided for @adminNoPathsAdded.
  ///
  /// In en, this message translates to:
  /// **'No paths added (can be added later)'**
  String get adminNoPathsAdded;

  /// No description provided for @adminCreateLibrary.
  ///
  /// In en, this message translates to:
  /// **'Create Library'**
  String get adminCreateLibrary;

  /// No description provided for @paths.
  ///
  /// In en, this message translates to:
  /// **'Paths:'**
  String get paths;

  /// No description provided for @adminDisableUser.
  ///
  /// In en, this message translates to:
  /// **'Disable User'**
  String get adminDisableUser;

  /// No description provided for @adminEnableUser.
  ///
  /// In en, this message translates to:
  /// **'Enable User'**
  String get adminEnableUser;

  /// No description provided for @adminDisableUserConfirm.
  ///
  /// In en, this message translates to:
  /// **'Disable {name}? They will not be able to sign in.'**
  String adminDisableUserConfirm(String name);

  /// No description provided for @adminEnableUserConfirm.
  ///
  /// In en, this message translates to:
  /// **'Enable {name}? They will be able to sign in again.'**
  String adminEnableUserConfirm(String name);

  /// No description provided for @adminUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'User \"{name}\" disabled'**
  String adminUserDisabled(String name);

  /// No description provided for @adminUserEnabled.
  ///
  /// In en, this message translates to:
  /// **'User \"{name}\" enabled'**
  String adminUserEnabled(String name);

  /// No description provided for @adminUserPolicyUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update user policy: {error}'**
  String adminUserPolicyUpdateFailed(String error);

  /// No description provided for @adminUsersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load users'**
  String get adminUsersLoadFailed;

  /// No description provided for @adminSearchUsers.
  ///
  /// In en, this message translates to:
  /// **'Search users'**
  String get adminSearchUsers;

  /// No description provided for @adminEditUser.
  ///
  /// In en, this message translates to:
  /// **'Edit User'**
  String get adminEditUser;

  /// No description provided for @adminAddUser.
  ///
  /// In en, this message translates to:
  /// **'Add User'**
  String get adminAddUser;

  /// No description provided for @adminUserCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create user: {error}'**
  String adminUserCreateFailed(String error);

  /// No description provided for @adminCreateUser.
  ///
  /// In en, this message translates to:
  /// **'Create User'**
  String get adminCreateUser;

  /// No description provided for @adminPasswordOptional.
  ///
  /// In en, this message translates to:
  /// **'Password (optional)'**
  String get adminPasswordOptional;

  /// No description provided for @adminUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Username cannot be empty'**
  String get adminUsernameRequired;

  /// No description provided for @adminNoProfileChanges.
  ///
  /// In en, this message translates to:
  /// **'No profile changes to save'**
  String get adminNoProfileChanges;

  /// No description provided for @adminProfileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get adminProfileSaved;

  /// No description provided for @adminSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save: {error}'**
  String adminSaveFailed(String error);

  /// No description provided for @adminPermissionsSaved.
  ///
  /// In en, this message translates to:
  /// **'Permissions saved'**
  String get adminPermissionsSaved;

  /// No description provided for @adminPasswordsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get adminPasswordsMismatch;

  /// No description provided for @adminFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed: {error}'**
  String adminFailed(String error);

  /// No description provided for @adminUserLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load user'**
  String get adminUserLoadFailed;

  /// No description provided for @adminBackToUsers.
  ///
  /// In en, this message translates to:
  /// **'Back to Users'**
  String get adminBackToUsers;

  /// No description provided for @adminSaveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save Profile'**
  String get adminSaveProfile;

  /// No description provided for @adminDeleteUser.
  ///
  /// In en, this message translates to:
  /// **'Delete User'**
  String get adminDeleteUser;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @adminFullAccessWarning.
  ///
  /// In en, this message translates to:
  /// **'Administrators have complete access to the server. Grant with caution.'**
  String get adminFullAccessWarning;

  /// No description provided for @administrator.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get administrator;

  /// No description provided for @adminHiddenUser.
  ///
  /// In en, this message translates to:
  /// **'Hidden user'**
  String get adminHiddenUser;

  /// Option: disabled
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// No description provided for @adminAllowMediaPlayback.
  ///
  /// In en, this message translates to:
  /// **'Allow media playback'**
  String get adminAllowMediaPlayback;

  /// No description provided for @adminAllowAudioTranscoding.
  ///
  /// In en, this message translates to:
  /// **'Allow audio transcoding'**
  String get adminAllowAudioTranscoding;

  /// No description provided for @adminAllowVideoTranscoding.
  ///
  /// In en, this message translates to:
  /// **'Allow video transcoding'**
  String get adminAllowVideoTranscoding;

  /// No description provided for @adminAllowRemuxing.
  ///
  /// In en, this message translates to:
  /// **'Allow remuxing'**
  String get adminAllowRemuxing;

  /// No description provided for @adminForceRemoteTranscoding.
  ///
  /// In en, this message translates to:
  /// **'Force remote source transcoding'**
  String get adminForceRemoteTranscoding;

  /// No description provided for @adminAllowContentDeletion.
  ///
  /// In en, this message translates to:
  /// **'Allow content deletion'**
  String get adminAllowContentDeletion;

  /// No description provided for @adminAllowContentDownloading.
  ///
  /// In en, this message translates to:
  /// **'Allow content downloading'**
  String get adminAllowContentDownloading;

  /// No description provided for @adminAllowPublicSharing.
  ///
  /// In en, this message translates to:
  /// **'Allow public sharing'**
  String get adminAllowPublicSharing;

  /// No description provided for @adminAllowRemoteControl.
  ///
  /// In en, this message translates to:
  /// **'Allow remote control of other users'**
  String get adminAllowRemoteControl;

  /// No description provided for @adminAllowSharedDeviceControl.
  ///
  /// In en, this message translates to:
  /// **'Allow shared device control'**
  String get adminAllowSharedDeviceControl;

  /// No description provided for @adminAllowRemoteAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow remote access'**
  String get adminAllowRemoteAccess;

  /// No description provided for @adminRemoteBitrateLimit.
  ///
  /// In en, this message translates to:
  /// **'Remote client bitrate limit (bps)'**
  String get adminRemoteBitrateLimit;

  /// No description provided for @adminLeaveEmptyNoLimit.
  ///
  /// In en, this message translates to:
  /// **'Leave empty for no limit'**
  String get adminLeaveEmptyNoLimit;

  /// No description provided for @adminMaxActiveSessions.
  ///
  /// In en, this message translates to:
  /// **'Max active sessions'**
  String get adminMaxActiveSessions;

  /// No description provided for @adminAllowLiveTvAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow Live TV access'**
  String get adminAllowLiveTvAccess;

  /// No description provided for @adminAllowLiveTvManagement.
  ///
  /// In en, this message translates to:
  /// **'Allow Live TV management'**
  String get adminAllowLiveTvManagement;

  /// No description provided for @adminAllowCollectionManagement.
  ///
  /// In en, this message translates to:
  /// **'Allow collection management'**
  String get adminAllowCollectionManagement;

  /// No description provided for @adminAllowSubtitleManagement.
  ///
  /// In en, this message translates to:
  /// **'Allow subtitle management'**
  String get adminAllowSubtitleManagement;

  /// No description provided for @adminAllowLyricManagement.
  ///
  /// In en, this message translates to:
  /// **'Allow lyric management'**
  String get adminAllowLyricManagement;

  /// No description provided for @adminSavePermissions.
  ///
  /// In en, this message translates to:
  /// **'Save Permissions'**
  String get adminSavePermissions;

  /// No description provided for @adminEnableAllLibraryAccess.
  ///
  /// In en, this message translates to:
  /// **'Enable access to all libraries'**
  String get adminEnableAllLibraryAccess;

  /// No description provided for @adminSaveAccess.
  ///
  /// In en, this message translates to:
  /// **'Save Access'**
  String get adminSaveAccess;

  /// No description provided for @adminChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get adminChangePassword;

  /// No description provided for @adminNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get adminNewPassword;

  /// No description provided for @adminConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get adminConfirmPassword;

  /// No description provided for @adminSetPassword.
  ///
  /// In en, this message translates to:
  /// **'Set Password'**
  String get adminSetPassword;

  /// No description provided for @adminResetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get adminResetPassword;

  /// No description provided for @adminPasswordReset.
  ///
  /// In en, this message translates to:
  /// **'Password reset'**
  String get adminPasswordReset;

  /// No description provided for @adminPasswordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get adminPasswordUpdated;

  /// No description provided for @adminUserSettings.
  ///
  /// In en, this message translates to:
  /// **'User Settings'**
  String get adminUserSettings;

  /// No description provided for @adminLibraryAccess.
  ///
  /// In en, this message translates to:
  /// **'Library Access'**
  String get adminLibraryAccess;

  /// No description provided for @adminDeviceAndChannelAccess.
  ///
  /// In en, this message translates to:
  /// **'Device & Channel Access'**
  String get adminDeviceAndChannelAccess;

  /// No description provided for @adminEnableAllDevices.
  ///
  /// In en, this message translates to:
  /// **'Enable access to all devices'**
  String get adminEnableAllDevices;

  /// No description provided for @adminEnableAllChannels.
  ///
  /// In en, this message translates to:
  /// **'Enable access to all channels'**
  String get adminEnableAllChannels;

  /// No description provided for @adminParentalControl.
  ///
  /// In en, this message translates to:
  /// **'Parental Control'**
  String get adminParentalControl;

  /// No description provided for @adminMaxParentalRating.
  ///
  /// In en, this message translates to:
  /// **'Maximum allowed parental rating'**
  String get adminMaxParentalRating;

  /// No description provided for @adminMaxParentalRatingHint.
  ///
  /// In en, this message translates to:
  /// **'Content with a higher rating will be hidden from this user.'**
  String get adminMaxParentalRatingHint;

  /// No description provided for @adminParentalRatingNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get adminParentalRatingNone;

  /// No description provided for @adminBlockUnratedItems.
  ///
  /// In en, this message translates to:
  /// **'Block items with no or unrecognized rating information'**
  String get adminBlockUnratedItems;

  /// No description provided for @adminUnratedBook.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get adminUnratedBook;

  /// No description provided for @adminUnratedChannelContent.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get adminUnratedChannelContent;

  /// No description provided for @adminUnratedLiveTvChannel.
  ///
  /// In en, this message translates to:
  /// **'Live TV'**
  String get adminUnratedLiveTvChannel;

  /// No description provided for @adminUnratedMovie.
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get adminUnratedMovie;

  /// No description provided for @adminUnratedMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get adminUnratedMusic;

  /// No description provided for @adminUnratedTrailer.
  ///
  /// In en, this message translates to:
  /// **'Trailers'**
  String get adminUnratedTrailer;

  /// No description provided for @adminUnratedSeries.
  ///
  /// In en, this message translates to:
  /// **'Shows'**
  String get adminUnratedSeries;

  /// No description provided for @adminAccessSchedules.
  ///
  /// In en, this message translates to:
  /// **'Access Schedules'**
  String get adminAccessSchedules;

  /// No description provided for @adminAccessSchedulesHint.
  ///
  /// In en, this message translates to:
  /// **'Allow access only during the scheduled times below. Access is allowed all day when no schedule is set.'**
  String get adminAccessSchedulesHint;

  /// No description provided for @adminAddSchedule.
  ///
  /// In en, this message translates to:
  /// **'Add Schedule'**
  String get adminAddSchedule;

  /// No description provided for @adminScheduleDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get adminScheduleDay;

  /// No description provided for @adminScheduleStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get adminScheduleStart;

  /// No description provided for @adminScheduleEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get adminScheduleEnd;

  /// No description provided for @adminDayEveryday.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get adminDayEveryday;

  /// No description provided for @adminDayWeekday.
  ///
  /// In en, this message translates to:
  /// **'Weekday'**
  String get adminDayWeekday;

  /// No description provided for @adminDayWeekend.
  ///
  /// In en, this message translates to:
  /// **'Weekend'**
  String get adminDayWeekend;

  /// No description provided for @adminDaySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get adminDaySunday;

  /// No description provided for @adminDayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get adminDayMonday;

  /// No description provided for @adminDayTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get adminDayTuesday;

  /// No description provided for @adminDayWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get adminDayWednesday;

  /// No description provided for @adminDayThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get adminDayThursday;

  /// No description provided for @adminDayFriday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get adminDayFriday;

  /// No description provided for @adminDaySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get adminDaySaturday;

  /// No description provided for @adminAllowedTags.
  ///
  /// In en, this message translates to:
  /// **'Allowed tags'**
  String get adminAllowedTags;

  /// No description provided for @adminAllowedTagsHint.
  ///
  /// In en, this message translates to:
  /// **'Only content with these tags is shown. Leave empty to allow all.'**
  String get adminAllowedTagsHint;

  /// No description provided for @adminBlockedTags.
  ///
  /// In en, this message translates to:
  /// **'Blocked tags'**
  String get adminBlockedTags;

  /// No description provided for @adminBlockedTagsHint.
  ///
  /// In en, this message translates to:
  /// **'Content with these tags is hidden from this user.'**
  String get adminBlockedTagsHint;

  /// No description provided for @adminAddTag.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get adminAddTag;

  /// No description provided for @adminEnabledDevices.
  ///
  /// In en, this message translates to:
  /// **'Enabled devices'**
  String get adminEnabledDevices;

  /// No description provided for @adminEnabledChannels.
  ///
  /// In en, this message translates to:
  /// **'Enabled channels'**
  String get adminEnabledChannels;

  /// No description provided for @adminAuthProvider.
  ///
  /// In en, this message translates to:
  /// **'Authentication provider'**
  String get adminAuthProvider;

  /// No description provided for @adminPasswordResetProvider.
  ///
  /// In en, this message translates to:
  /// **'Password reset provider'**
  String get adminPasswordResetProvider;

  /// No description provided for @adminLoginAttemptsBeforeLockout.
  ///
  /// In en, this message translates to:
  /// **'Maximum failed login attempts before lockout'**
  String get adminLoginAttemptsBeforeLockout;

  /// No description provided for @adminLoginAttemptsHint.
  ///
  /// In en, this message translates to:
  /// **'Set to 0 for the default, or -1 to disable lockout.'**
  String get adminLoginAttemptsHint;

  /// No description provided for @adminSyncPlayAccess.
  ///
  /// In en, this message translates to:
  /// **'Watch Together access'**
  String get adminSyncPlayAccess;

  /// No description provided for @adminSyncPlayCreateAndJoin.
  ///
  /// In en, this message translates to:
  /// **'Allow creating and joining groups'**
  String get adminSyncPlayCreateAndJoin;

  /// No description provided for @adminSyncPlayJoin.
  ///
  /// In en, this message translates to:
  /// **'Allow joining groups'**
  String get adminSyncPlayJoin;

  /// No description provided for @adminSyncPlayNone.
  ///
  /// In en, this message translates to:
  /// **'No access'**
  String get adminSyncPlayNone;

  /// No description provided for @adminContentDeletionFolders.
  ///
  /// In en, this message translates to:
  /// **'Allow content deletion from'**
  String get adminContentDeletionFolders;

  /// No description provided for @adminResetPasswordWarning.
  ///
  /// In en, this message translates to:
  /// **'This will remove the password. The user will be able to log in without a password.'**
  String get adminResetPasswordWarning;

  /// No description provided for @adminServerReturnedHttp.
  ///
  /// In en, this message translates to:
  /// **'Server returned HTTP {status}'**
  String adminServerReturnedHttp(int status);

  /// No description provided for @adminDeleteUserConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {name}?'**
  String adminDeleteUserConfirm(String name);

  /// No description provided for @adminUserDeleted.
  ///
  /// In en, this message translates to:
  /// **'User \"{name}\" deleted'**
  String adminUserDeleted(String name);

  /// No description provided for @adminUserDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete user: {error}'**
  String adminUserDeleteFailed(String error);

  /// No description provided for @adminCreateApiKey.
  ///
  /// In en, this message translates to:
  /// **'Create API Key'**
  String get adminCreateApiKey;

  /// No description provided for @adminAppName.
  ///
  /// In en, this message translates to:
  /// **'App name'**
  String get adminAppName;

  /// No description provided for @adminApiKeyCreated.
  ///
  /// In en, this message translates to:
  /// **'API Key Created'**
  String get adminApiKeyCreated;

  /// No description provided for @adminApiKeyCreatedNoToken.
  ///
  /// In en, this message translates to:
  /// **'Key created successfully. The server did not return the token. Check server API keys.'**
  String get adminApiKeyCreatedNoToken;

  /// No description provided for @adminKeyCopied.
  ///
  /// In en, this message translates to:
  /// **'Key copied to clipboard'**
  String get adminKeyCopied;

  /// No description provided for @adminApiKeyCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create key: {error}'**
  String adminApiKeyCreateFailed(String error);

  /// No description provided for @adminKeyTokenMissing.
  ///
  /// In en, this message translates to:
  /// **'Key token missing from server response'**
  String get adminKeyTokenMissing;

  /// No description provided for @adminRevokeApiKey.
  ///
  /// In en, this message translates to:
  /// **'Revoke API Key'**
  String get adminRevokeApiKey;

  /// No description provided for @adminRevokeKeyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Revoke key for {name}?'**
  String adminRevokeKeyConfirm(String name);

  /// No description provided for @adminApiKeyRevoked.
  ///
  /// In en, this message translates to:
  /// **'API key revoked'**
  String get adminApiKeyRevoked;

  /// No description provided for @adminApiKeyRevokeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to revoke key: {error}'**
  String adminApiKeyRevokeFailed(String error);

  /// No description provided for @adminApiKeysLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load API keys'**
  String get adminApiKeysLoadFailed;

  /// No description provided for @adminApiKeysTitle.
  ///
  /// In en, this message translates to:
  /// **'API Keys'**
  String get adminApiKeysTitle;

  /// No description provided for @adminCreateKey.
  ///
  /// In en, this message translates to:
  /// **'Create Key'**
  String get adminCreateKey;

  /// No description provided for @adminNoApiKeys.
  ///
  /// In en, this message translates to:
  /// **'No API keys found'**
  String get adminNoApiKeys;

  /// No description provided for @adminUnknownApp.
  ///
  /// In en, this message translates to:
  /// **'Unknown App'**
  String get adminUnknownApp;

  /// No description provided for @adminApiKeyTokenCreated.
  ///
  /// In en, this message translates to:
  /// **'Token: {token}\\nCreated: {created}'**
  String adminApiKeyTokenCreated(String token, String created);

  /// No description provided for @adminBackupOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Backup'**
  String get adminBackupOptionsTitle;

  /// No description provided for @adminBackupInclude.
  ///
  /// In en, this message translates to:
  /// **'Choose what to include in the backup.'**
  String get adminBackupInclude;

  /// No description provided for @adminBackupDatabase.
  ///
  /// In en, this message translates to:
  /// **'Database'**
  String get adminBackupDatabase;

  /// No description provided for @adminBackupDatabaseAlways.
  ///
  /// In en, this message translates to:
  /// **'Always included'**
  String get adminBackupDatabaseAlways;

  /// No description provided for @adminBackupMetadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get adminBackupMetadata;

  /// No description provided for @adminBackupSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get adminBackupSubtitles;

  /// No description provided for @adminBackupTrickplay.
  ///
  /// In en, this message translates to:
  /// **'Trickplay images'**
  String get adminBackupTrickplay;

  /// No description provided for @adminCreatingBackup.
  ///
  /// In en, this message translates to:
  /// **'Creating backup...'**
  String get adminCreatingBackup;

  /// No description provided for @adminBackupCreated.
  ///
  /// In en, this message translates to:
  /// **'Backup created successfully'**
  String get adminBackupCreated;

  /// No description provided for @adminBackupCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create backup: {error}'**
  String adminBackupCreateFailed(String error);

  /// No description provided for @adminBackupPathMissing.
  ///
  /// In en, this message translates to:
  /// **'Backup path missing in server response'**
  String get adminBackupPathMissing;

  /// No description provided for @adminBackupManifest.
  ///
  /// In en, this message translates to:
  /// **'Manifest: {name}'**
  String adminBackupManifest(String name);

  /// No description provided for @adminManifestLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load manifest: {error}'**
  String adminManifestLoadFailed(String error);

  /// No description provided for @adminConfirmRestore.
  ///
  /// In en, this message translates to:
  /// **'Confirm Restore'**
  String get adminConfirmRestore;

  /// No description provided for @adminRestoringBackup.
  ///
  /// In en, this message translates to:
  /// **'Restoring backup...'**
  String get adminRestoringBackup;

  /// No description provided for @adminRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to restore backup: {error}'**
  String adminRestoreFailed(String error);

  /// No description provided for @adminBackupsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load backups'**
  String get adminBackupsLoadFailed;

  /// No description provided for @adminCreateBackup.
  ///
  /// In en, this message translates to:
  /// **'Create Backup'**
  String get adminCreateBackup;

  /// No description provided for @adminNoBackups.
  ///
  /// In en, this message translates to:
  /// **'No backups found'**
  String get adminNoBackups;

  /// No description provided for @adminViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get adminViewDetails;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @adminLogsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load server logs'**
  String get adminLogsLoadFailed;

  /// No description provided for @adminNoLogFiles.
  ///
  /// In en, this message translates to:
  /// **'No log files found'**
  String get adminNoLogFiles;

  /// No description provided for @adminLogCopied.
  ///
  /// In en, this message translates to:
  /// **'Log copied to clipboard'**
  String get adminLogCopied;

  /// No description provided for @adminSaveLogFile.
  ///
  /// In en, this message translates to:
  /// **'Save log file'**
  String get adminSaveLogFile;

  /// No description provided for @adminSavedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to {path}'**
  String adminSavedTo(String path);

  /// No description provided for @adminFileSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save file: {error}'**
  String adminFileSaveFailed(String error);

  /// No description provided for @adminLogFileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load {fileName}'**
  String adminLogFileLoadFailed(String fileName);

  /// No description provided for @adminSearchInLog.
  ///
  /// In en, this message translates to:
  /// **'Search in log'**
  String get adminSearchInLog;

  /// No description provided for @adminNoMatchingLines.
  ///
  /// In en, this message translates to:
  /// **'No matching lines'**
  String get adminNoMatchingLines;

  /// No description provided for @adminTasksLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load tasks: {error}'**
  String adminTasksLoadFailed(String error);

  /// No description provided for @adminNoScheduledTasks.
  ///
  /// In en, this message translates to:
  /// **'No scheduled tasks found'**
  String get adminNoScheduledTasks;

  /// No description provided for @adminNoTasksMatchFilter.
  ///
  /// In en, this message translates to:
  /// **'No tasks match the current filter'**
  String get adminNoTasksMatchFilter;

  /// No description provided for @adminTaskStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to start task: {error}'**
  String adminTaskStartFailed(String error);

  /// No description provided for @adminTaskStopFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to stop task: {error}'**
  String adminTaskStopFailed(String error);

  /// No description provided for @adminTaskLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load task: {error}'**
  String adminTaskLoadFailed(String error);

  /// No description provided for @adminRunNow.
  ///
  /// In en, this message translates to:
  /// **'Run Now'**
  String get adminRunNow;

  /// No description provided for @adminTriggerRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove trigger: {error}'**
  String adminTriggerRemoveFailed(String error);

  /// No description provided for @adminTriggerAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add trigger: {error}'**
  String adminTriggerAddFailed(String error);

  /// No description provided for @adminLastExecution.
  ///
  /// In en, this message translates to:
  /// **'Last Execution'**
  String get adminLastExecution;

  /// No description provided for @adminTriggers.
  ///
  /// In en, this message translates to:
  /// **'Triggers'**
  String get adminTriggers;

  /// No description provided for @adminAddTrigger.
  ///
  /// In en, this message translates to:
  /// **'Add Trigger'**
  String get adminAddTrigger;

  /// No description provided for @adminNoTriggers.
  ///
  /// In en, this message translates to:
  /// **'No triggers configured'**
  String get adminNoTriggers;

  /// No description provided for @adminTriggerType.
  ///
  /// In en, this message translates to:
  /// **'Trigger Type'**
  String get adminTriggerType;

  /// No description provided for @adminTimeLimit.
  ///
  /// In en, this message translates to:
  /// **'Time limit (optional)'**
  String get adminTimeLimit;

  /// No description provided for @adminNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get adminNoLimit;

  /// No description provided for @adminHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} hour(s)'**
  String adminHours(String hours);

  /// No description provided for @adminDayOfWeek.
  ///
  /// In en, this message translates to:
  /// **'Day of week'**
  String get adminDayOfWeek;

  /// No description provided for @adminSearchPlugins.
  ///
  /// In en, this message translates to:
  /// **'Search plugins...'**
  String get adminSearchPlugins;

  /// No description provided for @adminPluginToggleFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to toggle plugin: {error}'**
  String adminPluginToggleFailed(String error);

  /// No description provided for @adminUninstallPlugin.
  ///
  /// In en, this message translates to:
  /// **'Uninstall Plugin'**
  String get adminUninstallPlugin;

  /// No description provided for @adminUninstallPluginConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to uninstall \"{name}\"?'**
  String adminUninstallPluginConfirm(String name);

  /// No description provided for @adminPluginUninstallFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to uninstall plugin: {error}'**
  String adminPluginUninstallFailed(String error);

  /// No description provided for @adminPackageInstallFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to install package: {error}'**
  String adminPackageInstallFailed(String error);

  /// No description provided for @adminPluginUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to install update: {error}'**
  String adminPluginUpdateFailed(String error);

  /// No description provided for @adminPluginsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load plugins: {error}'**
  String adminPluginsLoadFailed(String error);

  /// No description provided for @adminNoPluginsMatchSearch.
  ///
  /// In en, this message translates to:
  /// **'No plugins match your search'**
  String get adminNoPluginsMatchSearch;

  /// No description provided for @adminNoPluginsInstalled.
  ///
  /// In en, this message translates to:
  /// **'No plugins installed'**
  String get adminNoPluginsInstalled;

  /// No description provided for @adminInstallUpdate.
  ///
  /// In en, this message translates to:
  /// **'Install update (v{version})'**
  String adminInstallUpdate(String version);

  /// No description provided for @adminCatalogLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load catalog: {error}'**
  String adminCatalogLoadFailed(String error);

  /// No description provided for @adminNoPackagesMatchSearch.
  ///
  /// In en, this message translates to:
  /// **'No packages match your search'**
  String get adminNoPackagesMatchSearch;

  /// No description provided for @adminNoPackagesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No packages available'**
  String get adminNoPackagesAvailable;

  /// No description provided for @adminExperimentalIntegration.
  ///
  /// In en, this message translates to:
  /// **'Experimental Integration'**
  String get adminExperimentalIntegration;

  /// No description provided for @adminExperimentalWarning.
  ///
  /// In en, this message translates to:
  /// **'Plugin settings integration is still experimental. Some settings pages may not render correctly.'**
  String get adminExperimentalWarning;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @adminPluginRemoveAfterRestart.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed after server restart'**
  String adminPluginRemoveAfterRestart(String name);

  /// No description provided for @adminUninstallFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to uninstall: {error}'**
  String adminUninstallFailed(String error);

  /// No description provided for @adminPluginUpdating.
  ///
  /// In en, this message translates to:
  /// **'Updating \"{name}\" to v{version}...'**
  String adminPluginUpdating(String name, String version);

  /// No description provided for @adminMissingAuthToken.
  ///
  /// In en, this message translates to:
  /// **'Unable to open settings: missing auth token.'**
  String get adminMissingAuthToken;

  /// No description provided for @adminPluginLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load plugin: {error}'**
  String adminPluginLoadFailed(String error);

  /// No description provided for @adminPluginNotFound.
  ///
  /// In en, this message translates to:
  /// **'Plugin not found'**
  String get adminPluginNotFound;

  /// No description provided for @adminPluginVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String adminPluginVersion(String version);

  /// No description provided for @adminEnablePlugin.
  ///
  /// In en, this message translates to:
  /// **'Enable Plugin'**
  String get adminEnablePlugin;

  /// No description provided for @adminPluginSettingsPage.
  ///
  /// In en, this message translates to:
  /// **'Plugin settings page'**
  String get adminPluginSettingsPage;

  /// No description provided for @adminRevisionHistory.
  ///
  /// In en, this message translates to:
  /// **'Revision History'**
  String get adminRevisionHistory;

  /// No description provided for @adminNoChangelog.
  ///
  /// In en, this message translates to:
  /// **'No changelog available.'**
  String get adminNoChangelog;

  /// No description provided for @adminRemoveRepository.
  ///
  /// In en, this message translates to:
  /// **'Remove Repository'**
  String get adminRemoveRepository;

  /// No description provided for @adminRemoveRepositoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove \"{name}\"?'**
  String adminRemoveRepositoryConfirm(String name);

  /// No description provided for @adminRepositoriesSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save repositories: {error}'**
  String adminRepositoriesSaveFailed(String error);

  /// No description provided for @adminRepositoriesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load repositories: {error}'**
  String adminRepositoriesLoadFailed(String error);

  /// No description provided for @adminRepositoryNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Jellyfin Stable'**
  String get adminRepositoryNameHint;

  /// No description provided for @adminRepositoryUrl.
  ///
  /// In en, this message translates to:
  /// **'Repository URL'**
  String get adminRepositoryUrl;

  /// No description provided for @adminAddEntry.
  ///
  /// In en, this message translates to:
  /// **'Add entry'**
  String get adminAddEntry;

  /// No description provided for @adminInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Invalid URL'**
  String get adminInvalidUrl;

  /// No description provided for @adminPluginSettingsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load plugin settings: {error}'**
  String adminPluginSettingsLoadFailed(String error);

  /// No description provided for @adminCouldNotOpenUrl.
  ///
  /// In en, this message translates to:
  /// **'Could not open {uri}'**
  String adminCouldNotOpenUrl(String uri);

  /// No description provided for @adminOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in Browser'**
  String get adminOpenInBrowser;

  /// No description provided for @adminOpenExternally.
  ///
  /// In en, this message translates to:
  /// **'Open externally'**
  String get adminOpenExternally;

  /// No description provided for @adminGeneralSettings.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get adminGeneralSettings;

  /// No description provided for @adminServerName.
  ///
  /// In en, this message translates to:
  /// **'Server name'**
  String get adminServerName;

  /// No description provided for @adminPreferredMetadataCountry.
  ///
  /// In en, this message translates to:
  /// **'Preferred metadata country'**
  String get adminPreferredMetadataCountry;

  /// No description provided for @adminCachePath.
  ///
  /// In en, this message translates to:
  /// **'Cache path'**
  String get adminCachePath;

  /// No description provided for @adminMetadataPath.
  ///
  /// In en, this message translates to:
  /// **'Metadata path'**
  String get adminMetadataPath;

  /// No description provided for @adminLibraryScanConcurrency.
  ///
  /// In en, this message translates to:
  /// **'Library scan concurrency'**
  String get adminLibraryScanConcurrency;

  /// No description provided for @adminParallelImageEncodingLimit.
  ///
  /// In en, this message translates to:
  /// **'Parallel image encoding limit'**
  String get adminParallelImageEncodingLimit;

  /// No description provided for @adminSlowResponseThreshold.
  ///
  /// In en, this message translates to:
  /// **'Slow response threshold (ms)'**
  String get adminSlowResponseThreshold;

  /// No description provided for @adminBrandingSaved.
  ///
  /// In en, this message translates to:
  /// **'Branding settings saved'**
  String get adminBrandingSaved;

  /// No description provided for @adminBrandingLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load branding settings'**
  String get adminBrandingLoadFailed;

  /// No description provided for @adminLoginDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Login disclaimer'**
  String get adminLoginDisclaimer;

  /// No description provided for @adminLoginDisclaimerHint.
  ///
  /// In en, this message translates to:
  /// **'HTML displayed below the login form'**
  String get adminLoginDisclaimerHint;

  /// No description provided for @adminCustomCss.
  ///
  /// In en, this message translates to:
  /// **'Custom CSS'**
  String get adminCustomCss;

  /// No description provided for @adminCustomCssHint.
  ///
  /// In en, this message translates to:
  /// **'Custom CSS applied to the web interface'**
  String get adminCustomCssHint;

  /// No description provided for @adminEnableSplashScreen.
  ///
  /// In en, this message translates to:
  /// **'Enable splash screen'**
  String get adminEnableSplashScreen;

  /// No description provided for @adminStreamingSaved.
  ///
  /// In en, this message translates to:
  /// **'Streaming settings saved'**
  String get adminStreamingSaved;

  /// No description provided for @adminStreamingLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load streaming settings'**
  String get adminStreamingLoadFailed;

  /// No description provided for @adminStreamingDescription.
  ///
  /// In en, this message translates to:
  /// **'Set global streaming bitrate limits for remote connections.'**
  String get adminStreamingDescription;

  /// No description provided for @adminRemoteBitrateLimitMbps.
  ///
  /// In en, this message translates to:
  /// **'Remote client bitrate limit (Mbps)'**
  String get adminRemoteBitrateLimitMbps;

  /// No description provided for @adminLeaveEmptyForUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Leave empty or 0 for unlimited'**
  String get adminLeaveEmptyForUnlimited;

  /// No description provided for @adminPlaybackSaved.
  ///
  /// In en, this message translates to:
  /// **'Playback settings saved'**
  String get adminPlaybackSaved;

  /// No description provided for @adminPlaybackLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load playback settings'**
  String get adminPlaybackLoadFailed;

  /// No description provided for @adminPlaybackTranscoding.
  ///
  /// In en, this message translates to:
  /// **'Playback / Transcoding'**
  String get adminPlaybackTranscoding;

  /// No description provided for @adminHardwareAcceleration.
  ///
  /// In en, this message translates to:
  /// **'Hardware acceleration'**
  String get adminHardwareAcceleration;

  /// No description provided for @adminVaapiDevice.
  ///
  /// In en, this message translates to:
  /// **'VA-API device'**
  String get adminVaapiDevice;

  /// No description provided for @adminEnableHardwareEncoding.
  ///
  /// In en, this message translates to:
  /// **'Enable hardware encoding'**
  String get adminEnableHardwareEncoding;

  /// No description provided for @adminEnableHardwareDecoding.
  ///
  /// In en, this message translates to:
  /// **'Enable hardware decoding for:'**
  String get adminEnableHardwareDecoding;

  /// No description provided for @adminEncodingThreads.
  ///
  /// In en, this message translates to:
  /// **'Encoding threads'**
  String get adminEncodingThreads;

  /// No description provided for @adminAutomatic.
  ///
  /// In en, this message translates to:
  /// **'0 = automatic'**
  String get adminAutomatic;

  /// No description provided for @adminTranscodingTempPath.
  ///
  /// In en, this message translates to:
  /// **'Transcoding temp path'**
  String get adminTranscodingTempPath;

  /// No description provided for @adminEnableFallbackFont.
  ///
  /// In en, this message translates to:
  /// **'Enable fallback font'**
  String get adminEnableFallbackFont;

  /// No description provided for @adminFallbackFontPath.
  ///
  /// In en, this message translates to:
  /// **'Fallback font path'**
  String get adminFallbackFontPath;

  /// No description provided for @adminAllowSegmentDeletion.
  ///
  /// In en, this message translates to:
  /// **'Allow segment deletion'**
  String get adminAllowSegmentDeletion;

  /// No description provided for @adminSegmentKeepSeconds.
  ///
  /// In en, this message translates to:
  /// **'Segment keep (seconds)'**
  String get adminSegmentKeepSeconds;

  /// No description provided for @adminThrottleBuffering.
  ///
  /// In en, this message translates to:
  /// **'Throttle buffering'**
  String get adminThrottleBuffering;

  /// No description provided for @adminTrickplaySaved.
  ///
  /// In en, this message translates to:
  /// **'Trickplay settings saved'**
  String get adminTrickplaySaved;

  /// No description provided for @adminTrickplayLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load trickplay settings'**
  String get adminTrickplayLoadFailed;

  /// No description provided for @adminEnableHardwareAcceleration.
  ///
  /// In en, this message translates to:
  /// **'Enable hardware acceleration'**
  String get adminEnableHardwareAcceleration;

  /// No description provided for @adminEnableKeyFrameExtraction.
  ///
  /// In en, this message translates to:
  /// **'Enable key frame only extraction'**
  String get adminEnableKeyFrameExtraction;

  /// No description provided for @adminKeyFrameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Faster but lower accuracy'**
  String get adminKeyFrameSubtitle;

  /// No description provided for @adminScanBehavior.
  ///
  /// In en, this message translates to:
  /// **'Scan behavior'**
  String get adminScanBehavior;

  /// No description provided for @adminProcessPriority.
  ///
  /// In en, this message translates to:
  /// **'Process priority'**
  String get adminProcessPriority;

  /// No description provided for @adminImageSettings.
  ///
  /// In en, this message translates to:
  /// **'Image Settings'**
  String get adminImageSettings;

  /// No description provided for @adminIntervalMs.
  ///
  /// In en, this message translates to:
  /// **'Interval (ms)'**
  String get adminIntervalMs;

  /// No description provided for @adminCaptureFrameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How often to capture frames'**
  String get adminCaptureFrameSubtitle;

  /// No description provided for @adminWidthResolutions.
  ///
  /// In en, this message translates to:
  /// **'Width resolutions'**
  String get adminWidthResolutions;

  /// No description provided for @adminTileWidth.
  ///
  /// In en, this message translates to:
  /// **'Tile width'**
  String get adminTileWidth;

  /// No description provided for @adminTileHeight.
  ///
  /// In en, this message translates to:
  /// **'Tile height'**
  String get adminTileHeight;

  /// No description provided for @adminQualitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lower values = better quality, larger files'**
  String get adminQualitySubtitle;

  /// No description provided for @adminProcessThreads.
  ///
  /// In en, this message translates to:
  /// **'Process threads'**
  String get adminProcessThreads;

  /// No description provided for @adminResumeSaved.
  ///
  /// In en, this message translates to:
  /// **'Resume settings saved'**
  String get adminResumeSaved;

  /// No description provided for @adminResumeLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load resume settings'**
  String get adminResumeLoadFailed;

  /// No description provided for @adminResumeDescription.
  ///
  /// In en, this message translates to:
  /// **'Configure when content should be marked as partially played or fully played.'**
  String get adminResumeDescription;

  /// No description provided for @adminMinResumePercentage.
  ///
  /// In en, this message translates to:
  /// **'Minimum resume percentage'**
  String get adminMinResumePercentage;

  /// No description provided for @adminMinResumeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Content must be played past this percentage to save progress'**
  String get adminMinResumeSubtitle;

  /// No description provided for @adminMaxResumePercentage.
  ///
  /// In en, this message translates to:
  /// **'Maximum resume percentage'**
  String get adminMaxResumePercentage;

  /// No description provided for @adminMaxResumeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Content is considered fully played after this percentage'**
  String get adminMaxResumeSubtitle;

  /// No description provided for @adminMinResumeDuration.
  ///
  /// In en, this message translates to:
  /// **'Minimum resume duration (seconds)'**
  String get adminMinResumeDuration;

  /// No description provided for @adminMinResumeDurationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Items shorter than this are not resumable'**
  String get adminMinResumeDurationSubtitle;

  /// Audiobooks navigation and tab label
  ///
  /// In en, this message translates to:
  /// **'Audiobooks'**
  String get audiobooks;

  /// No description provided for @adminMinAudiobookResume.
  ///
  /// In en, this message translates to:
  /// **'Minimum audiobook resume percentage'**
  String get adminMinAudiobookResume;

  /// No description provided for @adminMaxAudiobookResume.
  ///
  /// In en, this message translates to:
  /// **'Maximum audiobook resume percentage'**
  String get adminMaxAudiobookResume;

  /// No description provided for @adminNetworkingSaved.
  ///
  /// In en, this message translates to:
  /// **'Networking settings saved. A server restart may be required.'**
  String get adminNetworkingSaved;

  /// No description provided for @adminNetworkingLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load networking settings'**
  String get adminNetworkingLoadFailed;

  /// No description provided for @adminNetworkingWarning.
  ///
  /// In en, this message translates to:
  /// **'Changes to networking settings may require a server restart.'**
  String get adminNetworkingWarning;

  /// No description provided for @adminEnableRemoteAccess.
  ///
  /// In en, this message translates to:
  /// **'Enable remote access'**
  String get adminEnableRemoteAccess;

  /// No description provided for @ports.
  ///
  /// In en, this message translates to:
  /// **'Ports'**
  String get ports;

  /// No description provided for @adminHttpPort.
  ///
  /// In en, this message translates to:
  /// **'HTTP port'**
  String get adminHttpPort;

  /// No description provided for @adminHttpsPort.
  ///
  /// In en, this message translates to:
  /// **'HTTPS port'**
  String get adminHttpsPort;

  /// No description provided for @adminPublicHttpsPort.
  ///
  /// In en, this message translates to:
  /// **'Public HTTPS port'**
  String get adminPublicHttpsPort;

  /// No description provided for @adminBaseUrl.
  ///
  /// In en, this message translates to:
  /// **'Base URL'**
  String get adminBaseUrl;

  /// No description provided for @adminBaseUrlHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. /jellyfin'**
  String get adminBaseUrlHint;

  /// No description provided for @https.
  ///
  /// In en, this message translates to:
  /// **'HTTPS'**
  String get https;

  /// No description provided for @adminEnableHttps.
  ///
  /// In en, this message translates to:
  /// **'Enable HTTPS'**
  String get adminEnableHttps;

  /// No description provided for @adminLocalNetwork.
  ///
  /// In en, this message translates to:
  /// **'Local Network'**
  String get adminLocalNetwork;

  /// No description provided for @adminLocalNetworkAddresses.
  ///
  /// In en, this message translates to:
  /// **'Local network addresses'**
  String get adminLocalNetworkAddresses;

  /// No description provided for @adminKnownProxies.
  ///
  /// In en, this message translates to:
  /// **'Known proxies'**
  String get adminKnownProxies;

  /// No description provided for @adminRemoteIpFilter.
  ///
  /// In en, this message translates to:
  /// **'Remote IP Filter'**
  String get adminRemoteIpFilter;

  /// No description provided for @adminRemoteIpFilterEntries.
  ///
  /// In en, this message translates to:
  /// **'Remote IP filter'**
  String get adminRemoteIpFilterEntries;

  /// No description provided for @adminCertificatePath.
  ///
  /// In en, this message translates to:
  /// **'Certificate path'**
  String get adminCertificatePath;

  /// No description provided for @whitelist.
  ///
  /// In en, this message translates to:
  /// **'Whitelist'**
  String get whitelist;

  /// No description provided for @blacklist.
  ///
  /// In en, this message translates to:
  /// **'Blacklist'**
  String get blacklist;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @adminMetadataSaved.
  ///
  /// In en, this message translates to:
  /// **'Metadata saved'**
  String get adminMetadataSaved;

  /// No description provided for @adminMetadataLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load metadata: {error}'**
  String adminMetadataLoadFailed(String error);

  /// No description provided for @adminMetadataSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save metadata: {error}'**
  String adminMetadataSaveFailed(String error);

  /// No description provided for @adminRefreshMetadata.
  ///
  /// In en, this message translates to:
  /// **'Refresh Metadata'**
  String get adminRefreshMetadata;

  /// No description provided for @recursive.
  ///
  /// In en, this message translates to:
  /// **'Recursive'**
  String get recursive;

  /// No description provided for @adminReplaceAllMetadata.
  ///
  /// In en, this message translates to:
  /// **'Replace all metadata'**
  String get adminReplaceAllMetadata;

  /// No description provided for @adminReplaceAllImages.
  ///
  /// In en, this message translates to:
  /// **'Replace all images'**
  String get adminReplaceAllImages;

  /// No description provided for @adminMetadataRefreshRequested.
  ///
  /// In en, this message translates to:
  /// **'Metadata refresh requested'**
  String get adminMetadataRefreshRequested;

  /// No description provided for @adminMetadataRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to refresh metadata: {error}'**
  String adminMetadataRefreshFailed(String error);

  /// No description provided for @adminNoRemoteMatches.
  ///
  /// In en, this message translates to:
  /// **'No remote matches found'**
  String get adminNoRemoteMatches;

  /// No description provided for @adminRemoteResults.
  ///
  /// In en, this message translates to:
  /// **'Remote Results'**
  String get adminRemoteResults;

  /// No description provided for @adminRemoteMetadataApplied.
  ///
  /// In en, this message translates to:
  /// **'Remote metadata applied'**
  String get adminRemoteMetadataApplied;

  /// No description provided for @adminRemoteSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Remote search failed: {error}'**
  String adminRemoteSearchFailed(String error);

  /// No description provided for @adminUpdateContentType.
  ///
  /// In en, this message translates to:
  /// **'Update Content Type'**
  String get adminUpdateContentType;

  /// No description provided for @adminContentType.
  ///
  /// In en, this message translates to:
  /// **'Content type'**
  String get adminContentType;

  /// No description provided for @adminContentTypeUpdated.
  ///
  /// In en, this message translates to:
  /// **'Content type updated'**
  String get adminContentTypeUpdated;

  /// No description provided for @adminContentTypeUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update content type: {error}'**
  String adminContentTypeUpdateFailed(String error);

  /// No description provided for @adminMetadataEditorLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load metadata editor'**
  String get adminMetadataEditorLoadFailed;

  /// No description provided for @adminNoPeopleEntries.
  ///
  /// In en, this message translates to:
  /// **'No people entries'**
  String get adminNoPeopleEntries;

  /// No description provided for @adminNoExternalIds.
  ///
  /// In en, this message translates to:
  /// **'No external IDs available'**
  String get adminNoExternalIds;

  /// No description provided for @adminImageUpdated.
  ///
  /// In en, this message translates to:
  /// **'{imageType} image updated'**
  String adminImageUpdated(String imageType);

  /// No description provided for @adminImageDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to download image: {error}'**
  String adminImageDownloadFailed(String error);

  /// No description provided for @adminUnsupportedImageFormat.
  ///
  /// In en, this message translates to:
  /// **'Unsupported image format'**
  String get adminUnsupportedImageFormat;

  /// No description provided for @adminImageReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to read selected image'**
  String get adminImageReadFailed;

  /// No description provided for @adminImageUploaded.
  ///
  /// In en, this message translates to:
  /// **'{imageType} image uploaded'**
  String adminImageUploaded(String imageType);

  /// No description provided for @adminImageUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload image: {error}'**
  String adminImageUploadFailed(String error);

  /// No description provided for @adminDeleteImage.
  ///
  /// In en, this message translates to:
  /// **'Delete {imageType} image'**
  String adminDeleteImage(String imageType);

  /// No description provided for @adminImageDeleted.
  ///
  /// In en, this message translates to:
  /// **'{imageType} image deleted'**
  String adminImageDeleted(String imageType);

  /// No description provided for @adminImageDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete image: {error}'**
  String adminImageDeleteFailed(String error);

  /// No description provided for @adminAllProviders.
  ///
  /// In en, this message translates to:
  /// **'All providers'**
  String get adminAllProviders;

  /// No description provided for @adminNoRemoteImages.
  ///
  /// In en, this message translates to:
  /// **'No remote images found'**
  String get adminNoRemoteImages;

  /// No description provided for @adminTunerDiscoveryFailed.
  ///
  /// In en, this message translates to:
  /// **'Tuner discovery failed: {error}'**
  String adminTunerDiscoveryFailed(String error);

  /// No description provided for @adminAddTuner.
  ///
  /// In en, this message translates to:
  /// **'Add Tuner'**
  String get adminAddTuner;

  /// No description provided for @adminEditTuner.
  ///
  /// In en, this message translates to:
  /// **'Edit Tuner'**
  String get adminEditTuner;

  /// No description provided for @adminTunerTypeM3u.
  ///
  /// In en, this message translates to:
  /// **'M3U Tuner'**
  String get adminTunerTypeM3u;

  /// No description provided for @adminTunerTypeHdHomerun.
  ///
  /// In en, this message translates to:
  /// **'HDHomeRun'**
  String get adminTunerTypeHdHomerun;

  /// No description provided for @adminTunerFileOrUrl.
  ///
  /// In en, this message translates to:
  /// **'File or URL'**
  String get adminTunerFileOrUrl;

  /// No description provided for @adminTunerIpAddress.
  ///
  /// In en, this message translates to:
  /// **'Tuner IP address'**
  String get adminTunerIpAddress;

  /// No description provided for @adminTunerFriendlyName.
  ///
  /// In en, this message translates to:
  /// **'Friendly name'**
  String get adminTunerFriendlyName;

  /// No description provided for @adminTunerUserAgent.
  ///
  /// In en, this message translates to:
  /// **'User agent'**
  String get adminTunerUserAgent;

  /// No description provided for @adminTunerCount.
  ///
  /// In en, this message translates to:
  /// **'Simultaneous connection limit'**
  String get adminTunerCount;

  /// No description provided for @adminTunerCountHelp.
  ///
  /// In en, this message translates to:
  /// **'The maximum number of streams the tuner allows at once. Set to 0 for unlimited.'**
  String get adminTunerCountHelp;

  /// No description provided for @adminTunerFallbackBitrate.
  ///
  /// In en, this message translates to:
  /// **'Fallback max streaming bitrate'**
  String get adminTunerFallbackBitrate;

  /// No description provided for @adminTunerImportFavoritesOnly.
  ///
  /// In en, this message translates to:
  /// **'Import only favorite channels'**
  String get adminTunerImportFavoritesOnly;

  /// No description provided for @adminTunerAllowHwTranscoding.
  ///
  /// In en, this message translates to:
  /// **'Allow hardware transcoding'**
  String get adminTunerAllowHwTranscoding;

  /// No description provided for @adminTunerAllowFmp4.
  ///
  /// In en, this message translates to:
  /// **'Allow fMP4 transcoding container'**
  String get adminTunerAllowFmp4;

  /// No description provided for @adminTunerAllowStreamSharing.
  ///
  /// In en, this message translates to:
  /// **'Allow stream sharing'**
  String get adminTunerAllowStreamSharing;

  /// No description provided for @adminTunerEnableStreamLooping.
  ///
  /// In en, this message translates to:
  /// **'Enable stream looping'**
  String get adminTunerEnableStreamLooping;

  /// No description provided for @adminTunerIgnoreDts.
  ///
  /// In en, this message translates to:
  /// **'Ignore DTS'**
  String get adminTunerIgnoreDts;

  /// No description provided for @adminTunerReadAtNativeFramerate.
  ///
  /// In en, this message translates to:
  /// **'Read input at native frame rate'**
  String get adminTunerReadAtNativeFramerate;

  /// No description provided for @adminEditProvider.
  ///
  /// In en, this message translates to:
  /// **'Edit Provider'**
  String get adminEditProvider;

  /// No description provided for @adminProviderXmltv.
  ///
  /// In en, this message translates to:
  /// **'XMLTV'**
  String get adminProviderXmltv;

  /// No description provided for @adminProviderSchedulesDirect.
  ///
  /// In en, this message translates to:
  /// **'Schedules Direct'**
  String get adminProviderSchedulesDirect;

  /// No description provided for @adminXmltvPath.
  ///
  /// In en, this message translates to:
  /// **'File or URL'**
  String get adminXmltvPath;

  /// No description provided for @adminXmltvMoviePrefix.
  ///
  /// In en, this message translates to:
  /// **'Movie prefix'**
  String get adminXmltvMoviePrefix;

  /// No description provided for @adminXmltvMovieCategories.
  ///
  /// In en, this message translates to:
  /// **'Movie categories'**
  String get adminXmltvMovieCategories;

  /// No description provided for @adminXmltvCategoriesHelp.
  ///
  /// In en, this message translates to:
  /// **'Separate multiple categories with a vertical bar.'**
  String get adminXmltvCategoriesHelp;

  /// No description provided for @adminXmltvKidsCategories.
  ///
  /// In en, this message translates to:
  /// **'Kids categories'**
  String get adminXmltvKidsCategories;

  /// No description provided for @adminXmltvNewsCategories.
  ///
  /// In en, this message translates to:
  /// **'News categories'**
  String get adminXmltvNewsCategories;

  /// No description provided for @adminXmltvSportsCategories.
  ///
  /// In en, this message translates to:
  /// **'Sports categories'**
  String get adminXmltvSportsCategories;

  /// No description provided for @adminSdUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get adminSdUsername;

  /// No description provided for @adminSdPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get adminSdPassword;

  /// No description provided for @adminSdCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get adminSdCountry;

  /// No description provided for @adminSdCountrySelect.
  ///
  /// In en, this message translates to:
  /// **'Select a country'**
  String get adminSdCountrySelect;

  /// No description provided for @adminSdPostalCode.
  ///
  /// In en, this message translates to:
  /// **'Postal code'**
  String get adminSdPostalCode;

  /// No description provided for @adminSdGetListings.
  ///
  /// In en, this message translates to:
  /// **'Get listings'**
  String get adminSdGetListings;

  /// No description provided for @adminSdListings.
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get adminSdListings;

  /// No description provided for @adminEnableAllTuners.
  ///
  /// In en, this message translates to:
  /// **'Enable all tuners'**
  String get adminEnableAllTuners;

  /// No description provided for @adminTunerType.
  ///
  /// In en, this message translates to:
  /// **'Tuner Type'**
  String get adminTunerType;

  /// No description provided for @adminTunerAdded.
  ///
  /// In en, this message translates to:
  /// **'Tuner added'**
  String get adminTunerAdded;

  /// No description provided for @adminTunerAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add tuner: {error}'**
  String adminTunerAddFailed(String error);

  /// No description provided for @adminAddGuideProvider.
  ///
  /// In en, this message translates to:
  /// **'Add Guide Provider'**
  String get adminAddGuideProvider;

  /// No description provided for @adminProviderType.
  ///
  /// In en, this message translates to:
  /// **'Provider Type'**
  String get adminProviderType;

  /// No description provided for @adminProviderAdded.
  ///
  /// In en, this message translates to:
  /// **'Provider added'**
  String get adminProviderAdded;

  /// No description provided for @adminProviderAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add provider: {error}'**
  String adminProviderAddFailed(String error);

  /// No description provided for @adminTunerRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove tuner: {error}'**
  String adminTunerRemoveFailed(String error);

  /// No description provided for @adminTunerResetRequested.
  ///
  /// In en, this message translates to:
  /// **'Tuner reset requested'**
  String get adminTunerResetRequested;

  /// No description provided for @adminTunerResetFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to reset tuner: {error}'**
  String adminTunerResetFailed(String error);

  /// No description provided for @adminTunerResetNotSupported.
  ///
  /// In en, this message translates to:
  /// **'This tuner type does not support resetting.'**
  String get adminTunerResetNotSupported;

  /// No description provided for @adminProviderRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove provider: {error}'**
  String adminProviderRemoveFailed(String error);

  /// No description provided for @adminRecordingSettings.
  ///
  /// In en, this message translates to:
  /// **'Recording Settings'**
  String get adminRecordingSettings;

  /// No description provided for @adminPrePadding.
  ///
  /// In en, this message translates to:
  /// **'Pre-padding (minutes)'**
  String get adminPrePadding;

  /// No description provided for @adminPostPadding.
  ///
  /// In en, this message translates to:
  /// **'Post-padding (minutes)'**
  String get adminPostPadding;

  /// No description provided for @adminRecordingPath.
  ///
  /// In en, this message translates to:
  /// **'Recording path'**
  String get adminRecordingPath;

  /// No description provided for @adminSeriesRecordingPath.
  ///
  /// In en, this message translates to:
  /// **'Series recording path'**
  String get adminSeriesRecordingPath;

  /// No description provided for @adminMovieRecordingPath.
  ///
  /// In en, this message translates to:
  /// **'Movie recording path'**
  String get adminMovieRecordingPath;

  /// No description provided for @adminGuideDays.
  ///
  /// In en, this message translates to:
  /// **'Guide data days'**
  String get adminGuideDays;

  /// No description provided for @adminGuideDaysAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get adminGuideDaysAuto;

  /// No description provided for @adminGuideDaysValue.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String adminGuideDaysValue(int days);

  /// No description provided for @adminRecordingPostProcessor.
  ///
  /// In en, this message translates to:
  /// **'Post-processing application path'**
  String get adminRecordingPostProcessor;

  /// No description provided for @adminRecordingPostProcessorArgs.
  ///
  /// In en, this message translates to:
  /// **'Post-processor arguments'**
  String get adminRecordingPostProcessorArgs;

  /// No description provided for @adminSaveRecordingNfo.
  ///
  /// In en, this message translates to:
  /// **'Save recording NFO metadata'**
  String get adminSaveRecordingNfo;

  /// No description provided for @adminSaveRecordingImages.
  ///
  /// In en, this message translates to:
  /// **'Save recording images'**
  String get adminSaveRecordingImages;

  /// No description provided for @adminLiveTvSectionTiming.
  ///
  /// In en, this message translates to:
  /// **'Timing'**
  String get adminLiveTvSectionTiming;

  /// No description provided for @adminLiveTvSectionPaths.
  ///
  /// In en, this message translates to:
  /// **'Recording paths'**
  String get adminLiveTvSectionPaths;

  /// No description provided for @adminLiveTvSectionPostProcessing.
  ///
  /// In en, this message translates to:
  /// **'Post-processing'**
  String get adminLiveTvSectionPostProcessing;

  /// No description provided for @adminGuideDaysDisplay.
  ///
  /// In en, this message translates to:
  /// **'Guide data: {value}'**
  String adminGuideDaysDisplay(String value);

  /// No description provided for @adminRecordingSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Recording settings saved'**
  String get adminRecordingSettingsSaved;

  /// No description provided for @adminSettingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save settings: {error}'**
  String adminSettingsSaveFailed(String error);

  /// No description provided for @adminSetChannelMappings.
  ///
  /// In en, this message translates to:
  /// **'Set Channel Mappings'**
  String get adminSetChannelMappings;

  /// No description provided for @adminMappingJson.
  ///
  /// In en, this message translates to:
  /// **'Mapping JSON'**
  String get adminMappingJson;

  /// No description provided for @adminMappingJsonHint.
  ///
  /// In en, this message translates to:
  /// **'Example: mappings JSON payload'**
  String get adminMappingJsonHint;

  /// No description provided for @adminChannelMappingsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Channel mappings updated'**
  String get adminChannelMappingsUpdated;

  /// No description provided for @adminMappingsUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update mappings: {error}'**
  String adminMappingsUpdateFailed(String error);

  /// No description provided for @adminLiveTvLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load Live TV administration'**
  String get adminLiveTvLoadFailed;

  /// No description provided for @adminTunerDevices.
  ///
  /// In en, this message translates to:
  /// **'Tuner Devices'**
  String get adminTunerDevices;

  /// No description provided for @adminNoTunerHosts.
  ///
  /// In en, this message translates to:
  /// **'No tuner hosts configured'**
  String get adminNoTunerHosts;

  /// No description provided for @adminGuideProviders.
  ///
  /// In en, this message translates to:
  /// **'Guide Providers'**
  String get adminGuideProviders;

  /// No description provided for @adminRefreshGuideData.
  ///
  /// In en, this message translates to:
  /// **'Refresh Guide Data'**
  String get adminRefreshGuideData;

  /// No description provided for @adminGuideRefreshStarted.
  ///
  /// In en, this message translates to:
  /// **'Guide data refresh started'**
  String get adminGuideRefreshStarted;

  /// No description provided for @adminGuideRefreshUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Guide refresh task is not available on this server.'**
  String get adminGuideRefreshUnavailable;

  /// No description provided for @adminAddProvider.
  ///
  /// In en, this message translates to:
  /// **'Add Provider'**
  String get adminAddProvider;

  /// No description provided for @adminNoListingProviders.
  ///
  /// In en, this message translates to:
  /// **'No listing providers configured'**
  String get adminNoListingProviders;

  /// No description provided for @adminRecordingPathDisplay.
  ///
  /// In en, this message translates to:
  /// **'Recording path: {path}'**
  String adminRecordingPathDisplay(String path);

  /// No description provided for @adminSeriesPathDisplay.
  ///
  /// In en, this message translates to:
  /// **'Series path: {path}'**
  String adminSeriesPathDisplay(String path);

  /// No description provided for @adminPrePaddingDisplay.
  ///
  /// In en, this message translates to:
  /// **'Pre-padding: {minutes} min'**
  String adminPrePaddingDisplay(int minutes);

  /// No description provided for @adminPostPaddingDisplay.
  ///
  /// In en, this message translates to:
  /// **'Post-padding: {minutes} min'**
  String adminPostPaddingDisplay(int minutes);

  /// No description provided for @adminTunerDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Tuner Discovery'**
  String get adminTunerDiscovery;

  /// No description provided for @adminChannelMappings.
  ///
  /// In en, this message translates to:
  /// **'Channel Mappings'**
  String get adminChannelMappings;

  /// No description provided for @adminNoDiscoveredTuners.
  ///
  /// In en, this message translates to:
  /// **'No discovered tuners yet'**
  String get adminNoDiscoveredTuners;

  /// No description provided for @adminSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get adminSettingsSaved;

  /// No description provided for @adminBackupsNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Backups are not available on this server build.'**
  String get adminBackupsNotAvailable;

  /// No description provided for @adminRestoreWarning1.
  ///
  /// In en, this message translates to:
  /// **'Restoring will replace ALL current server data with the backup data.'**
  String get adminRestoreWarning1;

  /// No description provided for @adminRestoreWarning2.
  ///
  /// In en, this message translates to:
  /// **'Current server settings, users, and library data will be overwritten.'**
  String get adminRestoreWarning2;

  /// No description provided for @adminRestoreWarning3.
  ///
  /// In en, this message translates to:
  /// **'The server will restart after restoration.'**
  String get adminRestoreWarning3;

  /// No description provided for @adminRestoreConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Restore backup {name} now?'**
  String adminRestoreConfirmMessage(String name);

  /// No description provided for @adminRestoreRequested.
  ///
  /// In en, this message translates to:
  /// **'Restore requested. Server restart may disconnect this session.'**
  String get adminRestoreRequested;

  /// No description provided for @adminBackupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get adminBackupsTitle;

  /// No description provided for @adminUnknownDate.
  ///
  /// In en, this message translates to:
  /// **'Unknown date'**
  String get adminUnknownDate;

  /// No description provided for @adminUnnamedBackup.
  ///
  /// In en, this message translates to:
  /// **'Unnamed Backup'**
  String get adminUnnamedBackup;

  /// No description provided for @adminLiveTvNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Live TV administration is not available on this server build.'**
  String get adminLiveTvNotAvailable;

  /// No description provided for @adminLiveTvTitle.
  ///
  /// In en, this message translates to:
  /// **'Live TV Administration'**
  String get adminLiveTvTitle;

  /// No description provided for @adminApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get adminApply;

  /// No description provided for @adminNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get adminNotSet;

  /// No description provided for @adminReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get adminReset;

  /// No description provided for @adminLogsTitle.
  ///
  /// In en, this message translates to:
  /// **'Server Logs'**
  String get adminLogsTitle;

  /// No description provided for @adminLogsNewestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest First'**
  String get adminLogsNewestFirst;

  /// No description provided for @adminLogsOldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest First'**
  String get adminLogsOldestFirst;

  /// No description provided for @adminLogsJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get adminLogsJustNow;

  /// No description provided for @adminLogsMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String adminLogsMinutesAgo(int minutes);

  /// No description provided for @adminLogsHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String adminLogsHoursAgo(int hours);

  /// No description provided for @adminLogsDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String adminLogsDaysAgo(int days);

  /// No description provided for @adminLogViewerLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load {fileName}'**
  String adminLogViewerLoadFailed(String fileName);

  /// No description provided for @adminLogViewerMatches.
  ///
  /// In en, this message translates to:
  /// **'{count} matches'**
  String adminLogViewerMatches(int count);

  /// No description provided for @adminLogViewerNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching lines'**
  String get adminLogViewerNoMatches;

  /// No description provided for @adminMetadataEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Metadata Editor'**
  String get adminMetadataEditorTitle;

  /// No description provided for @adminMetadataIdentify.
  ///
  /// In en, this message translates to:
  /// **'Identify'**
  String get adminMetadataIdentify;

  /// No description provided for @adminMetadataType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get adminMetadataType;

  /// No description provided for @adminMetadataDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get adminMetadataDetails;

  /// No description provided for @adminMetadataExternalIds.
  ///
  /// In en, this message translates to:
  /// **'External IDs'**
  String get adminMetadataExternalIds;

  /// No description provided for @adminMetadataImages.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get adminMetadataImages;

  /// No description provided for @adminMetadataFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get adminMetadataFieldTitle;

  /// No description provided for @adminMetadataFieldSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort title'**
  String get adminMetadataFieldSortTitle;

  /// No description provided for @adminMetadataFieldOriginalTitle.
  ///
  /// In en, this message translates to:
  /// **'Original title'**
  String get adminMetadataFieldOriginalTitle;

  /// No description provided for @adminMetadataFieldPremiereDate.
  ///
  /// In en, this message translates to:
  /// **'Premiere date (YYYY-MM-DD)'**
  String get adminMetadataFieldPremiereDate;

  /// No description provided for @adminMetadataFieldEndDate.
  ///
  /// In en, this message translates to:
  /// **'End date (YYYY-MM-DD)'**
  String get adminMetadataFieldEndDate;

  /// No description provided for @adminMetadataFieldProductionYear.
  ///
  /// In en, this message translates to:
  /// **'Production year'**
  String get adminMetadataFieldProductionYear;

  /// No description provided for @adminMetadataFieldOfficialRating.
  ///
  /// In en, this message translates to:
  /// **'Official rating'**
  String get adminMetadataFieldOfficialRating;

  /// No description provided for @adminMetadataFieldCommunityRating.
  ///
  /// In en, this message translates to:
  /// **'Community rating'**
  String get adminMetadataFieldCommunityRating;

  /// No description provided for @adminMetadataFieldCriticRating.
  ///
  /// In en, this message translates to:
  /// **'Critic rating'**
  String get adminMetadataFieldCriticRating;

  /// No description provided for @adminMetadataFieldCustomRating.
  ///
  /// In en, this message translates to:
  /// **'Custom rating'**
  String get adminMetadataFieldCustomRating;

  /// No description provided for @adminMetadataFieldTagline.
  ///
  /// In en, this message translates to:
  /// **'Tagline'**
  String get adminMetadataFieldTagline;

  /// No description provided for @adminMetadataFieldOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get adminMetadataFieldOverview;

  /// No description provided for @adminMetadataFieldDisplayOrder.
  ///
  /// In en, this message translates to:
  /// **'Display order'**
  String get adminMetadataFieldDisplayOrder;

  /// No description provided for @adminMetadataDisplayOrderAired.
  ///
  /// In en, this message translates to:
  /// **'Aired'**
  String get adminMetadataDisplayOrderAired;

  /// No description provided for @adminMetadataDisplayOrderOriginalAirDate.
  ///
  /// In en, this message translates to:
  /// **'Original air date'**
  String get adminMetadataDisplayOrderOriginalAirDate;

  /// No description provided for @adminMetadataDisplayOrderAbsolute.
  ///
  /// In en, this message translates to:
  /// **'Absolute'**
  String get adminMetadataDisplayOrderAbsolute;

  /// No description provided for @adminMetadataDisplayOrderDvd.
  ///
  /// In en, this message translates to:
  /// **'DVD'**
  String get adminMetadataDisplayOrderDvd;

  /// No description provided for @adminMetadataDisplayOrderDigital.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get adminMetadataDisplayOrderDigital;

  /// No description provided for @adminMetadataDisplayOrderStoryArc.
  ///
  /// In en, this message translates to:
  /// **'Story arc'**
  String get adminMetadataDisplayOrderStoryArc;

  /// No description provided for @adminMetadataDisplayOrderProduction.
  ///
  /// In en, this message translates to:
  /// **'Production'**
  String get adminMetadataDisplayOrderProduction;

  /// No description provided for @adminMetadataDisplayOrderTv.
  ///
  /// In en, this message translates to:
  /// **'TV'**
  String get adminMetadataDisplayOrderTv;

  /// No description provided for @adminMetadataDisplayOrderAlternate.
  ///
  /// In en, this message translates to:
  /// **'Alternate'**
  String get adminMetadataDisplayOrderAlternate;

  /// No description provided for @adminMetadataDisplayOrderRegional.
  ///
  /// In en, this message translates to:
  /// **'Regional'**
  String get adminMetadataDisplayOrderRegional;

  /// No description provided for @adminMetadataDisplayOrderAlternateDvd.
  ///
  /// In en, this message translates to:
  /// **'Alternate DVD'**
  String get adminMetadataDisplayOrderAlternateDvd;

  /// No description provided for @adminMetadataDisplayOrderDateModified.
  ///
  /// In en, this message translates to:
  /// **'Date modified'**
  String get adminMetadataDisplayOrderDateModified;

  /// No description provided for @adminMetadataDisplayOrderSortName.
  ///
  /// In en, this message translates to:
  /// **'Sort name'**
  String get adminMetadataDisplayOrderSortName;

  /// No description provided for @adminMetadataDisplayOrderReleaseDate.
  ///
  /// In en, this message translates to:
  /// **'Release date'**
  String get adminMetadataDisplayOrderReleaseDate;

  /// No description provided for @adminMetadataSettings.
  ///
  /// In en, this message translates to:
  /// **'Metadata Settings'**
  String get adminMetadataSettings;

  /// No description provided for @adminMetadataDownloadLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred download language'**
  String get adminMetadataDownloadLanguage;

  /// No description provided for @adminMetadataCountryRegion.
  ///
  /// In en, this message translates to:
  /// **'Country/Region'**
  String get adminMetadataCountryRegion;

  /// No description provided for @adminMetadataInheritHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave this on Default to inherit the setting from a parent item, or from the server default.'**
  String get adminMetadataInheritHelp;

  /// No description provided for @adminMetadataField3DFormat.
  ///
  /// In en, this message translates to:
  /// **'3D format'**
  String get adminMetadataField3DFormat;

  /// No description provided for @adminMetadataPersonKindUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get adminMetadataPersonKindUnknown;

  /// No description provided for @adminMetadataPersonKindActor.
  ///
  /// In en, this message translates to:
  /// **'Actor'**
  String get adminMetadataPersonKindActor;

  /// No description provided for @adminMetadataPersonKindDirector.
  ///
  /// In en, this message translates to:
  /// **'Director'**
  String get adminMetadataPersonKindDirector;

  /// No description provided for @adminMetadataPersonKindComposer.
  ///
  /// In en, this message translates to:
  /// **'Composer'**
  String get adminMetadataPersonKindComposer;

  /// No description provided for @adminMetadataPersonKindWriter.
  ///
  /// In en, this message translates to:
  /// **'Writer'**
  String get adminMetadataPersonKindWriter;

  /// No description provided for @adminMetadataPersonKindGuestStar.
  ///
  /// In en, this message translates to:
  /// **'Guest star'**
  String get adminMetadataPersonKindGuestStar;

  /// No description provided for @adminMetadataPersonKindProducer.
  ///
  /// In en, this message translates to:
  /// **'Producer'**
  String get adminMetadataPersonKindProducer;

  /// No description provided for @adminMetadataPersonKindConductor.
  ///
  /// In en, this message translates to:
  /// **'Conductor'**
  String get adminMetadataPersonKindConductor;

  /// No description provided for @adminMetadataPersonKindLyricist.
  ///
  /// In en, this message translates to:
  /// **'Lyricist'**
  String get adminMetadataPersonKindLyricist;

  /// No description provided for @adminMetadataPersonKindArranger.
  ///
  /// In en, this message translates to:
  /// **'Arranger'**
  String get adminMetadataPersonKindArranger;

  /// No description provided for @adminMetadataPersonKindEngineer.
  ///
  /// In en, this message translates to:
  /// **'Engineer'**
  String get adminMetadataPersonKindEngineer;

  /// No description provided for @adminMetadataPersonKindMixer.
  ///
  /// In en, this message translates to:
  /// **'Mixer'**
  String get adminMetadataPersonKindMixer;

  /// No description provided for @adminMetadataPersonKindRemixer.
  ///
  /// In en, this message translates to:
  /// **'Remixer'**
  String get adminMetadataPersonKindRemixer;

  /// No description provided for @adminMetadataPersonKindCreator.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get adminMetadataPersonKindCreator;

  /// No description provided for @adminMetadataPersonKindArtist.
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get adminMetadataPersonKindArtist;

  /// No description provided for @adminMetadataPersonKindAlbumArtist.
  ///
  /// In en, this message translates to:
  /// **'Album artist'**
  String get adminMetadataPersonKindAlbumArtist;

  /// No description provided for @adminMetadataPersonKindAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get adminMetadataPersonKindAuthor;

  /// No description provided for @adminMetadataPersonKindIllustrator.
  ///
  /// In en, this message translates to:
  /// **'Illustrator'**
  String get adminMetadataPersonKindIllustrator;

  /// No description provided for @adminMetadataPersonKindPenciller.
  ///
  /// In en, this message translates to:
  /// **'Penciller'**
  String get adminMetadataPersonKindPenciller;

  /// No description provided for @adminMetadataPersonKindInker.
  ///
  /// In en, this message translates to:
  /// **'Inker'**
  String get adminMetadataPersonKindInker;

  /// No description provided for @adminMetadataPersonKindColorist.
  ///
  /// In en, this message translates to:
  /// **'Colorist'**
  String get adminMetadataPersonKindColorist;

  /// No description provided for @adminMetadataPersonKindLetterer.
  ///
  /// In en, this message translates to:
  /// **'Letterer'**
  String get adminMetadataPersonKindLetterer;

  /// No description provided for @adminMetadataPersonKindCoverArtist.
  ///
  /// In en, this message translates to:
  /// **'Cover artist'**
  String get adminMetadataPersonKindCoverArtist;

  /// No description provided for @adminMetadataPersonKindEditor.
  ///
  /// In en, this message translates to:
  /// **'Editor'**
  String get adminMetadataPersonKindEditor;

  /// No description provided for @adminMetadataPersonKindTranslator.
  ///
  /// In en, this message translates to:
  /// **'Translator'**
  String get adminMetadataPersonKindTranslator;

  /// No description provided for @adminMetadataPersonKindNarrator.
  ///
  /// In en, this message translates to:
  /// **'Narrator'**
  String get adminMetadataPersonKindNarrator;

  /// No description provided for @adminMetadataAirDays.
  ///
  /// In en, this message translates to:
  /// **'Air days'**
  String get adminMetadataAirDays;

  /// No description provided for @adminMetadataLockItem.
  ///
  /// In en, this message translates to:
  /// **'Lock this item to prevent future metadata changes'**
  String get adminMetadataLockItem;

  /// No description provided for @adminMetadataEnabledFields.
  ///
  /// In en, this message translates to:
  /// **'Enabled Fields'**
  String get adminMetadataEnabledFields;

  /// No description provided for @adminMetadataEnabledFieldsHelp.
  ///
  /// In en, this message translates to:
  /// **'Uncheck a field to lock it and prevent its data from being changed.'**
  String get adminMetadataEnabledFieldsHelp;

  /// No description provided for @adminMetadataLockFieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get adminMetadataLockFieldName;

  /// No description provided for @adminMetadataLockFieldOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get adminMetadataLockFieldOverview;

  /// No description provided for @adminMetadataLockFieldGenres.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get adminMetadataLockFieldGenres;

  /// No description provided for @adminMetadataLockFieldOfficialRating.
  ///
  /// In en, this message translates to:
  /// **'Parental rating'**
  String get adminMetadataLockFieldOfficialRating;

  /// No description provided for @adminMetadataLockFieldCast.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get adminMetadataLockFieldCast;

  /// No description provided for @adminMetadataLockFieldProductionLocations.
  ///
  /// In en, this message translates to:
  /// **'Production locations'**
  String get adminMetadataLockFieldProductionLocations;

  /// No description provided for @adminMetadataLockFieldBirthLocation.
  ///
  /// In en, this message translates to:
  /// **'Birth location'**
  String get adminMetadataLockFieldBirthLocation;

  /// No description provided for @adminMetadataLockFieldRuntime.
  ///
  /// In en, this message translates to:
  /// **'Runtime'**
  String get adminMetadataLockFieldRuntime;

  /// No description provided for @adminMetadataLockFieldStudios.
  ///
  /// In en, this message translates to:
  /// **'Studios'**
  String get adminMetadataLockFieldStudios;

  /// No description provided for @adminMetadataLockFieldTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get adminMetadataLockFieldTags;

  /// No description provided for @adminMetadataGenres.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get adminMetadataGenres;

  /// No description provided for @adminMetadataTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get adminMetadataTags;

  /// No description provided for @adminMetadataStudios.
  ///
  /// In en, this message translates to:
  /// **'Studios'**
  String get adminMetadataStudios;

  /// No description provided for @adminMetadataPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get adminMetadataPeople;

  /// No description provided for @adminMetadataAddGenre.
  ///
  /// In en, this message translates to:
  /// **'Add genre'**
  String get adminMetadataAddGenre;

  /// No description provided for @adminMetadataAddTag.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get adminMetadataAddTag;

  /// No description provided for @adminMetadataAddStudio.
  ///
  /// In en, this message translates to:
  /// **'Add studio'**
  String get adminMetadataAddStudio;

  /// No description provided for @adminMetadataAddPerson.
  ///
  /// In en, this message translates to:
  /// **'Add Person'**
  String get adminMetadataAddPerson;

  /// No description provided for @adminMetadataEditPerson.
  ///
  /// In en, this message translates to:
  /// **'Edit Person'**
  String get adminMetadataEditPerson;

  /// No description provided for @adminMetadataRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get adminMetadataRole;

  /// No description provided for @adminMetadataImagePrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get adminMetadataImagePrimary;

  /// No description provided for @adminMetadataImageBackdrop.
  ///
  /// In en, this message translates to:
  /// **'Backdrop'**
  String get adminMetadataImageBackdrop;

  /// No description provided for @adminMetadataImageLogo.
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get adminMetadataImageLogo;

  /// No description provided for @adminMetadataImageBanner.
  ///
  /// In en, this message translates to:
  /// **'Banner'**
  String get adminMetadataImageBanner;

  /// No description provided for @adminMetadataImageThumb.
  ///
  /// In en, this message translates to:
  /// **'Thumb'**
  String get adminMetadataImageThumb;

  /// No description provided for @adminMetadataRecursive.
  ///
  /// In en, this message translates to:
  /// **'Recursive'**
  String get adminMetadataRecursive;

  /// No description provided for @adminMetadataProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get adminMetadataProvider;

  /// No description provided for @adminMetadataImageUpdated.
  ///
  /// In en, this message translates to:
  /// **'{imageType} image updated'**
  String adminMetadataImageUpdated(String imageType);

  /// No description provided for @adminMetadataImageUploaded.
  ///
  /// In en, this message translates to:
  /// **'{imageType} image uploaded'**
  String adminMetadataImageUploaded(String imageType);

  /// No description provided for @adminMetadataImageDeleted.
  ///
  /// In en, this message translates to:
  /// **'{imageType} image deleted'**
  String adminMetadataImageDeleted(String imageType);

  /// No description provided for @adminMetadataImageDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to download image: {error}'**
  String adminMetadataImageDownloadFailed(String error);

  /// No description provided for @adminMetadataImageReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to read selected image'**
  String get adminMetadataImageReadFailed;

  /// No description provided for @adminMetadataImageUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload image: {error}'**
  String adminMetadataImageUploadFailed(String error);

  /// No description provided for @adminMetadataDeleteImageTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {imageType} image'**
  String adminMetadataDeleteImageTitle(String imageType);

  /// No description provided for @adminMetadataDeleteImageContent.
  ///
  /// In en, this message translates to:
  /// **'This removes the current image from the item.'**
  String get adminMetadataDeleteImageContent;

  /// No description provided for @adminMetadataImageDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete image: {error}'**
  String adminMetadataImageDeleteFailed(String error);

  /// No description provided for @adminMetadataChooseImage.
  ///
  /// In en, this message translates to:
  /// **'Choose {imageType} image'**
  String adminMetadataChooseImage(String imageType);

  /// No description provided for @adminMetadataUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get adminMetadataUpload;

  /// No description provided for @adminMetadataUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get adminMetadataUpdate;

  /// No description provided for @adminMetadataRemoteImage.
  ///
  /// In en, this message translates to:
  /// **'Remote image'**
  String get adminMetadataRemoteImage;

  /// No description provided for @adminPluginsInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get adminPluginsInstalled;

  /// No description provided for @adminPluginsCatalog.
  ///
  /// In en, this message translates to:
  /// **'Catalog'**
  String get adminPluginsCatalog;

  /// No description provided for @adminPluginsActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get adminPluginsActive;

  /// No description provided for @adminPluginsRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get adminPluginsRestart;

  /// Label for the installed-plugin filter showing changes that require a server restart
  ///
  /// In en, this message translates to:
  /// **'Restart required'**
  String get adminPluginsRestartRequired;

  /// No description provided for @adminPluginsNoSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No plugins match your search'**
  String get adminPluginsNoSearchResults;

  /// No description provided for @adminPluginsNoneInstalled.
  ///
  /// In en, this message translates to:
  /// **'No plugins installed'**
  String get adminPluginsNoneInstalled;

  /// Empty state for the active installed-plugin filter
  ///
  /// In en, this message translates to:
  /// **'No active plugins'**
  String get adminPluginsNoneActive;

  /// Empty state for the installed-plugin filter showing changes that require a server restart
  ///
  /// In en, this message translates to:
  /// **'No plugins require a server restart'**
  String get adminPluginsNoneRequireRestart;

  /// No description provided for @adminPluginsUpdateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update available: v{version}'**
  String adminPluginsUpdateAvailable(String version);

  /// No description provided for @adminPluginsUpdateAvailableGeneric.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get adminPluginsUpdateAvailableGeneric;

  /// No description provided for @adminPluginsPendingRemoval.
  ///
  /// In en, this message translates to:
  /// **'Pending removal after restart'**
  String get adminPluginsPendingRemoval;

  /// No description provided for @adminPluginsChangesPending.
  ///
  /// In en, this message translates to:
  /// **'Changes pending restart'**
  String get adminPluginsChangesPending;

  /// No description provided for @adminPluginsEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get adminPluginsEnable;

  /// No description provided for @adminPluginsDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get adminPluginsDisable;

  /// No description provided for @adminPluginsInstallUpdate.
  ///
  /// In en, this message translates to:
  /// **'Install update'**
  String get adminPluginsInstallUpdate;

  /// No description provided for @adminPluginsInstallUpdateVersioned.
  ///
  /// In en, this message translates to:
  /// **'Install update (v{version})'**
  String adminPluginsInstallUpdateVersioned(String version);

  /// No description provided for @adminPluginsCatalogNoSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No packages match your search'**
  String get adminPluginsCatalogNoSearchResults;

  /// No description provided for @adminPluginsCatalogEmpty.
  ///
  /// In en, this message translates to:
  /// **'No packages available'**
  String get adminPluginsCatalogEmpty;

  /// No description provided for @adminPluginsInstalling.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is being installed...'**
  String adminPluginsInstalling(String name);

  /// No description provided for @adminPluginDetailExperimental.
  ///
  /// In en, this message translates to:
  /// **'Experimental Integration'**
  String get adminPluginDetailExperimental;

  /// No description provided for @adminPluginDetailExperimentalContent.
  ///
  /// In en, this message translates to:
  /// **'Plugin settings integration is still experimental. Some fields or layouts may not render correctly yet.'**
  String get adminPluginDetailExperimentalContent;

  /// No description provided for @adminPluginDetailToggle404.
  ///
  /// In en, this message translates to:
  /// **'Failed to toggle plugin. The server could not find this plugin version. Try refreshing plugins, then retry.'**
  String get adminPluginDetailToggle404;

  /// No description provided for @adminPluginDetailToggleDioError.
  ///
  /// In en, this message translates to:
  /// **'Failed to toggle plugin. Please check server logs for details.'**
  String get adminPluginDetailToggleDioError;

  /// No description provided for @adminPluginDetailSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} Settings'**
  String adminPluginDetailSettingsTitle(String name);

  /// No description provided for @adminPluginDetailDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get adminPluginDetailDetails;

  /// No description provided for @adminPluginDetailDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get adminPluginDetailDeveloper;

  /// No description provided for @adminPluginDetailRepository.
  ///
  /// In en, this message translates to:
  /// **'Repository'**
  String get adminPluginDetailRepository;

  /// No description provided for @adminPluginDetailBundled.
  ///
  /// In en, this message translates to:
  /// **'Bundled'**
  String get adminPluginDetailBundled;

  /// No description provided for @adminPluginDetailEnablePlugin.
  ///
  /// In en, this message translates to:
  /// **'Enable Plugin'**
  String get adminPluginDetailEnablePlugin;

  /// No description provided for @adminPluginDetailRestartRequired.
  ///
  /// In en, this message translates to:
  /// **'A server restart is required for changes to take effect.'**
  String get adminPluginDetailRestartRequired;

  /// No description provided for @adminPluginDetailRemovalPending.
  ///
  /// In en, this message translates to:
  /// **'This plugin will be removed after server restart.'**
  String get adminPluginDetailRemovalPending;

  /// No description provided for @adminPluginDetailMalfunctioned.
  ///
  /// In en, this message translates to:
  /// **'This plugin has malfunctioned and may not work correctly.'**
  String get adminPluginDetailMalfunctioned;

  /// No description provided for @adminPluginDetailNotSupported.
  ///
  /// In en, this message translates to:
  /// **'This plugin is not supported by the current server version.'**
  String get adminPluginDetailNotSupported;

  /// No description provided for @adminPluginDetailSuperseded.
  ///
  /// In en, this message translates to:
  /// **'This plugin has been superseded by a newer version.'**
  String get adminPluginDetailSuperseded;

  /// No description provided for @adminReposLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load repositories: {error}'**
  String adminReposLoadFailed(String error);

  /// No description provided for @adminReposRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Repository'**
  String get adminReposRemoveTitle;

  /// No description provided for @adminReposRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove \"{name}\"?'**
  String adminReposRemoveConfirm(String name);

  /// No description provided for @adminReposRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get adminReposRemove;

  /// No description provided for @adminReposSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save repositories: {error}'**
  String adminReposSaveFailed(String error);

  /// No description provided for @adminReposEmpty.
  ///
  /// In en, this message translates to:
  /// **'No repositories configured'**
  String get adminReposEmpty;

  /// No description provided for @adminReposEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add a repository to browse available plugins'**
  String get adminReposEmptySubtitle;

  /// No description provided for @adminReposUnnamed.
  ///
  /// In en, this message translates to:
  /// **'(unnamed)'**
  String get adminReposUnnamed;

  /// No description provided for @adminReposEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Repository'**
  String get adminReposEditTitle;

  /// No description provided for @adminReposAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Repository'**
  String get adminReposAddTitle;

  /// No description provided for @adminReposUrl.
  ///
  /// In en, this message translates to:
  /// **'Repository URL'**
  String get adminReposUrl;

  /// No description provided for @adminReposNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Jellyfin Stable'**
  String get adminReposNameHint;

  /// No description provided for @adminPluginSettingsInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Invalid URL'**
  String get adminPluginSettingsInvalidUrl;

  /// No description provided for @adminGeneralSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get adminGeneralSettingsTitle;

  /// No description provided for @adminGeneralMetadataLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred metadata language'**
  String get adminGeneralMetadataLanguage;

  /// No description provided for @adminGeneralMetadataLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. en, de, fr'**
  String get adminGeneralMetadataLanguageHint;

  /// No description provided for @adminGeneralMetadataCountry.
  ///
  /// In en, this message translates to:
  /// **'Preferred metadata country'**
  String get adminGeneralMetadataCountry;

  /// No description provided for @adminGeneralMetadataCountryHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. US, DE, FR'**
  String get adminGeneralMetadataCountryHint;

  /// No description provided for @adminGeneralLibraryScanConcurrency.
  ///
  /// In en, this message translates to:
  /// **'Library scan concurrency'**
  String get adminGeneralLibraryScanConcurrency;

  /// No description provided for @adminGeneralImageEncodingLimit.
  ///
  /// In en, this message translates to:
  /// **'Parallel image encoding limit'**
  String get adminGeneralImageEncodingLimit;

  /// No description provided for @adminUnknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get adminUnknownError;

  /// No description provided for @adminBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get adminBrowse;

  /// No description provided for @adminCloseBrowser.
  ///
  /// In en, this message translates to:
  /// **'Close browser'**
  String get adminCloseBrowser;

  /// No description provided for @adminNetworkingTitle.
  ///
  /// In en, this message translates to:
  /// **'Networking'**
  String get adminNetworkingTitle;

  /// No description provided for @adminNetworkingRestartWarning.
  ///
  /// In en, this message translates to:
  /// **'Changes to networking settings may require a server restart.'**
  String get adminNetworkingRestartWarning;

  /// No description provided for @adminNetworkingRemoteAccess.
  ///
  /// In en, this message translates to:
  /// **'Enable remote access'**
  String get adminNetworkingRemoteAccess;

  /// No description provided for @adminNetworkingPorts.
  ///
  /// In en, this message translates to:
  /// **'Ports'**
  String get adminNetworkingPorts;

  /// No description provided for @adminNetworkingHttpPort.
  ///
  /// In en, this message translates to:
  /// **'HTTP port'**
  String get adminNetworkingHttpPort;

  /// No description provided for @adminNetworkingHttpsPort.
  ///
  /// In en, this message translates to:
  /// **'HTTPS port'**
  String get adminNetworkingHttpsPort;

  /// No description provided for @adminNetworkingEnableHttps.
  ///
  /// In en, this message translates to:
  /// **'Enable HTTPS'**
  String get adminNetworkingEnableHttps;

  /// No description provided for @adminNetworkingLocalNetwork.
  ///
  /// In en, this message translates to:
  /// **'Local Network'**
  String get adminNetworkingLocalNetwork;

  /// No description provided for @adminNetworkingLocalAddresses.
  ///
  /// In en, this message translates to:
  /// **'Local network addresses'**
  String get adminNetworkingLocalAddresses;

  /// No description provided for @adminNetworkingAddressHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 192.168.1.0/24'**
  String get adminNetworkingAddressHint;

  /// No description provided for @adminNetworkingKnownProxies.
  ///
  /// In en, this message translates to:
  /// **'Known proxies'**
  String get adminNetworkingKnownProxies;

  /// No description provided for @adminNetworkingProxyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 10.0.0.1'**
  String get adminNetworkingProxyHint;

  /// No description provided for @adminNetworkingWhitelist.
  ///
  /// In en, this message translates to:
  /// **'Whitelist'**
  String get adminNetworkingWhitelist;

  /// No description provided for @adminNetworkingBlacklist.
  ///
  /// In en, this message translates to:
  /// **'Blacklist'**
  String get adminNetworkingBlacklist;

  /// No description provided for @adminNetworkingAddEntry.
  ///
  /// In en, this message translates to:
  /// **'Add entry'**
  String get adminNetworkingAddEntry;

  /// No description provided for @adminBrandingTitle.
  ///
  /// In en, this message translates to:
  /// **'Branding'**
  String get adminBrandingTitle;

  /// No description provided for @adminBrandingLoginDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Login disclaimer'**
  String get adminBrandingLoginDisclaimer;

  /// No description provided for @adminBrandingLoginDisclaimerHint.
  ///
  /// In en, this message translates to:
  /// **'HTML displayed below the login form'**
  String get adminBrandingLoginDisclaimerHint;

  /// No description provided for @adminBrandingCustomCss.
  ///
  /// In en, this message translates to:
  /// **'Custom CSS'**
  String get adminBrandingCustomCss;

  /// No description provided for @adminBrandingCustomCssHint.
  ///
  /// In en, this message translates to:
  /// **'Custom CSS applied to the web interface'**
  String get adminBrandingCustomCssHint;

  /// No description provided for @adminBrandingEnableSplash.
  ///
  /// In en, this message translates to:
  /// **'Enable splash screen'**
  String get adminBrandingEnableSplash;

  /// No description provided for @adminBrandingSplashUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload image'**
  String get adminBrandingSplashUpload;

  /// No description provided for @adminBrandingSplashUploaded.
  ///
  /// In en, this message translates to:
  /// **'Splashscreen updated'**
  String get adminBrandingSplashUploaded;

  /// No description provided for @adminBrandingSplashUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload splashscreen'**
  String get adminBrandingSplashUploadFailed;

  /// No description provided for @adminBrandingSplashDeleted.
  ///
  /// In en, this message translates to:
  /// **'Splashscreen removed'**
  String get adminBrandingSplashDeleted;

  /// No description provided for @adminBrandingNoSplash.
  ///
  /// In en, this message translates to:
  /// **'No custom splashscreen'**
  String get adminBrandingNoSplash;

  /// No description provided for @adminPlaybackHwAccel.
  ///
  /// In en, this message translates to:
  /// **'Hardware Acceleration'**
  String get adminPlaybackHwAccel;

  /// No description provided for @adminPlaybackHwAccelLabel.
  ///
  /// In en, this message translates to:
  /// **'Hardware acceleration'**
  String get adminPlaybackHwAccelLabel;

  /// No description provided for @adminPlaybackEnableHwEncoding.
  ///
  /// In en, this message translates to:
  /// **'Enable hardware encoding'**
  String get adminPlaybackEnableHwEncoding;

  /// No description provided for @adminPlaybackEnableHwDecoding.
  ///
  /// In en, this message translates to:
  /// **'Enable hardware decoding for:'**
  String get adminPlaybackEnableHwDecoding;

  /// No description provided for @adminPlaybackQsvDevice.
  ///
  /// In en, this message translates to:
  /// **'QSV device'**
  String get adminPlaybackQsvDevice;

  /// No description provided for @adminPlaybackEnhancedNvdec.
  ///
  /// In en, this message translates to:
  /// **'Enable enhanced NVDEC decoder'**
  String get adminPlaybackEnhancedNvdec;

  /// No description provided for @adminPlaybackPreferNativeDecoder.
  ///
  /// In en, this message translates to:
  /// **'Prefer system native hardware decoder'**
  String get adminPlaybackPreferNativeDecoder;

  /// No description provided for @adminPlaybackColorDepth.
  ///
  /// In en, this message translates to:
  /// **'Hardware decoding color depth'**
  String get adminPlaybackColorDepth;

  /// No description provided for @adminPlaybackColorDepth10Hevc.
  ///
  /// In en, this message translates to:
  /// **'10-bit HEVC decoding'**
  String get adminPlaybackColorDepth10Hevc;

  /// No description provided for @adminPlaybackColorDepth10Vp9.
  ///
  /// In en, this message translates to:
  /// **'10-bit VP9 decoding'**
  String get adminPlaybackColorDepth10Vp9;

  /// No description provided for @adminPlaybackColorDepth10HevcRext.
  ///
  /// In en, this message translates to:
  /// **'HEVC RExt 8/10-bit decoding'**
  String get adminPlaybackColorDepth10HevcRext;

  /// No description provided for @adminPlaybackColorDepth12HevcRext.
  ///
  /// In en, this message translates to:
  /// **'HEVC RExt 12-bit decoding'**
  String get adminPlaybackColorDepth12HevcRext;

  /// No description provided for @adminPlaybackHwEncodingSection.
  ///
  /// In en, this message translates to:
  /// **'Hardware encoding'**
  String get adminPlaybackHwEncodingSection;

  /// No description provided for @adminPlaybackAllowHevcEncoding.
  ///
  /// In en, this message translates to:
  /// **'Allow HEVC encoding'**
  String get adminPlaybackAllowHevcEncoding;

  /// No description provided for @adminPlaybackAllowAv1Encoding.
  ///
  /// In en, this message translates to:
  /// **'Allow AV1 encoding'**
  String get adminPlaybackAllowAv1Encoding;

  /// No description provided for @adminPlaybackIntelLowPowerH264.
  ///
  /// In en, this message translates to:
  /// **'Enable Intel low-power H.264 encoder'**
  String get adminPlaybackIntelLowPowerH264;

  /// No description provided for @adminPlaybackIntelLowPowerHevc.
  ///
  /// In en, this message translates to:
  /// **'Enable Intel low-power HEVC encoder'**
  String get adminPlaybackIntelLowPowerHevc;

  /// No description provided for @adminPlaybackToneMapping.
  ///
  /// In en, this message translates to:
  /// **'Tone Mapping'**
  String get adminPlaybackToneMapping;

  /// No description provided for @adminPlaybackEnableTonemapping.
  ///
  /// In en, this message translates to:
  /// **'Enable tone mapping'**
  String get adminPlaybackEnableTonemapping;

  /// No description provided for @adminPlaybackEnableVppTonemapping.
  ///
  /// In en, this message translates to:
  /// **'Enable VPP tone mapping'**
  String get adminPlaybackEnableVppTonemapping;

  /// No description provided for @adminPlaybackEnableVtTonemapping.
  ///
  /// In en, this message translates to:
  /// **'Enable VideoToolbox tone mapping'**
  String get adminPlaybackEnableVtTonemapping;

  /// No description provided for @adminPlaybackTonemappingAlgorithm.
  ///
  /// In en, this message translates to:
  /// **'Tone mapping algorithm'**
  String get adminPlaybackTonemappingAlgorithm;

  /// No description provided for @adminPlaybackTonemappingMode.
  ///
  /// In en, this message translates to:
  /// **'Tone mapping mode'**
  String get adminPlaybackTonemappingMode;

  /// No description provided for @adminPlaybackTonemappingRange.
  ///
  /// In en, this message translates to:
  /// **'Tone mapping range'**
  String get adminPlaybackTonemappingRange;

  /// No description provided for @adminPlaybackTonemappingDesat.
  ///
  /// In en, this message translates to:
  /// **'Tone mapping desaturation'**
  String get adminPlaybackTonemappingDesat;

  /// No description provided for @adminPlaybackTonemappingPeak.
  ///
  /// In en, this message translates to:
  /// **'Tone mapping peak'**
  String get adminPlaybackTonemappingPeak;

  /// No description provided for @adminPlaybackTonemappingParam.
  ///
  /// In en, this message translates to:
  /// **'Tone mapping parameter'**
  String get adminPlaybackTonemappingParam;

  /// No description provided for @adminPlaybackVppTonemappingBrightness.
  ///
  /// In en, this message translates to:
  /// **'VPP tone mapping brightness'**
  String get adminPlaybackVppTonemappingBrightness;

  /// No description provided for @adminPlaybackVppTonemappingContrast.
  ///
  /// In en, this message translates to:
  /// **'VPP tone mapping contrast'**
  String get adminPlaybackVppTonemappingContrast;

  /// No description provided for @adminPlaybackPresetsQuality.
  ///
  /// In en, this message translates to:
  /// **'Presets & Quality'**
  String get adminPlaybackPresetsQuality;

  /// No description provided for @adminPlaybackEncoderPreset.
  ///
  /// In en, this message translates to:
  /// **'Encoder preset'**
  String get adminPlaybackEncoderPreset;

  /// No description provided for @adminPlaybackH264Crf.
  ///
  /// In en, this message translates to:
  /// **'H.264 encoding CRF'**
  String get adminPlaybackH264Crf;

  /// No description provided for @adminPlaybackH265Crf.
  ///
  /// In en, this message translates to:
  /// **'H.265 (HEVC) encoding CRF'**
  String get adminPlaybackH265Crf;

  /// No description provided for @adminPlaybackDeinterlaceMethod.
  ///
  /// In en, this message translates to:
  /// **'Deinterlace method'**
  String get adminPlaybackDeinterlaceMethod;

  /// No description provided for @adminPlaybackDeinterlaceDoubleRate.
  ///
  /// In en, this message translates to:
  /// **'Double the frame rate when deinterlacing'**
  String get adminPlaybackDeinterlaceDoubleRate;

  /// No description provided for @adminPlaybackAudioSection.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get adminPlaybackAudioSection;

  /// No description provided for @adminPlaybackEnableAudioVbr.
  ///
  /// In en, this message translates to:
  /// **'Enable audio VBR encoding'**
  String get adminPlaybackEnableAudioVbr;

  /// No description provided for @adminPlaybackDownmixBoost.
  ///
  /// In en, this message translates to:
  /// **'Audio downmix boost'**
  String get adminPlaybackDownmixBoost;

  /// No description provided for @adminPlaybackDownmixAlgorithm.
  ///
  /// In en, this message translates to:
  /// **'Stereo downmix algorithm'**
  String get adminPlaybackDownmixAlgorithm;

  /// No description provided for @adminPlaybackMaxMuxingQueue.
  ///
  /// In en, this message translates to:
  /// **'Max muxing queue size'**
  String get adminPlaybackMaxMuxingQueue;

  /// No description provided for @adminPlaybackAutoOption.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get adminPlaybackAutoOption;

  /// No description provided for @adminPlaybackEncoding.
  ///
  /// In en, this message translates to:
  /// **'Encoding'**
  String get adminPlaybackEncoding;

  /// No description provided for @adminPlaybackEncodingThreads.
  ///
  /// In en, this message translates to:
  /// **'Encoding threads'**
  String get adminPlaybackEncodingThreads;

  /// No description provided for @adminPlaybackFallbackFont.
  ///
  /// In en, this message translates to:
  /// **'Enable fallback font'**
  String get adminPlaybackFallbackFont;

  /// No description provided for @adminPlaybackFallbackFontPath.
  ///
  /// In en, this message translates to:
  /// **'Fallback font path'**
  String get adminPlaybackFallbackFontPath;

  /// No description provided for @adminPlaybackStreaming.
  ///
  /// In en, this message translates to:
  /// **'Streaming'**
  String get adminPlaybackStreaming;

  /// No description provided for @adminResumeVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get adminResumeVideo;

  /// No description provided for @adminResumeAudiobooks.
  ///
  /// In en, this message translates to:
  /// **'Audiobooks'**
  String get adminResumeAudiobooks;

  /// No description provided for @adminResumeMinAudiobookPct.
  ///
  /// In en, this message translates to:
  /// **'Minimum audiobook resume percentage'**
  String get adminResumeMinAudiobookPct;

  /// No description provided for @adminResumeMaxAudiobookPct.
  ///
  /// In en, this message translates to:
  /// **'Maximum audiobook resume percentage'**
  String get adminResumeMaxAudiobookPct;

  /// No description provided for @adminStreamingBitrateLimit.
  ///
  /// In en, this message translates to:
  /// **'Remote client bitrate limit (Mbps)'**
  String get adminStreamingBitrateLimit;

  /// No description provided for @adminStreamingBitrateLimitHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty or 0 for unlimited'**
  String get adminStreamingBitrateLimitHint;

  /// No description provided for @adminTrickplayHwAccel.
  ///
  /// In en, this message translates to:
  /// **'Enable hardware acceleration'**
  String get adminTrickplayHwAccel;

  /// No description provided for @adminTrickplayHwEncoding.
  ///
  /// In en, this message translates to:
  /// **'Enable hardware encoding'**
  String get adminTrickplayHwEncoding;

  /// No description provided for @adminTrickplayKeyFrameOnly.
  ///
  /// In en, this message translates to:
  /// **'Enable key frame only extraction'**
  String get adminTrickplayKeyFrameOnly;

  /// No description provided for @adminTrickplayKeyFrameOnlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Faster but lower accuracy'**
  String get adminTrickplayKeyFrameOnlySubtitle;

  /// No description provided for @adminTrickplayNonBlocking.
  ///
  /// In en, this message translates to:
  /// **'Non-Blocking'**
  String get adminTrickplayNonBlocking;

  /// No description provided for @adminTrickplayBlocking.
  ///
  /// In en, this message translates to:
  /// **'Blocking'**
  String get adminTrickplayBlocking;

  /// No description provided for @adminTrickplayPriorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get adminTrickplayPriorityHigh;

  /// No description provided for @adminTrickplayPriorityAboveNormal.
  ///
  /// In en, this message translates to:
  /// **'Above Normal'**
  String get adminTrickplayPriorityAboveNormal;

  /// No description provided for @adminTrickplayPriorityNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get adminTrickplayPriorityNormal;

  /// No description provided for @adminTrickplayPriorityBelowNormal.
  ///
  /// In en, this message translates to:
  /// **'Below Normal'**
  String get adminTrickplayPriorityBelowNormal;

  /// No description provided for @adminTrickplayPriorityIdle.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get adminTrickplayPriorityIdle;

  /// No description provided for @adminTrickplayImageSettings.
  ///
  /// In en, this message translates to:
  /// **'Image Settings'**
  String get adminTrickplayImageSettings;

  /// No description provided for @adminTrickplayInterval.
  ///
  /// In en, this message translates to:
  /// **'Interval (ms)'**
  String get adminTrickplayInterval;

  /// No description provided for @adminTrickplayIntervalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How often to capture frames'**
  String get adminTrickplayIntervalSubtitle;

  /// No description provided for @adminTrickplayWidthResolutionsHint.
  ///
  /// In en, this message translates to:
  /// **'Comma-separated pixel widths (e.g. 320)'**
  String get adminTrickplayWidthResolutionsHint;

  /// No description provided for @adminTrickplayQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get adminTrickplayQuality;

  /// No description provided for @adminTrickplayQScale.
  ///
  /// In en, this message translates to:
  /// **'Quality scale'**
  String get adminTrickplayQScale;

  /// No description provided for @adminTrickplayQScaleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lower values = better quality, larger files'**
  String get adminTrickplayQScaleSubtitle;

  /// No description provided for @adminTrickplayJpegQuality.
  ///
  /// In en, this message translates to:
  /// **'JPEG quality'**
  String get adminTrickplayJpegQuality;

  /// No description provided for @adminTrickplayProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get adminTrickplayProcessing;

  /// No description provided for @adminTasksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No scheduled tasks found'**
  String get adminTasksEmpty;

  /// No description provided for @adminTasksNoFilterMatch.
  ///
  /// In en, this message translates to:
  /// **'No tasks match the current filter'**
  String get adminTasksNoFilterMatch;

  /// No description provided for @adminTaskCancelling.
  ///
  /// In en, this message translates to:
  /// **'Cancelling...'**
  String get adminTaskCancelling;

  /// No description provided for @adminTaskRunning.
  ///
  /// In en, this message translates to:
  /// **'Running...'**
  String get adminTaskRunning;

  /// No description provided for @adminTaskNeverRun.
  ///
  /// In en, this message translates to:
  /// **'Never run'**
  String get adminTaskNeverRun;

  /// No description provided for @adminTaskStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get adminTaskStop;

  /// No description provided for @adminRunningTasks.
  ///
  /// In en, this message translates to:
  /// **'Running Tasks'**
  String get adminRunningTasks;

  /// No description provided for @adminTaskRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get adminTaskRun;

  /// No description provided for @adminTaskDetailLastExecution.
  ///
  /// In en, this message translates to:
  /// **'Last Execution'**
  String get adminTaskDetailLastExecution;

  /// No description provided for @adminTaskDetailStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get adminTaskDetailStarted;

  /// No description provided for @adminTaskDetailEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get adminTaskDetailEnded;

  /// No description provided for @adminTaskDetailDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get adminTaskDetailDuration;

  /// No description provided for @adminTaskDetailErrorLabel.
  ///
  /// In en, this message translates to:
  /// **'Error:'**
  String get adminTaskDetailErrorLabel;

  /// No description provided for @adminTaskTriggerDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily at {time}'**
  String adminTaskTriggerDaily(String time);

  /// No description provided for @adminTaskTriggerWeekly.
  ///
  /// In en, this message translates to:
  /// **'Every {day} at {time}'**
  String adminTaskTriggerWeekly(String day, String time);

  /// No description provided for @adminTaskTriggerInterval.
  ///
  /// In en, this message translates to:
  /// **'Every {duration}'**
  String adminTaskTriggerInterval(String duration);

  /// No description provided for @adminTaskTriggerStartup.
  ///
  /// In en, this message translates to:
  /// **'On application startup'**
  String get adminTaskTriggerStartup;

  /// No description provided for @adminTaskTriggerTypeDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get adminTaskTriggerTypeDaily;

  /// No description provided for @adminTaskTriggerTypeWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get adminTaskTriggerTypeWeekly;

  /// No description provided for @adminTaskTriggerTypeInterval.
  ///
  /// In en, this message translates to:
  /// **'On an interval'**
  String get adminTaskTriggerTypeInterval;

  /// No description provided for @adminTaskTriggerIntervalLabel.
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get adminTaskTriggerIntervalLabel;

  /// No description provided for @adminTaskTriggerEveryHour.
  ///
  /// In en, this message translates to:
  /// **'Every hour'**
  String get adminTaskTriggerEveryHour;

  /// No description provided for @adminTaskTriggerEvery6Hours.
  ///
  /// In en, this message translates to:
  /// **'Every 6 hours'**
  String get adminTaskTriggerEvery6Hours;

  /// No description provided for @adminTaskTriggerEvery12Hours.
  ///
  /// In en, this message translates to:
  /// **'Every 12 hours'**
  String get adminTaskTriggerEvery12Hours;

  /// No description provided for @adminTaskTriggerEvery24Hours.
  ///
  /// In en, this message translates to:
  /// **'Every 24 hours'**
  String get adminTaskTriggerEvery24Hours;

  /// No description provided for @adminTaskTriggerEvery2Days.
  ///
  /// In en, this message translates to:
  /// **'Every 2 days'**
  String get adminTaskTriggerEvery2Days;

  /// No description provided for @adminTaskTriggerHours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 hour} other{{count} hours}}'**
  String adminTaskTriggerHours(int count);

  /// No description provided for @adminTaskTriggerTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get adminTaskTriggerTime;

  /// No description provided for @adminTaskTriggerNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get adminTaskTriggerNoLimit;

  /// No description provided for @adminActivityJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get adminActivityJustNow;

  /// No description provided for @adminActivityLastHour.
  ///
  /// In en, this message translates to:
  /// **'Last hour'**
  String get adminActivityLastHour;

  /// No description provided for @adminActivityToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get adminActivityToday;

  /// No description provided for @adminActivityYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get adminActivityYesterday;

  /// No description provided for @adminActivityOlder.
  ///
  /// In en, this message translates to:
  /// **'Older'**
  String get adminActivityOlder;

  /// No description provided for @adminActivityDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String adminActivityDaysAgo(int days);

  /// No description provided for @adminActivityHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String adminActivityHoursAgo(int hours);

  /// No description provided for @adminActivityMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String adminActivityMinutesAgo(int minutes);

  /// No description provided for @adminActivityNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get adminActivityNow;

  /// No description provided for @adminActivityMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String adminActivityMinutesShort(int minutes);

  /// No description provided for @adminActivityHoursShort.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String adminActivityHoursShort(int hours);

  /// No description provided for @adminActivityDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{days}d'**
  String adminActivityDaysShort(int days);

  /// No description provided for @adminActivityDateShort.
  ///
  /// In en, this message translates to:
  /// **'{month}/{day}'**
  String adminActivityDateShort(int month, int day);

  /// No description provided for @adminTrickplayDescription.
  ///
  /// In en, this message translates to:
  /// **'Configure trickplay image generation for seek preview thumbnails.'**
  String get adminTrickplayDescription;

  /// No description provided for @adminNetworkingPublicHttpsPort.
  ///
  /// In en, this message translates to:
  /// **'Public HTTPS port'**
  String get adminNetworkingPublicHttpsPort;

  /// No description provided for @adminNetworkingBaseUrl.
  ///
  /// In en, this message translates to:
  /// **'Base URL'**
  String get adminNetworkingBaseUrl;

  /// No description provided for @adminNetworkingBaseUrlHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. /jellyfin'**
  String get adminNetworkingBaseUrlHint;

  /// No description provided for @adminNetworkingHttps.
  ///
  /// In en, this message translates to:
  /// **'HTTPS'**
  String get adminNetworkingHttps;

  /// No description provided for @adminNetworkingPublicHttpPort.
  ///
  /// In en, this message translates to:
  /// **'Public HTTP port'**
  String get adminNetworkingPublicHttpPort;

  /// No description provided for @adminNetworkingRequireHttps.
  ///
  /// In en, this message translates to:
  /// **'Require HTTPS'**
  String get adminNetworkingRequireHttps;

  /// No description provided for @adminNetworkingRequireHttpsHint.
  ///
  /// In en, this message translates to:
  /// **'Redirect all remote requests to HTTPS. Has no effect if the server has no valid certificate.'**
  String get adminNetworkingRequireHttpsHint;

  /// No description provided for @adminNetworkingCertPassword.
  ///
  /// In en, this message translates to:
  /// **'Certificate password'**
  String get adminNetworkingCertPassword;

  /// No description provided for @adminNetworkingIpSettings.
  ///
  /// In en, this message translates to:
  /// **'IP Settings'**
  String get adminNetworkingIpSettings;

  /// No description provided for @adminNetworkingEnableIpv4.
  ///
  /// In en, this message translates to:
  /// **'Enable IPv4'**
  String get adminNetworkingEnableIpv4;

  /// No description provided for @adminNetworkingEnableIpv6.
  ///
  /// In en, this message translates to:
  /// **'Enable IPv6'**
  String get adminNetworkingEnableIpv6;

  /// No description provided for @adminNetworkingAutoDiscovery.
  ///
  /// In en, this message translates to:
  /// **'Enable automatic port mapping'**
  String get adminNetworkingAutoDiscovery;

  /// No description provided for @adminNetworkingLocalSubnets.
  ///
  /// In en, this message translates to:
  /// **'LAN networks'**
  String get adminNetworkingLocalSubnets;

  /// No description provided for @adminNetworkingLocalSubnetsHint.
  ///
  /// In en, this message translates to:
  /// **'Comma or line separated list of IP addresses or CIDR subnets treated as being on the local network.'**
  String get adminNetworkingLocalSubnetsHint;

  /// No description provided for @adminNetworkingPublishedUris.
  ///
  /// In en, this message translates to:
  /// **'Published server URIs'**
  String get adminNetworkingPublishedUris;

  /// No description provided for @adminNetworkingPublishedUriHint.
  ///
  /// In en, this message translates to:
  /// **'Map a subnet or address to a published URL, e.g. all=https://example.com'**
  String get adminNetworkingPublishedUriHint;

  /// No description provided for @adminNetworkingCertPath.
  ///
  /// In en, this message translates to:
  /// **'Certificate path'**
  String get adminNetworkingCertPath;

  /// No description provided for @adminNetworkingRemoteIpFilter.
  ///
  /// In en, this message translates to:
  /// **'Remote IP Filter'**
  String get adminNetworkingRemoteIpFilter;

  /// No description provided for @adminNetworkingRemoteIpFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Remote IP filter'**
  String get adminNetworkingRemoteIpFilterLabel;

  /// No description provided for @adminPlaybackVaapiDevice.
  ///
  /// In en, this message translates to:
  /// **'VA-API device'**
  String get adminPlaybackVaapiDevice;

  /// No description provided for @adminPlaybackAutomatic.
  ///
  /// In en, this message translates to:
  /// **'0 = automatic'**
  String get adminPlaybackAutomatic;

  /// No description provided for @adminPlaybackTranscodeTempPath.
  ///
  /// In en, this message translates to:
  /// **'Transcoding temp path'**
  String get adminPlaybackTranscodeTempPath;

  /// No description provided for @adminPlaybackSegmentDeletion.
  ///
  /// In en, this message translates to:
  /// **'Allow segment deletion'**
  String get adminPlaybackSegmentDeletion;

  /// No description provided for @adminPlaybackSegmentKeep.
  ///
  /// In en, this message translates to:
  /// **'Segment keep (seconds)'**
  String get adminPlaybackSegmentKeep;

  /// No description provided for @adminPlaybackThrottleBuffering.
  ///
  /// In en, this message translates to:
  /// **'Throttle buffering'**
  String get adminPlaybackThrottleBuffering;

  /// No description provided for @adminPlaybackThrottleDelay.
  ///
  /// In en, this message translates to:
  /// **'Throttle delay (seconds)'**
  String get adminPlaybackThrottleDelay;

  /// No description provided for @adminPlaybackEnableSubtitleExtraction.
  ///
  /// In en, this message translates to:
  /// **'Allow subtitle extraction on the fly'**
  String get adminPlaybackEnableSubtitleExtraction;

  /// No description provided for @adminResumeMinPct.
  ///
  /// In en, this message translates to:
  /// **'Minimum resume percentage'**
  String get adminResumeMinPct;

  /// No description provided for @adminResumeMinPctSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Content must be played past this percentage to save progress'**
  String get adminResumeMinPctSubtitle;

  /// No description provided for @adminResumeMaxPct.
  ///
  /// In en, this message translates to:
  /// **'Maximum resume percentage'**
  String get adminResumeMaxPct;

  /// No description provided for @adminResumeMaxPctSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Content is considered fully played after this percentage'**
  String get adminResumeMaxPctSubtitle;

  /// No description provided for @adminResumeMinDuration.
  ///
  /// In en, this message translates to:
  /// **'Minimum resume duration (seconds)'**
  String get adminResumeMinDuration;

  /// No description provided for @adminResumeMinDurationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Items shorter than this are not resumable'**
  String get adminResumeMinDurationSubtitle;

  /// No description provided for @adminTrickplayScanBehavior.
  ///
  /// In en, this message translates to:
  /// **'Scan behavior'**
  String get adminTrickplayScanBehavior;

  /// No description provided for @adminTrickplayProcessPriority.
  ///
  /// In en, this message translates to:
  /// **'Process priority'**
  String get adminTrickplayProcessPriority;

  /// No description provided for @adminTrickplayTileWidth.
  ///
  /// In en, this message translates to:
  /// **'Tile width'**
  String get adminTrickplayTileWidth;

  /// No description provided for @adminTrickplayTileHeight.
  ///
  /// In en, this message translates to:
  /// **'Tile height'**
  String get adminTrickplayTileHeight;

  /// No description provided for @adminTrickplayProcessThreads.
  ///
  /// In en, this message translates to:
  /// **'Process threads'**
  String get adminTrickplayProcessThreads;

  /// No description provided for @adminTrickplayWidthResolutions.
  ///
  /// In en, this message translates to:
  /// **'Width resolutions'**
  String get adminTrickplayWidthResolutions;

  /// No description provided for @adminMetadataDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get adminMetadataDefault;

  /// No description provided for @adminMetadataContentTypeUpdated.
  ///
  /// In en, this message translates to:
  /// **'Content type updated'**
  String get adminMetadataContentTypeUpdated;

  /// No description provided for @adminMetadataContentTypeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update content type: {error}'**
  String adminMetadataContentTypeFailed(String error);

  /// No description provided for @adminGeneralSlowResponseThreshold.
  ///
  /// In en, this message translates to:
  /// **'Slow response threshold (ms)'**
  String get adminGeneralSlowResponseThreshold;

  /// No description provided for @adminGeneralEnableSlowResponse.
  ///
  /// In en, this message translates to:
  /// **'Enable slow response warnings'**
  String get adminGeneralEnableSlowResponse;

  /// No description provided for @adminGeneralQuickConnect.
  ///
  /// In en, this message translates to:
  /// **'Enable Quick Connect'**
  String get adminGeneralQuickConnect;

  /// No description provided for @adminGeneralSectionServer.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get adminGeneralSectionServer;

  /// No description provided for @adminGeneralSectionMetadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get adminGeneralSectionMetadata;

  /// No description provided for @adminGeneralSectionPaths.
  ///
  /// In en, this message translates to:
  /// **'Paths'**
  String get adminGeneralSectionPaths;

  /// No description provided for @adminGeneralSectionPerformance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get adminGeneralSectionPerformance;

  /// No description provided for @adminGeneralCachePath.
  ///
  /// In en, this message translates to:
  /// **'Cache path'**
  String get adminGeneralCachePath;

  /// No description provided for @adminGeneralMetadataPath.
  ///
  /// In en, this message translates to:
  /// **'Metadata path'**
  String get adminGeneralMetadataPath;

  /// No description provided for @adminGeneralServerName.
  ///
  /// In en, this message translates to:
  /// **'Server name'**
  String get adminGeneralServerName;

  /// No description provided for @adminGeneralDisplayLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred display language'**
  String get adminGeneralDisplayLanguage;

  /// No description provided for @adminSettingsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load settings'**
  String get adminSettingsLoadFailed;

  /// No description provided for @adminDiscover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get adminDiscover;

  /// No description provided for @adminChannelMappingsUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update mappings: {error}'**
  String adminChannelMappingsUpdateFailed(String error);

  /// No description provided for @adminTimeLimitDuration.
  ///
  /// In en, this message translates to:
  /// **'Time limit: {duration}'**
  String adminTimeLimitDuration(String duration);

  /// No description provided for @folders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get folders;

  /// No description provided for @libraries.
  ///
  /// In en, this message translates to:
  /// **'Libraries'**
  String get libraries;

  /// No description provided for @syncPlay.
  ///
  /// In en, this message translates to:
  /// **'Watch Together'**
  String get syncPlay;

  /// No description provided for @syncPlayDisabledTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch Together is off'**
  String get syncPlayDisabledTitle;

  /// No description provided for @syncPlayDisabledMessage.
  ///
  /// In en, this message translates to:
  /// **'Turn on Watch Together in Settings to watch in step with others.'**
  String get syncPlayDisabledMessage;

  /// No description provided for @syncPlayServerUnsupportedTitle.
  ///
  /// In en, this message translates to:
  /// **'Server unsupported'**
  String get syncPlayServerUnsupportedTitle;

  /// No description provided for @syncPlayServerUnsupportedMessage.
  ///
  /// In en, this message translates to:
  /// **'Watch Together isn\'t available on this server.'**
  String get syncPlayServerUnsupportedMessage;

  /// No description provided for @syncPlayGroupFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Watch Together group'**
  String get syncPlayGroupFallbackName;

  /// No description provided for @syncPlayGroupTooltip.
  ///
  /// In en, this message translates to:
  /// **'Watch Together group'**
  String get syncPlayGroupTooltip;

  /// Participant count label shown in SyncPlay UI
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {# participant} other {# participants}}'**
  String syncPlayParticipantCount(int count);

  /// No description provided for @syncPlayIgnoreWait.
  ///
  /// In en, this message translates to:
  /// **'Ignore wait'**
  String get syncPlayIgnoreWait;

  /// No description provided for @syncPlayIgnoreWaitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t hold the group up while this device buffers'**
  String get syncPlayIgnoreWaitSubtitle;

  /// No description provided for @syncPlayContinueLocallyNoWait.
  ///
  /// In en, this message translates to:
  /// **'Continue locally without waiting for slow members'**
  String get syncPlayContinueLocallyNoWait;

  /// No description provided for @syncPlayRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get syncPlayRepeat;

  /// No description provided for @syncPlayRepeatOne.
  ///
  /// In en, this message translates to:
  /// **'One'**
  String get syncPlayRepeatOne;

  /// No description provided for @syncPlayShuffleModeShuffled.
  ///
  /// In en, this message translates to:
  /// **'Shuffled'**
  String get syncPlayShuffleModeShuffled;

  /// No description provided for @syncPlayShuffleModeSorted.
  ///
  /// In en, this message translates to:
  /// **'Sorted'**
  String get syncPlayShuffleModeSorted;

  /// No description provided for @syncPlaySyncCurrentQueue.
  ///
  /// In en, this message translates to:
  /// **'Sync current playback queue'**
  String get syncPlaySyncCurrentQueue;

  /// No description provided for @syncPlaySyncCurrentQueueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Replace the group queue with what is playing locally'**
  String get syncPlaySyncCurrentQueueSubtitle;

  /// No description provided for @syncPlayLeaveGroup.
  ///
  /// In en, this message translates to:
  /// **'Leave group'**
  String get syncPlayLeaveGroup;

  /// No description provided for @syncPlayGroupQueue.
  ///
  /// In en, this message translates to:
  /// **'Group queue'**
  String get syncPlayGroupQueue;

  /// Fallback title for SyncPlay queue item when media title is unavailable
  ///
  /// In en, this message translates to:
  /// **'Item {index}'**
  String syncPlayQueueItemFallback(int index);

  /// No description provided for @syncPlayPlayNow.
  ///
  /// In en, this message translates to:
  /// **'Play now'**
  String get syncPlayPlayNow;

  /// No description provided for @syncPlayCreateNewGroup.
  ///
  /// In en, this message translates to:
  /// **'Create a new group'**
  String get syncPlayCreateNewGroup;

  /// No description provided for @syncPlayGroupName.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get syncPlayGroupName;

  /// No description provided for @syncPlayDefaultGroupName.
  ///
  /// In en, this message translates to:
  /// **'My Watch Together group'**
  String get syncPlayDefaultGroupName;

  /// No description provided for @syncPlayCreateGroup.
  ///
  /// In en, this message translates to:
  /// **'Create group'**
  String get syncPlayCreateGroup;

  /// No description provided for @syncPlayAvailableGroups.
  ///
  /// In en, this message translates to:
  /// **'Available groups'**
  String get syncPlayAvailableGroups;

  /// No description provided for @syncPlayNoGroupsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No groups available'**
  String get syncPlayNoGroupsAvailable;

  /// No description provided for @syncPlayJoinGroupQuestion.
  ///
  /// In en, this message translates to:
  /// **'Join this Watch Together group?'**
  String get syncPlayJoinGroupQuestion;

  /// No description provided for @syncPlayJoinGroupWarning.
  ///
  /// In en, this message translates to:
  /// **'Joining a Watch Together group may replace what you have queued to play. Continue?'**
  String get syncPlayJoinGroupWarning;

  /// No description provided for @syncPlayJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get syncPlayJoin;

  /// No description provided for @syncPlayStateIdle.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get syncPlayStateIdle;

  /// No description provided for @syncPlayStateWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get syncPlayStateWaiting;

  /// No description provided for @syncPlayStatePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get syncPlayStatePaused;

  /// No description provided for @syncPlayStatePlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get syncPlayStatePlaying;

  /// Snackbar message when a user joins a SyncPlay group
  ///
  /// In en, this message translates to:
  /// **'{userName} joined the Watch Together group'**
  String syncPlayUserJoinedGroup(String userName);

  /// Snackbar message when a user leaves a SyncPlay group
  ///
  /// In en, this message translates to:
  /// **'{userName} left the Watch Together group'**
  String syncPlayUserLeftGroup(String userName);

  /// No description provided for @syncPlayAccessDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch Together can\'t play this'**
  String get syncPlayAccessDeniedTitle;

  /// No description provided for @syncPlayAccessDeniedMessage.
  ///
  /// In en, this message translates to:
  /// **'You can\'t see one or more items in this Watch Together group. Ask the person who started the group to check who can see them, or choose something else to play.'**
  String get syncPlayAccessDeniedMessage;

  /// Snackbar message shown when starting playback in a SyncPlay group
  ///
  /// In en, this message translates to:
  /// **'Syncing playback to {groupName}'**
  String syncPlaySyncingPlaybackToGroup(String groupName);

  /// No description provided for @voiceSearchUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice search is unavailable.'**
  String get voiceSearchUnavailable;

  /// No description provided for @dolbyVisionDirectPlayFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'This Video Didn\'t Start'**
  String get dolbyVisionDirectPlayFailedTitle;

  /// No description provided for @dolbyVisionDirectPlayFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'This Dolby Vision video didn\'t start on this device. Try again with a version made for this device?'**
  String get dolbyVisionDirectPlayFailedMessage;

  /// No description provided for @retryWithTranscode.
  ///
  /// In en, this message translates to:
  /// **'Play compatible version'**
  String get retryWithTranscode;

  /// No description provided for @dolbyVisionNotSupportedTitle.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision Not Supported'**
  String get dolbyVisionNotSupportedTitle;

  /// No description provided for @dolbyVisionNotSupportedMessage.
  ///
  /// In en, this message translates to:
  /// **'This device can\'t show Dolby Vision directly. Play it in HDR10 instead, or play a version made for this device.'**
  String get dolbyVisionNotSupportedMessage;

  /// No description provided for @rememberMyChoice.
  ///
  /// In en, this message translates to:
  /// **'Remember my choice'**
  String get rememberMyChoice;

  /// No description provided for @playHdr10Fallback.
  ///
  /// In en, this message translates to:
  /// **'Play HDR10 fallback'**
  String get playHdr10Fallback;

  /// No description provided for @requestTranscode.
  ///
  /// In en, this message translates to:
  /// **'Play compatible version'**
  String get requestTranscode;

  /// Plural label for number of rows discovered in integration status
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {# row discovered} other {# rows discovered}}'**
  String integrationRowsDiscoveredCount(int count);

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @noItems.
  ///
  /// In en, this message translates to:
  /// **'No items'**
  String get noItems;

  /// No description provided for @switchUser.
  ///
  /// In en, this message translates to:
  /// **'Switch User'**
  String get switchUser;

  /// No description provided for @remoteControl.
  ///
  /// In en, this message translates to:
  /// **'Remote Control'**
  String get remoteControl;

  /// No description provided for @mediaBarLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading media bar...'**
  String get mediaBarLoading;

  /// No description provided for @mediaBarError.
  ///
  /// In en, this message translates to:
  /// **'Media bar failed to load'**
  String get mediaBarError;

  /// Home screen, the featured-titles area at the top, when its titles could not be fetched. A Retry button sits beside it. Standing rule 13: no error text, no component names (not 'media bar').
  ///
  /// In en, this message translates to:
  /// **'Featured titles couldn\'t be loaded.'**
  String get mediaBarCouldNotLoad;

  /// No description provided for @offlineServerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Connected to the internet, but the current server is unavailable.'**
  String get offlineServerUnavailable;

  /// No description provided for @offlineNoInternet.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Only downloaded content is available.'**
  String get offlineNoInternet;

  /// No description provided for @offlineFileNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'File not available'**
  String get offlineFileNotAvailable;

  /// No description provided for @offlineSwitchServer.
  ///
  /// In en, this message translates to:
  /// **'Switch Server'**
  String get offlineSwitchServer;

  /// No description provided for @offlineSavedMedia.
  ///
  /// In en, this message translates to:
  /// **'Saved Media'**
  String get offlineSavedMedia;

  /// No description provided for @offlineBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get offlineBannerTitle;

  /// No description provided for @offlineBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Showing your downloads'**
  String get offlineBannerSubtitle;

  /// No description provided for @offlineBannerAction.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get offlineBannerAction;

  /// Title of the floating pill shown when the television is online but cannot reach the household's shows. On TV the pill draws the title ONLY, because the subtitle is dropped there, so this single line is the whole message a household reads. Rule 13: never say 'server' here, and keep it to one short line, the pill clips at one line.
  ///
  /// In en, this message translates to:
  /// **'Your shows aren\'t available just now'**
  String get serverUnreachableBannerTitle;

  /// Second line of that pill on phone and tablet, which are the only platforms that can download. Dropped on TV. 'they' means the shows, not a machine: do not reword it back to naming a server.
  ///
  /// In en, this message translates to:
  /// **'Playing from downloads until they\'re back'**
  String get serverUnreachableBannerSubtitle;

  /// No description provided for @castGoogleCast.
  ///
  /// In en, this message translates to:
  /// **'Google Cast'**
  String get castGoogleCast;

  /// No description provided for @castAirPlay.
  ///
  /// In en, this message translates to:
  /// **'AirPlay'**
  String get castAirPlay;

  /// No description provided for @castDlna.
  ///
  /// In en, this message translates to:
  /// **'DLNA'**
  String get castDlna;

  /// No description provided for @castRemotePlayback.
  ///
  /// In en, this message translates to:
  /// **'Remote Playback'**
  String get castRemotePlayback;

  /// No description provided for @castControlFailed.
  ///
  /// In en, this message translates to:
  /// **'Cast control failed: {error}'**
  String castControlFailed(String error);

  /// No description provided for @castKindControls.
  ///
  /// In en, this message translates to:
  /// **'{kind} Controls'**
  String castKindControls(String kind);

  /// No description provided for @castDeviceVolume.
  ///
  /// In en, this message translates to:
  /// **'Device Volume'**
  String get castDeviceVolume;

  /// No description provided for @castVolumeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get castVolumeUnavailable;

  /// No description provided for @castStopKind.
  ///
  /// In en, this message translates to:
  /// **'Stop {kind}'**
  String castStopKind(String kind);

  /// No description provided for @audioLabel.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get audioLabel;

  /// No description provided for @subtitlesLabel.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get subtitlesLabel;

  /// No description provided for @pinConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get pinConfirmTitle;

  /// No description provided for @pinSetTitle.
  ///
  /// In en, this message translates to:
  /// **'Set PIN'**
  String get pinSetTitle;

  /// No description provided for @pinEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN'**
  String get pinEnterTitle;

  /// No description provided for @pinReenterToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your PIN to confirm'**
  String get pinReenterToConfirm;

  /// No description provided for @pinEnterNDigit.
  ///
  /// In en, this message translates to:
  /// **'Enter a {length}-digit PIN'**
  String pinEnterNDigit(int length);

  /// No description provided for @pinEnterYourNDigit.
  ///
  /// In en, this message translates to:
  /// **'Enter your {length}-digit PIN'**
  String pinEnterYourNDigit(int length);

  /// No description provided for @pinIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN'**
  String get pinIncorrect;

  /// Under the PIN pad after five wrong PINs in a row: the pad refuses every entry, the right one too, for 30 seconds or more, so the line says to wait rather than calling the PIN wrong.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong tries. Try again in a moment.'**
  String get pinTooManyTries;

  /// No description provided for @pinMismatch.
  ///
  /// In en, this message translates to:
  /// **'PINs do not match'**
  String get pinMismatch;

  /// No description provided for @pinForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN?'**
  String get pinForgot;

  /// No description provided for @pinClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get pinClear;

  /// No description provided for @pinBackspace.
  ///
  /// In en, this message translates to:
  /// **'Backspace'**
  String get pinBackspace;

  /// No description provided for @quickConnectAuthorized.
  ///
  /// In en, this message translates to:
  /// **'Quick Connect request authorized.'**
  String get quickConnectAuthorized;

  /// No description provided for @quickConnectInvalidOrExpired.
  ///
  /// In en, this message translates to:
  /// **'Quick Connect code is invalid or expired.'**
  String get quickConnectInvalidOrExpired;

  /// No description provided for @quickConnectNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Quick Connect is not supported on this server.'**
  String get quickConnectNotSupported;

  /// No description provided for @quickConnectAuthorizeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to authorize Quick Connect code.'**
  String get quickConnectAuthorizeFailed;

  /// No description provided for @quickConnectDisabled.
  ///
  /// In en, this message translates to:
  /// **'Quick Connect is disabled on this server.'**
  String get quickConnectDisabled;

  /// No description provided for @quickConnectForbidden.
  ///
  /// In en, this message translates to:
  /// **'Your account cannot authorize this Quick Connect request.'**
  String get quickConnectForbidden;

  /// No description provided for @quickConnectNotFound.
  ///
  /// In en, this message translates to:
  /// **'Quick Connect code was not found. Try a new code.'**
  String get quickConnectNotFound;

  /// No description provided for @quickConnectFailedWithMessage.
  ///
  /// In en, this message translates to:
  /// **'Quick Connect failed: {message}'**
  String quickConnectFailedWithMessage(String message);

  /// No description provided for @quickConnectEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter code'**
  String get quickConnectEnterCode;

  /// No description provided for @quickConnectAuthorize.
  ///
  /// In en, this message translates to:
  /// **'Authorize'**
  String get quickConnectAuthorize;

  /// No description provided for @remoteCommandFailed.
  ///
  /// In en, this message translates to:
  /// **'Command failed: {error}'**
  String remoteCommandFailed(String error);

  /// No description provided for @remoteControlTitle.
  ///
  /// In en, this message translates to:
  /// **'Remote Control'**
  String get remoteControlTitle;

  /// No description provided for @remoteFailedToLoadSessions.
  ///
  /// In en, this message translates to:
  /// **'Failed to load sessions'**
  String get remoteFailedToLoadSessions;

  /// No description provided for @remoteNoSessions.
  ///
  /// In en, this message translates to:
  /// **'No controllable sessions'**
  String get remoteNoSessions;

  /// No description provided for @remoteStartPlayback.
  ///
  /// In en, this message translates to:
  /// **'Start playback on another device'**
  String get remoteStartPlayback;

  /// No description provided for @unknownUser.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknownUser;

  /// No description provided for @unknownItem.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknownItem;

  /// No description provided for @remoteNothingPlaying.
  ///
  /// In en, this message translates to:
  /// **'Nothing playing on this session'**
  String get remoteNothingPlaying;

  /// No description provided for @castingStarted.
  ///
  /// In en, this message translates to:
  /// **'Casting started on selected device'**
  String get castingStarted;

  /// No description provided for @castingFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to start casting: {error}'**
  String castingFailed(String error);

  /// Snack bar when sending something to another screen (AirPlay, a DLNA renderer, another Jellyfin app) fails to start, or the other screen reports that it could not play it. Replaces castingFailed, which carried the failure's own text. Standing rule 13: no error text, no device protocol names.
  ///
  /// In en, this message translates to:
  /// **'Playing on the other device didn\'t work. Try again in a moment.'**
  String get castingDidNotWork;

  /// Snack bar when a play, pause, seek, stop or volume command sent to another screen (casting, or the Remote Control sheet driving another Jellyfin app) fails. Replaces castActionFailed, castControlFailed, failedToSetCastVolume and remoteCommandFailed, which carried the failure's own text. No error text.
  ///
  /// In en, this message translates to:
  /// **'The other device didn\'t respond. Try again in a moment.'**
  String get castDeviceDidNotRespond;

  /// No description provided for @noRemoteDevices.
  ///
  /// In en, this message translates to:
  /// **'No remote playback devices available.'**
  String get noRemoteDevices;

  /// No description provided for @noRemoteDevicesIos.
  ///
  /// In en, this message translates to:
  /// **'No remote playback devices available.\n\nOn iOS, AirPlay targets may be unavailable in the simulator.'**
  String get noRemoteDevicesIos;

  /// No description provided for @trackActionPlayNext.
  ///
  /// In en, this message translates to:
  /// **'Play Next'**
  String get trackActionPlayNext;

  /// No description provided for @trackActionAddToQueue.
  ///
  /// In en, this message translates to:
  /// **'Add to Queue'**
  String get trackActionAddToQueue;

  /// No description provided for @trackActionAddToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to Playlist'**
  String get trackActionAddToPlaylist;

  /// No description provided for @trackActionCancelDownload.
  ///
  /// In en, this message translates to:
  /// **'Cancel Download'**
  String get trackActionCancelDownload;

  /// No description provided for @trackActionDeleteFromPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Delete from Playlist'**
  String get trackActionDeleteFromPlaylist;

  /// No description provided for @trackActionMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move Up'**
  String get trackActionMoveUp;

  /// No description provided for @trackActionMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move Down'**
  String get trackActionMoveDown;

  /// No description provided for @trackActionRemoveFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from Favorites'**
  String get trackActionRemoveFromFavorites;

  /// No description provided for @trackActionAddToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get trackActionAddToFavorites;

  /// No description provided for @trackActionGoToAlbum.
  ///
  /// In en, this message translates to:
  /// **'Go to Album'**
  String get trackActionGoToAlbum;

  /// No description provided for @trackActionGoToArtist.
  ///
  /// In en, this message translates to:
  /// **'Go to Artist'**
  String get trackActionGoToArtist;

  /// No description provided for @trackActionDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading {name}...'**
  String trackActionDownloading(String name);

  /// No description provided for @trackActionDeletedFile.
  ///
  /// In en, this message translates to:
  /// **'Deleted downloaded file'**
  String get trackActionDeletedFile;

  /// No description provided for @trackActionDeleteFileFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete downloaded file'**
  String get trackActionDeleteFileFailed;

  /// No description provided for @shuffleBy.
  ///
  /// In en, this message translates to:
  /// **'Shuffle By'**
  String get shuffleBy;

  /// No description provided for @shuffleSelectLibrary.
  ///
  /// In en, this message translates to:
  /// **'Select Library'**
  String get shuffleSelectLibrary;

  /// No description provided for @shuffleSelectGenre.
  ///
  /// In en, this message translates to:
  /// **'Select Genre'**
  String get shuffleSelectGenre;

  /// No description provided for @shuffleLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get shuffleLibrary;

  /// No description provided for @shuffleGenre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get shuffleGenre;

  /// No description provided for @shuffleNoLibraries.
  ///
  /// In en, this message translates to:
  /// **'No compatible libraries available.'**
  String get shuffleNoLibraries;

  /// No description provided for @shuffleNoGenres.
  ///
  /// In en, this message translates to:
  /// **'No genres found for this shuffle mode.'**
  String get shuffleNoGenres;

  /// No description provided for @posterDisplayTitle.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get posterDisplayTitle;

  /// No description provided for @posterImageType.
  ///
  /// In en, this message translates to:
  /// **'Image Type'**
  String get posterImageType;

  /// No description provided for @imageTypePoster.
  ///
  /// In en, this message translates to:
  /// **'Poster'**
  String get imageTypePoster;

  /// No description provided for @imageTypeThumbnail.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail'**
  String get imageTypeThumbnail;

  /// No description provided for @imageTypeBanner.
  ///
  /// In en, this message translates to:
  /// **'Banner'**
  String get imageTypeBanner;

  /// No description provided for @playlistAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add to playlist'**
  String get playlistAddFailed;

  /// No description provided for @playlistCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create playlist'**
  String get playlistCreateFailed;

  /// No description provided for @playlistNew.
  ///
  /// In en, this message translates to:
  /// **'New Playlist'**
  String get playlistNew;

  /// No description provided for @playlistCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get playlistCreate;

  /// No description provided for @playlistCreateNew.
  ///
  /// In en, this message translates to:
  /// **'Create New Playlist'**
  String get playlistCreateNew;

  /// No description provided for @playlistNoneFound.
  ///
  /// In en, this message translates to:
  /// **'No playlists found'**
  String get playlistNoneFound;

  /// No description provided for @addToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to Playlist'**
  String get addToPlaylist;

  /// No description provided for @lyricsNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'No lyrics available'**
  String get lyricsNotAvailable;

  /// No description provided for @upNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get upNext;

  /// No description provided for @playNext.
  ///
  /// In en, this message translates to:
  /// **'Play Next'**
  String get playNext;

  /// No description provided for @stillWatchingContent.
  ///
  /// In en, this message translates to:
  /// **'Playback has been paused. Are you still watching?'**
  String get stillWatchingContent;

  /// No description provided for @stillWatchingStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stillWatchingStop;

  /// No description provided for @stillWatchingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get stillWatchingContinue;

  /// No description provided for @skipSegment.
  ///
  /// In en, this message translates to:
  /// **'Skip {segment}'**
  String skipSegment(String segment);

  /// No description provided for @liveTv.
  ///
  /// In en, this message translates to:
  /// **'Live TV'**
  String get liveTv;

  /// No description provided for @continueWatchingAndNextUp.
  ///
  /// In en, this message translates to:
  /// **'Continue Watching and Up next'**
  String get continueWatchingAndNextUp;

  /// No description provided for @downloadingBatchProgress.
  ///
  /// In en, this message translates to:
  /// **'Downloading {current}/{total}: {fileName}'**
  String downloadingBatchProgress(int current, int total, String fileName);

  /// No description provided for @downloadingFile.
  ///
  /// In en, this message translates to:
  /// **'Downloading {fileName}'**
  String downloadingFile(String fileName);

  /// No description provided for @nextEpisode.
  ///
  /// In en, this message translates to:
  /// **'Next Episode'**
  String get nextEpisode;

  /// No description provided for @moreFromThisSeason.
  ///
  /// In en, this message translates to:
  /// **'More From This Season'**
  String get moreFromThisSeason;

  /// Tooltip label for playback speed control in player
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get playerTooltipPlaybackSpeed;

  /// Tooltip label for active cast controls button in player
  ///
  /// In en, this message translates to:
  /// **'Cast controls'**
  String get playerTooltipCastControls;

  /// Tooltip label for playback quality/bitrate control in player
  ///
  /// In en, this message translates to:
  /// **'Bitrate'**
  String get playerTooltipPlaybackQuality;

  /// Tooltip label for entering fullscreen in player
  ///
  /// In en, this message translates to:
  /// **'Enter fullscreen'**
  String get playerTooltipEnterFullscreen;

  /// Tooltip label for exiting fullscreen in player
  ///
  /// In en, this message translates to:
  /// **'Exit fullscreen'**
  String get playerTooltipExitFullscreen;

  /// Tooltip label for enabling always-on-top in desktop player
  ///
  /// In en, this message translates to:
  /// **'Float on top'**
  String get playerTooltipFloatOnTop;

  /// Tooltip label for disabling always-on-top in desktop player
  ///
  /// In en, this message translates to:
  /// **'Disable float on top'**
  String get playerTooltipExitFloatOnTop;

  /// Tooltip label for locking landscape orientation in player
  ///
  /// In en, this message translates to:
  /// **'Lock landscape'**
  String get playerTooltipLockLandscape;

  /// Tooltip label for unlocking orientation lock in player
  ///
  /// In en, this message translates to:
  /// **'Allow rotation'**
  String get playerTooltipUnlockOrientation;

  /// Tooltip label for previous item control in player
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get playerTooltipPrevious;

  /// Tooltip label for seek back control in player
  ///
  /// In en, this message translates to:
  /// **'Seek back'**
  String get playerTooltipSeekBack;

  /// Tooltip label for seek forward control in player
  ///
  /// In en, this message translates to:
  /// **'Seek forward'**
  String get playerTooltipSeekForward;

  /// Context menu action to mark an item as watched
  ///
  /// In en, this message translates to:
  /// **'Mark as Watched'**
  String get contextMenuMarkWatched;

  /// Context menu action to mark an item as unwatched
  ///
  /// In en, this message translates to:
  /// **'Mark as Unwatched'**
  String get contextMenuMarkUnwatched;

  /// Context menu action to add an item to favorites
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get contextMenuAddToFavorites;

  /// Context menu action to remove an item from favorites
  ///
  /// In en, this message translates to:
  /// **'Remove from Favorites'**
  String get contextMenuRemoveFromFavorites;

  /// Context menu action to navigate to the parent series of an episode
  ///
  /// In en, this message translates to:
  /// **'Go to Series'**
  String get contextMenuGoToSeries;

  /// Context menu action to hide an item from the Continue Watching section
  ///
  /// In en, this message translates to:
  /// **'Hide from Continue Watching'**
  String get contextMenuHideFromContinueWatching;

  /// Context menu action to hide a show from the Next Up section
  ///
  /// In en, this message translates to:
  /// **'Hide from Up next'**
  String get contextMenuHideFromNextUp;

  /// Menu row that takes the selected item off Moon TV's Home. "Home" is the app's own first screen; never "Home Screen", which is the Apple TV's.
  ///
  /// In en, this message translates to:
  /// **'Remove from Home'**
  String get contextMenuRemoveFromHomeScreen;

  /// Context menu action to add an item to a collection
  ///
  /// In en, this message translates to:
  /// **'Add to Collection'**
  String get contextMenuAddToCollection;

  /// No description provided for @settingsAdministrationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Access the server administration panel'**
  String get settingsAdministrationSubtitle;

  /// No description provided for @settingsAccountSecurity.
  ///
  /// In en, this message translates to:
  /// **'Account & Security'**
  String get settingsAccountSecurity;

  /// No description provided for @settingsAccountSecuritySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Authentication, PIN code, and parental controls'**
  String get settingsAccountSecuritySubtitle;

  /// No description provided for @settingsPersonalization.
  ///
  /// In en, this message translates to:
  /// **'Personalization'**
  String get settingsPersonalization;

  /// No description provided for @settingsPersonalizationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Theme, navigation, home rows, and library visibility'**
  String get settingsPersonalizationSubtitle;

  /// No description provided for @settingsDynamicContent.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Content'**
  String get settingsDynamicContent;

  /// No description provided for @settingsDynamicContentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Media Bar and visual overlays'**
  String get settingsDynamicContentSubtitle;

  /// No description provided for @settingsPlaybackSyncplay.
  ///
  /// In en, this message translates to:
  /// **'Playback & Watch Together'**
  String get settingsPlaybackSyncplay;

  /// No description provided for @settingsPlaybackSyncplaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Audio/video settings, subtitles, downloads, and Watch Together'**
  String get settingsPlaybackSyncplaySubtitle;

  /// No description provided for @settingsIntegrationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Settings sync, Discover, ratings, and more'**
  String get settingsIntegrationsSubtitle;

  /// No description provided for @settingsAboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App version, legal information, and credits'**
  String get settingsAboutSubtitle;

  /// No description provided for @settingsAuthenticationSection.
  ///
  /// In en, this message translates to:
  /// **'AUTHENTICATION'**
  String get settingsAuthenticationSection;

  /// No description provided for @settingsSortServersBy.
  ///
  /// In en, this message translates to:
  /// **'Sort Servers By'**
  String get settingsSortServersBy;

  /// No description provided for @settingsLastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last Used'**
  String get settingsLastUsed;

  /// No description provided for @settingsAlphabetical.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical'**
  String get settingsAlphabetical;

  /// Section header for server connection settings
  ///
  /// In en, this message translates to:
  /// **'CONNECTION'**
  String get settingsConnectionSection;

  /// Setting to trust self-signed TLS certificates
  ///
  /// In en, this message translates to:
  /// **'Allow self-signed certificates'**
  String get settingsAllowSelfSignedCerts;

  /// Description for the allow self-signed certificates setting
  ///
  /// In en, this message translates to:
  /// **'Trust servers using self-signed or private-CA TLS certificates. Only enable for servers you control. This disables certificate validation for all connections.'**
  String get settingsAllowSelfSignedCertsSubtitle;

  /// Description for the allow self-signed certificates setting since the security review of 2026-11-17 (M2): only saved servers, each certificate remembered on first use. Replaces settingsAllowSelfSignedCertsSubtitle, which said it disabled checks for every connection.
  ///
  /// In en, this message translates to:
  /// **'Trust your own servers\' certificates. Moon TV remembers each server\'s certificate the first time it connects and asks you if it ever changes. Every other connection is still checked as usual.'**
  String get settingsAllowSelfSignedCertsPinnedSubtitle;

  /// Title of the prompt shown when a saved server with a self-signed certificate presents a different certificate from the one Moon TV remembered (security review 2026-11-17, M2).
  ///
  /// In en, this message translates to:
  /// **'This server\'s certificate has changed'**
  String get certificateChangedTitle;

  /// Body of the changed-certificate prompt. host is the server's host name or address.
  ///
  /// In en, this message translates to:
  /// **'Moon TV remembered the certificate {host} used before. It is now using a different one, so Moon TV has stopped connecting to it. If you replaced the certificate yourself, trust the new one. If you did not, someone may be pretending to be your server: choose Not now.'**
  String certificateChangedBody(String host);

  /// Button on the changed-certificate prompt that accepts the new certificate.
  ///
  /// In en, this message translates to:
  /// **'Trust the new certificate'**
  String get certificateChangedTrust;

  /// Button on the changed-certificate prompt that keeps refusing the new certificate.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get certificateChangedNotNow;

  /// No description provided for @settingsPrivacyAndSafetySection.
  ///
  /// In en, this message translates to:
  /// **'PRIVACY & SAFETY'**
  String get settingsPrivacyAndSafetySection;

  /// No description provided for @settingsBlockedRatings.
  ///
  /// In en, this message translates to:
  /// **'Blocked Ratings'**
  String get settingsBlockedRatings;

  /// No description provided for @settingsGeneralStyle.
  ///
  /// In en, this message translates to:
  /// **'General Style'**
  String get settingsGeneralStyle;

  /// No description provided for @settingsGeneralStyleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Theme accents, backdrops, and watched indicators'**
  String get settingsGeneralStyleSubtitle;

  /// No description provided for @settingsDetailsScreen.
  ///
  /// In en, this message translates to:
  /// **'Details Screen'**
  String get settingsDetailsScreen;

  /// No description provided for @settingsDetailsScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Style, background blur, and tab behavior'**
  String get settingsDetailsScreenSubtitle;

  /// No description provided for @settingsHomePage.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get settingsHomePage;

  /// No description provided for @settingsHomePageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sections, image types, overlays, and media previews'**
  String get settingsHomePageSubtitle;

  /// No description provided for @settingsLibrariesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Library visibility, folder view, and multi-server behavior'**
  String get settingsLibrariesSubtitle;

  /// No description provided for @settingsTwentyFourHourClock.
  ///
  /// In en, this message translates to:
  /// **'24-Hour Clock'**
  String get settingsTwentyFourHourClock;

  /// No description provided for @settingsTwentyFourHourClockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use 24-hour time formatting wherever the clock is shown'**
  String get settingsTwentyFourHourClockSubtitle;

  /// No description provided for @settingsShowShuffleButtonInNavigation.
  ///
  /// In en, this message translates to:
  /// **'Show the shuffle button in the navigation bar'**
  String get settingsShowShuffleButtonInNavigation;

  /// No description provided for @settingsShowGenresButtonInNavigation.
  ///
  /// In en, this message translates to:
  /// **'Show the genres button in the navigation bar'**
  String get settingsShowGenresButtonInNavigation;

  /// No description provided for @settingsShowFavoritesButtonInNavigation.
  ///
  /// In en, this message translates to:
  /// **'Show the favorites button in the navigation bar'**
  String get settingsShowFavoritesButtonInNavigation;

  /// No description provided for @settingsShowLibrariesButtonInNavigation.
  ///
  /// In en, this message translates to:
  /// **'Show the libraries button in the navigation bar'**
  String get settingsShowLibrariesButtonInNavigation;

  /// No description provided for @settingsShowSeerrButtonInNavigation.
  ///
  /// In en, this message translates to:
  /// **'Show the Discover button in the navigation bar'**
  String get settingsShowSeerrButtonInNavigation;

  /// No description provided for @settingsAlwaysExpandNavbarLabels.
  ///
  /// In en, this message translates to:
  /// **'The top menu shows every word all the time. Off, a word shows when you move onto it.'**
  String get settingsAlwaysExpandNavbarLabels;

  /// No description provided for @settingsLibraryVisibilitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which libraries show on Home. Restart Moon TV for changes to take effect.'**
  String get settingsLibraryVisibilitySubtitle;

  /// No description provided for @settingsMediaBarAndLocalPreviews.
  ///
  /// In en, this message translates to:
  /// **'Media Bar & Local Previews'**
  String get settingsMediaBarAndLocalPreviews;

  /// No description provided for @settingsVisualOverlays.
  ///
  /// In en, this message translates to:
  /// **'Visual Overlays'**
  String get settingsVisualOverlays;

  /// No description provided for @settingsSeasonalSurprise.
  ///
  /// In en, this message translates to:
  /// **'Seasonal Surprise'**
  String get settingsSeasonalSurprise;

  /// No description provided for @settingsMetadataAndRatings.
  ///
  /// In en, this message translates to:
  /// **'Metadata & Ratings'**
  String get settingsMetadataAndRatings;

  /// No description provided for @settingsPluginScreenDescription.
  ///
  /// In en, this message translates to:
  /// **'Moonbase powers server-side integrations including additional rating sources, Discover requests, and synced preferences.'**
  String get settingsPluginScreenDescription;

  /// No description provided for @settingsOfflineDownloads.
  ///
  /// In en, this message translates to:
  /// **'Offline Downloads'**
  String get settingsOfflineDownloads;

  /// Settings toggle title. When on, retro games run through native libretro emulator cores instead of the EmulatorJS browser-based emulator.
  ///
  /// In en, this message translates to:
  /// **'Native Emulation'**
  String get useNativeEmulator;

  /// Subtitle under the Native Emulation settings toggle. EmulatorJS is a product name and should not be translated.
  ///
  /// In en, this message translates to:
  /// **'Play games in the app\'s own built-in game player instead of the one that runs in a web page.'**
  String get useNativeEmulatorSubtitle;

  /// No description provided for @emulatorCores.
  ///
  /// In en, this message translates to:
  /// **'Emulator Cores'**
  String get emulatorCores;

  /// No description provided for @emulatorCoresSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Download systems to play games natively'**
  String get emulatorCoresSubtitle;

  /// No description provided for @emulatorCoresDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose which systems to install. Cores are provided by the libretro project and let games run natively instead of in a browser view.'**
  String get emulatorCoresDescription;

  /// No description provided for @emulatorCoreDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get emulatorCoreDownloading;

  /// No description provided for @emulatorCoreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available for this device'**
  String get emulatorCoreUnavailable;

  /// No description provided for @emulatorCoreDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not download the core. Check your connection and try again.'**
  String get emulatorCoreDownloadFailed;

  /// Semantic label for the button that resets one core's saved emulator settings
  ///
  /// In en, this message translates to:
  /// **'Reset {system} settings to defaults'**
  String emulatorCoreResetSettings(String system);

  /// Snackbar shown after resetting a core's saved emulator settings
  ///
  /// In en, this message translates to:
  /// **'Settings reset to defaults.'**
  String get emulatorCoreSettingsReset;

  /// Snackbar shown when resetting a core's saved emulator settings fails
  ///
  /// In en, this message translates to:
  /// **'Could not reset settings. Check your connection and try again.'**
  String get emulatorCoreResetSettingsFailed;

  /// Settings screen title for managing game files stored on the device
  ///
  /// In en, this message translates to:
  /// **'Downloaded Games'**
  String get downloadedGames;

  /// Subtitle for the Downloaded Games settings entry
  ///
  /// In en, this message translates to:
  /// **'Free up space used by game files'**
  String get downloadedGamesSubtitle;

  /// Explanation at the top of the Downloaded Games settings screen
  ///
  /// In en, this message translates to:
  /// **'Games are copied to this device before they play. Remove the ones you have finished to free up space. Saves are kept on the server and are not deleted.'**
  String get downloadedGamesDescription;

  /// Shown on the Downloaded Games screen when nothing is cached
  ///
  /// In en, this message translates to:
  /// **'No games have been downloaded to this device yet.'**
  String get downloadedGamesEmpty;

  /// Summary of how many games are stored and how much space they take, where size is a formatted amount such as 1.4 GB
  ///
  /// In en, this message translates to:
  /// **'{count} games, {size}'**
  String downloadedGamesTotal(int count, String size);

  /// Button that deletes every downloaded game from the device
  ///
  /// In en, this message translates to:
  /// **'Remove All'**
  String get removeAllDownloadedGames;

  /// Confirmation prompt before deleting a single downloaded game, where title is the game name
  ///
  /// In en, this message translates to:
  /// **'Remove {title} from this device? It will download again the next time you play it.'**
  String removeDownloadedGameConfirm(String title);

  /// Confirmation prompt before deleting every downloaded game
  ///
  /// In en, this message translates to:
  /// **'Remove all downloaded games from this device? They will download again the next time you play them.'**
  String get removeAllDownloadedGamesConfirm;

  /// No description provided for @settingsHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get settingsHigh;

  /// No description provided for @settingsLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get settingsLow;

  /// No description provided for @settingsCustomPath.
  ///
  /// In en, this message translates to:
  /// **'Custom Path'**
  String get settingsCustomPath;

  /// No description provided for @settingsEnterDownloadFolderPath.
  ///
  /// In en, this message translates to:
  /// **'Enter download folder path'**
  String get settingsEnterDownloadFolderPath;

  /// No description provided for @settingsConcurrentDownloads.
  ///
  /// In en, this message translates to:
  /// **'Concurrent Downloads'**
  String get settingsConcurrentDownloads;

  /// No description provided for @settingsConcurrentDownloadsDescription.
  ///
  /// In en, this message translates to:
  /// **'Maximum number of items to download at once.'**
  String get settingsConcurrentDownloadsDescription;

  /// No description provided for @settingsAppInfo.
  ///
  /// In en, this message translates to:
  /// **'APP INFO'**
  String get settingsAppInfo;

  /// No description provided for @settingsJoinDiscord.
  ///
  /// In en, this message translates to:
  /// **'Join Discord'**
  String get settingsJoinDiscord;

  /// No description provided for @settingsJoinDiscordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Chat with the community'**
  String get settingsJoinDiscordSubtitle;

  /// No description provided for @settingsJoinTheDiscord.
  ///
  /// In en, this message translates to:
  /// **'Join the Discord'**
  String get settingsJoinTheDiscord;

  /// No description provided for @settingsSupportMoonfin.
  ///
  /// In en, this message translates to:
  /// **'Support Moon TV'**
  String get settingsSupportMoonfin;

  /// No description provided for @settingsSupportMoonfinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Donate a coffee to the developer'**
  String get settingsSupportMoonfinSubtitle;

  /// No description provided for @settingsLegal.
  ///
  /// In en, this message translates to:
  /// **'LEGAL'**
  String get settingsLegal;

  /// No description provided for @settingsLicenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get settingsLicenses;

  /// No description provided for @settingsOpenSourceLicenseNotices.
  ///
  /// In en, this message translates to:
  /// **'Open-source license notices'**
  String get settingsOpenSourceLicenseNotices;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsPrivacyPolicySubtitle.
  ///
  /// In en, this message translates to:
  /// **'How this app handles your data'**
  String get settingsPrivacyPolicySubtitle;

  /// Body text for the in-app privacy screen, shown instead of fetching a remote page
  ///
  /// In en, this message translates to:
  /// **'This app talks only to the media server you connect it to. Browsing, watching, and any settings you change all stay between this device and that server.\n\nIt does not use analytics, advertising, or any outside service that tracks what you watch or how you use it. It does not collect your information and does not sell it.\n\nA few optional features, such as fetching artwork for a Discover screen or playing a trailer, may briefly reach an outside service, but only if you turn that feature on. None of them are given your name, your account, or your viewing history.\n\nIf the app ever crashes, a report is saved on this device. By default, that report is sent to your own server the next time the app connects, and nowhere else. You can turn this off, or turn on extra diagnostic logging, from Settings > About > Diagnostics & Logging.\n\nThis screen describes what this app itself does. It is not the privacy policy of the Moonfin project this app was built from.'**
  String get privacyPolicyBody;

  /// No description provided for @settingsCheckForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get settingsCheckForUpdates;

  /// No description provided for @settingsCheckForUpdatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check for the latest Moon TV release'**
  String get settingsCheckForUpdatesSubtitle;

  /// No description provided for @settingsPoweredByFlutter.
  ///
  /// In en, this message translates to:
  /// **'Powered by Flutter'**
  String get settingsPoweredByFlutter;

  /// Plural label for number of license notices
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {# license notice} other {# license notices}}'**
  String settingsLicenseNoticesCount(int count);

  /// No description provided for @settingsShuffleContentTypeFilter.
  ///
  /// In en, this message translates to:
  /// **'Shuffle Content Type Filter'**
  String get settingsShuffleContentTypeFilter;

  /// No description provided for @settingsVideoPlaybackPreferences.
  ///
  /// In en, this message translates to:
  /// **'Video Playback Settings'**
  String get settingsVideoPlaybackPreferences;

  /// No description provided for @settingsVideoPlaybackPreferencesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Core video engine and streaming quality settings'**
  String get settingsVideoPlaybackPreferencesSubtitle;

  /// No description provided for @settingsAudioPreferences.
  ///
  /// In en, this message translates to:
  /// **'Audio Settings'**
  String get settingsAudioPreferences;

  /// No description provided for @settingsAudioPreferencesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Audio tracks, processing, and passthrough options'**
  String get settingsAudioPreferencesSubtitle;

  /// No description provided for @settingsAutomationAndQueue.
  ///
  /// In en, this message translates to:
  /// **'Automation & Queue'**
  String get settingsAutomationAndQueue;

  /// No description provided for @settingsAutomationAndQueueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automated playback and sequencing'**
  String get settingsAutomationAndQueueSubtitle;

  /// No description provided for @settingsOfflineDownloadsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Download quality, storage limits, and queue size'**
  String get settingsOfflineDownloadsSubtitle;

  /// No description provided for @settingsSyncplaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Synchronization logic for group sessions'**
  String get settingsSyncplaySubtitle;

  /// No description provided for @settingsAdvancedOptionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Specialized player features. Use with caution, as some options may cause playback issues'**
  String get settingsAdvancedOptionsSubtitle;

  /// No description provided for @settingsSkipIntrosAndOutros.
  ///
  /// In en, this message translates to:
  /// **'Skip Intros and Outros?'**
  String get settingsSkipIntrosAndOutros;

  /// Setting label for what to do with one type of media segment
  ///
  /// In en, this message translates to:
  /// **'{segment} Segments'**
  String settingsMediaSegmentTypeAction(String segment);

  /// Setting label for media segment countdown customizations
  ///
  /// In en, this message translates to:
  /// **'Media Segment Countdown'**
  String get settingsMediaSegmentCountdown;

  /// Option label to show only progress bar on media segment countdown overlay
  ///
  /// In en, this message translates to:
  /// **'Progress Bar'**
  String get settingsProgressBar;

  /// Option label to show only countdown timer on media segment countdown overlay
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get settingsTimer;

  /// Option label to show both progress bar and countdown timer on media segment countdown overlay
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get settingsBoth;

  /// Option label to hide all decorations on media segment countdown overlay
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get settingsNone;

  /// Setting label for automatically dismissing the skip intro and outro button after a delay
  ///
  /// In en, this message translates to:
  /// **'Auto Hide Skip Button'**
  String get settingsSkipButtonAutoHide;

  /// No description provided for @settingsSkipButtonAutoHideDescription.
  ///
  /// In en, this message translates to:
  /// **'Automatically dismiss the skip intro and outro button after a few seconds.'**
  String get settingsSkipButtonAutoHideDescription;

  /// No description provided for @settingsPromptUser.
  ///
  /// In en, this message translates to:
  /// **'Prompt User'**
  String get settingsPromptUser;

  /// No description provided for @settingsSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get settingsSkip;

  /// No description provided for @settingsDoNothing.
  ///
  /// In en, this message translates to:
  /// **'Do Nothing'**
  String get settingsDoNothing;

  /// No description provided for @settingsMaxBitrateDescription.
  ///
  /// In en, this message translates to:
  /// **'Cap the streaming bitrate. Anything above it is converted to fit.'**
  String get settingsMaxBitrateDescription;

  /// No description provided for @settingsMaxResolutionDescription.
  ///
  /// In en, this message translates to:
  /// **'Limit the maximum resolution the player will request. Anything sharper is converted down to it.'**
  String get settingsMaxResolutionDescription;

  /// No description provided for @settingsPlayerZoomDescription.
  ///
  /// In en, this message translates to:
  /// **'How video should be scaled to fit the screen.'**
  String get settingsPlayerZoomDescription;

  /// No description provided for @settingsPlaybackEngineAndroidTv.
  ///
  /// In en, this message translates to:
  /// **'Playback Engine (Android TV)'**
  String get settingsPlaybackEngineAndroidTv;

  /// No description provided for @settingsPlaybackEngineAndroidTvDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose the default playback engine on Android TV devices. Changes apply to the next playback session.'**
  String get settingsPlaybackEngineAndroidTvDescription;

  /// No description provided for @settingsPlaybackEngineMedia3Recommended.
  ///
  /// In en, this message translates to:
  /// **'Media3 (recommended)'**
  String get settingsPlaybackEngineMedia3Recommended;

  /// No description provided for @settingsPlaybackEngineMpvLegacy.
  ///
  /// In en, this message translates to:
  /// **'mpv (legacy)'**
  String get settingsPlaybackEngineMpvLegacy;

  /// No description provided for @settingsDolbyVisionFallback.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision Fallback'**
  String get settingsDolbyVisionFallback;

  /// No description provided for @settingsDolbyVisionFallbackDescription.
  ///
  /// In en, this message translates to:
  /// **'Behavior for Dolby Vision titles on devices without Dolby Vision decoding.'**
  String get settingsDolbyVisionFallbackDescription;

  /// No description provided for @settingsAskEachTime.
  ///
  /// In en, this message translates to:
  /// **'Ask each time'**
  String get settingsAskEachTime;

  /// No description provided for @settingsPreferHdr10Fallback.
  ///
  /// In en, this message translates to:
  /// **'Prefer HDR10 fallback'**
  String get settingsPreferHdr10Fallback;

  /// No description provided for @settingsPreferServerTranscode.
  ///
  /// In en, this message translates to:
  /// **'Prefer a compatible version'**
  String get settingsPreferServerTranscode;

  /// No description provided for @settingsDolbyVisionProfile7DirectPlay.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision Profile 7 Direct Play'**
  String get settingsDolbyVisionProfile7DirectPlay;

  /// No description provided for @settingsDolbyVisionProfile7DirectPlayDescription.
  ///
  /// In en, this message translates to:
  /// **'Controls whether Dolby Vision profile 7 enhancement-layer streams should direct play.'**
  String get settingsDolbyVisionProfile7DirectPlayDescription;

  /// No description provided for @settingsAutoAftkrtEnabled.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get settingsAutoAftkrtEnabled;

  /// No description provided for @settingsEnabledOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get settingsEnabledOnThisDevice;

  /// No description provided for @settingsDisabledPreferTranscode.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsDisabledPreferTranscode;

  /// No description provided for @settingsResumeRewindDescription.
  ///
  /// In en, this message translates to:
  /// **'When resuming playback (from Continue Watching or a media item page), how many seconds should be rewound?'**
  String get settingsResumeRewindDescription;

  /// No description provided for @settingsUnpauseRewindDescription.
  ///
  /// In en, this message translates to:
  /// **'When resuming playback after pressing the pause button, how many seconds should be rewound?'**
  String get settingsUnpauseRewindDescription;

  /// No description provided for @settingsSkipBackLengthDescription.
  ///
  /// In en, this message translates to:
  /// **'How far one skip back goes in films, shows and audiobooks.'**
  String get settingsSkipBackLengthDescription;

  /// No description provided for @settingsOneSecond.
  ///
  /// In en, this message translates to:
  /// **'1 second'**
  String get settingsOneSecond;

  /// No description provided for @settingsThreeSeconds.
  ///
  /// In en, this message translates to:
  /// **'3 seconds'**
  String get settingsThreeSeconds;

  /// No description provided for @settingsFortyFiveSeconds.
  ///
  /// In en, this message translates to:
  /// **'45 seconds'**
  String get settingsFortyFiveSeconds;

  /// No description provided for @settingsSixtySeconds.
  ///
  /// In en, this message translates to:
  /// **'60 seconds'**
  String get settingsSixtySeconds;

  /// No description provided for @settingsSkipForwardLengthDescription.
  ///
  /// In en, this message translates to:
  /// **'How far one skip forward goes in films, shows and audiobooks.'**
  String get settingsSkipForwardLengthDescription;

  /// No description provided for @settingsBitstreamAc3ToExternalDecoder.
  ///
  /// In en, this message translates to:
  /// **'Bitstream AC3 to external decoder'**
  String get settingsBitstreamAc3ToExternalDecoder;

  /// No description provided for @settingsCinemaMode.
  ///
  /// In en, this message translates to:
  /// **'Cinema Mode'**
  String get settingsCinemaMode;

  /// No description provided for @settingsCinemaModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play trailers/prerolls before a main feature'**
  String get settingsCinemaModeSubtitle;

  /// Settings toggle label. Extends Cinema Mode, which plays pre-roll videos before playback, to TV episodes as well as films. 'Cinema Mode' is the app's feature name.
  ///
  /// In en, this message translates to:
  /// **'Cinema Mode for episodes'**
  String get settingsCinemaModeEpisodes;

  /// Subtitle for the Cinema Mode for episodes toggle. A 'preroll' is a short video (trailer, bumper) played before the main video starts.
  ///
  /// In en, this message translates to:
  /// **'Also play prerolls before TV episodes'**
  String get settingsCinemaModeEpisodesSubtitle;

  /// No description provided for @settingsNextUpDisplayDescription.
  ///
  /// In en, this message translates to:
  /// **'Extended shows a full card with episode artwork and description. Minimal shows a compact countdown overlay. Disabled hides the prompt entirely.'**
  String get settingsNextUpDisplayDescription;

  /// No description provided for @settingsShort.
  ///
  /// In en, this message translates to:
  /// **'Short'**
  String get settingsShort;

  /// No description provided for @settingsLong.
  ///
  /// In en, this message translates to:
  /// **'Long'**
  String get settingsLong;

  /// No description provided for @settingsVeryLong.
  ///
  /// In en, this message translates to:
  /// **'Very Long'**
  String get settingsVeryLong;

  /// No description provided for @settingsVideoStartDelay.
  ///
  /// In en, this message translates to:
  /// **'Video Start Delay'**
  String get settingsVideoStartDelay;

  /// Settings > Up Next countdown at 0: Up Next waits for a press instead of counting down
  ///
  /// In en, this message translates to:
  /// **'No countdown'**
  String get nextUpTimeoutNoCountdown;

  /// Settings > Advanced > Video Start Delay: what the delay does
  ///
  /// In en, this message translates to:
  /// **'A film or episode waits this long before it starts, so a TV or sound system that is still switching on does not miss the opening. Live TV and music start at once.'**
  String get settingsVideoStartDelaySubtitle;

  /// Milliseconds duration label
  ///
  /// In en, this message translates to:
  /// **'{value} ms'**
  String settingsMillisecondsValue(int value);

  /// No description provided for @settingsLiveTvDirect.
  ///
  /// In en, this message translates to:
  /// **'Live TV at Full Quality'**
  String get settingsLiveTvDirect;

  /// No description provided for @settingsLiveTvDirectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play live channels exactly as they are sent. Off: each channel is first made to suit this device, which takes a moment longer to start.'**
  String get settingsLiveTvDirectSubtitle;

  /// No description provided for @sharperPicture.
  ///
  /// In en, this message translates to:
  /// **'Sharper picture'**
  String get sharperPicture;

  /// No description provided for @sharperPictureDescription.
  ///
  /// In en, this message translates to:
  /// **'Makes lower-resolution channels and recordings look sharper when this Apple TV can'**
  String get sharperPictureDescription;

  /// No description provided for @sharperPictureAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get sharperPictureAutomatic;

  /// No description provided for @sharperPictureAutomaticDetail.
  ///
  /// In en, this message translates to:
  /// **'Sharpens lower-resolution channels and recordings when this Apple TV can. If the picture cannot keep up, it goes back to normal for the rest of that program.'**
  String get sharperPictureAutomaticDetail;

  /// No description provided for @sharperPictureOffDetail.
  ///
  /// In en, this message translates to:
  /// **'Plays every picture as it comes.'**
  String get sharperPictureOffDetail;

  /// Live TV detail line while the Apple TV is sharpening the picture; factor is the scale as people say it, e.g. 2x or 1.5x
  ///
  /// In en, this message translates to:
  /// **'Sharper picture: On ({factor})'**
  String sharperPictureLineOn(String factor);

  /// No description provided for @sharperPictureLineOffSetting.
  ///
  /// In en, this message translates to:
  /// **'Sharper picture: Off (switched off in Settings)'**
  String get sharperPictureLineOffSetting;

  /// No description provided for @sharperPictureLineOffAlreadySharp.
  ///
  /// In en, this message translates to:
  /// **'Sharper picture: Off (this channel is already sharp)'**
  String get sharperPictureLineOffAlreadySharp;

  /// No description provided for @sharperPictureLineOffAppleTv.
  ///
  /// In en, this message translates to:
  /// **'Sharper picture: Off (not available on this Apple TV)'**
  String get sharperPictureLineOffAppleTv;

  /// No description provided for @sharperPictureLineOffKind.
  ///
  /// In en, this message translates to:
  /// **'Sharper picture: Off (not available for this kind of video)'**
  String get sharperPictureLineOffKind;

  /// No description provided for @sharperPictureLineOffKeepUp.
  ///
  /// In en, this message translates to:
  /// **'Sharper picture: Off (this Apple TV could not keep up)'**
  String get sharperPictureLineOffKeepUp;

  /// No description provided for @sharperPictureLineOffStopped.
  ///
  /// In en, this message translates to:
  /// **'Sharper picture: Off (it stopped working on this program)'**
  String get sharperPictureLineOffStopped;

  /// No description provided for @sharperPictureLineOff.
  ///
  /// In en, this message translates to:
  /// **'Sharper picture: Off'**
  String get sharperPictureLineOff;

  /// No description provided for @settingsOpenGroups.
  ///
  /// In en, this message translates to:
  /// **'Open Groups'**
  String get settingsOpenGroups;

  /// No description provided for @settingsOpenGroupsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start, join or manage Watch Together groups'**
  String get settingsOpenGroupsSubtitle;

  /// No description provided for @settingsSyncplayEnabled.
  ///
  /// In en, this message translates to:
  /// **'Watch Together Enabled'**
  String get settingsSyncplayEnabled;

  /// No description provided for @settingsSyncplayEnabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable group watching features'**
  String get settingsSyncplayEnabledSubtitle;

  /// No description provided for @settingsSyncplayButton.
  ///
  /// In en, this message translates to:
  /// **'Watch Together Button'**
  String get settingsSyncplayButton;

  /// No description provided for @settingsSyncplayButtonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show the Watch Together button on the navigation bar'**
  String get settingsSyncplayButtonSubtitle;

  /// Settings switch: the playback drawer's button that keeps the house's other screens watching the same thing (house sync).
  ///
  /// In en, this message translates to:
  /// **'Sync screens button'**
  String get houseSyncButtonSetting;

  /// No description provided for @houseSyncButtonSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'In the playback drawer: keep other screens in the house watching this with you.'**
  String get houseSyncButtonSettingSubtitle;

  /// No description provided for @settingsSyncplayAdvancedCorrection.
  ///
  /// In en, this message translates to:
  /// **'Advanced Correction'**
  String get settingsSyncplayAdvancedCorrection;

  /// No description provided for @settingsSyncplayAdvancedCorrectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable fine-grained sync logic'**
  String get settingsSyncplayAdvancedCorrectionSubtitle;

  /// No description provided for @settingsSyncplaySyncCorrection.
  ///
  /// In en, this message translates to:
  /// **'Sync Correction'**
  String get settingsSyncplaySyncCorrection;

  /// No description provided for @settingsSyncplaySyncCorrectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically adjust playback to stay in sync'**
  String get settingsSyncplaySyncCorrectionSubtitle;

  /// No description provided for @settingsSyncplaySpeedToSync.
  ///
  /// In en, this message translates to:
  /// **'Speed to Sync'**
  String get settingsSyncplaySpeedToSync;

  /// No description provided for @settingsSyncplaySpeedToSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use playback speed adjustment to sync'**
  String get settingsSyncplaySpeedToSyncSubtitle;

  /// No description provided for @settingsSyncplaySkipToSync.
  ///
  /// In en, this message translates to:
  /// **'Skip to Sync'**
  String get settingsSyncplaySkipToSync;

  /// No description provided for @settingsSyncplaySkipToSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use seeking to sync'**
  String get settingsSyncplaySkipToSyncSubtitle;

  /// No description provided for @settingsSyncplayMinimumSpeedDelay.
  ///
  /// In en, this message translates to:
  /// **'Minimum Speed Delay'**
  String get settingsSyncplayMinimumSpeedDelay;

  /// No description provided for @settingsSyncplayMaximumSpeedDelay.
  ///
  /// In en, this message translates to:
  /// **'Maximum Speed Delay'**
  String get settingsSyncplayMaximumSpeedDelay;

  /// No description provided for @settingsSyncplaySpeedDuration.
  ///
  /// In en, this message translates to:
  /// **'Speed Duration'**
  String get settingsSyncplaySpeedDuration;

  /// No description provided for @settingsSyncplayMinimumSkipDelay.
  ///
  /// In en, this message translates to:
  /// **'Minimum Skip Delay'**
  String get settingsSyncplayMinimumSkipDelay;

  /// No description provided for @settingsSyncplayExtraOffset.
  ///
  /// In en, this message translates to:
  /// **'Watch Together Extra Offset'**
  String get settingsSyncplayExtraOffset;

  /// No description provided for @onNow.
  ///
  /// In en, this message translates to:
  /// **'On Now'**
  String get onNow;

  /// No description provided for @collections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get collections;

  /// No description provided for @lastPlayed.
  ///
  /// In en, this message translates to:
  /// **'Last Played'**
  String get lastPlayed;

  /// Library name display with server suffix for multi-server views
  ///
  /// In en, this message translates to:
  /// **'{libraryName} ({serverName})'**
  String libraryNameWithServer(String libraryName, String serverName);

  /// Row title for recently added media in a specific library
  ///
  /// In en, this message translates to:
  /// **'Recently Added {libraryName}'**
  String latestLibraryName(String libraryName);

  /// Row title for recently released media in a specific library
  ///
  /// In en, this message translates to:
  /// **'Recently Released {libraryName}'**
  String recentlyReleasedLibraryName(String libraryName);

  /// Setting title: automatically start the next episode
  ///
  /// In en, this message translates to:
  /// **'Autoplay Next Episode'**
  String get autoplayNextEpisode;

  /// Setting subtitle for autoplay next episode
  ///
  /// In en, this message translates to:
  /// **'Automatically play the next episode when available.'**
  String get autoplayNextEpisodeSubtitle;

  /// Setting title: skip silent audio segments during playback
  ///
  /// In en, this message translates to:
  /// **'Skip silence'**
  String get skipSilenceTitle;

  /// Setting subtitle for skip silence
  ///
  /// In en, this message translates to:
  /// **'Automatically skip silent audio segments when supported by the stream.'**
  String get skipSilenceSubtitle;

  /// Setting title: allow equalizer apps to attach to Media3
  ///
  /// In en, this message translates to:
  /// **'Allow external audio effects'**
  String get allowExternalAudioEffectsTitle;

  /// Setting subtitle for external audio effects
  ///
  /// In en, this message translates to:
  /// **'Allow equalizer and effects apps (e.g. Wavelet) to attach to Media3 playback sessions.'**
  String get allowExternalAudioEffectsSubtitle;

  /// Setting title: force non-tunneled video playback
  ///
  /// In en, this message translates to:
  /// **'Disable tunneling'**
  String get disableTunnelingTitle;

  /// Setting subtitle for disable tunneling
  ///
  /// In en, this message translates to:
  /// **'Force non-tunneled playback. Useful on devices with tunneling audio/video discontinuities.'**
  String get disableTunnelingSubtitle;

  /// Setting title: enable tunneled video playback (advanced)
  ///
  /// In en, this message translates to:
  /// **'Enable tunneling'**
  String get enableTunnelingTitle;

  /// Setting subtitle for enable tunneling
  ///
  /// In en, this message translates to:
  /// **'Advanced. Routes audio and video through a coupled hardware path. Off by default because it causes audio/video dropouts on some devices.'**
  String get enableTunnelingSubtitle;

  /// Setting title: force DV P7 streams to the HDR10 strip path
  ///
  /// In en, this message translates to:
  /// **'Always play Dolby Vision profile 7 as HDR10'**
  String get mapDolbyVisionP7Title;

  /// Setting subtitle for forcing the DV P7 strip path
  ///
  /// In en, this message translates to:
  /// **'Skip the profile 8 conversion and strip Dolby Vision profile 7 streams to HDR10-compatible HEVC. Use this if converted streams look wrong.'**
  String get mapDolbyVisionP7Subtitle;

  /// Setting title: apply colours/positioning from the subtitle track
  ///
  /// In en, this message translates to:
  /// **'Use embedded subtitle styles'**
  String get subtitlesUseEmbeddedStyles;

  /// Setting subtitle for embedded styles toggle
  ///
  /// In en, this message translates to:
  /// **'Apply colors, fonts, and positioning embedded in the subtitle track. Disable to use your caption style settings instead.'**
  String get subtitlesUseEmbeddedStylesSubtitle;

  /// Setting title: apply font sizes from the subtitle track
  ///
  /// In en, this message translates to:
  /// **'Use embedded subtitle font sizes'**
  String get subtitlesUseEmbeddedFontSizes;

  /// Setting subtitle for embedded font sizes toggle
  ///
  /// In en, this message translates to:
  /// **'Apply font-size hints embedded in the subtitle track. Disable to use the subtitle size from your style preferences.'**
  String get subtitlesUseEmbeddedFontSizesSubtitle;

  /// Setting title to show/hide focused media details at the top of the library page
  ///
  /// In en, this message translates to:
  /// **'Show Media Details'**
  String get showMediaDetailsOnLibraryPage;

  /// Setting description to show/hide focused media details at the top of the library page
  ///
  /// In en, this message translates to:
  /// **'Show details of the selected item at the top of Library pages.'**
  String get showMediaDetailsOnLibraryPageDescription;

  /// Setting title to show/hide backdrops when browsing library pages
  ///
  /// In en, this message translates to:
  /// **'Hide Backdrops while Browsing?'**
  String get hideBackdropsInLibraries;

  /// Label for setting to toggle detailed or minimal subrow on library pages
  ///
  /// In en, this message translates to:
  /// **'Use Detailed Sub-Headings'**
  String get useDetailedSubHeadings;

  /// Subtitle for the use detailed sub headings setting
  ///
  /// In en, this message translates to:
  /// **'Show detailed or minimal subrow on Library pages.'**
  String get useDetailedSubHeadingsDescription;

  /// No description provided for @savedThemesDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete saved theme?'**
  String get savedThemesDeleteDialogTitle;

  /// Confirmation message for deleting a saved custom theme
  ///
  /// In en, this message translates to:
  /// **'Remove \"{themeName}\" from this device cache?'**
  String savedThemesDeleteDialogMessage(String themeName);

  /// No description provided for @themeStore.
  ///
  /// In en, this message translates to:
  /// **'Theme Store'**
  String get themeStore;

  /// No description provided for @themeStoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse and save community themes'**
  String get themeStoreSubtitle;

  /// No description provided for @themeStoreDescription.
  ///
  /// In en, this message translates to:
  /// **'Save a theme to use it like your other saved themes.'**
  String get themeStoreDescription;

  /// No description provided for @themeStoreEmpty.
  ///
  /// In en, this message translates to:
  /// **'No themes are available right now.'**
  String get themeStoreEmpty;

  /// No description provided for @themeStoreLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the Theme Store. Check your connection and try again.'**
  String get themeStoreLoadFailed;

  /// No description provided for @themeStoreSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get themeStoreSave;

  /// No description provided for @themeStoreSaveAndApply.
  ///
  /// In en, this message translates to:
  /// **'Save & apply'**
  String get themeStoreSaveAndApply;

  /// No description provided for @themeStoreSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get themeStoreSaved;

  /// No description provided for @themeStoreInvalidMessage.
  ///
  /// In en, this message translates to:
  /// **'This theme couldn\'t be loaded.'**
  String get themeStoreInvalidMessage;

  /// Status message shown after saving a Theme Store theme
  ///
  /// In en, this message translates to:
  /// **'Saved \"{themeName}\".'**
  String themeStoreSavedMessage(String themeName);

  /// Status message shown after deleting a saved custom theme
  ///
  /// In en, this message translates to:
  /// **'Deleted \"{themeName}\" from this device.'**
  String savedThemesDeletedMessage(String themeName);

  /// Status message shown when deleting a saved custom theme fails
  ///
  /// In en, this message translates to:
  /// **'Could not delete \"{themeName}\".'**
  String savedThemesDeleteFailedMessage(String themeName);

  /// No description provided for @savedThemesTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved themes'**
  String get savedThemesTitle;

  /// No description provided for @savedThemesDescription.
  ///
  /// In en, this message translates to:
  /// **'Themes this home\'s library has shared with this device. Deleting one removes only this device\'s copy.'**
  String get savedThemesDescription;

  /// No description provided for @savedThemesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved themes yet.'**
  String get savedThemesEmpty;

  /// Subtitle showing the saved theme id when it is currently selected
  ///
  /// In en, this message translates to:
  /// **'{themeId} • Currently active'**
  String savedThemesCurrentThemeId(String themeId);

  /// No description provided for @savedThemesDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete saved theme'**
  String get savedThemesDeleteTooltip;

  /// No description provided for @savedThemesManageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage the themes downloaded to this device'**
  String get savedThemesManageSubtitle;

  /// No description provided for @themeEditor.
  ///
  /// In en, this message translates to:
  /// **'Theme Editor'**
  String get themeEditor;

  /// No description provided for @themeEditorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open the Moonfin Theme Editor in your browser'**
  String get themeEditorSubtitle;

  /// No description provided for @homeScreen.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeScreen;

  /// No description provided for @bottomBar.
  ///
  /// In en, this message translates to:
  /// **'Bottom Bar'**
  String get bottomBar;

  /// No description provided for @homeRowsStyleClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get homeRowsStyleClassic;

  /// No description provided for @homeRowsStyleModern.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get homeRowsStyleModern;

  /// No description provided for @homeRowsSection.
  ///
  /// In en, this message translates to:
  /// **'Home Rows'**
  String get homeRowsSection;

  /// No description provided for @homeRowDisplay.
  ///
  /// In en, this message translates to:
  /// **'Home Row Display'**
  String get homeRowDisplay;

  /// No description provided for @homeRowSections.
  ///
  /// In en, this message translates to:
  /// **'Home Row Sections'**
  String get homeRowSections;

  /// No description provided for @homeRowToggles.
  ///
  /// In en, this message translates to:
  /// **'Home Row Toggles'**
  String get homeRowToggles;

  /// No description provided for @homeRowTogglesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable or disable library-based home row categories'**
  String get homeRowTogglesSubtitle;

  /// No description provided for @homeRowTogglesDescription.
  ///
  /// In en, this message translates to:
  /// **'Enable the following toggles to display the rows in Home Sections.'**
  String get homeRowTogglesDescription;

  /// No description provided for @rowsType.
  ///
  /// In en, this message translates to:
  /// **'Row Type'**
  String get rowsType;

  /// No description provided for @rowsTypeDescription.
  ///
  /// In en, this message translates to:
  /// **'Classic keeps per-row image type and info overlay. Modern uses portrait-to-backdrop rows.'**
  String get rowsTypeDescription;

  /// No description provided for @sortOrder.
  ///
  /// In en, this message translates to:
  /// **'Sort Order'**
  String get sortOrder;

  /// No description provided for @ascending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get ascending;

  /// No description provided for @descending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get descending;

  /// No description provided for @displayFavoritesRows.
  ///
  /// In en, this message translates to:
  /// **'Display Favorites Rows'**
  String get displayFavoritesRows;

  /// No description provided for @displayFavoritesRowsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show Favorite Movies, Series, and other favorite rows in Home Sections.'**
  String get displayFavoritesRowsSubtitle;

  /// No description provided for @favoritesRowSorting.
  ///
  /// In en, this message translates to:
  /// **'Favorites Row Sorting'**
  String get favoritesRowSorting;

  /// No description provided for @favoritesRowSortingDescription.
  ///
  /// In en, this message translates to:
  /// **'Sort Favorites rows by date added, release date, alphabetically, and more.'**
  String get favoritesRowSortingDescription;

  /// No description provided for @favoritesRowSortOrderDescription.
  ///
  /// In en, this message translates to:
  /// **'Sort Favorites rows in ascending or descending order.'**
  String get favoritesRowSortOrderDescription;

  /// No description provided for @displayCollectionsRows.
  ///
  /// In en, this message translates to:
  /// **'Display Collections Rows'**
  String get displayCollectionsRows;

  /// No description provided for @displayCollectionsRowsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show Collections rows in Home Sections.'**
  String get displayCollectionsRowsSubtitle;

  /// No description provided for @collectionsRowSorting.
  ///
  /// In en, this message translates to:
  /// **'Collections Row Sorting'**
  String get collectionsRowSorting;

  /// No description provided for @collectionsRowSortingDescription.
  ///
  /// In en, this message translates to:
  /// **'Sort Collections rows by date added, release date, alphabetically, and more.'**
  String get collectionsRowSortingDescription;

  /// No description provided for @collectionsRowSortOrderDescription.
  ///
  /// In en, this message translates to:
  /// **'Sort Collections rows in ascending or descending order.'**
  String get collectionsRowSortOrderDescription;

  /// No description provided for @collectionsRowShowEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Show Individual Episodes'**
  String get collectionsRowShowEpisodes;

  /// No description provided for @collectionsRowShowEpisodesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Expand TV shows to display each episode separately.'**
  String get collectionsRowShowEpisodesSubtitle;

  /// No description provided for @displayGenresRows.
  ///
  /// In en, this message translates to:
  /// **'Display Genres Rows'**
  String get displayGenresRows;

  /// No description provided for @displayGenresRowsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show Genres rows in Home Sections.'**
  String get displayGenresRowsSubtitle;

  /// No description provided for @genresRowSorting.
  ///
  /// In en, this message translates to:
  /// **'Genres Row Sorting'**
  String get genresRowSorting;

  /// No description provided for @genresRowSortingDescription.
  ///
  /// In en, this message translates to:
  /// **'Sort Genres rows by date added, release date, alphabetically, and more.'**
  String get genresRowSortingDescription;

  /// No description provided for @genresRowSortOrderDescription.
  ///
  /// In en, this message translates to:
  /// **'Sort Genres rows in ascending or descending order.'**
  String get genresRowSortOrderDescription;

  /// No description provided for @genresRowItems.
  ///
  /// In en, this message translates to:
  /// **'Genres Row Items'**
  String get genresRowItems;

  /// No description provided for @genresRowItemsDescription.
  ///
  /// In en, this message translates to:
  /// **'Show Movies, Series, or both in Genres rows.'**
  String get genresRowItemsDescription;

  /// No description provided for @displayStudiosRows.
  ///
  /// In en, this message translates to:
  /// **'Display Studio Row'**
  String get displayStudiosRows;

  /// No description provided for @displayStudiosRowsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show Studio row in Home Sections.'**
  String get displayStudiosRowsSubtitle;

  /// No description provided for @studiosRowSorting.
  ///
  /// In en, this message translates to:
  /// **'Studio Row Sorting'**
  String get studiosRowSorting;

  /// No description provided for @studiosRowSortingDescription.
  ///
  /// In en, this message translates to:
  /// **'Studio row by name, recently added, and more.'**
  String get studiosRowSortingDescription;

  /// No description provided for @studiosRowSortOrderDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose Ascending or Descending sort order.'**
  String get studiosRowSortOrderDescription;

  /// No description provided for @selectStudiosToInclude.
  ///
  /// In en, this message translates to:
  /// **'Select Studios to Include'**
  String get selectStudiosToInclude;

  /// No description provided for @selectStudiosToIncludeDescription.
  ///
  /// In en, this message translates to:
  /// **'Select which studios should be included on the home row.'**
  String get selectStudiosToIncludeDescription;

  /// No description provided for @selectAllStudios.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAllStudios;

  /// No description provided for @deselectAllStudios.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get deselectAllStudios;

  /// No description provided for @tvStudiosFilter.
  ///
  /// In en, this message translates to:
  /// **'TV Studios'**
  String get tvStudiosFilter;

  /// No description provided for @movieStudiosFilter.
  ///
  /// In en, this message translates to:
  /// **'Movie Studios'**
  String get movieStudiosFilter;

  /// No description provided for @selectedStudiosFilter.
  ///
  /// In en, this message translates to:
  /// **'Selected Studios'**
  String get selectedStudiosFilter;

  /// No description provided for @unselectedStudiosFilter.
  ///
  /// In en, this message translates to:
  /// **'Unselected Studios'**
  String get unselectedStudiosFilter;

  /// No description provided for @filtersHeader.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filtersHeader;

  /// No description provided for @showHeader.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get showHeader;

  /// No description provided for @displayPlaylistsRows.
  ///
  /// In en, this message translates to:
  /// **'Display Playlist Rows'**
  String get displayPlaylistsRows;

  /// No description provided for @displayPlaylistsRowsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show Playlist rows in Home Sections.'**
  String get displayPlaylistsRowsSubtitle;

  /// No description provided for @playlistsRowSorting.
  ///
  /// In en, this message translates to:
  /// **'Playlist Row Sorting'**
  String get playlistsRowSorting;

  /// No description provided for @playlistsRowSortingDescription.
  ///
  /// In en, this message translates to:
  /// **'Sort Playlist rows by date added, release date, alphabetically, and more.'**
  String get playlistsRowSortingDescription;

  /// No description provided for @playlistsRowSortOrderDescription.
  ///
  /// In en, this message translates to:
  /// **'Sort Playlist rows in ascending or descending order.'**
  String get playlistsRowSortOrderDescription;

  /// No description provided for @playlistsRowShowEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Show Individual Episodes'**
  String get playlistsRowShowEpisodes;

  /// No description provided for @playlistsRowShowEpisodesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Expand TV shows to display each episode separately.'**
  String get playlistsRowShowEpisodesSubtitle;

  /// No description provided for @displayAudioRows.
  ///
  /// In en, this message translates to:
  /// **'Display Audio Rows'**
  String get displayAudioRows;

  /// No description provided for @displayAudioRowsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show Audio rows in Home Sections.'**
  String get displayAudioRowsSubtitle;

  /// No description provided for @audioRowsSorting.
  ///
  /// In en, this message translates to:
  /// **'Audio Rows sorting'**
  String get audioRowsSorting;

  /// No description provided for @audioRowsSortingDescription.
  ///
  /// In en, this message translates to:
  /// **'Sort Audio rows by date added, release date, alphabetically, and more.'**
  String get audioRowsSortingDescription;

  /// No description provided for @audioRowsSortOrderDescription.
  ///
  /// In en, this message translates to:
  /// **'Sort Audio rows in ascending or descending order.'**
  String get audioRowsSortOrderDescription;

  /// No description provided for @audioPlaylists.
  ///
  /// In en, this message translates to:
  /// **'Audio Playlists'**
  String get audioPlaylists;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @layout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get layout;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @keyboard.
  ///
  /// In en, this message translates to:
  /// **'Keyboard'**
  String get keyboard;

  /// No description provided for @navButtons.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get navButtons;

  /// No description provided for @rendering.
  ///
  /// In en, this message translates to:
  /// **'Rendering'**
  String get rendering;

  /// No description provided for @mpvConfiguration.
  ///
  /// In en, this message translates to:
  /// **'MPV configuration'**
  String get mpvConfiguration;

  /// No description provided for @cardSize.
  ///
  /// In en, this message translates to:
  /// **'Home Row Card Display Size'**
  String get cardSize;

  /// No description provided for @externalPlayerApp.
  ///
  /// In en, this message translates to:
  /// **'External player app'**
  String get externalPlayerApp;

  /// No description provided for @externalPlayerAppDescription.
  ///
  /// In en, this message translates to:
  /// **'Set external player to enable long-press play option'**
  String get externalPlayerAppDescription;

  /// No description provided for @externalPlayerAskEachTimeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show app chooser when playback starts.'**
  String get externalPlayerAskEachTimeSubtitle;

  /// No description provided for @loadingInstalledPlayers.
  ///
  /// In en, this message translates to:
  /// **'Loading installed players...'**
  String get loadingInstalledPlayers;

  /// No description provided for @connection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get connection;

  /// No description provided for @audioTranscodeTarget.
  ///
  /// In en, this message translates to:
  /// **'Sound formats it can play'**
  String get audioTranscodeTarget;

  /// No description provided for @passthrough.
  ///
  /// In en, this message translates to:
  /// **'Passthrough'**
  String get passthrough;

  /// No description provided for @supportedOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Supported on this device'**
  String get supportedOnThisDevice;

  /// No description provided for @notSupportedOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Not Supported on this device'**
  String get notSupportedOnThisDevice;

  /// No description provided for @mediaPlayerBehavior.
  ///
  /// In en, this message translates to:
  /// **'Media Player Behavior'**
  String get mediaPlayerBehavior;

  /// No description provided for @playbackEnhancements.
  ///
  /// In en, this message translates to:
  /// **'Playback Enhancements'**
  String get playbackEnhancements;

  /// No description provided for @alwaysOn.
  ///
  /// In en, this message translates to:
  /// **'Always on.'**
  String get alwaysOn;

  /// No description provided for @replaceSkipOutroWithNextUpDisplay.
  ///
  /// In en, this message translates to:
  /// **'Replace Skip Outro with Up next'**
  String get replaceSkipOutroWithNextUpDisplay;

  /// No description provided for @replaceSkipOutroWithNextUpDisplaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show Up next instead of the Skip Outro button.'**
  String get replaceSkipOutroWithNextUpDisplaySubtitle;

  /// No description provided for @playerRouting.
  ///
  /// In en, this message translates to:
  /// **'Player Routing'**
  String get playerRouting;

  /// No description provided for @preferSoftwareDecoders.
  ///
  /// In en, this message translates to:
  /// **'Prefer software decoders'**
  String get preferSoftwareDecoders;

  /// No description provided for @preferSoftwareDecodersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use FFmpeg (audio) and libgav1 (AV1) before hardware decoders. Disable if HDMI audio passthrough breaks.'**
  String get preferSoftwareDecodersSubtitle;

  /// No description provided for @useExternalPlayer.
  ///
  /// In en, this message translates to:
  /// **'Always use external player'**
  String get useExternalPlayer;

  /// No description provided for @useExternalPlayerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open video playback in your selected external app on Android TV.'**
  String get useExternalPlayerSubtitle;

  /// No description provided for @automaticQueuing.
  ///
  /// In en, this message translates to:
  /// **'Automatic Queuing'**
  String get automaticQueuing;

  /// No description provided for @preferSdhSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Prefer SDH subtitles'**
  String get preferSdhSubtitles;

  /// No description provided for @preferSdhSubtitlesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prioritize SDH/CC subtitle tracks when auto-selecting.'**
  String get preferSdhSubtitlesSubtitle;

  /// No description provided for @webDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Web diagnostics'**
  String get webDiagnostics;

  /// No description provided for @webDiagnosticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Moon TV Web Diagnostics'**
  String get webDiagnosticsTitle;

  /// No description provided for @webDiagnosticsIntro.
  ///
  /// In en, this message translates to:
  /// **'Use this page to diagnose browser connectivity issues (CORS, mixed content, and discovery settings).'**
  String get webDiagnosticsIntro;

  /// No description provided for @webDiagnosticsDetectedMixedContentFailure.
  ///
  /// In en, this message translates to:
  /// **'Detected Mixed-Content Failure'**
  String get webDiagnosticsDetectedMixedContentFailure;

  /// No description provided for @webDiagnosticsDetectedCorsPreflightFailure.
  ///
  /// In en, this message translates to:
  /// **'Detected CORS/Preflight Failure'**
  String get webDiagnosticsDetectedCorsPreflightFailure;

  /// No description provided for @webDiagnosticsMixedContentFailureBody.
  ///
  /// In en, this message translates to:
  /// **'Moon TV detected an HTTPS page trying to call an HTTP server URL. Browsers block this request before it reaches your server.'**
  String get webDiagnosticsMixedContentFailureBody;

  /// No description provided for @webDiagnosticsCorsFailureBody.
  ///
  /// In en, this message translates to:
  /// **'Moon TV detected a browser-level request failure that is commonly caused by missing CORS or preflight headers on the media server.'**
  String get webDiagnosticsCorsFailureBody;

  /// Target URL shown in diagnostics summary
  ///
  /// In en, this message translates to:
  /// **'Target URL: {url}'**
  String webDiagnosticsTargetUrl(String url);

  /// Error detail shown in diagnostics summary
  ///
  /// In en, this message translates to:
  /// **'Detail: {detail}'**
  String webDiagnosticsDetail(String detail);

  /// No description provided for @webDiagnosticsCurrentRuntimeContext.
  ///
  /// In en, this message translates to:
  /// **'Current Runtime Context'**
  String get webDiagnosticsCurrentRuntimeContext;

  /// No description provided for @webDiagnosticsOrigin.
  ///
  /// In en, this message translates to:
  /// **'Origin'**
  String get webDiagnosticsOrigin;

  /// No description provided for @webDiagnosticsScheme.
  ///
  /// In en, this message translates to:
  /// **'Scheme'**
  String get webDiagnosticsScheme;

  /// No description provided for @webDiagnosticsPluginMode.
  ///
  /// In en, this message translates to:
  /// **'Plugin Mode'**
  String get webDiagnosticsPluginMode;

  /// No description provided for @webDiagnosticsWebRtcScan.
  ///
  /// In en, this message translates to:
  /// **'WebRTC Scan'**
  String get webDiagnosticsWebRtcScan;

  /// No description provided for @webDiagnosticsForcedServerUrl.
  ///
  /// In en, this message translates to:
  /// **'Forced Server URL'**
  String get webDiagnosticsForcedServerUrl;

  /// No description provided for @webDiagnosticsDefaultServerUrl.
  ///
  /// In en, this message translates to:
  /// **'Default Server URL'**
  String get webDiagnosticsDefaultServerUrl;

  /// No description provided for @webDiagnosticsDiscoveryProxyUrl.
  ///
  /// In en, this message translates to:
  /// **'Discovery Proxy URL'**
  String get webDiagnosticsDiscoveryProxyUrl;

  /// No description provided for @notConfigured.
  ///
  /// In en, this message translates to:
  /// **'not configured'**
  String get notConfigured;

  /// No description provided for @webDiagnosticsMixedContent.
  ///
  /// In en, this message translates to:
  /// **'Mixed Content'**
  String get webDiagnosticsMixedContent;

  /// No description provided for @webDiagnosticsMixedContentDetected.
  ///
  /// In en, this message translates to:
  /// **'This page is loaded over HTTPS, but one or more configured URLs are HTTP. Browsers block HTTPS pages from calling HTTP APIs.'**
  String get webDiagnosticsMixedContentDetected;

  /// No description provided for @webDiagnosticsMixedContentFix.
  ///
  /// In en, this message translates to:
  /// **'Fix: serve your media server or proxy endpoint via HTTPS, or load Moon TV over HTTP on trusted local networks only.'**
  String get webDiagnosticsMixedContentFix;

  /// No description provided for @webDiagnosticsNoMixedContentDetected.
  ///
  /// In en, this message translates to:
  /// **'No obvious mixed-content configuration detected from current runtime settings.'**
  String get webDiagnosticsNoMixedContentDetected;

  /// No description provided for @webDiagnosticsCorsChecklist.
  ///
  /// In en, this message translates to:
  /// **'CORS Checklist'**
  String get webDiagnosticsCorsChecklist;

  /// No description provided for @webDiagnosticsCorsChecklistItem1.
  ///
  /// In en, this message translates to:
  /// **'• Allow the browser origin in Access-Control-Allow-Origin.'**
  String get webDiagnosticsCorsChecklistItem1;

  /// No description provided for @webDiagnosticsCorsChecklistItem2.
  ///
  /// In en, this message translates to:
  /// **'• Include Authorization, X-Emby-Authorization, and X-Emby-Token in Access-Control-Allow-Headers.'**
  String get webDiagnosticsCorsChecklistItem2;

  /// No description provided for @webDiagnosticsCorsChecklistItem3.
  ///
  /// In en, this message translates to:
  /// **'• Expose Content-Range and Accept-Ranges for streaming and seek behavior.'**
  String get webDiagnosticsCorsChecklistItem3;

  /// No description provided for @webDiagnosticsCorsChecklistItem4.
  ///
  /// In en, this message translates to:
  /// **'• Return 204 to OPTIONS preflight requests.'**
  String get webDiagnosticsCorsChecklistItem4;

  /// No description provided for @webDiagnosticsHeaderSnippetTitle.
  ///
  /// In en, this message translates to:
  /// **'Example Header Snippet (nginx-style)'**
  String get webDiagnosticsHeaderSnippetTitle;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @webDiagnosticsNonWebNote.
  ///
  /// In en, this message translates to:
  /// **'This diagnostics route is intended for web builds. If you are seeing this on another platform, these checks may not apply.'**
  String get webDiagnosticsNonWebNote;

  /// No description provided for @backToServerSelect.
  ///
  /// In en, this message translates to:
  /// **'Back To Server Select'**
  String get backToServerSelect;

  /// No description provided for @signOutAllUsers.
  ///
  /// In en, this message translates to:
  /// **'Sign Out All Users'**
  String get signOutAllUsers;

  /// No description provided for @voiceSearchPermissionPermanentlyDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is permanently denied. Enable it in system settings.'**
  String get voiceSearchPermissionPermanentlyDenied;

  /// No description provided for @voiceSearchPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is required for voice search.'**
  String get voiceSearchPermissionRequired;

  /// No description provided for @voiceSearchNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Did not catch that. Try again.'**
  String get voiceSearchNoMatch;

  /// No description provided for @voiceSearchNoSpeechDetected.
  ///
  /// In en, this message translates to:
  /// **'No speech detected.'**
  String get voiceSearchNoSpeechDetected;

  /// No description provided for @voiceSearchMicrophoneError.
  ///
  /// In en, this message translates to:
  /// **'Microphone error.'**
  String get voiceSearchMicrophoneError;

  /// No description provided for @voiceSearchNeedsInternet.
  ///
  /// In en, this message translates to:
  /// **'Voice search needs internet.'**
  String get voiceSearchNeedsInternet;

  /// No description provided for @voiceSearchServiceBusy.
  ///
  /// In en, this message translates to:
  /// **'Voice service is busy. Try again.'**
  String get voiceSearchServiceBusy;

  /// No description provided for @microphonePermissionPermanentlyDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is permanently denied.'**
  String get microphonePermissionPermanentlyDenied;

  /// No description provided for @microphonePermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is denied.'**
  String get microphonePermissionDenied;

  /// No description provided for @speechRecognitionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is unavailable on this device.'**
  String get speechRecognitionUnavailable;

  /// No description provided for @openIosRoutePicker.
  ///
  /// In en, this message translates to:
  /// **'Open iOS route picker'**
  String get openIosRoutePicker;

  /// No description provided for @airPlayRoutePickerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'AirPlay route picker is unavailable on this device.'**
  String get airPlayRoutePickerUnavailable;

  /// No description provided for @videos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get videos;

  /// Tab label for trailers special features
  ///
  /// In en, this message translates to:
  /// **'Trailers'**
  String get trailers;

  /// No description provided for @programs.
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get programs;

  /// No description provided for @songs.
  ///
  /// In en, this message translates to:
  /// **'Songs'**
  String get songs;

  /// No description provided for @photoAlbums.
  ///
  /// In en, this message translates to:
  /// **'Photo Albums'**
  String get photoAlbums;

  /// No description provided for @photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos;

  /// No description provided for @people.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get people;

  /// No description provided for @recentlyReleasedEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Recently Released Episodes'**
  String get recentlyReleasedEpisodes;

  /// No description provided for @watchAgain.
  ///
  /// In en, this message translates to:
  /// **'Watch Again'**
  String get watchAgain;

  /// No description provided for @guestAppearances.
  ///
  /// In en, this message translates to:
  /// **'Guest Appearances'**
  String get guestAppearances;

  /// No description provided for @appearancesSeerr.
  ///
  /// In en, this message translates to:
  /// **'Appearances'**
  String get appearancesSeerr;

  /// No description provided for @crewContributionsSeerr.
  ///
  /// In en, this message translates to:
  /// **'Crew Contributions'**
  String get crewContributionsSeerr;

  /// No description provided for @watchWithGroup.
  ///
  /// In en, this message translates to:
  /// **'Watch with group'**
  String get watchWithGroup;

  /// No description provided for @errors.
  ///
  /// In en, this message translates to:
  /// **'Errors'**
  String get errors;

  /// No description provided for @warnings.
  ///
  /// In en, this message translates to:
  /// **'Warnings'**
  String get warnings;

  /// No description provided for @disk.
  ///
  /// In en, this message translates to:
  /// **'Disk'**
  String get disk;

  /// No description provided for @openInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in Browser'**
  String get openInBrowser;

  /// No description provided for @embeddedBrowserNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Embedded browser is not available on this platform.'**
  String get embeddedBrowserNotAvailable;

  /// No description provided for @adminRestartServerConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to restart the server?'**
  String get adminRestartServerConfirmation;

  /// No description provided for @adminShutdownServerConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to shut down the server? You will need to restart it manually.'**
  String get adminShutdownServerConfirmation;

  /// No description provided for @internal.
  ///
  /// In en, this message translates to:
  /// **'Internal'**
  String get internal;

  /// No description provided for @idle.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get idle;

  /// No description provided for @os.
  ///
  /// In en, this message translates to:
  /// **'OS'**
  String get os;

  /// No description provided for @adminNoUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get adminNoUsersFound;

  /// No description provided for @adminNoUsersMatchSearch.
  ///
  /// In en, this message translates to:
  /// **'No users match your search'**
  String get adminNoUsersMatchSearch;

  /// No description provided for @adminNoDevicesFound.
  ///
  /// In en, this message translates to:
  /// **'No devices found'**
  String get adminNoDevicesFound;

  /// No description provided for @adminNoDevicesMatchCurrentFilters.
  ///
  /// In en, this message translates to:
  /// **'No devices match the current filters'**
  String get adminNoDevicesMatchCurrentFilters;

  /// No description provided for @passwordSet.
  ///
  /// In en, this message translates to:
  /// **'Password set'**
  String get passwordSet;

  /// No description provided for @noPasswordConfigured.
  ///
  /// In en, this message translates to:
  /// **'No password configured'**
  String get noPasswordConfigured;

  /// No description provided for @remoteAccess.
  ///
  /// In en, this message translates to:
  /// **'Remote Access'**
  String get remoteAccess;

  /// No description provided for @localOnly.
  ///
  /// In en, this message translates to:
  /// **'Local Only'**
  String get localOnly;

  /// No description provided for @adminMediaAnalyticsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load media analytics'**
  String get adminMediaAnalyticsLoadFailed;

  /// No description provided for @analyticsCombinedAcrossLibraries.
  ///
  /// In en, this message translates to:
  /// **'Combined analytics across all media libraries.'**
  String get analyticsCombinedAcrossLibraries;

  /// No description provided for @analyticsTopArtists.
  ///
  /// In en, this message translates to:
  /// **'Top Artists'**
  String get analyticsTopArtists;

  /// No description provided for @analyticsTopAuthors.
  ///
  /// In en, this message translates to:
  /// **'Top Authors'**
  String get analyticsTopAuthors;

  /// No description provided for @analyticsTopContributors.
  ///
  /// In en, this message translates to:
  /// **'Top Contributors'**
  String get analyticsTopContributors;

  /// No description provided for @analyticsLibrariesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Library} other{{count} Libraries}}'**
  String analyticsLibrariesCount(int count);

  /// No description provided for @analyticsNoIndexedMediaTotals.
  ///
  /// In en, this message translates to:
  /// **'No indexed media totals are available for this selection yet.'**
  String get analyticsNoIndexedMediaTotals;

  /// No description provided for @analyticsLibraryDetails.
  ///
  /// In en, this message translates to:
  /// **'Library Details'**
  String get analyticsLibraryDetails;

  /// No description provided for @analyticsLibraryBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Library Breakdown'**
  String get analyticsLibraryBreakdown;

  /// No description provided for @analyticsNoLibrariesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No libraries are available.'**
  String get analyticsNoLibrariesAvailable;

  /// No description provided for @adminServerAdministrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Server Administration'**
  String get adminServerAdministrationTitle;

  /// No description provided for @adminServerPathData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get adminServerPathData;

  /// No description provided for @adminServerPathImageCache.
  ///
  /// In en, this message translates to:
  /// **'Image Cache'**
  String get adminServerPathImageCache;

  /// No description provided for @adminServerPathCache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get adminServerPathCache;

  /// No description provided for @adminServerPathLogs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get adminServerPathLogs;

  /// No description provided for @adminServerPathMetadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get adminServerPathMetadata;

  /// No description provided for @adminServerPathTranscode.
  ///
  /// In en, this message translates to:
  /// **'Transcode'**
  String get adminServerPathTranscode;

  /// No description provided for @adminServerPathWeb.
  ///
  /// In en, this message translates to:
  /// **'Web'**
  String get adminServerPathWeb;

  /// No description provided for @adminNoServerPathsReturned.
  ///
  /// In en, this message translates to:
  /// **'No server paths returned by this server.'**
  String get adminNoServerPathsReturned;

  /// No description provided for @adminPercentUsed.
  ///
  /// In en, this message translates to:
  /// **'{percent}% used'**
  String adminPercentUsed(int percent);

  /// No description provided for @userActivity.
  ///
  /// In en, this message translates to:
  /// **'User Activity'**
  String get userActivity;

  /// No description provided for @systemEvents.
  ///
  /// In en, this message translates to:
  /// **'System Events'**
  String get systemEvents;

  /// No description provided for @needsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs Attention'**
  String get needsAttention;

  /// No description provided for @adminDrawerSectionServer.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get adminDrawerSectionServer;

  /// No description provided for @adminDrawerSectionPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get adminDrawerSectionPlayback;

  /// No description provided for @adminDrawerSectionDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get adminDrawerSectionDevices;

  /// No description provided for @adminDrawerSectionAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get adminDrawerSectionAdvanced;

  /// No description provided for @adminDrawerSectionPlugins.
  ///
  /// In en, this message translates to:
  /// **'Plugins'**
  String get adminDrawerSectionPlugins;

  /// No description provided for @adminDrawerSectionLiveTv.
  ///
  /// In en, this message translates to:
  /// **'Live TV'**
  String get adminDrawerSectionLiveTv;

  /// No description provided for @homeVideos.
  ///
  /// In en, this message translates to:
  /// **'Home Videos'**
  String get homeVideos;

  /// No description provided for @mixedContent.
  ///
  /// In en, this message translates to:
  /// **'Mixed Content'**
  String get mixedContent;

  /// No description provided for @homeVideosAndPhotos.
  ///
  /// In en, this message translates to:
  /// **'Home Videos & Photos'**
  String get homeVideosAndPhotos;

  /// No description provided for @mixedMoviesAndShows.
  ///
  /// In en, this message translates to:
  /// **'Mixed Movies & Shows'**
  String get mixedMoviesAndShows;

  /// No description provided for @intelQuickSync.
  ///
  /// In en, this message translates to:
  /// **'Intel Quick Sync'**
  String get intelQuickSync;

  /// No description provided for @rockchipMpp.
  ///
  /// In en, this message translates to:
  /// **'Rockchip MPP'**
  String get rockchipMpp;

  /// No description provided for @dolbyVision.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision'**
  String get dolbyVision;

  /// No description provided for @noRecordingsFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been recorded yet. Find a program in the Guide and press Record, and it will be here when it has aired.'**
  String get noRecordingsFound;

  /// No description provided for @noImagePagesFoundInArchive.
  ///
  /// In en, this message translates to:
  /// **'No image pages found inside .{extension} archive.'**
  String noImagePagesFoundInArchive(String extension);

  /// No description provided for @embeddedRendererFailed.
  ///
  /// In en, this message translates to:
  /// **'Embedded renderer failed ({code}): {description}'**
  String embeddedRendererFailed(int code, String description);

  /// No description provided for @epubRendererFailed.
  ///
  /// In en, this message translates to:
  /// **'EPUB renderer failed ({code}): {description}'**
  String epubRendererFailed(int code, String description);

  /// No description provided for @missingLocalFileForReader.
  ///
  /// In en, this message translates to:
  /// **'Missing local file for reader: {uri}'**
  String missingLocalFileForReader(String uri);

  /// No description provided for @httpStatusWhileOpeningBookData.
  ///
  /// In en, this message translates to:
  /// **'HTTP {status} while opening book data from {uri}'**
  String httpStatusWhileOpeningBookData(int status, String uri);

  /// No description provided for @noReadableBookEndpointAvailable.
  ///
  /// In en, this message translates to:
  /// **'No readable book endpoint available'**
  String get noReadableBookEndpointAvailable;

  /// No description provided for @unsupportedComicArchiveFormat.
  ///
  /// In en, this message translates to:
  /// **'Unsupported comic archive format: .{extension}'**
  String unsupportedComicArchiveFormat(String extension);

  /// No description provided for @cbrExtractionPluginUnavailable.
  ///
  /// In en, this message translates to:
  /// **'CBR extraction plugin is not available on this platform.'**
  String get cbrExtractionPluginUnavailable;

  /// Shown on iPhone and iPad when a comic is a real RAR archive, 2026-11-16
  ///
  /// In en, this message translates to:
  /// **'This comic is a RAR archive (CBR), which this device cannot open. Comics saved as CBZ, CB7 or CBT open here.'**
  String get cbrNotSupportedOnThisDevice;

  /// Shown on iPhone and iPad when a comic is a real RAR (or 7z) archive, since 2026-11-17, when 7z comics stopped opening there too (security review). Replaces cbrNotSupportedOnThisDevice on iOS.
  ///
  /// In en, this message translates to:
  /// **'This comic is a RAR archive (CBR), which this device cannot open. Comics saved as CBZ or CBT open here.'**
  String get cbrNotSupportedNoCb7;

  /// Shown on iPhone and iPad when a comic is a 7z archive (CB7), since 2026-11-17 (security review: the only 7z reader for iOS carries an unfixed CVE).
  ///
  /// In en, this message translates to:
  /// **'This comic is a 7z archive (CB7), which this device cannot open. Comics saved as CBZ or CBT open here.'**
  String get cb7NotSupportedOnThisDevice;

  /// No description provided for @failedToExtractCbrArchive.
  ///
  /// In en, this message translates to:
  /// **'Failed to extract .cbr archive.'**
  String get failedToExtractCbrArchive;

  /// No description provided for @cb7ExtractionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'CB7 extraction is not available on this platform.'**
  String get cb7ExtractionUnavailable;

  /// No description provided for @cb7ExtractionPluginUnavailable.
  ///
  /// In en, this message translates to:
  /// **'CB7 extraction plugin is not available on this platform.'**
  String get cb7ExtractionPluginUnavailable;

  /// No description provided for @closeGenrePanel.
  ///
  /// In en, this message translates to:
  /// **'Close genre panel'**
  String get closeGenrePanel;

  /// No description provided for @loadingShuffle.
  ///
  /// In en, this message translates to:
  /// **'Loading shuffle...'**
  String get loadingShuffle;

  /// No description provided for @libraryShuffleLabel.
  ///
  /// In en, this message translates to:
  /// **'LIBRARY SHUFFLE'**
  String get libraryShuffleLabel;

  /// No description provided for @randomShuffleLabel.
  ///
  /// In en, this message translates to:
  /// **'RANDOM SHUFFLE'**
  String get randomShuffleLabel;

  /// No description provided for @genresShuffleLabel.
  ///
  /// In en, this message translates to:
  /// **'GENRES SHUFFLE'**
  String get genresShuffleLabel;

  /// No description provided for @autoHdrSwitching.
  ///
  /// In en, this message translates to:
  /// **'Auto HDR Switching'**
  String get autoHdrSwitching;

  /// No description provided for @autoHdrSwitchingDescription.
  ///
  /// In en, this message translates to:
  /// **'Automatically enable HDR for HDR video playback and restore display mode on exit.'**
  String get autoHdrSwitchingDescription;

  /// No description provided for @whenFullscreen.
  ///
  /// In en, this message translates to:
  /// **'When fullscreen'**
  String get whenFullscreen;

  /// No description provided for @changeArtwork.
  ///
  /// In en, this message translates to:
  /// **'Change Artwork'**
  String get changeArtwork;

  /// No description provided for @missing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get missing;

  /// No description provided for @transcodingLimits.
  ///
  /// In en, this message translates to:
  /// **'Streaming Quality'**
  String get transcodingLimits;

  /// No description provided for @clearAllArtworkButton.
  ///
  /// In en, this message translates to:
  /// **'Clear all artwork?'**
  String get clearAllArtworkButton;

  /// No description provided for @clearAllArtworkWarning.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all downloaded artwork?'**
  String get clearAllArtworkWarning;

  /// No description provided for @confirmClear.
  ///
  /// In en, this message translates to:
  /// **'Confirm Clear'**
  String get confirmClear;

  /// Confirmation message when clearing a specific artwork
  ///
  /// In en, this message translates to:
  /// **'Are you sure you would like to clear this {itemType}?'**
  String confirmClearMessage(String itemType);

  /// No description provided for @uploadButton.
  ///
  /// In en, this message translates to:
  /// **'Upload?'**
  String get uploadButton;

  /// No description provided for @resolutionLabel.
  ///
  /// In en, this message translates to:
  /// **'Resolution: '**
  String get resolutionLabel;

  /// No description provided for @onlyShowInterfaceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Only show artwork in interface language'**
  String get onlyShowInterfaceLanguage;

  /// No description provided for @confirmClearAll.
  ///
  /// In en, this message translates to:
  /// **'Confirm Clear All'**
  String get confirmClearAll;

  /// No description provided for @imageUploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Image uploaded successfully!'**
  String get imageUploadSuccess;

  /// No description provided for @imageUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload image: {error}'**
  String imageUploadFailed(String error);

  /// No description provided for @imageDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to set image: {error}'**
  String imageDownloadFailed(String error);

  /// No description provided for @imageDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete image: {error}'**
  String imageDeleteFailed(String error);

  /// No description provided for @clearAllArtworkFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to clear all artwork: {error}'**
  String clearAllArtworkFailed(String error);

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @posterCategory.
  ///
  /// In en, this message translates to:
  /// **'Poster'**
  String get posterCategory;

  /// No description provided for @backdropsCategory.
  ///
  /// In en, this message translates to:
  /// **'Backdrops'**
  String get backdropsCategory;

  /// No description provided for @bannerCategory.
  ///
  /// In en, this message translates to:
  /// **'Banner'**
  String get bannerCategory;

  /// No description provided for @logoCategory.
  ///
  /// In en, this message translates to:
  /// **'Logo'**
  String get logoCategory;

  /// No description provided for @thumbnailCategory.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail'**
  String get thumbnailCategory;

  /// No description provided for @artCategory.
  ///
  /// In en, this message translates to:
  /// **'Art'**
  String get artCategory;

  /// No description provided for @discArtCategory.
  ///
  /// In en, this message translates to:
  /// **'Disc Art'**
  String get discArtCategory;

  /// No description provided for @screenshotCategory.
  ///
  /// In en, this message translates to:
  /// **'Screenshot'**
  String get screenshotCategory;

  /// No description provided for @boxCoverCategory.
  ///
  /// In en, this message translates to:
  /// **'Box Cover'**
  String get boxCoverCategory;

  /// No description provided for @boxRearCoverCategory.
  ///
  /// In en, this message translates to:
  /// **'Box Rear Cover'**
  String get boxRearCoverCategory;

  /// No description provided for @menuArtCategory.
  ///
  /// In en, this message translates to:
  /// **'Menu Art'**
  String get menuArtCategory;

  /// No description provided for @confirmItemPoster.
  ///
  /// In en, this message translates to:
  /// **'poster'**
  String get confirmItemPoster;

  /// No description provided for @confirmItemBackdrop.
  ///
  /// In en, this message translates to:
  /// **'backdrop'**
  String get confirmItemBackdrop;

  /// No description provided for @confirmItemBanner.
  ///
  /// In en, this message translates to:
  /// **'banner'**
  String get confirmItemBanner;

  /// No description provided for @confirmItemLogo.
  ///
  /// In en, this message translates to:
  /// **'logo'**
  String get confirmItemLogo;

  /// No description provided for @confirmItemThumbnail.
  ///
  /// In en, this message translates to:
  /// **'thumbnail'**
  String get confirmItemThumbnail;

  /// No description provided for @confirmItemArt.
  ///
  /// In en, this message translates to:
  /// **'art'**
  String get confirmItemArt;

  /// No description provided for @confirmItemDiscArt.
  ///
  /// In en, this message translates to:
  /// **'disc art'**
  String get confirmItemDiscArt;

  /// No description provided for @confirmItemScreenshot.
  ///
  /// In en, this message translates to:
  /// **'screenshot'**
  String get confirmItemScreenshot;

  /// No description provided for @confirmItemBoxCover.
  ///
  /// In en, this message translates to:
  /// **'box cover'**
  String get confirmItemBoxCover;

  /// No description provided for @confirmItemBoxRearCover.
  ///
  /// In en, this message translates to:
  /// **'box rear cover'**
  String get confirmItemBoxRearCover;

  /// No description provided for @confirmItemMenuArt.
  ///
  /// In en, this message translates to:
  /// **'menu art'**
  String get confirmItemMenuArt;

  /// No description provided for @resolutionAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get resolutionAll;

  /// No description provided for @resolutionHigh.
  ///
  /// In en, this message translates to:
  /// **'High (1080p+)'**
  String get resolutionHigh;

  /// No description provided for @resolutionMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium (720p)'**
  String get resolutionMedium;

  /// No description provided for @resolutionLow.
  ///
  /// In en, this message translates to:
  /// **'Low (<720p)'**
  String get resolutionLow;

  /// Title of the artwork source-provider filter dialog
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get sources;

  /// No description provided for @audiobookChapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get audiobookChapters;

  /// No description provided for @audiobookBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get audiobookBookmarks;

  /// No description provided for @audiobookNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get audiobookNotes;

  /// No description provided for @audiobookQueue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get audiobookQueue;

  /// No description provided for @audiobookTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get audiobookTimeline;

  /// No description provided for @audiobookTimelineEmpty.
  ///
  /// In en, this message translates to:
  /// **'Timeline is empty'**
  String get audiobookTimelineEmpty;

  /// No description provided for @audiobookFocusedTimeline.
  ///
  /// In en, this message translates to:
  /// **'Focused Timeline'**
  String get audiobookFocusedTimeline;

  /// No description provided for @audiobookExportBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Export Bookmarks'**
  String get audiobookExportBookmarks;

  /// No description provided for @audiobookExportNotes.
  ///
  /// In en, this message translates to:
  /// **'Export Notes'**
  String get audiobookExportNotes;

  /// No description provided for @audiobookExportAll.
  ///
  /// In en, this message translates to:
  /// **'Export All'**
  String get audiobookExportAll;

  /// No description provided for @audiobookExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Exported to {path}'**
  String audiobookExportSuccess(String path);

  /// No description provided for @audiobookExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String audiobookExportFailed(String error);

  /// Snack bar when exporting audiobook bookmarks or notes to a file fails. Replaces audiobookExportFailed, which carried the failure's own text. No error text.
  ///
  /// In en, this message translates to:
  /// **'The export didn\'t work. Try again in a moment.'**
  String get audiobookExportDidNotWork;

  /// No description provided for @audiobookLyrics.
  ///
  /// In en, this message translates to:
  /// **'Lyrics'**
  String get audiobookLyrics;

  /// No description provided for @audiobookAddBookmark.
  ///
  /// In en, this message translates to:
  /// **'Add bookmark'**
  String get audiobookAddBookmark;

  /// No description provided for @audiobookAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get audiobookAddNote;

  /// No description provided for @audiobookEditNote.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get audiobookEditNote;

  /// No description provided for @audiobookNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Write a note for this moment'**
  String get audiobookNoteHint;

  /// No description provided for @audiobookSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get audiobookSleepTimer;

  /// No description provided for @audiobookSleepOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get audiobookSleepOff;

  /// No description provided for @audiobookSleepEndOfChapter.
  ///
  /// In en, this message translates to:
  /// **'End of chapter'**
  String get audiobookSleepEndOfChapter;

  /// No description provided for @audiobookSleepCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get audiobookSleepCustom;

  /// No description provided for @audiobookSleepRemaining.
  ///
  /// In en, this message translates to:
  /// **'{remaining} left'**
  String audiobookSleepRemaining(String remaining);

  /// No description provided for @audiobookSleepMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 min} other{{count} min}}'**
  String audiobookSleepMinutes(int count);

  /// No description provided for @audiobookPlaybackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get audiobookPlaybackSpeed;

  /// No description provided for @audiobookRemainingTime.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get audiobookRemainingTime;

  /// No description provided for @audiobookElapsedTime.
  ///
  /// In en, this message translates to:
  /// **'Elapsed'**
  String get audiobookElapsedTime;

  /// No description provided for @audiobookSkipBackSeconds.
  ///
  /// In en, this message translates to:
  /// **'Back {seconds}s'**
  String audiobookSkipBackSeconds(int seconds);

  /// No description provided for @audiobookSkipForwardSeconds.
  ///
  /// In en, this message translates to:
  /// **'Forward {seconds}s'**
  String audiobookSkipForwardSeconds(int seconds);

  /// No description provided for @audiobookPreviousChapter.
  ///
  /// In en, this message translates to:
  /// **'Previous chapter'**
  String get audiobookPreviousChapter;

  /// No description provided for @audiobookNextChapter.
  ///
  /// In en, this message translates to:
  /// **'Next chapter'**
  String get audiobookNextChapter;

  /// No description provided for @audiobookChapterIndicator.
  ///
  /// In en, this message translates to:
  /// **'Chapter {current} of {total}'**
  String audiobookChapterIndicator(int current, int total);

  /// No description provided for @audiobookNoChapters.
  ///
  /// In en, this message translates to:
  /// **'No chapters'**
  String get audiobookNoChapters;

  /// No description provided for @audiobookNoBookmarks.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet'**
  String get audiobookNoBookmarks;

  /// No description provided for @audiobookNoNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes yet'**
  String get audiobookNoNotes;

  /// No description provided for @audiobookBookmarkAdded.
  ///
  /// In en, this message translates to:
  /// **'Bookmark added at {position}'**
  String audiobookBookmarkAdded(String position);

  /// No description provided for @audiobookSpeedReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to 1.0x'**
  String get audiobookSpeedReset;

  /// No description provided for @audiobookSpeedCustomLabel.
  ///
  /// In en, this message translates to:
  /// **'{value}x'**
  String audiobookSpeedCustomLabel(String value);

  /// No description provided for @audiobookSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get audiobookSave;

  /// No description provided for @audiobookCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get audiobookCancel;

  /// No description provided for @audiobookDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get audiobookDelete;

  /// Title for the subtitle preferences settings section
  ///
  /// In en, this message translates to:
  /// **'Subtitle Settings'**
  String get subtitlePreferences;

  /// Description for the subtitle preferences settings section
  ///
  /// In en, this message translates to:
  /// **'Change subtitle modes, default languages, appearance, and rendering options.'**
  String get subtitlePreferencesDescription;

  /// Header for subtitle rendering settings
  ///
  /// In en, this message translates to:
  /// **'Subtitle Rendering'**
  String get subtitleRendering;

  /// Title for details display options dialog
  ///
  /// In en, this message translates to:
  /// **'Display Options'**
  String get displayOptions;

  /// Sort option for crew/cast contributions in ascending release date order
  ///
  /// In en, this message translates to:
  /// **'Release Date (Ascending)'**
  String get releaseDateAscending;

  /// Sort option for crew/cast contributions in descending release date order
  ///
  /// In en, this message translates to:
  /// **'Release Date (Descending)'**
  String get releaseDateDescending;

  /// Section header for grouping person contributions
  ///
  /// In en, this message translates to:
  /// **'Group Contributions'**
  String get groupContributions;

  /// Option to group multiple roles for a person
  ///
  /// In en, this message translates to:
  /// **'Group multiple roles'**
  String get groupMultipleRoles;

  /// Title for library write access warning dialog
  ///
  /// In en, this message translates to:
  /// **'Library Write Access Warning'**
  String get libraryWriteAccessWarningTitle;

  /// Section header for write access troubleshooting
  ///
  /// In en, this message translates to:
  /// **'How to fix this:'**
  String get libraryWriteAccessHowToFix;

  /// Troubleshooting steps for write access issues
  ///
  /// In en, this message translates to:
  /// **'1. Grant write permissions to the Jellyfin service user (e.g., jellyfin or Docker PUID/PGID) for your media library folders on the server.\n\n2. Or, go to your Jellyfin Dashboard -> Libraries, edit this library, and disable \'Save artwork into media folders\' to store artwork in Jellyfin\'s internal database.'**
  String get libraryWriteAccessFixSteps;

  /// Dismiss button text
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// Proactive warning message about server write access
  ///
  /// In en, this message translates to:
  /// **'Your \'{libraryName}\' library is configured to save artwork directly into the media folders (\'Save artwork into media folders\' is enabled). However, Jellyfin has tested write access and does not have permission to write files into this directory:\n\n{failedPath}'**
  String libraryWriteAccessProactiveBody(String libraryName, String failedPath);

  /// Reactive error warning message when artwork update fails
  ///
  /// In en, this message translates to:
  /// **'It looks like Jellyfin failed to update the artwork. Your library is configured to save artwork directly into the media folders (\'Save artwork into media folders\' is enabled). This error typically occurs when the Jellyfin server process does not have permission to write files into your media directories.'**
  String get libraryWriteAccessReactiveBody;

  /// No description provided for @externalLists.
  ///
  /// In en, this message translates to:
  /// **'External Lists'**
  String get externalLists;

  /// No description provided for @replay.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get replay;

  /// No description provided for @fileInformation.
  ///
  /// In en, this message translates to:
  /// **'File Information'**
  String get fileInformation;

  /// No description provided for @fileSizeFormat.
  ///
  /// In en, this message translates to:
  /// **'Size: {size}  •  Format: {format}'**
  String fileSizeFormat(Object size, Object format);

  /// No description provided for @showAllAudioTracks.
  ///
  /// In en, this message translates to:
  /// **'Show All ({count}) Audio Tracks'**
  String showAllAudioTracks(int count);

  /// No description provided for @showAllSubtitleTracks.
  ///
  /// In en, this message translates to:
  /// **'Show All ({count}) Subtitle Tracks'**
  String showAllSubtitleTracks(int count);

  /// No description provided for @checkingDirectPlay.
  ///
  /// In en, this message translates to:
  /// **'Checking Direct Play capability...'**
  String get checkingDirectPlay;

  /// No description provided for @directPlayCapabilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Direct Play Capability: '**
  String get directPlayCapabilityLabel;

  /// No description provided for @forced.
  ///
  /// In en, this message translates to:
  /// **'Forced'**
  String get forced;

  /// No description provided for @transcodeContainerNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Container format is not supported by the player.'**
  String get transcodeContainerNotSupported;

  /// No description provided for @transcodeVideoCodecNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Video codec is not supported.'**
  String get transcodeVideoCodecNotSupported;

  /// No description provided for @transcodeAudioCodecNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Audio codec is not supported.'**
  String get transcodeAudioCodecNotSupported;

  /// No description provided for @transcodeSubtitleCodecNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Subtitle format is not supported (requires burning).'**
  String get transcodeSubtitleCodecNotSupported;

  /// No description provided for @transcodeAudioProfileNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Audio profile is not supported.'**
  String get transcodeAudioProfileNotSupported;

  /// No description provided for @transcodeVideoProfileNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Video profile is not supported.'**
  String get transcodeVideoProfileNotSupported;

  /// No description provided for @transcodeVideoLevelNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Video level is not supported.'**
  String get transcodeVideoLevelNotSupported;

  /// No description provided for @transcodeVideoResolutionNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Video resolution is not supported by this device.'**
  String get transcodeVideoResolutionNotSupported;

  /// No description provided for @transcodeVideoBitDepthNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Video bit depth is not supported.'**
  String get transcodeVideoBitDepthNotSupported;

  /// No description provided for @transcodeVideoFramerateNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Video framerate is not supported.'**
  String get transcodeVideoFramerateNotSupported;

  /// No description provided for @transcodeContainerBitrateExceedsLimit.
  ///
  /// In en, this message translates to:
  /// **'File bitrate exceeds player streaming limit.'**
  String get transcodeContainerBitrateExceedsLimit;

  /// No description provided for @transcodeVideoBitrateExceedsLimit.
  ///
  /// In en, this message translates to:
  /// **'Video bitrate exceeds streaming limit.'**
  String get transcodeVideoBitrateExceedsLimit;

  /// No description provided for @transcodeAudioBitrateExceedsLimit.
  ///
  /// In en, this message translates to:
  /// **'Audio bitrate exceeds streaming limit.'**
  String get transcodeAudioBitrateExceedsLimit;

  /// No description provided for @transcodeAudioChannelsNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Number of audio channels is not supported.'**
  String get transcodeAudioChannelsNotSupported;

  /// No description provided for @sortAlphabetical.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical'**
  String get sortAlphabetical;

  /// No description provided for @sortReleaseAscending.
  ///
  /// In en, this message translates to:
  /// **'Release Order (Ascending)'**
  String get sortReleaseAscending;

  /// No description provided for @sortReleaseDescending.
  ///
  /// In en, this message translates to:
  /// **'Release Order (Descending)'**
  String get sortReleaseDescending;

  /// No description provided for @sortCustomDragDrop.
  ///
  /// In en, this message translates to:
  /// **'Custom (Drag-and-Drop)'**
  String get sortCustomDragDrop;

  /// No description provided for @playlistSortOptions.
  ///
  /// In en, this message translates to:
  /// **'Playlist Sort Options'**
  String get playlistSortOptions;

  /// No description provided for @resetSort.
  ///
  /// In en, this message translates to:
  /// **'Reset Sort'**
  String get resetSort;

  /// No description provided for @rewatchSeasonEpisode.
  ///
  /// In en, this message translates to:
  /// **'Rewatch S{season}:E{episode}'**
  String rewatchSeasonEpisode(int season, int episode);

  /// No description provided for @rewatchPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Rewatch Playlist'**
  String get rewatchPlaylist;

  /// No description provided for @noSubtitlesFound.
  ///
  /// In en, this message translates to:
  /// **'No subtitles found.'**
  String get noSubtitlesFound;

  /// No description provided for @adminControls.
  ///
  /// In en, this message translates to:
  /// **'Admin Controls'**
  String get adminControls;

  /// Title of the setting that selects the Flutter rendering engine (Impeller vs. legacy).
  ///
  /// In en, this message translates to:
  /// **'Rendering engine (Impeller)'**
  String get impellerRendering;

  /// Explanatory description under the rendering engine setting.
  ///
  /// In en, this message translates to:
  /// **'Impeller is Flutter\'s modern GPU renderer for smoother animations and less stutter. On some TV boxes and older GPUs it can cause glitches or black video; switch it Off if you see those. Automatic picks the best default for your device. Restart Moon TV to apply.'**
  String get impellerRenderingSubtitle;

  /// No description provided for @impellerAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get impellerAuto;

  /// No description provided for @impellerOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get impellerOn;

  /// No description provided for @impellerOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get impellerOff;

  /// Title of the dialog shown after changing the rendering engine.
  ///
  /// In en, this message translates to:
  /// **'Restart required'**
  String get impellerRestartTitle;

  /// Body of the dialog shown after changing the rendering engine.
  ///
  /// In en, this message translates to:
  /// **'Moon TV needs to restart to change the rendering engine. Close the app now, then reopen it to apply.'**
  String get impellerRestartMessage;

  /// Button that closes the app so the new rendering engine takes effect on next launch.
  ///
  /// In en, this message translates to:
  /// **'Close app now'**
  String get impellerCloseNow;

  /// Dropdown option to refresh/rescan a single library
  ///
  /// In en, this message translates to:
  /// **'Refresh Library'**
  String get adminRefreshLibrary;

  /// Floating action button text to refresh all libraries
  ///
  /// In en, this message translates to:
  /// **'Refresh All Libraries'**
  String get adminRefreshAllLibraries;

  /// Repository sort option, oldest added first
  ///
  /// In en, this message translates to:
  /// **'Date Added (Oldest First)'**
  String get adminRepoSortDateOldest;

  /// Repository sort option, newest added first
  ///
  /// In en, this message translates to:
  /// **'Date Added (Newest First)'**
  String get adminRepoSortDateNewest;

  /// Repository sort option, alphabetical ascending
  ///
  /// In en, this message translates to:
  /// **'Alphabetical (A to Z)'**
  String get adminRepoSortNameAsc;

  /// Repository sort option, alphabetical descending
  ///
  /// In en, this message translates to:
  /// **'Alphabetical (Z to A)'**
  String get adminRepoSortNameDesc;

  /// Progress label shown while server analytics load
  ///
  /// In en, this message translates to:
  /// **'Loading Server Analytics... {percentage}%'**
  String adminAnalyticsLoadingProgress(int percentage);

  /// Chapter image resolution option that matches the source resolution
  ///
  /// In en, this message translates to:
  /// **'Match source'**
  String get adminLibChapterImageResolutionMatchSource;

  /// No description provided for @imdbTop250Movies.
  ///
  /// In en, this message translates to:
  /// **'IMDb Top 250 Movies'**
  String get imdbTop250Movies;

  /// No description provided for @imdbTop250TvShows.
  ///
  /// In en, this message translates to:
  /// **'IMDb Top 250 TV Shows'**
  String get imdbTop250TvShows;

  /// No description provided for @imdbMostPopularMovies.
  ///
  /// In en, this message translates to:
  /// **'IMDb Most Popular Movies'**
  String get imdbMostPopularMovies;

  /// No description provided for @imdbMostPopularTvShows.
  ///
  /// In en, this message translates to:
  /// **'IMDb Most Popular TV Shows'**
  String get imdbMostPopularTvShows;

  /// No description provided for @imdbLowestRatedMovies.
  ///
  /// In en, this message translates to:
  /// **'IMDb Lowest Rated Movies'**
  String get imdbLowestRatedMovies;

  /// No description provided for @imdbTopEnglishMovies.
  ///
  /// In en, this message translates to:
  /// **'IMDb Top Rated English Movies'**
  String get imdbTopEnglishMovies;

  /// Button label to add media to the user's Seerr watchlist
  ///
  /// In en, this message translates to:
  /// **'Add to Watchlist'**
  String get addToWatchlist;

  /// Button label to remove media from the user's Seerr watchlist
  ///
  /// In en, this message translates to:
  /// **'Remove from Watchlist'**
  String get removeFromWatchlist;

  /// Snackbar shown when adding/removing a Seerr watchlist item fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update watchlist'**
  String get watchlistUpdateFailed;

  /// Column header above the editable fields used to search metadata providers in the Identify dialog
  ///
  /// In en, this message translates to:
  /// **'Search Parameters'**
  String get adminSearchParameters;

  /// Column header above the read-only values currently stored on the item in the Identify dialog
  ///
  /// In en, this message translates to:
  /// **'Current Metadata'**
  String get adminCurrentMetadata;

  /// Label for the release year field in the Identify dialog
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get adminLabelYear;

  /// Label for the IMDb identifier field in the Identify dialog. IMDb is a brand name and is normally left untranslated
  ///
  /// In en, this message translates to:
  /// **'IMDb Id'**
  String get adminLabelImdbId;

  /// Label for the TheMovieDb movie identifier field in the Identify dialog. TheMovieDb is a brand name and is normally left untranslated
  ///
  /// In en, this message translates to:
  /// **'TheMovieDb Movie Id'**
  String get adminLabelTmdbMovieId;

  /// Label for the TheMovieDb collection identifier field in the Identify dialog. TheMovieDb is a brand name and is normally left untranslated
  ///
  /// In en, this message translates to:
  /// **'TheMovieDb Box Set Id'**
  String get adminLabelTmdbBoxSetId;

  /// Label for the TheTVDB collection identifier field in the Identify dialog. TheTVDB is a brand name and is normally left untranslated
  ///
  /// In en, this message translates to:
  /// **'TheTVDB Box Set Id'**
  String get adminLabelTvdbBoxSetId;

  /// Label for the numeric TheTVDB identifier field in the Identify dialog. TheTVDB is a brand name and is normally left untranslated
  ///
  /// In en, this message translates to:
  /// **'TheTVDB Numerical Id'**
  String get adminLabelTvdbId;

  /// Label for the TheTVDB slug identifier field in the Identify dialog. TheTVDB is a brand name and is normally left untranslated
  ///
  /// In en, this message translates to:
  /// **'TheTVDB Slug Movie Id'**
  String get adminLabelTvdbSlug;

  /// Checkbox label in the confirmation dialog shown before applying an identified metadata match
  ///
  /// In en, this message translates to:
  /// **'Replace existing images'**
  String get adminReplaceImages;

  /// Tooltip on the button that returns from the Identify results list to the search form
  ///
  /// In en, this message translates to:
  /// **'Back to Search Criteria'**
  String get adminBackToSearch;

  /// Section header in the library display dialog for grouping options
  ///
  /// In en, this message translates to:
  /// **'Grouping'**
  String get grouping;

  /// Checkbox label to group playlists by their media type category
  ///
  /// In en, this message translates to:
  /// **'Group by Type'**
  String get groupByType;

  /// Section header in the library display dialog for filtering playlist categories
  ///
  /// In en, this message translates to:
  /// **'Playlist Types'**
  String get playlistTypes;

  /// Filter checkbox label for video playlists
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get playlistTypeVideo;

  /// Filter checkbox label for audio/music playlists
  ///
  /// In en, this message translates to:
  /// **'Audio (Music)'**
  String get playlistTypeAudio;

  /// Filter checkbox label for audiobook playlists
  ///
  /// In en, this message translates to:
  /// **'Audiobook'**
  String get playlistTypeAudiobook;

  /// Filter checkbox label for book playlists
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get playlistTypeBook;

  /// Filter checkbox label for photo playlists
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get playlistTypePhoto;

  /// Filter checkbox label for mixed media playlists
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get playlistTypeMixed;

  /// Section header above video playlists when Group by Type is enabled
  ///
  /// In en, this message translates to:
  /// **'Video Playlists'**
  String get videoPlaylistsSection;

  /// Section header above audio playlists when Group by Type is enabled
  ///
  /// In en, this message translates to:
  /// **'Audio Playlists'**
  String get audioPlaylistsSection;

  /// Section header above audiobook playlists when Group by Type is enabled
  ///
  /// In en, this message translates to:
  /// **'Audiobook Playlists'**
  String get audiobookPlaylistsSection;

  /// Section header above book playlists when Group by Type is enabled
  ///
  /// In en, this message translates to:
  /// **'Book Playlists'**
  String get bookPlaylistsSection;

  /// Section header above photo playlists when Group by Type is enabled
  ///
  /// In en, this message translates to:
  /// **'Photo Playlists'**
  String get photoPlaylistsSection;

  /// Section header above mixed playlists when Group by Type is enabled
  ///
  /// In en, this message translates to:
  /// **'Mixed Playlists'**
  String get mixedPlaylistsSection;

  /// Setting title for what is shown next to the playback progress bar
  ///
  /// In en, this message translates to:
  /// **'Progress Bar Time'**
  String get playbackTimeDisplay;

  /// Setting description for the progress bar time option
  ///
  /// In en, this message translates to:
  /// **'Choose which time labels appear around the playback progress bar.'**
  String get settingsPlaybackTimeDisplayDescription;

  /// Progress bar time option showing the full runtime
  ///
  /// In en, this message translates to:
  /// **'Total duration'**
  String get playbackTimeTotal;

  /// Progress bar time option showing how much is left to play
  ///
  /// In en, this message translates to:
  /// **'Time remaining'**
  String get playbackTimeRemaining;

  /// Progress bar time option showing the clock time playback finishes
  ///
  /// In en, this message translates to:
  /// **'Ends at'**
  String get playbackTimeEndsAt;

  /// Progress bar time option showing how far into the item playback is
  ///
  /// In en, this message translates to:
  /// **'Time elapsed'**
  String get playbackTimeElapsed;

  /// Section header above the video progress bar time slots
  ///
  /// In en, this message translates to:
  /// **'Video Player'**
  String get playbackTimeVideoSection;

  /// Section header above the music progress bar time option
  ///
  /// In en, this message translates to:
  /// **'Music Player'**
  String get playbackTimeMusicSection;

  /// Setting description for a single progress bar time slot
  ///
  /// In en, this message translates to:
  /// **'Choose what is shown here, or hide it.'**
  String get playbackTimeSlotDescription;

  /// Progress bar time slot above the bar on the left
  ///
  /// In en, this message translates to:
  /// **'Above bar, left'**
  String get playbackTimeAboveBarLeft;

  /// Progress bar time slot above the bar in the center
  ///
  /// In en, this message translates to:
  /// **'Above bar, center'**
  String get playbackTimeAboveBarCenter;

  /// Progress bar time slot above the bar on the right
  ///
  /// In en, this message translates to:
  /// **'Above bar, right'**
  String get playbackTimeAboveBarRight;

  /// Progress bar time slot below the bar on the left
  ///
  /// In en, this message translates to:
  /// **'Below bar, left'**
  String get playbackTimeBelowBarLeft;

  /// Progress bar time slot below the bar in the center
  ///
  /// In en, this message translates to:
  /// **'Below bar, center'**
  String get playbackTimeBelowBarCenter;

  /// Progress bar time slot below the bar on the right
  ///
  /// In en, this message translates to:
  /// **'Below bar, right'**
  String get playbackTimeBelowBarRight;

  /// Setting description for the music progress bar time option
  ///
  /// In en, this message translates to:
  /// **'Choose what is shown on the right side of the music progress bar.'**
  String get settingsMusicPlaybackTimeDescription;

  /// Dialog title and button label for library group by options
  ///
  /// In en, this message translates to:
  /// **'Group By'**
  String get groupByTitle;

  /// Option to group library items by release decade
  ///
  /// In en, this message translates to:
  /// **'Decade (Year)'**
  String get groupByDecade;

  /// Option to group library items by parental rating
  ///
  /// In en, this message translates to:
  /// **'Parental Rating'**
  String get groupByParentalRating;

  /// Option to group library items by production studio
  ///
  /// In en, this message translates to:
  /// **'Studio'**
  String get groupByStudio;

  /// Checkbox label for toggling alphabetical picker visibility in Sort and Filter options
  ///
  /// In en, this message translates to:
  /// **'Show Alphabet'**
  String get showAlphabeticalFilters;

  /// Selects how personal ratings are displayed and entered on media details.
  ///
  /// In en, this message translates to:
  /// **'Personal rating style'**
  String get personalRatingStyle;

  /// Personal rating style using like and dislike actions.
  ///
  /// In en, this message translates to:
  /// **'Like / dislike'**
  String get personalRatingThumbs;

  /// Personal rating style using a five-star scale.
  ///
  /// In en, this message translates to:
  /// **'5 stars'**
  String get personalRatingStars;

  /// Personal rating style using a numeric score out of ten.
  ///
  /// In en, this message translates to:
  /// **'Numeric score out of 10'**
  String get personalRatingNumeric;

  /// Action that opens the personal rating control.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// Personal rating action for a positive rating.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get like;

  /// Personal rating action for a negative rating.
  ///
  /// In en, this message translates to:
  /// **'Dislike'**
  String get dislike;

  /// Action that removes the personal rating from the media item.
  ///
  /// In en, this message translates to:
  /// **'Clear rating'**
  String get personalRatingClear;

  /// Tooltip for a media item that has a numeric personal rating.
  ///
  /// In en, this message translates to:
  /// **'Rated'**
  String get personalRatingRated;

  /// Label under the viewer's own rating in the ratings row.
  ///
  /// In en, this message translates to:
  /// **'My Rating'**
  String get personalRatingMine;

  /// Error shown when saving a personal rating fails.
  ///
  /// In en, this message translates to:
  /// **'Could not save rating'**
  String get personalRatingSaveFailed;

  /// Action that increases a numeric personal rating.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increase;

  /// Action that decreases a numeric personal rating.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get decrease;

  /// Numeric personal rating displayed on a scale out of ten.
  ///
  /// In en, this message translates to:
  /// **'{rating} / 10'**
  String personalRatingOutOfTen(String rating);

  /// Personal rating displayed on a five-star scale.
  ///
  /// In en, this message translates to:
  /// **'{rating} / 5'**
  String personalRatingOutOfFive(String rating);

  /// Library filter for items the viewer has started but not finished.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get filterInProgress;

  /// Series status filter for shows that have not started airing.
  ///
  /// In en, this message translates to:
  /// **'Unreleased'**
  String get filterUnreleased;

  /// Library filter for items that have a trailer.
  ///
  /// In en, this message translates to:
  /// **'Trailers'**
  String get filterTrailers;

  /// Library filter for items that have bonus features.
  ///
  /// In en, this message translates to:
  /// **'Extras'**
  String get filterExtras;

  /// Library filter for items that have a theme song.
  ///
  /// In en, this message translates to:
  /// **'Theme Songs'**
  String get filterThemeSongs;

  /// Library filter for items that have a theme video.
  ///
  /// In en, this message translates to:
  /// **'Theme Videos'**
  String get filterThemeVideos;

  /// Heading for the disc source filters in the library filter picker.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get source;

  /// Heading for the release year filters in the library filter picker.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get years;

  /// Heading for the audio language filters in the library filter picker.
  ///
  /// In en, this message translates to:
  /// **'Audio Language'**
  String get audioLanguage;

  /// Heading for the subtitle language filters in the library filter picker.
  ///
  /// In en, this message translates to:
  /// **'Subtitle Language'**
  String get subtitleLanguage;

  /// Action that turns every library filter back off.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// Title of the Seerr shortcuts row that jumps to Discover, Movies, Series, Requests and Issues.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get seerrShortcutsRow;

  /// Heading for the release window filter in the Seerr browse dialog.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get seerrReleased;

  /// Heading for the TMDB score floor filter in the Seerr browse dialog.
  ///
  /// In en, this message translates to:
  /// **'Minimum Rating'**
  String get seerrMinRating;

  /// Heading for the TMDB vote count floor filter in the Seerr browse dialog.
  ///
  /// In en, this message translates to:
  /// **'Minimum Votes'**
  String get seerrMinVotes;

  /// Heading for the original language filter in the Seerr browse dialog.
  ///
  /// In en, this message translates to:
  /// **'Original Language'**
  String get seerrOriginalLanguage;

  /// Heading for the runtime window filter in the Seerr browse dialog.
  ///
  /// In en, this message translates to:
  /// **'Runtime'**
  String get seerrRuntime;

  /// Toggle for a second subtitle appearance used only while HDR is playing.
  ///
  /// In en, this message translates to:
  /// **'Separate HDR Style'**
  String get subtitleHdrSeparate;

  /// Explains why a separate HDR subtitle style is worth setting.
  ///
  /// In en, this message translates to:
  /// **'White is much brighter in HDR than in SDR, so a dimmer style here avoids the glare'**
  String get subtitleHdrSeparateSubtitle;

  /// Switch, on by default: draw subtitles in the style chosen in the Apple TV's own Settings app rather than the app's own colours and size, and turn them on by themselves when that Settings app says Closed Captions and SDH. the owner's words, 2026-09-24.
  ///
  /// In en, this message translates to:
  /// **'Follow Apple TV settings'**
  String get subtitlesFollowSystemStyle;

  /// Under the switch. Plain household English, no technical vocabulary.
  ///
  /// In en, this message translates to:
  /// **'Subtitles look the way they are set in the Apple TV\'s Settings, under Accessibility > Subtitles and Captioning, and come on by themselves when Closed Captions and SDH is turned on there. Turn this off to choose colors and size here instead.'**
  String get subtitlesFollowSystemStyleSubtitle;

  /// Annotation on the app's own colour and size controls while the system caption style is being followed, so a viewer knows why changing them does nothing.
  ///
  /// In en, this message translates to:
  /// **'Set by the Apple TV while Follow Apple TV settings is on'**
  String get subtitlesFollowSystemStyleOverridden;

  /// iPhone and iPad twin of subtitlesFollowSystemStyle (HIG audit H5, 2026-10-05). {device} is the product name, iPhone or iPad, never translated.
  ///
  /// In en, this message translates to:
  /// **'Follow {device} settings'**
  String subtitlesFollowDeviceStyle(String device);

  /// Under the iPhone and iPad switch. Plain household English. {device} is iPhone or iPad.
  ///
  /// In en, this message translates to:
  /// **'Subtitles look the way they are set in the {device}\'s Settings, under Accessibility > Subtitles & Captioning, and come on by themselves when Closed Captions + SDH is turned on there. Turn this off to choose colors and size here instead.'**
  String subtitlesFollowDeviceStyleSubtitle(String device);

  /// iPhone and iPad twin of subtitlesFollowSystemStyleOverridden. {device} is iPhone or iPad.
  ///
  /// In en, this message translates to:
  /// **'Set by the {device} while Follow {device} settings is on'**
  String subtitlesFollowDeviceStyleOverridden(String device);

  /// iPad: the only words in a second window of the app, which cannot show a second copy of it (ios/Runner/SceneDelegate.swift). Sent to the native side so it follows the app's language (HIG audit H30).
  ///
  /// In en, this message translates to:
  /// **'Moon TV is already open in another window.'**
  String get secondWindowAlreadyOpen;

  /// Row and screen title: choose one of the caption styles saved on the Apple TV (its Settings > Accessibility > Subtitles and Captioning > Style).
  ///
  /// In en, this message translates to:
  /// **'Apple TV caption style'**
  String get systemCaptionStyles;

  /// Under the Apple TV caption style row.
  ///
  /// In en, this message translates to:
  /// **'Choose one of the caption styles saved on this Apple TV'**
  String get systemCaptionStylesSubtitle;

  /// Top of the caption style list: says the choice is system wide, so other apps change too.
  ///
  /// In en, this message translates to:
  /// **'Choosing a style here changes it for the whole Apple TV, the same as choosing it in the Apple TV\'s Settings.'**
  String get systemCaptionStylesIntro;

  /// Shown while the list of caption styles is being read.
  ///
  /// In en, this message translates to:
  /// **'Reading the Apple TV\'s caption styles'**
  String get systemCaptionStylesReading;

  /// The list of caption styles could not be read, or was empty.
  ///
  /// In en, this message translates to:
  /// **'The Apple TV did not share its caption styles.'**
  String get systemCaptionStylesUnavailable;

  /// Row under the message that the caption styles could not be read: reads them again.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get systemCaptionStylesTryAgain;

  /// Beside the caption style the Apple TV is using now.
  ///
  /// In en, this message translates to:
  /// **'In use'**
  String get systemCaptionStyleInUse;

  /// The Apple TV refused or ignored the style the viewer chose. The list has been read again, so In use is accurate.
  ///
  /// In en, this message translates to:
  /// **'The Apple TV did not accept that style. The one marked In use is the style it is using.'**
  String get systemCaptionStyleNotAccepted;

  /// The chosen style was not one the Apple TV has now (deleted in its Settings since the list was shown).
  ///
  /// In en, this message translates to:
  /// **'That style is no longer on the Apple TV. The list has been read again.'**
  String get systemCaptionStyleGone;

  /// Title of the desktop setting that scales mouse wheel scrolling.
  ///
  /// In en, this message translates to:
  /// **'Scroll Sensitivity'**
  String get scrollSensitivity;

  /// Explains the desktop scroll sensitivity slider.
  ///
  /// In en, this message translates to:
  /// **'How far one mouse wheel notch scrolls'**
  String get scrollSensitivitySubtitle;

  /// Section header for media details and spoiler settings
  ///
  /// In en, this message translates to:
  /// **'Media Details and Spoilers'**
  String get mediaDetailsAndSpoilers;

  /// Details screen setting that hands trailers to the system
  ///
  /// In en, this message translates to:
  /// **'Open Trailers in External App'**
  String get openTrailersExternally;

  /// Subtitle for the external trailers setting
  ///
  /// In en, this message translates to:
  /// **'Trailers open in the YouTube app or browser instead of the built-in player'**
  String get openTrailersExternallySubtitle;

  /// Setting title to hide media description on details screen
  ///
  /// In en, this message translates to:
  /// **'Hide Media Description on Details Page'**
  String get hideDetailsMediaDescription;

  /// Description for setting to hide media description on details page
  ///
  /// In en, this message translates to:
  /// **'Hide the movie or episode descriptive text.'**
  String get hideDetailsMediaDescriptionSubtitle;

  /// Setting title to replace thumbnails on Classic details page with series thumbnail
  ///
  /// In en, this message translates to:
  /// **'Use Series Thumbnails on Details Page'**
  String get detailUseSeriesThumbnails;

  /// Description for setting to use series thumbnails on Classic details page
  ///
  /// In en, this message translates to:
  /// **'Replace all thumbnails on Classic details page with series thumbnail'**
  String get detailUseSeriesThumbnailsSubtitle;

  /// Setting title to hide media description on home screen
  ///
  /// In en, this message translates to:
  /// **'Hide Media Description on Home'**
  String get hideHomeMediaDescription;

  /// Description for setting to hide media description on home screen
  ///
  /// In en, this message translates to:
  /// **'Hide the movie or episode descriptive text.'**
  String get hideHomeMediaDescriptionSubtitle;

  /// Header for settings section containing Continue Watching and Next Up options
  ///
  /// In en, this message translates to:
  /// **'Continue Watching and Up next'**
  String get continueWatchingAndNextUpHeader;

  /// Leaves the first-run setup wizard without answering anything
  ///
  /// In en, this message translates to:
  /// **'Skip setup'**
  String get setupSkip;

  /// Setup question asking where the navigation bar should sit
  ///
  /// In en, this message translates to:
  /// **'Where should navigation go?'**
  String get setupNavbarQuestion;

  /// Setup wizard question for the media bar style
  ///
  /// In en, this message translates to:
  /// **'How should the top of Home look?'**
  String get setupMediaBarQuestion;

  /// Setup wizard question for the home row style
  ///
  /// In en, this message translates to:
  /// **'How should your rows look?'**
  String get setupHomeRowsQuestion;

  /// Setup wizard question for the detail screen style
  ///
  /// In en, this message translates to:
  /// **'How should a movie or show look when you open it?'**
  String get setupDetailQuestion;

  /// Heading of the final setup wizard screen
  ///
  /// In en, this message translates to:
  /// **'You\'re set. Here\'s what else is in here.'**
  String get setupTourQuestion;

  /// Name of the original layout, offered in the setup wizard
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get setupStyleClassic;

  /// Name of the newer layout, offered in the setup wizard
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get setupStyleModern;

  /// What the classic home row style gives you
  ///
  /// In en, this message translates to:
  /// **'Compact. More rows on screen at once.'**
  String get setupRowsClassicHint;

  /// What the modern home row style gives you
  ///
  /// In en, this message translates to:
  /// **'Larger cards with titles underneath.'**
  String get setupRowsModernHint;

  /// What the classic detail screen style gives you
  ///
  /// In en, this message translates to:
  /// **'Everything centered in one stack.'**
  String get setupDetailClassicHint;

  /// What the modern detail screen style gives you
  ///
  /// In en, this message translates to:
  /// **'Cinematic, with tabs for cast and extras.'**
  String get setupDetailModernHint;

  /// Label above the theme swatches on the final setup screen
  ///
  /// In en, this message translates to:
  /// **'Pick a look'**
  String get setupPickALook;

  /// Heading of the closing setup screen block that lists features found in settings
  ///
  /// In en, this message translates to:
  /// **'There is more waiting in Settings'**
  String get setupTourMoreHeader;

  /// Bullet on the closing setup screen for the Seerr request feature
  ///
  /// In en, this message translates to:
  /// **'Requests for movies and shows'**
  String get setupTourBulletRequests;

  /// Bullet on the closing setup screen for SyncPlay
  ///
  /// In en, this message translates to:
  /// **'Watch Together, in step with friends'**
  String get setupTourBulletSyncPlay;

  /// Bullet on the closing setup screen for custom themes
  ///
  /// In en, this message translates to:
  /// **'Custom themes'**
  String get setupTourBulletThemes;

  /// Bullet on the closing setup screen for downloads
  ///
  /// In en, this message translates to:
  /// **'Offline downloads'**
  String get setupTourBulletDownloads;

  /// Closing bullet on the setup screen settings list
  ///
  /// In en, this message translates to:
  /// **'And plenty more'**
  String get setupTourBulletMore;

  /// Starts the first-run setup wizard again from settings
  ///
  /// In en, this message translates to:
  /// **'Run setup again'**
  String get runSetupAgain;

  /// Settings entry that shows the closing tour of what is in the app, on its own
  ///
  /// In en, this message translates to:
  /// **'Take the tour'**
  String get takeTheTour;

  /// Subtitle of the Take the tour settings entry
  ///
  /// In en, this message translates to:
  /// **'What else is in here'**
  String get takeTheTourSubtitle;

  /// iPad: button that turns the top tab bar into a sidebar
  ///
  /// In en, this message translates to:
  /// **'Show sidebar'**
  String get showSidebar;

  /// iPad: button that turns the sidebar back into the top tab bar
  ///
  /// In en, this message translates to:
  /// **'Hide sidebar'**
  String get hideSidebar;

  /// Question asked before Sign Out All Users signs out every user and forgets every saved server
  ///
  /// In en, this message translates to:
  /// **'Sign out everyone?'**
  String get signOutAllConfirmTitle;

  /// Explains what Sign Out All Users removes, under the question
  ///
  /// In en, this message translates to:
  /// **'Everyone is signed out on this device and its saved servers are forgotten. Signing in again needs each server\'s address and each person\'s password.'**
  String get signOutAllConfirmMessage;

  /// The safe answer to Sign out everyone?: changes nothing
  ///
  /// In en, this message translates to:
  /// **'Keep signed in'**
  String get keepSignedIn;

  /// The answer to Sign out everyone? that signs everyone out
  ///
  /// In en, this message translates to:
  /// **'Sign out everyone'**
  String get signOutEveryone;

  /// VoiceOver name of the guide's calendar button on iPhone and iPad
  ///
  /// In en, this message translates to:
  /// **'Choose a day'**
  String get guideChooseDay;

  /// VoiceOver name of the phone guide's button that switches the channel list to the grid
  ///
  /// In en, this message translates to:
  /// **'Show as a grid'**
  String get guideShowAsGrid;

  /// VoiceOver name of the phone guide's button that switches the grid to the channel list
  ///
  /// In en, this message translates to:
  /// **'Show as a list'**
  String get guideShowAsList;

  /// VoiceOver name of the iPad guide's button that moves the listings earlier
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get guideEarlier;

  /// VoiceOver name of the iPad guide's button that moves the listings later
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get guideLater;

  /// Heading of the band at the right edge of the guide grid, past the last programme the server lists
  ///
  /// In en, this message translates to:
  /// **'End of the guide'**
  String get guideEndOfListings;

  /// Under guideEndOfListings: the time the server's guide data ends
  ///
  /// In en, this message translates to:
  /// **'Nothing is listed after {time}.'**
  String guideNothingListedAfter(String time);

  /// A channel with no guide data: across its row of the guide grid, and under the channel name in the live player's info (the owner 2026-12-06: "Keep them, show 'No guide'")
  ///
  /// In en, this message translates to:
  /// **'No guide'**
  String get guideNoGuide;

  /// Menu button and window title for messages sent by the server admin
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get serverMessages;

  /// Shown in the messages window when nothing has been sent to this television. Rule 13: a household member opens this window, so no 'server' and no 'admin' in the wording.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get serverMessagesEmpty;

  /// Button in the messages window that marks every message as read
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get serverMessagesMarkAllRead;

  /// Setting that shows or hides the messages button in the menu
  ///
  /// In en, this message translates to:
  /// **'Show messages button'**
  String get serverMessagesShowButton;

  /// Explains the setting that shows or hides the messages button. Rule 13: a household member reads this line in Settings, so it must not say 'server' or 'admin'.
  ///
  /// In en, this message translates to:
  /// **'Adds a button to the menu for messages sent to your television'**
  String get serverMessagesShowButtonSubtitle;

  /// Title of the screen listing what the app has noticed about what gets watched
  ///
  /// In en, this message translates to:
  /// **'Your Suggestions'**
  String get learnedTasteTitle;

  /// Introductory line under the title explaining what the list is for
  ///
  /// In en, this message translates to:
  /// **'Here is what has been noticed about what gets watched.'**
  String get learnedTasteIntro;

  /// Heading shown when nothing has been noticed about what gets watched
  ///
  /// In en, this message translates to:
  /// **'Nothing worked out yet'**
  String get learnedTasteEmptyTitle;

  /// Body text shown when nothing has been noticed, explaining that the list fills in from what gets watched
  ///
  /// In en, this message translates to:
  /// **'Nothing has been worked out about what gets watched here yet. Keep watching and things will start showing up on this list. You can take anything off it at any time.'**
  String get learnedTasteEmptyBody;

  /// Heading for the group of channels on the suggestions list
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get learnedTasteGroupChannels;

  /// Heading for the group of show categories on the suggestions list
  ///
  /// In en, this message translates to:
  /// **'Kinds of show'**
  String get learnedTasteGroupCategories;

  /// Heading for the group of shows on the suggestions list
  ///
  /// In en, this message translates to:
  /// **'Shows'**
  String get learnedTasteGroupShows;

  /// Plain statement for an entry with a strong positive score
  ///
  /// In en, this message translates to:
  /// **'You watch this a lot'**
  String get learnedTasteStrengthALot;

  /// Plain statement for an entry with a moderate positive score
  ///
  /// In en, this message translates to:
  /// **'You watch this often'**
  String get learnedTasteStrengthSome;

  /// Plain statement for an entry with a small positive score
  ///
  /// In en, this message translates to:
  /// **'You watch this now and then'**
  String get learnedTasteStrengthALittle;

  /// Plain statement for an entry with too little signal to influence suggestions yet
  ///
  /// In en, this message translates to:
  /// **'Still working this one out'**
  String get learnedTasteStrengthLearning;

  /// Plain statement for an entry that is not currently influencing suggestions
  ///
  /// In en, this message translates to:
  /// **'Not being suggested'**
  String get learnedTasteStrengthNotSuggested;

  /// Note on an entry that came only from something being left playing rather than from a choice
  ///
  /// In en, this message translates to:
  /// **'Noticed from what was playing, not from anything you chose'**
  String get learnedTasteFromWatchingOnly;

  /// Button that stops one entry from influencing suggestions
  ///
  /// In en, this message translates to:
  /// **'Stop suggesting this'**
  String get learnedTasteStopSuggesting;

  /// Button that lets one entry influence suggestions again
  ///
  /// In en, this message translates to:
  /// **'Suggest this again'**
  String get learnedTasteSuggestAgain;

  /// Confirmation shown after stopping one entry from being suggested
  ///
  /// In en, this message translates to:
  /// **'{name} will stop being suggested.'**
  String learnedTasteStoppedNotice(String name);

  /// Confirmation shown after letting one entry be suggested again
  ///
  /// In en, this message translates to:
  /// **'{name} can be suggested again.'**
  String learnedTasteSuggestAgainNotice(String name);

  /// Message shown when a change to the suggestions list could not be saved
  ///
  /// In en, this message translates to:
  /// **'That did not save. Try again in a moment.'**
  String get learnedTasteCouldNotChange;

  /// Label for the switch that turns suggestions on or off
  ///
  /// In en, this message translates to:
  /// **'Suggest things based on what gets watched'**
  String get learnedTasteSwitchTitle;

  /// Explanation under the switch that turns suggestions on or off
  ///
  /// In en, this message translates to:
  /// **'Turn this off and nothing on this list is used. Channels stay in their usual order. Nothing is forgotten, so you can turn it back on.'**
  String get learnedTasteSwitchSubtitle;

  /// Confirmation shown after turning suggestions on
  ///
  /// In en, this message translates to:
  /// **'Suggestions are on.'**
  String get learnedTasteSuggestionsOnNotice;

  /// Confirmation shown after turning suggestions off
  ///
  /// In en, this message translates to:
  /// **'Suggestions are off. Channels stay in their usual order.'**
  String get learnedTasteSuggestionsOffNotice;

  /// Button that clears the whole suggestions list
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get learnedTasteStartOver;

  /// Explanation under the button that clears the whole suggestions list
  ///
  /// In en, this message translates to:
  /// **'Clear this whole list and begin again.'**
  String get learnedTasteStartOverSubtitle;

  /// Title of the dialog confirming that the whole suggestions list will be cleared
  ///
  /// In en, this message translates to:
  /// **'Clear this whole list?'**
  String get learnedTasteResetConfirmTitle;

  /// Body of the dialog confirming that the whole suggestions list will be cleared, stating plainly what is and is not affected
  ///
  /// In en, this message translates to:
  /// **'Everything on this list is forgotten and suggestions start again from nothing. Your recordings, your scheduled recordings and everything you have asked to record are not touched.'**
  String get learnedTasteResetConfirmBody;

  /// Button that cancels clearing the suggestions list
  ///
  /// In en, this message translates to:
  /// **'Keep the list'**
  String get learnedTasteResetConfirmCancel;

  /// Button that confirms clearing the suggestions list
  ///
  /// In en, this message translates to:
  /// **'Clear the list'**
  String get learnedTasteResetConfirmAction;

  /// Confirmation shown after the whole suggestions list has been cleared
  ///
  /// In en, this message translates to:
  /// **'The list is cleared. It will fill in again as things get watched.'**
  String get learnedTasteStartedOverNotice;

  /// Message shown when the server cannot provide suggestions at all
  ///
  /// In en, this message translates to:
  /// **'Suggestions are not set up here.'**
  String get learnedTasteUnavailable;

  /// Message shown when the suggestions list could not be loaded
  ///
  /// In en, this message translates to:
  /// **'That could not be loaded. Try again in a moment.'**
  String get learnedTasteError;

  /// Subtitle for the settings row that opens the suggestions screen
  ///
  /// In en, this message translates to:
  /// **'See what has been noticed about what gets watched, and change it'**
  String get learnedTasteSettingsSubtitle;

  /// Menu row that protects the selected recording or film so it is never removed to make room. Chosen to match the wording TiVo used for the same choice
  ///
  /// In en, this message translates to:
  /// **'Keep Until I Delete It'**
  String get contextMenuKeepUntilIDelete;

  /// Menu row shown when something is already protected, which undoes the protection and lets it be removed to make room again
  ///
  /// In en, this message translates to:
  /// **'Keep Only Until Space Is Needed'**
  String get contextMenuKeepUntilSpaceNeeded;

  /// Confirmation shown after something has been marked to be kept
  ///
  /// In en, this message translates to:
  /// **'{name} will be kept until you delete it.'**
  String contextMenuKeptUntilDeleted(String name);

  /// Confirmation shown after protection has been taken off something, saying plainly what may now happen to it
  ///
  /// In en, this message translates to:
  /// **'{name} may now be removed to make room.'**
  String contextMenuKeptUntilSpaceNeeded(String name);

  /// Shown when marking something to be kept did not work, so the viewer is never told it worked when it did not
  ///
  /// In en, this message translates to:
  /// **'That could not be changed just now.'**
  String get contextMenuKeepFailed;

  /// Spoken and shown meaning of the green status mark on a recording or film, so the meaning is available without seeing the colour
  ///
  /// In en, this message translates to:
  /// **'Kept until you delete it'**
  String get statusKeptUntilDeleted;

  /// Spoken and shown meaning of the red status mark on an item that is being recorded at this moment
  ///
  /// In en, this message translates to:
  /// **'Recording now'**
  String get statusRecordingNow;

  /// Spoken and shown meaning of the amber status mark on an item the storage policy may remove within days
  ///
  /// In en, this message translates to:
  /// **'May be removed within days to make room'**
  String get statusMayBeRemovedSoon;

  /// Spoken and shown meaning of the amber status mark with an exclamation on an item the storage policy may remove within a day
  ///
  /// In en, this message translates to:
  /// **'May be removed within a day to make room'**
  String get statusMayBeRemovedToday;

  /// Menu row that permanently removes the selected film or show
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get contextMenuDelete;

  /// Menu row that permanently removes the selected recording
  ///
  /// In en, this message translates to:
  /// **'Delete This Recording'**
  String get contextMenuDeleteRecording;

  /// Menu row that plays the selected item from the beginning. The same words as the detail screen's and the playback bar's Start over button (2026-09-26).
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get contextMenuStartFromBeginning;

  /// Menu row that sets up recording for every future episode of the selected show. Sentence case, the same words as the record sheet.
  ///
  /// In en, this message translates to:
  /// **'Record every episode'**
  String get contextMenuRecordEveryEpisode;

  /// Menu row that tells the app not to offer this kind of thing again
  ///
  /// In en, this message translates to:
  /// **'Stop Suggesting This'**
  String get contextMenuStopSuggesting;

  /// Shown when the request to stop offering something did not go through
  ///
  /// In en, this message translates to:
  /// **'That could not be changed just now. Try again in a moment.'**
  String get contextMenuStopSuggestingFailed;

  /// Confirmation after recording is set up for a whole show. The one sentence for this outcome everywhere in the app (2026-09-26), the same as the record sheet's and the guide's.
  ///
  /// In en, this message translates to:
  /// **'We\'ll record every episode of \"{title}\".'**
  String contextMenuRecordEveryEpisodeDone(String title);

  /// Shown when setting up recording for a whole show did not go through
  ///
  /// In en, this message translates to:
  /// **'Recording could not be set up just now. Try again in a moment.'**
  String get contextMenuRecordEveryEpisodeFailed;

  /// Menu row that asks the app to go and find a better-looking copy of the selected film
  ///
  /// In en, this message translates to:
  /// **'Look for a Better Copy'**
  String get contextMenuBetterCopy;

  /// Press-and-hold row on a show. Chosen (context_action.dart) when the offer's intent is fillGaps, and it means: go and fetch the episodes of this show the house does not have. It names the outcome the viewer gets, not the thing that fetches it. DO NOT put 'Server', 'Request' or any other machinery word back: standing rule 13 says the viewer never meets the machinery, and this row is drawn on the television in front of the households of viewers. The earlier wording was 'Request Complete Show from Server' and was a rule 13 violation. Reads as one family with contextMenuBetterCopiesOfShow beside it, and is confirmed by contextMenuWantRestPlaced.
  ///
  /// In en, this message translates to:
  /// **'Get the Rest of This Show'**
  String get contextMenuCompleteShow;

  /// Press-and-hold row on a show. Chosen (context_action.dart) when the offer's intent is NOT fillGaps, and it means: go and find better-looking copies of the episodes the house already has. Deliberately the plural of contextMenuBetterCopy ('Look for a Better Copy'), the row a single film gets, so the two read as one family. DO NOT put 'Server', 'Request' or a picture-quality word ('HD', '1080', 'resolution') back: standing rule 13 says the viewer never meets the machinery, and the earlier wording, 'Request Better Copies from Server', was a rule 13 violation. Confirmed by contextMenuWantBetterCopyPlaced.
  ///
  /// In en, this message translates to:
  /// **'Look for Better Copies'**
  String get contextMenuBetterCopiesOfShow;

  /// Confirmation after the app has been asked to find a better copy of something
  ///
  /// In en, this message translates to:
  /// **'We\'ll watch for a better copy of {title}.'**
  String contextMenuWantBetterCopyPlaced(String title);

  /// Confirmation after the app has been asked to go and get the parts of a show the house does not have
  ///
  /// In en, this message translates to:
  /// **'We\'ll watch for the rest of {title}.'**
  String contextMenuWantRestPlaced(String title);

  /// Confirmation shown when the promise the app made covers the whole show, not only the one thing the viewer pointed at
  ///
  /// In en, this message translates to:
  /// **'We\'ll watch for the whole of {title} from now on.'**
  String contextMenuWantWholeShowPlaced(String title);

  /// Shown when asking the app to go and get something did not go through
  ///
  /// In en, this message translates to:
  /// **'That could not be set up just now. Try again in a moment.'**
  String get contextMenuWantFailed;

  /// Shown when a deletion did not go through
  ///
  /// In en, this message translates to:
  /// **'That could not be deleted just now. Try again in a moment.'**
  String get contextMenuDeleteFailed;

  /// Warning in the delete confirmation for a film or show
  ///
  /// In en, this message translates to:
  /// **'This removes it for everyone in the house. It goes to Recently Deleted, where you can get it back until room is needed.'**
  String get contextMenuDeleteConfirmBody;

  /// Warning in the delete confirmation for a recording
  ///
  /// In en, this message translates to:
  /// **'This removes the recording for everyone in the house. It goes to Recently Deleted, where you can get it back until room is needed.'**
  String get contextMenuDeleteRecordingConfirmBody;

  /// Button that cancels a deletion and leaves the thing where it is. Sentence case, like every "Keep ..." answer in the app.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get contextMenuDeleteConfirmKeep;

  /// VoiceOver label for a press-and-hold menu row that cannot be undone, such as Delete. Read as e.g. 'Delete, destructive'.
  ///
  /// In en, this message translates to:
  /// **'{label}, destructive'**
  String contextMenuDestructiveSemantics(String label);

  /// Button that confirms a deletion
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get contextMenuDeleteConfirmAction;

  /// Small label on the highlighted artwork telling a viewer to press and hold for more choices
  ///
  /// In en, this message translates to:
  /// **'Hold for options'**
  String get contextMenuHintHold;

  /// Small label on the highlighted artwork telling a mouse user to right-click for more choices
  ///
  /// In en, this message translates to:
  /// **'Right-click for options'**
  String get contextMenuHintRightClick;

  /// Heading of the press-and-hold menu when the thing it belongs to has no name to show
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get contextMenuTitleOptions;

  /// Confirmation after a viewer asks not to be offered something again
  ///
  /// In en, this message translates to:
  /// **'You will not be offered {name} again.'**
  String contextMenuStopSuggestingDone(String name);

  /// Confirmation shown after something is deleted
  ///
  /// In en, this message translates to:
  /// **'{name} has been deleted.'**
  String contextMenuDeleted(String name);

  /// Shown after a viewer confirms Delete and the thing turns out to be gone already (the server answered that it has no such item): what they asked for is already true, so it is said as done, never as a failure. Rule 13: plain words, never the server's own error.
  ///
  /// In en, this message translates to:
  /// **'{name} was already deleted.'**
  String contextMenuAlreadyDeleted(String name);

  /// contextMenuAlreadyDeleted for a thing with no name to show
  ///
  /// In en, this message translates to:
  /// **'That was already deleted.'**
  String get contextMenuAlreadyDeletedNoName;

  /// Question asked before something is permanently removed
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String contextMenuDeleteConfirmTitle(String name);

  /// One line explaining the difference between the two controls on each entry
  ///
  /// In en, this message translates to:
  /// **'Stopping something keeps it on this list. Forgetting takes it off.'**
  String get learnedTasteActionsHint;

  /// Button that removes one entry from the suggestions list entirely
  ///
  /// In en, this message translates to:
  /// **'Forget this completely'**
  String get learnedTasteForget;

  /// Title of the dialog confirming that one entry will be removed entirely
  ///
  /// In en, this message translates to:
  /// **'Forget about {name}?'**
  String learnedTasteForgetConfirmTitle(String name);

  /// Body of the dialog confirming that one entry will be removed entirely, stating plainly what happens and what is not affected
  ///
  /// In en, this message translates to:
  /// **'This takes {name} off the list and forgets what was noticed about it. If it gets watched again it will come back as something new. Your recordings and your scheduled recordings are not touched.'**
  String learnedTasteForgetConfirmBody(String name);

  /// Button that cancels removing one entry from the suggestions list
  ///
  /// In en, this message translates to:
  /// **'Keep it on the list'**
  String get learnedTasteForgetConfirmCancel;

  /// Button that confirms removing one entry from the suggestions list
  ///
  /// In en, this message translates to:
  /// **'Forget it'**
  String get learnedTasteForgetConfirmAction;

  /// Confirmation shown after one entry has been removed from the suggestions list
  ///
  /// In en, this message translates to:
  /// **'{name} has been forgotten.'**
  String learnedTasteForgotNotice(String name);

  /// Control on the playback bar: scan backwards
  ///
  /// In en, this message translates to:
  /// **'Rewind'**
  String get liveControlRewind;

  /// Control on the playback bar: skip back ten seconds
  ///
  /// In en, this message translates to:
  /// **'Back 10 s'**
  String get liveControlBack10;

  /// Control on the playback bar: skip forward ten seconds
  ///
  /// In en, this message translates to:
  /// **'Forward 10 s'**
  String get liveControlForward10;

  /// Control on the playback bar: scan forwards
  ///
  /// In en, this message translates to:
  /// **'Fast forward'**
  String get liveControlFastForward;

  /// Control on the playback bar: jump back to the live broadcast
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get liveControlLive;

  /// Control on the playback bar: play from the beginning (sentence case, like the rest of the row)
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get liveControlStartOver;

  /// Control on the playback bar: play the next item (sentence case, like the rest of the row)
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get liveControlUpNext;

  /// Control on the playback bar while an episode, or a recording of a series, plays: opens the show's own page over the paused picture (sentence case, like the rest of the row). Household words only.
  ///
  /// In en, this message translates to:
  /// **'Go to series'**
  String get liveControlGoToSeries;

  /// Control on the playback bar while a film plays: opens the film's own page over the paused picture (sentence case, like the rest of the row). 'Film' is the playback settings' own word ('for live TV, recordings and films').
  ///
  /// In en, this message translates to:
  /// **'Go to film'**
  String get liveControlGoToFilm;

  /// Second line of a playback bar control, before an arrow drawn as a picture: the remote shortcut is to hold that arrow on the clickpad
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get liveControlHintHold;

  /// Second line of a playback bar control, before an arrow or the play/pause mark drawn as a picture: the remote shortcut is to press it
  ///
  /// In en, this message translates to:
  /// **'Press'**
  String get liveControlHintPress;

  /// Second line of the Guide control on the playback bar: pressing the remote's Back button over the picture opens the guide
  ///
  /// In en, this message translates to:
  /// **'Press Back'**
  String get liveControlHintBack;

  /// VoiceOver hint for a playback bar control whose shortcut is holding left on the clickpad
  ///
  /// In en, this message translates to:
  /// **'On the remote, hold left'**
  String get liveControlHintSpokenHoldLeft;

  /// VoiceOver hint for a playback bar control whose shortcut is holding right on the clickpad
  ///
  /// In en, this message translates to:
  /// **'On the remote, hold right'**
  String get liveControlHintSpokenHoldRight;

  /// VoiceOver hint for a playback bar control whose shortcut is pressing left on the clickpad
  ///
  /// In en, this message translates to:
  /// **'On the remote, press left'**
  String get liveControlHintSpokenPressLeft;

  /// VoiceOver hint for a playback bar control whose shortcut is pressing right on the clickpad
  ///
  /// In en, this message translates to:
  /// **'On the remote, press right'**
  String get liveControlHintSpokenPressRight;

  /// VoiceOver hint for the Play/Pause control on the playback bar
  ///
  /// In en, this message translates to:
  /// **'On the remote, the play and pause button'**
  String get liveControlHintSpokenPlayPause;

  /// VoiceOver hint for the Guide control on the playback bar
  ///
  /// In en, this message translates to:
  /// **'On the remote, press Back'**
  String get liveControlHintSpokenBack;

  /// Control on the playback bar: rate the programme up
  ///
  /// In en, this message translates to:
  /// **'More like this'**
  String get liveControlMoreLikeThis;

  /// Control on the playback bar: rate the programme down
  ///
  /// In en, this message translates to:
  /// **'Less like this'**
  String get liveControlLessLikeThis;

  /// Control on the playback bar: watch for future airings of the named program. "Watch for" is the one verb for a standing recording everywhere in the app (2026-09-26), in sentence case.
  ///
  /// In en, this message translates to:
  /// **'Watch for \"{name}\"…'**
  String liveControlWatchFor(String name);

  /// What VoiceOver calls the bar on the playback bar that shows how far through the programme or film the picture is. Never drawn as text.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get liveControlTimeline;

  /// Shown on the search screen when a standing recording rule cannot be created for the thing the viewer just pressed. Standing rule 13: the viewer never meets the machinery. This replaced "This server can't keep a watch like that."; do NOT put the server, the plugin, the API or any other component back in. Say what the household can and cannot do, and name the list they already know by the one name it has on screen: Recording Manager (2026-09-26: never "What I'm Watching For"). One hard-coded twin of this sentence lives in ui/screens/search/unified_result_row.dart, marked TODO(l10n) because that file has no BuildContext there; keep the wording identical if you change this.
  ///
  /// In en, this message translates to:
  /// **'This one can\'t be added to the Recording Manager.'**
  String get watchForUnavailableForThis;

  /// Title of the page, and of its row in Live TV settings. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Remote buttons'**
  String get remoteButtonsTitle;

  /// Second line of the page's row in Live TV settings. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'What each button on your remote does'**
  String get remoteButtonsSettingsSubtitle;

  /// Section header above the Remote buttons row in Live TV settings.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get remoteButtonsSectionHeader;

  /// First row of the page. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'About these buttons'**
  String get remoteButtonsAboutTitle;

  /// First row's text. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Moon TV answers every button an Apple TV passes on to it. Below is what each one does. A button with no job does nothing.'**
  String get remoteButtonsIntro;

  /// First row's text, second paragraph. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'On the Apple TV remote, the clickpad and Back work as they always have. Play/Pause pauses and plays while something is playing, and everywhere else it does what the Play button below does.'**
  String get remoteButtonsSiriRemote;

  /// Row title. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Buttons the Apple TV keeps'**
  String get remoteButtonsSystemTitle;

  /// Row text: the buttons tvOS never passes to an app. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Home or TV, Siri, volume, mute and power belong to the Apple TV. Moon TV never sees them, so they always do what the Apple TV does.'**
  String get remoteButtonsSystemBody;

  /// Row text: the Now Playing buttons reach the app only during playback. Do not name the mechanism. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Some remotes send fast forward, rewind, skip and Stop in a way the Apple TV only passes on while something is playing.'**
  String get remoteButtonsPlayingOnly;

  /// Row text: what the Back button does on live TV (the owner, 2026-09-24: Back opens the guide, Back again goes back to the programme; Home is only in the top menu, which Up opens). 'Home' is the top menu entry's name; keep it identical. 'Moon TV' is the app's name. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'While you watch live TV, Back brings up the guide over the picture. Press Back again to close the guide and carry on watching what you were watching. Back never leaves live TV: to go Home, press Up and choose Home.'**
  String get remoteButtonsBackOnLiveTv;

  /// Row text. 'Live TV player' and 'Simple full-screen player' are the setting and choice names on the Live TV settings page; keep them identical. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'With Live TV player set to Simple full-screen player, only Guide, the channel buttons, the numbers, Recordings, Play, Pause and Stop work while you watch live TV.'**
  String get remoteButtonsSimplePlayer;

  /// Row title. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Setting up a universal remote'**
  String get remoteButtonsUniversalTitle;

  /// Row text. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'If your universal remote is set up as a keyboard, the small line under a button says which keyboard key to send for it.'**
  String get remoteButtonsUniversalBody;

  /// Small second line under a button: the keyboard key or keys a universal remote set up as a keyboard sends for it, as printed on the key (for example F5, Page Up). Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Keyboard key: {keys}} other{Keyboard keys: {keys}}}'**
  String remoteButtonsKeyboardKeys(int count, String keys);

  /// One line under a button: a kind of screen, then what the button does there. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'{screen}: {effect}'**
  String remoteButtonsLine(String screen, String effect);

  /// The only line under a button that has no job anywhere. Settings > Live TV > Remote buttons, the read-only page that says what each remote button does (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Does nothing yet.'**
  String get remoteButtonsNothingYet;

  /// Kind of screen on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Live TV'**
  String get remoteScreenLiveTv;

  /// Kind of screen on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get remoteScreenGuide;

  /// Kind of screen on the Remote buttons page: while a recording, film or episode plays.
  ///
  /// In en, this message translates to:
  /// **'A recording or film'**
  String get remoteScreenPlayback;

  /// Kind of screen on the Remote buttons page: the home screen.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get remoteScreenHome;

  /// Kind of screen on the Remote buttons page: settings, the recordings list, a show's page, and every other screen that is not playing something.
  ///
  /// In en, this message translates to:
  /// **'Other menus'**
  String get remoteScreenMenus;

  /// On the Remote buttons page, in place of a kind of screen, when a button does the same thing on all of them.
  ///
  /// In en, this message translates to:
  /// **'Everywhere'**
  String get remoteScreenEverywhere;

  /// On the Remote buttons page, the last line under a button, for the kinds of screen not listed above it.
  ///
  /// In en, this message translates to:
  /// **'Everywhere else'**
  String get remoteScreenEverywhereElse;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get remoteButtonGuide;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get remoteButtonInfo;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'DVR or Recordings'**
  String get remoteButtonRecordings;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get remoteButtonRecord;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get remoteButtonExit;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Channel up'**
  String get remoteButtonChannelUp;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Channel down'**
  String get remoteButtonChannelDown;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Page up'**
  String get remoteButtonPageUp;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Page down'**
  String get remoteButtonPageDown;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Numbers 0 to 9'**
  String get remoteButtonNumbers;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Dot, as in 3.1'**
  String get remoteButtonDot;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'123'**
  String get remoteButtonOneTwoThree;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get remoteButtonPlay;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get remoteButtonPause;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Play/Pause'**
  String get remoteButtonPlayPause;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get remoteButtonStop;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Fast forward'**
  String get remoteButtonFastForward;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Rewind'**
  String get remoteButtonRewind;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Skip forward'**
  String get remoteButtonSkipForward;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Skip back'**
  String get remoteButtonSkipBack;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get remoteButtonNext;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get remoteButtonPrevious;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get remoteButtonLive;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get remoteButtonStartOver;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Picture in picture'**
  String get remoteButtonPictureInPicture;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Colors (one button with four colors)'**
  String get remoteButtonColors;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get remoteButtonRed;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get remoteButtonGreen;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get remoteButtonYellow;

  /// A remote button's name, as remotes label it, on the Remote buttons page.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get remoteButtonBlue;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Nothing'**
  String get remoteEffectNothing;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Opens the guide'**
  String get remoteEffectOpenGuide;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Closes the guide'**
  String get remoteEffectCloseGuide;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Stops it and opens the guide'**
  String get remoteEffectLeaveForGuide;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Shows more about what is on. Press again to put it away.'**
  String get remoteEffectShowDetails;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Shows the choices for the highlighted program'**
  String get remoteEffectProgramChoices;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Opens your recordings'**
  String get remoteEffectOpenRecordings;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Shows the recording choices for what is on now'**
  String get remoteEffectRecordChoices;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Clears the screen. It never changes the channel.'**
  String get remoteEffectClearScreen;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Clears the screen, or stops if it is already clear'**
  String get remoteEffectClearScreenOrStop;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Goes back'**
  String get remoteEffectGoBack;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Next channel'**
  String get remoteEffectNextChannel;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Previous channel'**
  String get remoteEffectPreviousChannel;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Up a page of channels'**
  String get remoteEffectPageUpGuide;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Down a page of channels'**
  String get remoteEffectPageDownGuide;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Up a page in a list'**
  String get remoteEffectPageUpList;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Down a page in a list'**
  String get remoteEffectPageDownList;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Type a channel number. It changes after a moment, or when you press Select.'**
  String get remoteEffectTypeChannel;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Type a channel number to jump to it'**
  String get remoteEffectJumpToChannel;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Starts live TV on the channel you type'**
  String get remoteEffectStartLiveTvOnChannel;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Adds the dot in a channel number like 3.1'**
  String get remoteEffectChannelPoint;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Shows the box for typing a channel number'**
  String get remoteEffectChannelNumberBox;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Opens the channel number pad'**
  String get remoteEffectChannelNumberPad;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Starts live TV and shows the box for typing a channel number'**
  String get remoteEffectStartLiveTvWithNumberBox;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Plays'**
  String get remoteEffectPlay;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Pauses'**
  String get remoteEffectPause;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Pauses, or plays if paused'**
  String get remoteEffectPlayOrPause;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence. On Home and the other menus, Play starts the highlighted film, show or recording at once, from where the viewer stopped.
  ///
  /// In en, this message translates to:
  /// **'Plays what is highlighted, picking up where you left off'**
  String get remoteEffectPlayHighlighted;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence. In the TV guide, Play on a program that is airing tunes to it; on a later program it moves the guide back to the present.
  ///
  /// In en, this message translates to:
  /// **'Watches the highlighted program if it is on now. Otherwise goes back to what is on now.'**
  String get remoteEffectWatchProgramOrNow;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Stops it and goes back'**
  String get remoteEffectStopAndLeave;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Leaves live TV'**
  String get remoteEffectLeaveLiveTv;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Fast forward. Each press goes faster.'**
  String get remoteEffectFastForward;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Rewind. Each press goes faster.'**
  String get remoteEffectRewind;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Jumps ahead'**
  String get remoteEffectSkipForward;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Jumps back'**
  String get remoteEffectSkipBack;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Next episode'**
  String get remoteEffectNextEpisode;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Previous episode'**
  String get remoteEffectPreviousEpisode;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get remoteEffectBackToLive;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Starts the program from the beginning'**
  String get remoteEffectStartOverLive;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get remoteEffectBackToBeginning;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Moves the picture to the corner, or back'**
  String get remoteEffectPictureInCorner;

  /// What a remote button does on one kind of screen, on the Remote buttons page. A short plain sentence.
  ///
  /// In en, this message translates to:
  /// **'Turns subtitles on, or off if they are on'**
  String get remoteEffectSubtitlesOnOff;

  /// Section header above the four color button choices. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Color buttons'**
  String get remoteColourButtonsHeader;

  /// A short paragraph above the four choices. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Choose what the red, green, yellow and blue buttons do. The choice is kept on this TV only. Further down, each button shows what it does on each kind of screen.'**
  String get remoteColourButtonsNote;

  /// Row title: one color button, for example Red button. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'{color} button'**
  String remoteColourButtonTitle(String color);

  /// Choice: the button does nothing. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Nothing'**
  String get remoteColourActionNothing;

  /// Choice: the button opens the TV guide, like the Guide button. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Open the guide'**
  String get remoteColourActionGuide;

  /// Choice: the button opens the list of recordings, like the Recordings button. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Open your recordings'**
  String get remoteColourActionRecordings;

  /// Choice: while watching live TV, the button goes back to what is on now, like the Live button, and is called what that button is called. Settings > Live TV > Remote buttons, the choice of what one color button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get remoteColourActionLive;

  /// Choice: the button jumps back a few seconds, like the skip back button. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Jump back'**
  String get remoteColourActionSkipBack;

  /// Choice: the button jumps ahead a few seconds, like the skip forward button. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Jump ahead'**
  String get remoteColourActionSkipForward;

  /// Choice: one press turns subtitles on, the next turns them off. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Subtitles on or off'**
  String get remoteColourActionSubtitles;

  /// Choice: the button shows the recording choices for what is on, like the Record button. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get remoteColourActionRecord;

  /// Choice: the button starts the program from the beginning, like the Start Over button. Settings > Live TV > Remote buttons, the choice of what one colour button (red, green, yellow or blue) does on this TV (lib/ui/screens/settings/panel/remote_buttons_screen.dart). Read by viewers on the television: plain words, no key codes, no technical words. Standing rule 13: never name the machinery.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get remoteColourActionStartOver;

  /// Shown over a paused live channel a few minutes before playback starts again by itself, because the television can only hold so much of a channel behind live and the paused moment is about to be lost. minutes is 0 for less than a minute. Read by viewers: plain words, never name the buffer or any machinery (standing rule 13). the owner, 2026-09-24: TiVo resumes by itself.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =0{This will start playing again in less than a minute, so you don\'t lose the part you paused on} =1{This will start playing again in 1 minute, so you don\'t lose the part you paused on} other{This will start playing again in {minutes} minutes, so you don\'t lose the part you paused on}}'**
  String livePauseResumesSoon(int minutes);

  /// Switch in Settings > Subtitles, on by default: after the viewer goes back a few seconds (Back 10, the remote's skip back, Left over the picture), subtitles come on for the part played again and then go off. Apple calls its own version Show on Skip Back.
  ///
  /// In en, this message translates to:
  /// **'Show subtitles after skipping back'**
  String get subtitlesOnSkipBack;

  /// Under the Show subtitles after skipping back switch. Plain household English.
  ///
  /// In en, this message translates to:
  /// **'When you go back a few seconds, subtitles come on for the part you hear again, then go off by themselves'**
  String get subtitlesOnSkipBackSubtitle;

  /// Switch in Settings > Subtitles, off by default: while the Apple TV's sound is muted, subtitles come on and go off again when the sound comes back. Apple calls its own version Show When Muted.
  ///
  /// In en, this message translates to:
  /// **'Subtitles when muted'**
  String get subtitlesWhenMuted;

  /// Under the Subtitles when muted switch. Plain household English.
  ///
  /// In en, this message translates to:
  /// **'Show subtitles while the sound is muted'**
  String get subtitlesWhenMutedSubtitle;

  /// First line of a Start Watching card for a game of a team the household follows, while the game is airing. Select tunes the channel.
  ///
  /// In en, this message translates to:
  /// **'Your team is on now'**
  String get yourTeamOnNow;

  /// First line of a Start Watching card for a followed team's game that starts within a quarter of an hour. {time} is a clock time such as 3:30 PM.
  ///
  /// In en, this message translates to:
  /// **'Your team is on at {time}'**
  String yourTeamOnAt(String time);

  /// How much of a followed team's game is still to come, after the channel on the card's second line. {time} is plain words such as 1 hr 20 min.
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String yourTeamTimeLeft(String time);

  /// How long until a followed team's game starts, after the channel on the card's second line. {time} is plain words such as 12 min.
  ///
  /// In en, this message translates to:
  /// **'Starts in {time}'**
  String yourTeamStartsIn(String time);

  /// A followed team's game starts within the minute.
  ///
  /// In en, this message translates to:
  /// **'Starting now'**
  String get yourTeamStartingNow;

  /// A length of time in plain words, hours and minutes, for a card read from the couch.
  ///
  /// In en, this message translates to:
  /// **'{hours} hr {minutes} min'**
  String durationHoursMinutesWords(int hours, int minutes);

  /// A length of time in plain words, whole hours.
  ///
  /// In en, this message translates to:
  /// **'{hours} hr'**
  String durationHoursWords(int hours);

  /// Button under a search that found nothing, opening the screen that keeps watching the guide for the words typed. "Watch for" is the one verb for a standing recording everywhere in the app (2026-09-26).
  ///
  /// In en, this message translates to:
  /// **'Watch for this'**
  String get searchKeepLooking;

  /// The space bar key on the on-screen search keyboard
  ///
  /// In en, this message translates to:
  /// **'SPACE'**
  String get searchKeySpace;

  /// Sort option in the music library's sort dialog: by the year an album came out
  ///
  /// In en, this message translates to:
  /// **'Release Year'**
  String get musicSortReleaseYear;

  /// Sort option in the music library's sort dialog: newest additions first
  ///
  /// In en, this message translates to:
  /// **'Date Added to Library'**
  String get musicSortDateAddedToLibrary;

  /// Section heading in the music library's dialog, above the switches that show or hide each row
  ///
  /// In en, this message translates to:
  /// **'Row Visibility'**
  String get musicRowVisibility;

  /// Section heading in the favourites display dialog, above the choice between the home view and the library view
  ///
  /// In en, this message translates to:
  /// **'Switch View'**
  String get favoritesSwitchView;

  /// Favourites display option: rows by kind, like the home screen
  ///
  /// In en, this message translates to:
  /// **'Home View'**
  String get favoritesHomeView;

  /// Favourites display option: one grid, like a library
  ///
  /// In en, this message translates to:
  /// **'Library View'**
  String get favoritesLibraryView;

  /// Sort option: the order the playlist was made in
  ///
  /// In en, this message translates to:
  /// **'Playlist Order'**
  String get librarySortPlaylistOrder;

  /// Sort option: alphabetical by name
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get librarySortName;

  /// Sort option: newest additions first
  ///
  /// In en, this message translates to:
  /// **'Date Added'**
  String get librarySortDateAdded;

  /// Sort option for shows: the show with the newest episode first
  ///
  /// In en, this message translates to:
  /// **'Date Episode Added'**
  String get librarySortDateEpisodeAdded;

  /// Sort option: by the date it first came out
  ///
  /// In en, this message translates to:
  /// **'Premiere Date'**
  String get librarySortPremiereDate;

  /// Sort option: by parental rating
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get librarySortRating;

  /// Sort option: by length
  ///
  /// In en, this message translates to:
  /// **'Runtime'**
  String get librarySortRuntime;

  /// Sort option: shuffled
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get librarySortRandom;

  /// Sort option: by critics' score
  ///
  /// In en, this message translates to:
  /// **'Critic Rating'**
  String get librarySortCriticRating;

  /// Sort option: by viewers' score
  ///
  /// In en, this message translates to:
  /// **'Community Rating'**
  String get librarySortCommunityRating;

  /// Sort option: by the viewer's own rating
  ///
  /// In en, this message translates to:
  /// **'My Rating'**
  String get librarySortMyRating;

  /// Sort option: most recently played first
  ///
  /// In en, this message translates to:
  /// **'Last Played'**
  String get librarySortLastPlayed;

  /// Sort option: most played first
  ///
  /// In en, this message translates to:
  /// **'Play Count'**
  String get librarySortPlayCount;

  /// Sort option for songs: by the album's artist
  ///
  /// In en, this message translates to:
  /// **'Album Artist'**
  String get librarySortAlbumArtist;

  /// Sort option for songs: by album
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get librarySortAlbum;

  /// Sort option for songs: by the song's artist
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get librarySortArtist;

  /// Sort option for songs: by track number
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get librarySortNumber;

  /// Sort option: by genre
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get librarySortGenre;

  /// Sort option: folders before the things in them
  ///
  /// In en, this message translates to:
  /// **'Folders First'**
  String get librarySortFoldersFirst;

  /// Sort option for music: by how long it runs
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get librarySortLength;

  /// Sort option for music: by the date it came out
  ///
  /// In en, this message translates to:
  /// **'Release Date'**
  String get librarySortReleaseDate;

  /// Apple TV: the button on a screen opened over a paused programme that closes the screen and plays the programme again (Back on the remote does the same)
  ///
  /// In en, this message translates to:
  /// **'Back to the program'**
  String get backToTheProgram;

  /// Screen reader value of a control whose setting is on (the Subtitles button while subtitles show)
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get buttonValueOn;

  /// Screen reader value of a control whose setting is off (the Subtitles button while no subtitles show)
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get buttonValueOff;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'Picture quality'**
  String get videoQualityTitle;

  /// Short line after the viewer picks a picture quality while a recording that is still being recorded plays straight from its file: no size can change it, and restarting would only put the viewer back.
  ///
  /// In en, this message translates to:
  /// **'A recording still being made plays at its own quality, so this can\'t change it now.'**
  String get videoQualityRecordingOwnQuality;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'Automatic fits the picture to your connection: full quality at home, smaller when the connection is slow, and better again when it improves.'**
  String get videoQualityDescription;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'Automatic (recommended)'**
  String get videoQualityAutomatic;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'Best available'**
  String get videoQualityBest;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'High (1080p)'**
  String get videoQualityHigh;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'Medium (720p)'**
  String get videoQualityMedium;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'Low (480p)'**
  String get videoQualityLow;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'Lowest (360p)'**
  String get videoQualityLowest;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'Fits your connection by itself'**
  String get videoQualityAutomaticDetail;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'The full picture, whatever the connection'**
  String get videoQualityBestDetail;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'About 8 Mbit/s'**
  String get videoQualityHighDetail;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'About 4 Mbit/s'**
  String get videoQualityMediumDetail;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'About 2 Mbit/s, for a weak connection'**
  String get videoQualityLowDetail;

  /// Picture quality setting (adaptive quality, 2026-10-31)
  ///
  /// In en, this message translates to:
  /// **'About 1 Mbit/s, uses the least data'**
  String get videoQualityLowestDetail;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'While the guide is open'**
  String get liveTvSettingsWhileGuideOpen;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Guide video'**
  String get liveTvSettingsGuideVideo;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Where the channel you were watching keeps playing while you browse, and whether the channel you highlight is previewed too. All your TVs share this choice, and your phones and tablets share another.'**
  String get liveTvSettingsGuideVideoDescription;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Keep playing behind the guide'**
  String get liveTvSettingsGuideVideoBehind;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Keep playing in the corner'**
  String get liveTvSettingsGuideVideoCorner;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Preview the highlighted channel in the corner'**
  String get liveTvSettingsGuideVideoPreviewCorner;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Preview by tuning behind the guide'**
  String get liveTvSettingsGuideVideoPreviewTuning;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Choose which channels appear in the Guide for everyone in your home, and star your favorites.'**
  String get liveTvSettingsChannelsSubtitle;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'During playback'**
  String get liveTvSettingsDuringPlayback;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The control row'**
  String get liveTvSettingsControlRow;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Press down while watching to bring up the controls under the progress bar. Which ones appear depends on what is playing. Change their order in Playback controls.'**
  String get liveTvSettingsControlRowSubtitle;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show the Record button'**
  String get liveTvSettingsShowRecordButton;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Turning this off only removes the button. You can still set a recording from the guide.'**
  String get liveTvSettingsShowRecordButtonSubtitle;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Status bar'**
  String get liveTvSettingsStatusBar;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Hide the status bar after'**
  String get liveTvSettingsHideStatusBarAfter;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The status bar stays while paused. The expanded detail closes after a minute with no press while something is playing.'**
  String get liveTvSettingsHideStatusBarDescription;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'3 seconds'**
  String get liveTvSettingsSeconds3;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'5 seconds'**
  String get liveTvSettingsSeconds5;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'8 seconds'**
  String get liveTvSettingsSeconds8;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Never hide the status bar'**
  String get liveTvSettingsNeverHideStatusBar;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Only while VoiceOver or Switch Control is on: the status bar stays until you press a button. With them off it still hides by itself.'**
  String get liveTvSettingsNeverHideStatusBarSubtitle;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Left and right on the clickpad change channels'**
  String get liveTvSettingsLeftRightChannels;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Off (the Apple TV standard): left and right skip 10 seconds instead. Back 10 s is always on the control row either way.'**
  String get liveTvSettingsLeftRightChannelsSubtitle;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get liveTvSettingsPlayer;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Live TV player'**
  String get liveTvSettingsLivePlayer;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The status bar with show details and the Record button, or a simple full-screen player.'**
  String get liveTvSettingsLivePlayerDescription;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Status bar with details and Record'**
  String get liveTvSettingsLivePlayerUnified;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Simple full-screen player'**
  String get liveTvSettingsLivePlayerSimple;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Playback controls'**
  String get liveTvSettingsPlaybackControls;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The order of the buttons under the progress bar, for live TV, recordings and films. Subtitles and the others the remote has no button for come first.'**
  String get liveTvSettingsPlaybackControlsSubtitle;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Dim Flashing Lights'**
  String get liveTvSettingsDimFlashingLights;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The Apple TV can dim flashing lights in what you watch (Settings, Accessibility, Motion). It does not do this on antenna channels or on recordings of them.'**
  String get liveTvSettingsDimFlashingLightsSubtitle;

  /// Settings > Live TV (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get liveTvSettingsSuggestions;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Channel list'**
  String get liveTvChannelsChannelList;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'A channel you switch off leaves the Guide, channel up and down, and search for everyone in your home. Recordings from it stay in Recordings, and anything set to record keeps recording.'**
  String get liveTvChannelsWhatHidingDoes;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Only an administrator account can show or hide channels. You can still change your favorites.'**
  String get liveTvChannelsAdminOnly;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Star the channels you watch most. The Guide can show just these.'**
  String get liveTvChannelsFavoritesSubtitle;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Press left on any channel to jump to a number or a name.'**
  String get liveTvChannelsJumpHint;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Getting the channels...'**
  String get liveTvChannelsLoading;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The channels could not be loaded. Select to try again.'**
  String get liveTvChannelsFailed;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total} channels shown in the Guide'**
  String liveTvChannelsShownOf(int shown, int total);

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'That change didn\'t save. Try again in a moment.'**
  String get liveTvChannelsCouldNotSave;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Hidden channels'**
  String get liveTvChannelsHidden;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Showing and hiding'**
  String get liveTvChannelsShowingAndHiding;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Switch a channel off to hide it for everyone in your home.'**
  String get liveTvChannelsSwitchOffIntro;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Select a channel to add or take away its star.'**
  String get liveTvChannelsStarIntro;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'shown'**
  String get liveTvChannelsStateShown;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'hidden'**
  String get liveTvChannelsStateHidden;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'favorite'**
  String get liveTvChannelsStateFavorite;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'not a favorite'**
  String get liveTvChannelsStateNotFavorite;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Rescan antenna channels'**
  String get rescanTitle;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Look for new antenna channels, and ones that have gone.'**
  String get rescanHubSubtitle;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Looks for antenna channels again. Takes a few minutes and needs the whole antenna. If anything is recording or being watched on antenna, you are told what would stop and asked before it starts. Channels found or lost are listed when it finishes.'**
  String get rescanExplanation;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Rescan'**
  String get rescanAction;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get rescanNotNow;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Checking whether a rescan can start...'**
  String get rescanChecking;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The rescan did not start'**
  String get rescanDidNotStart;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get rescanTryAgain;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Looking for antenna channels...'**
  String get rescanLooking;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'{percent}% done'**
  String rescanPercentDone(int percent);

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 channel found so far} other{{count} channels found so far}}'**
  String rescanFoundSoFar(int count);

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'This takes a few minutes. You can leave this screen; the rescan carries on.'**
  String get rescanCanLeave;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Leave this screen'**
  String get rescanLeave;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Rescan finished'**
  String get rescanFinished;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The rescan did not finish'**
  String get rescanDidNotFinish;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'New channels'**
  String get rescanNewChannels;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Channels no longer found'**
  String get rescanGoneChannels;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The rescan could not be asked for just now. Try again in a moment.'**
  String get rescanUnreachable;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The rescan stopped before it finished. Try again in a few minutes.'**
  String get rescanStopped;

  /// Settings > Live TV > Channels and the antenna rescan (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'This screen lost touch with the rescan. It carries on; come back in a few minutes to see what it found.'**
  String get rescanLostTouch;

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'Rescanning now stops these'**
  String get rescanWarnTitle;

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'Recording now'**
  String get rescanWarnRecordingNow;

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'Starting soon'**
  String get rescanWarnStartingSoon;

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'Live TV'**
  String get rescanWarnLiveTv;

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'A recording'**
  String get rescanWarnUnnamed;

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'Stops now. It was recording until {time}.'**
  String rescanWarnRecordingUntil(String time);

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'Starts at {time}, so it misses its start.'**
  String rescanWarnStartsAt(String time);

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'Antenna live TV stops on every television until the rescan finishes, in a few minutes. Internet channels keep playing.'**
  String get rescanWarnLiveTvNote;

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'The server could not list its recordings, so anything recording from the antenna stops too.'**
  String get rescanWarnRecordingsUnknown;

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 antenna tuner is in use. Whatever is using it stops.} other{{count} antenna tuners are in use. Whatever is using them stops.}}'**
  String rescanWarnBusyTuners(int count);

  /// Settings > Live TV > Channels > Rescan: the warning before a rescan that would stop recordings or live TV (the owner 2026-11-26)
  ///
  /// In en, this message translates to:
  /// **'Stop them and rescan'**
  String get rescanGoAhead;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Button order'**
  String get navButtonOrder;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Arrange the buttons in the menu, and turn each one on or off.'**
  String get navButtonOrderSubtitle;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show Live TV'**
  String get navShowLiveTv;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Goes straight back to the channel you were watching. Only appears when live TV is set up.'**
  String get navShowLiveTvSubtitle;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show Recordings'**
  String get navShowRecordings;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Everything scheduled and everything already recorded. Only appears when live TV is set up.'**
  String get navShowRecordingsSubtitle;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show Guide'**
  String get navShowGuide;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Goes straight to the Guide. On to start with. Live TV also opens the Guide when nothing is playing, so you can turn this off to save room.'**
  String get navShowGuideSubtitle;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Put back the way it started.'**
  String get navOrderPutBack;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The order the menu\'s buttons appear in.'**
  String get navOrderIntro;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Move one with the up and down arrows at the right of its row. The switch turns a button on or off without losing its place.'**
  String get navOrderHowToMove;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Always last'**
  String get navOrderAlwaysLast;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'These two stay at the end. Settings is the one button that has to be in the same place every time, on every screen, for anyone who was never told where it is.'**
  String get navOrderAlwaysLastSubtitle;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Put the order back'**
  String get navOrderReset;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Returns every button to where it started. The on and off switches are left alone.'**
  String get navOrderResetSubtitle;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Drag to move'**
  String get navOrderDragToMove;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Switched off. It keeps its place here.'**
  String get navOrderSwitchedOff;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Always shown'**
  String get navOrderAlwaysShown;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get navOrderMoveUp;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get navOrderMoveDown;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Check for updates automatically'**
  String get aboutCheckUpdatesAutomatically;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Look for a new release once a day and show a banner when one is available. Off by default, because this is the only request the app makes without being asked.'**
  String get aboutCheckUpdatesAutomaticallySubtitle;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Free software under the GNU GPL v3 or later'**
  String get aboutSourceCodeSubtitle;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Diagnostics & Logging'**
  String get aboutDiagnosticsAndLogging;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Capture media, sign-in and network logs and send them as a report'**
  String get aboutDiagnosticsSubtitle;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'External Home Rows'**
  String get homeExternalRows;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Set up outside sources for Home Rows (e.g., Discover, IMDb, Letterboxd, and more!)'**
  String get homeExternalRowsSubtitle;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Home background'**
  String get homeBackground;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Plays behind Home'**
  String get homeBehindSource;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'What keeps playing behind Home, never keeping a channel from anyone else in your home.'**
  String get homeBehindSourceDescription;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Last channel'**
  String get homeBehindLastChannel;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Whatever was playing'**
  String get homeBehindWhateverWasPlaying;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Nothing'**
  String get homeBehindNothing;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The last channel when Moon TV starts, and live TV when you go to Home from it. A film or a recording pauses.'**
  String get homeBehindLastChannelDetail;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The last channel when Moon TV starts, and whatever you were watching when you go to Home.'**
  String get homeBehindWhateverDetail;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Home on its own. What you were watching pauses.'**
  String get homeBehindNothingDetail;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Brightness behind Home'**
  String get homeBehindBrightness;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Dim'**
  String get homeBehindDim;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Bright'**
  String get homeBehindBright;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Sound behind Home'**
  String get homeBehindSound;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get homeBehindLow;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Item preview takes over after'**
  String get homeTakeoverAfter;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Rest on a show or film this long and its picture fills the background.'**
  String get homeTakeoverDescription;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'2 seconds'**
  String get homeSeconds2;

  /// Settings: navigation, button order, About, Home background (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'4 seconds'**
  String get homeSeconds4;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Searching for shows to record isn\'t available yet.'**
  String get watchForNotAvailable;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again in a moment.'**
  String get watchForSomethingWrong;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'On now & coming up'**
  String get watchForOnNowComingUp;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'In your library'**
  String get watchForInYourLibrary;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Elsewhere'**
  String get watchForElsewhere;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Not available yet'**
  String get watchForNotAvailableYet;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Nothing to watch for here yet. Try a show\'s name, or a team\'s.'**
  String get watchForNothingYet;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Watch for this?'**
  String get watchForThisQuestion;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Watch for it'**
  String get watchForItAction;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'PLAYBACK SPEED'**
  String get audioPlayerPlaybackSpeed;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'SLEEP TIMER'**
  String get audioPlayerSleepTimer;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'End of track'**
  String get audioPlayerEndOfTrack;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Save queue as playlist'**
  String get audioPlayerSaveQueue;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'The playlist couldn\'t be saved. Try again in a moment.'**
  String get audioPlayerSaveFailed;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'My Playlist'**
  String get audioPlayerMyPlaylist;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'chosen timer'**
  String get audiobookSleepChosenTimer;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer Finished'**
  String get audiobookSleepFinishedTitle;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Restart Sleep Timer'**
  String get audiobookSleepRestart;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Stop Playback'**
  String get audiobookSleepStopPlayback;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Add Custom Value to Timer'**
  String get audiobookSleepAddCustom;

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Watch for \"{query}\"'**
  String watchForQuery(String query);

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String audioPlayerMinutes(int minutes);

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Saved \"{name}\"'**
  String audioPlayerSaved(String name);

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Your sleep timer ({label}) has finished. What would you like to do?'**
  String audiobookSleepFinishedBody(String label);

  /// Watch for, the music player and the audiobook sleep timer (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Lossless'**
  String get audioQualityLossless;

  /// The item page's Advanced Playback menu (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Advanced Playback'**
  String get advancedPlaybackTitle;

  /// The item page's Advanced Playback menu (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Open in External Player'**
  String get advancedPlaybackExternalPlayer;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Refreshing Lists'**
  String get extListsRefreshingTitle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Refreshing your lists...'**
  String get extListsRefreshingBody;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Successfully refreshed all enabled lists.'**
  String get extListsRefreshedAll;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Your lists couldn\'t be refreshed. Try again in a moment.'**
  String get extListsRefreshFailed;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Home Row Maintenance'**
  String get extListsMaintenance;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Refresh All Enabled Lists'**
  String get extListsRefreshAll;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Force a full update of TMDB and fully custom lists cache.'**
  String get extListsRefreshAllSubtitle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'External Home Row Display'**
  String get extListsDisplay;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Media type badges'**
  String get extListsTypeBadges;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show MOVIE / SERIES labels on external home-row cards'**
  String get extListsTypeBadgesSubtitle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'External Home Row Configurations'**
  String get extListsConfigurations;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'IMDb Lists'**
  String get extListsImdb;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Configure IMDb Top 250, Popular, and other charts.'**
  String get extListsImdbSubtitle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'TMDB Lists'**
  String get extListsTmdb;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Configure Popular, Top Rated, and Trending TMDB lists.'**
  String get extListsTmdbSubtitle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'TMDB lists are not set up for this home yet.'**
  String get extListsTmdbNeedsKey;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Upcoming Calendars'**
  String get extListsUpcoming;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Toggle Upcoming Calendars from Radarr/Sonarr.'**
  String get extListsUpcomingSubtitle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Choose the Discover rows on Home.'**
  String get extListsDiscoverSubtitle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Custom Home Rows Wizard'**
  String get extListsWizard;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'ADVANCED: Configure customized home rows from a variety of sources.'**
  String get extListsWizardSubtitle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Getting the list...'**
  String get extListsGettingList;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Popular Movies'**
  String get extListsPopularMovies;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Top Rated Movies'**
  String get extListsTopRatedMovies;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Now Playing Movies'**
  String get extListsNowPlayingMovies;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Upcoming Movies'**
  String get extListsUpcomingMovies;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Popular TV'**
  String get extListsPopularTv;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Top Rated TV'**
  String get extListsTopRatedTv;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Airing Today TV'**
  String get extListsAiringTodayTv;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'On The Air TV'**
  String get extListsOnTheAirTv;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Trending Movies (Daily)'**
  String get extListsTrendingMoviesDaily;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Trending Movies (Weekly)'**
  String get extListsTrendingMoviesWeekly;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Trending TV (Daily)'**
  String get extListsTrendingTvDaily;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Trending TV (Weekly)'**
  String get extListsTrendingTvWeekly;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Trending All (Weekly)'**
  String get extListsTrendingAllWeekly;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Merge Sonarr and Radarr Calendars?'**
  String get extListsMergeCalendars;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Enable Radarr\'s Upcoming Calendar'**
  String get extListsEnableRadarr;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show Upcoming Cinema Releases'**
  String get extListsCinemaReleases;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show Upcoming Digital Releases'**
  String get extListsDigitalReleases;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show Upcoming Physical Releases'**
  String get extListsPhysicalReleases;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show Release Date on Home?'**
  String get extListsShowReleaseDate;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Enable Sonarr\'s Upcoming Calendar'**
  String get extListsEnableSonarr;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Display Episode Information?'**
  String get extListsEpisodeInfo;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Discover Rows on Home'**
  String get extListsDiscoverRows;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Delete Custom Row'**
  String get extListsDeleteRow;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get extListsTypeList;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'List from User ID'**
  String get extListsTypeFromUserId;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'List from URL'**
  String get extListsTypeFromUrl;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get extListsTypeDiary;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Complete Films'**
  String get extListsTypeCompleteFilms;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Awards/Events'**
  String get extListsTypeAwards;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Movie Collection'**
  String get extListsTypeMovieCollection;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Add a New Custom Home Row'**
  String get extListsAddNewRow;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Create a custom row from TMDB, Letterboxd, or MDBList.'**
  String get extListsAddNewRowSubtitle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Saved Custom Home Rows'**
  String get extListsSavedRows;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Custom Row'**
  String get extListsCustomRow;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'List from TMDB List ID or URL'**
  String get extListsTypeFromTmdbList;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Collection from TMDB Collection ID or URL'**
  String get extListsTypeFromTmdbCollection;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Discard Changes?'**
  String get extListsDiscardTitle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes, do you want to exit the wizard?'**
  String get extListsDiscardBody;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get extListsNo;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get extListsYes;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'This row couldn\'t be loaded'**
  String get extListsRowNotLoaded;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Nothing could be fetched from this address:'**
  String get extListsNothingFetched;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Check the address and try again.'**
  String get extListsCheckAddress;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Edit Custom Home Row'**
  String get extListsEditRow;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Add Custom Home Row'**
  String get extListsAddRow;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get extListsSource;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get extListsType;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Letterboxd Username'**
  String get extListsLetterboxdUsername;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get extListsUsername;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Letterboxd lists are not set up for this home yet.'**
  String get extListsLetterboxdNeedsKey;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'TMDB Collection ID or URL'**
  String get extListsTmdbCollectionId;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'TMDB List ID or URL'**
  String get extListsTmdbListId;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'MDBList URL'**
  String get extListsMdblistUrl;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'MDBList Username'**
  String get extListsMdblistUsername;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'List Name (slug)'**
  String get extListsListSlug;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'MDBList lists need an MDBList API key. Add one in Settings first.'**
  String get extListsMdblistNeedsKey;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get extListsSortBy;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Default (When Added)'**
  String get extListsSortDefault;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Film Name'**
  String get extListsSortFilmName;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Film Popularity'**
  String get extListsSortPopularity;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Release Date'**
  String get extListsSortReleaseDate;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Average Rating'**
  String get extListsSortRating;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get extListsSortShuffle;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Sort Order'**
  String get extListsSortOrder;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'A to Z'**
  String get extListsAtoZ;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Z to A'**
  String get extListsZtoA;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Newest First'**
  String get extListsNewestFirst;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Earliest First'**
  String get extListsEarliestFirst;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Most Popular First'**
  String get extListsMostPopularFirst;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Least Popular First'**
  String get extListsLeastPopularFirst;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Highest First'**
  String get extListsHighestFirst;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Lowest First'**
  String get extListsLowestFirst;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show User Ratings?'**
  String get extListsShowUserRatings;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Home Row Custom Name'**
  String get extListsCustomName;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Enter row name...'**
  String get extListsEnterRowName;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Discover Lists'**
  String get extListsDiscover;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'{title} couldn\'t be fetched. Try again in a moment.'**
  String extListsFetchFailed(String title);

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String extListsDeleteConfirm(String name);

  /// The music player (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Lyrics'**
  String get audioPlayerLyrics;

  /// Settings > Home > External Home Rows (round 11 literal sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Fetching {title}'**
  String extListsFetching(String title);

  /// The drawer's Watch for on a game, one per team (round 11, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Watch for {team}'**
  String liveControlWatchForTeam(String team);

  /// The drawer's Watch for on a game, one per team (round 11, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Watching for {team} games'**
  String liveControlWatchingForTeam(String team);

  /// The drawer's Watch for once its rule exists (round 14, 2026-11-02)
  ///
  /// In en, this message translates to:
  /// **'Watching {team}'**
  String liveControlWatchingTeam(String team);

  /// The drawer's Watch for once its rule exists (round 14, 2026-11-02)
  ///
  /// In en, this message translates to:
  /// **'Stop watching {team}?'**
  String liveControlStopWatchingTeam(String team);

  /// The drawer's Watch for on a game, one per team, naming the team's sport (the owner 2026-11-10: "it should also say what sport"). A school plays several sports and each is its own standing recording, so the sport says which one the button is. {sport} is liveControlTeamSport, lower case, with liveControlTeamSportWomens or liveControlTeamSportMens round it when the league says whose competition it is.
  ///
  /// In en, this message translates to:
  /// **'Watch for {team} {sport}'**
  String liveControlWatchForTeamSport(String team, String sport);

  /// The drawer's Watch for on a game once the household watches for the team, beside a filled star (the owner 2026-11-10)
  ///
  /// In en, this message translates to:
  /// **'Watching {team} {sport}'**
  String liveControlWatchingTeamSport(String team, String sport);

  /// The drawer's Watch for on a game once the household watches for the team: the question the first Select asks (the owner 2026-11-10: with the sport)
  ///
  /// In en, this message translates to:
  /// **'Stop watching {team} {sport}?'**
  String liveControlStopWatchingTeamSport(String team, String sport);

  /// The line shown after a team's Watch for is pressed, naming the sport the button named (the owner 2026-11-10)
  ///
  /// In en, this message translates to:
  /// **'Watching for {team} {sport} games'**
  String liveControlWatchingForTeamSport(String team, String sport);

  /// The line shown after a team's Watch for is stopped, naming the sport the button named (the owner 2026-11-10)
  ///
  /// In en, this message translates to:
  /// **'Stopped watching for {team} {sport} games'**
  String liveControlStoppedWatchingForTeamSport(String team, String sport);

  /// A team's sport as a Watch for button says it after the team's name, lower case: "Watch for Highland football" (the owner 2026-11-10). {sport} is the sport's own word with an underscore for a space.
  ///
  /// In en, this message translates to:
  /// **'{sport, select, football{football} basketball{basketball} hockey{hockey} baseball{baseball} soccer{soccer} softball{softball} volleyball{volleyball} lacrosse{lacrosse} golf{golf} tennis{tennis} rugby{rugby} cricket{cricket} wrestling{wrestling} field_hockey{field hockey} water_polo{water polo} beach_volleyball{beach volleyball} other{{sport}}}'**
  String liveControlTeamSport(String sport);

  /// A team's sport when its league is a women's competition: "Watch for Highland women's basketball" (the owner 2026-11-10)
  ///
  /// In en, this message translates to:
  /// **'women\'s {sport}'**
  String liveControlTeamSportWomens(String sport);

  /// A team's sport when its league says it is a men's competition: "Watch for Highland men's basketball" (the owner 2026-11-10)
  ///
  /// In en, this message translates to:
  /// **'men\'s {sport}'**
  String liveControlTeamSportMens(String sport);

  /// The drawer's Watch for once its rule exists (round 14, 2026-11-02)
  ///
  /// In en, this message translates to:
  /// **'Watching for \"{name}\"'**
  String liveControlWatchingProgram(String name);

  /// The drawer's Watch for once its rule exists (round 14, 2026-11-02)
  ///
  /// In en, this message translates to:
  /// **'Stop watching for \"{name}\"?'**
  String liveControlStopWatchingProgram(String name);

  /// The drawer's Watch for once its rule exists (round 14, 2026-11-02)
  ///
  /// In en, this message translates to:
  /// **'Stopped watching for {team} games'**
  String liveControlStoppedWatchingForTeam(String team);

  /// The drawer's Watch for once its rule exists (round 14, 2026-11-02)
  ///
  /// In en, this message translates to:
  /// **'Stopped watching for \"{name}\"'**
  String liveControlStoppedWatchingFor(String name);

  /// The drawer's Watch for once its rule exists (round 14, 2026-11-02)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t stop watching right now. Try again in a moment.'**
  String get liveControlStopWatchingFailed;

  /// The drawer's Watch for once its rule exists (round 14, 2026-11-02): what VoiceOver says after the name
  ///
  /// In en, this message translates to:
  /// **'Watching'**
  String get liveControlWatchingValue;

  /// The drawer's Watch for once its rule exists (round 14, 2026-11-02): said when Select first turns the button into its stop question
  ///
  /// In en, this message translates to:
  /// **'Press Select again to stop watching'**
  String get liveControlStopWatchingPrompt;

  /// The drawer's Watch for once its rule exists (round 14, 2026-11-02): Select on a rule this profile may not change
  ///
  /// In en, this message translates to:
  /// **'The household watches for this, so this profile can\'t stop it.'**
  String get liveControlRuleIsHousehold;

  /// Delete what's been watched (round 15, 2026-11-06): the fourth choice of a series' Delete; the show stays on the request list
  ///
  /// In en, this message translates to:
  /// **'Delete what\'s been watched, keep getting new episodes'**
  String get houseDeleteWatchedChoice;

  /// Delete what's been watched (round 15): the confirmation's title
  ///
  /// In en, this message translates to:
  /// **'Delete the watched episodes of \"{name}\"?'**
  String houseDeleteWatchedTitle(String name);

  /// Delete what's been watched (round 15; 2026-11-08 the owner: it goes by the person pressing it, whatever others have watched): the line that counts what goes
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 episode you\'ve watched, {size}, goes to Recently Deleted} other{{count} episodes you\'ve watched, {size}, go to Recently Deleted}}'**
  String houseDeleteWatchedEpisodes(int count, String size);

  /// Delete what's been watched (round 15; rule of 2026-11-08): the line that counts what stays; the only reasons left are the asker's own viewing, still arriving, or playing now
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 episode stays: you haven\'t finished it yet, it\'s still arriving, or someone is watching it right now} other{{count} episodes stay: you haven\'t finished them yet, they\'re still arriving, or someone is watching one right now}}'**
  String houseDeleteWatchedKept(int count);

  /// Delete what's been watched (round 15; rule of 2026-11-08): when no episode would go for the person asking
  ///
  /// In en, this message translates to:
  /// **'You haven\'t finished any of it yet.'**
  String get houseDeleteWatchedNothing;

  /// Delete what's been watched (2026-11-08): one line per other profile that hasn't watched some of what goes; said before pressing, never a reason to keep
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 of these hasn\'t been watched by {name} yet} other{{count} of these haven\'t been watched by {name} yet}}'**
  String houseDeleteWatchedOthersNotWatched(int count, String name);

  /// Delete what's been watched (round 15): the last line of the list
  ///
  /// In en, this message translates to:
  /// **'New episodes keep coming to this house. The deleted ones won\'t come back unless you recover them.'**
  String get houseDeleteWatchedKeepsComing;

  /// Delete what's been watched (round 15): the red choice
  ///
  /// In en, this message translates to:
  /// **'Delete watched'**
  String get houseDeleteWatchedConfirm;

  /// Delete what's been watched (round 15): the line after, when the server sent no sentence
  ///
  /// In en, this message translates to:
  /// **'Deleted the watched episodes of \"{name}\"'**
  String houseDeleteWatchedDone(String name);

  /// Delete what's been watched (round 15): the server could not be reached
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the watched episodes right now. Try again in a moment.'**
  String get houseDeleteWatchedFailed;

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'Delete everything and stop getting it'**
  String get houseDeleteChoice;

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'Delete everything for \"{name}\"?'**
  String houseDeleteTitle(String name);

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete. Never a number of days: a deleted item stays until a recording or a delivery needs the room, which can be right away (the owner, 2026-11-07)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}, {size}, go to Recently Deleted until room is needed'**
  String houseDeleteFiles(int count, String size);

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 request is canceled} other{{count} requests are canceled}}'**
  String houseDeleteRequests(int count);

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 download on its way is stopped} other{{count} downloads on their way are stopped}}'**
  String houseDeleteDownloads(int count);

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 scheduled recording is canceled} other{{count} scheduled recordings are canceled}}'**
  String houseDeleteRecordings(int count);

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 recording rule is stopped} other{{count} recording rules are stopped}}'**
  String houseDeleteRules(int count);

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'Nothing of it is in this house now.'**
  String get houseDeleteNothingHere;

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'It won\'t be recorded, requested or delivered to this house again.'**
  String get houseDeleteNeverAgain;

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get houseDeleteConfirm;

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'Deleted everything for \"{name}\"'**
  String houseDeleteDone(String name);

  /// Shown when a long delete (a whole show, or every watched episode) is still going on at the server, or its answer did not come in time. Never an error: the server keeps going.
  ///
  /// In en, this message translates to:
  /// **'Still deleting. This can take a few minutes; you can keep watching. What has gone so far is in Recently Deleted.'**
  String get houseDeleteStillWorking;

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete everything right now. Try again in a moment.'**
  String get houseDeleteFailed;

  /// Delete everything and stop getting it (round 14, 2026-11-02): the third choice of a series' or film's Delete
  ///
  /// In en, this message translates to:
  /// **'Some of it couldn\'t be done: {what}'**
  String houseDeletePartly(String what);

  /// The drawer's picture buttons folded into one (round 11, 2026-11-01): the button and the list's title
  ///
  /// In en, this message translates to:
  /// **'Pictures'**
  String get liveControlPictures;

  /// Settings > Personalization: the sounds switch and its section header (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get personalizationSounds;

  /// Settings > Personalization: the sounds switch (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'A short rising tone when you choose something or a menu opens, a falling one when you go back. Moving around makes no sound.'**
  String get personalizationSoundsSubtitle;

  /// Settings > Personalization > Style (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'OLED protection'**
  String get styleOledProtection;

  /// Settings > Personalization > Style: OLED protection (what it covers, 2026-12-10)
  ///
  /// In en, this message translates to:
  /// **'Moves the menus, pages, messages and the screensaver\'s words by a pixel or two every few minutes. Channel Watch, Sky Watch and Space Watch drift slowly and dim a little after 45 minutes without a button press; weather radio and music dim after 20 minutes, and, with the screensaver off, the menus and the guide after 30. Films and other channels stay as they are.'**
  String get styleOledProtectionSubtitle;

  /// Settings > Home > Home rows (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Display Rewatch Row'**
  String get homeRowsDisplayRewatchRow;

  /// Settings > Home > Home rows (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show Rewatch row in Home Sections'**
  String get homeRowsDisplayRewatchRowSubtitle;

  /// Settings > Home > Home rows (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Display Since You Watched Rows'**
  String get homeRowsDisplaySinceYouWatched;

  /// Settings > Home > Home rows (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show and customize Since You Watched rows in Home Sections.'**
  String get homeRowsDisplaySinceYouWatchedSubtitle;

  /// Settings > Seasonal effects: what the settings search matches the seasonal surprise by (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Off, Automatic, or one effect you pick'**
  String get seasonalSurpriseSearchSubtitle;

  /// Settings > Playback > Automation & Queue: section header (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Skipping'**
  String get automationSkipping;

  /// Settings > Playback > Automation & Queue > Skipping (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Show how much is left'**
  String get automationSegmentCountdown;

  /// Settings > Playback > Automation & Queue > Skipping (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Take the offer away after'**
  String get automationSegmentAutoHide;

  /// Settings > Playback > Automation & Queue > Skipping (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'How long the offer to skip waits on screen when you ignore it. Off leaves it up until the part it would skip has finished.'**
  String get automationSegmentAutoHideDescription;

  /// Settings > Playback > Automation & Queue: the still-watching prompt (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Ask whether you are still watching after a number of episodes in a row.'**
  String get stillWatchingPromptDescription;

  /// Settings > Diagnostics: the crash reports switch (was "Send crash reports to server"; rule 13) (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Send crash reports'**
  String get diagnosticsSendCrashReports;

  /// Search > the show and film card: status line (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Not on TV right now'**
  String get entityCardNotOnTv;

  /// Search > the show and film card: under the control once it is on (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Press to stop'**
  String get entityCardPressToStop;

  /// Search > the show and film card: the options row (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Change how this is recorded'**
  String get entityCardOptions;

  /// Search > the show and film card: why the control is dimmed (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Recording isn\'t available on this profile.'**
  String get entityCardRecordingNotAllowed;

  /// Search > the show and film card: why the control is dimmed (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Asking for this isn\'t available on this profile.'**
  String get entityCardRequestNotAllowed;

  /// Search > the show and film card: why a request cannot be pressed, and the answer after one (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'There\'s nothing to ask for here yet. It isn\'t on television and nobody has it.'**
  String get entityCardNothingToAskFor;

  /// Search > the show and film card: after Watch for when every showing is a repeat (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Only repeats are on for now, so nothing is set to record yet.'**
  String get entityCardOnlyRepeatsSoFar;

  /// Search > the show and film card: status line; date is a spoken date such as Saturday, 11 October (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Not on TV through {date}'**
  String entityCardNotOnTvThrough(String date);

  /// Search > the show and film card: status line (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Only repeats on for now'**
  String get entityCardOnlyRepeatsForNow;

  /// Search > the show and film card: status line (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Only repeats on through {date}'**
  String entityCardOnlyRepeatsThrough(String date);

  /// Search > the show and film card: the day in the next-showing line (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get entityCardToday;

  /// Search > the show and film card: the day in the next-showing line (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get entityCardTomorrow;

  /// Search > the show and film card: status line (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Next: {when} {time}'**
  String entityCardNextLine(String when, String time);

  /// Search > the show and film card: status line without a channel (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'On now'**
  String get entityCardOnNow;

  /// Search > the show and film card: status line (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'On now on {channel}'**
  String entityCardOnNowOn(String channel);

  /// Search > the show and film card: next showing (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Today {time}'**
  String entityCardTodayAt(String time);

  /// Search > the show and film card: next showing (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Tomorrow {time}'**
  String entityCardTomorrowAt(String time);

  /// Search > the show and film card: next showing (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Next {day} {time}'**
  String entityCardNextDayAt(String day, String time);

  /// Search > the show and film card: the one control, on (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Watching for new episodes'**
  String get entityCardWatchingForNewEpisodes;

  /// Search > the show and film card: the one control (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Watch for new episodes'**
  String get entityCardWatchForNewEpisodes;

  /// Search > the show and film card: the one control on a show the household has (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get entityCardOpen;

  /// Search > the show and film card: the one control, on (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Recording it'**
  String get entityCardRecordingIt;

  /// Search > the show and film card: the one control (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Record it'**
  String get entityCardRecordIt;

  /// Search > the show and film card: the one control after an earlier request failed or was removed (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Request it again'**
  String get entityCardRequestItAgain;

  /// Search > the show and film card: the one control (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Request it'**
  String get entityCardRequestIt;

  /// Search > the show and film card: the one control, on (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Watching for it'**
  String get entityCardWatchingForIt;

  /// Search > the show and film card: after the control is pressed again (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Stopped watching for {title}.'**
  String entityCardStoppedWatchingFor(String title);

  /// Search > the show and film card: after the control is pressed again (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'{title} won\'t be recorded.'**
  String entityCardWontBeRecorded(String title);

  /// Search > the show and film card: after the control is pressed again (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Canceled the request for {title}.'**
  String entityCardCanceledRequest(String title);

  /// Search > the show and film card: after Watch for new episodes (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Watching for new episodes of {title}'**
  String entityCardWatchingForNewEpisodesOf(String title);

  /// Search > the show and film card: after Watch for new episodes (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'It will record when it is on.'**
  String get entityCardWillRecordWhenOn;

  /// Search > the show and film card: after Watch for it (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Watching for {title}'**
  String entityCardWatchingForTitle(String title);

  /// Search > the show and film card: after Watch for it (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'It will record whenever it is on.'**
  String get entityCardWillRecordWheneverOn;

  /// Search > the show and film card: after Record it (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Recording {title}'**
  String entityCardRecordingTitle(String title);

  /// Search > the show and film card: after Record it (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Just this once, when it airs.'**
  String get entityCardJustThisOnce;

  /// Search > the show and film card: after Request it (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Requested. Not here yet.'**
  String get entityCardRequestedNotHereYet;

  /// Search > the show and film card: after Request it (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'It is in the Recording Manager, under Requested.'**
  String get entityCardInRecordingManager;

  /// Search > the show and film card: under the airings (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{and 1 more time.} other{and {count} more times.}}'**
  String entityCardMoreAirings(int count);

  /// Search > the show and film card: after pressing a control that cannot be stopped from here (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'You can take that off in the Recording Manager.'**
  String get entityCardCannotStopHere;

  /// Search > the show and film card: after a press that did not go through (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t do that right now. Try again in a moment.'**
  String get entityCardTryAgain;

  /// Search > the show and film card: after a Watch for that could not be set up (round 12 settings search sweep, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t set that up right now. Try again in a moment.'**
  String get entityCardSetUpFailed;

  /// iPhone and iPad player > Subtitles sheet: heading over the subtitle looks (size and colours, the same choices as Settings > Subtitles) (round 12 phone playback controls, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'How subtitles look'**
  String get playerSubtitleStyleHeading;

  /// iPhone and iPad player > Subtitles sheet: button that makes the subtitle words one step smaller (round 12 phone playback controls, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Smaller'**
  String get playerSubtitleSmaller;

  /// iPhone and iPad player > Subtitles sheet: button that makes the subtitle words one step larger (round 12 phone playback controls, 2026-11-01)
  ///
  /// In en, this message translates to:
  /// **'Larger'**
  String get playerSubtitleLarger;

  /// Guide filter: the first choice under Sports, every sport at once (the owner 2026-11-14: filter the guide for one sport or all of them)
  ///
  /// In en, this message translates to:
  /// **'All sports'**
  String get guideAllSports;

  /// Guide filter: one sport under Sports, as its choice says it. In a US guide Football is American football and Soccer is separate. 'other' is every sport the list has no name for.
  ///
  /// In en, this message translates to:
  /// **'{sport, select, football{Football} basketball{Basketball} baseball{Baseball} hockey{Hockey} soccer{Soccer} golf{Golf} tennis{Tennis} racing{Racing} combat{Boxing and MMA} wrestling{Wrestling} volleyball{Volleyball} softball{Softball} lacrosse{Lacrosse} rugby{Rugby} cricket{Cricket} poker{Poker} rodeo{Rodeo} outdoors{Fishing and hunting} other{Other sports}}'**
  String guideSportName(String sport);

  /// Guide filter: the Sports filter narrowed to one sport, as the filter's own line and the guide's filtered note say it: 'Sports: Football'
  ///
  /// In en, this message translates to:
  /// **'Sports: {sport}'**
  String guideSportsFilterLabel(String sport);

  /// Guide filter, for VoiceOver: one sport's choice and how many programmes in the guide's hours are that sport: 'Football, 12 in the guide'
  ///
  /// In en, this message translates to:
  /// **'{sport}, {count, plural, =1{1 in the guide} other{{count} in the guide}}'**
  String guideSportCountSpoken(String sport, int count);

  /// CarPlay and HomeView tab bar: the tab with the music, audiobooks and playlists, beside Live TV, Recordings and Library (HOMEVIEW 2026-11-14). One short word.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get carPlayListenTab;

  /// CarPlay and HomeView Live TV tab: the heading over the channels that come in on the house aerial. One word.
  ///
  /// In en, this message translates to:
  /// **'Antenna'**
  String get carPlayAntennaChannels;

  /// CarPlay and HomeView Live TV tab: the heading over the channels that come over the internet. One word.
  ///
  /// In en, this message translates to:
  /// **'Internet'**
  String get carPlayInternetChannels;

  /// CarPlay and HomeView Recordings tab: the heading over the newest recordings, after Continue Watching.
  ///
  /// In en, this message translates to:
  /// **'Recently recorded'**
  String get carPlayRecentlyRecorded;

  /// CarPlay and HomeView alert when a live channel cannot start because everything the home can watch or record at once is in use. Household words only: never tuner, server or stream (rule 13). Longest form; the screen shows the longest that fits.
  ///
  /// In en, this message translates to:
  /// **'Everything that can play at once is busy. Try again when something stops.'**
  String get carPlayAllBusyLong;

  /// Short form of carPlayAllBusyLong for a narrow screen.
  ///
  /// In en, this message translates to:
  /// **'Everything is busy right now'**
  String get carPlayAllBusyShort;

  /// CarPlay and HomeView alert when a channel, film or recording would not start for any other reason. No error detail (rule 13).
  ///
  /// In en, this message translates to:
  /// **'This won\'t play right now. Try again in a moment.'**
  String get carPlayWontPlayLong;

  /// Short form of carPlayWontPlayLong.
  ///
  /// In en, this message translates to:
  /// **'Won\'t play right now'**
  String get carPlayWontPlayShort;

  /// CarPlay and HomeView alert, TiVo's question (the owner 2026-10-05): a recording needs the channel this screen is watching. program: 'Trivia!'; channel: 'N.1 KBBB'. Never names a tuner.
  ///
  /// In en, this message translates to:
  /// **'{program} is about to record on {channel}. To record it, this screen needs to change channel.'**
  String carPlayTunerAskLong(String program, String channel);

  /// Short form of carPlayTunerAskLong.
  ///
  /// In en, this message translates to:
  /// **'{program} is about to record'**
  String carPlayTunerAskShort(String program);

  /// carPlayTunerAskLong for a profile with an age limit, which is not told the program's name.
  ///
  /// In en, this message translates to:
  /// **'A recording is about to start. To record it, this screen needs to change channel.'**
  String get carPlayTunerAskUnnamedLong;

  /// Short form of carPlayTunerAskUnnamedLong.
  ///
  /// In en, this message translates to:
  /// **'A recording is about to start'**
  String get carPlayTunerAskUnnamedShort;

  /// CarPlay and HomeView alert button: give the channel to the recording. Also what happens when nobody answers.
  ///
  /// In en, this message translates to:
  /// **'Record it (change channel)'**
  String get carPlayTunerRecord;

  /// CarPlay and HomeView alert button: stay on the channel and skip the recording.
  ///
  /// In en, this message translates to:
  /// **'Keep watching (don\'t record)'**
  String get carPlayTunerKeep;

  /// CarPlay and HomeView alert after the channel was given to the recording. program: 'Trivia!'.
  ///
  /// In en, this message translates to:
  /// **'Recording {program}. Choose another channel to keep watching.'**
  String carPlayTunerYieldedLong(String program);

  /// Short form of carPlayTunerYieldedLong.
  ///
  /// In en, this message translates to:
  /// **'Recording {program}'**
  String carPlayTunerYieldedShort(String program);

  /// carPlayTunerYieldedLong for a profile with an age limit.
  ///
  /// In en, this message translates to:
  /// **'Something is recording now. Choose another channel to keep watching.'**
  String get carPlayTunerYieldedUnnamed;

  /// CarPlay and HomeView: a list while its rows are being fetched.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get carPlayLoading;

  /// CarPlay and HomeView: a list with nothing in it.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get carPlayNothingHere;

  /// Settings > Emulator Cores > a core's settings: the core has not been downloaded (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This core is not downloaded yet.'**
  String get emulatorCoreSettingsNotDownloaded;

  /// Settings > Emulator Cores > a core's settings: this device cannot list the core's options (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This core\'s settings cannot be read on this device. You can still reset them to defaults below.'**
  String get emulatorCoreSettingsUnreadable;

  /// Settings > Emulator Cores > a core's settings: reading the options failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not read this core\'s settings.'**
  String get emulatorCoreSettingsReadFailed;

  /// Settings > Emulator Cores > a core's settings: snack bar when a change could not be saved (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not save these settings.'**
  String get emulatorCoreSettingsSaveFailed;

  /// Settings > Emulator Cores > a core's settings: snack bar when Reset to defaults failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not reset these settings.'**
  String get emulatorCoreSettingsResetFailed;

  /// Settings > Emulator Cores > a core's settings: the screen title, {system} is the game system's name such as Nintendo 64 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{system} settings'**
  String emulatorCoreSettingsTitle(String system);

  /// Settings > Emulator Cores > a core's settings: the warning banner at the top (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'These are the emulator core\'s own settings. Some combinations can stop a game from starting, or close the app while it runs. If something breaks, use Reset to defaults below.'**
  String get emulatorCoreSettingsWarning;

  /// Settings > Diagnostics: snack bar after a report was sent (was "Report sent to server"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Report sent'**
  String get diagnosticsReportSent;

  /// Settings > Diagnostics: snack bar after a report was sent, with the report's file name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Report sent: {fileName}'**
  String diagnosticsReportSentNamed(String fileName);

  /// Settings > Diagnostics: snack bar when sending a report failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The report could not be sent. Try again in a moment.'**
  String get diagnosticsReportNotSent;

  /// Settings > Diagnostics: snack bar after Copy all logs (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Logs copied to clipboard'**
  String get diagnosticsLogsCopied;

  /// Settings > Diagnostics: snack bar after one log entry was copied (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Entry copied to clipboard'**
  String get diagnosticsEntryCopied;

  /// Settings > Diagnostics: snack bar after Clear captured logs (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Logs cleared'**
  String get diagnosticsLogsCleared;

  /// Settings > Diagnostics: the log filter with no category chosen (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get diagnosticsAllCategories;

  /// Settings > Diagnostics: section header (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Logging'**
  String get diagnosticsLogging;

  /// Settings > Diagnostics: the logging switch (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Enable diagnostic logging'**
  String get diagnosticsEnableLogging;

  /// Settings > Diagnostics: the logging switch's subtitle (was "sent to the server as a report"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Capture media, Discover sign-in, network and other diagnostics so they can be sent as a report.'**
  String get diagnosticsEnableLoggingSubtitle;

  /// Settings > Diagnostics: the crash reports switch's subtitle (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Save a report when the app crashes and send it to your own server the next time it connects. Nothing is sent anywhere else.'**
  String get diagnosticsSendCrashReportsSubtitle;

  /// Settings > Diagnostics: section header while logging is off (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get diagnosticsReports;

  /// Settings > Diagnostics: section header while logging is on, with how many entries are held (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Reports (1 entry captured)} other{Reports ({count} entries captured)}}'**
  String diagnosticsReportsCaptured(int count);

  /// Settings > Diagnostics: the send button; the privacy policy names it in these words (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Send report to server'**
  String get diagnosticsSendReport;

  /// Settings > Diagnostics: button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Copy all logs'**
  String get diagnosticsCopyAllLogs;

  /// Settings > Diagnostics: Copy all logs subtitle (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Copy the full report to the clipboard.'**
  String get diagnosticsCopyAllLogsSubtitle;

  /// Settings > Diagnostics: button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Clear captured logs'**
  String get diagnosticsClearLogs;

  /// Settings > Diagnostics: Clear captured logs subtitle (was "in the current buffer"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Discard everything captured so far.'**
  String get diagnosticsClearLogsSubtitle;

  /// Settings > Diagnostics: section header over the log list (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Recent logs'**
  String get diagnosticsRecentLogs;

  /// Settings > Diagnostics: section header over a filtered log list (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Recent logs ({shown} of {count})'**
  String diagnosticsRecentLogsFiltered(int shown, int count);

  /// Settings > Diagnostics: the log filter button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get diagnosticsFilter;

  /// Settings > Diagnostics: Send report subtitle while logging is off (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Enable diagnostic logging first.'**
  String get diagnosticsEnableLoggingFirst;

  /// Settings > Diagnostics: Send report subtitle when the server takes no reports (was "The active server does not support report uploads."; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Your server cannot receive reports.'**
  String get diagnosticsReportsNotTaken;

  /// Settings > Diagnostics: Send report subtitle with nothing captured (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'No entries captured yet.'**
  String get diagnosticsNoEntriesYet;

  /// Settings > Diagnostics: Send report subtitle (was "Upload the captured logs to the active server.") (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Send the captured logs to your own server as a report.'**
  String get diagnosticsSendReportSubtitle;

  /// Settings > Diagnostics: the log list when the chosen category has nothing (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'No {category} entries. {total} captured in other categories. Tap Filter to change.'**
  String diagnosticsFilteredEmpty(String category, int total);

  /// Settings > Diagnostics: the log list with logging on and nothing captured (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'No log entries yet. Reproduce the issue, then send a report.'**
  String get diagnosticsNoLogEntries;

  /// Settings > Diagnostics: the log list with logging off (was "send a report to the server"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Logging is off. Turn it on, reproduce the issue, then send a report.'**
  String get diagnosticsLoggingOff;

  /// Settings > Diagnostics: a log category (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get diagnosticsCategoryMedia;

  /// Settings > Diagnostics: a log category (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Discover sign-in'**
  String get diagnosticsCategoryDiscoverSignIn;

  /// Settings > Diagnostics: a log category (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get diagnosticsCategorySync;

  /// Settings > Audio: the button that detects the audio setup again (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Re-detect & apply recommended'**
  String get audioPrefsRedetect;

  /// Settings > Audio: subtitle of Re-detect & apply recommended (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Re-run audio detection and reset to the recommended settings.'**
  String get audioPrefsRedetectSubtitle;

  /// Settings > Audio: snack bar after re-detecting, {route} names where the sound goes such as HDMI (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Audio re-detected: {route}'**
  String audioPrefsRedetected(String route);

  /// Settings > Audio: section header over the default audio language (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Audio Stream'**
  String get audioPrefsAudioStream;

  /// Settings > Audio: section header over the passthrough mode (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Audio Output'**
  String get audioPrefsAudioOutput;

  /// Settings > Audio: section header over the per-format switches in manual mode (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Passthrough Settings'**
  String get audioPrefsPassthroughSettings;

  /// Settings > Audio: section header over the channel limit and the other advanced settings (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get audioPrefsAdvanced;

  /// Settings > Phones and tablets: the screen title and the Settings entry (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Phones and tablets'**
  String get phonesTabletsTitle;

  /// Settings: subtitle of the Phones and tablets entry (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Watch this house\'s television away from home'**
  String get phonesTabletsSubtitle;

  /// Settings > Phones and tablets: the line over the list (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Phones and tablets that can watch this house\'s television away from home.'**
  String get phonesTabletsIntro;

  /// Settings > Phones and tablets: the list when no phone has been added (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'None yet.'**
  String get phonesTabletsNone;

  /// Settings > Phones and tablets: the add button, and the title of the screen showing the code (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Add a phone or tablet'**
  String get phonesTabletsAdd;

  /// Settings > Phones and tablets: while the list loads (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Looking for the house\'s phones and tablets…'**
  String get phonesTabletsLooking;

  /// Settings > Phones and tablets: title of the dialog choosing phone or tablet (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'What are you adding?'**
  String get phonesTabletsWhichTitle;

  /// Settings > Phones and tablets: message of the dialog choosing phone or tablet (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'It gets a name here so you can tell it apart later.'**
  String get phonesTabletsWhichMessage;

  /// Settings > Phones and tablets: a phone that is connected now (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'In use now'**
  String get phonesTabletsInUseNow;

  /// Settings > Phones and tablets: a phone that has never connected (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Never used'**
  String get phonesTabletsNeverUsed;

  /// Settings > Phones and tablets: when a phone last connected (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Last used today'**
  String get phonesTabletsLastUsedToday;

  /// Settings > Phones and tablets: when a phone last connected (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Last used yesterday'**
  String get phonesTabletsLastUsedYesterday;

  /// Settings > Phones and tablets: when a phone last connected this week, {weekday} is a day name such as Monday (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Last used {weekday}'**
  String phonesTabletsLastUsedOn(String weekday);

  /// Settings > Phones and tablets: when a phone last connected more than a week ago, such as Last used 3 November (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Last used {day} {month}'**
  String phonesTabletsLastUsedOnDate(int day, String month);

  /// Settings > Phones and tablets: a month's name from its number, for phonesTabletsLastUsedOnDate (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{month, select, 1{January} 2{February} 3{March} 4{April} 5{May} 6{June} 7{July} 8{August} 9{September} 10{October} 11{November} 12{December} other{{month}}}'**
  String phonesTabletsMonth(String month);

  /// Settings > Phones and tablets: title of the dialog removing a phone (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String phonesTabletsRemoveTitle(String name);

  /// Settings > Phones and tablets: message of the dialog removing a phone (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{name} will no longer be able to watch away from home. It can be added again later.'**
  String phonesTabletsRemoveMessage(String name);

  /// Settings > Phones and tablets > Add: the first step (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'1. On the phone, open Moon TV, go to Settings, Connect to home.'**
  String get phonesTabletsStep1;

  /// Settings > Phones and tablets > Add: the second step (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'2. Point its camera at this code.'**
  String get phonesTabletsStep2;

  /// Settings > Phones and tablets > Add: under the code (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This code works for two minutes and for one phone.'**
  String get phonesTabletsOneUse;

  /// Settings > Phones and tablets > Add: the address to type when the phone cannot read the code (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'If the phone asks for the address, it is {host}.'**
  String phonesTabletsAddressLine(String host);

  /// Settings > Phones and tablets > Add: the code's two minutes are over (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The code ran out. Add the phone again for a new one.'**
  String get phonesTabletsRanOut;

  /// Settings > Phones and tablets > Add: the phone arrived (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{name} can now watch away from home. It uses this house\'s accounts and remembers where everyone left off.'**
  String phonesTabletsAdded(String name);

  /// Settings > Phones and tablets > Add: the spoken label of the square code (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The square code for the phone to read'**
  String get phonesTabletsCodeForPhone;

  /// Settings > Playback controls: where the Record control appears (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Live TV, when you may record'**
  String get playbackControlsWhereRecord;

  /// Settings > Playback controls: where the Up next control appears (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'When something comes next'**
  String get playbackControlsWhereUpNext;

  /// Settings > Playback controls: where the Start over control appears (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Once you are past the start'**
  String get playbackControlsWhereStartOver;

  /// Settings > Playback controls: where the Subtitles control appears (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'When there are subtitles'**
  String get playbackControlsWhereSubtitles;

  /// Settings > Playback controls: where the Audio control appears (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'When there is more than one soundtrack'**
  String get playbackControlsWhereAudio;

  /// Settings > Playback controls: where the Go to series control appears (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Episodes and recordings of a show'**
  String get playbackControlsWhereSeries;

  /// Settings > Playback controls: where the Go to film control appears (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Films'**
  String get playbackControlsWhereFilm;

  /// Settings > Playback controls: where the other controls appear (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Everything you watch'**
  String get playbackControlsWhereEverything;

  /// Settings > Playback controls: a control with no remote shortcut (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'No remote button does this'**
  String get playbackControlsNoRemoteButton;

  /// Settings > Playback controls: the hint under a control while it is picked up (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Up or Down to move. Press to let go.'**
  String get playbackControlsMoveHint;

  /// Settings > Playback controls: the paragraph at the top (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The buttons under the progress bar while something plays. The top row comes first and has the first focus; the bottom row repeats what the remote already does, and each of those shows its remote shortcut. When they all fit, they share one row in this order. Press a control to pick it up, then Up or Down to move it, across the rows too.'**
  String get playbackControlsIntro;

  /// Settings > Playback controls: section header (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Top row'**
  String get playbackControlsTopRow;

  /// Settings > Playback controls: section header (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Bottom row'**
  String get playbackControlsBottomRow;

  /// Settings > Playback controls: the reset button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Put back the standard order'**
  String get playbackControlsReset;

  /// Settings > Playback controls: the reset button's subtitle (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Subtitles, Audio, Record and the others the remote has no button for on top; the play, skip and live controls below.'**
  String get playbackControlsResetSubtitle;

  /// Settings > Playback controls: the grab handle on each control (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get playbackControlsMove;

  /// Settings > Playback controls: the grab handle while the control is picked up (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Moving'**
  String get playbackControlsMoving;

  /// Settings > Playback controls: what VoiceOver says for a control's row, {control} is its name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{control}, Move'**
  String playbackControlsMoveSpoken(String control);

  /// Settings > Watch Together: section header over the switches (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Watch Together Options'**
  String get syncPlayWatchTogetherOptions;

  /// Settings > Home rows: section header over the rewatch row's settings (drawn in capitals) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Rewatch'**
  String get homeRowsRewatch;

  /// Settings > Home rows > Rewatch: Sort By description (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Choose sorting method for completed items'**
  String get homeRowsRewatchSortByDescription;

  /// Settings > Home rows > Rewatch: switch (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Include Movies'**
  String get homeRowsRewatchIncludeMovies;

  /// Settings > Home rows > Rewatch: Include Movies subtitle (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Show watched movies in the rewatch row'**
  String get homeRowsRewatchIncludeMoviesSubtitle;

  /// Settings > Home rows > Rewatch: switch (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Include Shows'**
  String get homeRowsRewatchIncludeShows;

  /// Settings > Home rows > Rewatch: Include Shows subtitle (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Show watched TV shows in the rewatch row'**
  String get homeRowsRewatchIncludeShowsSubtitle;

  /// Settings > Home rows > Rewatch: switch (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Include Collections'**
  String get homeRowsRewatchIncludeCollections;

  /// Settings > Home rows > Rewatch: Include Collections subtitle (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Show watched collections in the rewatch row'**
  String get homeRowsRewatchIncludeCollectionsSubtitle;

  /// Settings > Home rows: section header over the Since You Watched rows' settings (drawn in capitals) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Since You Watched'**
  String get homeRowsSinceYouWatched;

  /// Settings > Home rows > Since You Watched: Source description (was "the local-content-only Moon TV special or TMDB's similarity metric"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Choose where recommendations come from: Moon TV\'s own pick from your library, or similar titles from TMDB. Online recommendations need Discover to be set up.'**
  String get homeRowsSinceYouWatchedSourceDescription;

  /// Settings > Home rows > Since You Watched: picker title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Source Type'**
  String get homeRowsSinceYouWatchedSourceType;

  /// Settings > Home rows > Since You Watched: Source Type description (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Choose type of items to recommend'**
  String get homeRowsSinceYouWatchedSourceTypeDescription;

  /// Settings > Home rows > Since You Watched: picker title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Source Item'**
  String get homeRowsSinceYouWatchedSourceItem;

  /// Settings > Home rows > Since You Watched: Source Item description (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Choose which source item to base recommendations on'**
  String get homeRowsSinceYouWatchedSourceItemDescription;

  /// Settings > Home rows > Since You Watched: picker title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Number of Rows to Add'**
  String get homeRowsSinceYouWatchedNumRows;

  /// Settings > Home rows > Since You Watched: Number of Rows to Add description (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Choose how many Since You Watched rows to display (1-5)'**
  String get homeRowsSinceYouWatchedNumRowsDescription;

  /// Settings > Home rows > Since You Watched: switch (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Include Previously Watched'**
  String get homeRowsSinceYouWatchedIncludeWatched;

  /// Settings > Home rows > Since You Watched: Include Previously Watched subtitle (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Include watched items in recommendations'**
  String get homeRowsSinceYouWatchedIncludeWatchedSubtitle;

  /// Settings > Home rows > Studios picker: loading the studios failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the studios in your library. Try again in a moment.'**
  String get homeRowsStudiosLoadFailed;

  /// Settings > Home rows > Studios picker: the library has no studios (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'No studios found in library.'**
  String get homeRowsStudiosNone;

  /// Settings > Home rows > Studios picker: the count over the list (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{selected} of {total} selected ({visible} visible)'**
  String homeRowsStudiosSelectedCount(int selected, int total, int visible);

  /// Settings > External Home Rows: a custom row's subtitle, {source} such as IMDb and {type} such as List (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Source: {source} | Type: {type}'**
  String extListsSourceAndType(String source, String type);

  /// The heading at the start of Home's one-line summary of tonight (the Tonight for you line).
  ///
  /// In en, this message translates to:
  /// **'Tonight for you'**
  String get homeTonightLabel;

  /// A followed team's game on now, in Home's Tonight for you line. {game} is the guide's name for it, such as Red Wings at Bruins.
  ///
  /// In en, this message translates to:
  /// **'{game}, on now'**
  String homeTonightGameOnNow(String game);

  /// A followed team's game on now and its channel, in Home's Tonight for you line. {game} such as Red Wings at Bruins; {channel} such as FOX 2.
  ///
  /// In en, this message translates to:
  /// **'{game}, on now ({channel})'**
  String homeTonightGameOnNowChannel(String game, String channel);

  /// A followed team's game later tonight, in Home's Tonight for you line. {time} is a clock time such as 7:30 PM.
  ///
  /// In en, this message translates to:
  /// **'{game}, at {time}'**
  String homeTonightGameLater(String game, String time);

  /// A followed team's game later tonight and its channel, in Home's Tonight for you line.
  ///
  /// In en, this message translates to:
  /// **'{game}, at {time} ({channel})'**
  String homeTonightGameLaterChannel(String game, String time, String channel);

  /// How many recordings finished in the last day and are not watched yet, in Home's Tonight for you line.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new recording} other{{count} new recordings}}'**
  String homeTonightNewRecordings(int count);

  /// The newest film or show that arrived in the last day, in Home's Tonight for you line.
  ///
  /// In en, this message translates to:
  /// **'{title} arrived'**
  String homeTonightArrived(String title);

  /// What is being recorded right now, in Home's Tonight for you line.
  ///
  /// In en, this message translates to:
  /// **'{title} is recording'**
  String homeTonightRecording(String title);

  /// What is being recorded right now when it is more than one, in Home's Tonight for you line. {count} is how many others.
  ///
  /// In en, this message translates to:
  /// **'{title} and {count, plural, =1{1 more} other{{count} more}} are recording'**
  String homeTonightRecordingMore(String title, int count);

  /// Settings > Home: the switch for the one line at the top of Home.
  ///
  /// In en, this message translates to:
  /// **'Tonight for you'**
  String get homeTonightSetting;

  /// Settings > Home: what the Tonight for you switch does.
  ///
  /// In en, this message translates to:
  /// **'One line at the top of Home with what matters tonight'**
  String get homeTonightSettingSubtitle;

  /// Recording Manager: the hold menu's remove option on a request, when the server sent no words of its own (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Remove request'**
  String get recordingManagerRemoveRequest;

  /// Recording Manager: a rule with no title and no phrase (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get recordingManagerUntitled;

  /// Recording Manager: hold menu option on a request (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Search again now'**
  String get recordingManagerSearchAgain;

  /// Recording Manager: hold menu option on a recording (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Change settings'**
  String get recordingManagerChangeSettings;

  /// Recording Manager and Recording options: the question before a request is cancelled (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Cancel the request for \"{title}\"?'**
  String recordingManagerCancelRequestTitle(String title);

  /// Recording Manager and Recording options: under the question before a request is cancelled (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'It will no longer be requested.'**
  String get recordingManagerNoLongerRequested;

  /// Recording Manager: the server has no Watch for (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Watching for shows by name isn\'t set up here yet.'**
  String get recordingManagerUnavailable;

  /// Recording Manager: the empty list in the demo's read-only view (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Nothing is set to record yet.'**
  String get recordingManagerNothingToRecord;

  /// Recording Manager: the empty list where there is no Watch for (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Nothing is set to record yet. Choose a program in the Guide and press Record, or press Record while something is playing.'**
  String get recordingManagerNothingToRecordGuide;

  /// Recording Manager: the empty antenna list; names the Watch for this button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'You\'re not watching for anything yet. Search for a show and choose \"Watch for this\", or press Record while something is playing.'**
  String get recordingManagerNothingWatchedFor;

  /// Recording Manager: the empty requests list (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Nothing has been requested yet. To ask for a film or show that isn\'t here, find it in Search and choose Request.'**
  String get recordingManagerNothingRequested;

  /// Recording Manager: heading over the recordings, in priority order (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get recordingManagerRecordingHeading;

  /// Recording Manager: under the Recording heading (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'In order. The top one wins when two of these want to record at the same time.'**
  String get recordingManagerRecordingSubtitle;

  /// Recording Manager: heading over requests that have arrived (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Arrived'**
  String get recordingManagerArrived;

  /// Recording Manager: under the Arrived heading (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Each one leaves this list once it has been played, or after a day.'**
  String get recordingManagerArrivedSubtitle;

  /// Recording Manager: heading over requests not here yet (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get recordingManagerOnTheWay;

  /// Recording Manager and Recording options: the button that cancels a request (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get recordingManagerCancelRequest;

  /// Recording options: the Episodes row's value, and the safe answer of the repeats question (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'New episodes only'**
  String get recordingOptionsNewEpisodesOnly;

  /// Recording options: the Episodes row's value on a Watch for rule, and the safe answer of the repeats question (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'New showings only'**
  String get recordingOptionsNewShowingsOnly;

  /// Recording options: the Episodes row's value (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'New episodes and repeats'**
  String get recordingOptionsNewEpisodesAndRepeats;

  /// Recording options: the Episodes row's value on a Watch for rule (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'New showings and repeats'**
  String get recordingOptionsNewShowingsAndRepeats;

  /// Recording options: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Record from'**
  String get recordingOptionsRecordFrom;

  /// Recording options: row label, how long to keep looking (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Keep looking for'**
  String get recordingOptionsKeepLookingFor;

  /// Recording options: under Keep looking for (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'How long to keep watching the guide for this before giving up. Nothing already set to record is affected.'**
  String get recordingOptionsKeepLookingForNote;

  /// Recording options: under Picture quality when a floor is set (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'A showing below this is left alone, even when it is the only one.'**
  String get recordingOptionsQualityFloorNote;

  /// Recording options: row label for the sport, such as Only when it's Football (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Only when it\'s'**
  String get recordingOptionsOnlyWhenIts;

  /// Recording options: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get recordingOptionsChannel;

  /// Recording options: Channel row value (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Any channel it airs on'**
  String get recordingOptionsAnyChannel;

  /// Recording options: Channel row value when the channel's name is not known (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'One channel only'**
  String get recordingOptionsOneChannelOnly;

  /// Recording options: Channel row value, {channel} is the channel's name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{channel} only'**
  String recordingOptionsChannelOnly(String channel);

  /// Recording options: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Keep at most'**
  String get recordingOptionsKeepAtMost;

  /// Recording options: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Start early'**
  String get recordingOptionsStartEarly;

  /// Recording options: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Keep recording after it ends'**
  String get recordingOptionsStopLate;

  /// Recording options: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get recordingOptionsPriority;

  /// Recording options: under Priority (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'When two recordings clash at the same time, the higher one wins.'**
  String get recordingOptionsPriorityNote;

  /// Recording options: the destructive row on a request (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Cancel this request'**
  String get recordingOptionsCancelThisRequest;

  /// Recording options: the destructive row on a recording (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Stop recording this show'**
  String get recordingOptionsStopThisShow;

  /// Recording options: the row that opens the Recording Manager (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Manage all recordings'**
  String get recordingOptionsManageAll;

  /// Recording options: under Manage all recordings (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Everything being recorded, and the schedule'**
  String get recordingOptionsManageAllValue;

  /// Recording options: the question before repeats are recorded (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Record repeats too?'**
  String get recordingOptionsRepeatsTitle;

  /// Recording options: the repeats question, with a keep limit (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This records every showing, including reruns, so a marathon channel can fill the schedule fast. It will keep the {keep} most recent and delete older ones.'**
  String recordingOptionsRepeatsKeeps(int keep);

  /// Recording options: the repeats question, keeping them all (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This records every showing, including reruns, so a marathon channel can fill the disk. Nothing is deleted automatically, because you chose to keep them all.'**
  String get recordingOptionsRepeatsKeepsAll;

  /// Recording options: the repeats question's yes (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Record repeats'**
  String get recordingOptionsRecordRepeats;

  /// Recording options: the question before a recording is stopped (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Stop recording \"{title}\"?'**
  String recordingOptionsStopTitle(String title);

  /// Recording options: under the stop question (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Nothing already recorded is deleted.'**
  String get recordingOptionsStopMessage;

  /// Recording options: the stop question's yes (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get recordingOptionsStopRecording;

  /// Recording options: the screen title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Recording options'**
  String get recordingOptionsTitle;

  /// Record sheet: a showing later today after 5 PM, before its times (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get recordSheetTonight;

  /// Record sheet: a showing on another day, the short day name from its number (1 is Monday), before its times (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{weekday, select, 1{Mon} 2{Tue} 3{Wed} 4{Thu} 5{Fri} 6{Sat} 7{Sun} other{{weekday}}}'**
  String recordSheetWeekdayShort(String weekday);

  /// Record sheet: under Record this showing, {showing} is the day and times such as Tonight 7:30–8:30 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{showing} · this channel'**
  String recordSheetShowingThisChannel(String showing);

  /// Record sheet: under Keep recording (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Nothing changes'**
  String get recordSheetNothingChanges;

  /// Record sheet: under Keep recording if it runs long (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'15 minutes more'**
  String get recordSheetFifteenMinutesMore;

  /// Record sheet and the program action list: the row that stops the every-episode recording (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Stop recording every episode'**
  String get recordSheetStopEveryEpisode;

  /// Record sheet: under Stop recording every episode (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Keeps what has already been recorded'**
  String get recordSheetKeepsRecorded;

  /// Record sheet: under Manage in Recording Manager when two every-episode recordings share a title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'More than one of these has this name'**
  String get recordSheetSameName;

  /// Record sheet: under Record every episode (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Wherever it airs best'**
  String get recordSheetWhereverBest;

  /// Program action list (guide, search and the team card): put the channel in the small picture beside what is playing (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Watch in the small picture'**
  String get programActionWatchInSmallPicture;

  /// Program action list: the channel joins the grid of pictures as one more (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Add to the pictures'**
  String get programActionAddToPictures;

  /// Program action list: row 1 on a programme not on yet, when the channel has no name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Watch this channel now'**
  String get programActionWatchThisChannelNow;

  /// Program action list: row 1 on a programme not on yet, {channel} is the channel's name such as KAAA (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Watch {channel} now'**
  String programActionWatchChannelNow(String channel);

  /// Program action list: under Record this showing when the reach is not known (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'this channel'**
  String get programActionThisChannel;

  /// Program action list: the row that opens the rating sheet (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'More like this / Less like this'**
  String get programActionMoreOrLessLikeThis;

  /// Program action list: the row that tunes to the programme's channel when it has no name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Go to channel'**
  String get programActionGoToTheChannel;

  /// Program action list: the row that tunes to the programme's channel, {channel} is its name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Go to {channel}'**
  String programActionGoToChannel(String channel);

  /// A series page: title of the Finish the series sheet (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Finish {title}'**
  String seriesRequestFinishTitle(String title);

  /// A series or film page: title of the Better quality sheet (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Better quality for {title}'**
  String seriesRequestBetterQualityTitle(String title);

  /// A series page, Better quality sheet: how many episodes the step is for (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'For all {episodes} episodes.'**
  String seriesRequestForAllEpisodes(int episodes);

  /// A series page, Finish the series sheet: choice (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Get the episodes I\'m missing'**
  String get seriesRequestGetMissing;

  /// A series page, Finish the series sheet: why Get the episodes I'm missing cannot be chosen (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Nothing is missing from the seasons this house has.'**
  String get seriesRequestNothingMissing;

  /// A series page, Finish the series sheet: choice (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Get every episode'**
  String get seriesRequestGetEvery;

  /// A series page, Finish the series sheet: why Get every episode cannot be chosen (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This house has every episode.'**
  String get seriesRequestHasEvery;

  /// A series or film page's request sheets: the answer when the request went in and the server said nothing of its own (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Requested.'**
  String get seriesRequestRequested;

  /// A series or film page's request sheets: the answer when there was nothing left to ask for (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Nothing more to ask for.'**
  String get seriesRequestNothingMore;

  /// A series or film page's request sheets: the answer when the request failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'That didn\'t go through. Try again later.'**
  String get seriesRequestDidNotGoThrough;

  /// The request sheet: its title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Request {title}'**
  String requestQualityTitle(String title);

  /// The request sheet: the full-quality switch (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Send the full-quality copy'**
  String get requestQualityFullCopy;

  /// The request sheet: under the full-quality switch when the house cannot do it (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Full quality isn\'t set up at this house yet.'**
  String get requestQualityNotSetUp;

  /// The request sheet: the Fitness switch (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Put it in Fitness'**
  String get requestQualityFitness;

  /// The request sheet: under the Fitness switch while it is on (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'It goes in Fitness, not Movies or Shows.'**
  String get requestQualityFitnessNote;

  /// Book reader > Reading settings: the page colour that keeps the book's own (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get readerThemeOriginal;

  /// Book reader > Reading settings: a page colour (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get readerThemePaper;

  /// Book reader > Reading settings: a page colour (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Quiet'**
  String get readerThemeQuiet;

  /// Book reader > Reading settings: a page colour (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get readerThemeCalm;

  /// Book reader > Reading settings: a page colour (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get readerThemeNight;

  /// Book reader > Reading settings: the device's own font (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get readerFontSystem;

  /// Book reader > Reading settings: a font family (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get readerFontSerif;

  /// Book reader > Reading settings: a font family (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Sans'**
  String get readerFontSans;

  /// Book reader > Reading settings: the fixed-width font family (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get readerFontMono;

  /// Book reader > Reading settings: the switch that lines text up on both edges (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Justify'**
  String get readerJustify;

  /// Book reader > Reading settings: the switch for bold text (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get readerBold;

  /// Book reader: the top bar's table of contents button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Contents'**
  String get readerContents;

  /// Book reader: the top bar's Aa button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Reading settings'**
  String get readerReadingSettings;

  /// Book reader: snack bar after a highlight was saved (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Highlight saved'**
  String get bookReaderHighlightSaved;

  /// Book reader: opened on an Apple TV (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Reading books is not supported on Apple TV.'**
  String get bookReaderNotOnAppleTv;

  /// Book reader, comics: one page at a time (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get bookReaderLayoutSingle;

  /// Book reader, comics: two pages side by side (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Two-page'**
  String get bookReaderLayoutTwoPage;

  /// Book reader, comics: the reading direction (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Right to left (manga)'**
  String get bookReaderRightToLeft;

  /// Book reader, comics: the reading direction (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Left to right'**
  String get bookReaderLeftToRight;

  /// Book reader, comics: the strip of small pages (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Thumbnails'**
  String get bookReaderThumbnails;

  /// Book reader, comics and PDFs: swap light and dark (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Invert colors'**
  String get bookReaderInvertColors;

  /// Book reader: about how long the chapter takes to read (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'~{minutes} min'**
  String bookReaderAboutMinutes(int minutes);

  /// Book reader, PDFs: the search field's hint (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Search in document'**
  String get bookReaderSearchInDocument;

  /// Book reader: the text selection menu's highlight item (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Highlight'**
  String get bookReaderHighlight;

  /// Audiobook player > Timeline: a bookmark's line, numbered in order (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Bookmark {number}: {label}'**
  String audiobookTimelineBookmark(int number, String label);

  /// Audiobook player > Timeline and the notes export: a note's line (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Note: {body}'**
  String audiobookTimelineNote(String body);

  /// Games, Controller test and Controller mapping: a controller that plays as no player (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Unassigned'**
  String get controllerUnassigned;

  /// Games > Controller test: a stick or trigger that reports how far it moves (shown in capitals) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Analog'**
  String get controllerTestAnalog;

  /// Games > Controller test: a stick or trigger that reports only on and off (shown in capitals) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get controllerTestDigital;

  /// Games > Controller test: the panel's title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Controller test'**
  String get controllerTestTitle;

  /// Games > Controller test (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Left stick'**
  String get controllerTestLeftStick;

  /// Games > Controller test (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Right stick'**
  String get controllerTestRightStick;

  /// Games > Controller test: heading over the button last pressed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Last button'**
  String get controllerTestLastButton;

  /// Games > Controller test: while B is held to leave (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Keep holding B to go back...'**
  String get controllerTestKeepHolding;

  /// Games > Controller test: the footer (was "[ unsupported: paddle / lightgun ]"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Hold B to go back      [ no paddles or light guns ]'**
  String get controllerTestHoldToGoBack;

  /// Games > Controller test: the directional pad's row (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'D-pad'**
  String get controllerTestDpad;

  /// Games > Controller test: after D-pad, where the pad reports its directions as buttons (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'reported as buttons'**
  String get controllerTestReportedAsButtons;

  /// Games > Controller test: under Last button before any press (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'No button pressed yet.'**
  String get controllerTestNoButtonYet;

  /// Games > Controller test: the game's name for the button last pressed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Button {button}'**
  String controllerTestButton(String button);

  /// Games > Controller test: the game's name for the button last pressed, and what the game calls it (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Button {button} ({label})'**
  String controllerTestButtonNamed(String button, String label);

  /// Games > Controller test: where the stick snaps to, {position} is x/y such as 0.71/0.71 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'snap {position}'**
  String controllerTestSnap(String position);

  /// Game player: the game stopped with an error, {error} is the player's own message (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Playback error: {error}'**
  String gamePlayerPlaybackError(String error);

  /// Game player: notice when no game controller is connected (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'No game controller connected, so the remote is the controller.'**
  String get gamePlayerRemoteIsController;

  /// Game player and a game's page: the server has no games (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This server does not support games.'**
  String get gamesNotOnThisServer;

  /// Game player: no player for this game system yet (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This system is not supported yet.'**
  String get gamePlayerSystemNotYet;

  /// Game player: this device cannot play this game system (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This system is not supported on this device.'**
  String get gamePlayerSystemNotOnDevice;

  /// Game player: the emulator core has not been downloaded (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The core for this system is not installed. Add it in Settings > Playback > Emulator Cores.'**
  String get gamePlayerCoreNotInstalled;

  /// Game player and a game's page: the game is gone (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Game not found.'**
  String get gameNotFound;

  /// Game player: while the game downloads (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get gamePlayerDownloading;

  /// Game player: the game's file name cannot be used (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This game has an invalid file name and cannot be downloaded. ({detail})'**
  String gamePlayerBadFileName(String detail);

  /// Game player: a system file's name cannot be used (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'A required BIOS file has an invalid name and cannot be downloaded. ({detail})'**
  String gamePlayerBadBiosName(String detail);

  /// Game player: while the game starts (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Starting...'**
  String get gamePlayerStarting;

  /// Game player: the game comes in a kind of archive that cannot be opened (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This archive format is not supported.'**
  String get gamePlayerArchiveNotSupported;

  /// Game player: while the core's system files install (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Installing system files...'**
  String get gamePlayerInstallingSystemFiles;

  /// Game player: the core's system files failed to install (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The system files for this core could not be installed. Check your connection and try again.'**
  String get gamePlayerSystemFilesFailed;

  /// Game player: the app has no core for this system (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The core for this system is not included in this build.'**
  String get gamePlayerCoreNotIncluded;

  /// Game player: the core failed to load the game (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The native emulator core for this game is not starting.'**
  String get gamePlayerCoreNotStarting;

  /// Game player: the game did not start for another reason (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not start this game. ({detail})'**
  String gamePlayerCouldNotStart(String detail);

  /// Game player: a file inside the downloaded game cannot be used (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The downloaded archive contains an unusable file name.'**
  String get gamePlayerArchiveBadName;

  /// Game player > Exit question: the safe answer, first (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Keep playing'**
  String get gamePlayerKeepPlaying;

  /// Game player > Exit question (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Save & exit'**
  String get gamePlayerSaveAndExit;

  /// Game player > Exit question: leave without saving (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Exit game'**
  String get gamePlayerExitGame;

  /// Game player > Controller mapping: the safe answer when Player 1 has no controller (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get gamePlayerKeepEditing;

  /// Game player menu: presses the controller's Start button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Press Start'**
  String get gamePlayerPressStart;

  /// Game player menu: presses the controller's Select button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Press Select'**
  String get gamePlayerPressSelect;

  /// Game player menu: fast-forward is on (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Fast-forward: On'**
  String get gamePlayerFastForwardOn;

  /// Game player menu: fast-forward is off (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Fast-forward: Off'**
  String get gamePlayerFastForwardOff;

  /// Game player menu: opens the controller mapping, and that panel's title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Controller mapping'**
  String get gamePlayerControllerMapping;

  /// Game player menu (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Reset emulator settings'**
  String get gamePlayerResetEmulatorSettings;

  /// Game player: an emulator setting was changed but the saved ones could not be read (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Saved settings could not be read; not overwriting them.'**
  String get gamePlayerSettingsUnreadable;

  /// Game player: an emulator setting works this session only (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Setting applied for now, but not saved.'**
  String get gamePlayerSettingNotSaved;

  /// Game player menu: Save state failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not save state.'**
  String get gamePlayerCouldNotSaveState;

  /// Game player: Save & exit could not save, so the game goes on (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not save state. Still playing.'**
  String get gamePlayerSaveFailedStillPlaying;

  /// Game player menu: Load state failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not load state.'**
  String get gamePlayerCouldNotLoadState;

  /// Game player menu: this core cannot restart (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Restart is not available for this core.'**
  String get gamePlayerRestartUnavailable;

  /// Game player menu: Restart failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not restart.'**
  String get gamePlayerCouldNotRestart;

  /// Game player menu: Reset emulator settings failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not reset emulator settings.'**
  String get gamePlayerCouldNotResetSettings;

  /// Game player menu: Emulator settings could not be read (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not load emulator settings.'**
  String get gamePlayerCouldNotLoadSettings;

  /// Game player: a game controller with no name of its own (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Gamepad {id}'**
  String gamePlayerGamepad(String id);

  /// Game player > Controller mapping: the saved assignments could not be read (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Saved player assignments could not be read; not overwriting them.'**
  String get gamePlayerAssignmentsUnreadable;

  /// Game player > Controller mapping: works this session only (was "not saved to the server"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Player assignment applied for now, but not saved.'**
  String get gamePlayerAssignmentNotSaved;

  /// Game player > Controller mapping: leaving when Player 1's controller could not be checked (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Could not verify whether Player 1 currently has a connected controller.'**
  String get gamePlayerCouldNotVerifyPlayerOne;

  /// Game player > Controller mapping: leaving with no controller for Player 1 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The remote will play as Player 1, which is very limited.'**
  String get gamePlayerRemoteAsPlayerOne;

  /// Game player > Controller mapping: leaving with no controller for Player 1 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The keyboard will play as Player 1, which is very limited.'**
  String get gamePlayerKeyboardAsPlayerOne;

  /// Game player > Controller mapping: leaving with nothing for Player 1 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Player 1 will have no input at all.'**
  String get gamePlayerNoInputForPlayerOne;

  /// Game player > Controller mapping: why Player 1 has no controller (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Player 1\'s assigned controller is not connected, but another gamepad is.'**
  String get gamePlayerAssignedControllerMissing;

  /// Game player > Controller mapping: why Player 1 has no controller (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'You have a gamepad connected, but none is assigned to Player 1.'**
  String get gamePlayerGamepadNotAssigned;

  /// Game player > Controller mapping: leave anyway, with the remote as Player 1 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Use the remote for Player 1'**
  String get gamePlayerUseRemote;

  /// Game player > Controller mapping: leave anyway, with the keyboard as Player 1 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Use the keyboard for Player 1'**
  String get gamePlayerUseKeyboard;

  /// Game player > Controller mapping: leave anyway, with no one as Player 1 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Leave with Player 1 vacant'**
  String get gamePlayerLeaveVacant;

  /// Game player > Controller mapping: leave anyway (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Leave anyway'**
  String get gamePlayerLeaveAnyway;

  /// Game player > Controller mapping: the saved buttons could not be read (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Saved mapping could not be read; not overwriting it.'**
  String get gamePlayerMappingUnreadable;

  /// Game player > Controller mapping: works this session only (was "but not to the server"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Button saved for now, but not for next time.'**
  String get gamePlayerButtonNotSaved;

  /// Game player > Controller mapping (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Controller type not supported by this core.'**
  String get gamePlayerControllerTypeUnsupported;

  /// Game player > Controller mapping: works this session only (was "not saved to the server"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Controller type applied for now, but not saved.'**
  String get gamePlayerControllerTypeNotSaved;

  /// Game player > Controller mapping: Copy mapping worked this session only (was "not saved to the server"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Copied for now, but not saved.'**
  String get gamePlayerCopiedNotSaved;

  /// Game player > Controller mapping: some copies work this session only (was "to the server"; rule 13) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Copied, but {failed} of {total} pads were not saved.'**
  String gamePlayerCopiedSomeNotSaved(int failed, int total);

  /// Game player: under a core that would not start (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The emulator settings may be reached below. You can reset to defaults and/or change them to try and fix it (e.g. RDP Plugin setting).'**
  String get gamePlayerSettingsAdvice;

  /// Game player: under a core that would not start; EmulatorJS (WebView) is the other player's name on the game's page (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'If that does not help, open the game\'s details screen and switch it to \"EmulatorJS (WebView)\".'**
  String get gamePlayerSwitchIfNoHelp;

  /// Game player: under a core that would not start (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This core\'s settings cannot be changed on this device. Open the game\'s details screen and switch it to \"EmulatorJS (WebView)\".'**
  String get gamePlayerSettingsLockedSwitch;

  /// Game player: under a core that would not start (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This core\'s settings cannot be changed on this device, and this game has no other player here.'**
  String get gamePlayerSettingsLockedNoOther;

  /// Game player: under a game that would not start (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Open the game\'s details screen and switch it to \"EmulatorJS (WebView)\" if this keeps failing.'**
  String get gamePlayerSwitchIfFailing;

  /// Game player: no controller while the game is running (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Connect a Bluetooth game controller to play.'**
  String get gamePlayerConnectController;

  /// Game player > Controller mapping: the title of the question when leaving with no controller for Player 1 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Player 1 unavailable'**
  String get gamePlayerPlayerOneUnavailable;

  /// Game player > Exit question (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Exit this game? Progress since the last save will be lost.'**
  String get gamePlayerExitQuestion;

  /// A Try again button in sentence case: Settings > Phones and tablets, and the game player under a game that would not start (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgainButton;

  /// Games > Controller mapping: a controller's player (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Player {number}'**
  String controllerMappingPlayer(int number);

  /// Games > Controller mapping: a controller kept as this player (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Player {number} · pinned'**
  String controllerMappingPlayerPinned(int number);

  /// Games > Controller mapping: the same, in brackets after the controller's name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Player {number}, pinned'**
  String controllerMappingPlayerPinnedInTitle(int number);

  /// Games > Controller mapping: a remote or keyboard that moves through menus but plays as no player (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Menu & navigation'**
  String get controllerMappingMenuAndNavigation;

  /// Games > Controller mapping: a controller that sent no name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Android gamepad'**
  String get controllerMappingAndroidGamepad;

  /// Games > Controller mapping: the core chooses its own controller type (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Auto (Core default)'**
  String get controllerMappingAutoType;

  /// Games > Controller mapping: under Auto (Core default) (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Let the core choose its default layout'**
  String get controllerMappingAutoTypeSubtitle;

  /// Games > Controller mapping > Stick snap: off (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Off (analog)'**
  String get controllerMappingSnapOff;

  /// Games > Controller mapping > Stick snap: eight directions (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'8-way'**
  String get controllerMappingSnapEightWay;

  /// Games > Controller mapping > Stick snap: four directions (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'4-way'**
  String get controllerMappingSnapFourWay;

  /// Games > Controller mapping: under Stick snap (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{snap} - this game only'**
  String controllerMappingSnapThisGame(String snap);

  /// Games > Controller mapping: under Stick snap (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{snap} - this game and controller'**
  String controllerMappingSnapThisGameAndController(String snap);

  /// Games > Controller mapping: the buttons as the core sets them (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Default layout'**
  String get controllerMappingDefaultLayout;

  /// Games > Controller mapping: under Reset this game to defaults (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Customised for this game'**
  String get controllerMappingCustomisedThisGame;

  /// Games > Controller mapping: under Reset this game to defaults (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Customised for every game'**
  String get controllerMappingCustomisedEveryGame;

  /// Games > Controller mapping: a controller button, {legend} is what is printed on it such as A, L1 or Start (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Button {legend}'**
  String controllerMappingButtonLegend(String legend);

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'D-pad up'**
  String get controllerMappingDpadUp;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'D-pad down'**
  String get controllerMappingDpadDown;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'D-pad left'**
  String get controllerMappingDpadLeft;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'D-pad right'**
  String get controllerMappingDpadRight;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'D-pad centre'**
  String get controllerMappingDpadCentre;

  /// Games > Controller mapping: the Enter key (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Enter'**
  String get controllerMappingEnter;

  /// Games > Controller mapping: the Escape key (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Escape'**
  String get controllerMappingEscape;

  /// Games > Controller mapping: a remote's captions button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Captions'**
  String get controllerMappingCaptions;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Left trigger (L2)'**
  String get controllerMappingLeftTriggerL2;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Right trigger (R2)'**
  String get controllerMappingRightTriggerR2;

  /// Games > Controller mapping: a button with no name, by its number (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Key code {code}'**
  String controllerMappingKeyCode(int code);

  /// Games > Controller mapping: a button, with its PlayStation name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'A / Cross'**
  String get controllerMappingACross;

  /// Games > Controller mapping: a button, with its PlayStation name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'B / Circle'**
  String get controllerMappingBCircle;

  /// Games > Controller mapping: a button, with its PlayStation name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'X / Square'**
  String get controllerMappingXSquare;

  /// Games > Controller mapping: a button, with its PlayStation name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Y / Triangle'**
  String get controllerMappingYTriangle;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Left bumper'**
  String get controllerMappingLeftBumper;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Right bumper'**
  String get controllerMappingRightBumper;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Left trigger'**
  String get controllerMappingLeftTrigger;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Right trigger'**
  String get controllerMappingRightTrigger;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Back / Select'**
  String get controllerMappingBackSelect;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Start / Menu'**
  String get controllerMappingStartMenu;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Left stick click'**
  String get controllerMappingLeftStickClick;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Right stick click'**
  String get controllerMappingRightStickClick;

  /// Games > Controller mapping: a button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Touchpad'**
  String get controllerMappingTouchpad;

  /// Games > Controller mapping: inside controllerMappingWillSwap when the other controller is not connected (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'a disconnected controller'**
  String get controllerMappingDisconnectedController;

  /// Games > Controller mapping: no controller connected (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Connect a physical controller to change its mapping.'**
  String get controllerMappingConnectController;

  /// Games > Controller mapping: inside controllerMappingCopyQuestion when the controller has no player (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'selected controller'**
  String get controllerMappingSelectedController;

  /// Games > Controller mapping: the copy question, {source} is the player such as Player 1 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Copy {source} mapping and core controller type to 1 other controller profile?\n\nThis copies Android button keycodes and this core\'s selected layout. Use only with compatible controller layouts; analog axes are not copied.} other{Copy {source} mapping and core controller type to {count} other controller profiles?\n\nThis copies Android button keycodes and this core\'s selected layout. Use only with compatible controller layouts; analog axes are not copied.}}'**
  String controllerMappingCopyQuestion(String source, int count);

  /// Games > Controller mapping: the copy question's yes (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Copy mappings'**
  String get controllerMappingCopyMappings;

  /// Games > Controller mapping: inside controllerMappingResetQuestion when the controller has no name (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'this controller'**
  String get controllerMappingThisController;

  /// Games > Controller mapping: the reset question (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Reset {device} to the default button layout for this game?\n\nOnly this game and this controller change. Your other games keep their buttons, and this core\'s controller type and stick snap are not touched.'**
  String controllerMappingResetQuestion(String device);

  /// Games > Controller mapping: the reset question's yes (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Reset buttons'**
  String get controllerMappingResetButtons;

  /// Games > Controller mapping: while waiting for a press (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Press the physical button to bind to {button}.'**
  String controllerMappingPressToBind(String button);

  /// Games > Controller mapping: while waiting for a press, with what the game calls the button (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Press the physical button to bind to {description} ({button}).'**
  String controllerMappingPressToBindNamed(String description, String button);

  /// Games > Controller mapping > Player assignment: a player another controller has (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Currently {name}; they will swap'**
  String controllerMappingWillSwap(String name);

  /// Games > Controller mapping: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Player assignment'**
  String get controllerMappingPlayerAssignment;

  /// Games > Controller mapping: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Core controller type'**
  String get controllerMappingCoreControllerType;

  /// Games > Controller mapping: row label when no other controller can take it (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Copy mapping to all controllers (none)'**
  String get controllerMappingCopyToAllNone;

  /// Games > Controller mapping: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Copy mapping to all controllers'**
  String get controllerMappingCopyToAll;

  /// Games > Controller mapping: under Copy mapping when it cannot be copied (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Select a controller that holds a player slot'**
  String get controllerMappingCopyNeedsPlayer;

  /// Games > Controller mapping: under Copy mapping (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 other profile} other{{count} other profiles}}'**
  String controllerMappingOtherProfiles(int count);

  /// Games > Controller mapping: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Test controller'**
  String get controllerMappingTestController;

  /// Games > Controller mapping: under Test controller (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Live axis and button readout'**
  String get controllerMappingTestControllerSubtitle;

  /// Games > Controller mapping: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Stick snap'**
  String get controllerMappingStickSnap;

  /// Games > Controller mapping: row label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Reset this game to defaults'**
  String get controllerMappingResetGame;

  /// A game's page: loading failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This game couldn\'t be loaded. Try again in a moment.'**
  String get gameDetailLoadFailed;

  /// A game's page: snack bar when Choose player failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'The player couldn\'t be changed. Try again in a moment.'**
  String get gameDetailPlayerNotChanged;

  /// A game's page: the row of other games for the same system (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'More in {system}'**
  String gameDetailMoreIn(String system);

  /// A game's page: how many can play, in the line under the system (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 player} other{{count} players}}'**
  String gameDetailPlayers(int count);

  /// A game's page: pill when a saved game exists (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Save found'**
  String get gameDetailSaveFound;

  /// A game's page: pill when the game needs a system file (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'BIOS required'**
  String get gameDetailBiosRequired;

  /// A game's page: pill naming the player, {core} is the core's name such as FBNeo (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Native core · {core}'**
  String gameDetailNativeCorePill(String core);

  /// A game's page: details label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get gameDetailGenre;

  /// A game's page: details label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get gameDetailDeveloper;

  /// A game's page: details label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Publisher'**
  String get gameDetailPublisher;

  /// A game's page: details label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Franchise'**
  String get gameDetailFranchise;

  /// A game's page: details label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get gameDetailYear;

  /// A game's page: details label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get gameDetailRegion;

  /// A game's page: details label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get gameDetailRating;

  /// A game's page: details label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get gameDetailFile;

  /// A game's page: details label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get gameDetailSize;

  /// A game's page: details label for the emulator core (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get gameDetailCore;

  /// A game's page: the Save state detail when a save exists (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Found'**
  String get gameDetailSaveFoundShort;

  /// A game's page: under Core when another core is recommended (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Recommended: {core}'**
  String gameDetailRecommendedCore(String core);

  /// A game's page: what VoiceOver says for the Core row (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Core, {core}'**
  String gameDetailCoreSpoken(String core);

  /// A game's page > Choose player: the built-in player (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Native core'**
  String get gameDetailNativeCore;

  /// A game's page > Choose player: a core the server has not checked this game with (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This archive is not validated for {core} and may not launch correctly.'**
  String gameDetailNotValidated(String core);

  /// A game's page: the player picker's title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Choose player'**
  String get gameDetailChoosePlayer;

  /// A game's page > Choose player: the recommended core (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{core} (Recommended)'**
  String gameDetailRecommendedTag(String core);

  /// Settings > Video playback: section header over the Android player settings (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Decoding & Rendering'**
  String get videoPlaybackDecodingRendering;

  /// Record sheet and program action list: row 1 on a programme nobody is recording (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Record this showing'**
  String get recordActionRecordThisShowing;

  /// Record sheet and program action list: row 1 on a sporting event (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Record this game'**
  String get recordActionRecordThisGame;

  /// Record sheet: extends the showing recording now (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Keep recording if it runs long'**
  String get recordActionKeepRecordingIfLong;

  /// Record sheet and program action list: the standing recording for a title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Watch for \"{title}\" every time'**
  String recordActionWatchForEveryTime(String title);

  /// Record sheet and program action list: one row per team on a game (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Watch for every {team} game'**
  String recordActionWatchForTeam(String team);

  /// Record sheet and program action list: one row per team on a game, {sport} as the drawer says it such as football (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Watch for every {team} {sport} game'**
  String recordActionWatchForTeamSport(String team, String sport);

  /// Record sheet and program action list: the last row, the door to Recording options (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get recordActionMoreOptions;

  /// Record sheet and program action list: beside More options (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Change how this is recorded'**
  String get recordActionMoreOptionsSubLabel;

  /// Record sheet and program action list: instead of a stop row when two recordings share a title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Manage in Recording Manager'**
  String get recordActionManageInRecordingManager;

  /// Live TV: Record pressed on CALM! TV (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'CALM! TV isn\'t recorded.'**
  String get recordActionCalmNotRecorded;

  /// Live TV: Record pressed by a profile that may not record (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'This profile can\'t set recordings.'**
  String get recordActionProfileCannotRecord;

  /// Home: the Radarr calendar row's title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Movies Coming Soon'**
  String get homeRowMoviesComingSoon;

  /// Home: the Sonarr calendar row's title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Shows Coming Soon'**
  String get homeRowShowsComingSoon;

  /// Home: the merged calendar row's title (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Upcoming Releases'**
  String get homeRowUpcomingReleases;

  /// Home: the Since you watched row's title while it loads (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Since you watched'**
  String get homeRowSinceYouWatched;

  /// Home: a favorites row's title, {kind} such as Movies (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Favorite {kind}'**
  String homeRowFavoriteKind(String kind);

  /// Home: a calendar card's line for a show's next episode (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Next Episode: {date} (S{season}:E{episode})'**
  String homeRowNextEpisodeDateAndNumber(
    String date,
    String season,
    String episode,
  );

  /// Home: a calendar card's line for a show's next episode (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Next Episode: {date}'**
  String homeRowNextEpisodeDate(String date);

  /// Home: a calendar card's line for a show's next episode (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Next Episode: (S{season}:E{episode})'**
  String homeRowNextEpisodeNumber(String season, String episode);

  /// Home: a calendar date's short month from its number (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{month, select, 1{Jan.} 2{Feb.} 3{Mar.} 4{Apr.} 5{May} 6{Jun.} 7{Jul.} 8{Aug.} 9{Sep.} 10{Oct.} 11{Nov.} 12{Dec.} other{{month}}}'**
  String homeRowMonthShort(String month);

  /// Home: a calendar date such as Jan. 3rd; {suffix} is st, nd, rd or th for the day (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{month} {day}{suffix, select, st{st} nd{nd} rd{rd} other{th}}'**
  String homeRowDateOrdinal(String month, int day, String suffix);

  /// Search: heading over the recent searches (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get searchRecentSearches;

  /// Search: the tab of titles that can be requested but are not on TV (2026-11-25, the Wasteland search)
  ///
  /// In en, this message translates to:
  /// **'To request: {count}'**
  String searchToRequestCount(int count);

  /// Search: the tab when it holds both programmes on TV and titles to request (2026-11-25)
  ///
  /// In en, this message translates to:
  /// **'On TV or to request: {count}'**
  String searchOnTvOrRequestCount(int count);

  /// Search: the household's request and guide search did not answer (a connection change); shown instead of 'Nothing matched' (2026-11-25)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check what can be requested just now.'**
  String get searchRequestsUnavailable;

  /// Search in one library found nothing: the button that searches the whole app for the same words (2026-11-25)
  ///
  /// In en, this message translates to:
  /// **'Search everywhere for “{query}”'**
  String searchEverywhereFor(String query);

  /// Search: how many results are on TV (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'On TV: {count}'**
  String searchOnTvCount(int count);

  /// Search, a team's tile: stopping it here is not possible (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'You can take that off in the Recording Manager.'**
  String get searchTeamTakeOffInManager;

  /// Search, a team's tile: the change failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t do that right now. Try again in a moment.'**
  String get searchTeamCouldNotDo;

  /// Search, a team's tile: after stopping (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Stopped watching for {team} games.'**
  String searchTeamStopped(String team);

  /// Search, a team's tile: setting it up failed (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t set that up right now. Try again in a moment.'**
  String get searchTeamCouldNotSetUp;

  /// Search, a team's tile: after setting it up (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Watching for every {team} game.'**
  String searchTeamWatching(String team);

  /// Guide: a rating or request could not be saved (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save that right now.'**
  String get guideCouldNotSave;

  /// Guide: a date's short month from its number (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{month, select, 1{Jan} 2{Feb} 3{Mar} 4{Apr} 5{May} 6{Jun} 7{Jul} 8{Aug} 9{Sep} 10{Oct} 11{Nov} 12{Dec} other{{month}}}'**
  String guideMonthShort(String month);

  /// Guide: a date such as Tue, Nov 19 (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{weekday}, {month} {day}'**
  String guideDateShort(String weekday, String month, int day);

  /// Guide: the preview corner before a channel is highlighted (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Highlight a channel to preview it'**
  String get guideHighlightToPreview;

  /// Guide: the now-watching line when nothing is tuned (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Nothing playing'**
  String get guideNothingPlaying;

  /// Guide: the now-watching line (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Now watching {channel}'**
  String guideNowWatching(String channel);

  /// Guide: the now-watching line with the programme and its end (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Now watching {channel} · {program} · ends {time}'**
  String guideNowWatchingProgram(String channel, String program, String time);

  /// Guide: a filter with no channels yet, while the guide is still loading (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Still looking through the channels for {filter}.'**
  String guideFilterStillLooking(String filter);

  /// Guide: a filter with no channels (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Nothing in these hours fits {filter}.'**
  String guideFilterNothingFits(String filter);

  /// Guide: the button that clears the filter (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Show all channels'**
  String get guideShowAllChannels;

  /// Guide: the filter chip, {filter} such as Sports (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'{filter}  ·  {count, plural, =1{1 channel} other{{count} channels}}'**
  String guideFilterChannelCount(String filter, int count);

  /// Live TV player > stream info: label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get streamInfoChannel;

  /// Live TV player > stream info: label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Program'**
  String get streamInfoProgram;

  /// Live TV player > stream info: whether the picture changes size by itself (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Quality changes'**
  String get streamInfoQualityChanges;

  /// Live TV player > stream info: value of Quality changes (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Smooth quality changes'**
  String get streamInfoSmoothQualityChanges;

  /// Live TV player > stream info: value of Quality changes (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Usual'**
  String get streamInfoUsual;

  /// Live TV player > stream info: label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get streamInfoPlaying;

  /// Live TV player > stream info: label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Buffering'**
  String get streamInfoBuffering;

  /// Live TV player > stream info: label (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get streamInfoDuration;

  /// Live TV player: the Record chip's tooltip, {status} such as Will record (round 13 literal sweep, 2026-11-19)
  ///
  /// In en, this message translates to:
  /// **'Record: {status}'**
  String liveRecordChipTooltip(String status);

  /// Settings > Playback: the Live TV row's subtitle on the Apple TV (settings audit 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Guide video, channels, controls, status bar'**
  String get liveTvCategorySubtitleTv;

  /// Settings > Playback: the Live TV row's subtitle on iPhone and iPad (settings audit 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Guide video, channels, Record button'**
  String get liveTvCategorySubtitleTouch;

  /// Playback controls (Apple TV): heading over the switches for which drawer controls show (the owner 2026-11-22, one screen)
  ///
  /// In en, this message translates to:
  /// **'Which controls show'**
  String get playbackControlsShowHeading;

  /// Playback controls (Apple TV): the six-a-row cap and More (the owner 2026-11-22)
  ///
  /// In en, this message translates to:
  /// **'On the TV each row shows six. The rest are under More, at the end of the top row.'**
  String get playbackControlsSixNote;

  /// CALM! on live TV: the second switch's title (settings audit 2026-11-21: always 3 minutes)
  ///
  /// In en, this message translates to:
  /// **'Stay 3 minutes behind live'**
  String get calmLiveStartBehindTitle;

  /// CALM! on live TV: the second switch's description (settings audit 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'After the first break, stay 3 minutes behind live so CALM! covers every break from its start. If you go back to live, the next break is like the first one, and CALM! moves you 3 minutes behind again. Off: you go back to live after each break, and each break starts with a minute or two of commercials.'**
  String get calmLiveStartBehindDescription;

  /// Settings > Integrations: the External Lists row's subtitle (settings audit 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Choose lists from outside your library to show on Home.'**
  String get extListsTileSubtitle;

  /// Playback control: skip back by the Skip Back Length (the owner 2026-11-21); 'Back 10 s' by default
  ///
  /// In en, this message translates to:
  /// **'Back {seconds} s'**
  String liveControlBackSeconds(int seconds);

  /// Playback control: skip forward by the Skip Forward Length (the owner 2026-11-21); 'Forward 10 s' by default
  ///
  /// In en, this message translates to:
  /// **'Forward {seconds} s'**
  String liveControlForwardSeconds(int seconds);

  /// Settings > Video: Skip Back Length on the Apple TV (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'How far one skip back goes in films, shows, live TV, recordings and audiobooks: the Back button under the progress bar, a tap of Left over the picture and your remote\'s skip back.'**
  String get settingsSkipBackLengthDescriptionTv;

  /// Settings > Video: Skip Forward Length on the Apple TV (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'How far one skip forward goes in films, shows, live TV, recordings and audiobooks: the Forward button under the progress bar, a tap of Right over the picture and your remote\'s skip forward.'**
  String get settingsSkipForwardLengthDescriptionTv;

  /// Settings > Ratings: Episode Ratings subtitle (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Show ratings on individual episodes. This needs Additional Ratings to be on.'**
  String get episodeRatingsNeedsAdditional;

  /// Settings > Personalization: the clock switch's subtitle on the TV (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Show the time in the menu.'**
  String get clockDisplaySubtitle;

  /// Settings > Home > image type: the TV switch (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Same picture shape for every row'**
  String get homeRowsSameShape;

  /// Settings > Home > image type: the TV switch's subtitle (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'On: every row uses the shape below. Off: each row uses the shape you choose for it.'**
  String get homeRowsSameShapeSubtitle;

  /// Settings > Home > image type: the shared shape picker (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Picture shape for every row'**
  String get homeRowsSharedShape;

  /// Settings > Account: when Who's watching asks for a PIN (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Ask for a Profile\'s PIN'**
  String get whosWatchingPinTitle;

  /// Settings > Account: the PIN choice's description (the owner 2026-11-21; the floor that holds under either choice, security review 2026-11-24 H1; the administrator follows the choice from a grown-up, the owner 2026-11-24)
  ///
  /// In en, this message translates to:
  /// **'When choosing who is watching asks for the PIN of the profile you open. Opening a grown-up\'s profile, the administrator\'s included, from a kids\' or guest profile always asks. A profile without a PIN never asks.'**
  String get whosWatchingPinDescription;

  /// Who's watching PIN choice: every switch asks (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get whosWatchingPinAlways;

  /// Who's watching PIN choice: the default (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Only when leaving a kids\' profile'**
  String get whosWatchingPinLeavingKids;

  /// Settings > Integrations: the page for requesting films and shows (was named Discover, which clashed with search's Discover; the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requestsScreenTitle;

  /// Settings > Plugin: settings sync is always on (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Settings kept in step'**
  String get settingsSyncAlwaysTitle;

  /// Settings > Plugin: settings sync is always on (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Your settings follow you to your other devices on this home\'s library. A change made while a device was away is sent when it is back.'**
  String get settingsSyncAlwaysSubtitle;

  /// Settings > Requests: the switch (was Enable Discover; the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Request Films and Shows'**
  String get requestsEnableTitle;

  /// Settings > Requests: the switch's subtitle (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Ask for films and shows this home does not have yet, from a Requests button in the menu.'**
  String get requestsEnableSubtitle;

  /// Settings > Requests: when the home has requests off (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Requesting films and shows is not switched on for this home.'**
  String get requestsUnavailable;

  /// Settings > Player Buttons on the Apple TV: what reaches which player (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'In every player, the buttons switched on here show under the progress bar, in the order set here once you change it. Chapters and Cast & Crew show when what is playing has them, Speed and Favorite for films, shows and recordings, Watch Together while you are in a group. Cast & Crew, Zoom, Info, Favorite and Watch Together start off.'**
  String get osdButtonsTvNote;

  /// Settings > Playback controls: where a Player Button appears (the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Films, shows, recordings and live TV, when it is switched on in Player Buttons'**
  String get playbackControlsWherePlayerButtons;

  /// Playback control: the speed list (Player Buttons in the TV drawer, the owner 2026-11-21); short, as the drawer's labels are
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get liveControlSpeed;

  /// Playback control: fit, fill or stretch the picture (Player Buttons in the TV drawer, the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get liveControlZoom;

  /// Playback control: the detail panel (Player Buttons in the TV drawer, the owner 2026-11-21)
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get liveControlInfo;

  /// Settings > Live TV > Sky Watch, channel N.3 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Sky Watch'**
  String get planeWatchTitle;

  /// Settings > Live TV > Sky Watch, channel N.3 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'What channel N.3 shows first, its zoom, and the names on its map'**
  String get planeWatchRowSubtitle;

  /// Settings > Live TV > Sky Watch, channel N.3 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'For everyone in the house. A change shows on the channel within a few seconds.'**
  String get planeWatchIntro;

  /// Settings > Live TV > Sky Watch, channel N.3 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Emergencies first'**
  String get planeWatchEmergencies;

  /// Settings > Live TV > Sky Watch, channel N.3 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'An aircraft that says it is in trouble comes before every other'**
  String get planeWatchEmergenciesSubtitle;

  /// Settings > Live TV > Sky Watch, channel N.3 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Zoom in on what\'s near'**
  String get planeWatchFollow;

  /// Settings > Live TV > Sky Watch, channel N.3 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Off shows the whole map all the time'**
  String get planeWatchFollowSubtitle;

  /// Settings > Live TV > Sky Watch, channel N.3 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Fewer names on the map'**
  String get planeWatchFewNames;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Space Watch'**
  String get spaceWatchTitle;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Tips for seeing and photographing the northern lights, and its quiet line'**
  String get spaceWatchRowSubtitle;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get spaceWatchThisDevice;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Northern lights line'**
  String get spaceWatchLineTitle;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'One quiet line here, once a night at most, when the lights are overhead and the sky is clear. Never during a weather alert.'**
  String get spaceWatchLineSubtitle;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'For everyone in the house'**
  String get spaceWatchForTheHouse;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Uncrewed satellites'**
  String get spaceWatchSatellites;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Lines between the stars'**
  String get spaceWatchFigures;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Northern lights line, every device'**
  String get spaceWatchHouseLine;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Off here turns it off on every device'**
  String get spaceWatchHouseLineSubtitle;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'That could not be saved. Try again in a moment.'**
  String get spaceWatchNotSaved;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Seeing the northern lights'**
  String get spaceWatchSeeHeader;

  /// Settings > Live TV > Space Watch, channel N.4 (the owner 2026-12-09)
  ///
  /// In en, this message translates to:
  /// **'Photos with your iPhone'**
  String get spaceWatchPhotoHeader;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Channel Watch'**
  String get shipWatchTitle;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Home, the points boats are timed to, and the ferry landings on channel N.1'**
  String get shipWatchRowSubtitle;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Where Channel Watch draws home and the places it times boats to. A change shows on the channel within a few seconds, for everyone in the house.'**
  String get shipWatchIntro;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Loading the places'**
  String get shipWatchLoading;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Channel Watch\'s places could not be read. Try again in a moment.'**
  String get shipWatchCouldNotLoad;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get shipWatchTryAgain;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get shipWatchHomeHeader;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Distances on the channel are measured from here, and the closest boats are listed first.'**
  String get shipWatchHomeNote;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Set home'**
  String get shipWatchSetHome;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Points boats are timed to'**
  String get shipWatchTargetsHeader;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'A boat heading for one shows \"Reaches the point in so many minutes\". Up to {max}.'**
  String shipWatchTargetsNote(int max);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Add a point'**
  String get shipWatchAddPoint;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'{max} points is the most. Remove one to add another.'**
  String shipWatchPointsFull(int max);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'{ferry} landings'**
  String shipWatchLandingsHeader(String ferry);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Car ferry landings'**
  String get shipWatchLandingsHeaderPlain;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Where the car ferry loads. They come from the map; move one only if the ramp is somewhere else.'**
  String get shipWatchLandingsNote;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'{point} · reached within {distance}'**
  String shipWatchReachedWithin(String point, String distance);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Moved or renamed here'**
  String get shipWatchMovedHere;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'How to find coordinates'**
  String get shipWatchHelpRow;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'In Apple Maps or Google Maps, or where you are standing'**
  String get shipWatchHelpRowSubtitle;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Easier on a phone: open Moon TV on your iPhone, go to Settings, Live TV, Channel Watch, and paste the place from Maps.'**
  String get shipWatchTvPhoneTip;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'New point'**
  String get shipWatchNewPoint;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get shipWatchName;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'For example, The dock'**
  String get shipWatchNameHint;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Shown on the map and in \"Reaches {name} in 6 min\". Up to {max} characters.'**
  String shipWatchNameNote(String name, int max);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get shipWatchWhere;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get shipWatchCoordinates;

  /// Settings > Live TV > Channel Watch: the coordinates field's hint, an example place: the server's map centre, else a far public landmark (2026-12-12)
  ///
  /// In en, this message translates to:
  /// **'{example}'**
  String shipWatchCoordinatesHint(String example);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Latitude first, then longitude. North is positive, west is negative: this map is around {example}.'**
  String shipWatchFormatHelp(String example);

  /// Settings > Live TV > Channel Watch: the other forms accepted, each the same example place written that way (2026-12-12)
  ///
  /// In en, this message translates to:
  /// **'You can also paste {hemispheres}, or {degreesMinutesSeconds}, or a link from Apple Maps or Google Maps.'**
  String shipWatchFormatsAccepted(
    String hemispheres,
    String degreesMinutesSeconds,
  );

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Read as latitude {lat}, longitude {lon}'**
  String shipWatchReadAs(String lat, String lon);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Two numbers are needed: latitude, then longitude.'**
  String get shipWatchProblemNeedTwo;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'That short link has no coordinates in it. Open it in Maps, then copy the coordinates instead.'**
  String get shipWatchProblemShortLink;

  /// Settings > Live TV > Channel Watch: the example place, as in the coordinates field's hint (2026-12-12)
  ///
  /// In en, this message translates to:
  /// **'That doesn\'t look like coordinates. Try {example}.'**
  String shipWatchProblemNotUnderstood(String example);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Minutes and seconds go up to 59.'**
  String get shipWatchProblemBadMinutes;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Latitude goes from -90 to 90, and longitude from -180 to 180.'**
  String get shipWatchProblemOutOfRange;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'That is on the other side of the world. Did you mean {lon}? A west longitude has a minus sign.'**
  String shipWatchAdviceMissingMinus(String lon);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Did you mean {lat}? A south latitude has a minus sign.'**
  String shipWatchAdviceMissingMinusLatitude(String lat);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Those look the wrong way round. Did you mean {point}?'**
  String shipWatchAdviceSwapped(String point);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'That place is outside the Channel Watch map ({area}).'**
  String shipWatchAdviceOutside(String area);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Use {point}'**
  String shipWatchUseSuggestion(String point);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Show on the map'**
  String get shipWatchShowOnMap;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'The map could not be drawn just now.'**
  String get shipWatchPreviewFailed;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'The Channel Watch map around {name}'**
  String shipWatchPreviewLabel(String name);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Counts as reached within'**
  String get shipWatchReachedHeader;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'{meters} m (about {feet} ft)'**
  String shipWatchMetersFeet(int meters, int feet);

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get shipWatchLatitude;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get shipWatchLongitude;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Minus'**
  String get shipWatchMinus;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get shipWatchDelete;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get shipWatchSave;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Saved. Channel Watch shows it within a few seconds.'**
  String get shipWatchSaved;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Remove this point'**
  String get shipWatchRemove;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get shipWatchMoveUp;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get shipWatchMoveDown;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Put back the original place'**
  String get shipWatchPutBack;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Enter where it is first.'**
  String get shipWatchNeedPlace;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Fix the place first.'**
  String get shipWatchNeedFix;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Not saved: Channel Watch could not be reached. Try again in a moment.'**
  String get shipWatchCouldNotSave;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'How to find coordinates'**
  String get shipWatchHelpTitle;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Apple Maps: touch and hold the spot to drop a pin, then swipe up on the pin\'s card. The coordinates are on it; touch them to copy.'**
  String get shipWatchHelpAppleMaps;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Google Maps: touch and hold the spot to drop a pin. The coordinates show in the search box at the top; touch them to copy.'**
  String get shipWatchHelpGoogleMaps;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Or share the place and copy the link: a link from Apple Maps or Google Maps works too. A short link (one that starts maps.app.goo.gl) has no coordinates in it.'**
  String get shipWatchHelpShare;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'Then paste here. Moon TV shows what it read, and the place on the map, before you save.'**
  String get shipWatchHelpPaste;

  /// Settings > Live TV > Channel Watch: the places on channel N.1 (the owner 2026-11-27)
  ///
  /// In en, this message translates to:
  /// **'On the Apple TV, type the two numbers with the number pad, or do it on your iPhone instead.'**
  String get shipWatchHelpTv;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'af',
    'ar',
    'be',
    'bg',
    'bn',
    'ca',
    'cs',
    'cy',
    'da',
    'de',
    'el',
    'en',
    'eo',
    'es',
    'et',
    'fa',
    'fi',
    'fr',
    'gl',
    'he',
    'hi',
    'hr',
    'hu',
    'id',
    'it',
    'ja',
    'kk',
    'kn',
    'ko',
    'lt',
    'lv',
    'mk',
    'ml',
    'mn',
    'nb',
    'nl',
    'pa',
    'pl',
    'pt',
    'ro',
    'ru',
    'si',
    'sk',
    'sl',
    'sq',
    'sr',
    'sv',
    'sw',
    'ta',
    'te',
    'th',
    'tl',
    'tr',
    'ug',
    'uk',
    'vi',
    'yue',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en':
      {
        switch (locale.countryCode) {
          case 'GB':
            return AppLocalizationsEnGb();
        }
        break;
      }
    case 'es':
      {
        switch (locale.countryCode) {
          case '419':
            return AppLocalizationsEs419();
          case 'AR':
            return AppLocalizationsEsAr();
          case 'DO':
            return AppLocalizationsEsDo();
          case 'MX':
            return AppLocalizationsEsMx();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
    case 'yue':
      {
        switch (locale.countryCode) {
          case 'CN':
            return AppLocalizationsYueCn();
          case 'HK':
            return AppLocalizationsYueHk();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'ar':
      return AppLocalizationsAr();
    case 'be':
      return AppLocalizationsBe();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'cy':
      return AppLocalizationsCy();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'eo':
      return AppLocalizationsEo();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'gl':
      return AppLocalizationsGl();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'kk':
      return AppLocalizationsKk();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mk':
      return AppLocalizationsMk();
    case 'ml':
      return AppLocalizationsMl();
    case 'mn':
      return AppLocalizationsMn();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'si':
      return AppLocalizationsSi();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tl':
      return AppLocalizationsTl();
    case 'tr':
      return AppLocalizationsTr();
    case 'ug':
      return AppLocalizationsUg();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
    case 'yue':
      return AppLocalizationsYue();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
