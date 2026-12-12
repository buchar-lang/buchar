<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-22 - the BUCHAR user documentation

**Commit:** `27dfe660` (2026-09-17)

BUCHAR now has a user-first documentation set for a programmer-physicist: a
short getting-started route, an exact cut-CLI page, lookup references for units
and builtins, diagnostic and current-limit pages, an examples index, performance
and symbolic workflow guidance, and a comparison for readers arriving from
Python, MATLAB, or Fortran. The BUCHAR index now presents those pages before
design and compiler material.

**Generated executable documentation.** The AI guide and every new page that
contains BUCHAR source now have handwritten masters under `authoring/`. A
deterministic renderer imports source from active harness cases and records one
of four outcomes: frontend pass, compile pass, compile error, or runtime error.
Named compile-error regions must own a source-located diagnostic in their
golden, so a displayed rejection cannot pass because another line failed first.
The documentation validator rejects missing cases, mismatched outcome markers,
missing error goldens, unproved error regions, and stale generated Markdown.

The migration created 270 active guide cases - 184 frontend and 86 compile -
and 295 rendered directives. Accepted and rejected statements that formerly
shared one fence now occupy separate cases and fences. Seventeen masked error
regions needed their own isolated cases before their intended diagnostics could
be proved. Five pre-existing AI-guide claims were corrected when isolation
disproved them: a reserved `matrix` identifier, association BUD transferability,
quoted `@text` mode, symbolic equation declarations, and callee substitution.
The diagnostics page also replaces the superseded claim that an `expr` formal
reserves its name with the current bare-reference application rule.

## Files changed

- `docs/languages/buchar/authoring/` - masters for the AI guide, getting
  started, diagnostics, and language-comparison pages.
- `docs/languages/buchar/overview/language_ai_guide.md` and
  `docs/languages/buchar/user/` - generated guide plus the new user pages.
- `docs/cli/buchar.md`, `docs/languages/buchar/reference/builtins.md`,
  `units_and_dimensions.md`, `linear_algebra.md`, and
  `examples/buchar/README.md` - CLI/reference/example surface and closed
  user-to-internal link.
- `docs/languages/buchar/readme.md` - audience-ordered entry point.
- `tests/docs/render_snippet_docs.py`, its unit test, and
  `tests/docs/validate_agent_docs.py` - deterministic rendering and validation.
- `tests/buchar/cases/frontend/guide/` and 86 `guide_*` compile-case
  directories - snippet authorities and expected outcomes.
- `AGENTS.md`, `CLAUDE.md`,
  `docs/references/development/language_ai_guide_authoring.md`, and
  `docs/languages/buchar/design_visions_and_plans.md` - G2 authoring contract
  and resolved design record.
- `docs/todo.md` - closed queue entry removed.
- `docs/references/development/logs/docs-update-22.spec.md` - closed
  specification moved beside this log.

## Generated files regenerated

- `docs/languages/buchar/overview/language_ai_guide.md` and the three generated
  pages under `docs/languages/buchar/user/`.
- `out/generated/languages/{buchar,pascalli,bubas}/` before the Dev build.
- `out/docs/phase_index.md` at phase closure; it remains untracked by contract.

No generated compiler product is submitted by this documentation phase.

## Validated

- Stable LLVM-MinGW release build - OK; it supplied a current generator after
  the pre-existing Dev generator failed on BUBAS's
  `lower_bubas_command_count` operation.
- Regenerated BUCHAR, PASCALLI, and BUBAS products with the stable generator,
  then `cmake --build --preset build-llvm-mingw-release-dev` - OK.
- `python tests/harness/test.py run buchar frontend --strategy parity --jobs auto --build dev`
  - 186 passed in hardcoded and dynamic modes.
- All 86 generated `guide_*` compile cases, each with `--strategy parity
  --build dev` - passed in hardcoded and dynamic modes.
- `python tests/docs/test_render_snippet_docs.py` - 4 passed.
- `python tests/docs/render_snippet_docs.py --check` - current.
- `python tests/docs/validate_agent_docs.py` - OK.
- `python tests/docs/generate_phase_index.py` - wrote the untracked index with
  453 phases, including the pending `DOCS/UPDATE-22` row linked to this log.
- `python tests/docs/sync_log_metadata.py --check` - 475 logs scanned, with no
  title or commit-line repair; 209 legacy or not-yet-committed logs remain
  unmatched as reported by the tool.
- `AGENTS.md` and `CLAUDE.md` - byte-identical after the authoring-contract
  update.
- BUCHAR user-set link audit - 13 documents, every relative link resolves and
  none enters the compiler-internal subtrees.
- Canonical lookup audit - all 121 names from `buchar_sem.json` have one
  builtin row; all 13 unit-system, prefix, and bridge modules are represented.
- `buchar lex|parse|compile|fmt|run --help` - the CLI page matches the Dev cut
  CLI, including the absence of cut-CLI `--cpu` and module-path options.
- `git diff --check` - clean.

Validation exposed and corrected several bad premises rather than accepting
goldens for them: six mixed snippets first failed as frontend-positive cases;
the `assoc` BUD rejection and old `expr`-formal diagnostic unexpectedly
compiled; a structural-positive case used a nonliteral; an isolated recursive
derive needed a replay site to trigger its diagnostic; and quoted `@text` mode
and a symbolic equation also compiled. One `unittest` module-style invocation
could not import the sibling renderer and was rerun using the test file's
supported direct invocation. The first local link-audit expression mistook
BUCHAR call syntax inside fences for Markdown links; stripping code before link
matching corrected the audit.

## Remaining risk

The 184 frontend cases deliberately prove syntax only; fragments that depend on
surrounding guide context are not promoted to artificial standalone programs.
The 86 compile cases prove every generated executable example and every
documented compile/runtime failure, while the directive records which level of
evidence each fence owns.

The unit and builtin tables are handwritten restatements of canonical data.
They were exhaustively compared for this phase, but a future language addition
can still drift until the same audit is rerun. The complete pre-existing BUCHAR
compile suite was not rerun; every new or changed guide case passed parity, and
the full frontend suite passed. Installed-tree example validation remains with
`BUCHAR/INSTALL-1` as specified.
