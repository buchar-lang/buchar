<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-100 - a module's top-level initialiser skipped implicit widening

**Commit:** `b6cfbc47` (2026-11-22)

**Kind:** fix

**Features:** buchar:data-types.character, buchar:data-types.numbers-convert-one-way

`module widen; let newline: string = chr(10);` crashed every importing
program, with an access violation and no diagnostic, when `newline` was first
read or, if it was never read, at exit. This was reported downstream as
`buchar-feedback/` report
`2026-11-20-pump-probe-module-let-char-to-string-crash` against 0.1.198 and
reproduced on Dev at `1b1801072`. The same declaration at a program's top
level was correct. Three more widenings failed at the same place:
`let b: bigint = 5;` crashed the same way, `let z: complex = 2;` read
`9.88131e-324+0i`, the integer's bits taken as a real, and a `float` global
set from a `uint64` past the largest `int` read `-9.22337e+18`, the bits
converted as signed. The last two also fail on the integration image 0.1.0
(build 1442), so they predate 1-96.

## What changed

A module's top-level declarations are lowered into `<module>_init` by
`GlobalValueLowerer::emit_init`, which has its own copy of the declaration
store. Semantics admitted the widening there, but the store did not perform
it: `<module>_init` held `store i64 10, ptr @...newline`, so a reader
dereferenced address `0xA` and `<module>_final` released it. The class-1 arm
(an ARC pointer: `string`, `bigint`, the collections) called
`copyin_arc_decl_value` directly. The class-0 arm (scalars, including
`complex`) stored the lowered value as it was. The declaration path's
`buchar_value_for_typed_store` widens to `bigint` and from `char` to `string`
before its copy-in, and to `complex` after it. That last step,
`impl_widen_to_complex`, also converts an unsigned 64-bit source into a
`float` (`BUCHAR/1-52`). `BUCHAR/1-96` added the `char`
widening there and to the other positions, but never reached this copy. Its
log named the risk.

Both arms now call the declaration path's helpers: class 1 calls
`buchar_value_for_typed_store` in place of `copyin_arc_decl_value`, and class 0
calls `buchar_widen_value_for_typed_store` before the unit scale and the store.
Ownership is unchanged. The widened string is a registered +1. A call source
moves it into the global, and a borrowed source (`let s: string = c;`) retains
it while the initialiser's statement frame drains the temporary. A widening
later added to those helpers reaches the module initialiser with no further
edit.

Surveyed and unchanged because they were already right: a module global of
`array[string, n]`, record or tuple type (class 3) filled from `chr(..)` or an
integer. Their element, constructor and aggregate helpers already widen.

## Coverage

- `t1470_module_global_widening`: a module whose top level widens a `char`
  into a `string` from a call and from another global, into a `var` that the
  importer then reassigns from a `char`, an integer into a `bigint`, an
  integer and a real into a `complex`, and a `uint64` past the largest `int`
  into a `float`. The importer reads every value, and a `def` of the module
  reads the strings. The case carries `expect_heap_balance`. Before the fix the
  same declarations crashed (exit 139) or printed the wrong numbers.

## Files changed

- **Language:** `languages/buchar/lowering/src/lower_ops.cpp`.
- **Tests:** the new case above.
- **Documentation:** `docs/languages/buchar/implementation_constraints.md`
  (the `char`-fills-`string` rule names the module initialiser's store path),
  the feature catalogue (the case added to the evidence of the two entries
  named above) and the BUCHAR `overview/implementation_status.md` rendered
  from it. `docs/todo.md` no longer lists this phase.

## Generated files regenerated

`bucle gen` ran for BUCHAR, PASCALLI and BUBAS before the phase's first Dev
build. No canonical JSON or grammar changed, so nothing was submitted.
`render_snippet_docs.py` rewrote the BUCHAR status page.
`out/docs/phase_index.md` and `out/docs/decision_index.md` were regenerated.

## Validated

- Dev and Stable builds: no warnings.
- BUCHAR compile suite under `parity` on Dev, complete: 1902 passed, 0 failed.
  The run predates the new case, which then passed alone under `parity` on Dev
  and on Stable.
- The golden was written by `test.py update ... --write-missing`, which is
  parity-gated.
- BUCHAR compile suite under `parity --deep` on Dev: 1881 passed, 22 failed.
  These are the 22 stale deep goldens `BUCLE/DEEP-GOLDENS-2` measured, with
  the same profile: every one on `expected.ll`, and `t1382` on `expected.bir`
  too. None of the 22 imports a module, and only the module lowerer calls
  `emit_all_inits`, so the changed path cannot reach them.
- `bucle run --heaptrc`, and `--emit exe --heaptrc` at `-O 0` and `-O 2`, of
  the case and of a wider probe: balanced, with no finding.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: passed.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`,
  `check_license_headers.py` and `git diff --check`: clean.
- Not run: the PASCALLI and BUBAS suites and the BUCHAR frontend suite. The
  phase changed one BUCHAR lowering file and no core file, grammar or JSON.

## Remaining risk

- **The module initialiser still has its own store.** It now calls the
  declaration path's helpers, so a widening added to them reaches it, but a
  pre-step added to the program's declaration path outside those helpers
  would not. No check enforces this.
- **The fix reaches beyond the queue entry.** The `complex` and `uint64`
  results were wrong before 1-96 and were not in the report. They have the
  same cause and are corrected by the same edit, so they are fixed and pinned
  here rather than queued.
- **The reproduction before the fix is from probes, not from the case.** The
  case's declarations were each run on the unfixed Dev build or on image
  0.1.0, but `t1470` itself never ran on a compiler without the fix.
