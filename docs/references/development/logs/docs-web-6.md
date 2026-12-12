<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-6 - technology pages for a reader outside the repository

**Commit:** `a173a531` (2026-10-12)

`buchar-lang.org`'s Technology and For-teachers pages may state nothing about
the compiler that a page in their import does not, and the shipped corpus said
nothing about the compiler's insides. Four pages now say it: the front end, the
semantic layer and BIR, the LLVM back end, and the JIT. Both gates were
resolved with the maintainer before any page was written and are recorded in
`docs/visions.md`: `DG-WEB-6-A` as **T1**, the pages ship; `DG-WEB-6-B` as
**P1**, architecture only - no source excerpt and no repository path - until
`OTHER/IP-1` lands. The specification is beside this log as
`docs-web-6.spec.md`.

## What changed

- **`docs/technology/`**, a new directory the maintainer chose over
  `docs/concepts/`, whose pages are written for a repository reader:
  `front_end.md`, `semantics_and_bir.md`, `llvm_back_end.md`, `jit.md`.
- **`tests/docs/shipped_docs.py`.** The four pages join `RENDERED_PAGES`
  after the reader's pages and before the examples, each with a `REASON`,
  which is also its card text on the generated index.
- **`tests/docs/render_html_docs.py`.** `NAV_GROUPS` gains *How BUCHAR is
  built*, after *Going further*.
- **`docs/references/phases/buchar-install.md`.** `DG-INSTALL-1-H`'s table gains
  a `docs/technology/` row and an amendment stating why, and why it does not
  reopen the rejection of shipping the whole `docs/languages/buchar/` tree.
- **`tests/packaging/image_baseline.txt`.** Eight paths: each page's HTML and
  its canonical Markdown copy under `docs/markdown/`. Added by hand in sorted
  position, not by `--write-baseline`, because no image was staged.
- **`docs/readme.md`** lists the four pages under a new *Technology* heading.

## How the content was established

Every claim was checked against the code, not against the documentation the
specification names as sources, and the code disagreed with the documentation
and with the site's draft in several places. The pages follow the code. The
corrections `buchar-lang`'s `docs/concepts/web_content_architecture.md`,
*Technology*, needs before `CONTENT/TECH-1` uses it:

- **LLVM 22, not 23.** Both presets point at an LLVM 22.1.8 install, and
  `buchar version` reports `LLVM 22.1.8`. The page says *LLVM 22* and points
  at `buchar version` for the exact number.
- **A program imports the UCRT and KERNEL32**, plus Winsock when the program
  uses sockets, not the UCRT alone. That is `check_program_target.py`'s
  allowlist.
- **The JIT generates code for the host CPU.** Its middle end is tuned for
  `x86-64-v3`, as an executable's is, but code generation uses
  `JITTargetMachineBuilder::detectHost()`.
- **The harness does not compare JIT runs with executables.** It can run the
  compile suite through the JIT instead (`--execution jit`) and holds that lane
  to the same expected output.
- **Parity compares BIR and LLVM IR only under `--deep`.** An ordinary parity
  run compares tokens, AST, diagnostics, exit status and output.
- **A non-LL(1) `predict` fork does not stop generation.** The generator writes
  an `#error` into the rule file, so the generated parser fails to compile; the
  interpreting parser rejects the fork when parsing first reaches it.
- **"Backtracking" restores no input.** Alternatives are tried in order, and
  the lexer has no rewind, so tokens a failed branch consumed are not given
  back. The page says *backtracking*, as the specification requires, and states
  that limit.
- **`#include` is per language**, and BUCHAR has it off; operators, not all
  terminals, match longest first; nested comments are per delimiter.
- **The Symbolic VM runs before the scopes are built** - confirmed in both the
  JSON order and the hardcoded plan - and it is the only part of the semantic
  layer that rewrites the tree. BIR has exactly 45 operations; the page says
  *about 45*, as a count that will move.

## Decisions taken without a gate

- **The pages carry no BGL or AST Assembler snippet.** P1 forbids source
  excerpts; an invented grammar fragment is not one, but it would still be the
  first statement of the grammar language's syntax in the shipped set, so the
  pages describe it in prose. Two `text` blocks quote compiler output instead:
  a real *expected one of* diagnostic, shortened, and a real dimension error.
- **The pages join the `for-ai` bundle**, as every rendered page does;
  `BUNDLE_ORDER` is unchanged, so they fall after the pages it names.

## Validated

- `shipped_docs.py`: 67 rendered pages, all present.
- `scan_doc_constructs.py`, `check_doc_closure.py`, `check_shipped_commands.py`:
  all pass over 67 pages.
- `render_html_docs.py --self-test` (32 assertions) and `--check` (142 pages)
  pass under `out/venv-docs`; a full render wrote 146 files.
- `check_rendered_image.py --stage` and `--preview`: 70 pages, every reference
  and anchor resolves.
- Headless Edge screenshots at 1400 px of all four pages, and at 420 px, kept
  under `local/web6/`: the group is in the sidebar, the tables and code blocks
  render. At 420 px the headless viewport clips the right edge of an existing
  page exactly as it clips the new ones.
- `validate_agent_docs.py` and `git diff --check`.

## Remaining risk

- **The image baseline was edited, not regenerated.** No image was staged, so
  `check_install_image.py` did not compare it with an image; the next staged
  release does.
- **No re-export was made.** It belongs to the committed tree, and
  `buchar-lang` re-imports it with `--replace` for `CONTENT/TECH-1` and
  `CONTENT/AUDIENCE-1`.
- **Repository documentation the pages contradict was left as it is**, as out
  of scope: `llvm_mingw_toolchain_setup.md` and `visions.md` say LLVM 23;
  `bir_overview.md` says the fused CLI cannot disable BIR verification and
  counts 107 BIR goldens; `dynamic_vs_hardcoded_modes.md` says BUCHAR and BUBAS
  keep no BIR goldens; `bucle_grammar.md` calls a non-LL(1) `predict` a
  generation-time error; `docs/cli/run.md` says `buchar run` accepts `-I`.
- **The pages state facts that will move**: the pass order, `about 45`
  operations, PASCALLI needing no language-only lowering operation, the import
  set, and the LLVM major version. Nothing checks them; whoever changes one of
  those owes the page an edit.
