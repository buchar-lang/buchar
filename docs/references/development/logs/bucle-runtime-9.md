<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-9 - the aggregate ARC ownership holes, found by sweeping rather than by a case

**Commit:** `36517025` (2026-08-28)

`BUCLE/HARN-9` built the over-release detector and `BUCLE/RUNTIME-8` left two
cases red against it. Both are fixed here, and the sweep that was run to
understand them found four more defects that no case in the corpus exercises -
including two that are access violations, not leaks.

## The corpus was not the instrument

47 of the 890 BUCHAR compile cases carried `expect_heap_balance`. The other ~540
runnable cases execute with no heap observation at all, so the question "is the
memory management clean" had never actually been asked of them. Sweeping every
non-error case under `bucle run --heaptrc` answers it in about four minutes, and
the answer before this phase was the two known cases and nothing else - which is
the useful negative result: **the corpus does not cover the shapes that are
broken.** Every defect below was found by writing the shape, not by a red case.

| shape | before | class |
| --- | --- | --- |
| unbound tuple literal (`f(("a", 1))`, `l.append(("a", 1))`) | leak | never released |
| `t = ("a", 1)` over a live tuple | leak | old leaves not released |
| `(("a", 1), 2)` - a nested tuple element | leak + uninitialised field | never written |
| `a, n = t` into an inline aggregate | over-release | no copy-in |
| `a, n = ("a", 1)` / `= g()` | leak | copy-in of an owned source |
| `array[T, n](src)` / `dynarray[T, d](src)` | over-release (+ leak) | aliased elements |
| two ARC-owning tuple types in one program | **access violation** | witness name collision |

## One root cause under four of the seven

A tuple literal published only its struct VALUE. Every consumer that copies an
inline aggregate resolves its source through `C.addr` first - `impl_copy_aggregate`,
the aggregate-assignment arm, the record field arm, the list and set staging
buffers - so with no address to find, each fell through to a scalar struct store.
That store writes nothing at all for an inline-aggregate field, and overwrites a
live destination's ARC leaves without releasing them.

A record constructor has been an address-carrying owned aggregate rvalue since
`BUCHAR/5-26`: it exposes `C.addr` and registers on the statement frame with
`noteArcAggregateTemp`, so a consumer that moves it withdraws it and an unbound
one drains. The tuple literal now does exactly the same thing. That single
symmetry closes the first three rows, because the sites that were falling
through were all already correct once they could see an address.

Two sites had to be told about the temp that now exists. A `return` of a tuple
literal publishes both a value and an address, and the return path resolved the
address only when the value was absent - so the drain released what the caller
had just been given. And a record field DEFAULT of tuple type took a struct
store; it now takes the same bulk copy the argument arm takes, which also
removed a latent `memcpy` from a struct SSA used as a pointer (BIR verification
rejects it, which is how the case that exercises it fails on the old compiler).

## The unpack, which is what `-(3)` was filed as

`impl_buchar_lower_tuple_unpack` had a scalar arm applying the copy-in discipline
and an inline-aggregate arm that was a bare `memcpy`. The arm now releases the
target's previous leaves, bulk-copies, and copies the new ones in through the
element type's per-type witness - the three-step reassignment discipline the
scalar arm and the aggregate-assignment path already use.

The unpack also had no borrowed/owned classification at all: it retained
unconditionally, so every rvalue unpack leaked one reference per ARC element.
It now asks `impl_source_is_borrowed_lvalue` the same question every other ARC
copy site asks, and withdraws an owned source from the statement frame.

## The conversion constructors

`array[T, n](src)` and `dynarray[T, d](src)` write into storage they own, unlike
`list[T](src)` and `set[T](src)`, whose element buffer is a staging hand-off the
runtime copies in from (DG-1-22-C). The converting write aliased the source's ARC
elements, so both collections released them. The dynarray form compounded it:
its elements are default-constructed, and the aliasing store dropped that
construction unreleased. One flag, `destinationOwns`, now carries both halves -
release the slot's current value, store, copy the new one in - because a
destination that owns its elements needs all three or none.

The `array` form additionally registers its buffer on the statement frame, which
is what makes the new copy-in balanced and is also why `(array[string, 2](xs), 7)`
now moves rather than aliases.

## The witness name was not injective

This is the one that was an access violation, and it was found only because two
cases that passed in isolation failed inside `t286`.

A per-type ARC witness is emitted emit-once BY NAME and looked up BY NAME, and
the name was `"__arc_elem_witness_" + sanitize(semTy->name)`. `Type::name` is not
injective: **every tuple type is created under the bare name `"tuple"`** -
`ensureTupleType` documents the choice, because BUCHAR's compatibility check
compares name then params. So the first ARC-owning tuple type in a program
defined `__arc_elem_witness_tuple` and every later one silently reused its body:
GEPs computed for a different layout, releasing or retaining whatever pointer sat
at the first type's leaf offsets. `t286` has `tuple[string, int]` and
`tuple[array[string, 2], int]`, in that order, in one program.

`__set_key_witness_` had the same mangling and therefore the same collision.

The suffix is built structurally now. A Record is nominal and already unique;
every other structured kind is spelled from its kind tag and its element keys, so
two types with the same key have the same layout and the same ARC leaves. The
static-array spelling changes with it - `array_string_2` where the old mangling
wrote `array_string__2_` - which moves two `expected.ll` goldens that were
already unreproducible under `BUCLE/DEEP-GOLDENS`.

## Validated

Both LLVM-MinGW Release Dev and Stable presets configure and build clean.

**The whole-corpus sweep is the phase's own measurement**: every non-error
BUCHAR compile case run under `bucle run --heaptrc`, 0 findings out of 896, where
before the phase it was 2. The ten cases the sweep reports are compile-error
cases carrying an `expected.error.txt` rather than an `expect_error` marker, and
none carries a heap finding.

BUCHAR compile 892/892 hardcoded on Dev, 892/892 parity, 892/892 under
`--execution jit`, and 892/892 on Stable; BUCHAR frontend 2/2 on both. PASCALLI
compile 101/101 and frontend 36/36; BUBAS compile 17/17 and frontend 15/15, all
parity. Runtime fragment, ABI and ownership audits pass on Dev and Stable, and no
runtime symbol was added or changed. `test.py idempotence --language buchar
--build dev` idempotent, 66 indexed files matching the stable tree.
`validate_agent_docs.py` OK; `git diff --check` clean.

Each of the six new cases was run against the pre-change compiler, which is what
makes them regression cases rather than descriptions: `t909` leaks 10 blocks,
`t910` fails BIR verification, `t911` **segfaults**, `t912` leaks 6, `t913` leaks
2 with 8 over-releases, and `t914` **segfaults**.

An earlier reading that the four `t90x` direct-solver cases had slowed by 2.5x
under the JIT did not survive an interleaved measurement: quiet, they are 1.5 s
on both the baseline and the changed compiler, three runs each. They time out
against the harness's 5 s budget under `--jobs auto` load and pass serially,
which is a pre-existing margin rather than anything this phase did.

**Files changed.** `languages/buchar/lowering/src/lower_ops.cpp` (the tuple
literal as an owned aggregate rvalue, the unpack's two arms and its
borrowed/owned classifier, the return-path withdrawal, the record field-default
aggregate arm, `buchar_store_converted_elem`'s `destinationOwns`, the
array-construct buffer registration); `src/compiler/lowering/ops/lower_ops.cpp`
(`witness_type_key` and the three mangling sites); six new cases `t909`-`t914`
with `expect_heap_balance` and stdout goldens; phase tracking.

**Generated files regenerated.** `bucle gen` for buchar, pascalli and bubas
before the first Dev build, per the stale-`out/generated` rule. No canonical
language input changed, so no `bucle submit` was required and no generated
product moved.

**Remaining risk.** Two `expected.ll` goldens - `t585_arc_static_array_return`
and `t761_string_member_len` - carry the old witness spelling. They were already
0/6 failing under `BUCLE/DEEP-GOLDENS` for an unrelated ABI reason, so they were
not re-recorded here; re-recording one would mix a reproducible change into a
file that cannot currently be reproduced.

The sweep is a scratch script, not a harness lane. The finding it produced -
that ~540 runnable cases execute with no heap observation - is worth a marker
policy decision, which is a harness contract question this phase did not decide.

`witness_type_key` treats a Record as nominal, so two record types with the same
name in different units would still collide. Nothing in the corpus does, and
making it structural would mean walking field types whose own names are nominal;
the tuple hole was the one that was actually open.

The four `t90x` cases sit at roughly 30% of the JIT lane's 5 s budget quiet and
cross it under parallel load. The budget is one constant shared by the exe lane,
which runs a prebuilt binary, and the JIT lane, which compiles in-process first.
Separating the two is a harness policy change and was left to whoever owns it.
