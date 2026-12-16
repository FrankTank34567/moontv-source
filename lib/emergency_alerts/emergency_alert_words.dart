/// Every word the emergency alerts put on screen, in one place (English for
/// now, as the fork's other household features are; TODO(l10n)), apart from
/// the alert types' own names and descriptions, which come from the home's
/// catalog (emergency_alert_catalog.dart) and are drawn as sent.
///
/// Standing rules: no em dashes anywhere on screen (rule 6), and nothing
/// that names how the system is built (rule 13: no server, plugin, feed or
/// API names). Who issued an alert ("NWS the town", "FEMA") is fine:
/// that is the alert's own author. Both rules are pinned by
/// test/emergency_alerts/emergency_alert_words_test.dart.
library;

import '../util/clock_format.dart';
import 'emergency_alert.dart';
import 'emergency_alert_catalog.dart';

abstract final class EmergencyAlertWords {
  // ---- On the alert -------------------------------------------------------
  static const String dismiss = 'Dismiss';
  static const String close = 'Close';
  static const String watchLocal = 'Watch local station';

  /// NOAA Weather Radio from the house's own receiver (2026-11-28).
  static const String listenRadio = 'Listen to weather radio';
  static const String moreInfo = 'More info';
  static const String backToAlert = 'Back to the alert';
  static String snooze(int minutes) =>
      minutes == 1 ? 'Remind me in 1 minute' : 'Remind me in $minutes minutes';
  static const String french = 'Français';
  static const String english = 'English';
  static const String test = 'TEST';
  static const String sample = 'SAMPLE';
  static const String sampleNote =
      'This is a sample. It is not a real alert and makes no sound.';
  static const String testNote = 'This is a test. No action is needed.';
  static const String whatToDo = 'What to do';

  static String issuedBy(String issuer) => 'From $issuer';

  /// The system it came through, said quietly under the issuer ("Sent
  /// through Alert Ready").
  static String sentThrough(String label) => 'Sent through $label';

  /// When it takes effect, in this device's own time.
  static String starts(DateTime onset, {required bool use24Hour, DateTime? now}) =>
      _when('Starts', onset, use24Hour: use24Hour, now: now);

  /// A translation's heading: the language's own name where it is known.
  static String languageName(String code) {
    final c = code.toLowerCase();
    if (c.startsWith('fr')) return french;
    if (c.startsWith('en')) return english;
    if (c.startsWith('es')) return 'Español';
    return code.toUpperCase();
  }

  /// "Until 5:00 PM", or "Until Tue 5:00 PM" when it is not today, in this
  /// device's own time.
  static String until(DateTime expires, {required bool use24Hour, DateTime? now}) =>
      _when('Until', expires, use24Hour: use24Hour, now: now);

  static String _when(String word, DateTime at,
      {required bool use24Hour, DateTime? now}) {
    final local = at.toLocal();
    final today = (now ?? DateTime.now()).toLocal();
    final time = formatClockTime(local, use24Hour: use24Hour);
    final sameDay = local.year == today.year &&
        local.month == today.month &&
        local.day == today.day;
    if (sameDay) return '$word $time';
    return '$word ${_weekday(local.weekday)} $time';
  }

  static String more(int n) => n == 1 ? '1 more alert' : '$n more alerts';

  /// The strip's count chip: how many others it takes turns with.
  static String moreShort(int n) => '$n more';

  /// The television strip's shortcut line, around the remote's marks (drawn
  /// as icons): "▼ or hold ▶❙❙ for options" while the ring is elsewhere,
  /// "Select for options" while it is on the strip (2026-12-08: a held
  /// Play/Pause on the Siri Remote did nothing over a playing picture, so the
  /// line no longer promises only a gesture).
  static const String holdWord = 'Hold';
  static const String orHoldWord = 'or hold';
  static const String forOptions = 'for options';
  static const String selectForOptions = 'Select for options';

  /// What VoiceOver says for that line.
  static const String holdForOptionsSpoken =
      'Move down to the alert and press Select, or hold Play Pause, for the '
      'alert and its options.';
  static const String selectForOptionsSpoken =
      'Press Select for the alert and its options.';

  static String quake(AlertQuake q) {
    final parts = <String>[];
    final m = q.magnitude;
    if (m != null) parts.add('Magnitude ${m.toStringAsFixed(1)}');
    final km = q.distanceKm;
    if (km != null) {
      final miles = (km * 0.621371).round();
      parts.add('about $miles miles away');
    }
    final felt = q.felt;
    if (felt != null && felt > 0) {
      parts.add(felt == 1 ? '1 person felt it' : '$felt people felt it');
    }
    return parts.join(', ');
  }

  /// What VoiceOver says when an alert appears: its event, area and
  /// headline.
  static String announce(EmergencyAlert a, {String typeName = ''}) {
    final parts = <String>[
      if (a.isTest) 'Test.',
      if (a.sample) 'Sample.',
      'Emergency alert: ${eventOf(a, typeName: typeName)}.',
      if (a.text.areaDesc.isNotEmpty) 'For ${a.text.areaDesc}.',
      if (a.text.headline.isNotEmpty) a.text.headline,
    ];
    return parts.join(' ');
  }

  /// The event name; with none, the name of its kind; with neither,
  /// "Emergency alert".
  static String eventOf(EmergencyAlert a, {String typeName = ''}) {
    if (a.text.event.isNotEmpty) return a.text.event;
    if (typeName.isNotEmpty) return typeName;
    return 'Emergency alert';
  }

  // ---- Settings -----------------------------------------------------------
  static const String title = 'Emergency alerts';
  static const String subtitle = 'Weather and emergency alerts for this home';
  static const String masterTitle = 'Show emergency alerts';

  /// What Settings says when the master switch is off and the home's
  /// catalog does not say it (an older home): the same sentence the catalog
  /// sends as `masterSwitch.offText`.
  static const String masterOffFallback =
      'Emergency alerts are off. No alerts at all will show on this device, '
      'not even national emergencies.';

  /// Under the master switch. Off: the catalog's [offText] (else
  /// [masterOffFallback]): nothing at all shows, the forced kinds included
  /// (the owner, 2026-11-17). On: which kinds always show and cannot be turned off
  /// one by one, from the catalog's forced types; null with none.
  static String? masterNote(
    List<AlertType> forced, {
    bool on = true,
    String offText = '',
  }) {
    if (!on) {
      final t = offText.trim();
      return t.isEmpty ? masterOffFallback : t;
    }
    if (forced.isEmpty) return null;
    final loud = forced.every((t) =>
        t.defaults.display == AlertDisplay.fullScreen && t.defaults.sound);
    final how = loud ? 'always show full screen with sound' : 'always show';
    final names = forced.map((t) => t.name).join('; ');
    return 'These $how while alerts are on: $names.';
  }

  /// The heading for types whose group the catalog does not list.
  static const String otherGroup = 'Other alerts';
  static const String placeHeader = 'Location';
  static const String soundHeader = 'Sound';
  static const String sampleHeader = 'See what an alert looks like';
  static const String activeHeader = 'Alerts now';
  static const String noneActive = 'No alerts for this place right now.';
  static const String checking = 'Checking for alerts…';
  static const String unavailable =
      'Alerts are not available in this home yet.';
  /// A forced type's row, from its defaults: "Always full screen, pauses,
  /// with sound, while alerts are on." (The master switch off turns it off
  /// with everything else.)
  static String lockedNote(AlertChoice d) {
    final parts = <String>[
      'Always ${displayName(d.display).toLowerCase()}',
      d.pause ? 'pauses' : 'keeps playing',
      d.sound ? 'with sound' : 'no sound',
    ];
    return '${parts.join(', ')}, while alerts are on.';
  }

  /// In place of the sound control for a type whose sound cannot change.
  static String fixedSound(bool on) =>
      on ? 'Always with sound' : 'This kind of alert makes no sound';
  static const String display = 'Show as';
  static const String playback = 'Playback';
  static const String sound = 'Sound';
  static const String on = 'On';
  static const String off = 'Off';
  static const String hearTheSound = 'Hear the sound';
  static const String hearTheSoundNote =
      'Plays the gentle chime. When sound is on, a real alert makes its sound '
      'once; the official emergency signal is only ever played for a real '
      'alert.';
  static const String showSampleBanner = 'Show a sample banner';

  /// Under it: what the banner is now (the owner, 2026-11-18).
  static const String sampleBannerNote =
      'A strip along the bottom of the screen. Samples never make a sound';
  static const String showSampleFull = 'Show a sample full screen alert';
  static const String sampleIsSilent = 'Samples never make a sound';
  static const String demoNoSound = 'Sound is off in the demo';

  static String displayName(AlertDisplay d) => switch (d) {
        AlertDisplay.off => 'Off',
        AlertDisplay.banner => 'Banner at the bottom',
        AlertDisplay.fullScreen => 'Full screen',
      };

  static String playbackName(AlertPlayback p) => switch (p) {
        AlertPlayback.keepPlaying => 'Keep playing',
        AlertPlayback.pause => 'Pause',
      };

  static String summary(AlertType t, AlertChoice choice) {
    if (t.forced) return lockedNote(t.defaults);
    if (choice.display == AlertDisplay.off) return 'Off';
    final parts = <String>[
      displayName(choice.display),
      playbackName(choice.playback),
      choice.sound ? 'Sound on' : 'No sound',
    ];
    return parts.join(', ');
  }

  // ---- Location -----------------------------------------------------------
  static String useHome(String countyName) => countyName.isEmpty
      ? "Use this home's area"
      : "Use this home's area ($countyName)";
  static const String chooseState = 'Choose a state and county';
  static const String typeZip = 'Type a ZIP code';
  static const String whichState = 'Which state?';
  static const String whichCounty = 'Which county?';
  static const String whichOfThese = 'This ZIP code is in more than one county';
  static const String zipTitle = 'ZIP code';
  static const String zipHint = 'Five digits';
  static const String zipUnknown = 'No county was found for that ZIP code.';
  static const String look = 'Find';
  static const String delete = 'Delete';
  static const String tryAgain = 'Try again';
  static const String placeNote =
      'Alerts are shown for this place only. It is kept on this device and '
      'never leaves the home.';
  static String areaNow(String name) => 'Alerts for $name';

  /// The Location row (the owner 2026-11-22: alerts only for where the viewer is).
  static String alertsFor(String name) => 'Alerts for: $name';

  /// Where this device is (the owner 2026-11-22: "TVs, phones and iPads follow
  /// where the device itself is").
  static String useHere(String device) => 'Use where $device is';
  static String hereNote(String device) =>
      'Alerts follow where $device is: its approximate location, rounded to '
      'about a kilometer, sent only to this home.';
  static String hereWaiting(String device) =>
      'Finding where $device is. Until then alerts follow this home.';
  static const String locationOff =
      'Location is off for Moon TV. Turn it on in Settings, Privacy & '
      'Security, Location Services, Moon TV.';
  static String useHomePlace(String name) => name.isEmpty
      ? "Use this home's place"
      : "Use this home's place ($name)";
  static const String homeNote =
      "Alerts follow this home's place, so they move with the home.";
  static const String chosenNote =
      'Chosen on this device; it stays until you change it here.';
  static String alsoFor(String name) =>
      'This home may have been moved, so alerts for $name show as well '
      'until someone confirms where it is.';
  static String share(double share) {
    final pct = (share * 100).round();
    return pct >= 100 ? 'All of this ZIP code' : 'About $pct% of this ZIP code';
  }

  static String _weekday(int d) =>
      const <String>['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][d - 1];
}

/// An alert's own text, made fit for the screen: no em or en dashes (rule 6;
/// the issuer's text sometimes has them), and the hard line breaks that NWS
/// wraps its messages at (about every 69 characters) joined back up, so the
/// words flow at the size the screen draws them. Blank lines stay paragraph
/// breaks.
String alertScreenText(String raw) {
  var s = raw.replaceAll('\r\n', '\n').trim();
  s = s
      .replaceAll(RegExp('\\s*\u2014\\s*'), ', ')
      .replaceAll('\u2013', '-');
  final paragraphs = s.split(RegExp(r'\n\s*\n'));
  return paragraphs
      .map((p) => p
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .join(' ')
          .replaceAll(RegExp(r' {2,}'), ' '))
      .where((p) => p.isNotEmpty)
      .join('\n\n');
}
