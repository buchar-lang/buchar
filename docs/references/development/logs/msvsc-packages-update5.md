<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# MSVSC/PACKAGES-UPDATE5 - dotted modules and member-safe BUCHAR highlighting

**Commit:** `5d35b5c8` (2026-09-13)

Updated the BUCHAR VS Code extension from 0.5.0 to 0.6.0. `import` and
`module` declarations now scope the complete dotted module path used by the
structured standard library, including `physics.units.si_units`. Member
recognition now precedes bare keyword and type recognition, so quantity
specifiers such as `.dim`, `.unit`, `.baseunit`, `.basemag`, `.mag[unit]`, and
`.view[unit]` retain property scopes instead of being coloured as reserved
words. The executable sample and a new import snippet demonstrate the current
stdlib layout, and package, README, installer, and VSIX names agree on 0.6.0.

**Files changed**

- Updated the BUCHAR TextMate grammar, snippets, executable example, package
  metadata, README, and installer under `editors/vscode/buchar-language-bu/`.
- Updated work tracking and regenerated the phase index.

**Generated files regenerated**

- Regenerated BUCHAR, PASCALLI, and BUBAS Dev products after rebuilding the
  Stable compiler from submitted sources.
- Packaged the ignored `buchar-language-bu-0.6.0.vsix` artifact: eight files,
  9.25 KB, SHA-256
  `4B3388760FEFC5F07F0376BF6F8A6AAD22189B020364622C8407C42CD7493CC1`.
- Regenerated `docs/references/development/phase_index.md`.

**Validated**

- All four extension JSON files parse. VS Code's bundled TextMate and
  Oniguruma engines passed the existing regression probe plus seven new scope
  assertions covering dotted imports/modules and keyword-shaped members.
- Both permitted LLVM-MinGW Stable and Dev Release builds passed. The first
  module audit correctly exposed that both pre-existing binaries were stale;
  after rebuilding Stable, regenerating all languages, and rebuilding Dev, all
  17 module-path audit lanes passed in hardcoded and dynamic modes.
- The refreshed example compiled, linked, and ran identically with Dev and
  Stable, loading `physics/units/si_units.bu` and its transitive prefix module.
- Focused Dev parity passed for the dotted-stdlib-import and quantity-specifier
  cases: 2 passed, 0 failed.
- VSCE 3.9.2 packaged the extension and the archived manifest reports version
  0.6.0.

**Remaining risk**

- TextMate validation through VS Code's Electron runtime emits its existing
  sandboxed Crashpad access warning; tokenization still succeeds. Two initial
  system-Node attempts also could not load modules from VS Code's ASAR and were
  replaced by the supported Electron-as-Node invocation.
- The first example execution command assumed the harness's `main.exe` name,
  while direct compilation names the executable after `example.bu`; both real
  `example.exe` artifacts subsequently ran successfully.
- The documentation validator remains red on a pre-existing 95-line
  `### BUCHAR language implementation` entry in `docs/todo.md` that has no
  phase-specification link (DT2); this phase did not alter that unrelated entry.
  
