<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/AIEVAL-1 - an agent-evaluation pilot across five languages, published as a pilot

Specification of a closed phase; its record is `docs-aieval-1.md` beside it.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed (2026-10-21); gates DG-AIEVAL-1-A..F resolved** - the
reasoning is in `docs/visions.md`. The full, pre-registered study is
`DOCS/AIEVAL-2` (`docs/references/phases/docs-aieval-2.md`); this pilot builds
the harness it extends and gives the site something true to link now.

## Objective

Give `buchar-lang`'s first headline beat, *Code an AI can write*, a page in the
shipped documentation that it can link. The pilot runs the four existing tasks
in five languages with two agent tools, one fresh session per cell, and
publishes what it measured with the conclusions a sample that small supports:
observations, never a law. If BUCHAR comes out worse, the page says so.

## Design

| Lane | Given | Toolchain |
| --- | --- | --- |
| BUCHAR | the for-ai files `docs/for-ai/README.md` says to copy, without `buchar-examples-for-ai.md` | the staged image's `buchar.exe` |
| C++ | the task only | LLVM-MinGW clang++, C++17, the benchmark lanes' compiler; standard library only |
| Python | the task only | the Python 3 the benchmarks record; standard library only |
| Octave | the task only | GNU Octave, `octave-cli`; core only, no `pkg` |
| Wolfram | the task only | `wolframscript` behind a driver: a message is a failed run, and `$AllowInternet` is off |

- **Tasks**: `newton`, `primes`, `projectile`, `word_count`, restated in
  language-neutral words. The language goes in a per-lane preamble only. The
  output format is fixed, so one checker serves every lane.
- **Verdict**: the checker judges output only. BUCHAR construct checks (`@d`,
  units in types, a record) are reported beside it and never decide it.
- **Reference programs**: every task has one per lane, run through the lane's
  toolchain and accepted by its checker, before any agent run. A task no
  reference passes is broken, not hard.
- **Agents**: Claude Code with `claude-opus-5-5`, and Codex CLI with its
  default model, named exactly in the record. 4 tasks x 5 lanes x 2 agents x
  1 run = 40 sessions.
- **Isolation**: a run folder outside every repository and below no
  `AGENTS.md`/`CLAUDE.md`. Claude Code runs headless in `--restricted` mode:
  no user settings, skills or MCP servers, file tools confined to the folder,
  shell commands limited to the lane's toolchain. Its `CLAUDE.md` is therefore
  handed over with `--append-system-prompt-file`, and the record says so. Codex
  runs `exec --ephemeral --ignore-user-config` in its `workspace-write`
  sandbox, which has no network. Web tools are off in both. Every transcript
  is scanned for network use; a hit is recorded as a protocol violation.
- **Measured, not self-reported**: tokens (input, cached, output) and turns
  from the agent tool's own event stream; peak context where the tool reports
  it; toolchain calls, their exit status and duration from a wrapper in front
  of every compiler and interpreter; wall time; the verdict on the final
  program. *First accepted* is the first toolchain call that ended without a
  toolchain error.

## Record and page

- **Record**: `benchmarks/ai_eval/pilot/results/<pilot>.json`, with the
  agents' final programs beside it under `programs/`. It holds each prompt as
  handed over and the SHA-256 of every file an agent held, so the page is a
  function of the record alone. Transcripts are not tracked: they carry local
  paths.
- **Page**: a new `ai_eval` set in `DOCS/WEB-3`'s pipeline -
  `benchmarks/generate_content.py` draws its tables and figures,
  `render_snippet_docs.py` renders its masters, and it ships in *Go deeper*
  beside the benchmarks. It is excluded from both for-ai bundles, so no agent
  reads results about itself.
- **Summary**: a section with the stable id `summary`, its sentences generated
  from the record, each carrying n, the agents, the models and the date.

## Constraints

- A pilot record is published as a pilot, never as the study's result.
- No task, prompt or checker changes after a recorded run. A defect found in
  one is reported in the record, and its fix waits for `DOCS/AIEVAL-2`.
- No sentence goes beyond the record. A comparison names its n.
- Tell `buchar-lang`'s maintainer what landed, with the commit and the page's
  address; do not edit `buchar-lang`.

## Validation

`evaluate.py --self-test`, including every reference program through its
toolchain; `generate_content.py --check`; `render_snippet_docs.py --check`;
`render_html_docs.py --check`; `shipped_docs.py --list`; the web export; and
`validate_agent_docs.py`.
