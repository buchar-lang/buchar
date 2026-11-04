<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/ARC-FIX-2 - an array of strings returned from a function is balanced

**Commit:** `b3cbe504` (2026-11-04)

A PASCALLI function returning `TPair = array[1..2] of string` over-released its
result. The entry named three suspects on the call path: the callee's result
copy, the caller's `note_owned_sret_result` registration, and
`impl_copy_aggregate`'s move. None of them was the cause. The caller allocates the
hidden destination, passes it, registers it and moves it out correctly. Both
defects were in the callee, and they were different defects with different owners.

## Filled whole: the destination was never initialised

`Pair := r` releases the destination's old leaves before it copies the new
ones in, as every assignment to an ARC-owning aggregate does. The destination
is the caller's fresh alloca, and `lower_subroutine_body` bound it as the
result slot without the zero-fill `ensure_slot` gives every ARC-owning local.
So the release read uninitialised stack. At `-O 2` that was garbage and the
program aborted with exit 3 before any output. At `-O 0` it was a stale pointer
left by an earlier frame, which `--heaptrc` reported as an over-release.

The result slot is now zero-filled at entry when its type transitively owns
ARC, exactly as a local is. That also makes a result the body never assigns
move out as nulls rather than as whatever the stack held. This is core
lowering, so the phase is class K.

## Filled by element: the element had no type

`Pair[1] := Concat('le', 'ft')` lowered to a bare `store.i64`. There was no
retain and no release of the old value, and the statement drain then freed the
string the result still pointed at. `r[1] := ...` on a local lowered correctly.
The difference was in semantics: inside `Pair`'s own body the access `Pair[1]`
was typed `error`, so the assignment's store had no string type to act on.

Two things combined. `resolve_types` is a postorder walk, and the Function
symbol's type is built by `hook_function_decl_type` on the declaration node,
which postorder reaches only after the body. While the body was typed, its own
function had no type. Separately, `resolve_array_access_type` read the element
type straight off the base symbol's declared type. For a function that is a
function type, not the result. Its sibling `set_type_and_category_from_symbol`
already maps a Function symbol to its result.

- `pascalli_sem.json` defers `FunctionDeclarationASTNode.IMPLEMENTATION` until
  after the node is processed (`deferChildFieldsUntilAfterProcess`), so the
  signature is typed before the body. BUCHAR defers its function bodies through
  the same core mechanism for the same reason.
- `resolve_array_access_type` maps a Function base to its result type, as its
  sibling does. Only PASCALLI uses the op.

The same untyped access had two more symptoms, both now fixed. `Pair[1] := 42`
into a `string` element was accepted and segfaulted at run time (SG1). Valid
reads in the body, `Length(Pair[2])` and `Concat(Pair[1], '!')`, were refused with
`string builtin requires a string argument`.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp`: `lower_subroutine_body`
  zero-fills an ARC-owning hidden result destination. The comment in
  `impl_lower_array_access` that said semantics leaves the base at `error` now
  says what is still true.
- `src/compiler/sem/ops/sem_ops.cpp`: `impl_sem_resolve_array_access_type`
  takes a Function base's result type.
- `languages/pascalli/sem/pascalli_sem.json`: the deferred function body in
  `resolve_types`.
- `languages/pascalli/sem/src/package.cpp`, `passes.cpp`: the submitted Stable
  products.
- `tests/pascalli/cases/compile/func_string_array_result_balanced/`: new,
  `expect_heap_balance`. Both fillings, with arguments and without, the
  parameterless call through a function variable (the hidden-destination arm
  `BUCLE/ARC-FIX-1` added unexercised), an element written twice, a whole
  assignment over a written element, element reads in the body, a result never
  assigned, a value parameter, a routine's local, three times in a loop: 600
  allocations and 600 frees at `-O 0` and `-O 2`. The compiler before the
  change refuses it at its in-body reads.
- `tests/pascalli/cases/compile/function_result_element_integer_for_string_error/`:
  new, `expect_error`. `F[1] := 42` into a `string` element is a located type
  mismatch. The compiler before the change segfaulted on it.
- `expected.sem.txt` of 33 existing PASCALLI compile cases: 55 lines, each a
  function's own name or `F[i]` inside its body moving from `t0` (`error`) to its
  real type. Nothing else in any table moved, and no stdout, BIR, LLVM or heap
  observation moved in any case.
- `docs/todo.md`: this phase removed; the defect below added.
- `docs/references/development/logs/bucle-arc-fix-2.md`: this record.

## Generated files regenerated

- `bucle gen` for PASCALLI, BUCHAR and BUBAS with the Stable generator before
  any diagnosis, then PASCALLI again with the Dev generator after the JSON
  change. Submitted with `bucle submit --language pascalli --what all`, which
  changed only the two semantic products above.
- `out/docs/phase_index.md`, with `python tests/docs/generate_phase_index.py`.

## Validated

- Both builds were older than the `BUCLE/PARSER-3` merge, so Stable was built,
  all three languages generated with it, and Dev built before anything was
  diagnosed. The defect reproduced on that Stable compiler exactly as the entry
  described.
- Dev and Stable builds after the change: passed, warning-free.
- `test.py idempotence --build dev` for PASCALLI, BUCHAR and BUBAS: OK.
- Complete `--strategy parity --build dev`: PASCALLI compile (`--deep`) 276
  passed; PASCALLI frontend 83; BUBAS frontend 32; BUBAS compile 147; BUCHAR
  frontend 203; BUCHAR compile 1812. No failure.
- PASCALLI compile `--strategy parity --build stable`: 276 passed.
- Each shape alone (element fill and whole fill, with arguments and without)
  under `bucle run --heaptrc` at `-O 0` and `-O 2`: balanced, with no
  over-release and exit 0 from the shell. `q := p` between two locals stays
  balanced.

## Remaining risk

- **`F[i]` outside F's body is not lowered.** In the main block,
  `s := Pair[2]` for a parameterless `Pair` is accepted by semantics and fails
  at `IR verification failed`, because `impl_lower_array_access` has a result
  slot only inside F and stores a constant 0 elsewhere. It failed the same way
  before this phase, and the access is now typed as the element where it was
  `error`. Whether it should mean "call, then index" or be refused is a
  language question, recorded as its own phase.
- **A function variable is not yet a value argument.** `Show(h)`, with
  `h: function: TPair`, is refused as `'function' cannot be passed as 'array'`,
  so the case binds `p := h` instead. That is the defect
  `PASCALLI/SEM-FIX-2` owns.
