<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/AIEVAL-TRANSFER - the agent evaluation leaves this repository

Specification of a closed phase; its log is beside it.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, decided by the maintainer on 2026-10-22.** The agent
evaluation is a study of BUCHAR, not part of developing it, so it moves to a
private repository, `buchar-aieval`, beside the canonical checkout, and its
results reach the website through an export `buchar-lang` imports. Gate
DG-AIEVAL-TRANSFER-A is resolved in `docs/visions.md`.

## What stays here

- The for-ai files - essentials, index, reference, anthology - their renderer,
  their checks and their gates: they ship in the installer and every user's
  agent reads them.
- The pilot's and 1B's gates in `docs/visions.md`, each noting where the study
  now lives, and the logs of `DOCS/AIEVAL-1` and `DOCS/AIEVAL-1B`: they record
  this repository's commits (DT5).
- The defects the study found, as `docs/todo.md` entries.

## What leaves

- `tests/ai_eval/`, `benchmarks/ai_eval/`, the pilot page and its master, the
  `DOCS/AIEVAL-2` specification and its queue entry and gates.
- Every hook `DOCS/AIEVAL-1` added to shared code: the agent-evaluation
  content in `benchmarks/generate_content.py`, the `ai_eval` benchmark set
  and the copied record in `tests/docs/shipped_docs.py`, its exclusions and
  titles in `tests/docs/render_html_docs.py`, its link exception in
  `tests/docs/check_doc_closure.py`, its export comparison in
  `tests/packaging/check_release_current.py`, the Octave and Wolfram fences in
  `tests/docs/render_snippet_docs.py`, and its lines in
  `tests/packaging/image_baseline.txt`.

## The links afterwards

- **This repository to the study:** none in code. A document names
  `buchar-aieval` only as a sibling of the canonical checkout.
- **The study to this repository:** an installed image, passed as an
  argument, never this tree.
- **The study to the website (DG-AIEVAL-TRANSFER-A, X1):** `buchar-aieval`
  writes a verified export, a folder with a `manifest.json` of hashes, and
  `buchar-lang` imports it as it imports this repository's export.
- **History:** `OTHER/IP-1`'s withhold list gains the paths that left.
