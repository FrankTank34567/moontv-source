#!/usr/bin/env python3
"""Privacy manifests for every executable bundle in a built Moon TV app.

Apple, "Describing use of required reason API": "For each executable or dynamic
library in an app that uses a required reason API, the bundle that includes the
executable or dynamic library needs to include a privacy manifest file that
reports the API." The app's own PrivacyInfo.xcprivacy does not reach an embedded
framework, so each one that imports a listed API needs its own.

  privacy_manifests.py check <Runner.app> [...]   fail if any bundle that uses a
                                                  required-reason API lacks a
                                                  manifest declaring its category
  privacy_manifests.py fix   <Runner.app> [...]   copy tool/app_store/privacy/<Bundle>.xcprivacy
                                                  into each bundle that has none,
                                                  remove an empty NSPrivacyAccessedAPITypes
                                                  array from every manifest (TN3181),
                                                  then check; lists the bundles
                                                  it changed in <dir of app>/.privacy-manifests-changed
                                                  (they need re-signing)

How a use is found: `nm -u` on the bundle's executable (imported C functions and
Foundation constants), plus the Objective-C selectors on Apple's list
(systemUptime, activeInputModes, fileModificationDate) in the executable's strings. nm cannot see a
selector, so the strings test is the only one for those two. A framework the
fix step has no manifest for is an error, never a guess: its reasons have to
be read from its source and written into tool/app_store/privacy/ by hand.

Audit and sources: .spec/PRIVACY-MANIFEST-AUDIT-2026-11-07.md and
.spec/APP-STORE-READINESS-2026-11-15.md. Works on macOS with Xcode's nm.
"""
import os
import plistlib
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
TABLE = os.path.join(HERE, 'privacy')

# Apple's required-reason API list (NSPrivacyAccessedAPIType), as imported symbols.
CATEGORIES = {
    'NSPrivacyAccessedAPICategoryFileTimestamp': {
        '_stat', '_fstat', '_lstat', '_fstatat', '_getattrlist', '_getattrlistbulk',
        '_fgetattrlist', '_getattrlistat', '_stat$INODE64', '_fstat$INODE64',
        '_lstat$INODE64', '_fstatat$INODE64', '_NSFileCreationDate',
        '_NSFileModificationDate', '_NSURLContentModificationDateKey',
        '_NSURLCreationDateKey',
    },
    'NSPrivacyAccessedAPICategorySystemBootTime': {'_mach_absolute_time'},
    'NSPrivacyAccessedAPICategoryDiskSpace': {
        '_statfs', '_statvfs', '_fstatfs', '_fstatvfs', '_statfs$INODE64',
        '_fstatfs$INODE64', '_NSFileSystemFreeSize', '_NSFileSystemSize',
        '_NSURLVolumeAvailableCapacityKey',
        '_NSURLVolumeAvailableCapacityForImportantUsageKey',
        '_NSURLVolumeAvailableCapacityForOpportunisticUsageKey',
        '_NSURLVolumeTotalCapacityKey',
    },
    'NSPrivacyAccessedAPICategoryActiveKeyboards': set(),
    'NSPrivacyAccessedAPICategoryUserDefaults': {'_OBJC_CLASS_$_NSUserDefaults'},
}
SELECTORS = {
    'systemUptime': 'NSPrivacyAccessedAPICategorySystemBootTime',
    'activeInputModes': 'NSPrivacyAccessedAPICategoryActiveKeyboards',
    # NSDictionary(NSFileAttributes) -fileModificationDate, on Apple's FileTimestamp list (2026-11-17).
    # creationDate and modificationDate are on it too, but as selectors they are every model class's
    # property names (PHAsset, EKEvent ...); their constants NSFileCreationDate/NSFileModificationDate
    # are what nm finds above.
    'fileModificationDate': 'NSPrivacyAccessedAPICategoryFileTimestamp',
}
# getattrlist and friends are on both lists; either declaration covers them.
EITHER = {'_getattrlist', '_fgetattrlist', '_getattrlistat'}


def bundles(app):
    """(bundle path, executable path) for the app, its frameworks and extensions."""
    out = []

    def add(b):
        info = os.path.join(b, 'Info.plist')
        if not os.path.isfile(info):
            return
        with open(info, 'rb') as f:
            exe = plistlib.load(f).get('CFBundleExecutable')
        if exe and os.path.isfile(os.path.join(b, exe)):
            out.append((b, os.path.join(b, exe)))

    def walk(root):
        add(root)
        for sub in ('Frameworks', 'PlugIns', 'Extensions'):
            d = os.path.join(root, sub)
            if not os.path.isdir(d):
                continue
            for name in sorted(os.listdir(d)):
                p = os.path.join(d, name)
                if name.endswith('.framework'):
                    add(p)
                elif name.endswith('.appex'):
                    walk(p)
                elif name.endswith('.dylib'):
                    out.append((root, p))  # a loose dylib is covered by the bundle holding it
    walk(app)
    return out


def used(exe):
    syms = subprocess.run(['xcrun', 'nm', '-u', '-j', exe], capture_output=True, text=True).stdout.split()
    syms = set(syms)
    found = {}
    for cat, names in CATEGORIES.items():
        hit = sorted(syms & names)
        if hit:
            found[cat] = hit
    strs = set(subprocess.run(['strings', '-a', exe], capture_output=True, text=True,
                              errors='replace').stdout.split())
    for sel, cat in SELECTORS.items():
        if sel in strs:
            found.setdefault(cat, []).append(sel)
    return found


def declared(bundle):
    p = os.path.join(bundle, 'PrivacyInfo.xcprivacy')
    if not os.path.isfile(p):
        return None
    with open(p, 'rb') as f:
        d = plistlib.load(f)
    return {e.get('NSPrivacyAccessedAPIType'): e.get('NSPrivacyAccessedAPITypeReasons') or []
            for e in d.get('NSPrivacyAccessedAPITypes', [])}


def check(app):
    bad = 0
    for bundle, exe in bundles(app):
        name = os.path.relpath(exe, os.path.dirname(app))
        need = used(exe)
        have = declared(bundle)
        if not need:
            print(f'  none   {name}')
            continue
        if have is None:
            print(f'  FAIL   {name}: uses {", ".join(sorted(need))} and has no PrivacyInfo.xcprivacy')
            bad += 1
            continue
        for cat, why in sorted(need.items()):
            ok = bool(have.get(cat))
            if not ok and set(why) <= EITHER:
                ok = bool(have.get('NSPrivacyAccessedAPICategoryFileTimestamp') or
                          have.get('NSPrivacyAccessedAPICategoryDiskSpace'))
            if not ok:
                print(f'  FAIL   {name}: uses {cat} ({" ".join(why)}), not declared')
                bad += 1
            else:
                short = cat.replace('NSPrivacyAccessedAPICategory', '')
                print(f'  ok     {name}: {short} {",".join(have.get(cat) or [])} ({" ".join(why)})')
    return bad


def fix(app):
    changed = []
    for bundle, exe in bundles(app):
        if os.path.dirname(exe) != bundle:
            continue
        if declared(bundle) is not None:
            continue
        name = os.path.splitext(os.path.basename(bundle))[0]
        src = os.path.join(TABLE, name + '.xcprivacy')
        # A table entry is copied even when nothing listed is imported: the
        # tvOS plugin forks carry their upstream plugin's manifest, as the iOS
        # plugins do (Apple asks it of the commonly used SDKs by name).
        if not os.path.isfile(src) and not used(exe):
            continue
        if not os.path.isfile(src):
            print(f'FAIL: {bundle} uses a required-reason API and tool/app_store/privacy/{name}.xcprivacy '
                  f'does not exist; read its source and write one', file=sys.stderr)
            sys.exit(1)
        shutil.copyfile(src, os.path.join(bundle, 'PrivacyInfo.xcprivacy'))
        changed.append(bundle)
        print(f'manifest added: {os.path.relpath(bundle, os.path.dirname(app))}')
    for b in drop_empty_api_types(app):
        if b not in changed:
            changed.append(b)
    return changed


def _signed_bundle(app, path):
    """The nearest framework or extension holding [path], else the app (each is signed on its own)."""
    d = os.path.dirname(path)
    while d.startswith(app) and d != app:
        if d.endswith(('.framework', '.appex')):
            return d
        d = os.path.dirname(d)
    return app


def drop_empty_api_types(app):
    """Removes an EMPTY NSPrivacyAccessedAPITypes array from every manifest in the app, the plugins' own
    (their SwiftPM resource bundles) included. TN3181 lists an empty array as invalid and says "If
    NSPrivacyAccessedAPITypes is empty, remove it from the privacy manifest"; leaving the key out says the
    same thing validly. Returns the signed bundles (frameworks, extensions) that changed; the app itself is
    always re-signed by archive.sh."""
    touched = []
    for root, _, files in os.walk(app):
        if 'PrivacyInfo.xcprivacy' not in files:
            continue
        p = os.path.join(root, 'PrivacyInfo.xcprivacy')
        with open(p, 'rb') as f:
            raw = f.read()
        fmt = plistlib.FMT_BINARY if raw.startswith(b'bplist') else plistlib.FMT_XML
        d = plistlib.loads(raw)
        if not isinstance(d, dict) or d.get('NSPrivacyAccessedAPITypes') != []:
            continue
        del d['NSPrivacyAccessedAPITypes']
        with open(p, 'wb') as f:
            plistlib.dump(d, f, fmt=fmt)
        print(f'empty NSPrivacyAccessedAPITypes removed: {os.path.relpath(p, os.path.dirname(app))}')
        b = _signed_bundle(app, p)
        if b != app and b not in touched:
            touched.append(b)
    return touched


def main(argv):
    if len(argv) < 3 or argv[1] not in ('check', 'fix'):
        print(__doc__, file=sys.stderr)
        return 2
    bad = 0
    for app in argv[2:]:
        app = app.rstrip('/')
        if argv[1] == 'fix':
            changed = fix(app)
            with open(os.path.join(os.path.dirname(app) or '.', '.privacy-manifests-changed'), 'w') as f:
                f.write(''.join(c + '\n' for c in changed))
        print(f'privacy manifests: {app}')
        bad += check(app)
    if bad:
        print(f'FAIL: {bad} required-reason use(s) without a manifest', file=sys.stderr)
        return 1
    print('privacy manifests ok')
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
