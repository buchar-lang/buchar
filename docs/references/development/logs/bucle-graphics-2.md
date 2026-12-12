<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/GRAPHICS-2 - regenerate the BUCLE artefacts from the revised mark

**Commit:** `c440354b` (2026-09-19)

The maintainer redrew the three BUCLE SVG masters. This phase ran the
`BUCLE/GRAPHICS-1` pipeline over them and re-recorded the six derived BUCLE
artefacts. No generator, script, or rule changed; the drawing did.

**The pipeline is all-or-nothing, so the other mark was protected by hand.**
`build_icons.ps1` takes no per-mark switch: one run rebuilds both marks and
writes all ten `graphics/icons/` and all twelve `graphics/web/` files. The
BUCHAR outputs were copied aside before the run and compared after it, because
restoring one with Git is the maintainer's operation, not an agent's.

**Everything BUCHAR reproduced byte-identically except the two artefacts that
rasterise a font.** `buchar_buex.ico` and `buchar_buex_256.png` came back two
and five bytes smaller: `draw_badge` draws the `.buex` `@` sigil through
`C:/Windows/Fonts/arialbd.ttf`, and that is the only path in the generator that
depends on a host font. The difference is renderer drift, not artwork, so both
files were restored from the pre-run copies rather than left dirty in a BUCLE
change. That the other twenty artefacts matched to the byte is the useful
result: the pipeline is reproducible on Inkscape 1.4.3 with Pillow 11.2.1, and
its one font dependency is now named.

**The revision was checked against the one assumption the generator makes.**
`recolour` separates the letter from the tool by luminance - dark pixels are the
letter, light pixels the tool - so a master whose fills moved would invert the
application treatment silently, with no error anywhere. The revised pair still
carries `#000000` + `#e6e6e6` on light and `#ffffff` + `#1a1a1a` on dark, so the
split holds and the blue-B/white-mallet treatment came out correct on every
ground.

**Small-size legibility is unchanged in kind and marginally softer in degree.**
The revised mallet handle extends further past the letter's lower-left than it
did. In the bare-mark treatment the handle is white, so on a light ground the
segment outside the B has nothing to sit against: at 16 px on white the mark
reads as a B with a pale smudge at its top-left. The previous drawing had the
same weakness and slightly less of it. This is the documented cost of
`GRAPHICS-1`'s program treatment, not a defect introduced here, and it does not
apply on grey or dark.

**Files changed**

- None. This phase authored no source.

**Generated files regenerated**

From `graphics/logos/bucle/bucle_logo_{black_on_white,white_on_black}.svg` via
`powershell -File src/scripts/windows/graphics/build_icons.ps1`:

- `graphics/icons/bucle.ico` (36080 -> 38350 bytes)
- `graphics/icons/bucle_256.png` (17684 -> 19456)
- `graphics/web/bucle_mark_on_light_400.png` (27505 -> 31139)
- `graphics/web/bucle_mark_on_light_800.png` (62481 -> 70260)
- `graphics/web/bucle_mark_on_dark_400.png` (31520 -> 34321)
- `graphics/web/bucle_mark_on_dark_800.png` (72451 -> 78104)
- `graphics/web/extension_icon_bucle_128.png` (8227 -> 8591)
- `out/docs/phase_index.md`

`bucle_mark_mono.svg` was revised with the pair but drives nothing: the
generator reads the light and dark variants only, as `GRAPHICS-1` already
recorded.

**Validated**

- `bucle.ico` carries all seven declared layers: 256/128/64/48/32/24/16.
- Every layer rendered at 16/24/32/48/64/128 px on white, mid-grey and
  `#202020`, beside the previous icon at the same sizes; the program treatment
  holds on all three grounds and the mallet is distinct from 24 px up.
- The two web marks read correctly on the ground each was drawn for, and the
  extension icon carries the program treatment, as `GRAPHICS-1` requires of a
  surface whose colour this repository does not control.
- Working tree contains exactly the three revised masters and the seven
  regenerated artefacts; every other tracked file is byte-identical to
  `dfe342f8`.
- `git diff --check` and `python tests/docs/validate_agent_docs.py`.

**Remaining risk**

- `editors/vscode/bucle-grammar-bgsyn/extension/icon.png` still carries the old
  mark. It is a hand copy of `graphics/web/extension_icon_bucle_128.png` that
  the generator never writes, although `docs/editors/vscode.md` says the
  extension icon "is produced by" `build_icons.ps1`. Refreshing it also means
  re-packaging the `.vsix`, so it was left for the maintainer to schedule.
- `docs/graphics.md` and both logo `readme.md` files describe the mark as a
  bold **B** with a mallet inlaid, which the revision keeps true; no prose was
  re-checked beyond that claim.
- The two marks still share one letterform and differ only by tool at 16 px,
  the risk `GRAPHICS-1` recorded. The revision narrows the mallet, so that
  margin is now slightly thinner than measured then.
