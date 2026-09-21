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
# TWO MARKS, ONE SYSTEM. Both marks are a bold letter B with a tool inlaid:
# BUCHAR carries a claw hammer, BUCLE a mallet. Each ships as two three-colour
# SVGs - black + light grey for a light ground, white + dark grey for a dark one -
# with a transparent background and identical geometry.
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

from PIL import Image, ImageDraw, ImageFont

# --- palette ----------------------------------------------------------------
BLUE = (0, 127, 255)
VIOLET = (150, 96, 230)
GOLD = (240, 160, 40)
INK = (24, 27, 34)
PAPER = (255, 255, 255)

ICO_SIZES = (256, 128, 64, 48, 32, 24, 16)
RENDER_PX = 1024           # masters are rasterised once at this size
BADGE_AT_OR_ABOVE = 24

MARKS = {
    "buchar": {"dir": "buchar",
               "light": "buchar_logo_black_on_white.svg",
               "dark": "buchar_logo_white_on_black.svg",
               "ico": "buchar.ico"},
    "bucle": {"dir": "bucle",
              "light": "bucle_logo_black_on_white.svg",
              "dark": "bucle_logo_white_on_black.svg",
              "ico": "bucle.ico"},
}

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


def recolour(src, letter, tool):
    """Repaint the two tones of the light master.

    The light variant is black (the B) plus light grey (the tool), so luminance
    separates them: dark pixels are the letter, light pixels the tool. Alpha is
    preserved, which keeps every antialiased edge intact.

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
    out.putalpha(alpha)
    return out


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
        try:
            font = ImageFont.truetype("C:/Windows/Fonts/arialbd.ttf",
                                      max(6, int(bs * 0.8)))
            d.text((x0 + bs * 0.5, y0 + bs * 0.46), "@", font=font,
                   fill=PAPER + (255,), anchor="mm")
        except OSError:
            d.ellipse([x0 + bs * .28, y0 + bs * .28,
                       size - 1 - bs * .28, size - 1 - bs * .28],
                      outline=PAPER + (255,), width=max(1, bs // 8))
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
    ap = argparse.ArgumentParser(description="Build BUCHAR and BUCLE icons and web artefacts.")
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
        app_art[name] = recolour(hi[(name, "light")], BLUE, PAPER)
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
    for name in MARKS:
        p = os.path.join(web, f"extension_icon_{name}_128.png")
        app_icon(app_art[name], 128).save(p)
        written.append(p)

    fav = os.path.join(web, "favicon.ico")
    save_ico({s: app_icon(app_art["buchar"], s) for s in (48, 32, 16)}, fav)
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
