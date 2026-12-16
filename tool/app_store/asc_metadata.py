#!/usr/bin/env python3
"""App Store Connect metadata, checked before "Add for Review": READ ONLY (GET requests, and plain GETs of
the support and privacy pages). Run through tool/app_store/preflight-metadata.sh.

  asc_metadata.py [--bundle-id com.moontv.app] [--platform IOS] [--platform TV_OS] [--build <n>] [--no-ipad]

For each platform's version that is not yet live (PREPARE_FOR_SUBMISSION, or rejected and being fixed):
  BUILD          a build is attached, processed (VALID), not expired, and (with --build) the one wanted
  EXPORT         the build's usesNonExemptEncryption is answered; if true, an approved encryption declaration
  SCREENSHOTS    every required display has 1 to 10 screenshots, processed, at an accepted size: iPhone
                 (6.9", 6.5" or 6.3" sizes), iPad 13" when the app runs on iPad, Apple TV
  TEXT           description, keywords (100 bytes), copyright, support URL; What's New after the first
                 release; name 2-30, subtitle 30, promotional text 170
  URLS           the support, marketing and privacy policy URLs answer 200, and their pages hold no placeholder
  PRIVACY        iOS: privacy policy URL; tvOS: the Apple TV privacy policy text as well
  AGE-RATING     every age rating question answered; the rating is not UNRATED
  CATEGORY       a primary category; the content rights declaration answered
  REVIEW         contact name, email and phone; demo account details if one is required
  PLACEHOLDERS   no SUPPORT_ADDRESS (or any NAME_ADDRESS/EMAIL/URL/PHONE token), TODO, TBD, FIXME, XXX, lorem ipsum,
                 {{...}}, ${...} or PLACEHOLDER in any field or page
App Privacy (the nutrition label) has no public API: printed as a manual step.

Credentials: asc_api.py's (ASC_ENV, default /path/to/secrets/asc.env), never printed.
Sources: .spec/APP-STORE-READINESS-2026-11-16.md, "Preflight".
"""
import argparse
import os
import re
import sys
import urllib.error
import urllib.request

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import asc_api  # noqa: E402

LIVE = {'READY_FOR_SALE', 'READY_FOR_DISTRIBUTION', 'REPLACED_WITH_NEW_VERSION', 'REMOVED_FROM_SALE',
        'DEVELOPER_REMOVED_FROM_SALE', 'PROCESSING_FOR_DISTRIBUTION'}

# Accepted screenshot sizes (portrait; landscape is the same pair swapped), App Store Connect Help,
# "Screenshot specifications" (https://developer.apple.com/help/app-store-connect/reference/screenshot-specifications).
SIZES = {
    'iphone': {(1320, 2868), (1290, 2796), (1260, 2736),   # 6.9"
               (1284, 2778), (1242, 2688),                 # 6.5"
               (1206, 2622), (1179, 2556)},                # 6.3"
    'ipad': {(2064, 2752), (2048, 2732)},                  # 13"
    'tv': {(1920, 1080), (3840, 2160)},
}
DISPLAY = {'APP_IPHONE_67': 'iphone', 'APP_IPHONE_65': 'iphone', 'APP_IPHONE_61': 'iphone',
           'APP_IPAD_PRO_3GEN_129': 'ipad', 'APP_APPLE_TV': 'tv'}

PLACEHOLDER = re.compile(r'SUPPORT_ADDRESS|[A-Z]{3,}_(ADDRESS|EMAIL|URL|NAME|PHONE)\b|\bTODO\b|\bTBD\b|\bFIXME\b|'
                         r'\bXXX+\b|lorem ipsum|\{\{[^}]*\}\}|\$\{[^}]*\}|<placeholder>|PLACEHOLDER', re.I)
OTHER_PLATFORMS = re.compile(r'\b(Android|Google Play|Windows Phone)\b')

results = []


def report(level, cid, msg):
    results.append((level, cid, msg))
    print(f'{level:<4} {cid}: {msg}', flush=True)


ENV = None


def get(path, **params):
    status, body = asc_api.call('GET', path, params or None, None, ENV)
    if not 200 <= status < 300:
        raise RuntimeError(f'GET {path}: HTTP {status}: {str(body)[:300]}')
    return body


def fetch_page(url):
    req = urllib.request.Request(url, headers={'User-Agent': 'moontv-preflight/1.0'})
    try:
        with urllib.request.urlopen(req, timeout=30) as r:
            return r.status, r.read(400_000).decode('utf-8', 'replace')
    except urllib.error.HTTPError as e:
        return e.code, ''
    except (urllib.error.URLError, OSError) as e:
        return None, str(e)


def placeholders(where, text):
    if not text:
        return
    for m in sorted({m.group(0) for m in PLACEHOLDER.finditer(text)}):
        report('FAIL', 'PLACEHOLDERS', f'{where} contains {m!r}')
    for m in sorted({m.group(0) for m in OTHER_PLATFORMS.finditer(text)}):
        report('WARN', 'PLACEHOLDERS', f'{where} names {m!r} (guideline 2.3.10: no other platforms in metadata)')


def check_url(what, url, pages):
    if not url:
        return
    if url in pages:
        status, body = pages[url]
    else:
        status, body = pages[url] = fetch_page(url)
    if status == 200:
        report('ok', 'URLS', f'{what} {url} answers 200')
        placeholders(f'the page at {url}', re.sub(r'<[^>]+>', ' ', body))
    else:
        report('FAIL', 'URLS', f'{what} {url} answers {status or body}')


def check_version(app_id, platform, want_build, ipad, pages, live_before):
    vs = get(f'/v1/apps/{app_id}/appStoreVersions', **{'filter[platform]': platform, 'include': 'build'})
    builds = {i['id']: i for i in vs.get('included', []) if i['type'] == 'builds'}
    pending = [v for v in vs['data'] if v['attributes']['appStoreState'] not in LIVE]
    if not pending:
        report('FAIL', 'VERSION', f'{platform}: no version waiting to be submitted')
        return
    v = pending[0]
    a = v['attributes']
    tag = f'{platform} {a["versionString"]}'
    report('ok', 'VERSION', f'{tag}: {a["appStoreState"]}')
    if not (a.get('copyright') or '').strip():
        report('FAIL', 'TEXT', f'{tag}: no copyright')
    placeholders(f'{tag} copyright', a.get('copyright'))
    # Build.
    rel = ((v.get('relationships') or {}).get('build') or {}).get('data')
    if not rel:
        report('FAIL', 'BUILD', f'{tag}: no build attached')
    else:
        b = builds.get(rel['id'], {}).get('attributes', {})
        if want_build and b.get('version') != want_build:
            report('FAIL', 'BUILD', f'{tag}: build {b.get("version")} attached, wanted {want_build}')
        if b.get('processingState') != 'VALID' or b.get('expired'):
            report('FAIL', 'BUILD', f'{tag}: build {b.get("version")} is {b.get("processingState")}{", expired" if b.get("expired") else ""}')
        else:
            report('ok', 'BUILD', f'{tag}: build {b.get("version")} attached, VALID, expires {str(b.get("expirationDate"))[:10]}')
        enc = b.get('usesNonExemptEncryption')
        if enc is None:
            report('FAIL', 'EXPORT', f'{tag}: build {b.get("version")}: export compliance not answered')
        elif enc:
            decl = get(f'/v1/builds/{rel["id"]}/appEncryptionDeclaration').get('data')
            state = (decl or {}).get('attributes', {}).get('appEncryptionDeclarationState')
            (report('ok', 'EXPORT', f'{tag}: encryption declaration {state}') if state == 'APPROVED'
             else report('FAIL', 'EXPORT', f'{tag}: uses non-exempt encryption and the declaration is {state}'))
        else:
            report('ok', 'EXPORT', f'{tag}: usesNonExemptEncryption false (no declaration needed)')
    # Review details.
    try:
        rd = get(f'/v1/appStoreVersions/{v["id"]}/appStoreReviewDetail').get('data')
    except RuntimeError:
        rd = None
    if not rd:
        report('FAIL', 'REVIEW', f'{tag}: no App Review information')
    else:
        r = rd['attributes']
        miss = [k for k in ('contactFirstName', 'contactLastName', 'contactEmail', 'contactPhone') if not (r.get(k) or '').strip()]
        if r.get('demoAccountRequired') and not (r.get('demoAccountName') or '').strip():
            miss.append('demoAccountName')
        if r.get('demoAccountRequired') and not (r.get('demoAccountPassword') or '').strip():
            report('WARN', 'REVIEW', f'{tag}: a demo account is required and the API returns no password for it '
                                     f'(empty, or not returned on a read): confirm in App Store Connect')
        (report('FAIL', 'REVIEW', f'{tag}: App Review information lacks {", ".join(miss)}') if miss
         else report('ok', 'REVIEW', f'{tag}: contact and {"demo account" if r.get("demoAccountRequired") else "no demo account needed"}'))
        if r.get('contactPhone') and not str(r['contactPhone']).strip().startswith('+'):
            report('FAIL', 'REVIEW', f'{tag}: contact phone is not in + international form')
        if len((r.get('notes') or '').encode()) > 4000:
            report('FAIL', 'REVIEW', f'{tag}: review notes over 4000 bytes')
        placeholders(f'{tag} review notes', r.get('notes'))
    # Localizations, text and screenshots.
    locs = get(f'/v1/appStoreVersions/{v["id"]}/appStoreVersionLocalizations')['data']
    if not locs:
        report('FAIL', 'TEXT', f'{tag}: no localization')
    need = ['tv'] if platform == 'TV_OS' else (['iphone', 'ipad'] if ipad else ['iphone'])
    for loc in locs:
        la = loc['attributes']
        lt = f'{tag} {la["locale"]}'
        for k, limit in (('description', 4000), ('keywords', 100), ('promotionalText', 170), ('whatsNew', 4000)):
            val = la.get(k) or ''
            size = len(val.encode()) if k == 'keywords' else len(val)
            if size > limit:
                report('FAIL', 'TEXT', f'{lt}: {k} is {size} {"bytes" if k == "keywords" else "characters"} (limit {limit})')
            placeholders(f'{lt} {k}', val)
        for k in ('description', 'keywords', 'supportUrl'):
            if not (la.get(k) or '').strip():
                report('FAIL', 'TEXT', f'{lt}: no {k}')
        if live_before.get(platform) and not (la.get('whatsNew') or '').strip():
            report('FAIL', 'TEXT', f'{lt}: no What\'s New (needed for every version after the first)')
        check_url(f'{lt} support URL', la.get('supportUrl'), pages)
        check_url(f'{lt} marketing URL', la.get('marketingUrl'), pages)
        sets = asc_api.call_all('GET', f'/v1/appStoreVersionLocalizations/{loc["id"]}/appScreenshotSets',
                                {'include': 'appScreenshots', 'limit[appScreenshots]': '10'}, ENV)[1]
        shots = {i['id']: i['attributes'] for i in sets.get('included', []) if i['type'] == 'appScreenshots'}
        have = {}
        for s in sets.get('data', []):
            dt = s['attributes']['screenshotDisplayType']
            ids = [x['id'] for x in ((s.get('relationships') or {}).get('appScreenshots') or {}).get('data') or []]
            fam = DISPLAY.get(dt)
            bad = []
            for i in ids:
                sa = shots.get(i, {})
                w, h = (sa.get('imageAsset') or {}).get('width'), (sa.get('imageAsset') or {}).get('height')
                state = (sa.get('assetDeliveryState') or {}).get('state')
                if state != 'COMPLETE':
                    bad.append(f'{sa.get("fileName")} {state}')
                if fam and w and (w, h) not in SIZES[fam] and (h, w) not in SIZES[fam]:
                    bad.append(f'{sa.get("fileName")} {w}x{h}')
            if bad:
                report('FAIL', 'SCREENSHOTS', f'{lt} {dt}: ' + '; '.join(bad))
            if fam and 1 <= len(ids) <= 10 and not bad:
                have[fam] = have.get(fam, 0) + len(ids)
            elif fam and not 1 <= len(ids) <= 10:
                report('FAIL', 'SCREENSHOTS', f'{lt} {dt}: {len(ids)} screenshots (1 to 10)')
        for fam in need:
            (report('ok', 'SCREENSHOTS', f'{lt}: {have[fam]} {fam} screenshot(s)') if have.get(fam)
             else report('FAIL', 'SCREENSHOTS', f'{lt}: no {fam} screenshots uploaded'))


def main(argv):
    global ENV
    ap = argparse.ArgumentParser()
    ap.add_argument('--bundle-id', default='com.moontv.app')
    ap.add_argument('--platform', action='append', choices=('IOS', 'TV_OS'))
    ap.add_argument('--build')
    ap.add_argument('--no-ipad', action='store_true')
    a = ap.parse_args(argv[1:])
    platforms = a.platform or ['IOS', 'TV_OS']
    ENV = asc_api.load_env(asc_api.ENV)
    apps = get('/v1/apps', **{'filter[bundleId]': a.bundle_id})['data']
    if len(apps) != 1:
        report('FAIL', 'APP', f'{len(apps)} App Store Connect apps for {a.bundle_id}')
        return 1
    app = apps[0]
    app_id = app['id']
    report('ok', 'APP', f'{app["attributes"]["name"]} ({a.bundle_id}, {app_id})')
    if not app['attributes'].get('contentRightsDeclaration'):
        report('FAIL', 'CATEGORY', 'content rights declaration not answered')
    else:
        report('ok', 'CATEGORY', f'content rights: {app["attributes"]["contentRightsDeclaration"]}')
    allv = get(f'/v1/apps/{app_id}/appStoreVersions')['data']
    live_before = {}
    for v in allv:
        if v['attributes']['appStoreState'] in LIVE:
            live_before[v['attributes']['platform']] = True
        if v['attributes']['platform'] not in platforms and v['attributes']['appStoreState'] not in LIVE:
            report('WARN', 'VERSION', f'{v["attributes"]["platform"]} {v["attributes"]["versionString"]} is also waiting '
                                      f'({v["attributes"]["appStoreState"]}); it is not submitted with these unless chosen')
    pages = {}
    # App info: name, subtitle, privacy policy, category, age rating.
    infos = [i for i in get(f'/v1/apps/{app_id}/appInfos')['data']
             if i['attributes'].get('state') not in ('READY_FOR_DISTRIBUTION', 'REPLACED_WITH_NEW_INFO')]
    info = infos[0] if infos else get(f'/v1/apps/{app_id}/appInfos')['data'][0]
    rating = info['attributes'].get('appStoreAgeRating')
    if not rating or rating == 'UNRATED':
        report('FAIL', 'AGE-RATING', f'App Store age rating {rating}')
    decl = get(f'/v1/appInfos/{info["id"]}/ageRatingDeclaration')['data']['attributes']
    optional = {'kidsAgeBand', 'koreaAgeRatingOverride', 'gracRatingClassificationNumber', 'developerAgeRatingInfoUrl',
                'ageRatingOverride', 'ageRatingOverrideV2', 'seventeenPlus'}
    unanswered = sorted(k for k, v in decl.items() if v is None and k not in optional)
    (report('FAIL', 'AGE-RATING', f'unanswered age rating questions: {", ".join(unanswered)}') if unanswered
     else report('ok', 'AGE-RATING', f'all {len(decl)} answered; App Store rating {rating}'))
    cat = get(f'/v1/appInfos/{info["id"]}/primaryCategory').get('data')
    (report('ok', 'CATEGORY', f'primary category {cat["id"]}') if cat else report('FAIL', 'CATEGORY', 'no primary category'))
    for loc in get(f'/v1/appInfos/{info["id"]}/appInfoLocalizations')['data']:
        la = loc['attributes']
        lt = f'app info {la["locale"]}'
        name = la.get('name') or ''
        if not 2 <= len(name) <= 30:
            report('FAIL', 'TEXT', f'{lt}: name {name!r} must be 2 to 30 characters')
        if len(la.get('subtitle') or '') > 30:
            report('FAIL', 'TEXT', f'{lt}: subtitle over 30 characters')
        for k in ('name', 'subtitle', 'privacyPolicyText'):
            placeholders(f'{lt} {k}', la.get(k))
        if 'IOS' in platforms and not la.get('privacyPolicyUrl'):
            report('FAIL', 'PRIVACY', f'{lt}: no privacy policy URL (guideline 5.1.1)')
        if 'TV_OS' in platforms and not (la.get('privacyPolicyText') or '').strip():
            report('FAIL', 'PRIVACY', f'{lt}: no Apple TV privacy policy text (App Store Connect Help, Manage app privacy)')
        elif 'TV_OS' in platforms:
            report('ok', 'PRIVACY', f'{lt}: Apple TV privacy policy text ({len(la["privacyPolicyText"])} characters)')
        check_url(f'{lt} privacy policy URL', la.get('privacyPolicyUrl'), pages)
        check_url(f'{lt} privacy choices URL', la.get('privacyChoicesUrl'), pages)
    for p in platforms:
        check_version(app_id, p, a.build, not a.no_ipad, pages, live_before)
    report('WARN', 'APP-PRIVACY', 'App Privacy (the nutrition label) has no public API: confirm in App Store Connect '
                                  'that it is published and matches store/drafts/APP-PRIVACY-ANSWERS.md (Device ID and '
                                  'Coarse Location, App Functionality only, not linked, no tracking)')
    fails = [r for r in results if r[0] == 'FAIL']
    warns = [r for r in results if r[0] == 'WARN']
    print(f'asc_metadata.py: {len(fails)} FAIL, {len(warns)} WARN, {len(results) - len(fails) - len(warns)} ok')
    return 1 if fails else 0


if __name__ == '__main__':
    try:
        sys.exit(main(sys.argv))
    except RuntimeError as e:
        print(f'FAIL ASC: {e}', file=sys.stderr)
        sys.exit(1)
