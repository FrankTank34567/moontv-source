import 'dart:ui' as ui;
import 'dart:convert';
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:playback_core/playback_core.dart' show VideoQuality;
import 'package:server_core/server_core.dart' hide ImageType;

import '../data/models/aggregated_item.dart';
import '../data/models/series_track_preference.dart';
import 'hidden_content_journal.dart';
import '../input/remote_command.dart';
import '../input/remote_command_defaults.dart';
import '../playback/audio_capability_profile.dart';
import '../playback/live_stream_lease.dart';
import '../playback/scan_picture.dart';
import '../playback/system_caption_style.dart';
import '../util/apple_tv_captions_start.dart';
import '../util/device_performance.dart';
import '../util/idiom/app_ui_idiom.dart';
import '../util/idiom/system_media_preferences.dart';
import '../util/insecure_certificates.dart';
import '../util/server_certificate_trust.dart';
import '../util/subtitle_language_filter.dart';
import '../util/language_matching.dart';
import '../util/platform_detection.dart';
import 'home_section_config.dart';
import 'preference_constants.dart';
import 'seerr_row_config.dart';

class UserPreferences extends ChangeNotifier {
  static const _lastServerIdPreferenceKey = 'pref_last_server_id';
  static const _lastUserIdPreferenceKey = 'pref_last_user_id';

  static const mediaBarModeMoonfin = 'moonfin';
  static const mediaBarModeMakd = 'makd';
  static const mediaBarModeBookshelf = 'bookshelf';
  static const mediaBarModeGallery = 'gallery';
  static const mediaBarModeBanner = 'banner';
  static const mediaBarModeAya = 'aya';
  static const mediaBarModeOff = 'off';
  static const mediaBarModeValues = <String>{
    mediaBarModeMoonfin,
    mediaBarModeMakd,
    mediaBarModeBookshelf,
    mediaBarModeGallery,
    mediaBarModeBanner,
    mediaBarModeAya,
    mediaBarModeOff,
  };

  // Where the bar draws its titles from. Every source still passes through the
  // library, collection, content type and genre filters, and still picks its
  // slides at random out of what comes back.
  static const mediaBarSourceRandom = 'random';
  static const mediaBarSourceRecentlyAdded = 'recentlyAdded';
  static const mediaBarSourceRecentlyReleased = 'recentlyReleased';

  final PreferenceStore _store;

  UserPreferences(this._store) {
    _dropSettingsSyncOff();
    _spreadBlockedRatingsToEveryProfile();
    _adoptNewlyScopedPreferences();
    // Every answer the server sends is filtered by the signed-in profile's
    // Blocked Ratings (packages/server_core blocked_ratings.dart).
    BlockedRatings.provider = () => get(blockedParentalRatings);
    _repairMediaBarContentType();
    _repairOverlayAutoHideNever();
    _migrateDefaultAudioLanguagePreference();
    _migrateSeerrPreferenceKeys();
    _migrateSeerrRowsVisibility();
    _enforceMediaQueuingAlwaysOn();
    _seedClockFormatFromSystem();
    _syncInsecureCertificateFlag();
    _migrateToPictureQuality();
  }

  static const _pictureQualityMigratedKey = 'pref_video_quality_migrated_v1';

  /// One quality control (the owner 2026-10-31): the old "Max streaming bitrate"
  /// and "Max resolution" settings become [videoQuality], once per device.
  /// Every stored copy is read (bare and per server/user, since both were
  /// scoped and synced) and the most restrictive deliberate choice wins:
  /// never touched (120, 200, 80, 40 Mbit/s, auto) -> Automatic; 20 or
  /// 10 -> High; 5 -> Medium; 2 -> Low; 1 -> Lowest; a resolution cap of
  /// 480p -> Low, 720p -> Medium, 1080p -> High. A choice already made in
  /// the new control is kept. The old keys are removed afterwards.
  void _migrateToPictureQuality() {
    if (_store.getBool(_pictureQualityMigratedKey) == true) return;
    final keys = _store.keys.toList();
    if (!_store.containsKey(videoQuality.key)) {
      final picked = pictureQualityFromLegacy(
        bitrates: [
          for (final k in keys)
            if (k == maxBitrate.key || k.startsWith('${maxBitrate.key}_') ||
                k.startsWith('${maxBitrate.key}@') ||
                k.startsWith('${maxBitrate.key}:'))
              _legacyString(k),
        ],
        resolutions: [
          for (final k in keys)
            if (k == maxVideoResolution.key ||
                k.startsWith('${maxVideoResolution.key}_') ||
                k.startsWith('${maxVideoResolution.key}@') ||
                k.startsWith('${maxVideoResolution.key}:'))
              _legacyString(k),
        ],
      );
      if (picked != VideoQuality.automatic) {
        _store.set(videoQuality, picked);
      }
    }
    for (final k in keys) {
      if (k == maxBitrate.key ||
          k.startsWith('${maxBitrate.key}_') ||
          k.startsWith('${maxBitrate.key}@') ||
          k.startsWith('${maxBitrate.key}:') ||
          k == maxVideoResolution.key ||
          k.startsWith('${maxVideoResolution.key}_') ||
          k.startsWith('${maxVideoResolution.key}@') ||
          k.startsWith('${maxVideoResolution.key}:')) {
        _store.remove(k);
      }
    }
    _store.setBool(_pictureQualityMigratedKey, true);
  }

  String _legacyString(String key) {
    try {
      final v = _store.getString(key);
      return v ?? '';
    } catch (_) {
      return ''; // a key of another type (the old migration's bool flag)
    }
  }

  /// Pure: the [VideoQuality] the old settings' stored values mean (see
  /// [_migrateToPictureQuality]).
  @visibleForTesting
  static VideoQuality pictureQualityFromLegacy({
    List<String> bitrates = const [],
    List<String> resolutions = const [],
  }) {
    var rung = 99; // above every level = Automatic
    int fromMbps(int mbps) => mbps >= 40
        ? 99
        : mbps >= 10
            ? 3
            : mbps >= 4
                ? 2
                : mbps >= 2
                    ? 1
                    : 0;
    for (final raw in bitrates) {
      var mbps = int.tryParse(raw.trim());
      if (mbps == null) continue; // 'auto', '' or anything else
      if (mbps >= 1000000) mbps ~/= 1000000; // pre-v3 stored bits per second
      if (mbps <= 0) continue;
      final r = fromMbps(mbps);
      if (r < rung) rung = r;
    }
    for (final raw in resolutions) {
      final r = switch (raw.trim()) {
        'res480p' => 1,
        'res720p' => 2,
        'res1080p' => 3,
        _ => 99,
      };
      if (r < rung) rung = r;
    }
    return switch (rung) {
      0 => VideoQuality.lowest,
      1 => VideoQuality.low,
      2 => VideoQuality.medium,
      3 => VideoQuality.high,
      _ => VideoQuality.automatic,
    };
  }

  // Prime the native bad-certificate override with the stored opt-in so the
  // choice survives restarts. The toggle keeps [gAllowSelfSignedCertificates]
  // in sync while the app runs; this covers the value at launch.
  void _syncInsecureCertificateFlag() {
    gAllowSelfSignedCertificates = get(allowSelfSignedCerts);
    // The certificates remembered per saved server (security review
    // 2026-11-17, M2). Device-local and never synced from a server.
    final trust = ServerCertificateTrust.instance;
    trust.restore(
      ServerCertificateTrust.decode(_store.getString(certificatePinsKey)),
    );
    trust.persist = (pins) => unawaited(
      _store.setString(certificatePinsKey, ServerCertificateTrust.encode(pins)),
    );
  }

  /// Where [ServerCertificateTrust] keeps its pins: a raw key, not a
  /// [Preference], so no settings sync or export can carry it.
  static const certificatePinsKey = 'tls_server_certificate_pins_v1';

  // Carry over the pre-rename jellyseerr* preference keys to their seerr* names.
  void _migrateSeerrPreferenceKeys() {
    const legacyBlockNsfw = 'jellyseerrBlockNsfw';
    if (_store.containsKey(legacyBlockNsfw)) {
      final value = _store.get(
        Preference(key: legacyBlockNsfw, defaultValue: false),
      );
      _setIfMissing(seerrBlockNsfw, value);
    }
  }

  // The global "Display Seerr Discovery Rows" toggle (default off) was removed.
  // Seerr rows now show whenever any Seerr row category is enabled. Preserve the
  // opt-out for anyone who had that toggle off by disabling their stored Seerr row
  // configs, so the rows don't suddenly appear after upgrading. Gating on the
  // legacy key's presence makes this run once and skips users who never had it.
  void _migrateSeerrRowsVisibility() {
    const legacyKey = 'pref_display_seerr_rows';
    if (!_store.containsKey(legacyKey)) return;

    final wasVisible = _store.getBool(legacyKey) ?? false;
    if (!wasVisible) {
      for (final key in _store.keys.toList()) {
        if (!key.startsWith('seerr_rows_config_')) continue;
        final disabled = SeerrRowConfig.fromJsonString(
          _store.getString(key) ?? '',
        ).map((c) => c.copyWith(enabled: false)).toList();
        _store.setString(key, SeerrRowConfig.toJsonString(disabled));
      }
    }

    _store.remove(legacyKey);
  }

  // Navbar colour and opacity once inherited their values from the media bar overlay
  // settings. That carry-over is gone on purpose.
  //
  // Both preferences are stored per server and user. The old code wrote the bare keys while
  // reads went through the scoped ones, so for anyone signed in it quietly did nothing for
  // several releases. Routing it through the scoped keys woke it up, and because a scoped
  // value is missing for every server and user the app hasn't seen yet, it re-ran on each
  // new one and stamped the media bar's colour and opacity onto a navbar the user had
  // already styled. The result was then pushed to the plugin and handed to every other
  // client. There is no way to carry the old values across now that reads are scoped, so
  // the navbar simply keeps its own defaults.

  // A preference that moves to per server storage leaves its old value under the bare key,
  // where nothing reads it any more, so the setting looks like it was reset. Hand that value
  // to the server the user is on and drop the bare key, which leaves any other server to
  // start from its own defaults rather than inheriting a choice made for a different one.
  /// Blocked Ratings became per profile on 2026-11-21 (the owner: "for that
  /// profile only, not every profile on the device"). Until then one list
  /// on the device covered every profile, so that list is given to every
  /// profile this device has signed in, not only the one signed in now:
  /// nobody who was protected stops being protected by the move. Each
  /// profile changes its own from then on, and a profile signed in later
  /// starts with none. Runs before [_adoptNewlyScopedPreferences], which
  /// then removes the device-wide key.
  /// A device that had settings sync switched off has it on again: the
  /// switch is gone (the owner, 2026-11-21; [pluginSyncEnabled]).
  void _dropSettingsSyncOff() {
    if (_store.getBool(pluginSyncEnabled.key) == false) {
      _store.remove(pluginSyncEnabled.key);
    }
  }

  void _spreadBlockedRatingsToEveryProfile() {
    final bare = blockedParentalRatings.key;
    if (!_store.containsKey(bare)) return;
    final value = _store.getString(bare) ?? '';
    if (value.trim().isEmpty) return;
    try {
      final raw = _store.getString('authentication_store_json');
      if (raw == null || raw.trim().isEmpty) return;
      final servers = (jsonDecode(raw) as Map)['servers'];
      if (servers is! Map) return;
      for (final server in servers.entries) {
        final users = server.value is Map ? (server.value as Map)['users'] : null;
        if (users is! Map) continue;
        for (final userId in users.keys) {
          final scoped = '${bare}_${server.key}_$userId';
          if (!_store.containsKey(scoped)) _store.setString(scoped, value);
        }
      }
    } catch (_) {
      // A store that cannot be read leaves the list for the profile signed
      // in now, as the adoption below does for every scoped setting.
    }
  }

  void _adoptNewlyScopedPreferences() {
    final suffix = _activeProfileScopeSuffix();
    if (suffix == null) return;

    for (final key in _scopedPreferenceKeys) {
      if (!_store.containsKey(key)) continue;

      final scopedKey = '${key}_$suffix';
      if (!_store.containsKey(scopedKey)) {
        _copyStoredValue(key, scopedKey);
      }
      _store.remove(key);
    }
  }

  // The store is typed per getter and doesn't record which type a key holds, so each one is
  // tried in turn. Reading a key as the wrong type throws on some platforms.
  void _copyStoredValue(String from, String to) {
    try {
      final asBool = _store.getBool(from);
      if (asBool != null) {
        _store.setBool(to, asBool);
        return;
      }
    } catch (_) {}

    try {
      final asInt = _store.getInt(from);
      if (asInt != null) {
        _store.setInt(to, asInt);
        return;
      }
    } catch (_) {}

    try {
      final asString = _store.getString(from);
      if (asString != null) _store.setString(to, asString);
    } catch (_) {}
  }

  // Media bar item types and media bar source once shared a key with other clients, so a
  // source of "library" could land in the item type preference. The picker never offered
  // that value, so it showed as a selection the user could look at but not choose again.
  // Put any such value back to a real one, across every stored scope.
  void _repairMediaBarContentType() {
    for (final key in _store.keys.toList()) {
      if (key != mediaBarContentType.key &&
          !key.startsWith('${mediaBarContentType.key}_')) {
        continue;
      }
      final stored = _store.getString(key);
      if (stored == null || mediaBarContentTypeValues.contains(stored)) {
        continue;
      }
      _store.setString(key, normalizeMediaBarContentType(stored));
    }
  }

  // "Hide the status bar after: Never" was removed on 2026-09-27 (the owner, OLED
  // burn-in). Anyone who had it gets the longest remaining choice, in every
  // stored scope, so the picker shows a value it offers. The value is synced,
  // so the server may still hold 0 until this device next pushes; the pull
  // normalises it too (synced_fields.dart), and the player normalises what it
  // reads, so a 0 from anywhere never means "never" again.
  void _repairOverlayAutoHideNever() {
    final key = liveTvOverlayAutoHideSeconds.key;
    for (final stored in _store.keys.toList()) {
      if (stored != key && !stored.startsWith('${key}_')) continue;
      int? value;
      try {
        value = _store.getInt(stored);
      } catch (_) {
        continue;
      }
      if (value == null) continue;
      final fixed = normalizeOverlayAutoHideSeconds(value);
      if (fixed != value) _store.setInt(stored, fixed);
    }
  }

  void _migrateDefaultAudioLanguagePreference() {
    final current = get(defaultAudioLanguage).trim();
    _setIfMissing(defaultAudioLanguage, current.isNotEmpty ? current : 'auto');
  }

  void _enforceMediaQueuingAlwaysOn() {
    if (get(mediaQueuingEnabled) != true) {
      _setIfMissing(mediaQueuingEnabled, true);
    }
  }

  // On first run, default the 12h/24h clock to the device's locale so users in
  // 24h regions aren't stuck on 12h. Runs once; an explicit choice is kept.
  void _seedClockFormatFromSystem() {
    if (!ui.PlatformDispatcher.instance.alwaysUse24HourFormat) return;

    // This preference is stored per server and user, so the seed has to go through the
    // effective key. Writing the bare key put the value somewhere nothing reads it.
    final effective = getEffectivePreference(use24HourClock);
    if (_store.containsKey(effective.key)) return;
    _store.set(effective, true);
  }

  /// Initialize local language preferences from the current server's
  /// [UserConfiguration].  This will not overwrite explicitly set preferences,
  ///  only keys that are missing.
  ///
  /// - Audio: if the local pref is still default ('auto') and never
  ///   explicitly stored), replace it with the server's AudioLanguagePreference.
  /// - Subtitles: if the local pref has never been explicitly stored (empty
  ///   default), replace it with the server's SubtitleLanguagePreference.
  /// - SubtitleMode: if the local pref has never been explicitly stored (empty
  ///   default), convert it to the closest Moonfin subtitle mode.
  void initLanguagePrefs(UserConfiguration config) {
    final sysIso3 = toIso3Language(
      normalizeLanguage(ui.PlatformDispatcher.instance.locale.languageCode),
    );

    // defaultAudioLanguage
    final serverAudio = config.audioLanguagePreference;
    final audioToSet = (serverAudio != null && serverAudio.isNotEmpty)
        ? serverAudio.toLowerCase()
        : sysIso3; // fallback to system language
    _setIfMissing(defaultAudioLanguage, audioToSet);

    // defaultSubtitleLanguage
    final serverSubtitle = config.subtitleLanguagePreference;
    final subToSet = (serverSubtitle != null && serverSubtitle.isNotEmpty)
        ? serverSubtitle.toLowerCase()
        : sysIso3; // fallback to system language
    _setIfMissing(defaultSubtitleLanguage, subToSet);

    // subtitleMode
    if (!containsPreference(subtitleMode, scopedOnly: true)) {
      final mode = switch (config.subtitleMode) {
        'smart' => SubtitleMode.foreign,
        'onlyforced' => SubtitleMode.forced,
        'always' => SubtitleMode.always,
        'none' => SubtitleMode.none,
        _ => SubtitleMode.flagged, // jellyfin 'default'/catch all case
      };
      _setIfMissing(subtitleMode, mode);
    }
  }

  /// The server and user the scoped preferences currently belong to, or null
  /// before both are known. Settings that follow the person compare it across
  /// notifications so a profile switch is never read as an edit
  /// (lib/data/services/person_settings_sync.dart).
  String? get activeProfileScope => _activeProfileScopeSuffix();

  /// The signed-in user id the scoped preferences belong to, or null.
  String? get activeProfileUserId {
    final userId = (_store.getString(_lastUserIdPreferenceKey) ?? '').trim();
    return userId.isEmpty ? null : userId;
  }

  String? _activeProfileScopeSuffix() {
    final serverId = (_store.getString(_lastServerIdPreferenceKey) ?? '')
        .trim();
    final userId = (_store.getString(_lastUserIdPreferenceKey) ?? '').trim();
    if (serverId.isEmpty || userId.isEmpty) {
      return null;
    }
    return '${serverId}_$userId';
  }

  static final Set<String> _scopedPreferenceKeys = {
    // Blocked Ratings, per profile since 2026-11-21 (the owner); see
    // [_spreadBlockedRatingsToEveryProfile].
    'blocked_ratings',
    // Newly synced settings. Anything that goes to the server profile has to be stored
    // per server and user, or one server's value is read back on the next.
    'all_genres_image_type',
    // Not a setting: when this device last changed each setting that follows
    // the person (lib/data/services/person_settings_sync.dart). Per server
    // and user like the values it describes, so one profile's pending change
    // can never be sent as another's.
    'pref_person_settings_stamps',
    'ass_enabled',
    'audio_night_mode',
    'confirm_exit',
    'defaultFavoritesFilter',
    'detailButtonOrderDesktop',
    'detailButtonOrderMobile',
    'detailButtonOrderTv',
    'download_default_quality',
    'download_report_as_activity',
    'download_storage_limit_mb',
    'download_wifi_only',
    'hiddenDetailButtonsDesktop',
    'hiddenDetailButtonsMobile',
    'hiddenDetailButtonsTv',
    'hiddenOsdButtonsDesktop',
    'hiddenOsdButtonsMobile',
    'hiddenOsdButtonsTv',
    'imdb_lowest_rated_movies_enabled',
    'imdb_most_popular_movies_enabled',
    'imdb_most_popular_tv_shows_enabled',
    'imdb_top_250_movies_enabled',
    'imdb_top_250_tv_shows_enabled',
    'imdb_top_english_movies_enabled',
    'live_tv_channel_sort_by',
    // Grid or List per screen (2026-10-10). Kept per server and user here, and
    // on the server in the user's own DisplayPreferences (screen_view_modes.dart).
    'view_mode_shows',
    'view_mode_movies',
    'view_mode_recordings',
    // Sort, filter and grouping of a screen's List view (2026-10-16), kept
    // beside its Grid/List choice, here and on the server.
    'view_arrange_shows',
    'view_arrange_movies',
    'view_arrange_recordings',
    // Not a setting: when this device last changed each of the six above
    // (screen_view_modes.dart, once per person since 2026-10-17).
    'view_mode_stamps',
    // "Home background" (2026-10-17), once per person: here per server and
    // user, and on the server beside the six above.
    'behind_home_source',
    'behind_home_brightness',
    'behind_home_sound',
    'behind_home_takeover',
    // The playback drawer's control order (2026-10-17), once per person: here
    // per server and user, on the server as all.playbackControlOrder.
    'playback_control_order',
    // Discover's five Home rows switched on once for an adult (2026-10-24),
    // once per person: here per server and user, on the server as
    // all.discoverRowsDefaulted.
    'discover_rows_defaulted',
    // The recommended Home applied once to the person's layout (2026-10-24),
    // once per person: on the server as all.recommendedHomeApplied.
    'recommended_home_applied',
    // The dense TV Home applied once to the person's TV layout (2026-10-24),
    // once per person: on the server as all.denseTvHomeApplied.
    'dense_tv_home_applied_2',
    // The 2026-11-22 Home trim applied once to an untouched recommended
    // Home, once per person: on the server as all.homeTrim1122Applied.
    'home_trim_1122_applied',
    // "New for you" in place of Recordings and Recently Added on an untouched
    // recommended Home (2026-11-23), once per person: on the server as
    // all.homeNewForYou1123Applied.
    'home_new_for_you_1123_applied',
    // These six are all synced (lib/data/services/synced_fields.dart:258-263), so all six
    // have to be scoped or the synced value lands in one bare key shared by every server
    // and user. `liveTvShowRecordControl` was scoped when it was added; the other five were
    // left out, and the comment here used to say that fixing them "would change their
    // storage keys and silently reset everyone's values". That reason no longer holds:
    // `_adoptNewlyScopedPreferences` (:121) hands the existing bare value to the server the
    // user is on and drops the bare key, which is exactly the reset it was written to
    // prevent. Verified by the leak check at test/data/synced_fields_test.dart:344-351,
    // which walks every synced field and fails on any that still reads a bare key.
    'liveTvGuideVideoMode',
    'liveTvLeftRightFlipsChannels',
    'liveTvOverlayAutoHideSeconds',
    'liveTvOverlayStyle',
    'liveTvShowRecordControl',
    'liveTvSoundCues',
    // Emergency alerts: the switch and the choices follow the person (per
    // server and user); the place and the memory stay on the device.
    'pref_emergency_alerts_enabled',
    'pref_emergency_alert_choices',
    'music_playback_time_display',
    'osdButtonOrderDesktop',
    'osdButtonOrderMobile',
    'osdButtonOrderTv',
    'osdLockEnabled',
    'pgs_enabled',
    'playback_time_above_center',
    'playback_time_above_left',
    'playback_time_above_right',
    'playback_time_below_center',
    'playback_time_below_left',
    'playback_time_below_right',
    'playerSwipeGestures',
    'player_zoom_mode',
    'pref_audio_rows_sort_by',
    'pref_audio_rows_sort_order',
    'pref_crash_reports_enabled',
    'pref_diagnostic_logging_enabled',
    'pref_display_studios_rows',
    'pref_epg_mobile_view',
    'pref_favorites_view_style',
    'pref_group_items_into_collections',
    'pref_home_row_info_overlay',
    'pref_interface_style',
    'pref_live_direct',
    'pref_max_bitrate',
    'pref_max_video_resolution',
    // New key, so scoping it costs nothing and it is scoped from the start.
    'pref_navbar_order',
    'pref_playlists_row_show_episodes',
    'pref_playlists_row_sort_by',
    'pref_playlists_row_sort_order',
    'pref_recommendations_apply_parental_rating_cap',
    'pref_resume_last_queue_on_play',
    'pref_screensaver_clock_mode',
    'pref_screensaver_dimming',
    'pref_screensaver_enabled',
    'pref_screensaver_max_age_rating',
    'pref_screensaver_mode',
    'pref_screensaver_require_rating',
    'pref_screensaver_timeout',
    'pref_studios_row_selected_ids',
    'pref_studios_row_sort_by',
    'pref_studios_row_sort_order',
    'pref_syncplay_enabled',
    'showDescriptionOnPause',
    'since_you_watched_1_enabled',
    'since_you_watched_2_enabled',
    'since_you_watched_3_enabled',
    'since_you_watched_4_enabled',
    'since_you_watched_5_enabled',
    'skipBackLength',
    'skipForwardLength',
    'pref_ios_skip_forward_10s_migrated',
    'syncplay_advanced_correction_enabled',
    'syncplay_enable_sync_correction',
    'syncplay_extra_time_offset',
    'syncplay_max_delay_speed_to_sync',
    'syncplay_min_delay_skip_to_sync',
    'syncplay_min_delay_speed_to_sync',
    'syncplay_speed_to_sync_duration',
    'syncplay_use_skip_to_sync',
    'syncplay_use_speed_to_sync',
    'unpauseRewindDuration',
    'update_notifications_enabled',
    'video_start_delay',
    // These sync to the server profile, which is per server and per user, so they have
    // to be scoped as well. While they were not, a value set on one server was read
    // back on the next one the user signed in to and then pushed into its profile.
    'hidden_continue_watching_items',
    'hidden_next_up_series',
    // Bookkeeping for the two lists above, scoped with them for the same
    // reason: this device's unconfirmed hides for one server and user must
    // never be replayed into another's (handoff spec
    // .spec/HANDOFF-SHARED-STATE-2026-09-25.md, section 1).
    'hidden_content_pending_ops',
    'hidden_content_migrated_v1',
    'pref_recommendation_system_source',
    'pref_detail_screen_style',
    'pref_detail_expanded_tabs',
    'pref_detail_show_technical_details',
    'pref_detail_trailers_external',
    'pref_hide_details_media_description',
    'pref_detail_use_series_thumbnails',
    'pref_hide_home_media_description',
    'pref_display_audio_rows',
    'pref_display_since_you_watched_rows',
    'pref_since_you_watched_source',
    'pref_since_you_watched_source_type',
    'pref_since_you_watched_source_item',
    'pref_since_you_watched_include_watched',
    'pref_display_playlists_rows',
    'pref_display_rewatch_row',
    'pref_rewatch_sort_by',
    'pref_rewatch_include_movies',
    'pref_rewatch_include_shows',
    'pref_rewatch_include_collections',
    'seerr_enabled',
    'pref_enable_tv_queuing',
    'pref_enable_cinema_mode',
    'pref_enable_cinema_mode_episodes',
    'pref_resume_preroll',
    'media_segment_actions',
    // Scoped for the same reason the adverts row above it is: what fills a
    // break is a decision about one server's recordings, and carrying it to
    // the next server the household signs in to would be a setting changing
    // itself.
    'pref_calm_advert_replacement',
    // Calm on live TV and "start behind" (TODO #67): synced, so scoped, for
    // the same reason as the row they sit under.
    'pref_calm_over_live_tv',
    'pref_calm_live_start_behind',
    'pref_autoplay_next_episode',
    'next_up_behavior',
    'next_up_timeout',
    'replace_skip_outro_with_next_up',
    'enable_still_watching',
    'pref_language_override',
    'pref_media_segment_countdown',
    'pref_media_segment_auto_hide',
    'pref_desktop_scroll_sensitivity',
    'pref_desktop_ui_scale',
    'poster_size_library',
    'poster_size_playlist',
    'pref_home_rows_fullscreen',
    'pref_show_seerr_button',
    'pref_show_server_messages_button',
    'pref_show_media_details_on_library_page',
    'pref_use_detailed_sub_headings',
    'pref_hide_backdrops_in_libraries',
    'pref_show_clock',
    'pref_use_24_hour_clock',
    'pref_clock_behavior',
    'pref_prefer_system_ime_keyboard',
    'pref_audio_language',
    'pref_fallback_audio_language',
    'pref_prefer_default_audio_track',
    'pref_prefer_audio_description',
    'pref_subtitle_language',
    'pref_fallback_subtitle_language',
    // Follows the person (person_settings_sync.dart), so scoped like every
    // synced field.
    'pref_subtitle_languages',
    'pref_subtitle_mode',
    'subtitles_background_color',
    'subtitles_text_weight',
    'subtitles_text_color',
    'subtitles_text_stroke_color',
    'subtitles_text_size',
    'subtitles_offset_position',
    'subtitles_default_to_none',
    'subtitles_hdr_separate',
    'subtitles_hdr_background_color',
    'subtitles_hdr_text_weight',
    'subtitles_hdr_text_color',
    'subtitles_hdr_text_stroke_color',
    'subtitles_hdr_text_size',
    'subtitles_hdr_offset_position',
    'subtitles_use_embedded_styles',
    'subtitles_use_embedded_font_sizes',
    'prefer_sdh_subtitles',
    'app_theme_id',
    'pref_custom_theme_id',
    'pref_glass_quality',
    'pref_oled_mode',
    'pref_oled_protection',
    'pref_navbar_position',
    'focus_color',
    'pref_watched_indicator_behavior',
    'pref_card_focus_expansion',
    'pref_home_rows_style',
    'pref_modern_home_rows_padding',
    'pref_classic_home_rows_padding',
    'poster_size',
    'pref_display_favorites_rows',
    'pref_display_collections_rows',
    'pref_display_genres_rows',
    'pref_favorites_row_sort_by',
    'pref_favorites_row_sort_order',
    'pref_collections_row_show_episodes',
    'pref_collections_row_sort_by',
    'pref_collections_row_sort_order',
    'pref_genres_row_sort_by',
    'pref_genres_row_sort_order',
    'pref_genres_row_item_filter',
    'pref_show_shuffle_button',
    'pref_show_genres_button',
    'pref_show_favorites_button',
    'pref_show_syncplay_button',
    // House sync's drawer button (2026-11-26): per server and user, as every
    // synced field is.
    'pref_show_house_sync_button',
    'pref_show_libraries_in_toolbar',
    'pref_show_live_tv_button',
    'pref_show_live_tv_recordings_button',
    'pref_show_live_tv_guide_button',
    'pref_navbar_always_expanded',
    'pref_shuffle_content_type',
    'pref_merge_continue_watching_next_up',
    'pref_next_up_max_days',
    'enable_multi_server_libraries',
    'pref_merge_recent_rows_by_type',
    'enable_folder_view',
    'seasonal_surprise',
    'mediaBarEnabled',
    'mediaBarMode',
    'mediaBarContentType',
    'mediaBarSourceType',
    'mediaBarItemCount',
    'mediaBarOverlayOpacity',
    'mediaBarOverlayColor',
    'navbarOpacity',
    'navbarColor',
    'mediaBarAutoAdvance',
    'mediaBarIntervalMs',
    'mediaBarTrailerPreview',
    'mediaBarTrailerAudio',
    'mediaBarTrailerCaptions',
    'episodePreviewEnabled',
    'previewAudioEnabled',
    'mediaBarLibraryIds',
    'mediaBarCollectionIds',
    'mediaBarExcludedGenres',
    'themeMusicEnabled',
    'themeMusicVolume',
    'themeMusicOnHomeRows',
    'themeMusicLoop',
    'homeRowsUniversalOverride',
    'homeRowsUniversalImageType',
    'pref_enable_series_thumbnails',
    'pref_media_type_badge_behavior',
    'pref_show_backdrop',
    'detailsBackgroundBlurAmount',
    'browsingBackgroundBlurAmount',
    'enableAdditionalRatings',
    'mdblistApiKey',
    'showRatingLabels',
    'showRatingBadges',
    'enableEpisodeRatings',
    'pref_personal_rating_style',
    'tmdbApiKey',
    'seerrBlockNsfw',
    'enabledRatings',
    'home_sections_config',
    'pref_audio_display_latest',
    'pref_audio_display_last_played',
    'pref_audio_display_favorites',
    'pref_audio_display_playlists',
    'pref_audio_display_album_artists',
    'pref_audio_display_artists',
    'pref_audio_display_albums',
    'pref_audio_sort_option',
    'pref_person_page_sort_option',
    'pref_person_page_group_items',
    'tmdb_popular_movies_enabled',
    'tmdb_top_rated_movies_enabled',
    'tmdb_now_playing_movies_enabled',
    'tmdb_upcoming_movies_enabled',
    'tmdb_popular_tv_enabled',
    'tmdb_top_rated_tv_enabled',
    'tmdb_airing_today_tv_enabled',
    'tmdb_on_the_air_tv_enabled',
    'tmdb_trending_movie_daily_enabled',
    'tmdb_trending_movie_weekly_enabled',
    'tmdb_trending_tv_daily_enabled',
    'tmdb_trending_tv_weekly_enabled',
    'tmdb_trending_all_weekly_enabled',
    'enable_radarr_calendar',
    'enable_sonarr_calendar',
    'radarr_calendar_show_cinema',
    'radarr_calendar_show_digital',
    'radarr_calendar_show_physical',
    'radarr_calendar_show_date',
    'sonarr_calendar_show_date',
    'sonarr_calendar_show_episode_info',
    'last_radarr_calendar_fetch_time',
    'last_sonarr_calendar_fetch_time',
    'merge_radarr_sonarr_calendars',
    'recently_released_series_type',
  };

  bool _isScopedPreference<T>(Preference<T> pref) {
    return _scopedPreferenceKeys.contains(pref.key) ||
        pref.key.startsWith('homeRowImageType_');
  }

  Preference<T> getEffectivePreference<T>(Preference<T> pref) {
    if (_isScopedPreference(pref)) {
      final scoped = _scopedPreference(pref);
      if (scoped != null) {
        return scoped;
      }
    }
    return pref;
  }

  Preference<T>? _scopedPreference<T>(Preference<T> pref) {
    final scopeSuffix = _activeProfileScopeSuffix();
    if (scopeSuffix == null) {
      return null;
    }
    return pref.withKey('${pref.key}_$scopeSuffix');
  }

  T get<T>(Preference<T> pref) {
    // "Closed Captions and SDH" in the Apple TV's Settings app is documented
    // as "The best available captioning track should always be displayed"
    // (MACaptionAppearance.h). While it is on, and while this app follows the
    // Apple TV's settings (subtitlesFollowSystemStyle, the default there), the
    // app's unspecific default (show the flagged track, which usually means
    // none) becomes Always. With the switch off the app's own mode decides.
    // An explicit choice of any other mode in this app's own settings still
    // wins, and a viewer who turned subtitles off for the item is kept off by
    // the playback manager (see appleTvCaptionsStartOn).
    if (pref.key == subtitleMode.key &&
        appleTvCaptionsStartOn(
          system: SystemCaptionStyle.current,
          followAppleTv: _getStored(subtitlesFollowSystemStyle),
          viewerChoseForThisItem: false,
        )) {
      final stored = _getStored(pref) as SubtitleMode;
      if (stored == SubtitleMode.flagged) return SubtitleMode.always as T;
      return stored as T;
    }
    return _getStored(pref);
  }

  T _getStored<T>(Preference<T> pref) {
    if (_isScopedPreference(pref)) {
      final scoped = _scopedPreference(pref);
      if (scoped != null && _store.containsKey(scoped.key)) {
        return _store.get(scoped);
      }
      return _store.get(pref);
    }

    return _store.get(pref);
  }

  Future<void> set<T>(Preference<T> pref, T value) async {
    if (pref.key == subtitleMode.key) {
      final prevMode = get(subtitleMode);
      final newMode = value as SubtitleMode;
      if (newMode == SubtitleMode.none) {
        await set(defaultSubtitleLanguage, '');
      } else if (prevMode == SubtitleMode.none &&
          !containsPreference(defaultSubtitleLanguage, scopedOnly: true)) {
        final sysLang = ui.PlatformDispatcher.instance.locale.languageCode;
        final iso3 = toIso3Language(normalizeLanguage(sysLang));
        await set(defaultSubtitleLanguage, iso3);
      }
    }

    if (_isScopedPreference(pref)) {
      final scoped = _scopedPreference(pref);
      if (scoped != null) {
        await _store.set(scoped, value);
      } else {
        await _store.set(pref, value);
      }
      notifyListeners();
      return;
    }

    await _store.set(pref, value);
    notifyListeners();
  }

  /// set pref if it doesn't exist, scoped to the active profile
  void _setIfMissing<T>(Preference<T> pref, T value) {
    final scoped = _scopedPreference(pref);
    if (scoped != null && !_store.containsKey(scoped.key)) {
      _store.set(scoped, value);
    }
  }

  /// Clears any stored value for [pref] so subsequent reads fall back to the
  /// default / capability-derived value. Used to return a tri-state passthrough
  /// toggle to its "Auto (follow detection)" state.
  Future<void> removePreference<T>(Preference<T> pref) async {
    if (_isScopedPreference(pref)) {
      final scoped = _scopedPreference(pref);
      if (scoped != null) {
        await _store.delete(scoped);
      }
    }
    await _store.delete(pref);
    notifyListeners();
  }

  Future<void> flushPendingWrites() => _store.flushPendingWrites();

  bool containsPreferenceKey(String key) => _store.containsKey(key);

  bool containsPreference<T>(Preference<T> pref, {bool scopedOnly = false}) {
    if (_isScopedPreference(pref)) {
      final scoped = _scopedPreference(pref);
      if (scoped == null) return false;
      final hasScoped = _store.containsKey(scoped.key);
      if (scopedOnly) {
        return hasScoped;
      }
      return hasScoped || _store.containsKey(pref.key);
    }
    if (scopedOnly) return false;

    return _store.containsKey(pref.key);
  }

  bool isRatingSourceEnabled(String source) =>
      get(enabledRatings).split(',').map((s) => s.trim()).contains(source);

  bool get canFetchEpisodeRatings =>
      get(enableAdditionalRatings) &&
      get(enableEpisodeRatings) &&
      isRatingSourceEnabled('tmdb');

  /// What this device can afford, taking the user's choice over the probe.
  DevicePerformanceTier resolveDevicePerformanceTier() =>
      resolveDevicePerformanceTierFor(
        get(performanceMode),
        PlatformDetection.deviceMemory,
      );

  /// Whether a media bar trailer may play here. A device on the reduced tier
  /// keeps the still image, because the decoder is what takes it down, and
  /// so does an Apple TV whose Auto-Play Video Previews setting is off
  /// ([SystemMediaPreferences.videoAutoplay], audit D5): a trailer is exactly
  /// the video preview that setting is about.
  bool resolveMediaBarTrailerPreview() =>
      SystemMediaPreferences.videoAutoplay &&
      inlinePreviewAllowed(
        userEnabled: get(mediaBarTrailerPreview),
        tier: resolveDevicePerformanceTier(),
      );

  /// Whether to pick an audio-description track where there is one: the
  /// household's own "Prefer audio description", or the Apple TV's Audio
  /// Descriptions setting ([SystemMediaPreferences.audioDescriptions], audit
  /// D4). Either one asking is enough; the system setting is never a second
  /// switch to find.
  bool resolvePreferAudioDescription() =>
      get(preferAudioDescription) || SystemMediaPreferences.audioDescriptions;

  AudioFallbackCodec resolveAudioFallbackCodec() => get(audioFallbackCodec);

  int resolveMaxAudioChannels() => get(maxAudioChannels);

  PosterSize resolveLibraryPosterSize() {
    if (containsPreference(libraryPosterSize, scopedOnly: true)) {
      return get(libraryPosterSize);
    }
    return get(posterSize);
  }

  PosterSize resolvePlaylistPosterSize() {
    if (containsPreference(playlistPosterSize, scopedOnly: true)) {
      return get(playlistPosterSize);
    }
    return get(posterSize);
  }

  /// The hardware audio capabilities last detected by the platform probe, or an
  /// optimistic (decode-everything / passthrough-nothing) profile when none has
  /// been detected. Mirrors how the playback backends build their profile.
  AudioCapabilityProfile get detectedAudioCapabilities =>
      PlatformDetection.hasAudioCapabilities
      ? AudioCapabilityProfile.fromMap(
          PlatformDetection.audioCapabilitiesSnapshot,
        )
      : const AudioCapabilityProfile.optimistic();

  // Mode-aware passthrough resolution. Disabled bitstreams nothing, auto
  // follows the detected hardware capability, and manual follows the stored
  // toggles. Callers may pass a profile they already built, and when omitted
  // the live detected profile is used.
  bool _resolvePassthrough(
    Preference<bool> pref,
    bool Function(AudioCapabilityProfile) capabilityOf,
    AudioCapabilityProfile? profile,
  ) {
    switch (get(audioPassthroughMode)) {
      case AudioPassthroughMode.disabled:
        return false;
      case AudioPassthroughMode.auto:
        return capabilityOf(profile ?? detectedAudioCapabilities);
      case AudioPassthroughMode.manual:
        return get(pref);
    }
  }

  bool resolveAc3PassthroughEnabled([AudioCapabilityProfile? profile]) =>
      _resolvePassthrough(
        ac3PassthroughEnabled,
        (p) => p.canPassthroughAc3,
        profile,
      );

  bool resolveEac3PassthroughEnabled([AudioCapabilityProfile? profile]) =>
      _resolvePassthrough(
        eac3PassthroughEnabled,
        (p) => p.canPassthroughEac3,
        profile,
      );

  bool resolveDtsCorePassthroughEnabled([AudioCapabilityProfile? profile]) =>
      _resolvePassthrough(
        dtsCorePassthroughEnabled,
        (p) => p.canPassthroughDts,
        profile,
      );

  /// DTS-HD rides on a DTS core stream, so bitstreaming it also requires the
  /// core toggle in manual mode (and core capability in auto).
  bool resolveDtsHdPassthroughEnabled([AudioCapabilityProfile? profile]) =>
      resolveDtsCorePassthroughEnabled(profile) &&
      _resolvePassthrough(
        dtsHdPassthroughEnabled,
        (p) => p.canPassthroughDtsHd,
        profile,
      );

  bool resolveTrueHdPassthroughEnabled([AudioCapabilityProfile? profile]) =>
      _resolvePassthrough(
        trueHdPassthroughEnabled,
        (p) => p.canPassthroughTrueHd,
        profile,
      );

  /// The effective passthrough codec set for the current mode, in wire form
  /// for the native player and the mpv spdif synthesis.
  Set<PassthroughCodec> resolvedPassthroughCodecs([
    AudioCapabilityProfile? profile,
  ]) {
    // Resolved once so the five resolvers below don't each rebuild it.
    final capabilities = profile ?? detectedAudioCapabilities;
    return <PassthroughCodec>{
      if (resolveAc3PassthroughEnabled(capabilities)) PassthroughCodec.ac3,
      if (resolveEac3PassthroughEnabled(capabilities)) PassthroughCodec.eac3,
      if (resolveDtsCorePassthroughEnabled(capabilities))
        PassthroughCodec.dtsCore,
      if (resolveDtsHdPassthroughEnabled(capabilities)) PassthroughCodec.dtsHd,
      if (resolveTrueHdPassthroughEnabled(capabilities))
        PassthroughCodec.trueHd,
    };
  }

  /// The five per-codec passthrough toggle preferences.
  static List<Preference<bool>> get passthroughTogglePreferences =>
      <Preference<bool>>[
        ac3PassthroughEnabled,
        eac3PassthroughEnabled,
        dtsCorePassthroughEnabled,
        dtsHdPassthroughEnabled,
        trueHdPassthroughEnabled,
      ];

  /// Switches the passthrough mode. Entering manual seeds any toggle that was
  /// never written from the detected capability, so the switches start out
  /// showing what the hardware can actually do instead of a wall of "off".
  Future<void> setAudioPassthroughMode(AudioPassthroughMode mode) async {
    await set(audioPassthroughMode, mode);
    if (mode == AudioPassthroughMode.manual) {
      await seedAbsentPassthroughToggles();
    }
  }

  /// Writes the detected capability into each toggle that has no stored value.
  /// Idempotent: existing values are never touched, so it is safe to run again
  /// after a late hardware probe.
  Future<void> seedAbsentPassthroughToggles() async {
    final profile = detectedAudioCapabilities;
    Future<void> seed(Preference<bool> pref, bool value) async {
      if (!containsPreference(pref)) await set(pref, value);
    }

    await seed(ac3PassthroughEnabled, profile.canPassthroughAc3);
    await seed(eac3PassthroughEnabled, profile.canPassthroughEac3);
    await seed(dtsCorePassthroughEnabled, profile.canPassthroughDts);
    await seed(dtsHdPassthroughEnabled, profile.canPassthroughDtsHd);
    await seed(trueHdPassthroughEnabled, profile.canPassthroughTrueHd);
  }

  /// Clears every per-codec passthrough toggle back to unwritten, so the next
  /// entry into manual mode reseeds them from detection.
  Future<void> clearPassthroughOverrides() async {
    for (final pref in passthroughTogglePreferences) {
      await removePreference(pref);
    }
  }

  void notifyPreferenceChanged() {
    notifyListeners();
  }

  bool _notificationsSuppressed = false;
  bool _notificationPending = false;

  @override
  void notifyListeners() {
    if (_notificationsSuppressed) {
      _notificationPending = true;
      return;
    }
    super.notifyListeners();
  }

  /// Runs [action] with listener notifications held back, then emits a single
  /// notification if any write fired during it. Lets the settings sync apply
  /// a whole profile without notifying every listener once per key.
  Future<T> batchNotifications<T>(Future<T> Function() action) async {
    if (_notificationsSuppressed) return action();
    _notificationsSuppressed = true;
    try {
      return await action();
    } finally {
      _notificationsSuppressed = false;
      if (_notificationPending) {
        _notificationPending = false;
        super.notifyListeners();
      }
    }
  }

  static String normalizeMediaBarMode(String? mode) {
    final normalized = (mode ?? '').trim().toLowerCase();
    if (mediaBarModeValues.contains(normalized)) {
      return normalized;
    }
    return mediaBarModeMoonfin;
  }

  static bool isMediaBarModeEnabled(String? mode) {
    return normalizeMediaBarMode(mode) != mediaBarModeOff;
  }

  /// Item types the media bar can show.
  ///
  /// Separate from where it draws items, which other clients call the source type. The two
  /// once shared a key, so a source of "library" could arrive here and sit in the picker as
  /// a value it never offered.
  static const mediaBarContentTypeBoth = 'both';
  static const mediaBarContentTypeMovies = 'movies';
  static const mediaBarContentTypeTvShows = 'tvshows';
  static const mediaBarContentTypeValues = <String>{
    mediaBarContentTypeBoth,
    mediaBarContentTypeMovies,
    mediaBarContentTypeTvShows,
  };

  static String normalizeMediaBarContentType(String? contentType) {
    final normalized = (contentType ?? '').trim().toLowerCase();
    if (mediaBarContentTypeValues.contains(normalized)) {
      return normalized;
    }
    return mediaBarContentTypeBoth;
  }

  static final posterSize = EnumPreference(
    key: 'poster_size',
    defaultValue: PosterSize.medium,
    values: PosterSize.values,
  );

  static final libraryPosterSize = EnumPreference(
    key: 'poster_size_library',
    defaultValue: PosterSize.medium,
    values: PosterSize.values,
  );

  static final playlistPosterSize = EnumPreference(
    key: 'poster_size_playlist',
    defaultValue: PosterSize.medium,
    values: PosterSize.values,
  );

  /// Grid or List for one screen ([ViewModeScreen]). The device copy of the
  /// choice; the server keeps the household's copy in the user's
  /// DisplayPreferences, read by `ScreenViewModes`. Per server and user.
  static EnumPreference<LibraryViewMode> viewMode(ViewModeScreen screen) =>
      EnumPreference(
        key: 'view_mode_${screen.name}',
        defaultValue: LibraryViewMode.grid,
        values: LibraryViewMode.values,
      );

  /// When this device last changed each screen's Grid/List and List
  /// arrangement, or adopted it from the server, as JSON {slot: epoch ms}.
  /// Per server and user. Owned by lib/data/services/screen_view_modes.dart.
  static final viewModeStamps = Preference<String>(
    key: 'view_mode_stamps',
    defaultValue: '',
  );

  /// How a screen's List view is sorted, filtered and grouped, as one
  /// encoded string (`RecordingsArrangement.encode`). Empty is the screen's
  /// standard arrangement. Per server and user; the server copy lives beside
  /// [viewMode]'s in the user's DisplayPreferences (`ScreenViewModes`).
  static Preference<String> viewArrangement(ViewModeScreen screen) =>
      Preference<String>(
        key: 'view_arrange_${screen.name}',
        defaultValue: '',
      );

  static final homeRowsStyle = EnumPreference(
    key: 'pref_home_rows_style',
    defaultValue: PlatformDetection.useMobileUi
        ? HomeRowsStyle.v1
        : HomeRowsStyle.v2,
    values: HomeRowsStyle.values,
  );

  static final fullScreenRows = Preference(
    key: 'pref_home_rows_fullscreen',
    defaultValue: false,
  );

  static final modernHomeRowsPadding = Preference<int>(
    key: 'pref_modern_home_rows_padding',
    defaultValue: 460,
  );

  static final classicHomeRowsPadding = Preference<int>(
    key: 'pref_classic_home_rows_padding',
    defaultValue: 30,
  );

  /// How far a mouse wheel notch scrolls, as a percentage of what the platform
  /// reports.
  static final desktopScrollSensitivity = Preference(
    key: 'pref_desktop_scroll_sensitivity',
    defaultValue: 100,
  );

  /// Synced as Moonbase's `desktopUiScale`. A stored or synced `small` is
  /// the step before 2026-11-08 and reads as today's Medium, the same size
  /// (DesktopUiScale.legacyStoredNames).
  static final desktopUiScale = EnumPreference(
    key: 'pref_desktop_ui_scale',
    defaultValue: DesktopUiScale.medium,
    values: DesktopUiScale.values,
    legacyNames: DesktopUiScale.legacyStoredNames,
  );

  static final cardFocusExpansion = Preference(
    key: 'pref_card_focus_expansion',
    defaultValue: true,
  );

  static final backdropEnabled = Preference(
    key: 'pref_show_backdrop',
    defaultValue: true,
  );

  /// Plays retro games through the native libretro backend instead of the
  /// EmulatorJS WebView, on platforms that have both. Deliberately not synced:
  /// the right backend is a per-device choice.
  static final useNativeEmulator = Preference(
    key: 'pref_use_native_emulator',
    defaultValue: true,
  );

  static final seriesThumbnailsEnabled = Preference(
    key: 'pref_enable_series_thumbnails',
    defaultValue: false,
  );

  static final mediaTypeBadgeBehavior = EnumPreference(
    key: 'pref_media_type_badge_behavior',
    defaultValue: MediaTypeBadgeBehavior.always,
    values: MediaTypeBadgeBehavior.values,
  );

  static final homeRowInfoOverlay = Preference(
    key: 'pref_home_row_info_overlay',
    defaultValue: PlatformDetection.isTV,
  );

  static final favoritesViewStyle = EnumPreference(
    key: 'pref_favorites_view_style',
    defaultValue: FavoritesViewStyle.home,
    values: FavoritesViewStyle.values,
  );

  static final displayFavoritesRows = Preference(
    key: 'pref_display_favorites_rows',
    defaultValue: false,
  );

  static final displayCollectionsRows = Preference(
    key: 'pref_display_collections_rows',
    defaultValue: false,
  );

  static final displayGenresRows = Preference(
    key: 'pref_display_genres_rows',
    defaultValue: false,
  );

  static final displayStudiosRows = Preference(
    key: 'pref_display_studios_rows',
    defaultValue: false,
  );

  static final displayPlaylistsRows = Preference(
    key: 'pref_display_playlists_rows',
    defaultValue: false,
  );

  static final displayAudioRows = Preference(
    key: 'pref_display_audio_rows',
    defaultValue: false,
  );

  static final displaySinceYouWatchedRows = Preference(
    key: 'pref_display_since_you_watched_rows',
    defaultValue: true,
  );

  static final sinceYouWatched1Enabled = Preference(
    key: 'since_you_watched_1_enabled',
    defaultValue: false,
  );

  static final sinceYouWatched2Enabled = Preference(
    key: 'since_you_watched_2_enabled',
    defaultValue: false,
  );

  static final sinceYouWatched3Enabled = Preference(
    key: 'since_you_watched_3_enabled',
    defaultValue: false,
  );

  static final sinceYouWatched4Enabled = Preference(
    key: 'since_you_watched_4_enabled',
    defaultValue: false,
  );

  static final sinceYouWatched5Enabled = Preference(
    key: 'since_you_watched_5_enabled',
    defaultValue: false,
  );

  static final sinceYouWatchedSource = EnumPreference(
    key: 'pref_since_you_watched_source',
    defaultValue: SinceYouWatchedSource.local,
    values: SinceYouWatchedSource.values,
  );

  static final sinceYouWatchedSourceType = EnumPreference(
    key: 'pref_since_you_watched_source_type',
    defaultValue: SinceYouWatchedSourceType.movies,
    values: SinceYouWatchedSourceType.values,
  );

  static final sinceYouWatchedSourceItem = EnumPreference(
    key: 'pref_since_you_watched_source_item',
    defaultValue: SinceYouWatchedSourceItem.recentlyWatched,
    values: SinceYouWatchedSourceItem.values,
  );

  static final sinceYouWatchedNumRows = EnumPreference(
    key: 'pref_since_you_watched_num_rows',
    defaultValue: SinceYouWatchedNumRows.one,
    values: SinceYouWatchedNumRows.values,
  );

  static final sinceYouWatchedIncludeWatched = Preference(
    key: 'pref_since_you_watched_include_watched',
    defaultValue: false,
  );

  static final displayRewatchRow = Preference(
    key: 'pref_display_rewatch_row',
    defaultValue: true,
  );

  static final rewatchSortBy = EnumPreference(
    key: 'pref_rewatch_sort_by',
    defaultValue: RewatchSortBy.recentlyWatched,
    values: RewatchSortBy.values,
  );

  static final rewatchIncludeMovies = Preference(
    key: 'pref_rewatch_include_movies',
    defaultValue: true,
  );

  static final rewatchIncludeShows = Preference(
    key: 'pref_rewatch_include_shows',
    defaultValue: true,
  );

  static final rewatchIncludeCollections = Preference(
    key: 'pref_rewatch_include_collections',
    defaultValue: true,
  );
  static final favoritesRowSortBy = EnumPreference(
    key: 'pref_favorites_row_sort_by',
    defaultValue: LibrarySortBy.name,
    values: LibrarySortBy.values,
  );

  static final favoritesRowSortOrder = EnumPreference(
    key: 'pref_favorites_row_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final collectionsRowSortBy = EnumPreference(
    key: 'pref_collections_row_sort_by',
    defaultValue: LibrarySortBy.playlistOrder,
    values: LibrarySortBy.values,
  );

  static final collectionsRowSortOrder = EnumPreference(
    key: 'pref_collections_row_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final collectionsRowShowEpisodes = Preference(
    key: 'pref_collections_row_show_episodes',
    defaultValue: false,
  );

  static final genresRowSortBy = EnumPreference(
    key: 'pref_genres_row_sort_by',
    defaultValue: LibrarySortBy.name,
    values: LibrarySortBy.values,
  );

  static final genresRowSortOrder = EnumPreference(
    key: 'pref_genres_row_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final playlistsRowSortBy = EnumPreference(
    key: 'pref_playlists_row_sort_by',
    defaultValue: LibrarySortBy.playlistOrder,
    values: LibrarySortBy.values,
  );

  static final playlistsRowSortOrder = EnumPreference(
    key: 'pref_playlists_row_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final playlistsRowShowEpisodes = Preference(
    key: 'pref_playlists_row_show_episodes',
    defaultValue: false,
  );

  static final audioRowsSortBy = EnumPreference(
    key: 'pref_audio_rows_sort_by',
    defaultValue: LibrarySortBy.name,
    values: LibrarySortBy.values,
  );

  static final audioRowsSortOrder = EnumPreference(
    key: 'pref_audio_rows_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final studiosRowSortBy = EnumPreference(
    key: 'pref_studios_row_sort_by',
    defaultValue: LibrarySortBy.name,
    values: LibrarySortBy.values,
  );

  static final studiosRowSortOrder = EnumPreference(
    key: 'pref_studios_row_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final studiosRowSelectedIds = Preference<String>(
    key: 'pref_studios_row_selected_ids',
    defaultValue: '',
  );

  static final genresRowItemFilter = EnumPreference(
    key: 'pref_genres_row_item_filter',
    defaultValue: GenresRowItemFilter.both,
    values: GenresRowItemFilter.values,
  );

  static final watchedIndicatorBehavior = EnumPreference(
    key: 'pref_watched_indicator_behavior',
    defaultValue: WatchedIndicatorBehavior.always,
    values: WatchedIndicatorBehavior.values,
  );

  static final mergeContinueWatchingNextUp = Preference(
    key: 'pref_merge_continue_watching_next_up',
    defaultValue: true,
  );

  // Zero means no limit. The 365 days match what the other Moonfin clients and
  // Jellyfin's own web client already default to.
  static final nextUpMaxDays = Preference(
    key: 'pref_next_up_max_days',
    defaultValue: 365,
  );

  static final focusColor = EnumPreference(
    key: 'focus_color',
    defaultValue: AppTheme.white,
    values: AppTheme.values,
  );

  /// Whether a focus outline is drawn on top of the tvOS lift.
  ///
  /// Defaults to [FocusOutlineMode.always] (the owner, 2026-09-24: "Focus Outline
  /// default = Always"). It was [FocusOutlineMode.auto], "no outline unless an
  /// accessibility switch asks for one", which on a stock Apple TV meant the
  /// lift alone carried focus. tvOS's own Focus Style setting is not readable
  /// by apps, so this is the household's switch.
  ///
  /// Only the default changed. The value lives on the device (not a synced
  /// field, not per server), and a stored choice is read back as it was set:
  /// a television where somebody picked Automatic or Never keeps it. One where
  /// nobody ever touched the setting has no stored value and reads the new
  /// default, so it shows the outline from the first launch of this build.
  static final focusOutline = EnumPreference(
    key: 'pref_focus_outline',
    defaultValue: FocusOutlineMode.always,
    values: FocusOutlineMode.values,
  );

  static final preferSystemImeKeyboard = Preference(
    key: 'pref_prefer_system_ime_keyboard',
    defaultValue:
        PlatformDetection.useMobileUi ||
        PlatformDetection.isDesktop ||
        PlatformDetection.isAppleTV,
  );

  /// Whether a game controller drives the app UI. Off by default. Games take
  /// the pad for themselves either way. Belongs to the device rather than the
  /// account, like [useExternalPlayer], so it's neither synced nor stored per
  /// server.
  // Default flipped to true on 2026-09-12. It was false, which meant a connected
  // controller could not move focus until somebody found the switch, and on the tvOS
  // simulator it also swallowed keyboard input the moment you entered the app: the
  // home screen responded and nothing inside it did, which reads as a broken app.
  //
  // Safe because gameplay does not depend on this. AppleTvGameInputViewController is
  // its own GCEventViewController laid over the Flutter view while a game runs, and it
  // sets controllerUserInteractionEnabled = false for itself, so controller input still
  // reaches the core rather than the focus engine.
  //
  // Costs nothing to a household with no controller: the Siri Remote is not a game
  // controller to tvOS and behaves identically either way.
  static final gamepadNavigationEnabled = Preference(
    key: 'pref_gamepad_navigation_enabled',
    defaultValue: true,
  );

  static final visualTheme = EnumPreference(
    key: 'app_theme_id',
    defaultValue: PlatformDetection.isApple || PlatformDetection.isAppleTV
        ? VisualThemeId.glass
        : VisualThemeId.moonfin,
    values: VisualThemeId.values,
  );

  static final interfaceStyle = EnumPreference(
    key: 'pref_interface_style',
    defaultValue: InterfaceStyle.automatic,
    values: InterfaceStyle.values,
  );

  static final interfaceLayout = EnumPreference(
    key: 'pref_interface_layout',
    defaultValue: InterfaceLayout.automatic,
    values: InterfaceLayout.values,
  );

  static final glassQuality = EnumPreference(
    key: 'pref_glass_quality',
    defaultValue: GlassQualityMode.auto,
    values: GlassQualityMode.values,
  );

  /// How much this device is asked to spend on decoded images and inline
  /// video. Auto on every platform: the variation belongs in the resolver, not
  /// in the default. Deliberately neither scoped nor synced, because it is a
  /// fact about this device rather than about the account, and because the
  /// tier has to resolve before sign-in makes a scoped key readable.
  static final performanceMode = EnumPreference(
    key: 'pref_performance_mode',
    defaultValue: DevicePerformanceMode.auto,
    values: DevicePerformanceMode.values,
  );

  /// Deepens chrome toward pure black and enriches artwork, on top of the
  /// selected theme. Off by default so no existing install changes look.
  static final oledMode = EnumPreference(
    key: 'pref_oled_mode',
    defaultValue: OledMode.off,
    values: OledMode.values,
  );

  /// "OLED protection": a slow shift of 1 to 3 px, every couple of minutes,
  /// of whatever the app keeps on the screen for a long time (every page,
  /// and over a picture the drawer, the lips, the Calm mark, the skip card,
  /// the messages and alerts; the guide; the screensaver's words). Since
  /// 2026-12-10 also the house's own still channels (Ship Watch, Plane Watch,
  /// Space Watch), which drift in their frame, and the dimming of what nobody
  /// has touched for long (`OledRest`). ON by default:
  /// the owner, 2026-09-27, "the household has OLED TVs; the shift is invisible in
  /// use". THIS DEVICE ONLY (2026-10-11, .spec/SETTINGS-SYNC-2026-10-11.md):
  /// it belongs to the panel this box drives, and the Moonbase plugin never
  /// stored it anyway. See `lib/ui/widgets/oled/oled_shift.dart`.
  static final oledProtection = Preference(
    key: 'pref_oled_protection',
    defaultValue: true,
  );

  /// Settled quality of the adaptive glass renderer from the last session.
  /// Seeds GlassAdaptiveScope's initialQuality so repeat launches skip the
  /// warm-up benchmark. [GlassSettledQuality.unset] means benchmark again.
  static final glassSettledQuality = EnumPreference(
    key: 'pref_glass_settled_quality',
    defaultValue: GlassSettledQuality.unset,
    values: GlassSettledQuality.values,
  );

  /// Structural style for the media detail screen. Stored per server and user,
  /// because it syncs to that server's profile.
  static final detailScreenStyle = EnumPreference(
    key: 'pref_detail_screen_style',
    defaultValue: DetailScreenStyle.modern,
    values: DetailScreenStyle.values,
  );

  /// When on, the modern detail tabs behave like the search tabs: the first
  /// tab starts expanded and moving focus across tabs shows their content
  /// without pressing select. When off, tabs start collapsed on TV and each
  /// one is opened/closed by pressing it. Stored per server like [detailScreenStyle].
  static final detailExpandedTabs = Preference(
    key: 'pref_detail_expanded_tabs',
    defaultValue: true,
  );

  /// When on, the modern detail screen shows codec and stream technical details. Stored per
  /// server like [detailScreenStyle].
  static final detailShowTechnicalDetails = Preference(
    key: 'pref_detail_show_technical_details',
    defaultValue: false,
  );

  /// When on, the details screen hands remote trailers to the system, the
  /// YouTube app on TV or the browser elsewhere, instead of the in-app
  /// player. Local trailers are server files only this app can stream, so
  /// they always play in-app. Stored per server like [detailScreenStyle].
  static final detailTrailersExternal = Preference(
    key: 'pref_detail_trailers_external',
    defaultValue: false,
  );

  /// When on, media description paragraph on the details page is hidden.
  static final hideDetailsMediaDescription = Preference(
    key: 'pref_hide_details_media_description',
    defaultValue: false,
  );

  /// When on, thumbnails on Classic details page are replaced with series thumbnail.
  static final detailUseSeriesThumbnails = Preference(
    key: 'pref_detail_use_series_thumbnails',
    defaultValue: false,
  );

  /// When on, media description paragraph on the Home screen is hidden.
  static final hideHomeMediaDescription = Preference(
    key: 'pref_hide_home_media_description',
    defaultValue: false,
  );

  /// Home's "Tonight for you" line (lib/ui/screens/home/tonight_line.dart;
  /// .spec/HOME-REDESIGN-2026-10-24.md section 3.3): one sentence at the top
  /// of Home with tonight's game, new recordings, the newest arrival and
  /// what is recording. Off by default: a proposal the owner has not seen yet,
  /// and it costs a line of height on the television. Kept on this device
  /// only, not synced with the server's settings.
  static final homeTonightLine = Preference(
    key: 'pref_home_tonight_line',
    defaultValue: false,
  );

  /// Algorithm source for the similar items recommendation system. Stored per server and
  /// user, because it syncs to that server's profile.
  static final recommendationSystemSource = EnumPreference(
    key: 'pref_recommendation_system_source',
    defaultValue: RecommendationSystemSource.local,
    values: RecommendationSystemSource.values,
  );

  /// Apply parental rating ceiling to Moonfin Recommends suggestions.
  static final recommendationsApplyParentalRatingCap = Preference(
    key: 'pref_recommendations_apply_parental_rating_cap',
    defaultValue: true,
  );

  /// Default mobile view for the Live TV guide (Now/Next list vs compact grid).
  static final epgMobileView = EnumPreference(
    key: 'pref_epg_mobile_view',
    defaultValue: EpgMobileView.list,
    values: EpgMobileView.values,
  );

  /// Optional id of a plugin-supplied custom theme. When non-empty and the id
  /// resolves to a registered custom theme, it overrides [visualTheme].
  /// Empty string means "use the built-in [visualTheme] selection".
  static final customThemeId = Preference(
    key: 'pref_custom_theme_id',
    defaultValue: '',
  );

  static final showClock = Preference(
    key: 'pref_show_clock',
    defaultValue: true,
  );

  static final use24HourClock = Preference(
    key: 'pref_use_24_hour_clock',
    defaultValue: false,
  );

  // Opt-in: trust self-signed / private-CA TLS certificates. Off by default so
  // certificate validation stays on for everyone who doesn't need it.
  static final allowSelfSignedCerts = Preference(
    key: 'pref_allow_self_signed_certs',
    defaultValue: false,
  );

  // Off by default: the default pill is Home, Guide, Live TV, Recordings,
  // Search, Library (the owner, 2026-11-14), and everything else is turned on by
  // the viewer in Settings > Navigation. See NavEntry in nav_entries.dart.
  static final showShuffleButton = Preference(
    key: 'pref_show_shuffle_button',
    defaultValue: false,
  );

  static final showGenresButton = Preference(
    key: 'pref_show_genres_button',
    defaultValue: false,
  );

  static final showFavoritesButton = Preference(
    key: 'pref_show_favorites_button',
    defaultValue: false,
  );

  static final showAlphabeticalFilters = Preference(
    key: 'pref_show_alphabetical_filters',
    defaultValue: false,
  );

  static final showSyncPlayButton = Preference(
    key: 'pref_show_syncplay_button',
    defaultValue: false,
  );

  /// House sync's "Sync screens" button in the playback drawer (the owner
  /// 2026-11-26; lib/house_sync). On unless the person turns it off; drawn
  /// only where the server has house sync.
  static final showHouseSyncButton = Preference(
    key: 'pref_show_house_sync_button',
    defaultValue: true,
  );

  static final showLibrariesInToolbar = Preference(
    key: 'pref_show_libraries_in_toolbar',
    defaultValue: true,
  );

  static final navbarAlwaysExpanded = Preference(
    key: 'pref_navbar_always_expanded',
    defaultValue: false,
  );

  // Off by default: the default pill is Home, Guide, Live TV, Recordings,
  // Search, Library (the owner, 2026-11-14), and everything else is turned on by
  // the viewer in Settings > Navigation. See NavEntry in nav_entries.dart.
  static final showSeerrButton = Preference(
    key: 'pref_show_seerr_button',
    defaultValue: false,
  );

  /// Off by default. An admin who wants it on for everyone can set it in the
  /// Moonbase default settings.
  static final showServerMessagesButton = Preference(
    key: 'pref_show_server_messages_button',
    defaultValue: false,
  );

  // --- Live TV entries in the primary nav ---
  // These three were added to the toolbar / sidebar / bottom bar with no
  // preference at all, gated only on the server having a live TV library, so
  // they could not be hidden the way every neighbouring entry can (the owner,
  // 2026-09-07). They follow the same shape as the buttons above: a plain bool,
  // scoped per server+user. Live TV is synced by Moonbase; Moonbase's schema
  // has no Recordings or Guide key, so those two follow the person through
  // DisplayPreferences instead (person_settings_sync.dart, 2026-10-11).
  //
  // The capability gate stays in ADDITION to these: `_hasLiveTv` in each nav
  // widget still has the final say, so switching one on can never put a dead
  // button on a server that serves no live TV.

  static final showLiveTvButton = Preference(
    key: 'pref_show_live_tv_button',
    defaultValue: true,
  );

  static final showLiveTvRecordingsButton = Preference(
    key: 'pref_show_live_tv_recordings_button',
    defaultValue: true,
  );

  /// On by default, second in the pill after Home (the owner, 2026-11-14: "home,
  /// guide, live tv, recordings, search, library"). It was off before that,
  /// as Live TV opens the guide when nothing has been tuned yet.
  static final showLiveTvGuideButton = Preference(
    key: 'pref_show_live_tv_guide_button',
    defaultValue: true,
  );

  static final adminDrawerOrder = Preference(
    key: 'pref_admin_drawer_order',
    defaultValue: '',
  );

  /// The order of the arrangeable primary nav entries, as their ids joined
  /// with commas. Empty means "the order this build ships with".
  ///
  /// Same shape as [adminDrawerOrder] and the `detailButtonOrder*` trio: the
  /// stored list is merged against the defaults rather than replacing them, so
  /// an id this build no longer knows is skipped and an entry added since the
  /// viewer last arranged this still appears. See `orderedNavEntries` in
  /// `lib/ui/navigation/nav_entries.dart`, which is the only thing that reads
  /// it.
  ///
  /// One value, not one per device. The order is the same wherever the nav is
  /// drawn (top bar, left sidebar, bottom bar), which is the whole point: the
  /// per-entry visibility switches beside it are single as well, and a viewer
  /// who arranges the nav on a phone means the TV too.
  ///
  /// On the server it is one value for every device of the profile
  /// (`all.navbarOrder` in DisplayPreferences, person_settings_sync.dart).
  static final navbarOrder = Preference(
    key: 'pref_navbar_order',
    defaultValue: '',
  );

  static final navbarPosition = EnumPreference(
    key: 'pref_navbar_position',
    defaultValue: NavbarPosition.top,
    values: NavbarPosition.values,
  );

  static final shuffleContentType = Preference(
    key: 'pref_shuffle_content_type',
    defaultValue: 'both',
  );
  static final clockBehavior = EnumPreference(
    key: 'pref_clock_behavior',
    defaultValue: ClockBehavior.always,
    values: ClockBehavior.values,
  );
  static final enableMultiServerLibraries = Preference(
    key: 'enable_multi_server_libraries',
    defaultValue: false,
  );
  static final mergeRecentRowsByType = Preference(
    key: 'pref_merge_recent_rows_by_type',
    defaultValue: false,
  );

  static final diagnosticLoggingEnabled = Preference(
    key: 'pref_diagnostic_logging_enabled',
    defaultValue: false,
  );

  /// Gates uploading crash reports to the server. Capture itself always runs
  /// and stays on the device.
  static final crashReportsEnabled = Preference(
    key: 'pref_crash_reports_enabled',
    defaultValue: true,
  );

  static final enableFolderView = Preference(
    key: 'enable_folder_view',
    defaultValue: false,
  );

  /// The Movies (and Shows) grid draws a film collection as one card (the owner,
  /// 2026-10-24, D21 option (c): "let the Movies page group by set"). On by
  /// default, as both houses' Jellyfin has "Group movies into collections"
  /// on for every profile; a profile that set it here keeps its own value
  /// (synced, synced_fields.dart).
  static final groupItemsIntoCollections = Preference(
    key: 'pref_group_items_into_collections',
    defaultValue: true,
  );

  static final playlistsGroupByType = Preference(
    key: 'pref_playlists_group_by_type',
    defaultValue: true,
  );

  static final showMediaDetailsOnLibraryPage = Preference(
    key: 'pref_show_media_details_on_library_page',
    defaultValue: true,
  );

  static final useDetailedSubHeadings = Preference(
    key: 'pref_use_detailed_sub_headings',
    defaultValue: true,
  );

  static final hideBackdropsInLibraries = Preference(
    key: 'pref_hide_backdrops_in_libraries',
    defaultValue: false,
  );
  /// LEGACY, read only by the one-time move to [videoQuality]
  /// (`_migrateToPictureQuality`). No screen shows it, nothing syncs it and
  /// no device profile reads it any more (the owner 2026-10-31: one quality
  /// control). The profiles carry [streamingCeilingMbps].
  static final maxBitrate = Preference(
    key: 'pref_max_bitrate',
    defaultValue: '120',
  );

  /// The ceiling every device profile carries: the old max-bitrate
  /// setting's default. Picture quality ([videoQuality]) caps below it.
  static const int streamingCeilingMbps = 120;

  /// Picture quality on THIS device (not synced: a phone away from home and
  /// a TV at home want different answers). Automatic by default
  /// (adaptive_quality.dart, the owner 2026-10-31).
  static final videoQuality = EnumPreference(
    key: 'pref_video_quality',
    defaultValue: VideoQuality.automatic,
    values: VideoQuality.values,
  );

  /// LEGACY, like [maxBitrate]: read only by `_migrateToPictureQuality`.
  static final maxVideoResolution = EnumPreference(
    key: 'pref_max_video_resolution',
    defaultValue: MaxVideoResolution.auto,
    values: MaxVideoResolution.values,
  );

  static final mediaQueuingEnabled = Preference(
    key: 'pref_enable_tv_queuing',
    defaultValue: true,
  );

  static final autoplayNextEpisode = Preference(
    key: 'pref_autoplay_next_episode',
    defaultValue: true,
  );

  static final nextUpBehavior = EnumPreference(
    key: 'next_up_behavior',
    defaultValue: NextUpBehavior.extended,
    values: NextUpBehavior.values,
  );

  static final nextUpTimeout = Preference(
    key: 'next_up_timeout',
    defaultValue: 7000,
  );

  static final resumeSubtractDuration = Preference(
    key: 'pref_resume_preroll',
    defaultValue: '0',
  );

  static final cinemaModeEnabled = Preference(
    key: 'pref_enable_cinema_mode',
    defaultValue: true,
  );

  /// Off by default, because a preroll before every episode of a binge wears
  /// thin much faster than one before a film.
  static final cinemaModeEpisodesEnabled = Preference(
    key: 'pref_enable_cinema_mode_episodes',
    defaultValue: false,
  );

  static final stillWatchingBehavior = EnumPreference(
    key: 'enable_still_watching',
    defaultValue: StillWatchingBehavior.disabled,
    values: StillWatchingBehavior.values,
  );

  static final screensaverEnabled = Preference(
    key: 'pref_screensaver_enabled',
    defaultValue: true,
  );

  static final screensaverMode = EnumPreference(
    key: 'pref_screensaver_mode',
    defaultValue: ScreensaverMode.library,
    values: ScreensaverMode.values,
  );

  static final screensaverTimeout = EnumPreference(
    key: 'pref_screensaver_timeout',
    defaultValue: ScreensaverTimeout.m5,
    values: ScreensaverTimeout.values,
  );

  static final screensaverDimming = Preference(
    key: 'pref_screensaver_dimming',
    defaultValue: 0,
  );

  static final screensaverClockMode = EnumPreference(
    key: 'pref_screensaver_clock_mode',
    defaultValue: ScreensaverClockMode.off,
    values: ScreensaverClockMode.values,
  );

  static final screensaverMaxAgeRating = Preference(
    key: 'pref_screensaver_max_age_rating',
    defaultValue: 'any',
  );

  static final screensaverRequireRating = Preference(
    key: 'pref_screensaver_require_rating',
    defaultValue: false,
  );

  static final useExternalPlayer = Preference(
    key: 'external_player',
    defaultValue: false,
  );

  static final externalPlayerComponentName = Preference(
    key: 'external_player_component',
    defaultValue: '',
  );

  static final refreshRateSwitchingBehavior = EnumPreference(
    key: 'refresh_rate_switching_behavior',
    defaultValue: RefreshRateSwitchingBehavior.disabled,
    values: RefreshRateSwitchingBehavior.values,
  );

  static final autoHdrSwitchingBehavior = EnumPreference(
    key: 'auto_hdr_switching_behavior',
    defaultValue: AutoHdrSwitchingBehavior.disabled,
    values: AutoHdrSwitchingBehavior.values,
  );

  /// Sends HDR video to the display untouched, by giving mpv its own D3D11
  /// window instead of the shared 8-bit texture. Windows only, and only
  /// engaged when the display is already in HDR mode and the content is HDR.
  static final nativeHdrOutput = Preference(
    key: 'native_hdr_output',
    defaultValue: false,
  );

  static final preferExoPlayerFfmpeg = Preference(
    key: 'exoplayer_prefer_ffmpeg',
    defaultValue: !(PlatformDetection.isAndroid && PlatformDetection.isTV),
  );

  static final media3SkipSilence = Preference(
    key: 'media3_skip_silence',
    defaultValue: false,
  );

  static final media3TunnelingDisabled = Preference(
    key: 'media3_tunneling_disabled',
    defaultValue: true,
  );

  static final media3MapDolbyVisionProfile7ToHevc = Preference(
    key: 'media3_map_dolby_vision_profile7_to_hevc',
    defaultValue: false,
  );

  static final media3AllowExternalAudioEffects = Preference(
    key: 'media3_allow_external_audio_effects',
    defaultValue: true,
  );

  static final tunnelingFallbackDisabled = Preference(
    key: 'tunneling_fallback_disabled',
    defaultValue: false,
  );

  static final playerZoomMode = EnumPreference(
    key: 'player_zoom_mode',
    defaultValue: ZoomMode.fit,
    values: ZoomMode.values,
  );

  /// "Sharper picture" on Apple TV (tvOS 27 plan E2). Kept local rather
  /// than synced to the server on purpose: the Off position exists for a box
  /// that does not keep up, and that is a property of the box, not of the
  /// household. Default Automatic (the owner, 2026-09-24: "Use the sharper picture
  /// whenever we can").
  static final sharperPictureMode = EnumPreference(
    key: 'sharper_picture_mode',
    defaultValue: SharperPictureMode.automatic,
    values: SharperPictureMode.values,
  );

  static final desktopScrollWheelAction = EnumPreference(
    key: 'desktop_scroll_wheel_action',
    defaultValue: DesktopScrollWheelAction.volume,
    values: DesktopScrollWheelAction.values,
  );

  static final trickPlayMode = EnumPreference(
    key: 'trickplay_mode',
    defaultValue: TrickplayMode.single,
    values: TrickplayMode.values,
  );

  static final trickPlayPreviewScalePercent = Preference<int>(
    key: 'trickplay_preview_scale_percent',
    defaultValue: 30,
  );

  static final trickPlayVerticalPositionPercent = Preference<int>(
    key: 'trickplay_vertical_position_percent',
    defaultValue: 0,
  );

  static final trickPlayFollowScrubPosition = Preference<bool>(
    key: 'trickplay_follow_scrub_position',
    defaultValue: true,
  );

  /// "Picture while scanning" -- whether the still a held rewind or fast
  /// forward shows rides the timeline as a thumbnail or covers the screen.
  ///
  /// Sits with the three above deliberately. Those three size and place the
  /// thumbnail, and they go on doing exactly that while this is
  /// [ScanPicture.tile], which is why tile is the default: nobody who has
  /// never opened the setting sees any change. [ScanPicture.fullScreen] is
  /// for the viewer sitting far enough back that a thumbnail is not a
  /// picture, which is the household this fork is maintained for, and it is
  /// the one case where the three above stop applying because there is no
  /// tile left to size.
  ///
  /// Apple TV only in practice: the other player draws its previews from
  /// Jellyfin's trickplay tiles and has [trickPlayMode] for the same choice.
  static final scanPicture = EnumPreference(
    key: 'scan_picture',
    defaultValue: ScanPicture.tile,
    values: ScanPicture.values,
  );

  // Defaults chosen so the overlay looks unchanged for anyone who never opens
  // the setting.
  static final playbackTimeAboveLeft = EnumPreference(
    key: 'playback_time_above_left',
    defaultValue: PlaybackTimeSlot.none,
    values: PlaybackTimeSlot.values,
  );

  static final playbackTimeAboveCenter = EnumPreference(
    key: 'playback_time_above_center',
    defaultValue: PlaybackTimeSlot.none,
    values: PlaybackTimeSlot.values,
  );

  static final playbackTimeAboveRight = EnumPreference(
    key: 'playback_time_above_right',
    defaultValue: PlaybackTimeSlot.endsAt,
    values: PlaybackTimeSlot.values,
  );

  static final playbackTimeBelowLeft = EnumPreference(
    key: 'playback_time_below_left',
    defaultValue: PlaybackTimeSlot.elapsed,
    values: PlaybackTimeSlot.values,
  );

  static final playbackTimeBelowCenter = EnumPreference(
    key: 'playback_time_below_center',
    defaultValue: PlaybackTimeSlot.none,
    values: PlaybackTimeSlot.values,
  );

  static final playbackTimeBelowRight = EnumPreference(
    key: 'playback_time_below_right',
    defaultValue: PlaybackTimeSlot.totalDuration,
    values: PlaybackTimeSlot.values,
  );

  /// The music player has one label rather than six slots, so it picks a mode.
  static final musicPlaybackTimeDisplay = EnumPreference(
    key: 'music_playback_time_display',
    defaultValue: PlaybackTimeDisplay.totalDuration,
    values: PlaybackTimeDisplay.values,
  );

  static final pgsDirectPlay = Preference(
    key: 'pgs_enabled',
    defaultValue: true,
  );

  static final assDirectPlay = Preference(
    key: 'ass_enabled',
    defaultValue: true,
  );

  static final videoStartDelay = Preference(
    key: 'video_start_delay',
    defaultValue: 0,
  );
  static final audioFallbackCodec = EnumPreference(
    key: 'audio_fallback_codec',
    defaultValue: AudioFallbackCodec.auto,
    values: AudioFallbackCodec.values,
  );

  static final audioPassthroughMode = EnumPreference(
    key: 'pref_audio_passthrough_mode',
    defaultValue: AudioPassthroughMode.auto,
    values: AudioPassthroughMode.values,
  );

  static final downmixToStereo = Preference(
    key: 'pref_downmix_to_stereo',
    defaultValue: false,
  );

  /// One-time flag: the old preset, output mode, and variant toggles have been
  /// folded into [audioPassthroughMode], [downmixToStereo], and the five base
  /// toggles.
  static final audioModeMigrated = Preference(
    key: 'pref_audio_passthrough_mode_migrated_v1',
    defaultValue: false,
  );

  static final maxAudioChannels = Preference<int>(
    key: 'pref_max_audio_channels',
    defaultValue: 0,
  );

  static final ac3PassthroughEnabled = Preference(
    key: 'pref_passthrough_ac3',
    defaultValue: false,
  );

  static final eac3PassthroughEnabled = Preference(
    key: 'pref_passthrough_eac3',
    defaultValue: false,
  );

  static final dtsCorePassthroughEnabled = Preference(
    key: 'pref_passthrough_dts_core',
    defaultValue: false,
  );

  static final dtsHdPassthroughEnabled = Preference(
    key: 'pref_passthrough_dts_hd',
    defaultValue: false,
  );

  static final trueHdPassthroughEnabled = Preference(
    key: 'pref_passthrough_truehd',
    defaultValue: false,
  );

  static final audioNightMode = Preference(
    key: 'audio_night_mode',
    defaultValue: false,
  );

  static final customMpvConfEnabled = Preference(
    key: 'custom_mpv_conf_enabled',
    defaultValue: false,
  );

  static final customMpvConfPath = Preference(
    key: 'custom_mpv_conf_path',
    defaultValue: '',
  );

  static final customMpvConfUnsafeAdvanced = Preference(
    key: 'custom_mpv_conf_unsafe_advanced',
    defaultValue: false,
  );

  static final hardwareDecoding = Preference(
    key: 'hardware_decoding',
    defaultValue: PlatformDetection.isAndroid || PlatformDetection.isIOS,
  );

  static final playbackEnginePreference = EnumPreference(
    key: 'playback_engine_preference',
    defaultValue: PlatformDetection.isAndroid
        ? PlaybackEnginePreference.media3
        : PlaybackEnginePreference.mpv,
    values: PlaybackEnginePreference.values,
  );

  static final dolbyVisionFallbackBehavior = EnumPreference(
    key: 'dolby_vision_fallback_behavior',
    defaultValue: DolbyVisionFallbackBehavior.ask,
    values: DolbyVisionFallbackBehavior.values,
  );

  static final dolbyVisionProfile7DirectPlayBehavior = EnumPreference(
    key: 'dolby_vision_profile7_direct_play_behavior',
    defaultValue: DolbyVisionProfile7DirectPlayBehavior.auto,
    values: DolbyVisionProfile7DirectPlayBehavior.values,
  );

  static final languageOverride = Preference<String>(
    key: 'pref_language_override',
    defaultValue: 'system',
  );

  static final defaultAudioLanguage = Preference(
    key: 'pref_audio_language',
    defaultValue: 'auto',
  );
  static final fallbackAudioLanguage = Preference<String>(
    key: 'pref_fallback_audio_language',
    defaultValue: '',
  );
  static final preferDefaultAudioTrack = Preference<bool>(
    key: 'pref_prefer_default_audio_track',
    defaultValue: false,
  );
  static final preferAudioDescription = Preference<bool>(
    key: 'pref_prefer_audio_description',
    defaultValue: false,
  );
  static final defaultSubtitleLanguage = Preference(
    key: 'pref_subtitle_language',
    defaultValue: '',
  );

  static final subtitlesBackgroundColor = Preference(
    key: 'subtitles_background_color',
    defaultValue: 0x00000000,
  );

  static final subtitlesTextWeight = Preference(
    key: 'subtitles_text_weight',
    defaultValue: 400,
  );

  static final subtitlesTextColor = Preference(
    key: 'subtitles_text_color',
    defaultValue: 0xFFFFFFFF,
  );

  static final subtitleTextStrokeColor = Preference(
    key: 'subtitles_text_stroke_color',
    defaultValue: 0xFF000000,
  );

  static final subtitlesTextSize = Preference(
    key: 'subtitles_text_size',
    defaultValue: 20.0,
  );

  static final subtitlesOffsetPosition = Preference(
    key: 'subtitles_offset_position',
    defaultValue: 0.04,
  );

  /// Draw subtitles in the caption style the viewer chose in the system
  /// Settings app (Accessibility > Subtitles and Captioning) instead of the
  /// values above. The app's own controls take over when it is off. The
  /// vertical position stays the app's in both cases, since the system has no
  /// such setting.
  ///
  /// On by default wherever the system caption style can be read: the Apple
  /// TV, and iPhone and iPad since HIG audit H5 (2026-10-05; the phone app is
  /// for the same households, and HIG Settings asks apps to "respect people's
  /// systemwide settings"). Off elsewhere, where nothing reports one.
  static final subtitlesFollowSystemStyle = Preference<bool>(
    key: 'subtitles_follow_system_style',
    defaultValue: PlatformDetection.isAppleTV || PlatformDetection.isIOS,
  );

  /// "Show subtitles after skipping back" (Settings, Subtitles): after a skip
  /// back of a few seconds, subtitles come on for the stretch played again
  /// and go off by themselves (lib/playback/skip_back_subtitles.dart). On by
  /// default. Apple's own player has the same thing as "Show on Skip Back",
  /// which a third-party app cannot read (the tvOS 27 adoption plan), so the
  /// app offers its own. the owner, 2026-09-24.
  static final subtitlesOnSkipBack = Preference<bool>(
    key: 'subtitles_on_skip_back',
    defaultValue: true,
  );

  /// "Subtitles when muted" (Settings, Subtitles): while the sound is muted
  /// (the Apple TV's system volume at nothing), subtitles come on in the
  /// viewer's usual language and go off again when it comes back
  /// (lib/playback/muted_subtitles.dart). Apple's own player has "Show When
  /// Muted", which a third-party app cannot read. the owner, 2026-09-24.
  ///
  /// OFF by default, unlike the skip-back switch: whether muting the
  /// television reaches the app at all is not yet shown on the box (see
  /// lib/playback/system_mute.dart); turn it on by default once it is.
  static final subtitlesWhenMuted = Preference<bool>(
    key: 'subtitles_when_muted',
    defaultValue: false,
  );

  /// A second appearance used only while HDR reaches the screen, defaulting to
  /// grey text since white reads far brighter in HDR than in SDR.
  static final subtitlesHdrSeparate = Preference(
    key: 'subtitles_hdr_separate',
    defaultValue: false,
  );

  static final subtitlesHdrBackgroundColor = Preference(
    key: 'subtitles_hdr_background_color',
    defaultValue: 0x00000000,
  );

  static final subtitlesHdrTextWeight = Preference(
    key: 'subtitles_hdr_text_weight',
    defaultValue: 400,
  );

  static final subtitlesHdrTextColor = Preference(
    key: 'subtitles_hdr_text_color',
    defaultValue: 0xFF808080,
  );

  static final subtitlesHdrTextStrokeColor = Preference(
    key: 'subtitles_hdr_text_stroke_color',
    defaultValue: 0xFF000000,
  );

  static final subtitlesHdrTextSize = Preference(
    key: 'subtitles_hdr_text_size',
    defaultValue: 20.0,
  );

  static final subtitlesHdrOffsetPosition = Preference(
    key: 'subtitles_hdr_offset_position',
    defaultValue: 0.04,
  );

  static final subtitleMode = EnumPreference(
    key: 'pref_subtitle_mode',
    defaultValue: SubtitleMode.flagged,
    values: SubtitleMode.values,
  );

  static final fallbackSubtitleLanguage = Preference(
    key: 'pref_fallback_subtitle_language',
    defaultValue: '',
  );

  /// The subtitle languages offered everywhere subtitles are listed or chosen
  /// (lib/util/subtitle_language_filter.dart): ISO 639-2 codes, comma
  /// separated. Subtitles of no known language are offered too, and the one
  /// playing is never hidden. Empty offers every language. A film can carry
  /// dozens of subtitle tracks, and every one listed is one more the server
  /// may be asked to extract.
  static final subtitleLanguages = Preference<String>(
    key: 'pref_subtitle_languages',
    defaultValue: SubtitleLanguages.defaultSetting,
  );

  /// Whether embedded subtitle styles (colours, positioning, fonts) should be
  /// applied when rendering text tracks. Disable to force the user's caption
  /// style preferences instead. Media3 (Android) only.
  static final subtitlesUseEmbeddedStyles = Preference(
    key: 'subtitles_use_embedded_styles',
    defaultValue: true,
  );

  /// Whether embedded subtitle font-size hints should be applied. Independent
  /// of [subtitlesUseEmbeddedStyles] so users can keep colours but override
  /// font sizes. Media3 (Android) only.
  static final subtitlesUseEmbeddedFontSizes = Preference(
    key: 'subtitles_use_embedded_font_sizes',
    defaultValue: true,
  );

  static final preferSdhSubtitles = Preference(
    key: 'prefer_sdh_subtitles',
    defaultValue: false,
  );

  /// What happens at each kind of marked stretch, as `type:action` pairs.
  ///
  /// Every configurable kind ships on "ask me", and nothing ships on
  /// automatic. Two reasons, in the order they matter here.
  ///
  /// First, this app is watched by the households of viewers. A
  /// picture that jumps on its own with no warning is read as the television
  /// breaking, not as a feature, and the viewer has no way to tell the
  /// difference. Asking costs one press and never surprises anyone. TIVO
  /// principles section 0 is the rule being followed: the machine's guesses
  /// never override the user's choices. Nothing here goes to automatic until
  /// the owner has watched it behave on his own set and asked for it.
  ///
  /// Second, the marks themselves come from the recorder's advert detection,
  /// which is a guess about where a break is, not a fact. A wrong guess that
  /// only offers a button costs nothing; a wrong guess that seeks on its own
  /// eats the programme.
  ///
  /// Adverts are listed because they are the only kind this household's
  /// recordings actually carry today. The other four cost nothing to ship
  /// armed and need no further change on the day something starts marking
  /// them. Order matches [configurableMediaSegmentTypes] so the value round
  /// trips through a parse and serialise byte for byte.
  static final mediaSegmentActions = Preference(
    key: 'media_segment_actions',
    defaultValue:
        'intro:askToSkip,recap:askToSkip,preview:askToSkip,'
        'commercial:askToSkip,outro:askToSkip',
  );

  /// What fills an advert break in a recording.
  ///
  /// Ships on [CalmAdvertReplacement.off], so nothing about anybody's
  /// television changes until the household asks for it. Same reasoning as
  /// the skipping actions two lines up: TIVO principles section 0, the
  /// machine's guesses never override the user's choices, and
  /// viewers read an unrequested change of behaviour
  /// as the television breaking.
  ///
  /// There is a second reason today. On 2026-09-19 the Calm library held one
  /// clip, because the sixteen bought masters sit on a volume CT<n> has no
  /// mount for yet. A default of on would have promised something the box
  /// cannot yet deliver.
  static final calmAdvertReplacement = EnumPreference(
    key: 'pref_calm_advert_replacement',
    defaultValue: CalmAdvertReplacement.off,
    values: CalmAdvertReplacement.values,
  );

  /// Calm over the commercials of live television too (TODO #67,
  /// `lib/playback/live_calm.dart`). the owner, 2026-09-28: "Also have something
  /// work the calm! During live TV as well"; 2026-11-19: "not just in
  /// recordings".
  ///
  /// On every live channel since 2026-11-21: the house keeps a hidden
  /// buffer recording of the channel on screen (`lib/playback/live_buffer
  /// .dart`), so a break can be found and the programme put back at the
  /// frame it resumed. It has no effect unless [calmAdvertReplacement] says
  /// yes, and it follows that setting's choice of whether to offer a way
  /// past.
  ///
  /// ON since acceptance passed on both Apple TVs, the A19 and the A12
  /// (the owner 2026-11-21: off until then, then on by default).
  static final calmOverLiveTv = Preference(
    key: 'pref_calm_over_live_tv',
    defaultValue: true,
  );

  /// With [calmOverLiveTv] on: "Stay a few minutes behind live". Once a
  /// break has been covered the viewer stays `kLiveBufferBehind` (three
  /// minutes, every channel) behind live, so every later break is covered
  /// from its first second; a channel being recorded for real also opens
  /// that far back. Off: after each break the programme comes back at live,
  /// and each break starts with a minute or two of commercials.
  ///
  /// The key is the old "Start three minutes behind live" switch's, so a
  /// choice already made (and synced) carries over. ON by default (design
  /// section 6): it does nothing while [calmOverLiveTv] is off.
  static final calmLiveStartBehind = Preference(
    key: 'pref_calm_live_start_behind',
    defaultValue: true,
  );

  static final mediaSegmentCountdown = EnumPreference(
    key: 'pref_media_segment_countdown',
    defaultValue: MediaSegmentCountdown.both,
    values: MediaSegmentCountdown.values,
  );

  static final mediaSegmentAutoHide = EnumPreference(
    key: 'pref_media_segment_auto_hide',
    defaultValue: MediaSegmentAutoHide.off,
    values: MediaSegmentAutoHide.values,
  );

  static final replaceSkipOutroWithNextUp = Preference(
    key: 'replace_skip_outro_with_next_up',
    defaultValue: false,
  );

  static final skipBackLength = Preference(
    key: 'skipBackLength',
    defaultValue: 10000,
  );

  // Restore the last audio queue when play arrives with nothing queued
  // (car head units, steering-wheel and Bluetooth play buttons).
  static final resumeLastQueueOnPlay = Preference(
    key: 'pref_resume_last_queue_on_play',
    defaultValue: true,
  );

  // the owner, 2026-10-05 (HIG audit H35): "the phone skips 10 s both ways like the
  // TV". The Apple TV players never read this (they skip by
  // LiveOverlayConstants.forward10Amount); the phone's players, its double
  // tap and the audiobook player do. A value already chosen in Settings, or
  // already stored in the server's mobile profile, still wins.
  static final skipForwardLength = Preference(
    key: 'skipForwardLength',
    defaultValue: 10000,
  );

  static final unpauseRewindDuration = Preference(
    key: 'unpauseRewindDuration',
    defaultValue: 0,
  );

  static final audiobookDefaultSpeed = Preference(
    key: 'pref_audiobook_default_speed',
    defaultValue: 1.0,
  );

  static final audiobookSleepPresetMin = Preference(
    key: 'pref_audiobook_sleep_preset_min',
    defaultValue: 15,
  );

  static final audiobookExtendSleepTimer = Preference(
    key: 'pref_audiobook_extend_sleep_timer',
    defaultValue: false,
  );

  static final audiobookDrawerTab = Preference(
    key: 'pref_audiobook_drawer_tab',
    defaultValue: 'chapters',
  );

  static final showDescriptionOnPause = Preference(
    key: 'showDescriptionOnPause',
    defaultValue: false,
  );
  static final osdLockEnabled = Preference(
    key: 'osdLockEnabled',
    defaultValue: false,
  );
  static final playerSwipeGestures = Preference(
    key: 'playerSwipeGestures',
    defaultValue: true,
  );
  static final detailButtonOrderTv = Preference(
    key: 'detailButtonOrderTv',
    defaultValue: '',
  );
  static final detailButtonOrderMobile = Preference(
    key: 'detailButtonOrderMobile',
    defaultValue: '',
  );
  static final detailButtonOrderDesktop = Preference(
    key: 'detailButtonOrderDesktop',
    defaultValue: '',
  );
  static final osdButtonOrderTv = Preference(
    key: 'osdButtonOrderTv',
    defaultValue: '',
  );
  static final osdButtonOrderMobile = Preference(
    key: 'osdButtonOrderMobile',
    defaultValue: '',
  );
  static final osdButtonOrderDesktop = Preference(
    key: 'osdButtonOrderDesktop',
    defaultValue: '',
  );
  static final hiddenDetailButtonsTv = Preference(
    key: 'hiddenDetailButtonsTv',
    defaultValue: '',
  );
  static final hiddenDetailButtonsMobile = Preference(
    key: 'hiddenDetailButtonsMobile',
    defaultValue: '',
  );
  static final hiddenDetailButtonsDesktop = Preference(
    key: 'hiddenDetailButtonsDesktop',
    defaultValue: '',
  );
  static final hiddenOsdButtonsTv = Preference(
    key: 'hiddenOsdButtonsTv',
    defaultValue: '',
  );
  static final hiddenOsdButtonsMobile = Preference(
    key: 'hiddenOsdButtonsMobile',
    defaultValue: '',
  );
  static final hiddenOsdButtonsDesktop = Preference(
    key: 'hiddenOsdButtonsDesktop',
    defaultValue: '',
  );
  static final mediaBarEnabled = Preference(
    key: 'mediaBarEnabled',
    defaultValue: true,
  );

  static final mediaBarMode = Preference(
    key: 'mediaBarMode',
    defaultValue: PlatformDetection.useMobileUi
        ? mediaBarModeGallery
        : mediaBarModeMoonfin,
  );

  static final mediaBarContentType = Preference(
    key: 'mediaBarContentType',
    defaultValue: 'both',
  );

  static final mediaBarSourceType = Preference(
    key: 'mediaBarSourceType',
    defaultValue: mediaBarSourceRandom,
  );

  static final mediaBarItemCount = Preference(
    key: 'mediaBarItemCount',
    defaultValue: '10',
  );

  static final navbarOpacity = Preference(
    key: 'navbarOpacity',
    defaultValue: 50,
  );

  static final navbarColor = Preference(
    key: 'navbarColor',
    defaultValue: 'gray',
  );

  static final mediaBarOverlayOpacity = Preference(
    key: 'mediaBarOverlayOpacity',
    defaultValue: 50,
  );

  static final mediaBarOverlayColor = Preference(
    key: 'mediaBarOverlayColor',
    defaultValue: 'gray',
  );

  static final mediaBarAutoAdvance = Preference(
    key: 'mediaBarAutoAdvance',
    defaultValue: true,
  );

  static final mediaBarIntervalMs = Preference(
    key: 'mediaBarIntervalMs',
    defaultValue: 10000,
  );

  /// Default flipped to OFF on 2026-09-07 for safety, not preference.
  ///
  /// The home-screen trailer crossfade flashes on macOS. Two attempts to fix it
  /// each replaced one strobe with another: hiding the backdrop under the video
  /// turned a texture gap into a full-screen BLACK flash, and painting the
  /// backdrop underneath turned it back into the still image popping through.
  /// The video layer is evidently not continuously opaque, and the cause is in
  /// native texture compositing that cannot be observed from this machine.
  ///
  /// A randomly flashing full-screen layer is a photosensitive-seizure risk, so
  /// the correct default while it is unexplained is OFF. The setting still
  /// exists and can be turned back on in Settings; the still image remains,
  /// which is what a reduced-performance device already gets.
  static final mediaBarTrailerPreview = Preference(
    key: 'mediaBarTrailerPreview',
    defaultValue: false,
  );

  static final mediaBarTrailerAudio = Preference(
    key: 'mediaBarTrailerAudio',
    defaultValue: false,
  );

  static final mediaBarTrailerCaptions = Preference(
    key: 'mediaBarTrailerCaptions',
    defaultValue: false,
  );

  /// Whether trailer playback may ask SponsorBlock which parts to skip.
  ///
  /// Answering that question means asking sponsor.ajay.app, a third party,
  /// from this device's IP address. Since 2026-11-15 the request names only a
  /// four-digit SHA-256 prefix of the trailer's YouTube id (a bucket many
  /// videos share), not the id itself, but it still says a trailer is about
  /// to play, before anything is shown on screen. It is not advertising
  /// tracking, but it is still an
  /// outbound request about the viewer that the viewer never asked for.
  ///
  /// So the default is OFF, and it is deliberately not a [SyncedField]: this is
  /// a consent gate for calls leaving THIS device, and a value pushed from a
  /// server profile must never be able to turn it back on. With it off the
  /// trailer simply plays whole, which is the behaviour of any plain player.
  ///
  /// Turning it on is the only thing that lets the request happen; nothing else
  /// in the app contacts sponsor.ajay.app.
  static final sponsorBlockEnabled = Preference(
    key: 'sponsorBlockEnabled',
    defaultValue: false,
  );

  static final mediaBarLibraryIds = Preference(
    key: 'mediaBarLibraryIds',
    defaultValue: '',
  );

  static final mediaBarCollectionIds = Preference(
    key: 'mediaBarCollectionIds',
    defaultValue: '',
  );

  static final mediaBarExcludedGenres = Preference(
    key: 'mediaBarExcludedGenres',
    defaultValue: '',
  );

  static final episodePreviewEnabled = Preference(
    key: 'episodePreviewEnabled',
    defaultValue: false,
  );

  static final previewAudioEnabled = Preference(
    key: 'previewAudioEnabled',
    defaultValue: true,
  );
  static final homeRowsUniversalOverride = Preference(
    key: 'homeRowsUniversalOverride',
    defaultValue: false,
  );

  static final homeRowsUniversalImageType = EnumPreference(
    key: 'homeRowsUniversalImageType',
    defaultValue: ImageType.thumb,
    values: ImageType.values,
  );

  static EnumPreference<ImageType> homeRowImageType(
    HomeSectionType sectionType,
  ) => EnumPreference(
    key: 'homeRowImageType_${sectionType.serializedName}',
    defaultValue: _defaultHomeRowImageType(sectionType),
    values: ImageType.values,
  );

  static ImageType _defaultHomeRowImageType(HomeSectionType sectionType) {
    return switch (sectionType) {
      HomeSectionType.libraryTilesSmall => ImageType.thumb,
      _ => ImageType.poster,
    };
  }

  static final detailsBackgroundBlurAmount = Preference(
    key: 'detailsBackgroundBlurAmount',
    defaultValue: 10,
  );

  static final browsingBackgroundBlurAmount = Preference(
    key: 'browsingBackgroundBlurAmount',
    defaultValue: 10,
  );
  /// On by default since 2026-11-21 (the owner: "turn BOTH on by default").
  /// A default reaches only a person with no saved choice: the value synced
  /// up from any device that ever pushed its settings (every field goes up,
  /// defaults included, as `mdblistEnabled`) comes back down at the next pull
  /// and is kept, because it cannot be told apart from a choice.
  static final enableAdditionalRatings = Preference(
    key: 'enableAdditionalRatings',
    defaultValue: true,
  );

  static final mdblistApiKey = Preference(
    key: 'mdblistApiKey',
    defaultValue: '',
  );

  static final enableEpisodeRatings = Preference(
    key: 'enableEpisodeRatings',
    defaultValue: true,
  );

  static final personalRatingStyle = EnumPreference(
    key: 'pref_personal_rating_style',
    values: PersonalRatingStyle.values,
    defaultValue: PersonalRatingStyle.thumbs,
  );

  static final tmdbApiKey = Preference(key: 'tmdbApiKey', defaultValue: '');

  static final showRatingLabels = Preference(
    key: 'showRatingLabels',
    defaultValue: true,
  );

  static final showRatingBadges = Preference(
    key: 'showRatingBadges',
    defaultValue: true,
  );

  static final enabledRatings = Preference(
    key: 'enabledRatings',
    defaultValue: 'stars,imdb,tmdb,tomatoes,metacritic',
  );

  /// Settings > Account > Blocked Ratings: a comma separated list of the
  /// content ratings the signed-in profile never sees, anywhere (the owner,
  /// 2026-11-21): every server answer is filtered (BlockedRatings in
  /// server_core) and the guide shows such a programme as withheld
  /// (AgeScopeGuide). Per server and profile, never synced.
  static final blockedParentalRatings = Preference(
    key: 'blocked_ratings',
    defaultValue: '',
  );

  static final homeSectionsJson = Preference(
    key: 'home_sections_config',
    defaultValue: '',
  );

  static final lastExternalRowsRefreshTime = Preference(
    key: 'last_external_rows_refresh_time',
    defaultValue: 0,
  );

  static final imdbTop250MoviesEnabled = Preference(
    key: 'imdb_top_250_movies_enabled',
    defaultValue: false,
  );

  static final imdbTop250TvShowsEnabled = Preference(
    key: 'imdb_top_250_tv_shows_enabled',
    defaultValue: false,
  );

  static final imdbMostPopularMoviesEnabled = Preference(
    key: 'imdb_most_popular_movies_enabled',
    defaultValue: false,
  );

  static final imdbMostPopularTvShowsEnabled = Preference(
    key: 'imdb_most_popular_tv_shows_enabled',
    defaultValue: false,
  );

  static final imdbLowestRatedMoviesEnabled = Preference(
    key: 'imdb_lowest_rated_movies_enabled',
    defaultValue: false,
  );

  static final imdbTopEnglishMoviesEnabled = Preference(
    key: 'imdb_top_english_movies_enabled',
    defaultValue: false,
  );

  static final tmdbPopularMoviesEnabled = Preference(
    key: 'tmdb_popular_movies_enabled',
    defaultValue: false,
  );

  static final tmdbTopRatedMoviesEnabled = Preference(
    key: 'tmdb_top_rated_movies_enabled',
    defaultValue: false,
  );

  static final tmdbNowPlayingMoviesEnabled = Preference(
    key: 'tmdb_now_playing_movies_enabled',
    defaultValue: false,
  );

  static final tmdbUpcomingMoviesEnabled = Preference(
    key: 'tmdb_upcoming_movies_enabled',
    defaultValue: false,
  );

  static final tmdbPopularTvEnabled = Preference(
    key: 'tmdb_popular_tv_enabled',
    defaultValue: false,
  );

  static final tmdbTopRatedTvEnabled = Preference(
    key: 'tmdb_top_rated_tv_enabled',
    defaultValue: false,
  );

  static final tmdbAiringTodayTvEnabled = Preference(
    key: 'tmdb_airing_today_tv_enabled',
    defaultValue: false,
  );

  static final tmdbOnTheAirTvEnabled = Preference(
    key: 'tmdb_on_the_air_tv_enabled',
    defaultValue: false,
  );

  static final tmdbTrendingMovieDailyEnabled = Preference(
    key: 'tmdb_trending_movie_daily_enabled',
    defaultValue: false,
  );

  static final tmdbTrendingMovieWeeklyEnabled = Preference(
    key: 'tmdb_trending_movie_weekly_enabled',
    defaultValue: false,
  );

  static final tmdbTrendingTvDailyEnabled = Preference(
    key: 'tmdb_trending_tv_daily_enabled',
    defaultValue: false,
  );

  static final tmdbTrendingTvWeeklyEnabled = Preference(
    key: 'tmdb_trending_tv_weekly_enabled',
    defaultValue: false,
  );

  static final tmdbTrendingAllWeeklyEnabled = Preference(
    key: 'tmdb_trending_all_weekly_enabled',
    defaultValue: false,
  );

  static final enableRadarrCalendar = Preference(
    key: 'enable_radarr_calendar',
    defaultValue: false,
  );

  static final enableSonarrCalendar = Preference(
    key: 'enable_sonarr_calendar',
    defaultValue: false,
  );

  static final radarrCalendarShowCinema = Preference(
    key: 'radarr_calendar_show_cinema',
    defaultValue: true,
  );

  static final radarrCalendarShowDigital = Preference(
    key: 'radarr_calendar_show_digital',
    defaultValue: true,
  );

  static final radarrCalendarShowPhysical = Preference(
    key: 'radarr_calendar_show_physical',
    defaultValue: true,
  );

  static final radarrCalendarShowDate = Preference(
    key: 'radarr_calendar_show_date',
    defaultValue: true,
  );

  static final sonarrCalendarShowDate = Preference(
    key: 'sonarr_calendar_show_date',
    defaultValue: true,
  );

  static final sonarrCalendarShowEpisodeInfo = Preference(
    key: 'sonarr_calendar_show_episode_info',
    defaultValue: true,
  );

  static final lastRadarrCalendarFetchTime = Preference(
    key: 'last_radarr_calendar_fetch_time',
    defaultValue: 0,
  );

  static final lastSonarrCalendarFetchTime = Preference(
    key: 'last_sonarr_calendar_fetch_time',
    defaultValue: 0,
  );

  static final mergeRadarrSonarrCalendars = Preference(
    key: 'merge_radarr_sonarr_calendars',
    defaultValue: false,
  );

  static final recentlyReleasedSeriesType = EnumPreference(
    key: 'recently_released_series_type',
    defaultValue: RecentlyReleasedSeriesType.series,
    values: RecentlyReleasedSeriesType.values,
  );

  List<HomeSectionConfig> get homeSectionsConfig {
    final json = get(homeSectionsJson);
    return HomeSectionConfig.fromJsonString(json);
  }

  Future<void> setHomeSectionsConfig(List<HomeSectionConfig> configs) =>
      set(homeSectionsJson, HomeSectionConfig.toJsonString(configs));

  List<HomeSectionType> get activeHomeSections {
    final enabled = homeSectionsConfig.where((c) => c.enabled).toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    return enabled
        .where((c) => c.isBuiltin && c.type != HomeSectionType.none)
        .map((c) => c.type)
        .toList();
  }

  /// Ordered list of all enabled section configs (builtin + plugin dynamic).
  /// Built-in `none` entries are filtered out.
  List<HomeSectionConfig> get activeHomeSectionConfigs {
    final enabled = homeSectionsConfig.where((c) => c.enabled).toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    return enabled
        .where((c) => c.isPluginDynamic || c.type != HomeSectionType.none)
        .toList();
  }

  static final themeMusicEnabled = Preference(
    key: 'themeMusicEnabled',
    defaultValue: false,
  );

  static final themeMusicVolume = Preference(
    key: 'themeMusicVolume',
    defaultValue: 30,
  );

  // Desktop player volume (0-100), independent of the OS volume. Persisted so
  // playback resumes at the last level instead of jumping to max.
  static final playerVolume = Preference(
    key: 'player_volume',
    defaultValue: 100.0,
  );

  static final themeMusicOnHomeRows = Preference(
    key: 'themeMusicOnHomeRows',
    defaultValue: false,
  );
  static final themeMusicLoop = Preference(
    key: 'themeMusicLoop',
    defaultValue: true,
  );
  static final liveTvDirectPlayEnabled = Preference(
    key: 'pref_live_direct',
    defaultValue: false,
  );
  static final syncPlayEnabled = Preference(
    key: 'pref_syncplay_enabled',
    defaultValue: false,
  );

  static final syncPlayEnableSyncCorrection = Preference(
    key: 'syncplay_enable_sync_correction',
    defaultValue: true,
  );

  static final syncPlayUseSpeedToSync = Preference(
    key: 'syncplay_use_speed_to_sync',
    defaultValue: true,
  );

  static final syncPlayUseSkipToSync = Preference(
    key: 'syncplay_use_skip_to_sync',
    defaultValue: true,
  );

  static final syncPlayMinDelaySpeedToSync = Preference(
    key: 'syncplay_min_delay_speed_to_sync',
    defaultValue: 100.0,
  );

  static final syncPlayMaxDelaySpeedToSync = Preference(
    key: 'syncplay_max_delay_speed_to_sync',
    defaultValue: 5000.0,
  );

  static final syncPlaySpeedToSyncDuration = Preference(
    key: 'syncplay_speed_to_sync_duration',
    defaultValue: 1000.0,
  );

  static final syncPlayMinDelaySkipToSync = Preference(
    key: 'syncplay_min_delay_skip_to_sync',
    defaultValue: 2000.0,
  );

  static final syncPlayExtraTimeOffset = Preference(
    key: 'syncplay_extra_time_offset',
    defaultValue: 0.0,
  );
  /// When this device last changed each setting that follows the person, as
  /// a JSON map of server key to epoch milliseconds. Absent for a key this
  /// device has neither changed nor read from the server since 2026-10-11.
  /// Owned by lib/data/services/person_settings_sync.dart.
  static final personSettingsStamps = Preference<String>(
    key: 'pref_person_settings_stamps',
    defaultValue: '',
  );

  /// Settings sync with the server. ALWAYS ON since 2026-11-21 (the owner: "always
  /// on with a Moon TV server"): the switch is gone, a stored off is dropped
  /// at start ([_dropSettingsSyncOff]), and the default is on. Kept as a
  /// preference so its readers (plugin_sync_service.dart, the person
  /// settings) need no change; nothing writes it off any more. A change that
  /// was never sent is still laid over the server's copy at the next pull
  /// (the unsent fields, 8511bc723), so nothing waiting to go up is lost.
  static final pluginSyncEnabled = Preference(
    key: 'pref_plugin_sync_enabled',
    defaultValue: true,
  );

  static Preference<bool> pluginSyncInitializedForServer(String serverKey) =>
      Preference(
        key: 'pref_plugin_sync_initialized_$serverKey',
        defaultValue: false,
      );

  /// How far through the first-run setup this server and user have been taken.
  ///
  /// A version rather than a flag, so a release that adds a step can show only
  /// the new one instead of asking everything again. Kept per server and user
  /// because a second server is a fresh set of libraries worth arranging, and
  /// kept out of the synced fields so a new device asks rather than inheriting
  /// somebody else's answer.
  static Preference<int> setupWizardVersionForServer(String serverKey) =>
      Preference(
        key: 'pref_setup_wizard_version_$serverKey',
        defaultValue: 0,
      );

  /// Bumped only when a release adds a step that earns its place. Everything
  /// already answered stays answered.
  static const setupWizardVersion = 1;

  /// Set once [migrateIosSkipForwardOnce] has run for this server and user on
  /// this iPhone or iPad. Scoped like the setting it guards, and not a synced
  /// field: it says what this device has done, not what the household chose.
  static final iosSkipForwardMigrated = Preference(
    key: 'pref_ios_skip_forward_10s_migrated',
    defaultValue: false,
  );

  /// iPhone and iPad, once: a stored 30 s forward skip becomes 10 s.
  ///
  /// the owner, 2026-10-05 (HIG audit H35, section 5 item 15): the phone skips 10 s
  /// both ways, like the television. The default moved to 10 s, but the
  /// setting is synced and an existing user already holds 30 000, pushed to
  /// the server's mobile profile by the app's own old default. No household
  /// had used the phone app yet, so a stored 30 is nobody's choice
  /// (coordinator, 2026-10-05). Any other value is left alone, and so is the
  /// Apple TV, whose players skip by their own constant. Runs after the
  /// server's settings are applied (`PluginSyncService.syncOnLogin`), so the
  /// 10 is what goes back up and the next pull keeps it. Answers whether it
  /// changed the value.
  Future<bool> migrateIosSkipForwardOnce() async {
    if (!PlatformDetection.isIOS) return false;
    if (get(iosSkipForwardMigrated)) return false;
    var changed = false;
    if (containsPreference(skipForwardLength) &&
        get(skipForwardLength) == 30000) {
      await set(skipForwardLength, 10000);
      changed = true;
    }
    await set(iosSkipForwardMigrated, true);
    return changed;
  }

  static final confirmExit = Preference(
    key: 'confirm_exit',
    defaultValue: true,
  );

  /// Gates the background update check that the update banner runs on launch.
  ///
  /// Off by default. Nothing outbound should start on its own in an app that
  /// makes no analytics or tracking calls, and the check is a request to a
  /// third party (GitHub) that the user did not ask for. Turning it on is a
  /// deliberate choice, and the toggle only appears once a build actually has
  /// a release feed. See [AppUpdateService] for why there is no feed yet.
  static final updateNotificationsEnabled = Preference(
    key: 'update_notifications_enabled',
    defaultValue: false,
  );

  /// One value, one control. `'auto'` is a real choice in the list rather
  /// than a separate switch (the owner, 2026-09-07): a toggle that silently
  /// overrode a still-visible selection read as doing nothing at all.
  /// `'auto'` resolves through [SeasonalEffectSchedule] at render time.
  static final seasonalSurprise = Preference(
    key: 'seasonal_surprise',
    defaultValue: 'none',
  );

  static final autoLoginUserBehavior = EnumPreference(
    key: 'pref_auto_login_behavior',
    defaultValue: UserSelectBehavior.lastUser,
    values: UserSelectBehavior.values,
  );

  static final autoLoginServerId = Preference(
    key: 'pref_auto_login_server_id',
    defaultValue: '',
  );

  static final autoLoginUserId = Preference(
    key: 'pref_auto_login_user_id',
    defaultValue: '',
  );

  static final lastServerId = Preference(
    key: 'pref_last_server_id',
    defaultValue: '',
  );

  static final lastUserId = Preference(
    key: 'pref_last_user_id',
    defaultValue: '',
  );

  static final alwaysAuthenticate = Preference(
    key: 'pref_always_authenticate',
    defaultValue: false,
  );
  static final userPinHash = Preference(key: 'user_pin_hash', defaultValue: '');

  static final userPinEnabled = Preference(
    key: 'user_pin_enabled',
    defaultValue: false,
  );

  static final liveTvChannelSortBy = EnumPreference(
    key: 'live_tv_channel_sort_by',
    defaultValue: ChannelSortBy.number,
    values: ChannelSortBy.values,
  );

  /// Id of the live TV channel this device tuned most recently, so the Live TV
  /// nav entry can resume it instead of showing a menu. Empty means nothing has
  /// ever been tuned, which is the one case that opens the guide instead.
  /// Written by `LiveTvLastChannelStore`; reading it costs no tuner.
  static final liveTvLastChannel = Preference<String>(
    key: 'live_tv_last_channel',
    defaultValue: '',
  );

  /// "Home background" (the owner, 2026-10-17), Apple TV only, ONCE PER PERSON
  /// (his answer 3 that day): each is kept here per server and user and on
  /// the server in the person's DisplayPreferences (`ScreenViewModes`,
  /// `PersonSetting`, keys `all.<name>`).
  ///
  /// the owner: "it should go to home so the user can see if anything new was
  /// recorded. if we want continuity, the live tv can play behind the home
  /// screen", then "It probably be better to wire home to be an overlay over
  /// whatever is playing right? ... hover over anything long enough and it
  /// takes over the background just like it used to. All configurable in
  /// settings." The rules are in `LastChannelBehindHome` and
  /// `.spec/LIVE-BEHIND-HOME-2026-10-17.md`. These replace the one-day
  /// `live_behind_home` switch and the 10-05 `live_tv_open_on_last_channel`;
  /// neither stored value is read.
  static final behindHomeSource = EnumPreference<BehindHomeSource>(
    key: 'behind_home_source',
    defaultValue: BehindHomeSource.whateverWasPlaying,
    values: BehindHomeSource.values,
  );

  /// How bright the picture behind Home is (the owner: 70 % was "slightly too dim,
  /// can barely tell it's there").
  static final behindHomeBrightness = EnumPreference<BehindHomeBrightness>(
    key: 'behind_home_brightness',
    defaultValue: BehindHomeBrightness.medium,
    values: BehindHomeBrightness.values,
  );

  /// The sound of what plays behind Home. Off by default.
  static final behindHomeSound = EnumPreference<BehindHomeSound>(
    key: 'behind_home_sound',
    defaultValue: BehindHomeSound.off,
    values: BehindHomeSound.values,
  );

  /// How long focus rests on a Home item before its artwork takes over.
  static final behindHomeTakeover = EnumPreference<BehindHomeTakeover>(
    key: 'behind_home_takeover',
    defaultValue: BehindHomeTakeover.s4,
    values: BehindHomeTakeover.values,
  );

  /// Channel ids this household has tuned, most recent first, capped by
  /// `GuideRecentChannels.storedLimit`. Feeds the "recent" rows in the
  /// guide's left-edge jump panel, which is the whole answer for most
  /// viewing on an 851-channel lineup. Written by `GuideRecentChannels`.
  static final liveTvRecentChannels = Preference<List<String>>(
    key: 'live_tv_recent_channels',
    defaultValue: <String>[],
  );

  /// Which slice of the lineup the guide is showing. Persisted because a
  /// filter the viewer chose must survive leaving the guide and coming back;
  /// a filter that silently resets is a guide that has hidden channels for
  /// no reason the viewer can see. Paired with an always-visible chip in the
  /// guide so a filtered lineup can never be mistaken for a broken one.
  ///
  /// Stored as the `GuideFilter` enum's name rather than as an
  /// [EnumPreference] because `GuideFilter` lives with the guide view model,
  /// and preferences must not reach up into the view layer to read it. An
  /// unrecognised name (a filter removed in a later version) decodes back to
  /// "everything", which is the safe direction to fail in: the viewer sees
  /// their whole lineup, never an empty guide.
  static final liveTvGuideFilter = Preference<String>(
    key: 'live_tv_guide_filter',
    defaultValue: '',
  );

  // --- Live TV playback & guide (TVOS-PLAYBACK-AND-GUIDE-SPEC.md §9) ---
  // All four are client display preferences and live here, never on the
  // plugin's config page. Scroll tiers, scrim opacity and font size are
  // deliberately NOT settings (constants in live_overlay_constants.dart).

  /// "While the guide is open": keep playing behind the guide, or in the
  /// corner window (spec §6.2). Key name fixed by the spec.
  static final liveTvGuideVideoMode = EnumPreference(
    key: 'liveTvGuideVideoMode',
    defaultValue: LiveTvGuideVideoMode.behind,
    values: LiveTvGuideVideoMode.values,
  );

  /// "Hide the status bar after": 3 / 5 / 8 seconds (spec §9). The "never"
  /// choice (0) was removed on 2026-09-27 for OLED burn-in; a stored 0 is
  /// repaired at start-up ([_repairOverlayAutoHideNever]) and read as 8.
  static final liveTvOverlayAutoHideSeconds = Preference(
    key: 'liveTvOverlayAutoHideSeconds',
    defaultValue: 5,
  );

  /// "Never hide the status bar", for VoiceOver and Switch Control only.
  ///
  /// the owner, 2026-10-05, HIG audit section 5 item 5: the "Never" auto-hide that
  /// left on 2026-09-27 (OLED burn-in) comes back ONLY while VoiceOver or
  /// Switch Control is running; everyone else keeps today's auto-hide. HIG
  /// Accessibility: "Minimize use of time-boxed interface elements", and
  /// UIAccessibility.isVoiceOverRunning: elements that usually disappear
  /// quickly may "persist onscreen for VoiceOver users".
  ///
  /// So it is its own switch and never a 0 in [liveTvOverlayAutoHideSeconds]
  /// (which every reader still repairs to 8): the switch is offered only
  /// while a screen reader runs (live_tv_settings_screen.dart), and the
  /// players honour it only while one runs, read at each arming of the clock
  /// (`LiveOverlayStageController.holdBar`). This device only, not synced:
  /// VoiceOver is a setting of this television, not of the household.
  static final liveTvStatusBarNeverHidesForScreenReader = Preference(
    key: 'live_tv_status_bar_never_hides_screen_reader',
    defaultValue: false,
  );

  /// "Left and right on the clickpad change channels" -- Off means skip +-10 s,
  /// Apple's default (spec §4.4).
  ///
  /// Defaults to false: the owner's decision, 2026-09-07, resolving the "confirm on
  /// device" question the spec left open (§4.4, §11 #8) in favour of the
  /// platform standard. Left/right therefore skips +-10 s like every other
  /// tvOS player unless the viewer opts into channel flipping.
  static final liveTvLeftRightFlipsChannels = Preference(
    key: 'liveTvLeftRightFlipsChannels',
    defaultValue: false,
  );

  /// "Show the Record button while watching" -- the Record control on the live
  /// playback control row (Play/Pause . Back 10 s . Live . Record . Guide,
  /// spec §4.4), on both the in-app player and the Apple TV overlay.
  ///
  /// On by default. Turning it off only removes the button: the guide's action
  /// list and the record sheet reached from elsewhere still schedule
  /// recordings, so nothing about recording is disabled.
  ///
  /// There is deliberately no matching switch for the other four controls.
  /// Play/Pause is not optional; Back 10 s and Live already follow the
  /// player's own [LiveOverlayCapabilities] rather than taste; and Guide is
  /// the only way to change channel from inside either player, so hiding it
  /// would strand the viewer ("cap the options" cuts both ways).
  static final liveTvShowRecordControl = Preference(
    key: 'liveTvShowRecordControl',
    defaultValue: true,
  );

  /// The order of the playback drawer's control row and which controls sit
  /// on its first line (Settings > Live TV > Playback controls), for live
  /// television, recordings and films alike.
  ///
  /// the owner, 2026-10-17: "the first controls to be presented should be the ones
  /// there's no shortcut for, subtitles, etc." The standard order
  /// (`PlaybackControlOrder.standard`) does exactly that; this holds the
  /// person's own arrangement as `PlaybackControlOrder.encode` writes it, and
  /// the empty string is the standard, so an untouched household stores
  /// nothing and follows any later change to it.
  ///
  /// ONCE PER PERSON: kept here per server and user, and on the server in the
  /// person's own DisplayPreferences as `all.playbackControlOrder`
  /// (person_settings_sync.dart), one value for every device of the profile.
  static final playbackControlOrder = Preference(
    key: 'playback_control_order',
    defaultValue: '',
  );

  /// Not a setting: whether this person's Home layout has had the five
  /// Discover rows switched on once (the owner, 2026-10-24: Discover on for adults;
  /// home_view_model.dart applyDiscoverDefaultOnce). Once per person, on the
  /// server as `all.discoverRowsDefaulted`, so a row switched off afterwards
  /// stays off on every device.
  static final discoverRowsDefaulted = Preference(
    key: 'discover_rows_defaulted',
    defaultValue: false,
  );

  /// Not a setting: whether this person's Home layout has had the
  /// recommended Home applied once (the owner, 2026-10-24, "all profiles";
  /// lib/ui/screens/home/recommended_home.dart). Once per person, on the
  /// server as `all.recommendedHomeApplied`, so a row the person moves or
  /// switches off afterwards stays where they put it on every device.
  static final recommendedHomeApplied = Preference(
    key: 'recommended_home_applied',
    defaultValue: false,
  );

  /// Not a setting: whether the 2026-11-22 trim of the adult Home (the owner,
  /// design drift review M4) has been looked at for this person once
  /// (`applyHomeTrimOnce`, recommended_home.dart). Once per person, on the
  /// server as `all.homeTrim1122Applied`.
  static final homeTrim1122Applied = Preference(
    key: 'home_trim_1122_applied',
    defaultValue: false,
  );

  /// Not a setting: whether "New for you" has been put in place of
  /// Recordings and Recently Added for this person once (the owner, 2026-11-23;
  /// `applyNewForYouOnce`, recommended_home.dart). Once per person, on the
  /// server as `all.homeNewForYou1123Applied`.
  static final homeNewForYou1123Applied = Preference(
    key: 'home_new_for_you_1123_applied',
    defaultValue: false,
  );

  /// Not a setting: whether this person's television layout has been
  /// switched to the dense Home once (the owner, 2026-10-24: "only one row ever is
  /// there at a time"; lib/ui/screens/home/dense_home.dart). Once per person,
  /// on the server as `all.denseTvHomeApplied2` (the second: the first was
  /// marked done on a TV whose layout the launch's pull then put back), so a change the person makes
  /// afterwards stays.
  static final denseTvHomeApplied = Preference(
    key: 'dense_tv_home_applied_2',
    defaultValue: false,
  );

  // recordingBadgeEnabled ("Show a number on the Moon TV icon when a
  // recording finishes") was removed 2026-11-19: the icon badge counts
  // emergency alerts only (the owner). A value a box still holds is never read.

  /// How many channels the tuner hardware can receive at once.
  ///
  /// The client refuses to open more concurrent live streams than this, which
  /// is what stops it holding tuners the server will never take back:
  /// Jellyfin only decrements a live stream's consumer count on an explicit
  /// `/LiveStreams/Close` and has no reaper of its own, so an over-eager
  /// client holds a tuner forever.
  ///
  /// Defaults to 4, which is the four-tuner box (HDHomeRun FLEX 4K), but
  /// it is a property of the hardware rather than of this app, so it is a
  /// setting. There is deliberately no Settings screen control for it yet:
  /// the Live TV settings page belongs to another change in flight.
  /// [LiveStreamLease] reads this at startup and whenever it changes.
  static final liveTvTunerCount = Preference<int>(
    key: 'liveTvTunerCount',
    defaultValue: kDefaultTunerCount,
  );

  /// "Sounds": the rising tone on choosing, the falling one on going back,
  /// app-wide at the moments `lib/ui/sound/app_sounds.dart` names (spec
  /// §4.5; a principle, our own tones). On by default.
  ///
  /// It was the Live TV setting `liveTvSoundCues` until 2026-09-26, when the
  /// sounds left the player and the switch moved to Settings > Personalization
  /// (the owner: "App wide, but not for everything"). The stored key and the synced
  /// server field keep the old name on purpose: that is the whole migration,
  /// and a household that had turned the old switch off keeps sounds off.
  static final soundCues = Preference(
    key: 'liveTvSoundCues',
    defaultValue: true,
  );

  /// Settings > Emergency alerts: the master switch (the owner, 2026-11-17: "The
  /// entire alerting system should be toggle able in settings"). On by
  /// default. Off hides and silences EVERY alert, the types the home's alert
  /// catalog marks `forced` included (the owner, 2026-11-17: "while big alerts
  /// should not be able to be disabled, the whole alerting system should be
  /// able to be disabled"); those cannot be turned off one by one
  /// (lib/emergency_alerts/emergency_alert_catalog.dart). Follows the
  /// person per device class (lib/data/services/person_settings_sync.dart).
  ///
  /// Since 2026-11-21 (the owner: "make it really THIS DEVICE ONLY") this is the
  /// OLD, per-profile copy, read only to carry each device's current value
  /// over once into [emergencyAlertsOnThisDevice]; nothing writes it any more.
  static final emergencyAlertsEnabled = Preference(
    key: 'pref_emergency_alerts_enabled',
    defaultValue: true,
  );

  /// The emergency alerts master switch for THIS device: 'on', 'off', or ''
  /// before this device has carried its old value over. Not scoped to a
  /// server or profile and never synced (the owner, 2026-11-21): each TV and each
  /// phone keeps its own. Read through [emergencyAlertsOnHere].
  /// When "Who's watching?" asks for the PIN (the owner, 2026-11-21): always, or
  /// only when leaving a kids' profile (the default). Kept on this box, not
  /// per profile and not synced: it is the box's rule for who may open whom
  /// (lib/data/services/household_profiles.dart, switchNeedsPin).
  static final whosWatchingPin = EnumPreference(
    key: 'pref_whos_watching_pin',
    defaultValue: WhosWatchingPin.leavingKids,
    values: WhosWatchingPin.values,
  );

  static final emergencyAlertsOnThisDevice = Preference(
    key: 'pref_emergency_alerts_this_device',
    defaultValue: '',
  );

  /// Whether emergency alerts are on on this device.
  ///
  /// THE ONE MIGRATION. Until this device has a value of its own it reads
  /// the old per-profile switch, exactly as before, so nobody's alerts
  /// change; the first read that finds that value stored here (every device
  /// that had it, and a new one once its first pull has landed) keeps it as
  /// this device's own. From then on the old copy is never read again.
  bool get emergencyAlertsOnHere {
    final own = get(emergencyAlertsOnThisDevice);
    if (own == 'on') return true;
    if (own == 'off') return false;
    final oldValue = get(emergencyAlertsEnabled);
    if (_store.containsKey(getEffectivePreference(emergencyAlertsEnabled).key)) {
      unawaited(set(emergencyAlertsOnThisDevice, oldValue ? 'on' : 'off'));
    }
    return oldValue;
  }

  /// Turns emergency alerts on or off on this device only.
  Future<void> setEmergencyAlertsOnHere(bool on) =>
      set(emergencyAlertsOnThisDevice, on ? 'on' : 'off');

  /// Space Watch's quiet line (lib/space_watch/space_watch_line.dart) on THIS
  /// device: 'on', 'off', or '' for the device's own default. Never synced.
  static final spaceWatchLineOnThisDevice = Preference(
    key: 'pref_space_watch_line_this_device',
    defaultValue: '',
  );

  /// The last night (its evening's date) this device showed the line: once a
  /// night.
  static final spaceWatchLineNight = Preference(
    key: 'pref_space_watch_line_night',
    defaultValue: '',
  );

  /// On for a television, off for a phone, a tablet or a computer until it is
  /// turned on there (the coordinator for the owner, 2026-12-09: "phone off until
  /// he turns it on").
  bool get spaceWatchLineOnHere => switch (get(spaceWatchLineOnThisDevice)) {
        'on' => true,
        'off' => false,
        _ => PlatformDetection.useLeanbackUi,
      };

  Future<void> setSpaceWatchLineOnHere(bool on) =>
      set(spaceWatchLineOnThisDevice, on ? 'on' : 'off');

  /// Settings > Emergency alerts: what the person changed of the display,
  /// playback and sound for each alert type, by the catalog's type id, as
  /// `AlertChoices.encode` writes it (only the changed fields; empty = the
  /// home's defaults for every type). Follows the person per device class.
  static final emergencyAlertChoices = Preference(
    key: 'pref_emergency_alert_choices',
    defaultValue: '',
  );

  /// Where this television is, for its emergency alerts: `{"county":
  /// "000000","name":"Example County, XX"}`, or empty for the home's own
  /// area (the default). THIS DEVICE ONLY, never synced: the households
  /// share one server and may sign in with the same profile, so a synced
  /// place would move every television. It is sent only to the home server.
  static final emergencyAlertPlace = Preference(
    key: 'pref_emergency_alert_place',
    defaultValue: '',
  );

  /// Not a setting: the alerts this device has already dismissed (or read
  /// in full) and already sounded, by id and revision. THIS DEVICE ONLY,
  /// bounded to the alerts still active and at most 200
  /// (lib/emergency_alerts/emergency_alert_memory.dart).
  static final emergencyAlertMemory = Preference(
    key: 'pref_emergency_alert_memory',
    defaultValue: '',
  );

  /// Not a setting: the last good emergency alert catalog the home sent (its
  /// JSON, at most 256 KB; one value, replaced on every change), so Settings
  /// and the alerts keep the home's types, names and defaults while it is
  /// out of reach. Empty: the catalog the app ships with. THIS DEVICE ONLY
  /// (lib/emergency_alerts/emergency_alert_catalog.dart).
  static final emergencyAlertCatalog = Preference(
    key: 'pref_emergency_alert_catalog',
    defaultValue: '',
  );

  /// Settings > Emergency alerts > On other screens: this device's choices
  /// for alerts OUTSIDE Moon TV (the icon badge, the Apple TV Top Shelf,
  /// iPhone and iPad notifications), as `OutsideChoices.encode` writes it:
  /// only what differs from the catalog's defaults (empty = the defaults).
  /// THIS DEVICE ONLY, never synced: the places differ per device (a TV has
  /// no notifications, a phone no Top Shelf), and a phone that already gets
  /// Wireless Emergency Alerts may skip what an iPad may not
  /// (lib/emergency_alerts/emergency_alert_outside.dart).
  static final emergencyAlertOutside = Preference(
    key: 'pref_emergency_alert_outside',
    defaultValue: '',
  );

  /// Not a setting: this install's random id for the home's alert
  /// registrations (`installId`, docs/EMERGENCY-ALERTS-API.md section 7.4),
  /// made once. Not derived from the device or any account. THIS DEVICE
  /// ONLY.
  static final emergencyAlertInstallId = Preference(
    key: 'pref_emergency_alert_install_id',
    defaultValue: '',
  );

  /// "Moving picture while scanning" -- off holds the last picture still and
  /// lets only the time move.
  ///
  /// THE BACK-OUT, and it exists because the question cannot be settled by
  /// reading code. A held scan steps its position every 200 ms
  /// (`TransportScanner.holdCadence`), so the still behind it changes up to
  /// five times a second. Whether that reads as a picture moving or as
  /// flicker to someone watching from across a room is a matter of eyes, and
  /// the only honest way to find out is to put it in front of them with one
  /// switch to turn it off again.
  ///
  /// Off gates THE PICTURE, not the position: the engine is asked for no
  /// still at all, the held frame stays frozen exactly as it did before any
  /// of this was wired, and the timeline still carries the marker, the time
  /// readout and the sounds. Gating the time as well would take away a live
  /// TV feature that has shipped since the overlay was written, for a
  /// complaint that is entirely about motion.
  static final liveTvMovingScan = Preference(
    key: 'liveTvMovingScan',
    defaultValue: true,
  );

  /// "Keep pictures to rewind through" -- lets the player sample the picture
  /// as it plays so a rewind has something to show on a channel whose route
  /// keeps no segment cache.
  ///
  /// The cost is a sampled picture roughly every two seconds of normal play
  /// and the memory to hold them; the purchase is a look-behind picture on
  /// the channels that have never had one. The household's own aerial
  /// channels are MPEG-2, the engine logs `dispatch: codec=2 -> software` for
  /// them (measured on the booted simulator 2026-09-13), and the software
  /// route opens no native session, so `supportsScrubStills` is false there
  /// and no still has ever been available. This is the switch that pays for
  /// one.
  ///
  /// Named for what the viewer gets rather than for the route it feeds: the
  /// sampler lives on the bypass route, but "bypass" is a piece of engine
  /// vocabulary and this project's identifiers have a habit of leaking into
  /// settings copy.
  static final liveTvLookBehindPicture = Preference(
    key: 'liveTvLookBehindPicture',
    defaultValue: true,
  );

  /// Apple TV only: the fork's unified overlay shell vs upstream's native
  /// player (see [LiveTvOverlayStyle]).
  /// Default is `unified`: the status bar with show details and the Record
  /// button, drawn over the picture. Owner, 2026-09-12: "status bar with
  /// details and record should be the default."
  ///
  /// History worth keeping, because it explains two dead ends in the code:
  /// on the morning of 2026-09-12 the default was moved to `native` because
  /// the unified style's picture was a bare AVPlayer texture, which cannot
  /// decode MPEG-2 and cannot start a freshly spawned EVENT HLS transcode, so
  /// it showed black. Rendering the engine under a transparent Flutter view
  /// failed too: this fork's Metal layer ignores the runtime opacity toggle.
  /// What works, measured at 15:38 that day (first frame 2.0 s, 116 frames per
  /// 2 s at 59.94 fps, picture visible under the overlay), is the engine's
  /// view hosted as a `moonfin/aether_video` platform view, the same
  /// mechanism iOS and macOS use. With that in place the default returns to
  /// the design the research was written for. `native` stays selectable.
  ///
  /// THIS DEVICE ONLY (2026-10-11, .spec/SETTINGS-SYNC-2026-10-11.md): `native`
  /// is the escape hatch for one box's player, and must not spread to every
  /// television of the profile. The Moonbase plugin never stored it anyway.
  static final liveTvOverlayStyle = EnumPreference(
    key: 'liveTvOverlayStyle',
    defaultValue: LiveTvOverlayStyle.unified,
    values: LiveTvOverlayStyle.values,
  );

  /// What the red, green, yellow and blue buttons do: Settings > Live TV >
  /// Remote buttons (the owner, 2026-09-24, Q9: "Assignable"). Where each starts is
  /// [RemoteCommandDefaults.colourButtons]; `remote_colour_buttons.dart` reads
  /// them for the router and the page.
  ///
  /// Device-local: not synced, and not scoped to a server or a user. The
  /// choice belongs to the remote in this room, which is paired with this
  /// Apple TV; another television in the house may have a different remote,
  /// or none with colours at all, so a choice made here must not travel.
  static final remoteRedButton = EnumPreference(
    key: 'remoteRedButton',
    defaultValue:
        RemoteCommandDefaults.colourButtons[RemoteCommand.colourRed] ??
            ColourButtonAction.nothing,
    values: ColourButtonAction.values,
  );

  static final remoteGreenButton = EnumPreference(
    key: 'remoteGreenButton',
    defaultValue:
        RemoteCommandDefaults.colourButtons[RemoteCommand.colourGreen] ??
            ColourButtonAction.nothing,
    values: ColourButtonAction.values,
  );

  static final remoteYellowButton = EnumPreference(
    key: 'remoteYellowButton',
    defaultValue:
        RemoteCommandDefaults.colourButtons[RemoteCommand.colourYellow] ??
            ColourButtonAction.nothing,
    values: ColourButtonAction.values,
  );

  static final remoteBlueButton = EnumPreference(
    key: 'remoteBlueButton',
    defaultValue:
        RemoteCommandDefaults.colourButtons[RemoteCommand.colourBlue] ??
            ColourButtonAction.nothing,
    values: ColourButtonAction.values,
  );

  static EnumPreference<LibrarySortBy> librarySortBy(String libraryId) =>
      EnumPreference(
        key: 'library_sort_by_$libraryId',
        defaultValue: LibrarySortBy.name,
        values: LibrarySortBy.values,
      );

  static EnumPreference<SortDirection> librarySortDirection(String libraryId) =>
      EnumPreference(
        key: 'library_sort_dir_$libraryId',
        defaultValue: SortDirection.ascending,
        values: SortDirection.values,
      );

  static EnumPreference<PlayedStatusFilter> libraryPlayedFilter(
    String libraryId,
  ) => EnumPreference(
    key: 'library_played_filter_$libraryId',
    defaultValue: PlayedStatusFilter.all,
    values: PlayedStatusFilter.values,
  );

  static EnumPreference<LikedStatusFilter> libraryLikedFilter(
    String libraryId,
  ) => EnumPreference(
    key: 'library_liked_filter_$libraryId',
    defaultValue: LikedStatusFilter.all,
    values: LikedStatusFilter.values,
  );

  static EnumPreference<SeriesStatusFilter> librarySeriesFilter(
    String libraryId,
  ) => EnumPreference(
    key: 'library_series_filter_$libraryId',
    defaultValue: SeriesStatusFilter.all,
    values: SeriesStatusFilter.values,
  );

  static Preference<bool> libraryFavoriteFilter(String libraryId) =>
      Preference(key: 'library_fav_filter_$libraryId', defaultValue: false);

  /// The multi choice filters, each held as the selected enum names or the
  /// selected facet values so a library reopens the way it was left.
  static Preference<List<String>> libraryFeatureFilters(String libraryId) =>
      Preference(
        key: 'library_feature_filters_$libraryId',
        defaultValue: const [],
      );

  static Preference<List<String>> libraryVideoQualityFilters(
    String libraryId,
  ) => Preference(
    key: 'library_video_quality_filters_$libraryId',
    defaultValue: const [],
  );

  static Preference<List<String>> libraryVideoSourceFilters(String libraryId) =>
      Preference(
        key: 'library_video_source_filters_$libraryId',
        defaultValue: const [],
      );

  static Preference<List<String>> libraryGenreFilters(String libraryId) =>
      Preference(
        key: 'library_genre_filters_$libraryId',
        defaultValue: const [],
      );

  static Preference<List<String>> libraryOfficialRatingFilters(
    String libraryId,
  ) => Preference(
    key: 'library_official_rating_filters_$libraryId',
    defaultValue: const [],
  );

  static Preference<List<String>> libraryTagFilters(String libraryId) =>
      Preference(key: 'library_tag_filters_$libraryId', defaultValue: const []);

  static Preference<List<String>> libraryYearFilters(String libraryId) =>
      Preference(
        key: 'library_year_filters_$libraryId',
        defaultValue: const [],
      );

  static Preference<List<String>> libraryAudioLanguageFilters(
    String libraryId,
  ) => Preference(
    key: 'library_audio_language_filters_$libraryId',
    defaultValue: const [],
  );

  static Preference<List<String>> librarySubtitleLanguageFilters(
    String libraryId,
  ) => Preference(
    key: 'library_subtitle_language_filters_$libraryId',
    defaultValue: const [],
  );

  static EnumPreference<ImageType> libraryImageType(String libraryId) =>
      EnumPreference(
        key: 'library_image_type_$libraryId',
        defaultValue: ImageType.poster,
        values: ImageType.values,
      );

  static EnumPreference<LibraryScrollDirection> libraryScrollDirection(
    String libraryId,
  ) => EnumPreference(
    key: 'library_scroll_dir_$libraryId',
    defaultValue: LibraryScrollDirection.vertical,
    values: LibraryScrollDirection.values,
  );

  /// The default here is what every library that is not a movie or series
  /// library gets. A movie or series library follows [genreRowsMode] instead,
  /// and that cannot be expressed as a default because the preference is
  /// keyed by library alone and knows nothing of its collection type;
  /// LibraryBrowseViewModel._applyGenreRowSetting resolves it once the server
  /// has said which kind of library this is. Storing a value here from the
  /// group-by glyph in the library's own toolbar still wins over both, which
  /// is what makes that glyph the per-library override.
  static EnumPreference<LibraryGroupBy> libraryGroupBy(
    String libraryId,
  ) => EnumPreference(
    key: 'library_group_by_$libraryId',
    defaultValue: LibraryGroupBy.none,
    values: LibraryGroupBy.values,
  );

  /// The key prefix [libraryGroupBy] builds on, so a sweep over stored
  /// per-library choices does not have to re-spell it.
  static const libraryGroupByKeyPrefix = 'library_group_by_';

  /// The key prefix [libraryScrollDirection] builds on.
  static const libraryScrollDirectionKeyPrefix = 'library_scroll_dir_';

  /// Whether shelves are arranged as a row per genre, and where.
  ///
  /// Genre rows became the arrangement earlier today with no control at all
  /// behind them: a household could only get back to the plain grid by
  /// finding an unlabelled 30 logical px glyph, the third of four identical
  /// round glyphs in a library's toolbar. This is the control that can be
  /// found by somebody who does not know it exists.
  ///
  /// It is a default supplier, not a ruler. It is never written to any
  /// per-library key, so a household that has already chosen an arrangement
  /// for one library through that glyph keeps it, and upgrading to a build
  /// that has this setting reads and writes nothing of theirs. Only
  /// [setGenreRowsMode], which is a deliberate press on a labelled control,
  /// clears those per-library choices so the new one is true everywhere.
  static final genreRowsMode = EnumPreference(
    key: 'genre_rows_mode',
    defaultValue: GenreRowsMode.moviesAndShows,
    values: GenreRowsMode.values,
  );

  /// Whether a movie or series library opens on genre rows, for a library
  /// that has no arrangement of its own stored.
  ///
  /// The only seam this setting has. There was a second one for the
  /// Recordings shelf and nothing in the app ever called it; see
  /// [GenreRowsMode] for the measurement that took it out rather than
  /// filling it in.
  bool get genreRowsOnLibraries => get(genreRowsMode).appliesToLibraries;

  /// Stores [mode] and clears ONLY the per-library choices that contradict it.
  ///
  /// A per-library arrangement stored earlier through the toolbar glyph can
  /// outlive this choice, and a household that had turned rows off on their
  /// Movies library would press this control and watch Movies not change,
  /// which is the control that does nothing. That much is real. But the
  /// first answer to it cleared EVERY stored grouping on every press, so a
  /// household with six libraries arranged by hand lost all six because they
  /// touched one setting once, including the libraries where the press
  /// changed nothing they could see.
  ///
  /// So only the contradiction is cleared, which is one value of
  /// [LibraryGroupBy] per press:
  ///
  ///  * turning rows ON, a library stored as [LibraryGroupBy.none] is the
  ///    flat grid that would sit there refusing the press;
  ///  * turning rows OFF, a library stored as [LibraryGroupBy.genres] is the
  ///    row-per-genre that would sit there refusing the press.
  ///
  /// A library stored as decade, studio or parental rating is left alone by
  /// both. This control speaks about genre rows and says nothing about those
  /// arrangements, so it has no business undoing one: the household went to
  /// a library's own toolbar and chose it, and that glyph is the per-library
  /// override.
  ///
  /// Where a grouping IS cleared, the scroll direction stored beside it goes
  /// with it. The pair was configured together and is cleared together, or a
  /// library is left grouped and vertical, which draws a category tab bar
  /// over a flat grid. A scroll direction stored for a library that never
  /// had a grouping stored is not part of that pair and is left alone.
  ///
  /// Pressing the glyph again after this stores a fresh per-library choice,
  /// and that wins from then on.
  Future<void> setGenreRowsMode(GenreRowsMode mode) async {
    final contradiction = mode.appliesToLibraries
        ? LibraryGroupBy.none
        : LibraryGroupBy.genres;
    final libraryIds = <String>[];
    for (final key in _store.keys) {
      if (key.startsWith(libraryGroupByKeyPrefix)) {
        libraryIds.add(key.substring(libraryGroupByKeyPrefix.length));
      }
    }
    for (final libraryId in libraryIds) {
      // Read through the preference rather than off the raw string: a key
      // holding a value no build understands any more reads back as the
      // default, and the default is what the library will actually draw.
      if (_store.get(libraryGroupBy(libraryId)) != contradiction) continue;
      await _store.remove('$libraryGroupByKeyPrefix$libraryId');
      await _store.remove('$libraryScrollDirectionKeyPrefix$libraryId');
    }
    await set(genreRowsMode, mode);
  }

  static final allGenresImageType = EnumPreference(
    key: 'all_genres_image_type',
    defaultValue: ImageType.thumb,
    values: ImageType.values,
  );

  static EnumPreference<FavoriteTypeFilter> favoriteTypeFilter = EnumPreference(
    key: 'favorites_type_filter',
    defaultValue: FavoriteTypeFilter.all,
    values: FavoriteTypeFilter.values,
  );

  static final defaultFavoritesFilter = Preference(
    key: 'defaultFavoritesFilter',
    defaultValue: '',
  );

  static final seerrEnabled = Preference(
    key: 'seerr_enabled',
    defaultValue: false,
  );

  static final seerrBlockNsfw = Preference(
    key: 'seerrBlockNsfw',
    defaultValue: false,
  );

  static final defaultDownloadQuality = Preference(
    key: 'download_default_quality',
    defaultValue: 'original',
  );

  static final downloadWifiOnly = Preference(
    key: 'download_wifi_only',
    defaultValue: false,
  );

  // Android TV only: the detail page keeps its download, delete, and
  // download-all actions hidden until the user opts in from
  // Settings -> Playback -> Offline Downloads. Other platforms offer
  // downloads unconditionally, and nothing about existing downloads or the
  // management screens is gated by this.
  static final tvOfflineDownloads = Preference(
    key: 'tv_offline_downloads',
    defaultValue: false,
  );

  // JSON-encoded list of server base URLs whose TLS certificate the native
  // download engine rejected (typically self-signed). Downloads for these
  // servers run on the legacy in-process engine, which accepts any cert.
  static final legacyDownloadEngineServers = Preference(
    key: 'download_legacy_engine_servers',
    defaultValue: '',
  );

  static final downloadStorageLimitMb = Preference(
    key: 'download_storage_limit_mb',
    defaultValue: 0,
  );

  // Download storage care (DOWNLOADS-2026-10-10 section 6). Device-local on
  // purpose, never synced: a phone and an iPad have different room.
  // -1 Automatic (the lower of 20% of the device or 50 GB), 0 no limit, or GB.
  static final downloadCapGb = Preference(
    key: 'download_device_cap_gb',
    defaultValue: -1,
  );

  // Days after the profile that made a download finished it before it is
  // removed automatically; 0 never.
  static final downloadRemoveWatchedDays = Preference(
    key: 'download_remove_watched_days',
    defaultValue: 7,
  );

  static final downloadConcurrentCount = Preference(
    key: 'download_concurrent_count',
    defaultValue: 2,
  );

  /// The user's download concurrency, clamped to the supported range. The
  /// app-level scheduler and the native engine's holding queue must both use
  /// this single resolver so their limits can never drift apart.
  int get effectiveDownloadConcurrentCount =>
      get(downloadConcurrentCount).clamp(1, 8).toInt();

  static final reportDownloadsAsActivity = Preference(
    key: 'download_report_as_activity',
    defaultValue: true,
  );

  // Byte budget for the on-disk image cache, in megabytes. 0 disables the
  // budget and falls back to the cache manager's object-count cap.
  static final imageCacheLimitMb = Preference(
    key: 'image_cache_limit_mb',
    defaultValue: 350,
  );

  static final customDownloadPath = Preference(
    key: 'download_custom_path',
    defaultValue: '',
  );

  // macOS only: base64 security-scoped bookmark for the custom download folder,
  // so the sandboxed app can regain write access to it across launches.
  static final customDownloadPathBookmark = Preference(
    key: 'download_custom_path_bookmark',
    defaultValue: '',
  );

  static final windowWidth = Preference(key: 'window_width', defaultValue: 0.0);

  static final windowHeight = Preference(
    key: 'window_height',
    defaultValue: 0.0,
  );

  static final windowX = Preference(key: 'window_x', defaultValue: 0.0);

  static final windowY = Preference(key: 'window_y', defaultValue: 0.0);

  static final windowFullscreen = Preference(
    key: 'window_fullscreen',
    defaultValue: false,
  );

  static final windowMaximized = Preference(
    key: 'window_maximized',
    defaultValue: false,
  );

  static final syncPlayAdvancedCorrectionEnabled = Preference(
    key: 'syncplay_advanced_correction_enabled',
    defaultValue: true,
  );

  static final displayAudioLatest = Preference(
    key: 'pref_audio_display_latest',
    defaultValue: true,
  );

  static final displayAudioLastPlayed = Preference(
    key: 'pref_audio_display_last_played',
    defaultValue: true,
  );

  static final displayAudioFavorites = Preference(
    key: 'pref_audio_display_favorites',
    defaultValue: true,
  );

  static final displayAudioPlaylists = Preference(
    key: 'pref_audio_display_playlists',
    defaultValue: true,
  );

  static final displayAudioAlbumArtists = Preference(
    key: 'pref_audio_display_album_artists',
    defaultValue: true,
  );

  static final displayAudioArtists = Preference(
    key: 'pref_audio_display_artists',
    defaultValue: true,
  );

  static final displayAudioAlbums = Preference(
    key: 'pref_audio_display_albums',
    defaultValue: true,
  );

  static final audioSortOption = Preference<String>(
    key: 'pref_audio_sort_option',
    defaultValue: 'name',
  );

  static final personPageSortOption = Preference<String>(
    key: 'pref_person_page_sort_option',
    defaultValue: 'alphabetical',
  );

  static final personPageGroupItems = Preference<bool>(
    key: 'pref_person_page_group_items',
    defaultValue: false,
  );

  SeriesTrackPreference getSeriesSubtitlePreference(String seriesId) {
    final pref = Preference(
      key: 'pref_series_subtitle_lang_$seriesId',
      defaultValue: '',
    );
    final raw = _store.get(pref);
    return SeriesTrackPreference.fromRawString(raw);
  }

  Future<void> setSeriesSubtitlePreference(
    String seriesId,
    SeriesTrackPreference pref,
  ) async {
    final key = Preference(
      key: 'pref_series_subtitle_lang_$seriesId',
      defaultValue: '',
    );
    await _store.set(key, pref.toRawString());
    notifyListeners();
  }

  /// The soundtrack the household picked on a live channel, as
  /// `LiveChannelAudioChoice.toRawString` spells it (`spa`, `track:2`), or
  /// empty for none. Per channel, on this device: a Spanish-language channel
  /// stays Spanish and a channel whose second service was picked once stays
  /// on it, without the choice following the viewer to every other channel.
  String getLiveChannelAudioChoice(String channelId) {
    final pref = Preference<String>(
      key: 'pref_live_channel_audio_$channelId',
      defaultValue: '',
    );
    return _store.get(pref);
  }

  /// Remembers (or, with null or empty, forgets) the soundtrack picked on a
  /// live channel. Forgetting is how a return to the household's own language
  /// is stored: the player opens on that language anyway.
  Future<void> setLiveChannelAudioChoice(String channelId, String? raw) async {
    final key = Preference<String>(
      key: 'pref_live_channel_audio_$channelId',
      defaultValue: '',
    );
    if (raw == null || raw.isEmpty) {
      await _store.remove(key.key);
    } else {
      await _store.set(key, raw);
    }
    notifyListeners();
  }

  SeriesTrackPreference getSeriesAudioPreference(String seriesId) {
    final pref = Preference(
      key: 'pref_series_audio_lang_$seriesId',
      defaultValue: '',
    );
    final raw = _store.get(pref);
    return SeriesTrackPreference.fromRawString(raw);
  }

  Future<void> setSeriesAudioPreference(String seriesId, SeriesTrackPreference pref) async {
    final key = Preference(
      key: 'pref_series_audio_lang_$seriesId',
      defaultValue: '',
    );
    await _store.set(key, pref.toRawString());
    notifyListeners();
  }

  int getItemSubtitleStreamIndex(String itemId) {
    final pref = Preference<int>(
      key: 'pref_item_subtitle_index_$itemId',
      defaultValue: -2,
    );
    return _store.get(pref);
  }

  Future<void> setItemSubtitleStreamIndex(String itemId, int? index) async {
    final pref = Preference<int>(
      key: 'pref_item_subtitle_index_$itemId',
      defaultValue: -2,
    );
    if (index == null) {
      await _store.delete(pref);
    } else {
      await _store.set(pref, index);
    }
    notifyListeners();
  }

  int getItemAudioStreamIndex(String itemId) {
    final pref = Preference<int>(
      key: 'pref_item_audio_index_$itemId',
      defaultValue: -2,
    );
    return _store.get(pref);
  }

  Future<void> setItemAudioStreamIndex(String itemId, int? index) async {
    final pref = Preference<int>(
      key: 'pref_item_audio_index_$itemId',
      defaultValue: -2,
    );
    if (index == null) {
      await _store.delete(pref);
    } else {
      await _store.set(pref, index);
    }
    notifyListeners();
  }

  static final hiddenContinueWatchingItems = Preference<String>(
    key: 'hidden_continue_watching_items',
    defaultValue: '{}',
  );

  static final hiddenNextUpSeries = Preference<String>(
    key: 'hidden_next_up_series',
    defaultValue: '{}',
  );

  // Where these lists live (handoff spec
  // .spec/HANDOFF-SHARED-STATE-2026-09-25.md, section 1): on the server, in
  // the Moonbase plugin's per-user settings. They are synced fields
  // (synced_fields.dart), pushed a second after any change and pulled at
  // every launch; Moonbase lifts every profile's copy into the user's global
  // profile and merges them (MoonfinSettingsService.MoveContentHidingToGlobal),
  // so a phone reading GET /Moonfin/Settings/Resolved/mobile sees the TV's
  // hides. The copy stored here is the offline cache Home filters with.
  // Every change below is also written to the journal
  // (hidden_content_journal.dart) until a push carrying it lands, so a hide
  // made offline survives the next launch's pull.

  // Typed declarations on purpose: these two are bookkeeping, not settings,
  // so they stay out of the settings-matrix registry (its scanner matches
  // `static final name = Preference(`), like pluginSyncInitializedForServer.
  static final Preference<String> _hiddenContentJournalPref = Preference(
    key: 'hidden_content_pending_ops',
    defaultValue: '',
  );

  static final Preference<bool> _hiddenContentMigratedPref = Preference(
    key: 'hidden_content_migrated_v1',
    defaultValue: false,
  );

  /// This device's hides and unhides the server has not confirmed yet.
  HiddenContentJournal get hiddenContentJournal =>
      HiddenContentJournal.decode(_getStored(_hiddenContentJournalPref));

  bool get hasPendingHiddenContent => !hiddenContentJournal.isEmpty;

  // Journal writes go straight to the store with no listener notification:
  // the journal is bookkeeping, not a setting, and a notification would
  // schedule a settings push of its own.
  Future<void> _writeHiddenContentJournal(HiddenContentJournal journal) =>
      _store.set(getEffectivePreference(_hiddenContentJournalPref),
          journal.encode());

  Future<void> _recordHiddenContent(
    HiddenContentList list,
    String id, {
    required bool hide,
    required String at,
  }) =>
      _writeHiddenContentJournal(
        hiddenContentJournal.record(list, id, hide: hide, at: at),
      );

  /// Forgets the changes recorded at or before [seq], once a push that was
  /// built after [seq] was read has landed on the server.
  Future<void> clearHiddenContentJournalThrough(int seq) async {
    final journal = hiddenContentJournal;
    if (journal.isEmpty) return;
    await _writeHiddenContentJournal(journal.clearedThrough(seq));
  }

  /// Lays the journal over the lists that were just applied from the server.
  /// Called by PluginSyncService inside its apply pass, so these writes are
  /// not read back as a local edit. Returns whether anything is still waiting
  /// for the server.
  bool replayPendingHiddenContent() {
    final journal = hiddenContentJournal;
    if (journal.isEmpty) return false;
    final cw = journal.replay(
      HiddenContentList.continueWatching,
      getHiddenContinueWatchingItems(),
    );
    final nu = journal.replay(
      HiddenContentList.nextUp,
      getHiddenNextUpSeries(),
    );
    _store.set(
      getEffectivePreference(hiddenContinueWatchingItems),
      jsonEncode(cw),
    );
    _store.set(getEffectivePreference(hiddenNextUpSeries), jsonEncode(nu));
    return true;
  }

  /// One-time migration, per server and user: every card this device has
  /// hidden goes into the journal as a hide, so the first pull after this
  /// release keeps it and the push that follows puts it in the server's
  /// global list, where a phone reads it. Before Moonbase 2.3 the lists sat in
  /// the device's own profile ("tv") and a phone profile never saw them.
  /// Returns true when it ran.
  Future<bool> migrateHiddenContentToServerOnce() async {
    if (_getStored(_hiddenContentMigratedPref)) return false;
    // No active server and user yet: nothing to scope the flag to, so wait.
    if (_scopedPreference(_hiddenContentMigratedPref) == null) return false;
    var journal = hiddenContentJournal;
    getHiddenContinueWatchingItems().forEach((id, at) {
      journal = journal.record(
        HiddenContentList.continueWatching,
        id,
        hide: true,
        at: at,
      );
    });
    getHiddenNextUpSeries().forEach((id, at) {
      journal = journal.record(HiddenContentList.nextUp, id, hide: true, at: at);
    });
    await _writeHiddenContentJournal(journal);
    await _store.set(getEffectivePreference(_hiddenContentMigratedPref), true);
    return true;
  }

  Map<String, String> getHiddenContinueWatchingItems() {
    try {
      final jsonStr = get(hiddenContinueWatchingItems);
      final map = jsonDecode(jsonStr) as Map;
      return map.cast<String, String>();
    } catch (_) {
      return {};
    }
  }

  Future<void> hideFromContinueWatching(String id) async {
    final items = getHiddenContinueWatchingItems();
    final at = DateTime.now().toUtc().toIso8601String();
    items[id] = at;
    // Journal first: if the process dies between the two writes, the next
    // launch still replays the hide.
    await _recordHiddenContent(
      HiddenContentList.continueWatching,
      id,
      hide: true,
      at: at,
    );
    await set(hiddenContinueWatchingItems, jsonEncode(items));
  }

  Future<void> unhideFromContinueWatching(String id) async {
    final items = getHiddenContinueWatchingItems();
    if (items.remove(id) != null) {
      await _recordHiddenContent(
        HiddenContentList.continueWatching,
        id,
        hide: false,
        at: DateTime.now().toUtc().toIso8601String(),
      );
      await set(hiddenContinueWatchingItems, jsonEncode(items));
    }
  }

  Map<String, String> getHiddenNextUpSeries() {
    try {
      final jsonStr = get(hiddenNextUpSeries);
      final map = jsonDecode(jsonStr) as Map;
      return map.cast<String, String>();
    } catch (_) {
      return {};
    }
  }

  Future<void> hideFromNextUp(String seriesId) async {
    final series = getHiddenNextUpSeries();
    final at = DateTime.now().toUtc().toIso8601String();
    series[seriesId] = at;
    await _recordHiddenContent(
      HiddenContentList.nextUp,
      seriesId,
      hide: true,
      at: at,
    );
    await set(hiddenNextUpSeries, jsonEncode(series));
  }

  Future<void> unhideFromNextUp(String seriesId) async {
    final series = getHiddenNextUpSeries();
    if (series.remove(seriesId) != null) {
      await _recordHiddenContent(
        HiddenContentList.nextUp,
        seriesId,
        hide: false,
        at: DateTime.now().toUtc().toIso8601String(),
      );
      await set(hiddenNextUpSeries, jsonEncode(series));
    }
  }

  /// The other half of *Remove from Home Screen*: playing the thing puts it
  /// back. Called from the playback queue listener in main.dart the moment
  /// something starts, so the hide lasts exactly until the thing is next
  /// played and no longer. Both keys the remove row wrote are cleared: the
  /// item's own id, and its show's id when it has one, from both lists,
  /// because [filterContinueWatching] matches either key.
  Future<void> unhideAfterPlaybackStarted(AggregatedItem item) async {
    await unhideFromContinueWatching(item.id);
    final seriesId = item.seriesId;
    if (seriesId != null && seriesId.isNotEmpty) {
      await unhideFromContinueWatching(seriesId);
      await unhideFromNextUp(seriesId);
    }
  }

  List<AggregatedItem> filterContinueWatching(List<AggregatedItem> items) {
    final hidden = getHiddenContinueWatchingItems();
    if (hidden.isEmpty) return items;

    final toRemove = <String>{};
    final result = <AggregatedItem>[];

    for (final item in items) {
      final id = item.id;
      final seriesId = item.seriesId;

      String? matchedKey;
      if (hidden.containsKey(id)) {
        matchedKey = id;
      } else if (seriesId != null && hidden.containsKey(seriesId)) {
        matchedKey = seriesId;
      }

      if (matchedKey != null) {
        final lastPlayedStr =
            item.rawData['UserData']?['LastPlayedDate'] as String?;
        if (lastPlayedStr != null && lastPlayedStr.isNotEmpty) {
          final lastPlayed = DateTime.tryParse(lastPlayedStr);
          final hiddenAt = DateTime.tryParse(hidden[matchedKey]!);
          if (lastPlayed != null &&
              hiddenAt != null &&
              lastPlayed.isAfter(hiddenAt)) {
            toRemove.add(matchedKey);
            result.add(item);
            continue;
          }
        }
        continue;
      }
      result.add(item);
    }

    if (toRemove.isNotEmpty) {
      unawaited(() async {
        final current = getHiddenContinueWatchingItems();
        final at = DateTime.now().toUtc().toIso8601String();
        var changed = false;
        for (final k in toRemove) {
          if (current.remove(k) != null) {
            changed = true;
            // Journalled like any unhide (handoff spec section 1), so the
            // next launch's pull cannot put the card back before the push.
            await _recordHiddenContent(
              HiddenContentList.continueWatching,
              k,
              hide: false,
              at: at,
            );
          }
        }
        if (changed) {
          await set(hiddenContinueWatchingItems, jsonEncode(current));
        }
      }());
    }

    return result;
  }

  List<AggregatedItem> filterNextUp(List<AggregatedItem> items) {
    final hidden = getHiddenNextUpSeries();
    if (hidden.isEmpty) return items;

    final toRemove = <String>{};
    final result = <AggregatedItem>[];

    for (final item in items) {
      final seriesId = item.seriesId;

      if (seriesId != null && hidden.containsKey(seriesId)) {
        final lastPlayedStr =
            item.rawData['UserData']?['LastPlayedDate'] as String?;
        if (lastPlayedStr != null && lastPlayedStr.isNotEmpty) {
          final lastPlayed = DateTime.tryParse(lastPlayedStr);
          final hiddenAt = DateTime.tryParse(hidden[seriesId]!);
          if (lastPlayed != null &&
              hiddenAt != null &&
              lastPlayed.isAfter(hiddenAt)) {
            toRemove.add(seriesId);
            result.add(item);
            continue;
          }
        }
        continue;
      }
      result.add(item);
    }

    if (toRemove.isNotEmpty) {
      unawaited(() async {
        final current = getHiddenNextUpSeries();
        final at = DateTime.now().toUtc().toIso8601String();
        var changed = false;
        for (final k in toRemove) {
          if (current.remove(k) != null) {
            changed = true;
            // Journalled like any unhide (handoff spec section 1).
            await _recordHiddenContent(
              HiddenContentList.nextUp,
              k,
              hide: false,
              at: at,
            );
          }
        }
        if (changed) {
          await set(hiddenNextUpSeries, jsonEncode(current));
        }
      }());
    }

    return result;
  }
}
