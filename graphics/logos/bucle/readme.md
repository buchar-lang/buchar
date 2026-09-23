<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: LicenseRef-BUCHAR-marks -->

# BUCLE logo masters

Hand-made vector artwork. Icons and web images are generated from it by
`src/scripts/windows/graphics/build_icons.ps1`. Do not edit a generated file;
change a master and rebuild. The reader's page is
[`docs/graphics.md`](../../../docs/graphics.md).

## The mark

A bold letter **B** with a mallet inlaid across it - the same letterform
BUCHAR carries with a claw hammer. The letter is the family, the tool is the
member: BUCHAR is the language a user writes, BUCLE the chassis it is built on.
See [`../buchar/readme.md`](../buchar/readme.md).

## The masters

Each variant is three colours - two inks and a transparent background - with
identical geometry, so they differ only in what they are drawn to sit on.

| File | Colours | Draw it on |
| --- | --- | --- |
| `bucle_logo_black_on_white.svg` | `#000000` letter, `#e6e6e6` tool | a light ground |
| `bucle_logo_white_on_black.svg` | `#ffffff` letter, `#1a1a1a` tool | a dark ground |
| `bucle_mark_mono.svg` | identical to the light variant | - |

`bucle_mark_mono.svg` is a byte-identical copy of the light variant apart from
Inkscape's internal document name. The generator reads the two named variants.

## What is generated from it

`bucle.ico` for the infrastructure tooling, and
`graphics/web/extension_icon_bucle_128.png`, which is the icon for the
`bucle-grammar-bgsyn` VS Code extension - the `.bgsyn` grammar files a language
author edits. BUCLE has no file-type icons of its own: the three BUCHAR kinds
(`.bu`, `.buex`, `.bud`) belong to the language, not to the chassis.

Why the generator repaints the mark rather than using a variant as shipped, and
what the blue letter and the coloured tile each mean, is recorded once in
[`../buchar/readme.md`](../buchar/readme.md) and in
[`docs/graphics.md`](../../../docs/graphics.md).

## Usage rules

- **Use the variant that matches the ground**, and on any surface whose colour
  you do not control, use a generated artefact from `graphics/web/`.
- **No BUCLE wordmark exists.** If one is drawn it belongs in web headers only.
- **Clear space** around the mark is at least 8% of its height.
