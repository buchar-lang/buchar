<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/BGLAB-1 - bglab's documentation generated like BUCHAR's

**Commit:** `06bb6d4e` (2026-11-04)

Specification: `docs/references/development/logs/docs-bglab-1.spec.md`.
Gates DG-BGLAB-1-A..E are in `docs/visions.md`, *bglab's documentation is
generated like BUCHAR's*.

The bglab set had two hand-written pages. Their outputs matched no case, and
the command reference quoted output from cases whose banner put the program on
line 9. The starters' results were checked, but no page showed them. The guide
described a VS Code extension that neither image carried. The set is now
eighteen pages rendered the way BUCHAR's corpus is: every program text and
every output comes from a bglab case written to be shown, or from a starter's
own checked results.

## Outcome

| Gate | Outcome |
| --- | --- |
| DG-BGLAB-1-A | Masters in `docs/bglab/authoring/`. The two old pages keep their paths, and new pages go under `docs/bglab/{user,reference,starters,technology}/` |
| DG-BGLAB-1-B | `bglab-file` and `bglab-run` cite `tests/bglab/cases/doc_*` only, and a run states its outcome. Starter pages use `example-*` on their own starter |
| DG-BGLAB-1-C | The `.bg` VS Code extension ships in the bglab image, has an installer task, and is an editor download in bglab's record and export |
| DG-BGLAB-1-D | Five new starters, `06_dangling_else` to `10_tiny_imperative` |
| DG-BGLAB-1-E | `bucle_grammar.md` states `@` as the string placeholder and `&` as the character placeholder |

**The method.** `render_snippet_docs.py` gained a bglab master kind, kept apart
from the language kinds:

- A master renders only a page that `shipped_docs.BGLAB_PAGES` names, and a
  starter page only under `docs/bglab/starters/`.
- `bglab-run` rebuilds the command line from `case.json` and shows standard
  output, then standard error. It refuses an outcome other than the case's exit
  code, and an argument outside the case.
- `from` and `head` cut an output, and each cut is marked `...`.
- A shown file carries its name.
- `--self-test` gained sixteen controls.

**The cases.** Sixty-one `doc_` cases, one per fragment a page shows. They
carry no licence header, because their output counts lines from the first
byte; `check_license_headers.py` classifies them as fixtures.

**The pages:**

- Getting started.
- The guide, rebuilt from its master.
- Grammar patterns.
- One page per starter.
- The grammar language and the tree-building instructions, as references.
- *When bglab refuses*, covering every exit code with each message's repair.
- The command reference, rebuilt from its master.
- *From grammar to compiler*.

The sidebar has groups Get started, Learn, Starters, Use and Go deeper; `learn`
and `use` keep their ids. `validate_agent_docs.py` holds every bglab page to an
example page's prose rules.

**The starters.** `check_starters.py` now keeps a `--sets` report for every
grammar and a `--ast` run for every schema a starter holds, so the existing
five gained a `.sets.txt` each. The ten starters hold 83 files.

**The extension.** These pieces changed:

- `install_set.py` handles VS Code components through `VSIX_PACKAGES` and has
  a `bglab_vscode` component, so CMake emits `BGLAB_VSIX_NAME`.
- `VsCodeOnPath` moved unchanged from `buchar_setup_code.pas` to the shared
  `setup_path.pas`.
- `bglab_setup.iss` offers the extension task.
- The Start menu gained *Getting started with bglab*.
- `release.py` copies bglab's `.vsix` into `editors-bglab/`, a folder of its
  own, because BUCHAR's step replaces `editors/` whole.
- `web_export.py` exports the `.vsix` as `bglab/release/editors-bglab/`.
- `check_release_current.py` compares it with `editors/`, as it does for
  BUCHAR's downloads.

**What the pages had wrong.** Writing every claim against a case found three
things the old pages or the internal references said that bglab does not do:

- The parser does not try a later branch once a branch has read a token. So
  with a conflict and no `predict!`, the later branch is never reached. The
  guide had said "the parser simply tries the branches in order", and the
  command reference "takes the first that matches". Both pages now state the
  rule, and *When bglab refuses* shows the consequences.
- A snippet that has run is not undone when its branch fails, and a loop tries
  its rule once more at the end of a list. A snippet on an `empty` branch at a
  rule's start therefore corrupts the stack, and `predict!` at the start of a
  repeated rule refuses the end of the program. Plain `predict` lets the list
  end.
- `,` cannot stand inside `[ ]`, and `LOG`, `LOGREG` and `ENDTOKEN` have no
  visible effect in bglab, so the reference does not offer them.

## Validation

- Dev and Stable were reconfigured and built with no warnings. No generator
  input changed.
- `run_bglab.py`: 102 cases OK on Dev and on Stable. `check_starters.py`: 10
  starters OK on both.
- `render_snippet_docs.py --check` OK. `--self-test`: every new control behaves;
  one older control fails (see Remaining risk).
- `test_render_snippet_docs.py`: 13 OK. `test_editor_packages.py`: 10 OK.
- `render_html_docs.py --check`: 525 BUCHAR and 38 bglab files. `check_rendered_image.py
  --preview` for both products, and `--root` on the exported `bglab/docs` (20
  pages, 1076 references).
- `check_doc_closure.py`, `check_shipped_commands.py` (260 pages),
  `check_license_headers.py` and `validate_agent_docs.py`: OK.
  `check_bg_extension.py --build dev`: 36 OK. `check_license_notices.py`: 129
  checks on the build tree and 70 on the bglab image. `git diff --check`: clean.
- `release.py --build dev --trust none` cut both products. BUCHAR: 15 image
  checks against its unchanged 1186-file baseline, and 6 editor downloads equal
  to `editors/`. bglab: 11 checks against the rewritten 140-file baseline, whose
  82 new paths are the pages, the new starters, the `.sets.txt` files and the
  `.vsix`, plus 1 editor download equal to `editors/`. The generated Inno Setup
  script installs the `.vsix`, links *Getting started*, and compiles with the new
  task.
- `web_export.py`: 1276 files, with `bglab/release/editors-bglab/`.
  `check_release_current.py --build dev` passed every structural check,
  including both products' editor downloads and the ten exported starters. Four
  checks failed only because the worktree is uncommitted.
- `check_sandbox_install.py` ran both installers in one Windows Sandbox
  session: BUCHAR 16 checks (oneMKL skipped, as on any clean machine), bglab
  12, both passing. The bglab installer installed, parsed a starter, and
  uninstalled with no folder left - `editors\` included. The first attempt
  did not run: another Sandbox instance was open, the launch was refused
  ("only one instance"), and the checker waited for a verdict that could not
  come until it was stopped. The second run's window stayed open, its bglab
  documentation tab reading "File not found": the gate opens the page and then
  uninstalls it. Both are `DOCS/SANDBOX-FIX-1`.

## Remaining risk

- `[ ... ]+` accepts zero repetitions: the grammar parser gives the group's
  last element the exit edge that `*` gives its entry. The reference teaches
  `a [ a ]` and omits `+`. Not fixed here: `BUCLE/PARSER-2` in `docs/todo.md`.
- `render_snippet_docs.py --self-test` fails its "mangled diagnostic" control,
  as it did before this phase: `BUCHAR/8-3` removed the non-ASCII text from the
  golden that control relies on: `BUCLE/HARN-15`.
- The site import must link the new pages and offer the `.vsix` from
  `bglab/release/editors-bglab/`. Page ids are export contract: the `learn` and
  `use` groups kept theirs, and `get-started`, `starters` and `go-deeper` are new.
- The extension task was not run on a machine with VS Code, and the Sandbox
  has none, so the task stayed hidden. `bglab_sandbox_gate.ps1` checks neither
  the installed `.vsix` nor the new *Getting started with bglab* Start-menu
  link; it passes because it asserts the links it knows, not the whole set.
- `check_sandbox_install.py` does not notice a refused launch: with a Sandbox
  already open, it waits its full 1800 s timeout and then reports "no verdict"
  rather than saying another instance is running, and it does not verify the
  window closed: `DOCS/SANDBOX-FIX-1`.
