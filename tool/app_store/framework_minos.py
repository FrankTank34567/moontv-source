#!/usr/bin/env python3
"""Every embedded framework's minimum OS: its binary at or below the app's, its Info.plist the binary's.

  framework_minos.py fix   <Runner.app>   fix what can be fixed safely; list the bundles it changed in
                                          <dir of app>/.privacy-manifests-changed (archive.sh re-signs
                                          every bundle named there); exit 1 if one cannot be fixed
  framework_minos.py check <Runner.app>   print each framework; exit 1 on any it would fix or refuse

Found on 2026111607 by the preflight (.spec/APP-STORE-READINESS-2026-11-16.md, "Preflight"):
- mpvkit's libass-build 0.17.5 (Libass, Libfreetype, Libfribidi, Libharfbuzz, Libunibreak) ships STATIC
  frameworks whose Info.plist says MinimumOSVersion 100.0. Their code links into Runner; Xcode then embeds
  each framework anyway with an empty stub binary ("Injecting stub binary into codeless framework"),
  linked with -target <arch>-apple-<os>100.0 from that plist. A stub has no code and no imports, so its
  LC_BUILD_VERSION minos is rewritten to the app's (vtool -set-build-version), and its plist to match.
- FFmpegBuild 2.4.3 to 3.10.2 (AetherLibavcodec and the rest since 3.0) writes MinimumOSVersion 26.0 into every iOS and tvOS plist
  (its build.sh picks the floor of another app), while its binaries are built for 16.0. The plist is
  rewritten to the binary's 16.0: iOS Moon TV needs 16.0, and 26.0 there is above the app's (ITMS-90208).
- A framework built with the old LC_VERSION_MIN_* load command (the libretro cores) keeps its plist.
- A framework WITH code built for a newer OS than the app cannot be fixed here (lowering its minos would
  hide weak-linking it does not have): fix refuses it, and the build that made it is to be fixed. tvOS
  App.framework at 27.2 was that case; build-tvos.sh now links it at the project's TVOS_DEPLOYMENT_TARGET.

The floor is the app's MinimumOSVersion, or an extension's for a framework inside that extension.
"""
import glob
import os
import plistlib
import re
import subprocess
import sys

VTOOL_PLATFORM = {'IOS': 'ios', 'TVOS': 'tvos'}


def vtuple(s):
    out = []
    for p in str(s).split('.'):
        out.append(int(p) if p.isdigit() else 0)
    while len(out) < 3:
        out.append(0)
    return tuple(out)


def load(path):
    with open(path, 'rb') as f:
        raw = f.read()
    return plistlib.loads(raw), (plistlib.FMT_BINARY if raw.startswith(b'bplist') else plistlib.FMT_XML)


def build_version(binary):
    """(platform, minos, sdk) from LC_BUILD_VERSION, or (None, version, sdk) from LC_VERSION_MIN_*;
    None when the binary carries neither."""
    out = subprocess.run(['xcrun', 'vtool', '-show-build', binary], capture_output=True, text=True).stdout
    m = re.search(r'platform (\S+)\n\s+minos (\S+)\n\s+sdk (\S+)', out)
    if m:
        return m.group(1), m.group(2), m.group(3)
    m = re.search(r'cmd LC_VERSION_MIN_\w+\n\s+cmdsize \d+\n\s+version (\S+)\n\s+sdk (\S+)', out)
    if m:
        return None, m.group(1), m.group(2)
    return None


def codeless(binary):
    """A stub: nothing defined and an empty __text (Xcode's stub for a static framework)."""
    defined = subprocess.run(['xcrun', 'nm', '-U', '-j', binary], capture_output=True, text=True).stdout.split()
    if defined:
        return False
    loads = subprocess.run(['otool', '-l', binary], capture_output=True, text=True).stdout
    for m in re.finditer(r'sectname __text\n\s+segname __TEXT\n\s+addr \S+\n\s+size (0x[0-9a-f]+)', loads):
        if int(m.group(1), 16):
            return False
    return True


def frameworks(app):
    """(framework path, floor) for the app's frameworks and each extension's."""
    out = []
    app_min = load(os.path.join(app, 'Info.plist'))[0].get('MinimumOSVersion', '0')
    for f in sorted(glob.glob(os.path.join(app, 'Frameworks', '*.framework'))):
        out.append((f, app_min))
    for x in sorted(glob.glob(os.path.join(app, 'PlugIns', '*.appex'))):
        x_min = load(os.path.join(x, 'Info.plist'))[0].get('MinimumOSVersion', app_min)
        for f in sorted(glob.glob(os.path.join(x, 'Frameworks', '*.framework'))):
            out.append((f, x_min))
    return out


def plan(fw, floor):
    """(action, detail): 'ok', 'plist' (rewrite the plist to the binary's minos), 'stub' (lower a codeless
    binary to the floor, then the plist), or 'refuse'."""
    info_path = os.path.join(fw, 'Info.plist')
    if not os.path.isfile(info_path):
        return 'ok', 'no Info.plist (the preflight reports it)'
    info, _ = load(info_path)
    exe = os.path.join(fw, info.get('CFBundleExecutable') or '')
    if not info.get('CFBundleExecutable') or not os.path.isfile(exe):
        return 'ok', 'no executable (the preflight reports it)'
    bv = build_version(exe)
    if bv is None:
        return 'ok', 'no build version load command'
    plat, minos, _ = bv
    if vtuple(minos) > vtuple(floor):
        if plat in VTOOL_PLATFORM and codeless(exe):
            return 'stub', f'codeless stub built for {minos}, above {floor}'
        return 'refuse', f'built for {minos}, above {floor}, and has code'
    have = info.get('MinimumOSVersion')
    # Only an LC_BUILD_VERSION binary's plist is rewritten: an old LC_VERSION_MIN_* one (the libretro cores,
    # tvOS 11.0 against a plist of 16.0) is below the floor either way and is left as its build made it.
    if plat is not None and (have is None or vtuple(have) != vtuple(minos)):
        return 'plist', f'plist MinimumOSVersion {have} -> {minos} (the binary\'s)'
    return 'ok', f'{minos}'


def set_plist_minos(fw, minos):
    path = os.path.join(fw, 'Info.plist')
    info, fmt = load(path)
    info['MinimumOSVersion'] = minos
    with open(path, 'wb') as f:
        plistlib.dump(info, f, fmt=fmt)


def lower_stub(fw, floor):
    info, _ = load(os.path.join(fw, 'Info.plist'))
    exe = os.path.join(fw, info['CFBundleExecutable'])
    plat, _, sdk = build_version(exe)
    tmp = exe + '.minos'
    r = subprocess.run(['xcrun', 'vtool', '-set-build-version', VTOOL_PLATFORM[plat], floor, sdk, '-replace',
                        '-output', tmp, exe], capture_output=True, text=True)
    if r.returncode != 0:
        if os.path.exists(tmp):
            os.remove(tmp)
        raise RuntimeError(f'vtool failed on {exe}: {r.stderr.strip()}')
    os.replace(tmp, exe)
    set_plist_minos(fw, floor)


def main(argv):
    if len(argv) != 3 or argv[1] not in ('fix', 'check'):
        print(__doc__, file=sys.stderr)
        return 2
    mode, app = argv[1], argv[2].rstrip('/')
    changed, bad = [], 0
    for fw, floor in frameworks(app):
        name = os.path.relpath(fw, os.path.dirname(app))
        action, detail = plan(fw, floor)
        if action == 'ok':
            continue
        if action == 'refuse':
            print(f'FAIL: {name} {detail}: rebuild it for {floor} or raise the app\'s minimum (ITMS-90208)',
                  file=sys.stderr)
            bad += 1
            continue
        if mode == 'check':
            print(f'FAIL: {name}: {detail}', file=sys.stderr)
            bad += 1
            continue
        if action == 'stub':
            lower_stub(fw, floor)
            print(f'minos: {name}: {detail}; set to {floor}, binary and plist')
        else:
            set_plist_minos(fw, build_version(os.path.join(fw, load(os.path.join(fw, 'Info.plist'))[0]
                                                              ['CFBundleExecutable']))[1])
            print(f'minos: {name}: {detail}')
        changed.append(fw)
    if mode == 'fix':
        lst = os.path.join(os.path.dirname(app) or '.', '.privacy-manifests-changed')
        have = set()
        if os.path.isfile(lst):
            with open(lst) as f:
                have = {line.strip() for line in f}
        with open(lst, 'a') as f:
            for c in changed:
                if c not in have:
                    f.write(c + '\n')
    if bad:
        return 1
    print(f'framework minimums ok: {len(frameworks(app))} frameworks at or below their floor, '
          f'each plist matching its binary' + (f' ({len(changed)} fixed)' if changed else ''))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
