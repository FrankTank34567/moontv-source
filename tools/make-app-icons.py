#!/usr/bin/env python3
"""Make every Moon TV app icon from the cold open's own renderer.

    python3 tools/make-app-icons.py [--previews DIR]

the owner, 2026-11-08: "The app icon needs the new tv as well." The icon is the
settled pose of the cold open (frame 95, crescent lit) rendered by
tools/cold_open_render.py: the same signed-distance console set, the same
camera, the same toon shading and ink line. Nothing here is drawn by hand
or sampled from a model, so the icon and the cold open are one television.

WHAT IS MADE, AND THE RULES EACH ONE FOLLOWS

  iOS / iPadOS  ios/Runner/Assets.xcassets/AppIcon.appiconset
      One 1024x1024 universal icon with the three appearances iOS 18 knows
      (Xcode builds every size from it; the old full size table is gone):
        light   the set on its stage, fully opaque, square corners (the
                system applies the rounded mask). The set sits inside the
                safe circle so the mask never clips a leg or an antenna.
        dark    the same set on a darker stage.
        tinted  a greyscale version on black; the system tints it.

  macOS  macos/Runner/Assets.xcassets/AppIcon.appiconset
      macOS icons carry their own shape: the rounded rectangle on a
      transparent canvas, 824 of 1024 wide, with a soft shadow, at 16 to
      1024.

  tvOS  tvos/Runner/Assets.xcassets/AppIcon.brandassets
      Layered icons, three layers, so the parallax reads as depth:
        Back    the room and the stage, opaque, full bleed.
        Middle  the set with its contact shadow, on transparency.
        Front   the crescent and its glow, on transparency: the one thing
                that sits on the glass, so the one thing that floats.
      Home screen 400x240 (1x, 2x) and App Store 1280x768 (1x, 2x). The set
      stays inside the central 90 percent so the focus scale-up and the
      parallax shift never run it off the tile. Top Shelf 1920x720 and
      2320x720 (1x, 2x): the set left of centre, "Moon TV" to its right.

  Flutter  assets/icons/app_icon.png (1024, rounded corners on transparency;
      the MSIX logo and the Integrations screen's picture of the app).

  Android  the legacy ic_launcher.png per density and the adaptive
      ic_launcher_foreground.png (108dp canvas, set inside the 66dp safe
      circle, allowing for the 10dp inset drawable that wraps it). The
      background colour resource is left alone: it is also the Android 12
      splash colour.

  Web  favicon, Icon-192/512 and the maskable pair (set inside the central
      80 percent circle).

  Windows  windows/runner/resources/app_icon.ico, 16 to 256.

Previews, when --previews is given: every icon at its real size, an iPhone
home screen mock and a tvOS focus mock, for a look before it ships.
"""
import argparse
import json
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import cold_open_render as R  # noqa: E402

SETTLED = 95 / R.FPS

CREAM = (0xEA, 0xDC, 0xC6)
ACCENT = (0x10, 0xF2, 0xF3)
FUTURA = '/System/Library/Fonts/Supplemental/Futura.ttc'
AVENIR = '/System/Library/Fonts/Avenir Next.ttc'
RAJDHANI = os.path.join(REPO, 'assets', 'fonts', 'Rajdhani-Bold.ttf')


def wordmark_font(px):
    for path, index in ((FUTURA, 0), (AVENIR, 0), (RAJDHANI, 0)):
        if os.path.exists(path):
            try:
                return ImageFont.truetype(path, px, index=index)
            except OSError:
                continue
    return ImageFont.load_default()


# ---------------------------------------------------------------- rendering

def window_for(w, h, fill_px, centre=(0.5, 0.5)):
    """The renderer's image-plane window for a w x h picture in which the
    settled set's longer dimension is fill_px pixels and its centre sits at
    `centre` (fractions of the picture)."""
    uc, vc, scale = R.framing(frames=[95], fill_px=fill_px, pad_fraction=0.0)
    uc += (0.5 - centre[0]) * w / scale
    vc -= (0.5 - centre[1]) * h / scale
    return uc, vc, scale


def to8(a):
    return (np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)


def render_square(size, fill, dark=False):
    """The settled set on its stage, square, opaque. `fill` is the set's
    longer dimension as a fraction of the side."""
    window = window_for(size, size, fill * size)
    img, masks = R.render(size, size, SETTLED, window,
                          ground_gain=0.45 if dark else 1.0,
                          bloom_px=max(2, 0.025 * fill * size))
    return img, masks


def rgb_image(img):
    return Image.fromarray(to8(img), 'RGB')


def rgba_image(img, alpha):
    return Image.fromarray(np.dstack([to8(img), to8(alpha)]), 'RGBA')


def tinted(img):
    """Apple's tinted appearance: a greyscale icon on black. Luminance, with
    the stage pushed to black so the tint lands on the set alone."""
    lum = img[..., 0] * 0.2126 + img[..., 1] * 0.7152 + img[..., 2] * 0.0722
    grey = np.clip((lum - 0.07) / 0.93, 0, 1) ** 0.9
    return np.dstack([grey, grey, grey])


def rounded_mask(size, radius_fraction, inset=0):
    m = Image.new('L', (size, size), 0)
    d = ImageDraw.Draw(m)
    d.rounded_rectangle([inset, inset, size - 1 - inset, size - 1 - inset],
                        radius=int((size - 2 * inset) * radius_fraction), fill=255)
    return m


def rounded_icon(square_rgb, size, radius_fraction=0.225):
    """A square picture masked to a rounded rectangle on transparency."""
    im = square_rgb.resize((size, size), Image.LANCZOS) if square_rgb.size != (size, size) else square_rgb
    out = im.convert('RGBA')
    out.putalpha(rounded_mask(size, radius_fraction))
    return out


def macos_icon(square_rgb, size):
    """macOS: the rounded rectangle 824/1024 of the canvas with a soft
    shadow beneath, on transparency."""
    canvas = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    inner = max(1, round(size * 824 / 1024))
    inset = (size - inner) // 2
    tile = rounded_icon(square_rgb.resize((inner, inner), Image.LANCZOS), inner, 0.2237)
    if size >= 64:
        shadow = Image.new('RGBA', (size, size), (0, 0, 0, 0))
        sm = Image.new('L', (size, size), 0)
        sm.paste(tile.split()[3], (inset, inset + max(1, size // 100)))
        sm = sm.filter(ImageFilter.GaussianBlur(max(1, size / 60)))
        shadow.putalpha(sm.point(lambda v: int(v * 0.35)))
        canvas.alpha_composite(shadow)
    canvas.alpha_composite(tile, (inset, inset))
    return canvas


def layers(w, h, fill_px, centre=(0.5, 0.5)):
    """tvOS parallax layers: (back opaque, middle RGBA, front RGBA), and
    the flat composite for the previews."""
    window = window_for(w, h, fill_px, centre)
    bloom = max(2, 0.025 * fill_px)
    back, _ = R.render(w, h, SETTLED, window, show_set=False, shadow=False, bloom_px=bloom)
    mid, mm = R.render(w, h, SETTLED, window, show_moon=False, bloom_px=bloom)
    full, fm = R.render(w, h, SETTLED, window, bloom_px=bloom)
    set_a = mm['set']
    shadow_a = mm['shadow'] * 0.9 * (1 - set_a)
    mid_alpha = np.clip(set_a + shadow_a, 0, 1)
    mid_rgb = np.where((set_a > 0.02)[..., None], mid, 0.0)
    diff = np.max(full - mid, axis=-1)
    front_alpha = np.clip(fm['moon'] + diff * 2.5, 0, 1)
    front_alpha = np.where(set_a > 0.02, front_alpha, 0.0)
    return rgb_image(back), rgba_image(mid_rgb, mid_alpha), rgba_image(full, front_alpha), rgb_image(full), fm['set']


def bbox_of(mask, thr=0.5):
    ys, xs = np.nonzero(mask > thr)
    h, w = mask.shape
    return xs.min() / w, ys.min() / h, (xs.max() + 1) / w, (ys.max() + 1) / h


def topshelf(w, h):
    """The Top Shelf banner: the set left of centre, the wordmark right."""
    window = window_for(w, h, 0.78 * h, centre=(0.28, 0.52))
    img, masks = R.render(w, h, SETTLED, window, bloom_px=max(2, 0.02 * h))
    im = rgb_image(img)
    left, top, right, bottom = bbox_of(masks['set'])
    draw = ImageDraw.Draw(im)
    pad = 0.06 * w
    region_l = right * w + pad * 0.6
    region_w = w - region_l - pad
    fs = int(min(0.30 * h, region_w / 4.4))
    font = wordmark_font(fs)
    tracking = max(1, int(0.03 * fs))
    parts = [('Moon', CREAM), (' TV', ACCENT)]
    widths = []
    for text, _ in parts:
        widths.append(sum(draw.textlength(c, font=font) + tracking for c in text))
    total = sum(widths) - tracking
    x = region_l + (region_w - total) / 2
    bb = draw.textbbox((0, 0), 'Moon TV', font=font, anchor='ls')
    cap_h = -bb[1]
    y = h / 2 + cap_h / 2
    for (text, colour), _w in zip(parts, widths):
        for c in text:
            draw.text((x, y), c, font=font, fill=colour, anchor='ls')
            x += draw.textlength(c, font=font) + tracking
    return im


# ---------------------------------------------------------------- writing

def save(im, rel, **kw):
    path = os.path.join(REPO, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    im.save(path, **kw)
    print('  %-90s %dx%d' % (rel, *im.size))
    return path


def write_json(rel, data):
    path = os.path.join(REPO, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w') as f:
        json.dump(data, f, indent=2)
        f.write('\n')
    print('  %-90s json' % rel)


XC_INFO = {'author': 'xcode', 'version': 1}


def make_ios(light, dark, tint):
    d = 'ios/Runner/Assets.xcassets/AppIcon.appiconset'
    for old in os.listdir(os.path.join(REPO, d)):
        if old.endswith('.png'):
            os.remove(os.path.join(REPO, d, old))
    save(light, f'{d}/Icon-App-1024x1024@1x.png')
    save(dark, f'{d}/Icon-App-1024x1024-dark@1x.png')
    save(tint, f'{d}/Icon-App-1024x1024-tinted@1x.png')
    write_json(f'{d}/Contents.json', {
        'images': [
            {'filename': 'Icon-App-1024x1024@1x.png', 'idiom': 'universal',
             'platform': 'ios', 'size': '1024x1024'},
            {'appearances': [{'appearance': 'luminosity', 'value': 'dark'}],
             'filename': 'Icon-App-1024x1024-dark@1x.png', 'idiom': 'universal',
             'platform': 'ios', 'size': '1024x1024'},
            {'appearances': [{'appearance': 'luminosity', 'value': 'tinted'}],
             'filename': 'Icon-App-1024x1024-tinted@1x.png', 'idiom': 'universal',
             'platform': 'ios', 'size': '1024x1024'},
        ],
        'info': XC_INFO,
    })


def make_macos(light):
    d = 'macos/Runner/Assets.xcassets/AppIcon.appiconset'
    for n in (16, 32, 64, 128, 256, 512, 1024):
        save(macos_icon(light, n), f'{d}/app_icon_{n}.png')


def make_tvos(previews):
    root = 'tvos/Runner/Assets.xcassets/AppIcon.brandassets'
    stacks = [
        ('App Icon.imagestack', 'App-Icon-Small', [(400, 240, 1), (800, 480, 2)]),
        ('App Icon - App Store.imagestack', 'App-Icon-Large', [(1280, 768, 1), (2560, 1536, 2)]),
    ]
    safe = {}
    for stack, stem, sizes in stacks:
        write_json(f'{root}/{stack}/Contents.json', {
            'info': XC_INFO,
            'layers': [{'filename': 'Front.imagestacklayer'},
                       {'filename': 'Middle.imagestacklayer'},
                       {'filename': 'Back.imagestacklayer'}],
        })
        for layer in ('Front', 'Middle', 'Back'):
            write_json(f'{root}/{stack}/{layer}.imagestacklayer/Contents.json', {'info': XC_INFO})
            write_json(f'{root}/{stack}/{layer}.imagestacklayer/Content.imageset/Contents.json', {
                'images': [{'filename': f'{stem}-{s}x.png', 'idiom': 'tv', 'scale': f'{s}x'}
                           for _, _, s in sizes],
                'info': XC_INFO,
            })
        for w, h, s in sizes:
            back, mid, front, flat, set_mask = layers(w, h, 0.78 * h)
            for layer, im in (('Back', back), ('Middle', mid), ('Front', front)):
                save(im, f'{root}/{stack}/{layer}.imagestacklayer/Content.imageset/{stem}-{s}x.png')
            safe[(stem, s)] = bbox_of(set_mask)
            if previews is not None and s == (2 if 'Small' in stem else 1):
                previews['tvos_' + ('small' if 'Small' in stem else 'large')] = (back, mid, front, flat)
    for (lw, lh, folder, stem) in ((1920, 720, 'Top Shelf Image.imageset', 'Top-Shelf'),
                                   (2320, 720, 'Top Shelf Image Wide.imageset', 'Top-Shelf-Wide')):
        for s in (1, 2):
            im = topshelf(lw * s, lh * s)
            save(im, f'{root}/{folder}/{stem}-{s}x.png')
            if previews is not None and s == 1:
                previews['topshelf_' + stem.lower()] = im
    return safe


def make_flutter_android_web_windows(light, previews):
    app_icon = rounded_icon(light, 1024)
    save(app_icon, 'assets/icons/app_icon.png')
    # Android legacy launcher per density, rounded on transparency
    for folder, px in (('mdpi', 48), ('hdpi', 72), ('xhdpi', 96), ('xxhdpi', 144), ('xxxhdpi', 192)):
        save(rounded_icon(light, px), f'android/app/src/main/res/mipmap-{folder}/ic_launcher.png')
    # Android adaptive foreground: 108dp canvas, the set inside the 66dp safe
    # circle after the 10dp inset drawable has shrunk it (88/108), so the set
    # takes 0.60 of the canvas here: 0.60 * 88/108 = 0.49 of 108dp, inside
    # the 0.61 safe circle with room for the antenna tips.
    fg_img, fg_masks = render_square(432, 0.60)
    fg_alpha = np.clip(fg_masks['set'] + fg_masks['shadow'] * 0.85 * (1 - fg_masks['set']), 0, 1)
    fg_rgb = np.where((fg_masks['set'] > 0.02)[..., None], fg_img, 0.0)
    fg = rgba_image(fg_rgb, fg_alpha)
    for folder, px in (('mdpi', 108), ('hdpi', 162), ('xhdpi', 216), ('xxhdpi', 324), ('xxxhdpi', 432)):
        save(fg.resize((px, px), Image.LANCZOS) if px != 432 else fg,
             f'android/app/src/main/res/mipmap-{folder}/ic_launcher_foreground.png')
    # Web
    save(rounded_icon(light, 64), 'web/favicon.png')
    save(rounded_icon(light, 192), 'web/icons/Icon-192.png')
    save(rounded_icon(light, 512), 'web/icons/Icon-512.png')
    mask_img, _ = render_square(512, 0.70)
    maskable = rgb_image(mask_img).convert('RGBA')
    save(maskable, 'web/icons/Icon-maskable-512.png')
    save(maskable.resize((192, 192), Image.LANCZOS), 'web/icons/Icon-maskable-192.png')
    # Windows
    ico = os.path.join(REPO, 'windows/runner/resources/app_icon.ico')
    rounded_icon(light, 256).save(ico, format='ICO',
                                  sizes=[(256, 256), (128, 128), (64, 64), (48, 48), (32, 32), (24, 24), (16, 16)])
    print('  %-90s ico' % 'windows/runner/resources/app_icon.ico')
    if previews is not None:
        previews['app_icon'] = app_icon
        previews['android_fg'] = fg
        previews['maskable'] = maskable


# ---------------------------------------------------------------- previews

def ios_masked(square_rgb, px):
    return rounded_icon(square_rgb, px, 0.2237)


def preview_sheets(out, light, dark, tint, previews, ios_bbox):
    os.makedirs(out, exist_ok=True)
    font = wordmark_font(28)
    small = wordmark_font(18)

    # iOS: the three appearances at 256, then the real home-screen sizes
    sheet = Image.new('RGBA', (1120, 300 + 260), (40, 40, 44, 255))
    d = ImageDraw.Draw(sheet)
    for i, (name, im) in enumerate((('light', light), ('dark', dark), ('tinted', tint))):
        sheet.alpha_composite(ios_masked(im, 256), (30 + i * 300, 20))
        d.text((30 + i * 300, 285), name, font=font, fill=(230, 230, 230))
    x = 30
    for label, px in (('iPhone 60pt @3x', 180), ('iPhone 60pt @2x', 120), ('iPad 83.5pt @2x', 167),
                      ('iPad 76pt @2x', 152), ('Spotlight 40pt @3x', 120), ('Settings 29pt @3x', 87)):
        sheet.alpha_composite(ios_masked(light, px), (x, 340))
        d.text((x, 340 + px + 6), label, font=small, fill=(200, 200, 200))
        x += px + 24
    sheet.save(os.path.join(out, 'ios_appearances_and_sizes.png'))

    # iPhone home screen mock: 1179x2556 (iPhone 15 at 3x), 60pt icons = 180 px
    W, H = 1179, 2556
    mock = Image.new('RGBA', (W, H), (0, 0, 0, 255))
    grad = np.linspace(0, 1, H)[:, None]
    bg = (np.array([[14, 22, 40]]) * (1 - grad) + np.array([[48, 20, 60]]) * grad).astype(np.uint8)
    mock.paste(Image.fromarray(np.repeat(bg[:, None, :], W, axis=1), 'RGB'))
    d = ImageDraw.Draw(mock)
    label_font = wordmark_font(36)
    cols = [93 + i * 294 for i in range(4)]
    rows = [270, 600, 930, 1260]
    icon_px = 180
    k = 0
    for r in rows:
        for c in cols:
            if (r, c) == (rows[1], cols[1]):
                tile = ios_masked(light, icon_px)
                name = 'Moon TV'
            elif (r, c) == (rows[1], cols[2]):
                tile = ios_masked(dark, icon_px)
                name = 'Moon TV'
            else:
                hue = (k * 47) % 255
                ph = Image.new('RGB', (icon_px, icon_px), (60 + hue // 3, 70 + (255 - hue) // 4, 90 + hue // 5))
                tile = rounded_icon(ph, icon_px, 0.2237)
                name = 'App'
            k += 1
            mock.alpha_composite(tile, (c, r))
            tw = d.textlength(name, font=label_font)
            d.text((c + icon_px / 2 - tw / 2, r + icon_px + 14), name, font=label_font, fill=(240, 240, 240))
    # dock
    d.rounded_rectangle([54, H - 360, W - 54, H - 80], radius=100, fill=(255, 255, 255, 40))
    mock.alpha_composite(ios_masked(tint, icon_px), (cols[1], H - 320))
    d.text((cols[1] - 10, H - 130), 'tinted', font=small, fill=(200, 200, 200))
    mock.convert('RGB').save(os.path.join(out, 'iphone_home_mock.png'))

    # tvOS: layers side by side, and the focus mock
    for key in ('tvos_small', 'tvos_large'):
        if key not in previews:
            continue
        back, mid, front, flat = previews[key]
        w, h = back.size
        checker = Image.new('RGBA', (w, h), (90, 90, 90, 255))
        cd = ImageDraw.Draw(checker)
        step = max(8, w // 40)
        for yy in range(0, h, step):
            for xx in range(0, w, step):
                if (xx // step + yy // step) % 2 == 0:
                    cd.rectangle([xx, yy, xx + step - 1, yy + step - 1], fill=(130, 130, 130, 255))
        sheet = Image.new('RGBA', (w * 4 + 50, h + 60), (40, 40, 44, 255))
        sd = ImageDraw.Draw(sheet)
        for i, (name, im) in enumerate((('Back (opaque)', back), ('Middle (set + shadow)', mid),
                                        ('Front (crescent + glow)', front), ('composite', flat))):
            tile = checker.copy()
            tile.alpha_composite(im.convert('RGBA'))
            sheet.alpha_composite(tile, (10 + i * (w + 10), 10))
            sd.text((10 + i * (w + 10), h + 20), name, font=small, fill=(220, 220, 220))
        sheet.save(os.path.join(out, f'{key}_layers.png'))

    if 'tvos_small' in previews:
        back, mid, front, flat = previews['tvos_small']   # 800x480 (2x)
        W, H = 1920, 1080
        mock = Image.new('RGBA', (W, H), (12, 14, 20, 255))
        d = ImageDraw.Draw(mock)
        d.rectangle([0, 0, W, 430], fill=(18, 22, 30, 255))
        d.text((90, 470), 'Apple TV home screen: unfocused (left) and focused (right), layers shifted for the parallax',
               font=small, fill=(180, 180, 180))
        tile_w, tile_h = 400, 240
        y = 560
        for i, x in enumerate([90, 1690 - 400]):
            d.rounded_rectangle([x, y, x + tile_w - 1, y + tile_h - 1], radius=24,
                                fill=(70 + 20 * i, 75, 95, 255))
        # unfocused
        un = flat.resize((tile_w, tile_h), Image.LANCZOS).convert('RGBA')
        m = Image.new('L', (tile_w, tile_h), 0)
        ImageDraw.Draw(m).rounded_rectangle([0, 0, tile_w - 1, tile_h - 1], radius=24, fill=255)
        un.putalpha(m)
        mock.alpha_composite(un, (590, y))
        # focused: scale 1.15, parallax: back -12 px, middle 0, front +14 px,
        # with a shadow. Layers are composed on a larger canvas and cropped,
        # since alpha_composite will not take an offset that runs off the edge.
        fs = 1.15
        fw, fh = int(tile_w * fs), int(tile_h * fs)
        pad_x, pad_y = 40, 24
        big = Image.new('RGBA', (fw + 2 * pad_x, fh + 2 * pad_y), (0, 0, 0, 0))
        for im, dx, dy in ((back, -12, 0), (mid, 0, 0), (front, 14, 6)):
            layer = im.convert('RGBA').resize((fw + pad_x, fh + pad_y), Image.LANCZOS)
            big.alpha_composite(layer, (pad_x // 2 + dx, pad_y // 2 + dy))
        comp = big.crop((pad_x, pad_y, pad_x + fw, pad_y + fh))
        fm = Image.new('L', (fw, fh), 0)
        ImageDraw.Draw(fm).rounded_rectangle([0, 0, fw - 1, fh - 1], radius=int(24 * fs), fill=255)
        comp.putalpha(fm)
        shadow = Image.new('RGBA', (fw + 80, fh + 80), (0, 0, 0, 0))
        sm = Image.new('L', (fw + 80, fh + 80), 0)
        sm.paste(fm, (40, 58))
        sm = sm.filter(ImageFilter.GaussianBlur(22))
        shadow.putalpha(sm.point(lambda v: int(v * 0.6)))
        fx = 1290 - (fw - tile_w) // 2
        fy = y - (fh - tile_h) // 2
        mock.alpha_composite(shadow, (fx - 40, fy - 40))
        mock.alpha_composite(comp, (fx, fy))
        mock.convert('RGB').save(os.path.join(out, 'tvos_focus_mock.png'))

    for key in ('topshelf_top-shelf', 'topshelf_top-shelf-wide'):
        if key in previews:
            previews[key].save(os.path.join(out, key.replace('topshelf_top-shelf', 'topshelf') + '_1x.png'))

    # macOS, Flutter, Android, web, Windows at real sizes
    sheet = Image.new('RGBA', (1500, 420), (40, 40, 44, 255))
    d = ImageDraw.Draw(sheet)
    x = 20
    for label, im in (('macOS 256', macos_icon(light, 256)), ('macOS 128', macos_icon(light, 128)),
                      ('macOS 64', macos_icon(light, 64)), ('macOS 32', macos_icon(light, 32)),
                      ('macOS 16', macos_icon(light, 16)),
                      ('app_icon 192', previews['app_icon'].resize((192, 192), Image.LANCZOS)),
                      ('Android fg 216', previews['android_fg'].resize((216, 216), Image.LANCZOS)),
                      ('web maskable 192', previews['maskable'].resize((192, 192), Image.LANCZOS)),
                      ('favicon 64', rounded_icon(light, 64))):
        sheet.alpha_composite(im, (x, 40))
        d.text((x, 40 + im.size[1] + 8), label, font=small, fill=(220, 220, 220))
        x += im.size[0] + 30
    sheet.save(os.path.join(out, 'macos_flutter_android_web.png'))

    with open(os.path.join(out, 'ios_safe_area.txt'), 'w') as f:
        l, t, r, b = ios_bbox
        f.write('iOS 1024 icon, settled set bounding box as fractions of the side: '
                f'left {l:.3f} top {t:.3f} right {r:.3f} bottom {b:.3f}; '
                f'width {r - l:.3f} height {b - t:.3f}\n')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--previews', help='directory for the preview sheets and mocks')
    a = ap.parse_args()
    previews = {} if a.previews else None

    print('iOS 1024, three appearances')
    light_img, light_masks = render_square(1024, 0.80)
    dark_img, _ = render_square(1024, 0.80, dark=True)
    light = rgb_image(light_img)
    dark = rgb_image(dark_img)
    tint = rgb_image(tinted(light_img))
    make_ios(light, dark, tint)
    ios_bbox = bbox_of(light_masks['set'])
    print('  set bounding box in the 1024 icon: left %.3f top %.3f right %.3f bottom %.3f' % ios_bbox)

    print('macOS')
    make_macos(light)

    print('tvOS layered icons and Top Shelf')
    make_tvos(previews)

    print('Flutter, Android, web, Windows')
    make_flutter_android_web_windows(light, previews)

    if previews is not None:
        print('previews ->', a.previews)
        preview_sheets(a.previews, light, dark, tint, previews, ios_bbox)


if __name__ == '__main__':
    main()
