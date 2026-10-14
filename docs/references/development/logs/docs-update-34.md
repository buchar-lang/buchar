<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-34 - Case banners, editor tooling sheets, technology pages for an installer's reader

**Commit:** `8a355e48` (2026-10-14)

Two unowned `docs/todo.md` entries, both class BUCHAR-9, recorded a `# File:`
banner that did not name its own file. Ten cases found by `BUCHAR/2-5` read
`tests\buchar\cases\compile$1\main.bu`, a replacement whose back-reference was
never expanded. Twenty-eight `.bu` files in twenty-four cases found by
`BUCHAR/2-6`, modules included, read `tests<0x08>uchar\...`: the `\b` of
`\buchar` had been written as a backspace byte. The lexer discards comments,
so neither defect changed a golden or failed a check. A sweep of every BUCHAR
case banner found two more, which the maintainer added to the phase.

The maintainer also asked for the step the tooling recall sheets lacked:
building and packaging the editor extensions and plug-ins, for the installer
image and for the web export's editor downloads. A last request asked for a
record of how to install what packages a `.vsix`.

Reviewing the web export, the maintainer found the technology pages explained
the compiler in the vocabulary of BUCLE's own description languages - grammar
markers such as `cut`, `predict!` and `recover`, the AST machine's registers -
which a reader who installs BUCHAR cannot see. `DG-WEB-6-B` was amended at the
maintainer's request, and the four pages were revised under it. A scan of
everything else the image and the web export carry, under the same rule, found
nine more places written for someone holding the repository; the maintainer
asked for all nine to be fixed here.

## What changed

- **38 `.bu` banners** under `tests/buchar/cases/compile/` now hold the file's
  own repository path, written in binary so the files keep their CRLF endings
  and no other byte changes: `ai275`, `ai276`, `t1219`-`t1221` and
  `t1267`-`t1271` for `compile$1`; `ai268`, `ai269`, `ai282`,
  `t1136`-`t1140`, `t1167`, `t1171`-`t1173`, `t1237`, `t1238`,
  `t1258`-`t1262` and `t1272`-`t1276` for the backspace byte.
- **2 more banners** under `tests/buchar/cases/frontend/guide/`:
  `ai260_the_same_plot_as_pdf` read `ai_201`, and
  `ai261_complete_executable_program` read `ai260_complete_executable_program`.
- **`docs/todo.md`** loses both entries.
- **`tooling_12_image_editor_tools.md`**, new. It has a table of every editor:
  its source, its build, and its path in the image. The content half covers
  each adapter's build and check, an icon change, a version bump of the shipped
  extension, and an added or removed adapter. The publication half builds the
  `.vsix` and the Pulsar package from the release commit, then stages, audits
  and runs the Sandbox gate.
- **`tooling_13_web_editor_tools.md`**, new. `release.py` makes the editor
  downloads from the image, so this sheet's content half is sheet 12's. Its
  publication half runs from the editor inputs through the record, the
  export's `release/editors/`, and the site import, to
  `check_release_current.py`.
- **`editors_toolchain_setup.md`**, new, in the form of
  `documentation_toolchain_setup.md`. A `.vsix` is not compiled: `vsce`, a
  Node.js program run through `npx` at a pinned version, packages it. The page
  covers installing Node.js 22+ (`@vscode/vsce` 4.0.0 declares `node >= 22`),
  fetching and proving the packager, pinning, removal and offline use, and
  the editors the adapter checks run under. The development `readme.md`,
  `installer_from_scratch.md` step 0 and sheet 12 link it.
- **`DG-WEB-6-B` amended in `docs/visions.md`.** The pages' reader is someone
  who installs BUCHAR. Every term is something that reader can see or type, a
  public LLVM concept, or explained in plain words where it first appears; a
  mechanism is named by what it does, never by its spelling in a BUCLE
  description language.
- **`docs/technology/front_end.md`**, rewritten under that rule. The grammar
  markers, the tree machine's registers, its arena and tracing instructions,
  and `#include` are gone; what they achieve stays. Two claims were corrected
  against the compiler: syntax errors are recovered from inside a body - a
  function, branch or loop - not at a file's top level, which still stops at
  the first; and a syntax error stops the compile before semantic checking.
- **`semantics_and_bir.md`**: the twelve-step pass list became one paragraph
  of stages, the table of BIR operations a sentence, and "BIR can be printed
  as text" - no user can print it - a statement about the test suite.
  **`llvm_back_end.md`** loses the reference-count header size and a line on
  runtime state. **`jit.md`** states what a user observes instead of how the
  JIT session, its caches and the C library lookup are set up.
- **`buchar-for-ai.md` leaves the technology pages out.**
  `tests/docs/render_html_docs.py` gains `BUNDLE_EXCLUDED_PREFIXES`, and
  `docs/authoring/for-ai/bundle_header.md` no longer calls the bundle the
  whole set and says why the pages are absent.
- **The rest of the shipped corpus, under the same rule.**
  - `docs/howto/enable_external_direct_solvers.md` told an installed reader to
    pass `-I <repo>/languages/buchar/stdlib`, but `buchar` has no `-I` and no
    `--languages-dir`, and an installed `buchar` finds `math.sparse` with no
    flag from any directory. *Compiling* and the troubleshooting row now say
    so. The page also lost a pointer into the source tree, three
    `stage_pack.py` references, a nonexistent "Part 3" and two CMake rows.
  - `docs/cli/buchar.md` loses the working-tree library and the `bucle`
    command, which is not installed; `docs/cli/licence.md` its source path,
    gate code, other binaries and checker path.
  - `docs/legal/compiler-output.md` keeps every legal fact; its audit history
    is two paragraphs without phase or gate codes, and *What keeps this true*
    states the three guarantees without naming CMake variables or scripts.
  - `reference/finite_differences.md` loses seven test-case paths and three
    phase codes; each guarantee stays.
  - 25 example sources (24 `main.bu`, one `config.bu`) lose
    `tests/examples/check_examples.py` ("the example check"), two test-case
    paths, a phase code, a gate code and "this phase"; the 24 example pages
    were regenerated from them.
  - `bundle_header.md` no longer opens the AI bundle with a phase code.
  - The Emacs and Pulsar READMEs address an installed reader and send a
    source builder to `docs/editors/buchar.md` in one sentence. The VS Code
    README, shown on the extension's page, installs from the installation's
    `.vsix`; its F5 development steps moved to a new *Developing an
    extension* section of `docs/editors/vscode.md`.
- **`tooling_00_index.md`** lists both sheets and names `docs/editors/` as
  their authority. **`tooling_11_installer_build.md`** counts them among its
  subsets.

## Decisions taken without a gate

- **Two sheets, numbered 12 and 13**, not inserted beside 4-6. Renumbering the
  existing sheets would rename files that other pages link to.
- **The phase-built `.vsix` is a check, never a download.** Sheet 13 says so
  because `release.py` rebuilds the downloads from the image of the release
  commit, and a phase cannot publish one.

## Files changed

- 38 `.bu` files in 34 cases under `tests/buchar/cases/compile/`; 2 under
  `tests/buchar/cases/frontend/guide/`.
- `docs/todo.md`.
- `docs/references/development/tooling/tooling_00_index.md`,
  `tooling_11_installer_build.md`; `tooling_12_image_editor_tools.md` and
  `tooling_13_web_editor_tools.md`, new.
- `docs/references/development/editors_toolchain_setup.md`, new;
  `readme.md` and `installer_from_scratch.md` in the same directory.
- `docs/technology/front_end.md`, `semantics_and_bir.md`,
  `llvm_back_end.md`, `jit.md`; `docs/visions.md`;
  `docs/authoring/for-ai/bundle_header.md`; `tests/docs/render_html_docs.py`.
- `docs/howto/enable_external_direct_solvers.md`, `docs/cli/buchar.md`,
  `docs/cli/licence.md`, `docs/legal/compiler-output.md`,
  `docs/languages/buchar/reference/finite_differences.md`,
  `docs/editors/vscode.md`.
- 25 files under `examples/buchar/`; the 24 matching pages under
  `docs/languages/buchar/examples/`.
- `editors/emacs/README.md`, `editors/pulsar/language-buchar/README.md`,
  `editors/vscode/buchar-language-bu/extension/README.md`.
- `docs/references/development/logs/docs-update-34.md`, new.

## Generated files regenerated

- `out/generated/languages/{buchar,pascalli,bubas}/` with the rebuilt Stable
  `bucle.exe`. Both build trees predated `BUCHAR/2-5`, so the Dev tree was
  stale for this branch.
- `out/docs/phase_index.md`.
- `out/docs/html/` (203 files), including `for-ai/buchar-for-ai.md`.
- The 24 example pages, with `render_snippet_docs.py`; `out/vsix/` and
  `out/editors/pulsar/`, to confirm the new READMEs package.

## Validated

- Stable and Dev release presets rebuilt.
- The 34 affected compile cases under `--strategy parity`: 34 passed on Dev
  and on Stable. Before the rebuild, the stale Dev binary failed the ten cases
  that `BUCHAR/2-5` and `BUCHAR/2-6` added. Those failures are not evidence
  about this change.
- `ai260` and `ai261`, frontend, `--strategy parity`: 2 passed on Dev and on
  Stable.
- The sheets' commands were run where this machine has the tool: both
  `build_vsix.ps1` packages, Pulsar `build_package.ps1`,
  `check_buchar_syntax.py --build dev`, `test_editor_packages.py` (10 tests)
  and the Vim batch suite all passed. The script options, release-step output
  lines, file names and gate behaviour were checked against the scripts.
- `check_license_headers.py`, `check_reproducible_paths.py --tracked`,
  `render_snippet_docs.py --check`, `validate_agent_docs.py`,
  `git diff --check`.
- No tracked text file holds a control byte other than tab, LF and CR.
- The setup page's facts were checked on this machine: `vsce` 4.0.0's
  `engines.node` and licence, `npx --yes @vscode/vsce@4.0.0 --version`
  online and with `npm_config_offline=true` (an uncached version fails with
  `notarget`), the `.vsix` entry list, and all four `winget` IDs (`winget
  show`; Node.js LTS is 24.20.0). `check_doc_closure.py` passes.
- The technology pages: syntax-error recovery and the stop before semantic
  checking were probed with the Stable `buchar.exe` under
  `local/playground/buchar/update34/`. `render_html_docs.py --self-test` (35
  assertions) and the render pass; `check_rendered_image.py --stage`,
  `check_doc_closure.py`, `check_shipped_commands.py` and
  `scan_doc_constructs.py` pass over 81 shipped pages; the rendered bundle
  holds none of the four pages.
- The shipped-corpus fixes: `check_examples.py --build dev`, all 56 examples
  passed and no `results/` file changed; `render_snippet_docs.py --check`;
  the render and the four shipped-docs checks again; `check_buchar_syntax.py`,
  `test_editor_packages.py`, both editor builds, and the packaged `.vsix`
  README read back. The how-to's claims were probed with the installed
  `buchar.exe` of `out/install/0.1.0`. No changed file holds a control byte,
  and a final sweep of every shipped source finds no repository, phase or
  gate reference.

## Remaining risk

- Nothing checks that a banner names its own file, so the next scripted
  rewrite can repeat either defect unseen.
- Emacs, Neovim and Pulsar are not installed here. The Emacs ERT suite, the
  Emacs byte-compile, the Neovim run and `pulsar -p link` are copied from
  `docs/editors/buchar.md` and were not run. No release was cut, so the
  publication halves of sheets 12 and 13 were not run end to end.
- `docs/editors/vscode.md` still says `build_icons.ps1` produces each
  extension's `icon.png`. The script never writes it. Sheet 12 gives the hand
  copy, so the page and the sheet disagree.
- The web export under `out/web-export/` and the site's import still hold the
  old pages and bundle until the next release cut (sheet 11, steps 5-10).
- The site's Technology and For-teachers pages cite the technology pages; any
  site text quoting the removed detail needs `buchar-lang`'s own review.
  `local/docs/resources/should_be_fixed_in_buchar-lang.md` lists every site
  line and its fix, each with the `buchar` line that settles it.
- `TRADEMARKS.md` says "this repository" three times; it is legal text, left
  for the legal review `docs/legal/compiler-output.md` already asks for.
- The how-to still opens with "present in no default install" and, a
  paragraph later, says the installation ships a SuperLU pack. Out of this
  phase's scope; not changed.
- The Pulsar and VS Code READMEs are release inputs: a release must rebuild
  the `.vsix` and the Pulsar package, which sheets 11-13 already require.
