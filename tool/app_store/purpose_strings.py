#!/usr/bin/env python3
"""Purpose strings (NS*UsageDescription) for every protected API a built app's binaries reference.

  purpose_strings.py check <Runner.app>     FAIL lines on stderr, WARN lines on stdout; exit 1 on any FAIL
  purpose_strings.py table                  the table, one row per line (for the readiness spec)

App Store Connect's processing scan mails ITMS-90683 ("Missing purpose string in Info.plist") when a
binary in the app merely REFERENCES a protected API, whether or not the app ever calls it: build
2026111604 drew it for CLLocationManager (DKCamera, through file_picker), 2026111606 for the
requestAlwaysAuthorization selector (permission_handler's location strategy). Both passed the checks
of the day, so this table covers every protected-resource family Apple documents, not only the two
that have bitten.

How a reference is found, per bundle (the app and each extension, each against its own Info.plist):
the bundle's executable, every framework and dylib it embeds:
  class     an undefined Objective-C class, `nm -u` _OBJC_CLASS_$_<name>
  function  an undefined C function, `nm -u` _<name>
  selector  the selector's NUL-ended name in the binary's bytes (__objc_methname), not the tail of a
            longer one
  swift     a substring of an undefined (Swift-mangled) symbol, for Swift-only types

Each row says which keys satisfy it: 'any' (one of them is enough) or 'all' (every one is needed:
Always location needs When In Use too). Its level:
  fail  Apple's documentation requires the key for that API, and its reference is what the processing
        scan reads (ITMS-90683). The archive and the preflight stop.
  warn  Apple's documentation requires the key before the API is USED (the app is killed at the call
        without it), but the scan has not mailed about it: 2026111604 to 2026111607 referenced
        LAContext, MPMediaPickerController and UIImageWriteToSavedPhotosAlbum without the key and drew
        no warning. Printed every run, so a decision is made; PURPOSE_STRICT=1 turns them into FAILs.
        preflight.sh sets PURPOSE_STRICT=1 unless told otherwise (since 2026-11-17, when the three
        got their strings).

Sources: each row names its Apple page; the families are listed in "Requesting access to protected
resources" (https://developer.apple.com/documentation/uikit/requesting-access-to-protected-resources)
and the keys in the Information Property List reference
(https://developer.apple.com/documentation/bundleresources/information-property-list). Read
2026-11-17; .spec/APP-STORE-READINESS-2026-11-16.md, "Preflight", has the inventory.
"""
import glob
import os
import plistlib
import re
import subprocess
import sys

KEYDOC = 'https://developer.apple.com/documentation/bundleresources/information-property-list/'


def _doc(key):
    return KEYDOC + key.lower()


WHEN_IN_USE = 'NSLocationWhenInUseUsageDescription'
ALWAYS = 'NSLocationAlwaysAndWhenInUseUsageDescription'

# (family, kind, name, keys, mode, level, note). The source URL is the first key's page unless the
# note gives another.
ROWS = [
    # Location. The Always string alone does not do: iOS 11 and later want When In Use for any
    # location use, and Always on top of it.
    ('location', 'class', 'CLLocationManager', (WHEN_IN_USE,), 'any', 'fail', 'ITMS-90683 on 2026111604 (DKCamera)'),
    ('location', 'selector', 'requestWhenInUseAuthorization', (WHEN_IN_USE,), 'all', 'fail', ''),
    ('location', 'selector', 'requestAlwaysAuthorization', (WHEN_IN_USE, ALWAYS), 'all', 'fail',
     'ITMS-90683 on 2026111606 (permission_handler)'),
    ('location', 'swift', '12CoreLocation16CLLocationUpdate', (WHEN_IN_USE,), 'any', 'fail', 'CLLocationUpdate (iOS 17)'),
    ('location', 'swift', '12CoreLocation9CLMonitor', (WHEN_IN_USE,), 'any', 'fail', 'CLMonitor (iOS 17)'),
    # Camera and microphone.
    ('camera', 'class', 'AVCaptureDevice', ('NSCameraUsageDescription',), 'any', 'fail', ''),
    ('microphone', 'selector', 'requestRecordPermission:', ('NSMicrophoneUsageDescription',), 'all', 'fail',
     'AVAudioSession'),
    ('microphone', 'selector', 'requestRecordPermissionWithCompletionHandler:', ('NSMicrophoneUsageDescription',),
     'all', 'fail', 'AVAudioApplication (iOS 17)'),
    ('microphone', 'class', 'AVAudioRecorder', ('NSMicrophoneUsageDescription',), 'any', 'fail', ''),
    # Photos. Picking with PHPickerViewController needs no string (it runs out of process).
    ('photos', 'class', 'PHPhotoLibrary', ('NSPhotoLibraryUsageDescription',), 'any', 'fail', ''),
    ('photos-add', 'function', 'UIImageWriteToSavedPhotosAlbum', ('NSPhotoLibraryAddUsageDescription',), 'any',
     'warn', 'add-only access; 2026111604-07 referenced it (DKPhotoGallery) without the key, no mail'),
    ('photos-add', 'function', 'UISaveVideoAtPathToSavedPhotosAlbum', ('NSPhotoLibraryAddUsageDescription',),
     'any', 'warn', 'add-only access'),
    # Contacts, calendars, reminders.
    ('contacts', 'class', 'CNContactStore', ('NSContactsUsageDescription',), 'any', 'fail', ''),
    ('contacts', 'function', 'ABAddressBookCreateWithOptions', ('NSContactsUsageDescription',), 'any', 'fail',
     'AddressBook (deprecated)'),
    ('calendars', 'class', 'EKEventStore', ('NSCalendarsFullAccessUsageDescription',
                                            'NSCalendarsWriteOnlyAccessUsageDescription',
                                            'NSCalendarsUsageDescription', 'NSRemindersFullAccessUsageDescription',
                                            'NSRemindersUsageDescription'), 'any', 'fail', ''),
    ('calendars', 'selector', 'requestFullAccessToEventsWithCompletion:',
     ('NSCalendarsFullAccessUsageDescription',), 'all', 'fail', 'iOS 17'),
    ('calendars', 'selector', 'requestWriteOnlyAccessToEventsWithCompletion:',
     ('NSCalendarsWriteOnlyAccessUsageDescription',), 'all', 'fail', 'iOS 17'),
    ('reminders', 'selector', 'requestFullAccessToRemindersWithCompletion:',
     ('NSRemindersFullAccessUsageDescription',), 'all', 'fail', 'iOS 17'),
    # Bluetooth.
    ('bluetooth', 'class', 'CBCentralManager', ('NSBluetoothAlwaysUsageDescription',), 'any', 'fail', ''),
    ('bluetooth', 'class', 'CBPeripheralManager', ('NSBluetoothAlwaysUsageDescription',), 'any', 'fail', ''),
    # Motion and fitness. CMMotionManager (accelerometer, gyro) needs no string; the iOS Runner has it.
    ('motion', 'class', 'CMMotionActivityManager', ('NSMotionUsageDescription',), 'any', 'fail', ''),
    ('motion', 'class', 'CMPedometer', ('NSMotionUsageDescription',), 'any', 'fail', ''),
    ('motion', 'class', 'CMHeadphoneMotionManager', ('NSMotionUsageDescription',), 'any', 'fail', ''),
    ('motion', 'class', 'CMAltimeter', ('NSMotionUsageDescription',), 'any', 'warn', 'relative altitude'),
    # Speech.
    ('speech', 'class', 'SFSpeechRecognizer', ('NSSpeechRecognitionUsageDescription',), 'any', 'fail', ''),
    # Media library (Apple Music).
    ('media-library', 'class', 'MPMediaLibrary', ('NSAppleMusicUsageDescription',), 'any', 'fail', ''),
    ('media-library', 'class', 'MPMediaQuery', ('NSAppleMusicUsageDescription',), 'any', 'fail', ''),
    ('media-library', 'class', 'SKCloudServiceController', ('NSAppleMusicUsageDescription',), 'any', 'fail', ''),
    ('media-library', 'swift', '8MusicKit18MusicAuthorization', ('NSAppleMusicUsageDescription',), 'any', 'fail',
     'MusicKit'),
    ('media-library', 'class', 'MPMediaPickerController', ('NSAppleMusicUsageDescription',), 'any', 'warn',
     'file_picker audio picking; 2026111604-07 referenced it without the key, no mail'),
    # Face ID. LAContext also does device passcode and Touch ID, which need no string.
    ('face-id', 'class', 'LAContext', ('NSFaceIDUsageDescription',), 'any', 'warn',
     'only Face ID needs it; 2026111604-07 referenced LAContext without the key, no mail'),
    # Tracking (tool/privacy/check_app_bundle.sh refuses ATT outright as well).
    ('tracking', 'class', 'ATTrackingManager', ('NSUserTrackingUsageDescription',), 'any', 'fail', ''),
    # Health, HomeKit, NFC, Siri, and the rest.
    ('health', 'class', 'HKHealthStore', ('NSHealthShareUsageDescription', 'NSHealthUpdateUsageDescription'), 'any',
     'fail', ''),
    ('homekit', 'class', 'HMHomeManager', ('NSHomeKitUsageDescription',), 'any', 'fail', ''),
    ('nfc', 'class', 'NFCNDEFReaderSession', ('NFCReaderUsageDescription',), 'any', 'fail', ''),
    ('nfc', 'class', 'NFCTagReaderSession', ('NFCReaderUsageDescription',), 'any', 'fail', ''),
    ('nfc', 'class', 'NFCVASReaderSession', ('NFCReaderUsageDescription',), 'any', 'fail', ''),
    ('siri', 'selector', 'requestSiriAuthorization:', ('NSSiriUsageDescription',), 'all', 'fail', 'INPreferences'),
    ('nearby-interaction', 'class', 'NISession', ('NSNearbyInteractionUsageDescription',), 'any', 'fail', ''),
    ('focus-status', 'class', 'INFocusStatusCenter', ('NSFocusStatusUsageDescription',), 'any', 'fail', ''),
    ('sensorkit', 'class', 'SRSensorReader', ('NSSensorKitUsageDescription',), 'any', 'fail', ''),
    ('tv-provider', 'class', 'VSAccountManager', ('NSVideoSubscriberAccountUsageDescription',), 'any', 'fail',
     'tvOS and iOS'),
    ('identity', 'class', 'PKIdentityAuthorizationController', ('NSIdentityUsageDescription',), 'any', 'warn', ''),
    ('game-center-friends', 'selector', 'loadFriendsAuthorizationStatus:', ('NSGKFriendListUsageDescription',),
     'all', 'warn', 'GKLocalPlayer'),
    ('local-network', 'class', 'NWBrowser', ('NSLocalNetworkUsageDescription',), 'any', 'warn',
     'Bonjour browsing; preflight.py also wants the string whenever NSBonjourServices is set'),
    ('local-network', 'class', 'NSNetServiceBrowser', ('NSLocalNetworkUsageDescription',), 'any', 'warn', ''),
]

FAMILIES = sorted({r[0] for r in ROWS})


def _executable(bundle):
    try:
        with open(os.path.join(bundle, 'Info.plist'), 'rb') as f:
            name = plistlib.load(f).get('CFBundleExecutable')
    except (OSError, plistlib.InvalidFileException):
        return None
    path = os.path.join(bundle, name) if name else None
    return path if path and os.path.isfile(path) else None


def binaries(bundle):
    """The bundle's executable and every framework or dylib it embeds
    (not its app extensions: each is checked against its own plist)."""
    out = [_executable(bundle)]
    for fw in sorted(glob.glob(os.path.join(bundle, 'Frameworks', '*.framework'))):
        out.append(_executable(fw))
    out += sorted(glob.glob(os.path.join(bundle, 'Frameworks', '*.dylib')))
    out += sorted(glob.glob(os.path.join(bundle, '*.debug.dylib')))
    return [b for b in out if b]


def undefined_symbols(binary):
    return set(subprocess.run(['xcrun', 'nm', '-u', '-j', binary],
                              capture_output=True, text=True).stdout.split())


def _selector_in(data, sel):
    # The whole name, ended by NUL and not the tail of a longer selector
    # (the first name in __objc_methname follows the previous section's bytes).
    return re.search(rb'(?<![A-Za-z0-9_:])' + re.escape(sel.encode()) + rb'\0', data) is not None


def references(binary):
    """The ROWS whose API this binary references."""
    syms = undefined_symbols(binary)
    with open(binary, 'rb') as f:
        data = f.read()
    hit = []
    for row in ROWS:
        _, kind, name = row[:3]
        if kind == 'class':
            found = '_OBJC_CLASS_$_' + name in syms
        elif kind == 'function':
            found = '_' + name in syms
        elif kind == 'selector':
            found = _selector_in(data, name)
        else:  # swift
            found = any(name in s for s in syms)
        if found:
            hit.append(row)
    return hit


def usage_problems(bundle):
    """[(level, what, binary, wanted keys, joiner)] for every referenced API whose keys are missing
    from [bundle]'s Info.plist ('any' rows: none present; 'all' rows: the missing ones)."""
    with open(os.path.join(bundle, 'Info.plist'), 'rb') as f:
        d = plistlib.load(f)
    has = lambda k: bool(str(d.get(k, '')).strip())
    found = []
    for binary in binaries(bundle):
        rel = os.path.relpath(binary, bundle)
        for family, kind, name, keys, mode, level, _ in references(binary):
            what = {'class': name, 'function': f'function {name}', 'selector': f'selector {name}',
                    'swift': f'Swift symbol {name}'}[kind]
            if mode == 'any':
                if not any(has(k) for k in keys):
                    found.append((level, what, rel, keys, ' or '))
            else:
                missing = tuple(k for k in keys if not has(k))
                if missing:
                    found.append((level, what, rel, missing, ' and no '))
    return found


def check(app):
    """Prints every problem; returns the number of FAILs (WARNs count too under PURPOSE_STRICT=1)."""
    strict = os.environ.get('PURPOSE_STRICT') == '1'
    bundles = [app] + sorted(glob.glob(os.path.join(app, 'PlugIns', '*.appex')))
    bad = warned = 0
    for b in bundles:
        for level, what, binary, keys, joiner in usage_problems(b):
            line = (f'{binary} references {what} but {os.path.basename(b)}/Info.plist '
                    f'has no {joiner.join(keys)}')
            if level == 'fail' or strict:
                print(f'FAIL: {line} (ITMS-90683)', file=sys.stderr)
                bad += 1
            else:
                print(f'WARN: {line} (Apple requires it before the call; the scan has not mailed about it)')
                warned += 1
    if not bad:
        print(f'usage strings ok: every protected API referenced in {len(bundles)} bundle(s) has its string'
              f' ({len(ROWS)} APIs in {len(FAMILIES)} families checked, {warned} warning(s))')
    return bad


def main(argv):
    if len(argv) == 2 and argv[1] == 'table':
        for family, kind, name, keys, mode, level, note in ROWS:
            print(f'{family}\t{kind} {name}\t{(" and " if mode == "all" else " or ").join(keys)}\t{level}\t'
                  f'{_doc(keys[0])}\t{note}')
        return 0
    if len(argv) != 3 or argv[1] != 'check':
        print(__doc__, file=sys.stderr)
        return 2
    return 1 if check(argv[2].rstrip('/')) else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
