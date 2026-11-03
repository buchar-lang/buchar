<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Logos, icons, and web artefacts

The artwork lives in `graphics/`. A few SVGs are drawn by hand; everything else
is generated from them by one script.

There are three marks, and they are one system: a bold letter **B** with a
tool inlaid. **BUCHAR** carries a claw hammer - the language a user writes.
**BUCLE** carries a mallet - the chassis languages are built on. **bglab**,
BUCLE's grammar lab, carries a test tube. The letter is the family; the tool is
the member.

| Path | Kind |
| --- | --- |
| `graphics/logos/buchar/` | BUCHAR masters, hand-made - see its [`readme.md`](../graphics/logos/buchar/readme.md) |
| `graphics/logos/bucle/` | BUCLE masters, hand-made - see its [`readme.md`](../graphics/logos/bucle/readme.md) |
| `graphics/logos/bglab/` | bglab masters, hand-made - see its [`readme.md`](../graphics/logos/bglab/readme.md) |
| `graphics/icons/` | generated `.ico` files for the three applications and the three BUCHAR file types |
| `graphics/web/` | generated favicons, extension icons, mark PNGs, social card |

## Prerequisites

**Pillow, at its pinned version**, which does the image work. It lives in a
virtual environment under `out/`, like the documentation renderer's, so nothing
is installed into the machine's Python and the environment is removed by
deleting a directory:

```powershell
python -m venv out\venv-graphics
out\venv-graphics\Scripts\python.exe -m pip install -r src/scripts/windows/graphics/requirements-graphics.txt
```

The script runs `out\venv-graphics\Scripts\python.exe`, or the interpreter
`-Python <path>` names, and refuses one whose Pillow is not the version
`requirements-graphics.txt` pins. The pin is what keeps a rebuild from changing
committed files: two Pillow releases draw the same pixels and still encode a
PNG differently.

**Inkscape**, which rasterises the vector masters. Install it from
[inkscape.org](https://inkscape.org); the script finds it on `PATH` or in
`%ProgramFiles%\Inkscape\bin\inkscape.exe`, and takes `-Inkscape <path>`
otherwise.

Neither is needed for an ordinary compiler build. They are needed only to
regenerate artwork, which is why the generated files are committed.

Nothing else on the host is read. Every stroke, the `@` badge included, is
drawn from the masters and the script's own geometry, so a rebuild on the same
Inkscape and Pillow reproduces the committed bytes. The committed set was
written by Pillow 13.0.0 and Inkscape 1.4.4.

## Building

```powershell
powershell -File src/scripts/windows/graphics/build_icons.ps1
```

It writes:

```text
graphics/icons/buchar.ico          the BUCHAR compiler
graphics/icons/bucle.ico           the BUCLE tooling
graphics/icons/bglab.ico           the bglab grammar lab
graphics/icons/buchar_bu.ico       .bu    source
graphics/icons/buchar_buex.ico     .buex  saved symbolic expression
graphics/icons/buchar_bud.ico      .bud   byte-exact binary data
graphics/web/extension_icon_{buchar,bucle}_128.png,
graphics/web/favicon.ico, favicon_bglab.ico,
graphics/web/{buchar,bucle,bglab}_mark_on_{light,dark}_{400,800}.png,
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

One colour survives the repaint. bglab's tube holds a maroon `#800000` liquid,
and the generator keeps it in the program treatment: a pixel is drawn back
towards a mark's declared accent in proportion to its chroma, which the greys
of every master lack. At 16 px the liquid is the only feature that tells
`bglab.exe` from `bucle.exe`. BUCHAR and BUCLE declare no accent, so the rule
never touches them.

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

Two integrations consume these files (`BUCHAR/INSTALL-7`):

1. **The executable icons.** Each program has its own resource script,
   compiled into a second resource object beside the shared UTF-8 manifest:
   `src/platform/windows/bucle.rc` for `bucle.exe`,
   `src/platform/windows/bglab.rc` for `bglab.exe`, and
   `languages/buchar/tools/buchar/buchar.rc` for `buchar.exe`. A cut CLI
   receives `languages/<L>/tools/<L>/<L>.rc` when its language provides one.
   The scripts name the `.ico` files bare and find them in `graphics/icons/`.
   `buchar.exe` carries all four BUCHAR icons:

   | Resource ID | Icon | Used for |
   | --- | --- | --- |
   | 1 | `buchar.ico` | the program itself - Explorer shows the lowest ID |
   | 2 | `buchar_bu.ico` | `.bu` |
   | 3 | `buchar_buex.ico` | `.buex` |
   | 4 | `buchar_bud.ico` | `.bud` |

2. **The file types.** The installer's default-on *File types* task registers
   `BUCHAR.Source`, `BUCHAR.Expression` and `BUCHAR.Data` under
   `HKCU\Software\Classes`, each with a type name and a `DefaultIcon` of
   `"<install dir>\buchar.exe",-<ID>`. A negative index selects by resource ID,
   so the table above is a contract with `buchar_setup.iss`. An extension is
   claimed only when no other program on the account already owns it, and no
   type has an open verb: the user chooses what opens a BUCHAR file.

Changing an icon is therefore: change the master, run the script, rebuild.
Adding a file type adds a resource ID here and three `[Registry]` lines there.
