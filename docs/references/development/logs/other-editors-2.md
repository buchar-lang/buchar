<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/EDITORS-2 - BUCHAR syntax highlighting for open-source editors

**Commit:** `ee09f651` (2026-09-18)

BUCHAR `.bu` and `.buex` files now have native syntax support for VSCodium,
Pulsar, Notepad++, Kate, Qt Creator, Vim, Neovim, and GNU Emacs. The canonical
grammar remains the syntax authority, the existing TextMate grammar remains
the lexical-scope reference, and hand-authored native adapters share two valid
compiler-parsed fixtures plus repository checks.

The pre-implementation eligibility audit found a non-expiring open-source
route for every target: MIT VSCodium and Pulsar, GPL Notepad++, LGPL Kate, the
GPLv3 open-source Qt Creator build, GPL-compatible Vim, Apache-2.0/Vim-licensed
Neovim, and GPL GNU Emacs. Each accepts a local package or syntax definition
without a paid account or marketplace. Qt Creator's portable GPL archive is
the validated route; its commercial edition is outside this phase.

## Files changed

- `editors/buchar/fixtures/` - shared valid runtime and symbolic BUCHAR input.
- `editors/pulsar/language-buchar/` and
  `src/scripts/windows/editors/pulsar/build_package.ps1` - Pulsar metadata,
  licensing, documentation, and assembly around the shared TextMate grammar.
- `editors/notepadpp/buchar-notepadpp-udl.xml` - reduced-fidelity native UDL.
- `editors/ksyntaxhighlighting/buchar.xml` - one schema-valid definition owned
  by Kate and consumed unchanged by Qt Creator.
- `editors/vim/buchar/` - shared Vim/Neovim file detection, syntax, comments,
  indentation, documentation, and licensing.
- `editors/emacs/` and
  `src/scripts/windows/editors/emacs/build_package.ps1` - Emacs major mode,
  package documentation, and repeatable byte compilation.
- `editors/vscode/buchar-language-bu/extension/` and the two VSIX PowerShell
  scripts - current BUCHAR vocabulary, version 0.7.0, VSCodium selection, and
  isolated user-data/extension-directory support.
- `tests/editors/` - cross-adapter/compiler checks plus native Vim, Neovim, and
  Emacs assertions.
- `docs/editors/buchar.md`, `docs/editors/vscode.md`, and `docs/readme.md` -
  eligibility, install/remove/customize/validate instructions and navigation.
- `docs/visions.md` - resolved DG-EDITORS-A rationale.
- `docs/todo.md` and `other-editors-2.spec.md` - closed tracking state and
  archived specification.

## Generated files regenerated

- `out/vsix/buchar-language-bu-0.7.0.vsix` - ignored local package artifact.
- `out/editors/pulsar/language-buchar/` - ignored assembled Pulsar package.
- `out/editors/emacs/buchar-mode/` - ignored source and byte-code package.
- `out/docs/phase_index.md` - regenerated untracked phase index.

No generated compiler or language product changed.

## Validated

- Current Windows packages and license metadata were checked before
  implementation. Isolated validation used VSCodium 1.126.04524, Pulsar
  1.132.1, Notepad++ 8.9.8, Kate 26.04, Qt Creator 20.0.1, Vim 9.2.1116,
  Neovim 0.12.5, and GNU Emacs 31.1.
- `python tests/editors/check_buchar_syntax.py --build dev` - all adapter
  formats and both fixtures passed; both fixtures passed the real hardcoded
  BUCHAR parser.
- `build_vsix.ps1 -Extension buchar` - packaged nine files into the 0.7.0
  VSIX. `install_to_vsc.ps1 -Editor vscodium` installed it into isolated user
  data and extension directories, and portable VSCodium loaded the `.buex`
  fixture.
- `build_package.ps1` for Pulsar - assembled the package; Pulsar's own `ppm`
  linked it in an isolated profile, and Pulsar loaded the `.bu` fixture.
- Portable Notepad++ imported the UDL from its documented local configuration
  and loaded the runtime fixture without a startup diagnostic.
- KDE's current `language.xsd` validated `buchar.xml` with `xmllint`. Portable
  Kate and the GPL Qt Creator archive independently loaded fixtures with that
  definition.
- Vim 9.2 and Neovim 0.12 ran
  `tests/editors/check_buchar_vim.vim` in clean headless configurations - file
  detection, comments, declarations, strings, builtins, members, properties,
  operators, symbolic operators, and indentation passed.
- GNU Emacs byte-compiled the mode without warnings and ran three ERT tests -
  both file types, nested comments, strings, builtins, symbolic operators, and
  indentation passed.
- Every PowerShell editor script parsed through the PowerShell language parser.
- The documented Windows package-copy commands were exercised against an
  isolated local tree; Notepad++, Kate, Qt Creator, Vim, and Neovim produced
  their expected installed files, and Emacs returned an absolute user package
  directory.
- `python tests/docs/validate_agent_docs.py` - OK.
- `python tests/docs/generate_phase_index.py` - regenerated successfully.
- `git diff --check` - clean.

Native tests exposed and corrected an undeclared fixture binding, comparison
grouping, two unavailable Emacs face names, Emacs treating integer division as
a line comment, Emacs block-terminator indentation, Vim member/property
precedence, Vim's clean-profile indentation width, and an incomplete isolated
VSCodium install path.

Maintainer visual inspection then exposed three consumer-workflow defects. The
Notepad++ UDL encoded each string escape as two backslashes, so an escaped quote
could end one string and open an unterminated second string; the UDL and checker
now require one backslash. The isolated Kate launch used the Unix
`XDG_DATA_HOME` convention on Windows instead of Kate's Windows data location.
The one-off Vim and Neovim commands enabled filetype detection after the file's
read event. The documentation now uses Windows profile paths for Kate and runs
filetype and syntax initialization before Vim or Neovim opens the fixture.
The same guide now records copy/paste-ready permanent Windows package-install
commands for Notepad++, Kate, Qt Creator, Vim, Neovim, and GNU Emacs alongside
the existing VSCodium and Pulsar package workflows.

The first VSIX packaging attempt could not reach npm or write its normal cache
inside the filesystem sandbox; the approved network/cache rerun passed. The
official Qt standalone installer's unattended path exited after reporting no
license key, so validation used the project's published GPLv3 portable archive
and verified its release hash instead. Pulsar's first smoke launch inherited
`ELECTRON_RUN_AS_NODE=1` from its package CLI and exited as Node; clearing that
process-local variable made the editor launch pass. The first Neovim invocation
tried its normal AppData locations, and the first VSCodium script invocation
did the same; both were rerun successfully with isolated data directories. The
VSCodium CLI still printed a sandbox-only Crashpad registration access warning
while successfully installing the extension.

No compiler build or parity campaign was run: implementation stayed under the
editor, editor-test, documentation, and packaging-script trees and changed no
canonical language input, as the phase specification permits.

## Remaining risk

Themes own final colours. Native token assertions and consumer load tests prove
classification and package loading, but they do not provide stable pixel
goldens across editor themes; the documented fixture checklist remains the
manual appearance check. Notepad++ UDL cannot represent recursive comments,
contextual declaration names, generic `@name` tokens, or member/property
distinctions at TextMate fidelity, and those reductions are documented.

Packages were validated locally but not published to Open VSX, Pulsar's
registry, Notepad++'s UDL collection, KDE, Qt, Vim, Neovim, or ELPA; external
publication remains maintainer-owned as specified.
