<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-9 - the For AI page, a split bundle, and a kept agent evaluation

**Commit:** `362de299` (2026-10-14)

The image has shipped `docs/for-ai/` since `BUCLE/HELP-1`, and only the
folder's own `README.md` said what to do with it. This phase adds the shipped
page that does, splits the bundle so an agent can read the language as a
document, and turns the ad-hoc agent evaluation `DOCS/WEB-8` ran into a
maintained asset. Specified in `docs/references/phases/docs-learn.md`. Two
gates, resolved by the maintainer and recorded in `docs/visions.md`:
`DG-WEB-9-A` **A2** - the evaluation is kept internal and the page only
instructs; `DG-WEB-9-B` **B1** - the language and its examples are two files.

## What changed

- **The page.** `docs/languages/buchar/user/using_an_ai_agent.md`, generated
  from `authoring/using_an_ai_agent_master.md`: which for-ai files go where,
  what each holds, keeping them current, and what a reader still checks
  after the agent's program compiles. It joins the shipped set
  (`DG-INSTALL-1-H` amended, `shipped_docs.py`), the sidebar's *Start* group
  and the index, and is left out of the bundle: it is written for the person,
  and the agent already holds the `AGENTS.md` it shows.
- **`for-ai-file`**, a new `render_snippet_docs.py` directive, shows a file of
  `docs/authoring/for-ai/` byte for byte in a `~~~` fence (the file carries
  backtick fences of its own), so the page carries no second copy of
  `AGENTS.md`: an edit to the template makes the page stale under `--check`,
  which caught exactly that during the phase. Self-test controls: a file
  outside the set, a missing file, an unknown field, and a file holding a
  `~~~` line are refused.
- **The split.** `render_html_docs.py` `bundle_pages` partitions the bundle's
  pages; `build_bundle` builds either file. `buchar-for-ai.md` is the language
  alone, 317 KB against 1.66 MB; `buchar-examples-for-ai.md` (1.35 MB) carries
  the example and benchmark pages under `examples_bundle_header.md`. Two
  self-test assertions cover the partition. `check_rendered_image.py` checks
  code integrity in both files and requires both. `AGENTS.md`,
  `bundle_header.md` and `README.md` describe the second file; `index.md`
  needed no change, as every target it names is a language heading.
- **`tests/ai_eval/`**: four tasks (`primes`, `projectile`, `newton`,
  `word_count`), each a prompt fixing the output format and a checker that
  computes its own reference - an RK4 trajectory for the projectile - and
  checks the asked-for construct in the source; `preamble.md`; `README.md`,
  the protocol; and `evaluate.py` - `prepare`, `check`, `record`,
  `--self-test` - which calls no model. `prepare` refuses a folder inside the
  repository or below any `AGENTS.md`/`CLAUDE.md`, and refuses a for-ai set
  whose version differs from the compiler's.
- `image_baseline.txt` gains the three new paths; the tooling reference, the
  shipped-documentation pipeline page and the campaign spec are updated.

## Decisions taken without a gate

- **The page's name and place.** *Using BUCHAR with an AI coding agent*, in
  *Start*. `DOCS/WEB-10` regroups the sidebar and may move it to a *For AI*
  group.
- **Records are kept per release and model**,
  `records/<release>/<model>.json`, rather than overwritten per model as a
  benchmark's are, so a release can be compared with the last without Git.
- **Verdicts are the checker's, attempts and tokens the agent's.** The record
  marks which is which; isolation (`fresh-session` or `subagent`) and the
  SHA-256 of every for-ai file are part of its provenance.

## Measured

Four fresh `claude-opus-5-5` subagents, each confined to a folder `prepare`
made from an image staged from this tree (no examples bundle): **all four
compiled on the first attempt and pass their checkers**, reading 11k-17k
tokens each. Recorded in `tests/ai_eval/records/0.1.0/claude-opus-5-5.json`
as `subagent` isolation from a dirty tree - a development measurement, not
the release record the protocol asks for.

Two findings on the way:

- **A build tree's `buchar.exe` resolves the standard library through the
  repository's working directory.** Compiled from an isolated folder, its
  imports resolve to nothing, and the program fails with
  `'fmt_fixed' is not callable` rather than a missing-module diagnostic. The
  protocol requires an image for that reason; the misleading diagnostic is
  not this phase's to fix.
- **The language bundle never names `io.text.format`.** The Newton agent
  formatted its root by hand because no page in `buchar-for-ai.md` says how to
  print a float to a chosen precision; `fmt_fixed` occurs 366 times in the
  examples bundle and nowhere in the language one. Before the split the
  examples carried it in the same file. `reference/text_formatting.md` exists
  and is not in the shipped set.

## Validated

- `render_snippet_docs.py --check` and `--self-test`;
  `test_render_snippet_docs.py`, 4 tests.
- `render_html_docs.py --self-test`, 43 assertions; the full render, 206
  files; `--check`, 202 pages.
- `check_doc_closure.py` (82 pages) and `--self-test`;
  `check_shipped_commands.py`; `scan_doc_constructs.py`;
  `check_rendered_image.py --stage`, 86 pages.
- An image staged with `cmake --install` to `out/install-web9/0.1.0`:
  `check_install_image.py`, 15 checks, the path set matching the baseline at
  864 files.
- `evaluate.py --self-test`; `prepare`, `check` and `record` end to end.
- `validate_agent_docs.py`: passes once `DOCS/WEB-8`'s own log is synced to
  its commit, which is that phase's pending hash record and was left
  untouched here; `check_license_headers.py`;
  `check_reproducible_paths.py --tracked`; `git diff --check`.
- No compiler source changed; no harness suite was run.

## Remaining risk

- The page shows `{{VERSION}}` in its Markdown copy and the release number in
  its HTML: the HTML template's filler substitutes placeholders inside page
  content too. The prose is written to be true of both.
- The language bundle teaches no formatted output (above). Shipping
  `text_formatting.md` - and `plotting.md`, once the conditions
  `DG-INSTALL-1-H` deferred it on are met - is an amendment of that gate for
  a later phase.
- The release record of the evaluation is still owed: a `fresh-session` run
  from a clean tree.
