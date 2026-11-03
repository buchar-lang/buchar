<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: LicenseRef-BUCHAR-marks -->

# bulab logo masters

Hand-made vector artwork. Icons and web images are generated from it by
`src/scripts/windows/graphics/build_icons.ps1`. Do not edit a generated file;
change a master and rebuild. The reader's page is
[`docs/graphics.md`](../../../docs/graphics.md).

## The mark

A bold letter **B** with a test tube inlaid across it - the letterform BUCHAR
carries with a claw hammer and BUCLE with a mallet. bulab is BUCLE's grammar
lab, where a grammar is tried before a language is built on it, so its tool is
the laboratory's. See [`../bucle/readme.md`](../bucle/readme.md).

## The masters

The two variants draw the same mark on a transparent background, each in the
tones its ground needs. The light variant is the one the generator recolours,
so its rule is strict: the tube's outline is part of the letter's shape, in the
letter's ink, because the generator tells letter from tool by luminance. The
dark variant is exported as drawn, so it keeps the outline dark and the glass
white, which is what keeps the tube readable against a white letter.

| File | Colours | Draw it on |
| --- | --- | --- |
| `bulab_logo_black_on_white.svg` | `#000000` letter and outline, `#e6e6e6` halo and glass, `#800000` liquid | a light ground |
| `bulab_logo_white_on_black.svg` | `#ffffff` letter and glass, `#000000` outline, `#e6e6e6` halo, `#800000` liquid | a dark ground |

There is no `bulab_mark_mono.svg`. The BUCHAR and BUCLE folders carry one, but
it drives nothing: the generator reads the two named variants only.

## What is generated from it

`bulab.ico`, which `bulab.exe` and its installer carry;
`graphics/web/favicon_bulab.ico` for the bulab documentation pages; and the
four `graphics/web/bulab_mark_on_{light,dark}_{400,800}.png`. bulab has no
file-type icons and no editor extension: a `.bgsyn` grammar is BUCLE's, and
its extension carries the BUCLE mark.

## The accent

The application treatment - a blue letter and a white tool, recorded in
[`../buchar/readme.md`](../buchar/readme.md) - keeps the liquid's maroon. At
16 px it is the one feature that tells `bulab.exe` from `bucle.exe`, which
share the letter and differ otherwise only by a tool a few pixels wide.

| Role | Hex | Used for |
| --- | --- | --- |
| Brand blue | `#007fff` | the letter and the tube's outline in application icons |
| Maroon | `#800000` | the liquid, in every artefact |

## Usage rules

- **Use the variant that matches the ground**, and on any surface whose colour
  you do not control, use a generated artefact from `graphics/web/`.
- **No bulab wordmark exists.** If one is drawn it belongs in web headers only.
- **Clear space** around the mark is at least 8% of its height.
- The liquid is not recoloured: maroon is the mark's own, not a tile colour.
