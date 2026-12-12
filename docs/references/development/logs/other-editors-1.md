<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/EDITORS-1 - design open-source BUCHAR syntax-highlighting support

**Commit:** `831b8c13` (2026-09-17)

This research-and-design phase mapped the existing BUCHAR VS Code extension
onto the extension systems of open-source editors and produced an
editor-by-editor implementation plan. It deliberately implemented no package or
plugin. The canonical BUCHAR grammar remains the language authority; the VS
Code TextMate grammar is the proposed behavioural reference for lexical token
classes rather than a second language specification.

**Feasibility result.** VSCodium can consume the existing VSIX. Pulsar can
reuse the TextMate JSON with native package metadata. Notepad++ can provide a
useful, intentionally reduced-fidelity UDL. One KSyntaxHighlighting XML source
can serve Kate and Qt Creator, provided both consumers are validated
independently. One Vim runtime package can serve Vim and Neovim, again with
independent validation. GNU Emacs needs a conventional major mode using Font
Lock, a syntax table, file detection and indentation rules. Lite XL, micro,
nano and Geany are later breadth candidates rather than members of the first
implementation set.

**The staged design.** Eight future stages are ordered by editor: VSCodium,
Pulsar, Notepad++, Kate, Qt Creator, Vim, Neovim and GNU Emacs. Every stage uses
the same five steps: validate and prepare the target; implement its sources;
write a compilation or packaging script when its native format needs one;
compile or build the package or plugin when needed; and write installation,
removal, capability, limitation and validation documentation. Shared consumers
still receive separate stages so compatibility is proved at each editor rather
than inferred from a common file format.

**The shared acceptance design.** A future implementation starts by building a
compact valid `.bu`/`.buex` fixture corpus covering comments, strings, numbers,
declarations, modules, types, constants, builtins, member access, operators,
`expr`/`derive`, symbolic listings and generic `@name` operators. Reduced-token
formats may merge related classes but may not colour strings or comments as
code, omit accepted operators, or advertise syntax the compiler grammar does
not accept.

**Authority options.** The research compared hand-authored adapters checked by
shared fixtures, a new editor-neutral generated inventory, and Tree-sitter as a
new parser authority. It recommends hand-authored adapters with shared fixtures
for the first implementation: five native formats are too few to justify a new
generator, while Tree-sitter would not remove the Notepad++, KSyntax, Vim or
Emacs adapters. This is a recommendation, not implementation approval; a future
implementation phase owns the architectural decision before creating several
inventories or generator infrastructure.

**Boundaries.** Tree-sitter and therefore first-class Zed and Helix support are
a separate prospective phase. LSP, semantic tokens, formatting, compiler
diagnostics inside editors, editor-core changes, Lexilla work, and external
registry publication were excluded. Package-local build, assembly, install and
verification scripts remain appropriate for future editor stages.

**Files changed**

- `docs/done.md`: this durable research and design record.

The temporary `docs/references/phases/other-editors-1.md` specification was
retired after its findings and staged design were consolidated here;
`docs/todo.md` has no remaining entry for the closed phase.

**Generated files regenerated**

- `docs/references/development/phase_index.md`.

**Validated**

- Every `.ico` carries 256/128/64/48/32/24/16; both application icons legible
  at 16-48 px on white, mid-grey and dark; file icons correct with badges.
- Both `.vsix` archives contain `extension/icon.png`, declare it in the
  packaged `package.json`, and carry the Marketplace icon asset.
- Inspected the existing BUCHAR TextMate grammar, language configuration,
  snippets, packaging metadata, and the repository's Notepad++ BGSYN UDL.
- Compared the official extension/highlighting mechanisms documented for
  VSCodium, Pulsar, Notepad++, Kate, Qt Creator, Vim, Neovim, GNU Emacs, Lite
  XL, micro, nano, Geany, Zed and Helix.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`.

**Remaining risk**

- The two marks share one letterform, so at 16 px they differ only by tool -
  about 24% of pixels. Distinct from 24 px up.
- No wordmark artwork exists for either mark.
- The icons are wired to nothing: the executable resource and the
  `.bu`/`.buex`/`.bud` associations belong to `BUCHAR/INSTALL-1`.
- `*_mark_mono.svg` in both logo folders are unused duplicates of the light
  variants.
- No editor package was implemented, built, installed or visually validated;
  those are explicitly future implementation work.
- Exact editor-version baselines, regex-engine differences, package layouts
  and reduced-fidelity mappings remain to be proved in the relevant stage.
- The recommended hand-authored authority model has not received implementation
  approval; a future phase must resolve it before editing several adapters.
