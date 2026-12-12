<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/AIEVAL-1 - an agent-evaluation pilot across five languages, published as a pilot

**Commit:** `c8225af6` (2026-10-21)

`buchar-lang`'s headline beat *Code an AI can write* had nothing to link, and
the evaluation of DOCS/WEB-9 was BUCHAR-only, one development run, and
internal. This phase turned `tests/ai_eval/` into a five-language harness,
ran a 40-session pilot with it, and ships the record as *Agent evaluation: a
pilot* in *Go deeper*. Gates DG-AIEVAL-1-A..F and the amendment of
`DG-WEB-9-A` are in `docs/visions.md`; the specification is beside this log.

## What the pilot measured

Claude Code (`claude-opus-5-5`) and Codex CLI (`gpt-6.1-sol`), both at
effort `high`, wrote the four tasks in BUCHAR, C++, Python, Octave and the
Wolfram Language, one fresh headless session each. The checker accepted all
40 programs, 8 of 8 per language. A BUCHAR session's median input was 222k
tokens against 38k for the other languages, and its peak context 30k-48k
against about 10k (Claude Code; Codex CLI reports none): reading
`buchar-for-ai.md` is the cost. The median toolchain calls were 1 in BUCHAR
and in the others alike, and every BUCHAR program used `@d`/`@integrate`,
units in its types, or a `record` where its task's checker looks for one. No
session touched the network or was refused a tool. One session per cell: the
page says these are observations, not a measurement.

## How the harness works

- **One text per task, a preamble per language** (`lanes/<lane>.md`); the
  checkers became `check(stdout)` for the verdict and `constructs(source,
  lane)` for what is reported beside it. A reference program per task and
  lane passes every checker before any run (`--self-test --references`).
- **`wrap.py`** stands in front of every toolchain on a session's `PATH`, logs
  each call, links C++ `-static`, runs Octave `--norc`, and runs a Wolfram
  script through `driver.wls`, which makes any message exit 1 -
  `wolframscript` exits 0 on a syntax error - and switches the Internet off.
- **`evaluate.py drive`** runs Claude Code `-p --restricted
  --strict-mcp-config` with the file tools confined to the folder, PowerShell
  allowed and network commands refused, the BUCHAR lane's `CLAUDE.md` handed
  over with `--append-system-prompt-file` because restricted mode reads none;
  and Codex `exec --ephemeral --ignore-user-config` in its `workspace-write`
  sandbox. Codex's Windows sandbox cannot read the Wolfram activation in the
  user's profile, in either of its modes, so its toolchain calls go through a
  broker in the driver and run as the user, as Claude Code's do.
- **The record** is `benchmarks/ai_eval/pilot/results/pilot.json` with the
  final programs under `programs/`, unedited; `generate_content.py` draws the
  summary sentences, the tables, two figures and `record.json` from it, and
  the page links that record, which the render copies beside it.

## Measured along the way

- A per-command shell rule (`PowerShell(clang++ *)`) refused every chained
  command an agent wrote, so the first dry run's Claude Code sessions handed
  in programs they had never run. The rule is now the whole shell, with
  network commands denied by name.
- `dontAsk` refuses `Write` unless it is named, even in restricted mode.
- The LLVM-MinGW compiler exits `0xC0000135` without the release presets'
  `PATH`; the wrapper and the checker give its process those folders, read
  from `CMakePresets.json`, and the agent's `PATH` stays minimal.
- Writing the BUCHAR `word_count` reference found that a `string` record
  field cannot be indexed (B0067), queued in `docs/todo.md`.

## Files changed

- `tests/ai_eval/`: `evaluate.py` (lanes, toolchains, prepare, drive with the
  broker, check, measure, record, self-test), `wrap.py`, `driver.wls`,
  `lanes/*.md` replacing `preamble.md`, the four `prompt.md` restated without
  a language, the four `check.py` split, `reference/` per task (20 programs),
  `README.md` rewritten as the five-language protocol.
- `benchmarks/ai_eval/pilot/`: `run.py`, `README.md`, `results/pilot.json`,
  `programs/` (40), `content/` (15 generated files).
- `benchmarks/generate_content.py`: the agent-evaluation content, and a
  `style` parameter on `dot_chart`.
- `tests/docs/shipped_docs.py`: the page, its reason, the `ai_eval` set, and
  a content `.json` copied as a figure is.
- `tests/docs/render_html_docs.py`: the set's title, the benchmarks index's
  lead, and the page excluded from both for-ai bundles.
- `tests/docs/render_snippet_docs.py`: Octave and Wolfram sources shown.
- `tests/docs/check_doc_closure.py`: a benchmark content file a page links
  resolves.
- `tests/packaging/check_release_current.py`: an exported `.json` compared
  with its content, as a figure is.
- `docs/languages/buchar/authoring/benchmarks/ai_eval/01_pilot_master.md` and
  its generated `docs/languages/buchar/benchmarks/ai_eval/pilot.md`.
- `docs/visions.md`: `DG-WEB-9-A` amended; DG-AIEVAL-1-A..F.
- `docs/todo.md`: `DOCS/AIEVAL-2` queued with its gates, and the B0067 defect.
- `docs/references/phases/docs-aieval-2.md`: the study's specification,
  copied from `buchar-lang`'s request.
- `docs/references/development/logs/docs-aieval-1.md` and `.spec.md`.

## Generated files regenerated

`benchmarks/*/content/` by `generate_content.py` (only `ai_eval/pilot`
changed); the snippet documentation by `render_snippet_docs.py` (only
`pilot.md` added); `out/generated/` by `bucle gen` for the three languages
before the Dev build; the HTML render; the web export (unpublishable: dirty
tree); `out/docs/phase_index.md`.

## Validated

- Dev build of `0b1b7c18` after regeneration, staged with `cmake --install`
  outside the repository; that image's for-ai files equal the render's by
  SHA-256.
- `evaluate.py --self-test --references`: 4 checkers, 5 lanes and 20
  reference programs pass. Dry runs of every lane under both agents, then the
  40-session pilot: every session completed.
- `generate_content.py --check`, `render_snippet_docs.py --check`,
  `test_render_snippet_docs.py` (13 tests), `render_html_docs.py --check` and
  `--self-test`, `check_doc_closure.py` and `--self-test`, `shipped_docs.py
  --list`, `validate_agent_docs.py`, `git diff --check`.
- The web export carries the page, both figures, `record.json` and the
  Markdown copy, each in its manifest.

## Remaining risk

- **The record names a dirty tree.** The sessions ran on the uncommitted
  harness, so `check_release_current.py` refuses the record until it is made
  again from a clean tree: after the commit, `python
  benchmarks/ai_eval/pilot/run.py --run <the pilot's run folder>` re-checks
  and re-measures the same sessions at the new commit, then
  `generate_content.py` and the render. The run folder is the only copy of
  the transcripts and must be kept until then.
- **The compiler is stamped `0b1b7c1830-dirty`**: staged with this phase's
  first documentation edits in the tree, none of them compiler input.
- **The Codex model and effort** are pinned by the harness: `gpt-6.1-sol` is
  the tool's default model, and `high` was chosen to match Claude Code's,
  where the tool's own default is `none`.
- **`render_snippet_docs.py --self-test` fails** `not refused: its mangled
  diagnostic quoted` at `0b1b7c18` itself, before and after this phase.
- **`benchmarks/buchar/linear_solve/content/quality.svg` shows as modified**
  with no content difference: this worktree's CRLF copy, rewritten as LF by
  `generate_content.py` (`OTHER/EOL-1`'s residue).
- **The agents' programs carry no banner**, deliberately: they are the
  record. Whether they need a licence statement of their own is the
  maintainer's to decide.
