<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: LicenseRef-BUCHAR-marks -->

# BUCHAR logo masters

Hand-made vector artwork. Icons and web images are generated from it by
`src/scripts/windows/graphics/build_icons.ps1`. Do not edit a generated file;
change a master and rebuild. The reader's page is
[`docs/graphics.md`](../../../docs/graphics.md).

## The mark

A bold letter **B** with a claw hammer inlaid across it. BUCLE carries the same
letterform with a mallet, so the two marks are one system: the letter is the
family, the tool is the member. See [`../bucle/readme.md`](../bucle/readme.md).

## The masters

Each variant is three colours - two inks and a transparent background - with
identical geometry, so they differ only in what they are drawn to sit on.

| File | Colours | Draw it on |
| --- | --- | --- |
| `buchar_logo_black_on_white.svg` | `#000000` letter, `#e6e6e6` tool | a light ground |
| `buchar_logo_white_on_black.svg` | `#ffffff` letter, `#1a1a1a` tool | a dark ground |
| `buchar_mark_mono.svg` | identical to the light variant | - |

`buchar_mark_mono.svg` is a byte-identical copy of the light variant apart from
Inkscape's internal document name. The generator reads the two named variants.

## Why the generator recolours instead of using a variant directly

Measured on white, mid-grey and `#202020`: the light variant is excellent on
white and vanishes on dark, and the dark variant does the reverse - at 48 px it
reads as a lone hammer with no B at all. That is correct behaviour for a
two-tone mark and useless for an icon, because a `.ico` cannot follow the
Windows theme. So the generator repaints the mark for surfaces it does not
control:

- **an application** is the bare mark, blue letter and white tool;
- **a document** is a coloured tile with a white letter, an ink tool and an ink
  keyline.

The two treatments also carry a rule a user can read: a bare mark is a program,
a tile is a file.

## Palette

| Role | Hex | Used for |
| --- | --- | --- |
| Brand blue | `#007fff` | the letter in application icons, the `.bu` tile |
| Violet | `#9660e6` | the `.buex` tile |
| Amber | `#f0a028` | the `.bud` tile |
| Ink | `#181b22` | keylines, badges, the tool inside a tile |

## Usage rules

- **Use the variant that matches the ground.** On anything whose colour you do
  not control, use a generated artefact from `graphics/web/` instead.
- **No wordmark exists.** There is no BUCHAR lettering artwork beyond the mark's
  own B; if one is drawn, it belongs in web headers, never in an icon.
- **Clear space** around the mark is at least 8% of its height. The generator
  adds it; keep it when placing a mark by hand.
- The mark is not recoloured outside the palette above, and not placed on a busy
  background.
