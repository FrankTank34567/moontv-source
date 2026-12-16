#!/usr/bin/env python3
"""Make the in-app brand art from the cold open's renderer.

    python3 tools/make-brand-art.py [--previews DIR]

the owner, 2026-11-08, on everything that still showed the old pictures: "I want
them changed too." So the lockup, the mark the player and the trickplay
preview draw, the painted cold open's three layers and the library tiles
are all the cold open's cartoon set, rendered by tools/cold_open_render.py
in the same look as the app icons (tools/make-app-icons.py).

WHAT IS MADE

  assets/images/logo_and_text.png            the lockup BrandMark draws on the
      sign-in flow, the startup screen, About and the screensaver: the set on
      transparency with its contact shadow, "Moon TV" in Futura Medium beside
      it in the Top Shelf's cream and cyan. 1600x360, about 4.4:1 like the
      file it replaces, so no screen's layout moves. Transparent, so it sits
      on whatever surface the theme gives it.

  assets/images/brand/moontv_mark.png        the mark as a picture: the set on
      transparency with its shadow, 1024 square. The player loading overlay
      and the trickplay settings preview draw it where they drew the SVG.

  assets/images/brand/mark_antenna.png       the painted cold open's layers.
  assets/images/brand/mark_set.png           Rendered FRONT-ON from far away so
  assets/images/brand/mark_moon.png          that the picture sits on the SVG
      mark's own 1024-unit grid: the renderer's set was built from that SVG,
      so the glass is <rect x="194" y="308" width="484" height="264"> again
      and the screen's own choreography (the phosphor clipped to the glass,
      the crescent rising inside it, the aerial tipping about its pivot) is
      unchanged. 1536 square, one layer each: the rods, the cabinet with the
      tube dark, the crescent alone.

  assets/images/library/library_livetv.png   the home row's tile art for a
  assets/images/library/library_generic.png  library with no server picture,
  tools/server-art/library_fitness.png       and the Fitness library's server
      copy. 1280x720 on the renderer's own stage. Live TV is the set with its
      broadcast drawn as cyan arcs off the aerial; Fitness is a dumbbell in
      the set's oak and cream with a heartbeat in the crescent's gradient;
      generic is three tapes on a shelf with one cyan spine. The two drawn
      subjects are drawn in the same toon manner: flat fills, a soft shade
      band, an ink line.

  assets/images/failure/calm_tuning_bg.png  the picture behind the tuning
      notice when CALM! TV is next: the crescent, glowing, on an indigo to
      near-black night with a few soft stars. 1920x1080.
  assets/images/failure/testcard_t3.jpg     the picture behind every other
      failure card: a navy test card (grid, a ringed target with ticks, two
      registration marks and two sunbursts a side, tick ladders) with the
      crescent at its centre and the bottom 30 percent left clear for the
      card's sentence. 1920x1080 JPEG, quality 90, 4:4:4.
      Both were outside image generations until 2026-11-16; they are drawn
      here now so every picture the app ships is reproducible from this repo.
      `--only failure` makes just these two.
"""
import argparse
import math
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import cold_open_render as R  # noqa: E402

SETTLED = 95 / R.FPS
TUBE_OFF = 0.5

CREAM = (0xEA, 0xDC, 0xC6)
ACCENT = (0x10, 0xF2, 0xF3)
# The light-surface wordmark. the owner, 2026-11-08: "Do the light theme version
# too, so it's always adaptive to what theme the device is using." The app's
# dark navy for "Moon" and the crescent's violet deepened until it clears
# WCAG AA (4.5:1) on white, Material's light scaffold (#FAFAFA) and its M3
# surface (#FEF7FF). The same four hex values are pinned in
# lib/ui/widgets/brand_assets.dart and checked by brand_mark_test.
INK_NAVY = (0x0F, 0x18, 0x2A)
VIOLET_DEEP = (0x6A, 0x2F, 0xD1)
LIGHT_SURFACES = {'white': (255, 255, 255), 'scaffold #FAFAFA': (0xFA, 0xFA, 0xFA),
                  'm3 surface #FEF7FF': (0xFE, 0xF7, 0xFF), 'mock #F2F2F6': (0xF2, 0xF2, 0xF6)}
DARK_SURFACES = {'moonfin #0F182A': (0x0F, 0x18, 0x2A), 'glass #07090F': (0x07, 0x09, 0x0F),
                 '8bit #1A1C2C': (0x1A, 0x1C, 0x2C), 'neon #0B0420': (0x0B, 0x04, 0x20)}


def contrast(a, b):
    def lum(c):
        def ch(v):
            v = v / 255.0
            return v / 12.92 if v <= 0.03928 else ((v + 0.055) / 1.055) ** 2.4
        return 0.2126 * ch(c[0]) + 0.7152 * ch(c[1]) + 0.0722 * ch(c[2])
    la, lb = lum(a), lum(b)
    hi, lo = max(la, lb), min(la, lb)
    return (hi + 0.05) / (lo + 0.05)
ACCENT_FAR = (0x8D, 0x46, 0xF6)
OAK = (0xA5, 0x77, 0x51)
OAK_LT = (0xC4, 0x9B, 0x71)
OAK_DK = (0x6E, 0x4C, 0x30)
INK = (0x1C, 0x12, 0x0B)
FUTURA = '/System/Library/Fonts/Supplemental/Futura.ttc'
AVENIR = '/System/Library/Fonts/Avenir Next.ttc'
RAJDHANI = os.path.join(REPO, 'assets', 'fonts', 'Rajdhani-Bold.ttf')


def wordmark_font(px):
    for path in (FUTURA, AVENIR, RAJDHANI):
        if os.path.exists(path):
            try:
                return ImageFont.truetype(path, px, index=0)
            except OSError:
                continue
    return ImageFont.load_default()


def to8(a):
    return (np.clip(a, 0, 1) * 255 + 0.5).astype(np.uint8)


def rgba(img, alpha):
    return Image.fromarray(np.dstack([to8(img), to8(alpha)]), 'RGBA')


def rgb(img):
    return Image.fromarray(to8(img), 'RGB')


def save(im, rel, **kw):
    path = os.path.join(REPO, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    im.save(path, **kw)
    print('  %-60s %dx%d %6.0f KB' % (rel, im.size[0], im.size[1], os.path.getsize(path) / 1024))
    return path


# ---------------------------------------------------------------- the set, cut out

def cutout(size, fill, centre=(0.5, 0.5), shadow_strength=0.85, shadow_colour=(0.0, 0.0, 0.0)):
    """The settled set on transparency with its contact shadow, from the
    icon camera. `fill` is the set's longer dimension over the side. On a
    light surface a black shadow at full strength reads as a smudge, so the
    light lockup asks for a lighter, navy-tinted one."""
    uc, vc, scale = R.framing(frames=[95], fill_px=fill * size, pad_fraction=0.0)
    uc += (0.5 - centre[0]) * size / scale
    vc -= (0.5 - centre[1]) * size / scale
    img, m = R.render(size, size, SETTLED, (uc, vc, scale), bloom_px=max(2, 0.025 * fill * size))
    shadow = m['shadow'] * shadow_strength * (1 - m['set'])
    alpha = np.clip(m['set'] + shadow, 0, 1)
    col = np.where((m['set'] > 0.02)[..., None], img, np.array(shadow_colour, dtype=np.float32)[None, None, :])
    return rgba(col, alpha), m


# ---------------------------------------------------------------- the lockup

def lockup(w=1600, h=360, light=False):
    set_px = int(h * 0.98)
    if light:
        mark, m = cutout(set_px, 0.90, centre=(0.5, 0.52), shadow_strength=0.38,
                         shadow_colour=(0x0F / 255, 0x18 / 255, 0x2A / 255))
    else:
        mark, m = cutout(set_px, 0.90, centre=(0.5, 0.52))
    im = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    im.alpha_composite(mark, (int(h * 0.08), (h - set_px) // 2))
    draw = ImageDraw.Draw(im)
    left = int(h * 0.08) + set_px + int(h * 0.10)
    region = w - left - int(h * 0.10)
    fs = int(min(0.62 * h, region / 4.2))
    font = wordmark_font(fs)
    tracking = max(1, int(0.03 * fs))
    parts = [('Moon', INK_NAVY), (' TV', VIOLET_DEEP)] if light else [('Moon', CREAM), (' TV', ACCENT)]
    widths = [sum(draw.textlength(c, font=font) + tracking for c in t) for t, _ in parts]
    total = sum(widths) - tracking
    x = left + (region - total) / 2
    bb = draw.textbbox((0, 0), 'Moon TV', font=font, anchor='ls')
    y = h / 2 - bb[1] / 2
    for (text, colour), _ in zip(parts, widths):
        for c in text:
            draw.text((x, y), c, font=font, fill=colour, anchor='ls')
            x += draw.textlength(c, font=font) + tracking
    return im


# ---------------------------------------------------------------- the front-on layers

def front_window(size):
    """The image-plane window that puts the SVG's 1024-unit grid exactly on
    a `size` square: the renderer's set is in SVG units times R.S about the
    grid centre, so grid unit 512 is world 0 and 1024 units are 1024 * R.S
    world units at the front face."""
    dist = 60.0
    depth = dist - R.CAB_HALF[2]
    scale = size / (1024.0 * R.S / depth)
    # the camera looks at world (0, -0.02, 0); the grid's centre is world
    # (0, 0), which therefore sits 0.02 / depth above the image centre
    vc = 0.02 / depth
    return (0.0, vc, scale), {'yaw': 0.0, 'pitch': 0.0, 'dist': dist}


def front_layers(size=1536):
    window, cam = front_window(size)
    bloom = 0.0001  # none: the painted screen draws its own light
    full, fm = R.render(size, size, SETTLED, window, bloom_px=bloom, camera=cam, shadow=False)
    dark, dm = R.render(size, size, SETTLED, window, bloom_px=bloom, camera=cam, shadow=False,
                        tube_t=TUBE_OFF, show_moon=False)
    bare, bm = R.render(size, size, SETTLED, window, bloom_px=bloom, camera=cam, shadow=False,
                        tube_t=TUBE_OFF, show_moon=False, show_rods=False)
    # set: the cabinet with the tube dark, no rods
    set_alpha = bm['set']
    set_rgb = np.where((set_alpha > 0.02)[..., None], bare, 0.0)
    # antenna: what the rods add over the bare cabinet
    rod_alpha = np.clip(dm['set'] - bm['set'] + np.max(np.abs(dark - bare), axis=-1) * 3.0, 0, 1)
    rod_alpha = np.where(dm['set'] > 0.02, rod_alpha, 0.0)
    rod_rgb = np.where((rod_alpha > 0.02)[..., None], dark, 0.0)
    # moon: the crescent alone, no glow, so the painter's rim and fade act on ink only
    moon_alpha = np.clip(fm['moon'], 0, 1)
    moon_alpha = np.where(moon_alpha > 0.5, moon_alpha, np.clip(moon_alpha * 0.4, 0, 0.5))
    moon_rgb = np.where((moon_alpha > 0.02)[..., None], full, 0.0)
    return rgba(rod_rgb, rod_alpha), rgba(set_rgb, set_alpha), rgba(moon_rgb, moon_alpha), rgb(full)


# ---------------------------------------------------------------- the tiles

TILE_W, TILE_H = 1280, 720


def stage(w, h):
    """The renderer's empty stage, as the tiles' common ground."""
    uc, vc, scale = R.framing(frames=[95], fill_px=0.78 * h, pad_fraction=0.0)
    img, _ = R.render(w, h, SETTLED, (uc, vc, scale), show_set=False, shadow=False, bloom_px=2)
    return rgb(img).convert('RGBA'), (uc, vc, scale)


def toon_rrect(draw, box, radius, fill, shade, ink_w):
    """A rounded rectangle in the toon manner: ink line, flat fill, a darker
    band along the bottom third and a light catch along the top."""
    x0, y0, x1, y1 = box
    draw.rounded_rectangle([x0 - ink_w, y0 - ink_w, x1 + ink_w, y1 + ink_w], radius=radius + ink_w, fill=INK)
    draw.rounded_rectangle(box, radius=radius, fill=fill)
    band_top = y0 + (y1 - y0) * 0.62
    draw.rounded_rectangle([x0, band_top, x1, y1], radius=radius, fill=shade)
    draw.rounded_rectangle([x0, band_top - radius, x1, band_top + 2], radius=0, fill=shade)
    hl = tuple(min(255, int(c * 1.18)) for c in fill)
    draw.rounded_rectangle([x0 + radius * 0.6, y0 + ink_w * 0.6, x1 - radius * 0.6, y0 + max(3, (y1 - y0) * 0.09)],
                           radius=max(2, int((y1 - y0) * 0.04)), fill=hl)


def tile_livetv():
    base, _ = stage(TILE_W, TILE_H)
    set_px = int(TILE_H * 0.98)
    mark, m = cutout(set_px, 0.80, centre=(0.5, 0.55))
    # the broadcast: three cyan arcs off the aerial, fading with distance
    arcs = Image.new('RGBA', base.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(arcs)
    cx, cy = TILE_W // 2 + 10, int(TILE_H * 0.36)
    for r, a in ((135, 0.75), (215, 0.45), (295, 0.25)):
        d.arc([cx - r, cy - r, cx + r, cy + r], start=205, end=335,
              fill=ACCENT + (int(255 * a),), width=16)
    arcs = arcs.filter(ImageFilter.GaussianBlur(0.6))
    base.alpha_composite(arcs)
    base.alpha_composite(mark, ((TILE_W - set_px) // 2, int(TILE_H * 0.08)))
    return base.convert('RGB')


def tile_fitness():
    base, _ = stage(TILE_W, TILE_H)
    d = ImageDraw.Draw(base)
    bar_y = 330
    # bar
    toon_rrect(d, (430, bar_y - 20, 850, bar_y + 20), 20, CREAM, (0xC9, 0xB8, 0x9E), 6)
    # plates, outer then inner on each side
    for cx in (395, 885):
        outer = (cx - 34, bar_y - 105, cx + 34, bar_y + 105)
        toon_rrect(d, outer, 20, OAK_LT, OAK, 6)
        ix = cx - 34 - 56 if cx < 640 else cx + 34 + 8
        toon_rrect(d, (ix, bar_y - 78, ix + 48, bar_y + 78), 16, OAK, OAK_DK, 6)
    # heartbeat, in the crescent's gradient, with an ink underline
    pts = [(120, 560), (420, 560), (470, 560), (510, 470), (560, 640), (610, 520), (650, 560), (1160, 560)]
    trace = Image.new('RGBA', base.size, (0, 0, 0, 0))
    td = ImageDraw.Draw(trace)
    td.line(pts, fill=INK, width=26, joint='curve')
    grad = Image.new('RGBA', base.size, (0, 0, 0, 0))
    g = np.linspace(0, 1, TILE_W)[None, :, None]
    col = np.array(ACCENT)[None, None, :] * (1 - g) + np.array(ACCENT_FAR)[None, None, :] * g
    grad_arr = np.zeros((TILE_H, TILE_W, 4), dtype=np.uint8)
    grad_arr[..., :3] = np.repeat(col, TILE_H, axis=0).astype(np.uint8)
    grad_arr[..., 3] = 255
    grad = Image.fromarray(grad_arr, 'RGBA')
    line = Image.new('L', base.size, 0)
    ImageDraw.Draw(line).line(pts, fill=255, width=16, joint='curve')
    grad.putalpha(line)
    base.alpha_composite(trace)
    base.alpha_composite(grad)
    return base.convert('RGB')


def tile_generic():
    base, _ = stage(TILE_W, TILE_H)
    d = ImageDraw.Draw(base)
    # the shelf
    toon_rrect(d, (170, 560, 1110, 600), 14, OAK, OAK_DK, 6)
    # three tapes standing on it, one leaning, one with a cyan spine
    tapes = [((340, 300, 470, 556), OAK_LT, OAK), ((500, 270, 640, 556), (0x2A, 0x3F, 0x6E), (0x1C, 0x2B, 0x4E)),
             ((680, 320, 790, 556), OAK, OAK_DK)]
    for box, fill, shade in tapes:
        toon_rrect(d, box, 18, fill, shade, 6)
        x0, y0, x1, y1 = box
        # a label
        lab = (x0 + (x1 - x0) * 0.22, y0 + (y1 - y0) * 0.16, x1 - (x1 - x0) * 0.22, y0 + (y1 - y0) * 0.42)
        d.rounded_rectangle(lab, radius=10, fill=CREAM)
    # the cyan spine on the middle tape
    d.rounded_rectangle((500 + 18, 270 + 34, 500 + 18 + 22, 556 - 34), radius=10, fill=ACCENT)
    # a leaning fourth tape, as a parallelogram
    d.polygon([(860, 556), (960, 556), (1010, 330), (910, 330)], fill=INK)
    d.polygon([(868, 550), (952, 550), (1000, 338), (916, 338)], fill=OAK_LT)
    d.polygon([(868, 550), (952, 550), (962, 470), (884, 470)], fill=OAK)
    return base.convert('RGB')


# ---------------------------------------------------------------- previews

def previews(out, lock, mark, antenna, tvset, moon, flat_front, tiles, lock_light=None):
    os.makedirs(out, exist_ok=True)
    font = wordmark_font(22)
    if lock_light is not None:
        lock_light.save(os.path.join(out, 'logo_and_text_light.png'))
        # the sign-in screen, light surface: the same layout as the dark mock
        W, H = 1920, 1080
        m = Image.new('RGBA', (W, H), (0xFA, 0xFA, 0xFA, 255))
        d = ImageDraw.Draw(m)
        lk_h = int(80 * 1.5)
        lk = lock_light.resize((int(lock_light.size[0] * lk_h / lock_light.size[1]), lk_h), Image.LANCZOS)
        m.alpha_composite(lk, ((W - lk.size[0]) // 2, 180))
        d.rounded_rectangle([W // 2 - 360, 420, W // 2 + 360, 500], radius=16, fill=(255, 255, 255, 255), outline=(200, 200, 210, 255), width=2)
        d.text((W // 2 - 340, 445), 'Server address', font=wordmark_font(26), fill=(120, 125, 140))
        d.rounded_rectangle([W // 2 - 360, 530, W // 2 + 360, 610], radius=16, fill=(0x6A, 0x2F, 0xD1, 255))
        d.text((W // 2 - 60, 555), 'Connect', font=wordmark_font(26), fill=(255, 255, 255))
        d.text((60, H - 60), 'Sign-in screen mock, light surface (#FAFAFA), lockup at 80 logical px', font=font, fill=(110, 110, 110))
        m.convert('RGB').save(os.path.join(out, 'signin_mock_light.png'))

    # sign-in screen mock (dark theme), 1920x1080: lockup at 80 logical px on a 1.5x TV scale
    W, H = 1920, 1080
    m = Image.new('RGBA', (W, H), (0x0F, 0x18, 0x2A, 255))
    d = ImageDraw.Draw(m)
    lk_h = int(80 * 1.5)
    lk = lock.resize((int(lock.size[0] * lk_h / lock.size[1]), lk_h), Image.LANCZOS)
    m.alpha_composite(lk, ((W - lk.size[0]) // 2, 180))
    d.rounded_rectangle([W // 2 - 360, 420, W // 2 + 360, 500], radius=16, fill=(30, 42, 66, 255))
    d.text((W // 2 - 340, 445), 'Server address', font=wordmark_font(26), fill=(150, 160, 180))
    d.rounded_rectangle([W // 2 - 360, 530, W // 2 + 360, 610], radius=16, fill=(0x10, 0xF2, 0xF3, 255))
    d.text((W // 2 - 60, 555), 'Connect', font=wordmark_font(26), fill=(10, 20, 30))
    d.text((60, H - 60), 'Sign-in screen mock, dark theme, lockup at 80 logical px', font=font, fill=(160, 160, 160))
    m.convert('RGB').save(os.path.join(out, 'signin_mock.png'))

    # About mock, light and dark surfaces at 72 logical px
    m = Image.new('RGBA', (1600, 500), (0x0F, 0x18, 0x2A, 255))
    d = ImageDraw.Draw(m)
    d.rectangle([800, 0, 1600, 500], fill=(0xF2, 0xF2, 0xF6, 255))
    lk_h = int(72 * 1.5)
    lk = lock.resize((int(lock.size[0] * lk_h / lock.size[1]), lk_h), Image.LANCZOS)
    m.alpha_composite(lk, ((800 - lk.size[0]) // 2, 120))
    lk2 = (lock_light or lock).resize(lk.size, Image.LANCZOS)
    m.alpha_composite(lk2, (800 + (800 - lk.size[0]) // 2, 120))
    d.text((40, 300), 'Moon TV 2.5.1', font=wordmark_font(28), fill=(220, 220, 230))
    d.text((840, 300), 'Moon TV 2.5.1', font=wordmark_font(28), fill=(40, 40, 50))
    d.text((40, 450), 'About screen mock: dark theme (left, dark lockup) and a light theme (right, light lockup)', font=font, fill=(160, 160, 160))
    m.convert('RGB').save(os.path.join(out, 'about_mock.png'))

    # loading overlay mock: black, mark at 180 logical px (1.5x), label under it
    m = Image.new('RGBA', (1280, 720), (0, 0, 0, 255))
    d = ImageDraw.Draw(m)
    mk = mark.resize((270, 270), Image.LANCZOS)
    m.alpha_composite(mk, ((1280 - 270) // 2, 180))
    d.text((1280 // 2 - 120, 480), 'L O A D I N G', font=wordmark_font(30), fill=ACCENT)
    d.text((40, 680), 'Player loading overlay mock (logoSize 180 at 1.5x); the trickplay preview draws the same picture', font=font, fill=(160, 160, 160))
    m.convert('RGB').save(os.path.join(out, 'loading_overlay_mock.png'))

    # tiles side by side at half size, and the front-on layers
    sheet = Image.new('RGB', (3 * 650 + 40, 420), (40, 40, 44))
    d = ImageDraw.Draw(sheet)
    for i, (name, im) in enumerate(tiles):
        sheet.paste(im.resize((640, 360), Image.LANCZOS), (10 + i * 650, 10))
        d.text((10 + i * 650, 380), name, font=font, fill=(220, 220, 220))
    sheet.save(os.path.join(out, 'library_tiles.png'))

    w = 384
    sheet = Image.new('RGBA', (4 * (w + 10) + 10, w + 50), (40, 40, 44, 255))
    d = ImageDraw.Draw(sheet)
    checker = Image.new('RGBA', (w, w), (90, 90, 90, 255))
    cd = ImageDraw.Draw(checker)
    for yy in range(0, w, 16):
        for xx in range(0, w, 16):
            if (xx // 16 + yy // 16) % 2 == 0:
                cd.rectangle([xx, yy, xx + 15, yy + 15], fill=(130, 130, 130, 255))
    for i, (name, im) in enumerate((('antenna', antenna), ('set (tube dark)', tvset), ('moon', moon), ('front-on composite', flat_front.convert('RGBA')))):
        t = checker.copy()
        t.alpha_composite(im.resize((w, w), Image.LANCZOS))
        sheet.alpha_composite(t, (10 + i * (w + 10), 10))
        d.text((10 + i * (w + 10), w + 18), name, font=font, fill=(220, 220, 220))
    sheet.convert('RGB').save(os.path.join(out, 'painted_cold_open_layers.png'))
    lock.save(os.path.join(out, 'logo_and_text.png'))



# ------------------------------------------------------------ the failure cards
#
# The crescent here is the SVG mark's own (tools/moontv_logo.svg, crescentMask
# and moonGrad): a disc of radius 103 with a disc of radius 92 punched out at
# (+49, -29), coloured top to bottom through the four moonGrad stops.

MOON_STOPS = ((0.07, (0x10, 0xF2, 0xF3)), (0.28, (0x49, 0xAF, 0xFA)),
              (0.57, (0x80, 0x5E, 0xF7)), (0.85, (0x8D, 0x46, 0xF6)))


def _grad(t):
    t = np.clip(t, 0, 1)
    out = np.zeros(t.shape + (3,), np.float32)
    xs = [s for s, _ in MOON_STOPS]
    for k in range(3):
        out[..., k] = np.interp(t, xs, [c[k] / 255.0 for _, c in MOON_STOPS])
    return out


def _crescent(w, h, cx, cy, r, ss=4):
    """Coverage (0..1) of the mark's crescent centred on its disc at (cx, cy)
    with disc radius r, and its moonGrad colour, supersampled ss x ss."""
    ys, xs = np.mgrid[0:h * ss, 0:w * ss].astype(np.float32)
    xs = (xs + 0.5) / ss
    ys = (ys + 0.5) / ss
    k = r / 103.0
    disc = (xs - cx) ** 2 + (ys - cy) ** 2 <= r * r
    bite = (xs - (cx + 49 * k)) ** 2 + (ys - (cy - 29 * k)) ** 2 <= (92 * k) ** 2
    m = (disc & ~bite).astype(np.float32)
    m = m.reshape(h, ss, w, ss).mean(axis=(1, 3))
    yy = np.arange(h, dtype=np.float32)[:, None] + 0.5
    col = _grad(np.broadcast_to((yy - (cy - r)) / (2 * r), (h, w)))
    return m, col


def _blur(a, radius):
    im = Image.fromarray(to8(a)).filter(ImageFilter.GaussianBlur(radius))
    return np.asarray(im, np.float32) / 255.0


def calm_tuning_bg(w=1920, h=1080):
    """The crescent glowing on a calm night: indigo at the top easing to a
    violet near-black, a soft vignette, a few blurred stars. No grid, no
    ticks, nothing that reads as machinery (calm_tuning_background.dart)."""
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    top = np.array([0x0C, 0x19, 0x45], np.float32) / 255
    bottom = np.array([0x14, 0x08, 0x26], np.float32) / 255
    t = (yy / (h - 1))[..., None]
    sky = top * (1 - t) + bottom * t
    d = np.sqrt(((xx - w / 2) / (w * 0.62)) ** 2 + ((yy - h / 2) / (h * 0.62)) ** 2)
    sky *= (1 - 0.78 * np.clip(d, 0, 1) ** 1.6)[..., None]
    cx, cy, r = w / 2 - 12, h / 2, 0.185 * h
    halo = np.exp(-(((xx - cx) ** 2 + (yy - cy) ** 2) / (2 * (0.42 * h) ** 2)))
    sky += halo[..., None] * np.array([0.10, 0.11, 0.24], np.float32)
    rng = np.random.default_rng(20261116)
    stars = np.zeros((h, w), np.float32)
    placed = 0
    while placed < 11:
        sx, sy = rng.uniform(0.08, 0.92) * w, rng.uniform(0.08, 0.92) * h
        if (sx - cx) ** 2 + (sy - cy) ** 2 < (2.3 * r) ** 2:
            continue
        rad = rng.uniform(3.0, 6.5)
        bright = rng.uniform(0.45, 0.85)
        stars += bright * np.exp(-(((xx - sx) ** 2 + (yy - sy) ** 2) / (2 * rad * rad)))
        placed += 1
    sky += np.clip(stars, 0, 1)[..., None] * np.array([0.85, 0.88, 0.95], np.float32)
    m, col = _crescent(w, h, cx, cy, r)
    glow = _blur(m, 0.16 * r)
    glow_col = _grad(np.broadcast_to((yy - (cy - r)) / (2 * r), (h, w)))
    sky = sky + glow[..., None] * glow_col * 0.55
    # A soft light on the lit limb, so the crescent reads as a body, not a sticker.
    shade = np.clip(1.0 - 0.18 * ((xx - (cx - 0.55 * r)) ** 2 + (yy - cy) ** 2) / (r * r), 0.78, 1.0)
    face = col * shade[..., None]
    img = sky * (1 - m[..., None]) + face * m[..., None]
    return rgb(img)


def failure_test_card(w=1920, h=1080):
    """A calm navy test card: grid lines, the ringed target with its ticks and
    crosshair, a registration mark and a sunburst on each side, two tick
    ladders, and the crescent in the middle. Everything sits above 70 percent
    of the height; below is plain navy for the card's sentence
    (failure_test_card.dart)."""
    ss = 2
    W, H = w * ss, h * ss
    navy = (2, 34, 75)
    line = (102, 154, 230)
    bright = (148, 180, 252)
    im = Image.new('RGB', (W, H), navy)
    dr = ImageDraw.Draw(im)
    band = int(0.695 * H)
    step = 96 * ss
    x0 = 34 * ss
    for x in range(x0, W, step):
        dr.line([(x, 0), (x, band)], fill=line, width=2 * ss)
    y = 36 * ss
    while y <= band:
        dr.line([(0, y), (W, y)], fill=line, width=2 * ss)
        y += 80 * ss
    dr.line([(0, band), (W, band)], fill=line, width=2 * ss)
    cx, cy = W // 2, int(0.355 * H)

    def ring(x, y, r, width=3, fill=None, outline=bright):
        dr.ellipse([x - r, y - r, x + r, y + r], fill=fill, outline=outline, width=width * ss)

    # The middle: three rings, a crosshair, twenty ticks; clear inside.
    R0 = 358 * ss
    ring(cx, cy, R0, width=5, fill=navy)
    ring(cx, cy, 236 * ss)
    ring(cx, cy, 168 * ss)
    for a in range(0, 360, 18):
        if a % 90 == 0:
            continue
        t = math.radians(a)
        r1, r2 = 250 * ss, 290 * ss
        dr.line([(cx + r1 * math.cos(t), cy + r1 * math.sin(t)),
                 (cx + r2 * math.cos(t), cy + r2 * math.sin(t))], fill=bright, width=3 * ss)
    for (dx, dy) in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        dr.line([(cx + dx * 168 * ss, cy + dy * 168 * ss), (cx + dx * 236 * ss, cy + dy * 236 * ss)],
                fill=bright, width=3 * ss)
        dr.line([(cx + dx * 246 * ss, cy + dy * 246 * ss), (cx + dx * 385 * ss, cy + dy * 372 * ss)],
                fill=bright, width=5 * ss)

    # Each side: a registration mark above, a sunburst below, a tick ladder.
    for side in (-1, 1):
        sx = cx + side * 750 * ss
        ry = int(0.171 * H)
        ring(sx, ry, 132 * ss, width=3)
        ring(sx, ry, 110 * ss, width=3)
        dr.ellipse([sx - 38 * ss, ry - 38 * ss, sx + 38 * ss, ry + 38 * ss], fill=(118, 158, 238))
        dr.line([(sx - 134 * ss, ry), (sx + 134 * ss, ry)], fill=bright, width=3 * ss)
        dr.line([(sx, ry - 134 * ss), (sx, ry + 134 * ss)], fill=bright, width=3 * ss)
        by = int(0.526 * H)
        ring(sx, by, 114 * ss, width=2, fill=navy)
        for k in range(48):
            t = 2 * math.pi * k / 48
            dr.line([(sx + 32 * ss * math.cos(t), by + 32 * ss * math.sin(t)),
                     (sx + 112 * ss * math.cos(t), by + 112 * ss * math.sin(t))], fill=line, width=2 * ss)
        ring(sx, by, 32 * ss, width=3, fill=navy)
        dr.line([(sx - 144 * ss, by), (sx + 144 * ss, by)], fill=bright, width=3 * ss)
        dr.line([(sx, by - 138 * ss), (sx, by + 138 * ss)], fill=bright, width=3 * ss)
        lx = cx + side * 477 * ss
        for k in range(7):
            ty = (146 + 80 * k) * ss
            for off in (0, 25):
                dr.line([(lx - 14 * ss, ty + off * ss), (lx + 14 * ss, ty + off * ss)], fill=bright, width=2 * ss)

    im = im.resize((w, h), Image.LANCZOS)
    a = np.asarray(im, np.float32) / 255.0
    m, col = _crescent(w, h, w / 2, 0.355 * h + 2, 110)
    a = a * (1 - m[..., None]) + col * m[..., None]
    # A whisper of grain, as broadcast navy has; seeded, so the file repeats.
    rng = np.random.default_rng(20261116)
    a += rng.normal(0, 0.006, a.shape).astype(np.float32)
    return rgb(a)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--previews')
    ap.add_argument('--server-art-copy', help='also write library_fitness.png here, for the deploy')
    ap.add_argument('--only', choices=['failure'], help='make only this group')
    a = ap.parse_args()

    if a.only in (None, 'failure'):
        print('the failure cards')
        save(calm_tuning_bg(), 'assets/images/failure/calm_tuning_bg.png', optimize=True)
        save(failure_test_card(), 'assets/images/failure/testcard_t3.jpg',
             quality=90, subsampling=0, optimize=True)
        if a.only == 'failure':
            return

    print('the lockup, dark and light')
    lock = lockup()
    save(lock, 'assets/images/logo_and_text.png', optimize=True)
    lock_light = lockup(light=True)
    save(lock_light, 'assets/images/logo_and_text_light.png', optimize=True)
    for name, surface in DARK_SURFACES.items():
        print('  dark wordmark on %-18s Moon %.1f:1  TV %.1f:1' % (name, contrast(CREAM, surface), contrast(ACCENT, surface)))
    for name, surface in LIGHT_SURFACES.items():
        print('  light wordmark on %-18s Moon %.1f:1  TV %.1f:1' % (name, contrast(INK_NAVY, surface), contrast(VIOLET_DEEP, surface)))

    print('the mark as a picture')
    mark, _ = cutout(1024, 0.86)
    save(mark, 'assets/images/brand/moontv_mark.png', optimize=True)

    print('the painted cold open layers, front-on on the 1024 grid')
    antenna, tvset, moon, flat_front = front_layers(1536)
    save(antenna, 'assets/images/brand/mark_antenna.png', optimize=True)
    save(tvset, 'assets/images/brand/mark_set.png', optimize=True)
    save(moon, 'assets/images/brand/mark_moon.png', optimize=True)

    print('library tiles')
    tiles = [('Live TV', tile_livetv()), ('Fitness (server)', tile_fitness()), ('generic', tile_generic())]
    save(tiles[0][1], 'assets/images/library/library_livetv.png', optimize=True)
    save(tiles[2][1], 'assets/images/library/library_generic.png', optimize=True)
    save(tiles[1][1], 'tools/server-art/library_fitness.png', optimize=True)
    if a.server_art_copy:
        os.makedirs(a.server_art_copy, exist_ok=True)
        tiles[1][1].save(os.path.join(a.server_art_copy, 'library_fitness.png'), optimize=True)

    if a.previews:
        print('previews ->', a.previews)
        previews(a.previews, lock, mark, antenna, tvset, moon, flat_front, tiles, lock_light)


if __name__ == '__main__':
    main()
