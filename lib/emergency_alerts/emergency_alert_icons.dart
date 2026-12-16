/// The emergency alert icons, keyed by the words the home's alert catalog
/// uses for them (the server scripts docs/EMERGENCY-ALERTS-API.md section 3:
/// `icon` is a KEY into the app's own fixed set).
///
/// This set is one of the few things about alerts that needs an app release
/// to change, so it is deliberately generous: every key the catalog uses
/// today, and the hazards it is likely to name later. A key the app does not
/// know gets the catalog's `fallback` icon (a generic warning), never a
/// blank and never an error. Several words may point at one icon.
library;

import 'package:flutter/material.dart' show IconData, Icons;

/// The generic warning, the last resort for any unknown key.
const IconData kAlertFallbackIcon = Icons.warning_amber_rounded;

const Map<String, IconData> kAlertIcons = <String, IconData>{
  // ---- The keys the catalog uses today (alerts/catalog.json) -------------
  'national': Icons.campaign,
  'radiation': Icons.crisis_alert,
  'evacuation': Icons.report,
  'shelter': Icons.night_shelter,
  'tornado': Icons.tornado,
  'child': Icons.child_care,
  'hazmat': Icons.science,
  'police': Icons.local_police,
  'thunderstorm': Icons.thunderstorm,
  'flood': Icons.flood,
  'snow': Icons.ac_unit,
  'fire': Icons.local_fire_department,
  'warning': Icons.warning_amber_rounded,
  'boat': Icons.sailing,
  'waves': Icons.waves,
  'canada': Icons.notifications_active,
  'earthquake': Icons.landslide,
  'watch': Icons.visibility,
  'info': Icons.info_outline,
  'test': Icons.campaign,

  // ---- Foreseeable keys ---------------------------------------------------
  // Weather.
  'hurricane': Icons.cyclone,
  'cyclone': Icons.cyclone,
  'tropical': Icons.cyclone,
  'storm': Icons.thunderstorm,
  'lightning': Icons.bolt,
  'rain': Icons.water,
  'hail': Icons.grain,
  'wind': Icons.air,
  'fog': Icons.foggy,
  'dust': Icons.grain,
  'smoke': Icons.cloud,
  'heat': Icons.wb_sunny,
  'drought': Icons.wb_sunny,
  'cold': Icons.severe_cold,
  'ice': Icons.severe_cold,
  'frost': Icons.severe_cold,
  'blizzard': Icons.snowing,
  'winter': Icons.ac_unit,
  'avalanche': Icons.landslide,
  'landslide': Icons.landslide,
  'wildfire': Icons.local_fire_department,
  'forest': Icons.forest,
  // Water and coasts.
  'tsunami': Icons.tsunami,
  'coast': Icons.waves,
  'marine': Icons.sailing,
  'ship': Icons.directions_boat,
  'beach': Icons.beach_access,
  'water': Icons.water_drop,
  'boilWater': Icons.water_drop,
  // Earth and sky.
  'volcano': Icons.volcano,
  'aurora': Icons.auto_awesome,
  'space': Icons.satellite_alt,
  'spaceWeather': Icons.satellite_alt,
  'satellite': Icons.satellite_alt,
  'public': Icons.public,
  // People and places.
  'civil': Icons.report,
  'evacuate': Icons.directions_run,
  'run': Icons.directions_run,
  'missing': Icons.person_search,
  'person': Icons.person_search,
  'blue': Icons.local_police,
  'law': Icons.local_police,
  'shield': Icons.shield,
  'security': Icons.gpp_maybe,
  'school': Icons.school,
  'traffic': Icons.traffic,
  'road': Icons.traffic,
  'flag': Icons.flag,
  // Health and services.
  'health': Icons.health_and_safety,
  'medical': Icons.local_hospital,
  'hospital': Icons.local_hospital,
  'disease': Icons.coronavirus,
  'sick': Icons.sick,
  'air': Icons.masks,
  'airQuality': Icons.masks,
  'power': Icons.power_off,
  'outage': Icons.power_off,
  'electric': Icons.electric_bolt,
  'gas': Icons.propane_tank,
  'phone': Icons.phone_disabled,
  'telephone': Icons.phone_disabled,
  '911': Icons.phone_disabled,
  // Danger in general.
  'siren': Icons.notifications_active,
  'alarm': Icons.notifications_active,
  'emergency': Icons.emergency,
  'danger': Icons.dangerous,
  'extreme': Icons.crisis_alert,
  'nuclear': Icons.crisis_alert,
  'chemical': Icons.science,
  'explosion': Icons.local_fire_department,
  'attack': Icons.report,
  'priority': Icons.priority_high,
  'notice': Icons.notification_important,
  'advisory': Icons.info_outline,
  'statement': Icons.info_outline,
  'exercise': Icons.campaign,
};

/// The icon for [key], or null when this build does not know it.
IconData? alertIconForKey(String? key) {
  final k = key?.trim();
  if (k == null || k.isEmpty) return null;
  return kAlertIcons[k];
}
