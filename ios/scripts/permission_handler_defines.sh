# Sourced (never run) by every iOS build: tool/app_store/archive.sh,
# build-ios.sh, tool/gate.sh and tool/ios_free_team/build_and_install.sh.
#
# permission_handler_apple (SwiftPM) picks the permissions it compiles in its
# Package.swift: an environment variable PERMISSION_<NAME> first ("0" off,
# anything else on), else ON whenever the matching usage string is in
# ios/Runner/Info.plist. So a usage string added for another reason compiles
# that permission's strategy in. Build 2026111606: the location string DKCamera
# needs (ITMS-90683 on 2026111604) switched on PERMISSION_LOCATION and
# PERMISSION_LOCATION_WHENINUSE, LocationPermissionStrategy came in with
# requestAlwaysAuthorization, and App Store Connect then wanted
# NSLocationAlwaysAndWhenInUseUsageDescription (ITMS-90683 again).
#
# Moon TV asks permission_handler for the microphone only (search by voice,
# lib/data/services/voice_search_controller.dart; Permission.storage is asked
# on Android 10 and below only). Every other permission is set off here, so
# what compiles never follows Info.plist. To use another Permission.x on iOS,
# switch its line to 1 here in the same change.
#
# The manifest's answer is cached in Xcode's DerivedData (SourcePackages): a
# change here reaches a build only with a fresh DerivedData. archive.sh makes
# one for every archive; elsewhere delete the Runner-* folder in DerivedData.
# Xcode opened from the Dock never sees these: an App Store build is
# archive.sh's.
export PERMISSION_MICROPHONE=1
export PERMISSION_LOCATION=0
export PERMISSION_LOCATION_WHENINUSE=0
export PERMISSION_LOCATION_ALWAYS=0
export PERMISSION_CAMERA=0
export PERMISSION_PHOTOS=0
export PERMISSION_PHOTOS_ADD_ONLY=0
export PERMISSION_SPEECH_RECOGNIZER=0
export PERMISSION_NOTIFICATIONS=0
export PERMISSION_CRITICAL_ALERTS=0
export PERMISSION_EVENTS=0
export PERMISSION_EVENTS_FULL_ACCESS=0
export PERMISSION_REMINDERS=0
export PERMISSION_CONTACTS=0
export PERMISSION_MEDIA_LIBRARY=0
export PERMISSION_SENSORS=0
export PERMISSION_BLUETOOTH=0
export PERMISSION_APP_TRACKING_TRANSPARENCY=0
export PERMISSION_ASSISTANT=0
