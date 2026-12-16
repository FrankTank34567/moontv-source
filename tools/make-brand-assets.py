#!/usr/bin/env python3
"""Generate the Moon TV library tile art and the logo lockup.

    python3 tools/make-brand-assets.py

THE APP ICONS ARE NO LONGER MADE HERE. Since 2026-11-08 every app icon (iOS,
macOS, tvOS layers and Top Shelf, Flutter app_icon.png, Android, web,
Windows) comes from tools/make-app-icons.py, which renders the cold open's
own cartoon set with tools/cold_open_render.py. The icon sections below are
the record of how the Veo-frame icons were built and are superseded; running
this script's icon steps would put the old television back. What this file
still owns is the library tile art and the logo lockup, which are drawn from
the SVG mark and are not the app icon.

The header that follows describes the 2026-09-19 Veo-frame generation.

THE MARK NOW COMES FROM THE FILM, NOT FROM A DRAWING. the owner, 2026-09-19: "the old
icon used on the apple tv home page should match the new cold open tv animation."
It did not. The icon was a chocolate-brown cartoon set with a speaker grille, gold
ball-tipped aerials and a crescent running violet into blue; the cold open is a
warm light-oak set with bare tan rabbit ears, a deep indigo screen and a crescent
running cyan into violet. Two products.

So the television in the icon is no longer drawn. It is FRAME 95 of the approved
4K master,

    server-scripts/video-staging/cold_open_v6_veofast_4k_minimal_cool_flat.mp4
    3840x2160, 24fps, 96 frames, md5 1820a3a7e99dd08777eac4a1454eaaf3

which is the same frame that ships as assets/images/cold_open_still.jpg. The icon
does not approximate the cold open; it is the cold open.

WHERE THE PIXELS COME FROM. This Mac has sips and nothing else: no ffmpeg, no
ImageMagick, no PIL. The frame work was done on the server (ffmpeg 7.1.5,
numpy) and the results are checked in beside the master as

    server-scripts/brand-plates-2026-09-19/

Those plates are the input to this script. Regenerating them is documented in
that directory's README. What this script still does is composite and letter
them, which needs a text renderer.

WHY IT DRIVES CHROME. Chrome headless is the only renderer on this machine that
can lay out text, rasterise SVG with gradients and masks, and screenshot to an
exact pixel size. It is an odd tool for the job and it is the only one here that
works.

TVOS IS NOT A SQUARE ICON. Apple TV uses a LAYERED icon: .imagestacklayer images
the system slides against each other when the icon takes focus. They are
landscape, 400x240 up to 2560x1536. The split is:

    Back layer   the room, the set, the aerial and the dark glass. OPAQUE, full
                 bleed, no rounded corners. tvOS masks it; alpha or baked corners
                 show as black notches.
    Front layer  the crescent alone, on transparency.

The aerial is on the BACK layer with the set, which is a change. It used to float
on the front. It is bolted to the cabinet, so sliding it against the cabinet
reads as a glitch and not as depth. The crescent is the one thing in the clip
that arrives late and sits on the glass, so it is the one thing that floats.

Two layers, not three. Separating the set from the room would be a nicer effect
and needs a matte of the cabinet plus a decision about what its contact shadow
and floor reflection do; get that wrong and the set slides off its own shadow.
Nobody here can see the result on a television, so it is not worth the risk.

WINDOWS IS NOT HANDLED. windows/runner/resources/app_icon.ico needs a real .ico
encoder and there is none on this machine. Windows is deferred anyway. Listed
here so the gap is recorded rather than discovered later.
"""
import os
import shutil
import subprocess
import sys
import tempfile

CHROME = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SVG = os.path.join(REPO, "tools", "moontv_logo.svg")  # moved out of the bundle 2026-11-08
PLATES = os.environ.get("MOONTV_PLATES") or os.path.join(
    os.path.dirname(REPO), "server-scripts", "brand-plates-2026-09-19")

# Where the finished assets land. Normally the repo. Overridden so the SECOND,
# generated candidate set can be built into a staging tree without touching the
# tree that ships. See server-scripts/brand-generated-2026-09-19/README.
OUT_ROOT = os.environ.get("MOONTV_OUT_ROOT") or REPO

# Every colour below is measured off frame 95, not chosen. See the header of
# tools/moontv_logo.svg for the readings.
GROUND = "#070C10"      # the clip's ground: near-black, desaturated teal
OAK = "#A57751"         # wood median
OAK_DK = "#7A5335"      # wood shadow
OAK_LT = "#D5B394"      # wood highlight
CREAM = "#EADCC6"       # a lightened oak, for the wordmark
ACCENT = "#10F2F3"      # the crescent's cyan, the only saturated colour in the clip
ACCENT_FAR = "#8D46F6"  # the crescent's violet

WORD_FONT = '"Futura","Avenir Next",system-ui'


def plate(name):
    p = os.path.join(PLATES, name)
    if not os.path.exists(p):
        raise SystemExit(
            "missing plate %s\n"
            "The frame-derived plates live in %s and are built on the the server\n"
            "host from the 4K master. See that directory's README." % (p, PLATES))
    return p


def run_chrome(html, out, w, h, transparent, assets=()):
    with tempfile.TemporaryDirectory() as td:
        shutil.copy(SVG, os.path.join(td, "mark.svg"))
        for a in assets:
            shutil.copy(a, os.path.join(td, os.path.basename(a)))
        for name, body in html.items():
            with open(os.path.join(td, name), "w") as f:
                f.write(body)
        page = os.path.join(td, "page.html")
        cmd = [CHROME, "--headless", "--disable-gpu", "--no-sandbox", "--hide-scrollbars",
               "--force-device-scale-factor=1",
               "--screenshot=" + out, "--window-size=%d,%d" % (w, h)]
        if transparent:
            cmd.append("--default-background-color=00000000")
        cmd.append("file://" + page)
        r = subprocess.run(cmd, capture_output=True)
        if not os.path.exists(out):
            sys.stderr.write(r.stderr.decode("utf-8", "replace")[-2000:])
            raise SystemExit("chrome produced nothing for " + out)


# The tagged top-level groups in the SVG. Still used for the library tile art,
# which is drawn rather than filmed. NOT used for the tvOS icon any more.
FLOATING = ["antenna", "moon"]
SET = ["set"]


def variant(drop_ids):
    """Return the SVG with the named top-level groups removed, nesting and all.

    A regex is not enough here. `<g id="set">` contains further `<g>` elements, so
    a non-greedy `.*?</g>` stops at the first inner close tag and leaves a
    mangled, unbalanced document that a browser renders as a nearly empty layer
    rather than erroring. Walk the tags and count depth instead.
    """
    s = open(SVG).read()
    for gid in drop_ids:
        open_tag = '<g id="%s"' % gid
        start = s.find(open_tag)
        if start < 0:
            raise SystemExit("no group id=%s in %s" % (gid, SVG))
        depth = 0
        i = start
        while i < len(s):
            g = s.find("<g", i)
            c = s.find("</g>", i)
            if c < 0:
                raise SystemExit("unbalanced <g> around id=%s" % gid)
            if g >= 0 and g < c:
                depth += 1
                i = g + 2
            else:
                depth -= 1
                i = c + 4
                if depth == 0:
                    break
        else:
            raise SystemExit("unbalanced <g> around id=%s" % gid)
        end = i
        while end < len(s) and s[end] in " \t":
            end += 1
        if end < len(s) and s[end] == "\n":
            end += 1
        s = s[:start] + s[end:]
    return s


# ---------------------------------------------------------------------------
# Pages
# ---------------------------------------------------------------------------

def page_square(size, radius=0.225):
    """A square icon: the film's square plate, corner-masked.

    The plate is already full bleed and already the right ground colour, so
    there is nothing to pad. `radius` 0 leaves square corners, which is what iOS
    wants because the system masks them itself.
    """
    return {"page.html": """<html><head><style>
html,body{{margin:0;padding:0;background:transparent}}
.tile{{width:{s}px;height:{s}px;border-radius:{r}px;overflow:hidden;background:{g}}}
img{{width:{s}px;height:{s}px;display:block}}
</style></head><body><div class="tile"><img src="square-1024.png"></div></body></html>
""".format(s=size, r=int(size * radius), g=GROUND)}


def page_topshelf(lw, lh, scale, plate_name):
    """Top Shelf: the film across the left of the banner, wordmark to its right.

    The plate already carries the set bled 10 percent off the left edge with the
    clip's own background continued sideways, so the banner has no seam. What is
    left is where the words go. Laid out in LOGICAL units and multiplied by
    `scale` so the 1x and 2x of the same asset are the same picture.
    """
    fw = round(lh * 3840 / 2160.0)          # film width at banner height
    film_right = fw - round(0.10 * fw)      # the plate bleeds it 10% off the left
    pad = 0.055 * lh
    region = lw - film_right
    fs = min(0.30 * lh, (region - 2 * pad) / 4.6)
    return {"page.html": """<html><head><style>
html,body{{margin:0;padding:0;background:{g}}}
.b{{position:relative;width:{w}px;height:{h}px;overflow:hidden}}
.b img{{position:absolute;left:0;top:0;width:{w}px;height:{h}px;display:block}}
.word{{position:absolute;left:{tl}px;top:0;width:{tw}px;height:{h}px;
      display:flex;align-items:center;justify-content:center;
      font-family:{ff};font-weight:500;font-size:{fs}px;letter-spacing:{ls}px;
      color:{cream};line-height:1;white-space:nowrap}}
.a{{color:{acc}}}
</style></head><body><div class="b"><img src="{p}">
<div class="word">Moon<span class="a">&nbsp;TV</span></div></div></body></html>
""".format(w=int(lw * scale), h=int(lh * scale), p=plate_name,
           tl=int(film_right * scale), tw=int(region * scale),
           fs=int(fs * scale), ls=max(1, int(0.018 * fs * scale)),
           ff=WORD_FONT, cream=CREAM, acc=ACCENT, g=GROUND)}


def px_size(path):
    """(w, h) of a PNG, via sips. The only image reader on this machine."""
    out = subprocess.run(["sips", "-g", "pixelWidth", "-g", "pixelHeight", path],
                         capture_output=True, text=True).stdout
    d = dict(l.strip().split(": ") for l in out.splitlines() if ": " in l)
    return int(d["pixelWidth"]), int(d["pixelHeight"])


def page_lockup(w, h, cut_w, cut_h):
    """The wordmark lockup, on transparency, for BrandMark.

    For the FRAME-DERIVED plates this is the CABINET ONLY. The aerial is
    deliberately absent there: it runs off the top of every frame the clip ever
    shot, so a cutout that includes it ends in two severed rods. On the icon
    that reads as a crop, because the icon is full bleed; on a mark floating
    over a settings surface it reads as a mistake. The cabinet, the glass and
    the crescent carry the identity on their own at this size.

    For the GENERATED plates the aerial is whole, so the cutout has it and is
    nearly square instead of landscape. The layout is driven off the cutout's
    real pixel size rather than a constant so both work.
    """
    mark_h = int(h * 0.92)
    mark_w = int(mark_h * cut_w / float(cut_h))   # measured, not assumed: the
    # frame-derived cutout is cabinet-only and landscape, the generated one
    # includes the aerial and is nearly square.
    gap = int(h * 0.10)
    fs = int(min(h * 0.42, (w - mark_w - gap) / 4.6))
    return {"page.html": """<html><head><style>
html,body{{margin:0;padding:0;background:transparent}}
.wrap{{width:{w}px;height:{h}px;display:flex;align-items:center;
      justify-content:center;gap:{gap}px}}
img{{width:{mw}px;height:{mh}px;display:block;flex:none}}
.word{{font-family:{ff};font-weight:500;font-size:{fs}px;letter-spacing:{ls}px;
      color:{cream};line-height:1;white-space:nowrap}}
.a{{color:{acc}}}
</style></head><body><div class="wrap"><img src="tv-cutout.png">
<div class="word">Moon<span class="a">&nbsp;TV</span></div></div></body></html>
""".format(w=w, h=h, mw=mark_w, mh=mark_h, gap=gap, fs=fs,
           ls=max(1, int(0.018 * fs)), ff=WORD_FONT, cream=CREAM, acc=ACCENT)}


# ---------------------------------------------------------------------------
# LIBRARY TILE ART
#
# The home screen's "My Media" row shows one tile per library, using the
# library's Primary image from the server. A library with no such image fell
# back to its NAME in spaced capitals on a gradient, which on a television
# reads as an error or an unfinished screen. the owner, 2026-09-12: "Fitness and
# live tv tiles should have generic pictures instead of just text."
#
# These stay DRAWN rather than filmed. They are not the mark; they are three
# different subjects (a broadcast, a dumbbell, a shelf of tapes) that have to
# share its palette, and there is no footage of any of them. What changed on
# 2026-09-19 is the palette: the gold is gone, the walnut is now the clip's
# light oak, and the broadcast arcs are the crescent's cyan, because cyan is
# the only saturated colour the clip contains.
#
# All three are 16:9 at 1280x720: the tile is about 236x131 logical, drawn
# through a 1.45x FittedBox on a 2x display, so it needs ~700x390 real pixels
# to be sharp; 1280 leaves headroom for a larger tile size preference.
# ---------------------------------------------------------------------------
TILE_W, TILE_H = 1280, 720


def _tile_page(body_svg, extra_html=""):
    return {"page.html": """<html><head><style>
html,body{{margin:0;padding:0;background:{g}}}
.tile{{position:relative;width:{w}px;height:{h}px;overflow:hidden;
      background:radial-gradient(ellipse at 50% 40%,#12182A 0%,{g} 70%)}}
.tile > *{{position:absolute;left:0;top:0}}
</style></head><body><div class="tile">{extra}
<svg width="{w}" height="{h}" viewBox="0 0 {w} {h}" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="moon" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0.07" stop-color="{c0}"/><stop offset="0.28" stop-color="#49AFFA"/>
    <stop offset="0.57" stop-color="#805EF7"/><stop offset="0.85" stop-color="{c1}"/>
  </linearGradient>
</defs>
{body}
</svg></div></body></html>
""".format(g=GROUND, w=TILE_W, h=TILE_H, extra=extra_html, body=body_svg,
           c0=ACCENT, c1=ACCENT_FAR)}


def page_tile_livetv():
    # The set itself, with the broadcast it is receiving drawn as three arcs
    # off the aerial. Reuses the mark so it is unmistakably the same object.
    # The arcs were gold; gold is not in the clip, so they are the crescent's
    # cyan, fading out as they get further from the set.
    arcs = "".join(
        '<path d="M {x0} {y} A {r} {r} 0 0 1 {x1} {y}" fill="none" stroke="{c}" '
        'stroke-width="14" stroke-linecap="round" opacity="{o}"/>'.format(
            x0=640 - r, x1=640 + r, y=250, r=r, c=ACCENT, o=o)
        for r, o in ((150, 0.70), (240, 0.42), (330, 0.22)))
    mark = ('<img src="mark.svg" style="left:{l}px;top:{t}px;width:{s}px;height:{s}px">'
            .format(s=560, l=(TILE_W - 560) // 2, t=150))
    return _tile_page(arcs, extra_html=mark)


def page_tile_fitness():
    # A dumbbell in the set's own oak and cream, and a heartbeat trace in the
    # crescent's gradient. Solid shapes only, nothing thinner than 14 units.
    bar_y = 330
    svg = []
    svg.append('<rect x="440" y="{y}" width="400" height="34" rx="17" fill="{c}"/>'.format(y=bar_y - 17, c=CREAM))
    for cx in (400, 880):
        svg.append('<rect x="{x}" y="{y}" width="60" height="200" rx="18" fill="{c}"/>'.format(x=cx - 30, y=bar_y - 100, c=OAK_LT))
        svg.append('<rect x="{x}" y="{y}" width="44" height="150" rx="14" fill="{c}"/>'.format(
            x=cx - 30 - 60 if cx < 640 else cx + 30 + 16, y=bar_y - 75, c=OAK))
    svg.append('<polyline points="120,560 420,560 470,560 510,470 560,640 610,520 650,560 1160,560" '
               'fill="none" stroke="url(#moon)" stroke-width="16" stroke-linejoin="round" stroke-linecap="round"/>')
    return _tile_page("".join(svg))


def page_tile_generic():
    # Three tapes on a shelf, in the cabinet's own woods with one cyan spine.
    # Abstract on purpose: it stands in for any library the server has not
    # given a picture, so it must not claim to be a film or a show.
    svg = []
    svg.append('<rect x="200" y="520" width="880" height="26" rx="13" fill="{c}"/>'.format(c=OAK_DK))
    for x, h, c in ((330, 300, OAK), (500, 340, ACCENT), (670, 280, OAK_LT), (840, 320, OAK_DK)):
        svg.append('<rect x="{x}" y="{y}" width="120" height="{h}" rx="16" fill="{c}"/>'.format(x=x, y=520 - h, h=h, c=c))
        svg.append('<rect x="{x}" y="{y}" width="120" height="30" rx="10" fill="{cr}" opacity="0.85"/>'.format(
            x=x, y=520 - h + 34, cr=CREAM))
    return _tile_page("".join(svg))


def emit(path, html, w, h, transparent, assets=()):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    run_chrome(html, path, w, h, transparent, assets)
    print("  %-72s %dx%d" % (os.path.relpath(path, OUT_ROOT), w, h))


def copy(src, path, w, h):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    shutil.copyfile(src, path)
    print("  %-72s %dx%d  (plate, verbatim)" % (os.path.relpath(path, OUT_ROOT), w, h))


def main():
    if not os.path.exists(CHROME):
        raise SystemExit("Chrome not found at %s. It is the only renderer here." % CHROME)
    sq = plate("square-1024.png")
    cut = plate("tv-cutout.png")

    if os.environ.get("MOONTV_OLD_ICONS") != "1":
        print("App icons: skipped. They are made by tools/make-app-icons.py now; "
              "set MOONTV_OLD_ICONS=1 to rebuild the 2026-09-19 Veo-frame icons.")
        _tiles(sq, cut)
        return

    print("tvOS layered icon: the plates go in verbatim, nothing is recomposited")
    tv = os.path.join(OUT_ROOT, "tvos/Runner/Assets.xcassets/AppIcon.brandassets")
    for stack, stem, sizes in [
            ("App Icon.imagestack", "App-Icon-Small", [(400, 240, 1), (800, 480, 2)]),
            ("App Icon - App Store.imagestack", "App-Icon-Large",
             [(1280, 768, 1), (2560, 1536, 2)])]:
        for w, h, scale in sizes:
            for layer in ("Back", "Front"):
                copy(plate("%s-%dx.%s.png" % (stem, scale, layer.lower())),
                     os.path.join(tv, stack, "%s.imagestacklayer" % layer,
                                  "Content.imageset", "%s-%dx.png" % (stem, scale)),
                     w, h)

    print("tvOS Top Shelf")
    for lw, lh, stem in ((1920, 720, "Top-Shelf"), (2320, 720, "Top-Shelf-Wide")):
        for scale in (1, 2):
            p = plate("%s-%dx.plate.png" % (stem, scale))
            emit(os.path.join(tv, "Top Shelf Image%s.imageset" %
                              (" Wide" if "Wide" in stem else ""),
                              "%s-%dx.png" % (stem, scale)),
                 page_topshelf(lw, lh, scale, os.path.basename(p)),
                 lw * scale, lh * scale, False, assets=[p])

    print("Flutter assets")
    emit(os.path.join(OUT_ROOT, "assets/icons/app_icon.png"),
         page_square(1024), 1024, 1024, True, assets=[sq])

    print("macOS AppIcon.appiconset")
    for n in (16, 32, 64, 128, 256, 512, 1024):
        emit(os.path.join(OUT_ROOT, "macos/Runner/Assets.xcassets/AppIcon.appiconset",
                          "app_icon_%d.png" % n),
             page_square(n), n, n, False, assets=[sq])

    print("iOS AppIcon.appiconset")
    ios = [("20x20", 1, 20), ("20x20", 2, 40), ("20x20", 3, 60),
           ("29x29", 1, 29), ("29x29", 2, 58), ("29x29", 3, 87),
           ("40x40", 1, 40), ("40x40", 2, 80), ("40x40", 3, 120),
           ("60x60", 2, 120), ("60x60", 3, 180),
           ("76x76", 1, 76), ("76x76", 2, 152),
           ("83.5x83.5", 2, 167), ("1024x1024", 1, 1024)]
    for label, scale, px in ios:
        # iOS icons must be fully opaque with square corners; the system masks them.
        emit(os.path.join(OUT_ROOT, "ios/Runner/Assets.xcassets/AppIcon.appiconset",
                          "Icon-App-%s@%dx.png" % (label, scale)),
             page_square(px, radius=0), px, px, False, assets=[sq])

    _tiles(sq, cut)


def _tiles(sq, cut):
    print("Logo lockup (in-app, not the icon)")
    emit(os.path.join(OUT_ROOT, "assets/images/logo_and_text.png"),
         page_lockup(1179, 266, *px_size(cut)), 1179, 266, True, assets=[cut])
    print("Library tile art (see LIBRARY TILE ART above)")
    lib_dir = os.path.join(OUT_ROOT, "assets", "images", "library")
    emit(os.path.join(lib_dir, "library_livetv.png"),  page_tile_livetv(),  TILE_W, TILE_H, False)
    emit(os.path.join(lib_dir, "library_generic.png"), page_tile_generic(), TILE_W, TILE_H, False)
    # Not bundled in the app; uploaded to the server as the Fitness library's
    # Primary image. Kept in the repo so it can be regenerated and re-uploaded.
    emit(os.path.join(OUT_ROOT, "tools", "server-art", "library_fitness.png"),
         page_tile_fitness(), TILE_W, TILE_H, False)

    print("""
Not generated:
  windows/runner/resources/app_icon.ico   needs a real .ico encoder, none on this Mac.
                                          Windows is deferred; this is the recorded gap.""")


if __name__ == "__main__":
    main()
