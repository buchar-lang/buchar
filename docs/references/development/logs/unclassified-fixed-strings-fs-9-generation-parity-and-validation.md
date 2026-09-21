<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Fixed strings FS-9 — Generation, parity, and validation (test completion)

**Commit:** (pending)

**Summary:**

Closed the FS-9 validation phase. Verified the existing fixed-string suite
(t198–t235) against every FS-9 coverage point — capacity boundaries, aliases,
empty/default values, literals, cross-capacity copies, ARC conversions, all
overflow paths, mutation, records, arrays, globals, immutable borrows, returns,
stack-limit errors, and mixed ARC/fixed builtins — and found three genuine gaps,
each filled with one focused case. No compiler/generator change was required; the
substrate (FS-1…FS-7) was already complete.

**Changes (test fixtures only):**

- **t236_fixed_string_capacity_boundary** (stdout) — the *positive* boundary side
  (t199–t202 only cover the error side): exact-fit `string[3]`, minimum
  `string[1]`, empty min-capacity, and shrink + exact-fill reassignment within
  capacity. Proves the inclusive upper boundary (terminator in the extra N+1 byte).
- **t237_fixed_string_overflow_dest_unmodified** (`expect_runtime_error`) — FS-9's
  explicit "prove runtime overflow leaves the destination unmodified": prints the
  destination (`abc`) before an overflowing ARC→fixed reassignment; the golden is
  `abc` followed by the capacity diagnostic, observable because
  `emitFixedStringCapacityCheck` branches to the `printf`+`exit(1)` path *before*
  the `memcpy`/length-store, so the destination is never partially written.
- **t238_fixed_string_mixed_builtins_symmetry** (stdout) — mixed ARC/fixed builtins
  beyond t223: `==`/`!=` operand-order symmetry across representations, a
  fixed-string as the `pos` *needle*, `concat` with the fixed operand on either
  side, and empty-fixed builtin edges.

**Generated files regenerated:** No. No op/contract/JSON change; goldens authored
via `run_compile.py --write-golden` (sourced from the actual compiler, so
dynamic == hardcoded by construction).

**Validated:** Full `python tests/buchar/harness/run_compile.py` → `OK` (all cases,
both modes); the three new cases each pass hardcoded == dynamic against their
goldens. No existing golden was altered.

**Remaining risk / follow-up:** None for these cases. PASCALLI fixed-string
surfacing remains deferred as `PASCALLI/L12` (formerly FS-8).
