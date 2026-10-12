<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-4 - benchmark pages for BUCHAR's own benchmarks

Specification. Queue entry: `docs/todo.md`. Pipeline: `DOCS/WEB-3`.

## Why

`benchmarks/buchar/linear_solve/` measures BUCHAR against itself:

- iterative and direct solvers;
- `speed`, `accuracy` and `quality` modes;
- `--sizes`, an optional oneMKL lane, and `--json` rows.

Like the cross-language set, it has no recorded results and no page. It becomes
the second set, `buchar`, on `WEB-3`'s pipeline.

## Scope

- `run.py` gains `WEB-3`'s `--record`. Its provenance adds the provider and
  version for a lane that uses one.
- Figures from `generate_content.py`:
  - time against size per solver;
  - the residual each solver reaches;
  - the quality mode's comparison.

  The chart kinds are added to the writer only if F1 lacks them.
- One master per mode, or one for the benchmark, under
  `docs/languages/buchar/authoring/benchmarks/buchar/`.
- `check_release_current.py` covers the set.

## Gate DG-WEB-4-A - the oneMKL lane

| Option | Published | Trade-off |
| --- | --- | --- |
| K1 | In-tree solvers and the open-source SuperLU provider only | Every figure is reproducible by any reader |
| K2 | K1 and the oneMKL lane, marked optional, with the provider's name, version and licence, and how to enable it (`howto/enable_external_direct_solvers.md`) | Shows what the provider ABI is for. A reader needs Intel's library to reproduce it |
| K3 | Everything, unmarked | Simplest. It reads as though oneMKL ships, which it does not |

**Recommendation: K2.**

Depends on `DOCS/WEB-3`.
