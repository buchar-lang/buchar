<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/UNIT-FAIL-1 - a failing imported unit leaves no object of its program behind

**Commit:** `869ee2a6` (2026-10-13)

When an imported module failed in its own pipeline - a semantic or
block-integrity error in `geo.bu` - an `--emit exe` build exited 4 but first
printed `wrote <output-dir>/main.obj`, having emitted the importer's object
anyway. Same in both modes. The harness keeps that line in an error golden and
each mode writes to its own directory, so a compile-error case whose diagnostic
came from an imported module's own passes could not pass parity, and such a
module was tested by compiling it directly (`t1203`, `t1196`). Found by
`BUCHAR/2-2`. Gate: none.

## Cause

`run_compile_impl`'s program build runs main first, because its
`ModuleResolutionPass` is what names the units, and main's pipeline emitted its
object on the spot. The units followed, each emitting - or, under
`--unit-cache-dir`, restoring - its own object as it compiled. A unit failing
afterwards could change the exit code but not take back what was already
written. The pre-fix compiler on the new case shows the defect is wider than the
importer: it writes `main.obj` and the clean sibling `scale.obj` before `geo.bu`
reports.

## Fix

In `src/cli/cmd/compile_engine.cpp`, a program build writes no object until
every module of the program has compiled.

* **`PendingProgramObject`** holds what one object needs: the compiled
  `InMemoryModule`, or a unit-cache hit's entry object, plus a cache miss's key
  and its own runtime requirements for publication.
* **`compile_program_module`** compiles main or a unit into memory - the
  `InMemoryModule` route `bucle run` already used - and merges its runtime
  requirements into the program union as before.
* **`probe_cached_unit_object`** (was `restore_cached_unit_object`) records a
  hit instead of copying it into the output directory.
* **`write_program_objects`** runs only once nothing failed: it restores each
  hit, emits each module through `optimizeAndEmit`, and publishes each miss
  after its object exists, in compile order. It replaces
  `compile_and_publish_unit_object`.

Both the hardcoded and the dynamic program paths use the same helpers, so the
two modes stay identical. Successful builds print the same `wrote` lines in the
same order. The in-memory (`bucle run`) path is unchanged: it never wrote
objects. `--emit obj|ll|bc|bir` compile one file and never compile its units,
so they are untouched. `docs/cli/compile.md` states the contract.

## Coverage

* **`t1265_module_own_pass_error_importer`**: `main.bu` imports `scale`, which
  compiles, and `geo`, which fails its own semantic pass. Golden recorded
  under parity; the diagnostic is `geo.bu`'s own, located there. The unrebuilt
  Stable compiler fails it with both `wrote main.obj` and `wrote scale.obj`.
* By hand, both modes, with and without `--unit-cache-dir`: the reproduction
  in `local/playground/buchar/2-2/modsem/` and `t1265` exit 4 with an empty
  output directory and publish nothing to a cold cache. With `scale` already
  cached, the hit is not restored on failure. A cold and a warm successful
  three-module build both link and print `6`.

## Validation

Regenerated all three languages; Dev built warning-free. The compile engine
serves every language's program build, so every suite ran under
`--strategy parity` on Dev: BUCHAR compile 1358/1358, BUCHAR frontend 201/201,
PASCALLI compile 271/271, PASCALLI frontend 79/79, BUBAS compile 145/145, BUBAS
frontend 30/30. PASCALLI's two `no expected.error.txt` skip notes
(`fixed_string_bad_capacity`, `fixed_string_literal_overflow`) appear
identically on the pre-fix compiler. Stable built warning-free and passes
`t1265` under parity. Documentation validator clean.
