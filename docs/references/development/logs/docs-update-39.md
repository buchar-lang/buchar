<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-39 - The agent policy states rules, its contracts carry detail

**Commit:** `a9dac21b` (2026-11-04)

`AGENTS.md` and its two mirrors are read whole by every agent session. The
policy now states each rule once, in the imperative, and the rationale, gate
history and layer detail it had accumulated moved verbatim into the contract
each rule already linked. A layer-to-contract index under *Fast session
bootstrap* names where that detail lives. Every prohibition, section heading
and validator marker is kept, so no rule left the always-read file; the policy
fell from 30,574 to 24,664 bytes. Approved as option A, an agent-neutral split,
over a Claude-only path-scoped rules split, which would have broken the
byte-identical mirrors and served one agent of three.

## Files changed

- `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`: LA4 reduced to its boundary, include
  allowlist and gate; P5 to its ownership rule and the `F.blocks.empty()` guard;
  LA7 to the offline rule and the master workflow. The three statements that
  cut CLIs are hardcoded-only are one, in *Dynamic and hardcoded parity*; the
  three completion statements are one, in *Work tracking and completion*, and
  *Completion criteria* is folded into it; the protected CLI command names
  joined the CLI validation obligation. The phase code is stated as the
  maintainer's, carried by the branch. Preset history and the guard-clause and
  portability preferences were dropped.
- `docs/references/development/engineering_constraints.md`: received LA4's
  BUCLE-owned header set, the language-private and public provider header
  categories with their rationale, core's fragment-linking ownership, and the
  C++ fragment's ABI and reach.
- `docs/references/architecture/parity_and_validation.md`: received P5 in full
  with its history. Its parity table still prescribed internal linkage for unit
  runtime helpers, which P5 retired; the row now states P5.
- `docs/references/development/agent_session_bootstrap_router.md`: reads
  `docs/todo.md` before any code change, as the policy and the work tracking
  contract already required, and defines the `dynamic` strategy, so the
  router's *Validation routes* is the one home of the strategy list.
- `docs/references/development/work_tracking_contract.md`: DT8 and *Working a
  phase* state that the maintainer assigns a code with the branch and the index
  confirms it.
- `docs/todo.md`: queued `UPDATE-39` and removed its entry on completion.
- `docs/references/development/logs/docs-update-39.md`: this completion record.

## Generated files regenerated

- `out/docs/phase_index.md`, with `python tests/docs/generate_phase_index.py`.
  The index is untracked. No language products require regeneration.

## Validated

- `python tests/docs/validate_agent_docs.py`: passed, including mirror
  identity, required sections and every critical rule marker.
- `git diff --check`: passed.
- No compiler build or harness run: the change is documentation only.

## Remaining risk

- A rule's detail is now one read away. An agent that skips the contract the
  index names for its layer works from the one-line statement alone; every
  prohibition stays in the policy so that no omission is a safety omission.
- The saving is smaller than the 2.7k-token estimate presented at the gate:
  the Git and safety items were kept verbatim, and the layer index adds text.
