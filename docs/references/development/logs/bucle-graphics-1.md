<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/GRAPHICS-1 - brand artefacts, the icon pipeline, and VS Code packaging

**Commit:** `c5fe7880` (2026-09-17)

The repository had no brand artwork, no `.vsix` build path, and no packaged
editor extension icon. It now has one generator that turns two hand-drawn SVG
marks into every icon and web image, and two scripts that package and install
the VS Code extensions.

**The marks.** BUCHAR and BUCLE are one system: a bold letter **B** with a tool
inlaid - a claw hammer for the language, a mallet for the chassis. Each ships as
two three-colour SVGs, black on light and white on dark, transparent background,
identical geometry.

**A supplied variant is not an icon.** Measured on white, mid-grey and
`#202020`, each variant works only on the ground it was drawn for: the dark
variant on white reads at 48 px as a lone hammer with no B at all. A `.ico`
cannot follow the Windows theme, so the generator repaints the mark into two
treatments whose difference is a rule a user can read - **a bare mark is a
program** (blue letter, white tool), **a coloured tile is a file** (white
letter, ink tool, ink keyline). Giving both the tile would have made
`buchar.exe` and a `.bu` file the same icon.

**The file family.** `.bu` blue with no badge, `.buex` violet with the `@`
sigil, `.bud` amber with three stacked bars; the badge is drawn only at 24 px
and above, where it can be read, and tile colour carries identity below that. A
constant *blue* frame was tried as the unifying element and rejected: on the
blue `.bu` tile it is invisible.

**Flat vector removed machinery.** An earlier rendered-artwork iteration needed
a colour-master/silhouette split and a per-mark densest-region crop, because
detail dissolved below 48 px. Vector art has no such floor, so every size comes
from one drawing and both mechanisms are gone.

**Packaging.** `vsce` runs pinned through `npx`, with
`--no-rewrite-relative-links` because BUCHAR operator syntax such as `@d[x](f)`
reads to a Markdown parser as a relative link and otherwise stops the packager.

This phase also wrote two specifications that remain **open** in `docs/todo.md`:
`BUCHAR/INSTALL-1` (the `buchar.exe` install suite, DG-INSTALL-1-A resolved to
`buchar.exe` alone, B..J open) and `DOCS/UPDATE-22` (the BUCHAR user
documentation, four gates open).

**Files changed**

- `src/scripts/windows/graphics/build_icons.ps1`/`.py` (new)
- `src/scripts/windows/editors/vscode/build_vsix.ps1`, `install_to_vsc.ps1`
  (new; the latter replaces the two deleted `install_to_vsc.bat` files)
- `graphics/logos/{buchar,bucle}/readme.md` (new, beside the maintainer's SVG
  masters)
- `editors/vscode/{buchar-language-bu,bucle-grammar-bgsyn}/extension/`:
  `icon.png` added, `package.json` declares it
- `docs/graphics.md`, `docs/editors/vscode.md` (new), `docs/readme.md`,
  `docs/visions.md`, `docs/todo.md`,
  `docs/references/phases/buchar-install-1.md`, `docs-update-22.md` (new)

**Generated files regenerated**

- `graphics/icons/` (10 files) and `graphics/web/` (12 files) from the SVG
  masters; both `.vsix` packages in the ignored `out/vsix/`.
  
