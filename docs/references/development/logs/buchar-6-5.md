<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-5 - `dynarray` element accesses carry alias facts

**Commit:** `4e1cc8d9` (2026-10-12)

`6-3` hoists a loop's `dynarray` headers in lowering only when an allowlist
proves the body cannot change one, so a loop that calls a user function, or
reads a module global, still re-read the store pointer, the element size and
every extent after each element store. This phase gives the optimizer the facts
to do that hoisting itself: element accesses carry a type-based alias tag that
is disjoint from the header's, and handles carry `nonnull`, alignment and
dereferenceability.

## The gate

The maintainer resolved it before implementation as A1 + B1 + C1. The option
analysis is in `docs/languages/buchar/design_visions_and_plans.md` as DG-6-5-A,
-B and -C. The measurements behind it came from hand-annotating the optimized IR
of a `subtract` loop that calls a user function and re-running `opt -O2`:

| Facts added | Header reads left in the loop |
|---|---|
| none | all: `data`, `elemSize` and three extents, every iteration |
| element TBAA only | all but one extent |
| pointer facts only | all |
| both | none - two element loads and one store |
| TBAA + `dereferenceable_or_null` | every parameter's header |

Clang 22.1.8 tags an `int64_t` header field `long long`, the tag an `int`
element needs. An `enum`, `uint64_t` and a wrapping struct keep that tag.
`_BitInt(64)` has its own. Promoting a slot to a register keeps a load's
`nonnull`, as an assume, and drops `dereferenceable` and `align`.

## Core BIR (A1, C1's carrier)

- `Instr::access` (`MemAccess::Untyped`/`Typed`) on `Load`/`Store`. A typed
  access asserts the memory is only ever accessed as its own scalar type, or as
  bytes. `Builder::mark_typed_address(addr, ty)` is how a language says so:
  every later `load_ty`/`store_ty` through exactly that value at a scalar type
  of the same kind and width is stamped typed, whichever helper emits it. Core
  lowering (class K) is untouched.
- `PointerFacts` (`nonnull`, `dereferenceable`, `align`) on `Instr`, for a load
  or a call producing a pointer, and `Function::paramFacts` per parameter.
- `bir_to_llvm` realizes a typed access as clang's scalar TBAA tag for the same
  C type, under clang's root (`cTypeAliasName`: pointer, `double`, `float`,
  `long long`, `int`, `short`; `i8` and `i1` get none). The MDNodes are uniqued
  by content, so they are the very nodes an inlined fragment body carries. Load
  facts become `!nonnull` + `!noundef`, `!dereferenceable`, `!align`; call facts
  become call-site return attributes, which survive the fragment link that
  replaces a declaration; parameter facts become parameter attributes.
- The printer shows ` !typed`, ` !nonnull deref(N) align(A)` and
  `!argI(...)`; nothing is printed when nothing is stated. The verifier refuses
  an access class or facts on a shape the backend cannot realize, and a
  non-power-of-two alignment.

## The header (B1)

`struct BucharDynArray`'s `rank`, `cap`, `elemSize` and `shape[]` are
`dynarray_header_int`, a `_BitInt(64)`, with static assertions on its size and
alignment and on the 40-byte fixed header. Only `buchar_collections_rt.c`
defines the layout; the one place that takes the extents as an array copies them
as bytes. `-std=c17` accepts it without a warning.

## BUCHAR lowering

- `mark_typed_dynarray_element` registers a `dynarray` element of a plain
  integer or real type, in the variable-reached and field-reached subscript
  arms. Inline aggregates, `variant` payloads and handle elements stay
  untyped.
- `read_dynarray_handle`: a source read of a `dynarray` variable states the
  handle's facts and types the variable's own slot as a pointer, so an element
  store cannot clobber a global's handle. `load_dynarray_ptr` now materializes a
  module global's slot first, as the assignment arms already did.
- `dynarray_handle_facts`: `nonnull`, `align 8`, `40 + 8 * rank` bytes.
  `impl_buchar_lower_def_fn` puts them on every `dynarray` parameter, and
  `state_dynarray_origin_facts` on the call producing a declaration's value when
  it is a runtime constructor (`new`, `new_shaped`, `clone`, each of which traps
  rather than returning null) or a user `def`.

The facts rest on one invariant, now a standing constraint: a `dynarray` a
program can read is never null. A read before a declaration, of a global before
its definition included, is refused; record-field defaults allocate; an `own`
argument leaves the caller's array intact; no C runtime calls a user `def`.

## Measured

On a loop the 6-3 rule refuses (`subtract` calling a user function, 10^6
elements, 200 passes), the program is 1.37x faster than the same source built
by a compiler from this phase's base, `6458f412`: 0.261 s against 0.357 s, best
of five, identical output. With the header out of the loop LLVM also vectorizes
it, which `t1264`'s golden shows. Chudnovsky pi at 100 000 digits, interleaved
best of five: 0.506 s against 0.534 s, within this machine's noise, as expected
because 6-3 already hoists pi's measured loops.

## Files changed

- `include/bucle/compiler/bir/instruction.hpp`, `function.hpp`, `builder.hpp`,
  `src/compiler/bir/builder.cpp`, `printer.cpp`, `verifier.cpp` - the carrier.
- `src/compiler/lowering/bir_to_llvm.cpp` - TBAA tags, load metadata, call-site
  and parameter attributes.
- `languages/buchar/runtime/buchar_collections_rt.c` - the header retype.
- `languages/buchar/lowering/src/lower_ops.cpp` - typed elements, handle
  reads, parameter and origin facts.
- `tests/runtime/check_runtime_fragments.py` - check 11: every name
  `cTypeAliasName` returns, and its root, must be what the fragment compiler
  gives the C type, `_BitInt(64)` must stay distinct from `int64_t`, and the
  collections fragment must read its header as `_BitInt(64)`. Negative-tested by
  spelling `int64_t`'s tag `long`.
- `tests/buchar/cases/compile/t1263_dynarray_alias_facts/` - new,
  heap-balanced: typed stores read back by inlined `sum`/`maximum` kernels,
  `int32`/`int16`/`uint8`/`uint64` elements, rank 2, and loops over a global a
  callee grows and then replaces, each indexing past its entry extent. Equal at
  `-O0` to `-O3`.
- `tests/buchar/cases/compile/t1264_dynarray_alias_facts_bir/` - new, deep
  goldens: the BIR annotations and the hoisted, vectorized loop.
- Deep goldens of `t1185`, `t1208`, `t929`, `t931`, `t932`, `t933` - BIR and
  `ll` only, through `test.py update --deep --force`, parity-gated. Each was
  compared against a compiler built from `6458f412`: with annotations stripped
  the BIR differs from that baseline in no instruction, and what the old
  goldens also lacked is DG-1-58-A's retain and release of a borrowed
  parameter. `t1185`'s stale sem golden was left as it was.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-6-5-A, -B, -C.
- `docs/languages/buchar/implementation_constraints.md` - the typed-element
  promise, the never-null invariant, the header type.
- `docs/references/development/engineering_constraints.md` - typed-access
  names are a soundness contract.
- `docs/references/phases/deferred-until-first-release.md` - `9-2`'s
  measurement, re-taken against the base build.
- `docs/todo.md` - the `6-5` entry, its gate row and its class memberships
  removed; the program-target `shlb` drift recorded.
- `docs/references/development/logs/buchar-6-5.md` - this log.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build. No canonical
input or emitter changed, and `test.py idempotence --language buchar` confirms
all 66 indexed files match the Stable tree, so nothing was submitted.
`out/docs/phase_index.md`.

## Validated

- Dev and Stable built clean, no warnings.
- BUCHAR compile parity: 1355/1355 on Dev before the two new cases, which then
  passed on their own; 1357/1357 on Stable.
- BUCHAR compile parity with `--deep`: every case this phase changed passes
  except `t1185`, on its sem golden alone. The other ten failures fail
  identically on a build of `6458f412` and are `9-2`'s.
- BUCHAR frontend 201/201; PASCALLI compile 271/271 and frontend 79/79; BUBAS
  compile 145/145 and frontend 30/30 - all parity, Dev.
- `check_runtime_fragments.py` (eleven checks), `check_runtime_ownership.py`,
  `check_runtime_abi.py` (553 described against the 549-symbol baseline,
  unchanged) and `check_vocabulary_agreement.py`: clean.
- `check_program_target.py`: fails on `shlb` (x3) from `t1141` and `t1236`,
  identically on the base build; recorded in `todo.md`. `t1263` and `t1264`
  add nothing to the vocabulary.
- `validate_agent_docs.py`: the only error is stale metadata in three logs that
  predate this phase (`sync_log_metadata.py --check`). `git diff --check`:
  clean.

## Remaining risk

- The facts are only as sound as the never-null invariant. A change that lets a
  declared `dynarray` start out null, a runtime door that answers null with
  one, or a C runtime that calls a user `def` with an array it built turns a
  crash into undefined behaviour; the constraint names all three.
- `kDynArrayFixedHeaderBytes` restates the header's fixed size. The fragment
  asserts the 40 bytes, but nothing compiles the two statements together.
- Typed accesses depend on clang's TBAA spelling. Check 11 makes a drift fail,
  but only when it is run.
- Lists, views and handle elements gain nothing; the flag is general, and a
  list would need its own header retyped.
- The package plan in `todo.md` still names `6-5` in P3, P4 and the rewrite
  note; those rows are the maintainer's schedule and were left alone.
