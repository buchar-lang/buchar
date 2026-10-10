<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/PROF-1 - the sampling profiler keeps a sample whose leaf no module owns

**Commit:** `5c3ddb4b` (2026-10-10)

`sample_profile.py` on the Chudnovsky benchmark could end in `IndexError:
tuple index out of range` at `own[stack[0]]` in `summarise`, and print no
table. `frames()` folds each run of unmapped addresses into one `<caller
lost>` and then strips every trailing one, so a sample whose whole walk was
unmapped - its leaf included - became an empty stack. The strip now stops at
one frame: `while len(names) > 1 and names[-1] == LOST`. That sample counts as
self time under `<caller lost>`, in the self and inclusive tables, and adds no
edge. The `frames()` docstring says so. Every stack with a mapped frame names
the same frames as before.

The crash depends on where samples land, so it is intermittent. Of the
`BUCHAR/6-4` binaries under `local/tmp/6-4/`, `base/pi.exe` crashed the
unfixed script on both of two runs at `100000 3`, `stable` and `new` on one of
two, `exp1` on neither of two and `dev` on none of three. The `<caller lost>`
self row the fix leaves is about 0.4% of samples on these binaries.

## Files changed

- `src/scripts/windows/profiling/sample_profile.py` - `frames()` keeps a lone
  `<caller lost>`, and its docstring says why.
- `docs/todo.md` - `OTHER/PROF-1` removed; the wave-1 B cell and the profiler
  bullet now name `OTHER/PROF-2` alone.
- `docs/references/development/logs/other-prof-1.md` - this log.

## Generated files regenerated

`out/docs/phase_index.md` by `generate_phase_index.py`. No compiler, generator
or language input changed.

## Validated

- `frames()` and `summarise` against a stubbed `name_of`: an all-unmapped walk
  gives `("<caller lost>",)` where it gave `()`; `summarise` over it returns
  the self, inclusive and edge counters without raising. Walks with a mapped
  leaf or a mapped caller give the same tuples as before.
- The unfixed script, run from a copy at the same depth under `local/tmp/`,
  reproduced the `IndexError` on `local/tmp/6-4/base/pi.exe`, `stable/pi.exe`
  and `new/pi.exe` at `100000 3`. The fixed script on `base` twice, `stable`
  and `new`, with `--json`: exit 0, all three tables printed, no traceback.
- `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- **A `<caller lost>` self row now appears**, where before any such sample
  crashed the report. It means the leaf was in code no
  module owns; this phase did not establish which code that is. The script's
  header does not yet describe that row.
- **The crash is intermittent**, so the end-to-end runs show that it is gone
  only on these binaries. The stub check covers the empty-stack input
  directly.
