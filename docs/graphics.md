<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Logos, icons, and web artefacts

The artwork lives in `graphics/`. A few SVGs are drawn by hand; everything else
is generated from them by one script.

There are two marks, and they are one system: a bold letter **B** with a tool
inlaid. **BUCHAR** carries a claw hammer - the language a user writes.
**BUCLE** carries a mallet - the chassis languages are built on. The letter is
the family; the tool is the member.

| Path | Kind |
| --- | --- |
| `graphics/logos/buchar/` | BUCHAR masters, hand-made - see its [`readme.md`](../graphics/logos/buchar/readme.md) |
| `graphics/logos/bucle/` | BUCLE masters, hand-made - see its [`readme.md`](../graphics/logos/bucle/readme.md) |
| `graphics/icons/` | generated `.ico` files for the two applications and the three BUCHAR file types |
| `graphics/web/` | generated favicon, extension icons, mark PNGs, social card |

## Prerequisites

**Python with Pillow**, which does the image work:

```powershell
python -m pip install Pillow
```

**Inkscape**, which rasterises the vector masters. Install it from
[inkscape.org](https://inkscape.org); the script finds it on `PATH` or in
`%ProgramFiles%\Inkscape\bin\inkscape.exe`, and takes `-Inkscape <path>`
otherwise.

Neither is needed for an ordinary compiler build. They are needed only to
regenerate artwork, which is why the generated files are committed.

Nothing else on the host is read. Every stroke, the `@` badge included, is
drawn from the masters and the script's own geometry, so a rebuild on the same
Inkscape and Pillow reproduces the committed bytes.

## Building

```powershell
powershell -File src/scripts/windows/graphics/build_icons.ps1
```

It writes:

```text
graphics/icons/buchar.ico          the BUCHAR compiler
graphics/icons/bucle.ico           the BUCLE tooling
graphics/icons/buchar_bu.ico       .bu    source
graphics/icons/buchar_buex.ico     .buex  saved symbolic expression
graphics/icons/buchar_bud.ico      .bud   byte-exact binary data
graphics/web/extension_icon_{buchar,bucle}_128.png, favicon.ico,
graphics/web/{buchar,bucle}_mark_on_{light,dark}_{400,800}.png,
graphics/web/social_card_1280x640.png
```

Change a master, run the script, review the result, commit both.

## Every size comes from the same drawing

The marks are flat vector, so there is no size at which the artwork stops
working: the B survives 16 px intact. Each `.ico` therefore carries the same
drawing at 256, 128, 64, 48, 32, 24 and 16 - no separate small-size artwork, no
cropping, nothing hand-tuned.

## A supplied variant is not an icon

Each master ships in two three-colour variants: black letter with a light-grey
tool for a light ground, white letter with a dark-grey tool for a dark one, both
on a transparent background.

Measured on white, mid-grey and `#202020`, each variant works only on the ground
it was drawn for. The light variant disappears on dark; the dark variant
disappears on white, where at 48 px it reads as a lone hammer with no B at all.
That is correct for a two-tone mark and unusable for an icon, because a `.ico`
cannot follow the Windows theme.

So the generator repaints the mark for surfaces this repository does not
control, in two treatments whose difference is a rule a user can read:

| Artefact | Treatment | Meaning |
| --- | --- | --- |
| application icon, extension icon, favicon | the bare mark: blue letter, white tool | a program |
| file-type icon | a coloured tile: white letter, ink tool, ink keyline | a file |

Giving both the tile would make `buchar.exe` and a `.bu` file the same icon.

## The file-icon family

Three BUCHAR file kinds must be told apart in a directory listing at 16 px,
where a badge is six pixels across and a wordmark is nothing at all.

| Extension | Content | Tile colour | Badge |
| --- | --- | --- | --- |
| `.bu` | source | blue `#007fff` | none - the primary kind |
| `.buex` | saved symbolic expression (`@save`, `@load`, `@snapshot`) | violet `#9660e6` | `@`, the language's own sigil |
| `.bud` | byte-exact binary data (`savebin`, `loadbin`) | amber `#f0a028` | three stacked bars |

The tile colour carries identity, the mark carries family membership, and the
badge names the kind - drawn only at 24 px and above, where it can be read at
all. The constant ink keyline around every tile is the unifying element. A
constant *blue* frame was tried and rejected: on the blue `.bu` tile it is
invisible, so the family mark would vanish on the file kind users meet most.

## Registering the icons in Windows

Two integrations consume these files, and both belong to `BUCHAR/INSTALL-1`
rather than to this page:

1. **The executable icon** - an `ICON` entry in the Windows resource compiled
   into `buchar.exe`, beside the existing UTF-8 manifest resource.
2. **File associations** for `.bu`, `.buex`, and `.bud` - registry entries
   written by the installer, which is also where the decision to claim those
   file types is made.

Until then the icons are artefacts on disk: correct, reviewable, and not yet
wired to anything.
