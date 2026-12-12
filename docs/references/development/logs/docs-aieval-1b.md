<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/AIEVAL-1B - the for-ai set an agent reads in few requests

**Commit:** `bbe579f6` (2026-10-21)

The pilot's BUCHAR sessions held 20-37k tokens of documentation but spent
8-19 requests reaching it: each read `index.md`, grepped every heading of
`buchar-for-ai.md` (305 lines start with `# `, 67 of them sections) and read
at guessed offsets. This phase replaced the three for-ai files of
`DG-WEB-9-B` with four, in two measured stages. Gates DG-AIEVAL-1B-A..C are
in `docs/visions.md`; the specification is beside this log.

## What was built

- **The names** (`DG-AIEVAL-1B-B`): `buchar_ai_reference.md` and
  `buchar_ai_anthology.md` are the two bundles under new names, their pages
  and order unchanged; `buchar_ai_index.md` and `buchar_ai_essentials.md` are
  new. `AGENTS.md`, the for-ai `README.md`, the agent page, the pipeline
  reference, the eval harness and the image baseline follow them.
- **Stage A, the index** (`DG-AIEVAL-1B-A`): the authored synonym tables,
  each `§` target given its `file:first-last`, then one line per section of
  both bundles. `check_doc_closure.heading_ranges` computes a range - to the
  line before the next heading of its level, less separators - and
  `index_entries` lists a section's subsections only when it is longer than
  120 lines. The renderer refuses a target that names no single heading;
  `check_rendered_image.py` recomputes every range from the shipped file and
  refuses a wrong or missing line. 55 KB, searched rather than read.
- **Stage B, the essentials** (`DG-AIEVAL-1B-C`): a snippet master,
  `buchar_ai_essentials_master.md`, rendered to a page that is not in the
  shipped set; the bundle appends the Python comparison and the limits. It
  shows guide snippets, eleven book programs with their harness output, and
  twelve refused programs as *Traps* - no new case. `render_snippet_docs.py`
  admits the book's case directives in a language's essentials master;
  `validate_agent_docs.py` holds it to a guide's rules (AG2-AG4); the image
  check holds it to a 60 KB budget and compares its code fence by fence,
  since it places blocks beside other neighbours than their pages do.
  26 KB, about 7k tokens.

## Measured

The pilot's four tasks, BUCHAR lane, both agents, one session per cell, from
a staged image; every program passed its checker in both stages. Medians:

| | Pilot | A: index | A+B: essentials |
| --- | --- | --- | --- |
| Claude Code input tokens | 315k | 207k | 110k |
| Claude Code peak context | 41.7k | 27.5k | 25.6k |
| Claude Code requests | 11 | 9 | 5.5 |
| Claude Code list price | $0.37 | $0.32 | $0.19 |
| Claude Code wall time | 48 s | 41 s | 27 s |
| Codex CLI input tokens | 199k | 158k | 127k |
| Codex CLI tool calls | 7 | 9.5 | 7.5 |

After A the agents grepped *Start here* and read ranges in parallel; the
heading grep was gone. After B three of four Claude Code sessions read the
essentials once, wrote, and compiled, touching neither index nor reference;
`projectile` looked up degrees once. One session per cell is an observation,
not a measurement: `newton` cost more after A than in the pilot.

## Found along the way

- A run-time index past a fixed `array`'s extent reads memory instead of
  stopping the program, where `dynarray` and strings stop; queued in
  `docs/todo.md`.
- `DOCS/AIEVAL-1` added the pilot page's five files to the image without
  `tests/packaging/image_baseline.txt`; they are added here, with the
  renamed for-ai files.

## Files changed

- `docs/authoring/for-ai/`: `AGENTS.md`, `README.md`, `bundle_header.md`,
  `examples_bundle_header.md`; `index.md` replaced by `buchar_ai_index.md`;
  `essentials_header.md` new.
- `docs/languages/buchar/authoring/buchar_ai_essentials_master.md` (new) and
  its generated `docs/languages/buchar/overview/buchar_ai_essentials.md`;
  `using_an_ai_agent_master.md` and its generated page.
- `tests/docs/`: `check_doc_closure.py` (`heading_ranges`, `index_entries`,
  `fenced_blocks`, three self-test controls), `render_html_docs.py`
  (`agent_index`, the essentials bundle, one self-test assertion),
  `check_rendered_image.py`, `render_snippet_docs.py`,
  `validate_agent_docs.py`.
- `tests/ai_eval/evaluate.py`, `tests/ai_eval/README.md`,
  `tests/packaging/image_baseline.txt`.
- `docs/references/development/shipped_documentation_pipeline.md`,
  `docs/visions.md` (DG-AIEVAL-1B-A..C), `docs/todo.md`.

## Generated files regenerated

The snippet documentation (`render_snippet_docs.py`: the essentials page and
the agent page); the HTML render and for-ai set; `out/generated/` by `bucle
gen` for the three languages before the Dev build; `out/docs/phase_index.md`.

## Validated

- Dev build after regeneration; two images staged with `cmake --install`
  outside the repository, each passing `check_install_image.py` (15 checks,
  oneMKL a visible skip).
- `render_snippet_docs.py --check`, `render_html_docs.py --check` and
  `--self-test` (57 assertions), `check_doc_closure.py` and `--self-test`
  (10 controls), `check_rendered_image.py --stage`, `validate_agent_docs.py`,
  `evaluate.py --self-test`, `git diff --check`; negative controls for a
  wrong range, a wrong listing line, a missing line and an altered essentials
  block, each reported.
- Sixteen eval sessions as above; all pass.

## Remaining risk

- **`render_snippet_docs.py --self-test` fails** `not refused: its mangled
  diagnostic quoted`, as it does at `c5afc05a` itself; it stops there, so its
  later controls ran in neither version.
- **The measurements are one session per cell**, on a dirty tree, and stay
  internal. `DOCS/AIEVAL-2` measures the shipped set properly.
- **The pilot page names the old files**, deliberately: they are what its
  sessions held.
- **`buchar-lang` must be told the new names** when this lands; it links the
  agent page, not the files.
- **The essentials quotes a book case's diagnostic** that counts lines with
  the banner, `declared at line 9`, as the book page does.
