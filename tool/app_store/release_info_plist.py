#!/usr/bin/env python3
"""Release hygiene for a built app's Info.plist, for App Store archives.

  release_info_plist.py fix   <Runner.app> <carplay: '' | audio | video>
  release_info_plist.py check <Runner.app> <carplay: '' | audio | video>

1. The Dart VM service Bonjour types (_dartVmService._tcp, _dartobservatory._tcp)
   go. tvos/Runner/Info.plist lists them so `flutter attach` reaches a PROFILE
   build on a real Apple TV; a release has no VM service, and App Review should
   not meet a Bonjour type the app never uses.
2. With CARPLAY unset, the CarPlay scene (CPTemplateApplicationSceneSessionRoleApplication)
   and MoonTVCarPlayCategory go: without the CarPlay entitlement, declaring a
   CarPlay scene describes a capability the build does not have.
   With CARPLAY=audio|video both stay (archive.sh checks the category matches).

3. (check only) Every privacy-guarded API a bundle's binaries reference has its
   usage string in that bundle's Info.plist (purpose_strings.py: the table of
   every protected API family Apple documents, since 2026-11-17). App Store Connect warns (ITMS-90683)
   when a binary references, say, CLLocationManager and the plist has no
   NSLocationWhenInUseUsageDescription, even if the app never calls it: build
   2026111604 drew that warning through DKCamera (file_picker ->
   DKImagePickerController). Found with `nm -u` (undefined _OBJC_CLASS_$_ symbols)
   on the bundle's executable and on every framework and dylib it embeds. `fix`
   cannot add a string (the words belong in the source plist), so a missing one
   fails the check and with it the archive.
   Location is checked by what the binary can ask for, not only by the class:
   CLLocationManager or the requestWhenInUseAuthorization selector needs
   NSLocationWhenInUseUsageDescription, and the requestAlwaysAuthorization
   selector needs NSLocationAlwaysAndWhenInUseUsageDescription as well (Apple
   wants both for Always). Build 2026111606 drew ITMS-90683 for the Always
   string: permission_handler's location strategy, compiled in because the
   When In Use string had been added (its Package.swift turns a permission on
   for any matching plist key; ios/scripts/permission_handler_defines.sh now
   decides instead). Selectors are found as NUL-ended names in the binary's
   bytes (__objc_methname), as Apple's scan sees them.

`fix` edits the plist in place (keeping its format) and prints what it removed;
the caller re-signs. `check` fails if any of it is still there.
"""
import os
import plistlib
import sys

DEBUG_BONJOUR = ('_dartVmService._tcp', '_dartobservatory._tcp')
CARPLAY_ROLE = 'CPTemplateApplicationSceneSessionRoleApplication'


def problems(d, carplay):
    out = [s for s in d.get('NSBonjourServices', []) if s in DEBUG_BONJOUR]
    if not carplay:
        if 'MoonTVCarPlayCategory' in d:
            out.append('MoonTVCarPlayCategory')
        roles = d.get('UIApplicationSceneManifest', {}).get('UISceneConfigurations', {})
        if CARPLAY_ROLE in roles:
            out.append(CARPLAY_ROLE)
    return out


# The usage-string rule (ITMS-90683) lives in purpose_strings.py, with the table of every protected
# API family; preflight.sh runs it too. Imported from this script's own folder (python3 -I leaves the
# script's folder off sys.path).
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from purpose_strings import check as check_usage  # noqa: E402


def main(argv):
    if len(argv) != 4 or argv[1] not in ('fix', 'check'):
        print(__doc__, file=sys.stderr)
        return 2
    mode, app, carplay = argv[1], argv[2].rstrip('/'), argv[3]
    path = app + '/Info.plist'
    with open(path, 'rb') as f:
        raw = f.read()
    fmt = plistlib.FMT_BINARY if raw.startswith(b'bplist') else plistlib.FMT_XML
    d = plistlib.loads(raw)
    found = problems(d, carplay)
    if mode == 'check':
        if found:
            print(f'FAIL: {path} still has {", ".join(found)}', file=sys.stderr)
            return 1
        if check_usage(app):
            return 1
        print(f'info.plist ok: no debug Bonjour types, CarPlay {"kept (" + carplay + ")" if carplay else "absent"}')
        return 0
    if not found:
        return 0
    if 'NSBonjourServices' in d:
        d['NSBonjourServices'] = [s for s in d['NSBonjourServices'] if s not in DEBUG_BONJOUR]
    if not carplay:
        d.pop('MoonTVCarPlayCategory', None)
        roles = d.get('UIApplicationSceneManifest', {}).get('UISceneConfigurations', {})
        roles.pop(CARPLAY_ROLE, None)
    with open(path, 'wb') as f:
        plistlib.dump(d, f, fmt=fmt)
    print(f'info.plist: removed {", ".join(found)}')
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
