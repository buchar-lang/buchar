<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-58 - a `for` source and a default parameter retain what they borrow

**Commit:** `60d8efc1` (2026-10-10)

`var y: string = "abcdefgh"; for c in y: y = "--------"; ::` printed reused
memory after the first iteration: the loop read `y`'s handle without retaining
it, and the body's assignment released the payload the loop still read. A
default parameter borrowed the same way, so a callee that reassigned the
global it was passed freed its own argument, and `f(ref x, x)` with
`s += "zz"` in `f` showed the append through the plain parameter. Found by
`BUCHAR/6-9`.

## Decision

DG-1-58-A and DG-1-58-B, resolved by the maintainer at this phase's gate and
recorded in `docs/languages/buchar/design_visions_and_plans.md`, *Borrows that
hold a reference*: a borrow retains (A), for every top-level ARC kind (B). A
`record` or `tuple` parameter's leaves stay borrowed; `1-63` owns them.

## The defect, wider than recorded

The entry named `string`. Probing found the same read of freed memory for a
`list` source reassigned in its loop, and for a default `string` or `list`
parameter whose global the callee reassigned. The `for` arm loads a source's
handle once for every collection kind, and the prologue bound every default
parameter to the caller's handle, so neither was string-specific.

## The repair

- **`for`.** `impl_buchar_lower_for_in` retains a borrowed source of an
  ARC-owning type once the handle is loaded, records it in the new
  `Context::heldLoopSources`, and releases it in the loop's exit block, which
  the header's fall-through and `break` both reach. An rvalue source is left
  alone: the statement frame owns it.
- **`return`.** `impl_buchar_lower_return` releases every held source, innermost
  first, before each `ret`, after the returned value is computed and copied.
  BUCHAR has no labelled `break`, so `return` is the only exit past more than
  one loop.
- **Default parameters.** `impl_buchar_lower_def_fn` retains a default
  parameter of an ARC-owning type in the prologue and adds it to core's
  `ownedValueParams`, whose scope-exit walk already releases core's own
  value-string parameters on every path. A `ref` parameter's type is a
  `Reference` and is not selected. The function saves, clears and restores
  `ownedValueParams` and `heldLoopSources` with its slot map.

The change is Tier C in BUCHAR's handwritten lowering, which both pipelines
call, so dynamic and hardcoded agree by construction. Core is untouched.

## Files changed

- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/context.hpp` -
  `heldLoopSources`.
- `languages/buchar/lowering/src/lower_ops.cpp` - the `for` retain and release,
  the `return` release, the parameter retain.
- `tests/buchar/cases/compile/t1218_borrow_holds_reference/` - new: `main.bu`,
  `expected.stdout.txt`, `expect_heap_balance`.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-58-A and -B.
- `docs/todo.md` - `1-58` removed from the queue, class L and the wave table;
  the two findings that cited it rewritten as constraints; `1-61`, `1-62` and
  `1-63` added.
- `docs/references/development/logs/buchar-1-58.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build;
no tracked product changed. `out/docs/phase_index.md`.

## Validated

- Before the repair, on Stable: `t1218` segfaults; the reproductions print
  reused memory - the `string` and `list` loops, and a default `string`, `list`
  and `record` parameter whose global the callee reassigns.
- After it, Dev, hardcoded and dynamic, `-O 0` and `-O 2`, under `--heaptrc`:
  every reproduction prints the expected values and is balanced, and
  `f(ref x, x)` prints `xy` for the plain parameter.
- `t1218` covers `string`, `list`, `set`, `assoc` and `dynarray` sources,
  `break` and `continue`, a `return` out of two held loops, a parameter whose
  global is reassigned, an append through `ref`, a returned parameter, an rvalue
  argument and recursion; it passed its parity-gated golden update.
- `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  1295 passed, 0 failed.
- Dev and Stable rebuilt without warnings;
  `test.py run buchar compile --strategy parity --jobs auto --build stable`:
  1295 passed, 0 failed.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- Cost: one non-atomic increment and decrement per `for` over a named
  collection, and per ARC parameter per call. No benchmark was timed: the
  cross-language benchmarks pass ARC parameters per table, not per element.
- A `record` or `tuple` parameter's ARC leaves are still borrowed unretained
  (`1-63`), so a count of 1 is not yet a uniqueness proof for such a leaf.
- Two adjacent defects predate this phase and are recorded, not fixed:
  `return` out of a `for` over an rvalue collection leaks it (`1-61`), and
  `return e` of a `for` element over-releases (`1-62`). `t1218` returns through
  a local for that reason.
- PASCALLI and BUBAS suites were not run: the change is in BUCHAR's own
  lowering, which neither links.
- `t1218` is the number the maintainer assigned at review, leaving `t1212` and
  `t1214`-`t1217` free; a parallel BUCHAR branch may still need renumbering at
  merge.
- Reproductions: `local/playground/buchar/1-58/` (untracked).
