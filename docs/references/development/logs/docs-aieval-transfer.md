<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/AIEVAL-TRANSFER - the agent evaluation leaves this repository

**Commit:** `e837db73` (2026-10-22)

The agent evaluation is a study of BUCHAR, not part of developing it, and the
maintainer decided to keep it internal and publish only its results, on the
website. It moved to `buchar-aieval`, a private repository beside the
canonical checkout, and its results reach `buchar-lang` as that repository's
verified export (`DG-AIEVAL-TRANSFER-A`, in `docs/visions.md`). The
specification is beside this log.

## What left, and where it went

| Here | In `buchar-aieval` |
| --- | --- |
| `tests/ai_eval/` | `harness/` |
| `benchmarks/ai_eval/pilot/` | `studies/pilot/` |
| `docs/languages/buchar/authoring/benchmarks/ai_eval/01_pilot_master.md` | `studies/pilot/page_master.md` |
| the pilot page, `docs/languages/buchar/benchmarks/ai_eval/pilot.md` | rendered into `out/export/pilot/page.md` |
| the agent-evaluation content in `benchmarks/generate_content.py` | `tools/content.py` |
| `docs/references/phases/docs-aieval-2.md`, its queue entry and gates | `docs/phases/study-aieval-2.md`, `STUDY/AIEVAL-2` |
| DG-WEB-9-A, DG-AIEVAL-1-A..F, -1B-A..C, -TRANSFER-A | copied to `docs/decisions.md`; kept here |
| the logs of `DOCS/AIEVAL-1` and `-1B` | copied to `docs/history/`; kept here |

The harness no longer reads this tree: the toolchains it used to find in the
build cache and `CMakePresets.json` are named in its own `toolchains.json`,
and a record names the study's commit, with the compiler's version and
commit among its toolchain versions. Its 20 reference programs pass there,
its content regenerates byte for byte but for the generated-by line, and the
pilot page it exports is the page this repository shipped.

## What stayed

- The four for-ai files, their renderer and checks, and DG-AIEVAL-1B-A..C.
- DG-WEB-9-A, amended: A1 holds on the website. DG-AIEVAL-1-F, amended:
  reversed.
- The two logs, as records of this repository's commits; the defects the
  study found, as queue entries.

## Hooks removed

`DOCS/AIEVAL-1` added the study to shared code in six files. Three were
unchanged since, and are restored to their content before that commit:
`benchmarks/generate_content.py`, `tests/docs/shipped_docs.py`,
`tests/packaging/check_release_current.py`. In the three `DOCS/AIEVAL-1B`
built on, its hunks are reverted by hand: the benchmark-content link
exception in `check_doc_closure.py`, the `ai_eval` set title, bundle
exclusion and benchmarks-index lead in `render_html_docs.py`, and the Octave
and Wolfram fences in `render_snippet_docs.py`. The pilot's five files left
`tests/packaging/image_baseline.txt`. `OTHER/IP-1`'s specification lists the
five paths that left as withheld from every commit.

## Files changed

- Removed: `tests/ai_eval/`, `benchmarks/ai_eval/`, the pilot page and its
  master, `docs/references/phases/docs-aieval-2.md`.
- `benchmarks/generate_content.py`, `tests/docs/shipped_docs.py`,
  `tests/packaging/check_release_current.py`, `tests/docs/check_doc_closure.py`,
  `tests/docs/render_html_docs.py`, `tests/docs/render_snippet_docs.py`,
  `tests/packaging/image_baseline.txt`.
- `docs/visions.md`, `docs/todo.md`,
  `docs/references/development/python_tooling_reference.md`,
  `docs/references/phases/other-ip-1.md`, this log and its specification.

## Generated files regenerated

The snippet documentation and the HTML render (526 files, the pilot's five
gone); `out/docs/phase_index.md`.

## Validated

- Here: `render_snippet_docs.py --check`, `generate_content.py --check`,
  `render_html_docs.py --self-test` (57 assertions),
  `test_render_snippet_docs.py`, `check_doc_closure.py` and `--self-test`
  (10 controls), `check_rendered_image.py --stage`, `validate_agent_docs.py`;
  an image staged from the Dev build passes `check_install_image.py` (15
  checks, oneMKL a visible skip) and carries no `ai_eval` folder.
- In `buchar-aieval`: `evaluate.py --self-test --references` (4 checkers, 20
  reference programs, every lane), `tools/content.py --check`,
  `tools/export.py --study pilot` and a manifest re-verified by hash.
- In `buchar-lang`, phase `DOCS/AIEVAL-TRANSFER`: `validate_agent_docs.py`.

## Remaining risk

- **`buchar-aieval` has no commit yet.** Its first commit is the maintainer's;
  until then the pilot's export records no commit and is not publishable,
  and after it the pilot is re-recorded from its run folder
  (`STUDY/PILOT-RERECORD` there).
- **`render_snippet_docs.py --self-test` still fails** `not refused: its
  mangled diagnostic quoted`, as it did before this phase.
- **History still carries the study** until `OTHER/IP-1`'s filter pass runs.
