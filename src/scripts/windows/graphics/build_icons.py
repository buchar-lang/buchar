# =============================================
# File: src\scripts\windows\graphics\build_icons.py
# =============================================
# This file is part of the Buchar and Bucle Project.
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# BUCLE infrastructure
#
# Build every derived graphical artefact from the SVG masters in graphics/logos/.
# Driven by build_icons.ps1; the reader's page is docs/graphics.md.
#
# THREE MARKS, ONE SYSTEM. Each mark is a bold letter B with a tool inlaid:
# BUCHAR carries a claw hammer, BUCLE a mallet, bulab - BUCLE's grammar lab - a
# test tube. Each ships as two SVGs - black + light grey for a light ground,
# white + dark grey for a dark one - with a transparent background and
# identical geometry. bulab's tube also holds a maroon liquid, the one colour
# any master carries; see recolour() for what the treatment does with it.
#
# EVERYTHING IS VECTOR, SO NOTHING IS CROPPED. The previous marks were rendered
# images that dissolved below 48 px, which forced a colour-master/silhouette
# split and a hunt for each mark's densest region. Flat vector art has no such
# floor: the B survives 16 px intact, so every size comes from the same drawing
# and the whole crop mechanism is gone.
#
# A SUPPLIED VARIANT IS NOT AN ICON. Measured on white, mid-grey and #202020:
# the light variant is excellent on white and disappears on dark, and the dark
# variant does the reverse - at 48 px it reads as a lone hammer with no B at all.
# A .ico cannot follow the Windows theme, so an icon needs a treatment that holds
# on any ground. Two are used here, and the difference between them is a rule a
# user can read:
#
#   an application is a bare mark   - blue B, white tool, transparent
#   a document is a coloured tile   - white B, ink tool, ink keyline, badge
#
# Giving both the tile would make buchar.exe and a .bu file the same icon.
#
# THE FILE ICONS ARE BUCHAR'S THREE KINDS. A user must tell them apart in a
# listing at 16 px, where a badge is six pixels and a wordmark is nothing:
#
#   .bu    source                    blue     no badge; this is the primary kind
#   .buex  saved symbolic expression violet   @, the language's own sigil
#   .bud   byte-exact binary data    amber    three stacked bars
#
# Tile colour carries identity, the mark carries family membership, and the
# badge - drawn only at 24 px and above - names the kind.

import argparse
import os
import subprocess
import sys

from PIL import Image, ImageChops, ImageDraw

# --- palette ----------------------------------------------------------------
BLUE = (0, 127, 255)
VIOLET = (150, 96, 230)
GOLD = (240, 160, 40)
INK = (24, 27, 34)
PAPER = (255, 255, 255)

ICO_SIZES = (256, 128, 64, 48, 32, 24, 16)
RENDER_PX = 1024           # masters are rasterised once at this size
BADGE_AT_OR_ABOVE = 24
SIGIL_SS = 16              # supersample factor for the drawn `@` (see sigil_layer)

MARKS = {
    "buchar": {"dir": "buchar",
               "light": "buchar_logo_black_on_white.svg",
               "dark": "buchar_logo_white_on_black.svg",
               "ico": "buchar.ico"},
    "bucle": {"dir": "bucle",
              "light": "bucle_logo_black_on_white.svg",
              "dark": "bucle_logo_white_on_black.svg",
              "ico": "bucle.ico"},
    # The accent is the master's own liquid colour, kept in the program
    # treatment: at 16 px it is the only feature that tells bulab from bucle.
    "bulab": {"dir": "bulab",
              "light": "bulab_logo_black_on_white.svg",
              "dark": "bulab_logo_white_on_black.svg",
              "ico": "bulab.ico",
              "accent": (128, 0, 0)},
}

# The marks with a VS Code extension of their own. bulab has none: a .bgsyn
# grammar is BUCLE's, and its extension carries the BUCLE mark.
EXTENSION_MARKS = ("buchar", "bucle")

# Favicon file -> mark. Each rendered documentation set takes its product's.
FAVICONS = (("favicon.ico", "buchar"),
            ("favicon_bulab.ico", "bulab"))

FILE_KINDS = (("bu", BLUE, None),
              ("buex", VIOLET, "sigil"),
              ("bud", GOLD, "bars"))


def render_svg(inkscape, svg, out_png, px):
    """Rasterise one SVG at an exact pixel size, transparent background."""
    subprocess.run(
        [inkscape, "--export-type=png", f"--export-filename={out_png}",
         f"--export-width={px}", f"--export-height={px}",
         "--export-background-opacity=0", svg],
        check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return Image.open(out_png).convert("RGBA")


def trim(im):
    box = im.getchannel("A").getbbox()
    return im.crop(box) if box else im


def square(im, pad_frac=0.08):
    """Centre on a square canvas with clear space, so no size crops the art."""
    im = trim(im)
    side = int(max(im.size) * (1 + 2 * pad_frac))
    out = Image.new("RGBA", (side, side), (0, 0, 0, 0))
    out.paste(im, ((side - im.width) // 2, (side - im.height) // 2), im)
    return out


def recolour(src, letter, tool, accent=None):
    """Repaint the two tones of the light master.

    The light variant is black (the B) plus light grey (the tool), so luminance
    separates them: dark pixels are the letter, light pixels the tool. Alpha is
    preserved, which keeps every antialiased edge intact.

    A mark with an `accent` keeps it. Luminance alone would file bulab's maroon
    liquid with the letter and paint it blue, so a pixel is drawn back towards
    the accent in proportion to its chroma - max minus min channel - measured
    against the accent's own. The two greys have none, so the rule touches only
    the accent and the antialiased edges it shares with them, and a mark
    without an accent never reaches it.

    Called once per mark per palette and reused for every size - it walks a
    million pixels, and repeating that for each of seven frames costs minutes
    for a result identical to one resize of the same image.
    """
    src = src.convert("RGBA")
    alpha = src.getchannel("A")
    # Luminance of the colour channels decides which of the two inks a pixel is.
    luma = src.convert("L")
    letter_mask = luma.point(lambda v: 255 if v < 128 else 0)

    out = Image.new("RGBA", src.size, tool + (255,))
    out.paste(Image.new("RGBA", src.size, letter + (255,)), (0, 0), letter_mask)
    if accent is not None:
        r, g, b, _ = src.split()
        chroma = ImageChops.subtract(ImageChops.lighter(ImageChops.lighter(r, g), b),
                                     ImageChops.darker(ImageChops.darker(r, g), b))
        full = max(accent) - min(accent)
        weight = chroma.point(lambda v: min(255, round(v * 255 / full)))
        out = Image.composite(Image.new("RGBA", src.size, accent + (255,)), out, weight)
    out.putalpha(alpha)
    return out


def sigil_layer(bs):
    """The `@` badge as an RGBA layer, drawn rather than set in a font.

    It was previously rasterised from C:/Windows/Fonts/arialbd.ttf. That made
    it the one artefact in this pipeline a rebuild could not reproduce - the
    path need not exist on the machine running the script - and it put a glyph
    this project does not ship and may not redistribute into a committed file.

    IT IS DRAWN, NOT TRACED. The geometry below is the letterform's own
    anatomy, described in fractions of the badge side: a ring left open on the
    right flank, the bowl of an `a` inside it with its counter punched out, and
    the straight stem on the bowl's right that ends in a foot. Copying a font's
    outlines would have reintroduced, as coordinates, exactly the provenance
    question the change exists to remove.

    IT IS SUPERSAMPLED, BECAUSE ImageDraw DOES NOT ANTIALIAS. The font path did
    - FreeType antialiases - so drawing the same shape with `arc` and `line` at
    the final size produced a visibly ragged mark where the old one was smooth.
    The whole sigil is therefore drawn into an 8-bit coverage mask at SIGIL_SS
    times the badge side and area-averaged down: every output pixel is the mean
    of SIGIL_SS^2 samples, which is the antialiasing the glyph renderer was
    doing. `Image.BOX` is the right filter here rather than LANCZOS, whose
    overshoot puts a halo around a hard white-on-dark edge.

    The mask also buys the counter. Punching a hole with `fill=0` after the
    bowl is drawn lets the bowl carry the weight the letterform gives it, which
    a stroked ellipse alone cannot do.
    """
    n = int(bs * SIGIL_SS)
    mask = Image.new("L", (n, n), 0)
    d = ImageDraw.Draw(mask)
    u = float(n)                       # one badge side, in mask units
    c = n / 2.0

    def stroke_ring(cx, cy, r, w, start=None, end=None):
        # Pillow strokes inward from the bounding box, so a centre-line radius
        # r is a box of r + w/2. Angles run clockwise from 3 o'clock.
        h = w / 2.0
        box = [cx - r - h, cy - r - h, cx + r + h, cy + r + h]
        if start is None:
            d.ellipse(box, outline=255, width=max(1, round(w)))
        else:
            d.arc(box, start=start, end=end, fill=255, width=max(1, round(w)))

    # The ring. Drawn from 32 degrees the long way round, so the opening
    # straddles 3 o'clock, which is where the letterform's single stroke ends.
    stroke_ring(c, c, 0.355 * u, 0.070 * u, 32, 312)

    # The bowl, set slightly left of centre as the letterform sets it.
    bowl_x = c - 0.035 * u
    stroke_ring(bowl_x, c, 0.135 * u, 0.085 * u)

    # The stem: a straight bar down the bowl's right side, ending in a foot
    # that turns towards the opening without reaching it.
    stem_x = c + 0.165 * u
    d.line([(stem_x, c - 0.170 * u), (stem_x, c + 0.135 * u),
            (c + 0.240 * u, c + 0.175 * u)],
           fill=255, width=max(1, round(0.078 * u)), joint="curve")

    # The counter, punched out last so the bowl reads as a bowl.
    cr = 0.085 * u
    d.ellipse([bowl_x - cr, c - cr, bowl_x + cr, c + cr], fill=0)

    layer = Image.new("RGBA", (bs, bs), PAPER + (0,))
    layer.putalpha(mask.resize((bs, bs), Image.BOX))
    return layer


def draw_badge(icon, size, kind):
    """The kind marker. Suppressed below 24 px, where it would be mush."""
    if kind is None or size < BADGE_AT_OR_ABOVE:
        return
    d = ImageDraw.Draw(icon)
    bs = max(7, int(size * 0.44))
    x0, y0 = size - bs, size - bs
    d.rounded_rectangle([x0, y0, size - 1, size - 1],
                        radius=max(1, bs // 4), fill=INK + (255,))
    if kind == "sigil":
        icon.alpha_composite(sigil_layer(bs), (x0, y0))
    else:
        for i in range(3):
            y = y0 + bs * (0.27 + 0.21 * i)
            d.line([x0 + bs * 0.24, y, size - 1 - bs * 0.24, y],
                   fill=PAPER + (255,), width=max(1, bs // 9))


def app_icon(app_art, size):
    """An application icon: the bare mark, already recoloured, at one size."""
    return app_art.resize((size, size), Image.LANCZOS)


def file_icon(doc_art, colour, kind, size):
    """A document icon: coloured tile, white letter, ink tool, ink keyline."""
    icon = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    d = ImageDraw.Draw(icon)
    d.rounded_rectangle([0, 0, size - 1, size - 1],
                        radius=max(2, int(size * 0.20)),
                        fill=colour + (255,), outline=INK + (255,),
                        width=max(1, int(size * 0.055)))
    inner = int(size * 0.74)
    icon.alpha_composite(doc_art.resize((inner, inner), Image.LANCZOS),
                         ((size - inner) // 2,) * 2)
    draw_badge(icon, size, kind)
    return icon


def save_ico(frames, path):
    order = sorted(frames, reverse=True)
    frames[order[0]].save(path, format="ICO", sizes=[(s, s) for s in order],
                          append_images=[frames[s] for s in order[1:]])


def main():
    ap = argparse.ArgumentParser(description="Build BUCHAR, BUCLE and bulab icons and web artefacts.")
    ap.add_argument("--repo-root", required=True)
    ap.add_argument("--inkscape", required=True)
    ap.add_argument("--work", required=True, help="scratch directory for renders")
    args = ap.parse_args()

    root = args.repo_root
    logos = os.path.join(root, "graphics", "logos")
    icons = os.path.join(root, "graphics", "icons")
    web = os.path.join(root, "graphics", "web")
    for d in (icons, web, args.work):
        os.makedirs(d, exist_ok=True)

    written = []
    hi = {}
    app_art = {}

    for name, spec in MARKS.items():
        d = os.path.join(logos, spec["dir"])
        for variant in ("light", "dark"):
            svg = os.path.join(d, spec[variant])
            if not os.path.exists(svg):
                sys.exit(f"missing master: {svg}")
            png = os.path.join(args.work, f"{name}_{variant}_{RENDER_PX}.png")
            hi[(name, variant)] = square(render_svg(args.inkscape, svg, png, RENDER_PX))

        # --- the application icon -------------------------------------------
        app_art[name] = recolour(hi[(name, "light")], BLUE, PAPER, spec.get("accent"))
        frames = {s: app_icon(app_art[name], s) for s in ICO_SIZES}
        path = os.path.join(icons, spec["ico"])
        save_ico(frames, path)
        written.append(path)
        png = os.path.join(icons, f"{name}_256.png")
        frames[256].save(png)
        written.append(png)

    # --- the three BUCHAR file-type icons -----------------------------------
    doc_art = recolour(hi[("buchar", "light")], PAPER, INK)
    for kind_name, colour, badge in FILE_KINDS:
        frames = {s: file_icon(doc_art, colour, badge, s) for s in ICO_SIZES}
        path = os.path.join(icons, f"buchar_{kind_name}.ico")
        save_ico(frames, path)
        written.append(path)
        png = os.path.join(icons, f"buchar_{kind_name}_256.png")
        frames[256].save(png)
        written.append(png)

    # --- editor and web artefacts -------------------------------------------
    # Extension icons and favicon use the application treatment, because they
    # land on surfaces whose colour this repository does not control.
    for name in EXTENSION_MARKS:
        p = os.path.join(web, f"extension_icon_{name}_128.png")
        app_icon(app_art[name], 128).save(p)
        written.append(p)

    for file_name, name in FAVICONS:
        fav = os.path.join(web, file_name)
        save_ico({s: app_icon(app_art[name], s) for s in (48, 32, 16)}, fav)
        written.append(fav)

    # The supplied variants, exported as PNG for documentation and the web. Each
    # is correct on the ground it was drawn for, and the file name says which.
    for name in MARKS:
        for variant, suffix in (("light", "on_light"), ("dark", "on_dark")):
            for width in (400, 800):
                p = os.path.join(web, f"{name}_mark_{suffix}_{width}.png")
                hi[(name, variant)].resize((width, width), Image.LANCZOS).save(p, optimize=True)
                written.append(p)

    # Social card: the dark variant on ink, the ground it was drawn for.
    card = Image.new("RGBA", (1280, 640), INK + (255,))
    art = hi[("buchar", "dark")].copy()
    art.thumbnail((460, 460), Image.LANCZOS)
    card.alpha_composite(art, ((1280 - art.width) // 2, (640 - art.height) // 2))
    social = os.path.join(web, "social_card_1280x640.png")
    card.convert("RGB").save(social)
    written.append(social)

    print("Wrote:")
    for p in written:
        print(f"  {os.path.relpath(p, root)}  ({os.path.getsize(p)} bytes)")


if __name__ == "__main__":
    main()
