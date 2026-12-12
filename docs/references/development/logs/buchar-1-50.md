<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-50 - a quantity is declared only inside a `using` block

**Commit:** `6f1269f2` (2026-10-09)

Second of the three phases under DG-1-50-A. A binding whose type holds a
quantity, declared outside a `using <system>:` block, is now a source-located
semantic error at its name, in both modes:

```text
error: 'd' is a quantity, and a quantity is defined only inside a
'using <system>:' block
```

A binding whose type carries a quantity inside it - a collection, a tuple, a
record, a reference - reads *'v' holds a quantity* instead. `def` signatures,
record types, function types and `expr` stay legal: none of them is a binding.
The all-paths return check now sees a `return` inside a body-level `using`
block. Specification: `buchar-1-50.spec.md`.

## What changed

- **`hook_buchar_require_quantity_in_using`** (`json_hooks.cpp`), the last
  `resolve_types` rule (`quantity_binding_in_using`) for `let`, `var`,
  grouped, tuple-unpack and `for` nodes, so it reads each binding's settled
  type, symbolic calls included. It walks the type through `params`,
  `fieldTypes`, `elementType` and `pointeeType` and stops at a function, a
  procedure or an `expr`. Declared in `json_hooks.hpp`, registered in
  `registerBucharSemExtensions`.
- **Location is the declaration's scope chain** up to its own Routine scope: a
  `ScopeKind::Using` ancestor means inside. Stopping at the frame keeps a
  program-level block from covering a `def` body, which matters only in
  principle since a `def` cannot be declared inside `using`.
- **`buchar_stmt_always_returns`** treats `UsingDeclASTNode` like `with`: its
  body runs once, in sequence, so a `return` inside it counts.
- **Semantic JSON** gained the one rule; `passes.cpp` and `package.cpp` were
  regenerated and submitted, and nothing else among the 66 promoted files
  changed.
- **Language guide** - `ai086` and the shared preamble of `ai146`-`ai149` bind
  their quantities inside `using SI:`. "Using scope and source unit" gained the
  `t1192` refusal and the `t1191` signature-and-body snippet.
- **DG-1-50-A** records the scope decision below.

## Decisions and deviations

- **The rule covers every binding that holds a quantity**, not only a scalar
  one. Decided by the maintainer at this phase's gate after a survey: outside
  `using`, `vector`, `matrix`, `array`, `dynarray`, `list`, `tuple` and record
  bindings of quantities all compiled and printed in whatever unit the last
  import gave the dimension name. Unpack targets and loop variables are
  bindings too and are included.
- **Not `activeDimSystemStack`.** The specification's outline tested that stack
  for emptiness. It is pushed by `collect_decls` and never popped, so after the
  first `using` in a file it is never empty again and the test would have
  accepted every later binding. The scope chain is the rule's "by location"
  read directly.
- **The module case is compiled directly** (`t1196`, as `t522` does). An error
  inside an imported module's body is raised by the dependency compile, after
  the importer's `main.obj` is written, so its compile log carries a per-mode
  output path and the parity gate cannot compare the two modes. That is true of
  any semantic error in a module body (a plain type mismatch behaves the same)
  and predates this phase. The import path was verified by hand on both modes.

## Cases

Numbered from `t1191`, not the specification's `t1188`: `BUCHAR/1-53`, run in
parallel, merged `t1188`-`t1190` first, so these were shifted up by three
before this phase was merged.

Positive `t1191`. Compile errors, one shape each: `t1192` program-level `let`
(also the guide's refusal, and the straight-line top-level position of
`t1163`-`t1166`, `t1168`, `t1169`), `t1193` program-level `var` with SI and CGS
both imported, `t1194` `def`-body binding, `t1195` inferred dimensionless ratio,
`t1196` module top level (exported, private, inferred, and a module `def` body),
`t1197` a read after `using` closed (still *unknown identifier*), `t1198` every
holder kind, `t1199` unpack targets and a loop variable.

Migrated, each binding moved into a `using` block:

- `t849`, `t1163`-`t1166`, `t1168`, `t1169`, `t1173` - stdout goldens
  unchanged. The six-position cases read the quantity inside one top-level block
  holding the straight-line, `if`, `for` and nested-`using` positions, and
  inside a `using` in the frame; their output is byte-identical.
- `t851`, `t1161`, `ai147`-`ai149` - error goldens changed by position only
  (line and column), every message identical.
- `ai086`, `ai146` - frontend cases, parse-only, no golden.

## Findings

- **A module body's semantic error is reported after the importer is
  emitted.** See the module case above; no harness case can pin one through the
  parity gate today.
- **`activeDimSystemStack` and `usingInventoryStack` are never popped.** The
  `using` inventory of a later block therefore still holds the quantities of
  every earlier one. Nothing here depends on it; lowering's unit-conversion
  reads `back()`, the last system pushed in the file.

## Files changed

- `languages/buchar/sem/buchar_sem.json`, `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`
- Submitted: `languages/buchar/sem/src/passes.cpp`, `languages/buchar/sem/src/package.cpp`
- Cases: `t1191`-`t1199` (new); `t849`, `t851`, `t1161`, `t1163`-`t1166`,
  `t1168`, `t1169`, `t1173`, `ai086`, `ai146`-`ai149`
- Docs: `buchar_ai_guide_master.md` and the regenerated `buchar_ai_guide.md`,
  `design_visions_and_plans.md` (DG-1-50-A), `todo.md`, this log, and the
  specification moved here from `docs/references/phases/`

## Validation

- Regenerated all three languages and built Dev before the first diagnosis;
  baseline Dev suite before any change: BUCHAR compile 1268/1268, frontend
  201/201 (hardcoded).
- `cmake --build --preset build-llvm-mingw-release-dev` and, after
  `bucle submit --language buchar --what all`,
  `cmake --build --preset build-llvm-mingw-release-stable`: clean. Stable
  `bucle` and the cut `buchar` CLI both report the new diagnostic.
- `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  1277 passed, 0 failed (1268 plus the nine new cases). Before migration the
  hardcoded run failed exactly the ten cases the specification listed.
- `test.py run buchar frontend --strategy parity --build dev`: 201/201.
- `test.py idempotence --language buchar --build dev`: idempotent; all 66
  indexed files match the Stable tree.
- Goldens written with `test.py update` (parity-gated): `--write-missing` for
  `t1191`-`t1199`, `--force` for the five moved error goldens, each diff read.
- `tests/examples/check_examples.py --build dev`: all 56 examples compile and
  run; no tracked result file changed.
- Every module under `languages/buchar/stdlib/` (23) compiled directly: none
  trips the rule.
- `render_snippet_docs.py` regenerated the guide; `validate_agent_docs.py` OK;
  `git diff --check` clean.

## Remaining risk

- Refusals print in typing order, not source order: `def` bodies are typed
  after the main walk, so a binding in a body is reported after program-level
  ones that follow it.
- The module-body reporting order above is unchanged.
