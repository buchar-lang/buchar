<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/HARN-15 - The licence checker refuses the `run_serial` case marker

**Commit:** `aad43381` (2026-11-26)

**Kind:** fix

**Features:** none

`python tests/docs/check_license_headers.py` failed on a clean tree with two
findings, both for one file:
`tests/buchar/cases/compile/t1429_fs_rename_listdir/run_serial` carried no
`SPDX-FileCopyrightText:` and no `SPDX-License-Identifier:` line. The file is
the empty case marker `OTHER/HARN-14` introduced to route a case into the
harness's serial lane. The checker exempts case markers under `tests/` as
golden, but names each one in `GOLDEN_MARKERS` on purpose, so that a marker it
has never seen stops the check rather than passing it. `run_serial` was added
to the harness without being added to that list.

The fix names `run_serial` in `GOLDEN_MARKERS`. The rule itself is unchanged: an
unknown marker still fails the check. A header in the marker was not an option:
the marker is zero bytes, and the corpus it belongs to is covered by
`tests/LICENSE`, like the other markers.

The queue entry said the checker exits 2. It exited 1, its exit code for header
findings. The finding was the one the entry described.

## Files changed

- `tests/docs/check_license_headers.py`: `run_serial` in `GOLDEN_MARKERS`.
- `docs/todo.md`: the queue entry, removed on completion.
- `docs/references/development/logs/other-harn-15.md`: this completion record.

## Generated files regenerated

- `out/docs/phase_index.md`, using `python tests/docs/generate_phase_index.py`.

## Validated

- `python tests/docs/check_license_headers.py`: exit 1 with the two
  `run_serial` findings before the change. Exit 0 after it: 6177 files carry
  their header, and 6614 are exempt by category (golden 5619).
- `python tests/docs/validate_agent_docs.py`: passed.
- `git diff --check`: passed.
- No build or harness run: the checker is not part of the build, the harness or
  any self-test, and nothing else changed.

## Remaining risk

- A future case marker added to a harness adapter must also be named in
  `GOLDEN_MARKERS`, or this check fails again. That is the checker's intended
  behaviour, not a defect.
