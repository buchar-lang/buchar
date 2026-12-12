<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Decisions

BUCHAR's home in the [decision record](../../decisions/readme.md): every
resolved gate whose answer lives in BUCHAR's own tree. The routing that puts a
record here is in the
[Decision Record Contract](../../references/development/decision_record_contract.md).

This document owns the reasons behind settled BUCHAR design decisions. The
normative language surface is in `language_contract.md`; open engineering work
and unresolved gates are in `docs/todo.md`; completed implementation history is
in the phase logs.

Resolved gates remain here because their alternatives explain constraints that
are not visible from syntax alone. This page intentionally contains no roadmap,
implementation status, phase staging, test counts, or generated-code detail.

## Design direction

BUCHAR combines Python-like readability with static types, explicit mutability,
compile-time physical dimensions, and a symbolic layer that is eliminated before
BIR. The language favours a small number of uniform rules over context-specific
convenience:

- a declaration's first keyword identifies what it declares;
- semantic errors are diagnosed before lowering;
- symbolic operators transform typed source-shaped AST rather than text;
- collections use value semantics unless their type explicitly denotes a borrow;
- numerical syntax must not silently choose among mathematically different
  operations;
- dynamic and hardcoded compilation have identical meaning.

## Declarations and values

### BUCHAR source culture

BUCHAR uses one lowercase `snake_case` vocabulary rather than changing case by
identifier category. The declaration keywords `type`, `let`, and `var` are the
category signal, and `ref` makes mutation explicit at declaration and call
sites. A leading underscore has the single module-level meaning "not exported";
`UPPER_SNAKE_CASE` is reserved for genuine module constants. Semantic
highlighting, rather than a Hungarian prefix embedded in every use, provides
the at-use distinction between types and mutable or immutable bindings.

Enum values are unqualified, so they carry a compact prefix formed from the
initial letters of their enum type: `numerical_status` therefore owns
`ns_success`, `ns_breakdown`, and related values. Repeating the complete type
name was rejected as visually heavy, while unprefixed values collide in the
module's ordinary lexical scope.

Numerical mutation uses caller-owned destinations and explicit `ref` calls.
The `_into` suffix names a separately supplied destination and `_inplace` names
a transformed operand. Sparse solvers consequently return a status and receive
their reusable solution buffer before their options:
`solver(a, b, ref solution, options)`. This keeps numerical values free of error
sentinels and removes result allocation from repeated solves.

### DG-7-2-A-A — invalid Jacobi diagonal

Jacobi preconditioner construction writes into caller-owned storage and returns
`ns_singular` when a diagonal entry is missing or zero. Writing a zero
reciprocal was rejected because zero is a valid numerical value and would defer
the real error into an unrelated Krylov denominator. Trapping was rejected
because the iterative-solver family already has recoverable convergence and
breakdown outcomes. The explicit status preserves the best available output,
matches the small status-return strategy used by native numerical kernels, and
never permits an accidental NaN to choose policy.

### Enumeration surface

Enums reuse the existing ordinal primitive and generic lowering. BUCHAR chose
`type T = enum[A, B];` because brackets are its type-parameter delimiter and a
named form avoids ambiguity with tuple syntax. Enumerators remain unqualified
and lexical scope resolves them; nominal compatibility prevents equal ordinals
from unrelated domains mixing. Arithmetic crosses the explicit `ord` boundary.

### DG-INIT-A through DG-INIT-F — collection initialization

These gates replaced three incompatible initializer regimes with one semantic
rule. The rejected baseline included strict identity for some scalar/array
positions, silent numeric conversion in both directions for list/set methods,
and no validation for dense dynamic literals.

| Gate | Chosen rule | Why alternatives were rejected |
| --- | --- | --- |
| DG-INIT-A | A literal is either fully flat or nested exactly to the target shape. | Treating nesting as punctuation permits a visually transposed matrix; requiring nesting would invalidate the readable flat form. |
| DG-INIT-B | Exact element count; `[]` alone means zero-filled. | Partial zero-fill cannot distinguish omission from a typo; rejecting `[]` removes an unambiguous zero idiom. |
| DG-INIT-C | Numeric widening is implicit and narrowing explicit everywhere. | Strict identity rejects ordinary `float = int`; a collection-only exception creates another inconsistent regime. |
| DG-INIT-D | Lists and sets accept bracket literals; sparse types do not. | A sparse literal needs coordinate syntax and would bypass the assembly/finalisation lifecycle. |
| DG-INIT-E | `matrix`, `vector`, and `sparsearray` have constructor spellings, but dense element lists remain literal syntax. | Full constructor/literal parity creates two spellings requiring the same shape policy. |
| DG-INIT-F | One semantic validator owns every value position. | Per-site checks recreate the argument/return holes that let invalid AST reach BIR or LLVM. |

### DG-1-14-A — shape of a literal assigned to a runtime-extent dynarray

A declaration reads its extents from its type node's DIMS; an assignment has no
type node. `x = [...]` therefore allocated the replacement from `arrayDims`
alone, where a runtime extent is a negative sentinel clamped to 0, so every
runtime-extent target became empty and tripped the DG-INIT-B length guard.

The replacement now preserves the shape the target holds at the point of
assignment, read per axis from the array being replaced. `x = [...]` means
"refill x". This matches the whole-array form, whose clone already takes its
shape from the source, and keeps the variable's identity while its value
changes. Re-evaluating the declared extent expressions was rejected: it would
re-run arbitrary caller expressions at a point the author did not write them,
and reshaping on assignment remains available later as a superset. Keeping the
trap was rejected because it makes `.resize` the only way to give a
runtime-extent array a value, for no semantic gain.

Because the shape is read from the target, a target that is still null has no
shape to preserve and falls back to its declared extents — that is, to the
pre-existing empty allocation and its length trap.

### DG-5-26-A and DG-5-26-B — ARC-pointer collections as aggregate members

Both gates asked what to choose; the evidence showed both were already decided in
the source and only needed confirming.

DG-5-26-A asked whether a collection member is an inline ARC pointer or an
aggregate-held descriptor. It is the inline pointer, and always was: the two
parallel sem-to-BIR mappings agree that a `dynarray`/`list`/`set` member occupies
a bare `i8*` in the aggregate buffer, so `record R { s: set[int] }` is `{ ptr }`
and `array[set[int], 2]` is `[2 x ptr]`. A whole-aggregate `memcpy` stays valid
because the ARC witness re-establishes ownership of each leaf afterwards. A
descriptor was never a live option: it would have changed `array`'s layout, and
`array` is the one composing type whose goldens are the regression floor.

DG-5-26-B asked whether copying an aggregate deep-clones its collection members
or shares them by retain. It deep-clones, which the witness's copy-in arm already
implemented per leaf. That matches the value semantics whole-collection
assignment has, so sharing by retain would have made a collection reached through
a field behave differently from the same collection reached directly.

What actually blocked the feature was none of this. A member was never
*constructed*: only a declaration built a collection, so a field or element held
the null the zero-init left and the first runtime call dereferenced it.
Construction is therefore a language-side concern, emitted at the record-construct
and static-array declaration sites from the same `emit_class1_default_value` a
local declaration uses, rather than a fourth witness opcode — core learns no
collection-construction protocol, whose arguments (a dynarray's extents, a set's
key witness) are language-shaped anyway.

A member with a *runtime* extent has no constructible shape, because the extent
expression belongs to the aggregate's declaration scope and not to the point
where the aggregate is constructed. It is a located semantic rejection, not a
zero-extent array that traps on first index.

### One constructor, and one leaf set — BUCHAR/1-30

5-26's construction step was written three times: once for a record's fields,
once for a static array's elements, and once for a dynarray's. The three
disagreed about which leaf kinds they built, and every disagreement was a
segfault rather than a missing feature.

The disagreements were not visible as such. The record-field constructor ran from
the record CONSTRUCTOR only, so `var b: bag = bag();` built its fields and
`var b: bag;` built nothing — a declaration is the record's construction just as
much as a constructor call is, and the static-array declaration a few branches
away had always known that. The static array's own element constructor built
`string` elements and the shared walk did not, so `var a: array[string, 2];`
produced null elements while `a = []` on the same variable produced empty ones.
And the dynarray loop ran for the four collections only, so `dynarray[string, 2]`
and a dynarray of an ARC-owning record left one null pointer per slot.

A `string` leaf was excluded on the grounds that it keeps "its own
declaration/assignment discipline" (5-24). A field and an element have no
declaration of their own; their aggregate's declaration is it. That is the whole
of the correction: the leaf set is the ARC-owning types, uniformly, and there is
one walk that constructs them — leaf at the address it is given, aggregate by
recursion to its members. A second constructor that must agree with the first
about a leaf kind is the shape that disagreed here.

Two neighbours of this defect were deliberately left alone, because each
reproduces from the constructor as well and so is not a construction gap. A plain
field's DEFAULT is applied by the constructor and not by a declaration, so
`var b: bag;` leaves `tag: int = 7` at zero — whether a bare declaration should
run field defaults is a language-contract question, not a null-pointer one. And
an `assoc` reached through a record field cannot be subscripted at all: the write
crashes and the read fails IR verification.

### DG-1-33-A — growth answers the way declaration answers

1-30 made every ARC leaf a DECLARATION exposes constructed. It left the other way
a slot comes into existence: a `dynarray` that grows. `buchar_dynarray_resize_nd`
allocated the new buffer zeroed, and a zero in an ARC element slot is a null
handle, so `var d: dynarray[string, 2]` gave `d[1]` an empty string while
`d.resize(4)` gave `d[3]` a segfault. The same one line covered
`dynarray[list[int], 1]`, a dynarray of an ARC-owning record, a rank-2
`.resize(3, 3)`, and a shrink followed by a re-grow.

The whole of the correction is that growth and declaration now answer the same
way, through the same walk. The gate's other two options were both worse than
they look:

- **Trap when an unconstructed slot is read**, on 1-28's checked-allocation
  precedent. Cheap, and it would have made the class visible. But a WRITE into a
  grown slot already worked — the store releases a null, which no-ops, and keeps
  the new value — so the trap would abort on the read of a slot the program was
  entitled to have written, and `.resize()` would be unusable for every managed
  element type while appearing to be supported.
- **Refuse `.resize()` at semantics for an ARC-owning element type.** Nothing
  here is statically knowable beyond the element type itself, so this removes a
  feature that already half-works rather than fixing it.

`buchar_dynarray_dimension` is deliberately left unguarded — the comment on it
still says it must keep failing loudly on a null array — because after this
there is no reachable null collection handle for it to meet, and a guard would
quietly absorb the next construction gap instead of exposing it. The 5-22 hoisted
null is not that gap: it exists so a scope-exit release walks nulls rather than
stack garbage, and no language-level operation can read one. An untaken-branch
declaration, a module global, and an unassigned `ref` parameter were each probed
and each answers correctly.

Only `dynarray` needed the change. A `list` and a `set` grow their capacity
without growing their length, and their length grows only through an insertion
that copies a real element in, so neither ever exposes a slot no constructor
visited.

**Why the constructor is a function address rather than a parameter.** The walk
is `construct_arc_value_at`, which emits BIR; a growth path is C. What a
`list[int]` element needs is `buchar_list_new(4)` and what a `dynarray[int, 2]`
element needs is a new/set_extent/commit sequence, and neither the element size
nor the extents are anywhere on the container's payload — `elemDesc` is a witness
over a slot, not a description of a type. Describing the element type to the
runtime would move BUCHAR type knowledge into it. So the language emits
`__arc_elem_construct_<key>(i8* slot)` per element type and hands over its
address, which is the division `buchar_dynarray_mark_witness` already makes for
the aggregate element witness. A null means the caller writes every slot itself,
which is what the three `.bud` and text-substrate callers do, and restores the
plain zero-fill exactly.

That thunk's name key is **not** the witness key, and the difference is
load-bearing. RUNTIME-9 built `witness_type_key` to be injective over ARC *leaf
layout*, which is all a witness body depends on; `dynarray[int, 2]` and
`dynarray[int, 3]` are one pointer either way and correctly share one witness. A
constructor allocates, so its body depends on the extents too, and emit-once by
name would have given the second type the first type's extents — RUNTIME-9's own
`tuple` trap, one level out. The construct key therefore folds in the rank and
the interned extents wherever a `dynarray` appears at any depth.

Two symbols in the same file were found to be dead — no lowering site has ever
emitted a call to either — and were corrected rather than left, because a body
the fragment link publishes should not be wrong. `buchar_dynarray_resize` was a
second implementation of `resize_nd` that disagreed with it twice, neither
retaining survivors nor releasing what it dropped (the 5-3 residual); it is now
one call to it behind a rank guard. `buchar_dynarray_append` doubled `cap` past
the live length with `realloc`, which does not zero what it adds, while the ARC
destructor releases `cap` elements rather than product(shape) — so it left the
destructor releasing allocator garbage as ARC pointers. It now zeroes the added
capacity, which is the weaker guarantee and the right one there: a slot above the
live length is not readable from BUCHAR and needs no value, only a safe one.

### DG-5-26-D and DG-5-26-E — nested literals over a collection element type

DG-INIT-A counted a literal's nesting against the target's rank alone. That works
only while elements are scalars. `dynarray[int, 2, 2]` and
`dynarray[dynarray[int, 2], 2]` accept the same literal text and are different
types: the levels belong to different types, so depth must be partitioned by the
element type, not counted against the outer rank. Counting against rank flattened
every literal through the element boundary and judged each scalar against a
collection type.

DG-5-26-D removes the flat spelling once the element type is itself
bracket-constructible. `array[list[int], 2] = [1, 2]` has no partition — a list
level carries no declared length — and accepting flat for a fixed-extent element
while refusing it for a list would rebuild exactly the split regime DG-INIT-A was
written to remove. Naming an element remains available: a constructor call, a
variable, or a call result in an element slot is judged by ordinary
compatibility, so only the *flat* form is gone.

DG-5-26-E makes raggedness level-aware. A level backed by a declared extent must
be uniform; a `list` or `set` level beneath it may be ragged, and the element's
own helper judges it. This is what t560 already establishes for
`list[list[T]]`, applied one level down: without it the same inner type would
accept different literals depending on what contained it.

Both rules fall out of one shared claim dispatcher, which is what makes
DG-INIT-F's "one validator owns every value position" true for nested positions
rather than only top-level ones. The record field default was the position that
had never been wired to it at all.

Separately, an `array` element may not itself be an `array`. A static array's
element decays to a pointer in both sem-to-BIR mappings, so an inline array
element is allocated one pointer wide and a nested subscript loads that pointer
and indexes storage that was never allocated. Every other container holds an
array element correctly, because their element buffers are sized from the inline
layout. Carrying the inline element layout through the two mappings, the
declaration alloca, and subscript lowering together is a separate piece of work;
until then this is a located rejection rather than a write through an
uninitialised pointer.

### DG-5-26-C and DG-5-26-F — move-versus-clone, and the unbound aggregate rvalue

Both gates turned out to be one question asked at two sites: who owns an
aggregate's ARC leaves when the aggregate is a temporary.

DG-5-26-C asked how the borrowed/owned distinction should reach the assignment
path. The P3 option — threading a flag through `impl_lower_assign` — was not
actually available: that flag is computed from the RHS node at lowering time, so
it is not an op parameter a lowering JSON could carry, and the four-site
regeneration would have had nothing to configure. Core therefore classifies the
source itself, structurally: a variable, a parameter, a field, or an element is
borrowed; a constructor temp, a literal, or a call result is owned. That is a
statement about value categories, not language policy, so it belongs in core —
and it is now the *single* definition, with the language's own classifier
delegating to it. Two classifiers that must agree is precisely the shape that
leaks on one side and double-frees on the other.

DG-5-26-F asked how an unbound record rvalue releases the fields it constructed.
The statement-boundary registry held ARC pointers and released them with
`arc_release`; a record temp is an alloca whose fields are pointers, so it needs
a witness destroy instead. The registry gained a parallel aggregate half, pushed
and popped in lockstep with the pointer half so both drain at the same boundary,
and carrying the type as well as the address so the drain can dispatch the
per-type witness. Registration is opt-in for the same reason the pointer half is:
a site that forgets to withdraw a moved temp leaks, which is the pre-existing
failure direction, where the opposite polarity would free a value its new owner
still holds.

The two are coupled. Because an owned rvalue is now *moved*, the temp's leaves
belong to the destination and the temp must be withdrawn from the registry at
every move site; and because the temp is registered, a move that forgot to
withdraw would be a double free rather than a leak. Ownership transfer and
temporary release are one mechanism, not two.

The drain dispatches through the per-type witness, so the witness has to exist.
It was previously ensured only at an ARC-owning aggregate *declaration* — which a
record that is constructed and never declared does not have — so the construct
site ensures it too. Emission is by-name and emit-once.

### DG-1-22-A and DG-1-22-E — releasing what a statement made, and knowing what it owns

Two gates about the same registry, asked from opposite ends: when it drains, and
what its entries mean.

DG-1-22-A asked how a `return` releases the temporaries its own expression made.
The frame drain deliberately emits nothing once a block has a terminator, and a
`return` closes its block inside its own statement, so those temporaries were
dropped — documented by 1-11/R1 as reproducing the pre-existing leak rather than
emitting unreachable IR. The option of adding an exclusion parameter to the
existing entry point was rejected because that entry point *pops*: called early
by the return op, the engine's own later pop would take the enclosing frame. The
drain therefore clears the innermost frame in place and leaves it standing, so
the pop that follows is balanced and empty. The value being handed to the caller
is excluded by withdrawing it first, through the same `consumeArcTemp` boundary
every other consumer uses — never by a parameter that would let a language op
name a value the frame should skip.

DG-1-22-E asked how a declaration decides whether its initializer is a borrowed
lvalue to be retained or an owned rvalue to be moved. The approved answer was
structural — a member access in call position is owned — and implementation
showed the AST cannot carry that distinction. `en.dim` formats a fresh string and
`r.name` names storage the record keeps, and both are a member access with no
bracket kind. Bound to a variable, `pop`, `.dim`, `.unit`, `.baseunit` and
`.view[U]` all leaked, while `r.name` and `l[0]` were correct.

The registry already holds the answer. `noteArcTemp` asserts precisely "a fresh
`+1` that no symbol names", and the producers maintain that invariant exactly:
those five register, and the borrowed element load behind `r.name` deliberately
does not. So `consumeArcTemp` reports whether it actually withdrew a
registration, and a withdrawn value is an owned rvalue by definition. The
producer knows what it built; the shape of the expression does not.

This is the same lesson DG-5-26-C records from the other direction. There, two
classifiers that must agree were collapsed into one. Here, a classifier that
*cannot* agree — because the information is not in what it reads — defers to the
mechanism that has it. Structural classification remains correct for the sources
it can actually see, and it is still consulted; it is simply no longer asked a
question only the producer can answer.

### DG-1-22-C and DG-1-22-D — who copies in

DG-1-22-C asked which side owns an aggregate element handed to a container. Both
sides were copying it in: lowering through the shared aggregate copy, and the
runtime through the container's marked element witness. The runtime contract is
documented and shared by every container entry point, and the staging buffer is
the language's own transient, so lowering gives way — expressed as a flag on the
shared core helper rather than a local memcpy, so declaration and element
argument keep reading one classifier. Nothing destroys a staging buffer, so it
neither copies in nor withdraws its source: a borrowed source is still owned by
its variable, and an owned rvalue still drains at the statement boundary.

DG-1-22-D asked what to do when a record constructor's ARC field default is
overwritten by an argument. Releasing the old value before the store was chosen
over looking ahead and never materialising the default, on the grounds that it is
the same release-before-overwrite discipline reassignment already uses and does
not depend on the argument list being scannable ahead of the defaults. The cost
is accepted: a record constructed with an overridden ARC default allocates a
value it immediately frees.

### DG-5-28-A — address-only aggregate arguments

An inline record or tuple value parameter uses an address-passed ABI. The caller
passes existing storage when the operand already has an address and spills only
an operand that genuinely exists as an SSA value, such as a function result or a
tuple literal. The callee bulk-copies from that address into its own local slot,
so its top-level value remains independent of the caller's storage. An `own`
parameter then performs the same ARC-leaf copy-in it always did; a default
parameter borrows those leaves for the duration of the call.

This keeps an address-only producer address-only. In particular, a record
constructor containing a large fixed string is never loaded wholesale into an
SSA value merely to cross a call boundary. Imported function declarations use
the same signature as local definitions, so separate unit compilation does not
create a second ABI.

Constructing directly into a callee argument slot was rejected. It saves one
copy only by making the producer understand its consumer's storage and by
creating a special ownership case: no ordinary aggregate temporary would exist
for the statement-boundary registry to release or transfer. The caller-side
adapter preserves the existing producer/consumer boundary and composes with
every address-producing aggregate expression.

### DG-1-J — ownership of an unbound ARC rvalue

An ARC-owning expression result is released at the expression-root boundary if
no symbol consumes it. Statement-only cleanup was rejected because nested call
operands and discarded expression results have the same ownership problem.
Transfer is explicit: a consumer takes the `+1`; otherwise the root releases it.

### DG-1-26-A — symmetric numeric result for `min` and `max`

The result domain is determined by both arguments: `(int, int)` produces an
exact `int`, while either argument being `float` produces `float`, independently
of argument order. The integer arm uses signed integer runtime helpers; mixed
calls widen only their integer operand before using the floating-point arm.

Always widening was rejected because it loses exact integer ordering above the
binary64 precision boundary. Returning the first argument's domain was rejected
because swapping two otherwise equivalent operands could change the result type
and runtime signature. The symmetric numeric join matches ordinary arithmetic
and gives semantics enough information to select lowering without making LLVM
verification a language diagnostic.

### DG-1-48-A and DG-1-48-B — signatures before bodies, and a call ahead of its callee

`resolve_types` was one postorder walk, so a function's body was typed before
its own `Function` type was assembled, and before the type of any function
defined later. Such a call was typed `error`; `fixup_recursive_call_types`
repaired the call node afterwards, but nothing already typed from it. A tuple
unpack reported *requires a tuple value*, and an inferred `let h := f(n - 1)`
kept `error`, which lowering read as `i64`: a recursive `float` function
returned the wrong number with no diagnostic.

**DG-1-48-A — the scope of the repair. Resolved: every function signature is
typed before any body.** Two narrower repairs were rejected. Deferring only the
tuple unpack to the follow-up pass fixed the assignment form alone; a declaring
unpack's targets are used by the rest of the body, which is typed before the
follow-up, so that form would have had to be refused. Typing a recursive call
from the enclosing function's already-resolved `RETURN_TYPE` fixed recursion
but left a call to a later function as it was. A separate signature pass was
rejected too: a signature depends on what precedes it in the same walk - a
static extent's constant, a record or alias - so it cannot run ahead of it.

The mechanism is a core traversal option, `deferChildFieldsUntilAfterWalk`,
the sibling of `deferChildFieldsUntilAfterProcess`. `resolve_types` lists
`DefFunctionDeclASTNode.BODY` under it, so every body is walked after the main
walk, first queued first, and every signature - with every top-level
declaration it depends on - is typed in source order before any body. The two
checks that read a typed body, `check_function_returns` and the function arm of
`check_frame_storage`, moved to `fixup_recursive_call_types`, where the
function node is visited after its body. A rule-level "after deferred fields"
phase would have kept them in place, at the cost of a second core concept.

**DG-1-48-B — a call that still precedes its callee's signature. Resolved:
rejected at the call.** With bodies deferred, the only such call stands in
top-level code, or earlier in an enclosing body than a nested definition, ahead
of the callee. Top-level code runs in source order, so no deferral can reach
it. `hook_buchar_reject_call_before_definition` reports it where it is written,
matching the existing rule for a variable used before its declaration and
keeping SG1: the alternative, keeping the follow-up repair for it, left a call
whose result reached LLVM untyped.

### DG-1-49 — a value with no printed form

`print` lowering selects a writer by the argument's kind and hands any kind it
does not recognise to the integer writer. A tuple, record, array, collection,
view or sparse value reached LLVM as an aggregate passed where an `i64` was
declared and failed IR verification; a function value or a `void` call compiled
and printed nothing.

**Resolved: refused in semantics, with no printed form defined.**
`hook_buchar_validate_print_builtin` checks each argument against an allowlist
of the kinds lowering writes - integers of every width, `float`, `bool`,
strings, `char`, enumerations, quantities, `complex` and `variant` - and reports
any other at the argument. An allowlist rather than a denylist, so a kind added
later is refused until it is given a printed form instead of silently taking
the integer writer. An argument whose own subtree is already diagnosed is not
reported again, which places the check in `fixup_recursive_call_types`, after
routine-call argument checking.

Defining a printed form was rejected for now. A tuple or record could be
expanded at compile time from the existing scalar writers, but the format is
language policy with its own questions - separators, quoting a string inside an
aggregate, nesting - and the per-kind dispatch is core lowering, so it would
need a new Tier-B hook or a change every language's lowering reads. The
collections add run-time loops, ordering for `set` and `assoc`, and the layout
and truncation of large or multi-dimensional arrays. That is a design phase of
its own. When it comes, the rejection is the place it replaces, kind by kind.

### DG-1-50-A — a quantity outside a `using` block

A quantity's unit comes from the `using <system>:` block it is declared in.
Outside one, a dimension name has no system to resolve against: the SI and CGS
libraries both declare `dim length`, as a meter and a centimeter. Even so, the
compiler accepted a quantity at program level, in a `def` body and in a `def`
signature, and with both systems imported it resolved `length` to whichever was
imported last, silently. A `def` reading a program-level quantity was refused,
but with a diagnostic that blamed a borrowed view descriptor, and the physics
examples taught that wording as a limitation to work around.

That refusal is correct, and the storability allowlists stay as they are: making
an unscoped quantity a global would enable what the rule says has no meaning.

**Resolved: a quantity variable or constant is declared only inside a `using`
block.** Every binding whose type is a quantity, declared outside one, is a
semantic error - at program level, at a module's top level and in a `def` body,
annotated or inferred, dimensionless or not. The diagnostic names the binding
and the `using` block, and no unit system. A `def` parameter or return type is
not a variable and stays legal, because a `def` cannot be declared inside a
`using` block, so a dimension-checked signature has nowhere else to go; a `def`
that binds a quantity opens a `using` block in its body, and the all-paths
return check sees into it.

Three phases carry it, in this order: `BUCHAR/7-21` moves the physics examples'
values into `using` blocks while that is still optional, `BUCHAR/1-50` enforces
the rule and migrates the test cases, and `BUCHAR/2-2` rewords the refusals
still reachable.

**Resolved at `BUCHAR/1-50`: a binding that holds a quantity is held to the
rule like the quantity itself.** A `vector`, `matrix`, `array`, `dynarray` or
`list` of quantities, a tuple with a quantity element, a record with a quantity
field, and a reference to any of them is refused outside `using`, with *'v'
holds a quantity*; so are the targets of an unpack and a loop variable that bind
one. An element's unit is as unresolved outside a block as a scalar's: with SI
and CGS both imported, `var v: vector[length, 2]` took the last import's
`length` as silently as `var d: length` did. A record type with a quantity
field stays legal, and so does a function type or an `expr`, for the reason a
`def` signature does: none of them is a binding. Limiting the rule to a scalar
quantity was rejected, because it would have left the same ambiguity in every
collection - a rule applied to one shape of the value it governs.

A narrower rule was rejected: refusing a dimension or unit name only when the
declarations a file can see give it two meanings - `length` as meter in one
system and centimeter in another - while `second`, declared alike everywhere,
stayed legal. It is not a rule a reader can apply without knowing which systems
are declared, and those are whatever the standard library or a user's own tree
defines today; its diagnostic would have had to name them. Location is the rule
that does not depend on them.

A rule that also refuses quantity signatures was rejected for now: it leaves no
way to write a dimension-checked function. Admitting a `def` inside `using` and
then refusing quantity signatures outside it is the coherent end state, but it is
a grammar, semantics and lowering change of its own, and this decision does not
foreclose it.

### DG-1-53-A — a plain parameter is immutable, and so is every receiver

The contract made an unqualified parameter an immutable, non-escaping borrow,
but semantics held only two types to it: a static array, whose element writes
were refused, and a fixed string, whose assignment was. A plain `dynarray`
parameter took an element write and a `resize` straight through to the
caller's array, a plain `list` an `append`, and a plain `int` a reassignment.
Independently, no immutable binding was protected from a mutating method:
`let l: list[int] = ...; l.append(4);` compiled, as did `.update` on a `let`
sparse matrix.

**Resolved: refused in semantics, contract unchanged, for both.** Every
parameter spelled with neither `ref` nor `own` is an immutable symbol, so the
gates that already read mutability - assignment, element and field writes, a
`ref` argument, `for ref` - refuse it, and each refusal on a parameter names
the two modes that make the write legal. A mutating method obeys the storage
rule an assignment obeys: its receiver's storage root must be mutable or a
reference. That rule reads `isMutable` and not the symbol's kind, so it covers
a `let`, a plain parameter and a plain loop variable alike. Which members
mutate is a per-kind list, beside the member typing it guards.

Changing the contract instead - plain parameters as mutable callee-local values
- was rejected. It contradicts what the guide teaches, keeps the static-array
and fixed-string special cases as the odd ones out, and gives a borrowed
aggregate no meaning a reader can predict: a write would reach the caller or
not depending on whether the type is passed by handle. Checking mutating
methods on parameters alone was rejected because it gives one word,
"immutable", two rules; the cost of the uniform one was three cases that
updated a `let` sparse matrix in place.

For DG-6-3-A this makes a plain-borrow call unable to change the header of the
array it is handed. It does not make the call header-inert: a callee still
reaches every module global, so an array that is one stays exposed.

### DG-1-54-A — an imported value keeps its `let` or `var`

Module injection created every imported symbol without the declaration's
mutability, so every import read as immutable to the gates that consult it. An
importer's `n = 5` on a module's `var` was refused, yet `data.append(30)` on
one was accepted (`t630`, `t631`) - and so was `s.items.append(3)` on a
module's `let`, because DG-1-53-A's receiver rule had to skip imports to keep
those two cases. The qualified spelling went further: `s.count = 5` was refused
only by core lowering's fallback check, never by semantics.

**Resolved: an imported symbol carries its declaration's mutability.** In the
importer a module's `var` takes every write its module can make - assignment,
an element or field write, a mutating method, a `ref` argument, `for ref` - and
its `let` refuses all of them, in the plain and the qualified spelling alike.
No rule is specific to imports: the gates that already read `isMutable` give
both answers, and DG-1-53-A's receiver rule loses its exception. This is what
`5-1b` designed when it exported `let` and `var` together - importers read
both and write a `var`, as Python's `module.attr` does - and what its
`GlobalAddr` slot lowering already supported.

Two alternatives were rejected. Making every import read-only would give
modules encapsulated state, changed only through their own functions, but it
breaks `t630` and `t631`, contradicts `5-1b`, and needs a diagnostic of its own
for a property the declaration does not state. Carrying mutability for methods
while still refusing assignment would let a `var` be appended to but not
assigned - one word with two rules, the shape DG-1-53-A rejected. A module that
wants its state private names it with a leading underscore, the one privacy
mechanism the language has; encapsulated public state, if it is ever wanted, is
a contract rule over `let` and `var` alike, and this decision does not
foreclose it.

### DG-2-2-A — a `def` is declared only at the top level, and is refused by name

DG-1-50-A rests on a `def` never being inside a `using` block, and the grammar
enforced that by not parsing one: a `def` in any statement list ended the list,
and the parser reported whatever token it reached next - *Expected `<stmt>`,
got '::'* at the block's closer, or *Expected `<program_body>`, got 'def'* for a
`def` inside a `def`. The grammar language has no directive that attaches a
message of its own to a failure; a parse error is always *Expected X, got Y*.

**Resolved: the grammar parses a `def` in every statement list, and the
block-integrity pass refuses it.** `<def_decl>` is an alternative of
`<block_stmt>`, and the pass - the first of the semantic pipeline in both modes,
the one that already reports an unterminated block - refuses any `def` below a
statement list with *a 'def' cannot be declared inside a 'using' block; declare
'twice' at the top level*, naming the innermost block. Nothing after the pass
ever sees a nested `def`, so no scope, symbol, or lowering rule changes. A
top-level `def` still matches `<top_decl>`'s own alternative first.

The cost is where a forgotten `::` is reported. A `def` that follows an unclosed
`def` body is now parsed into it, so the parse fails at the end of the file
instead of at that `def`; a forgotten `::` on a `using` block was already
reported by the pass as unterminated.

Two alternatives were rejected. Admitting a `def` only directly inside `using`
would have needed a second copy of the statement-list rules with their recovery
boundary, and still left the old message for a `def` in an `if` inside `using`.
A grammar directive for a custom refusal would have kept the error at the
`def` token without the parser accepting anything new, but it is a change to
the grammar language, both parsers and the generator, for all three languages.

**Nested functions stay out, and this does not foreclose them.** Lifting the
refusal is where they would start, but a `def` that works inside a block is
more than that. Without capture - a nested `def` seeing only its parameters and
the file's top-level values - it needs: a link name that is unique, because
today's is the source name and a second `def f` reuses the first one's
function; declaration of a block's `def`s before its statements, as the top
level already has, so one can call another written below it; an export rule
that does not export a module's nested `def`; and a revisit of DG-1-50-A's
location rule, which reads a `Using` scope above a routine as another frame's.
Even then a `def` inside `using` could not read the block's own quantities,
which are frame locals, never globals. Capture - reading the enclosing frame's
locals - needs a static link or a closure environment, its ARC lifetime, a
meaning for a function value that outlives the frame, and an answer for `ref`
and `own` on a captured binding. That is a language feature of its own.

### DG-2-5-A — a unit or dimension name is looked up in a system

Every `basedim`, `dim` and `unit` an import declared went into one table per
attribute, keyed by the bare name, so the last declaration of a name won
everywhere. Importing `physics.units.conv.grav_fps_si_conv`, even aliased or
through another module, made `kilogram`, `mass` and `force` inside `using SI:`
GravFPS's: `mass` was a slug, and `print` named an SI force `pound_force`. The
bridge's own `rule slug = 14.5939029372 * SI.kilogram;` read GravFPS's
`kilogram` unit, so an SI-to-GravFPS rebase did not convert mass.

**Resolved: each system has its own table of names, and a lookup chooses the
table.** `sem::Context::dimNamespaces` maps a system to its names; a name with
two meanings lives in two tables. A `dim` or `unit` belongs to the systems
whose bases cover its vector - not to the system of its file, because one file
may declare two systems and then a `dim` of either. A dimensionless name, or one
no system covers, goes into the system-free table. A lookup walks tiers: the
enclosing `using` block's system, then the systems whose `basedim` is in the
same file, then all systems. The system-free table takes part in each tier.
The first tier that declares the name answers. Two systems declaring a name
alike (`minute`, `second`) is not an ambiguity. Two declaring it differently
is one, refused with *'mass' is declared differently by systems 'GravFPS' and
'SI'*. A rule's `SI.kilogram` is looked up in SI alone. Where a type is shown,
its vector selects the system whose `force` it is.

The same-file tier is what keeps a unit module self-consistent: `cgs_units`
reads its own base `gram` in `dim mass = gram`, though SI's `unit gram` is
already declared when a bridge imports SI first. Outside a `using` block a
`def` signature or a record field may name a unit, which is how
DG-1-50-A left dimension-checked signatures possible, and only agreement makes
a name unambiguous there.

Two alternatives were rejected. Qualifying the existing tables' keys with the
system (`SI·kilogram`) would have kept the context's field types, at the cost
of building and splitting key strings at every one of some sixty sites. Making
an aliased or transitive import export no bare names would have changed what
every import means, broken the cases and the Orbiter example that read the
bridge's units, and still collided when both unit modules are imported
directly.

### DG-1-71-A — declaration-name rules: which sites, and how far no-masking reaches

Two rules govern a declared name. A predefined constant's name - `pi`, `e`,
`I` - may not be redeclared, and BUCHAR has no masking of names. Both had been
enforced by enumerating node types, and each enumeration missed sites: a
parameter, a `def`, a `type`, an `expr` formal and a symbolic range index could
take `e`, and nothing refused an inner declaration hiding an outer one, or even
a second declaration of a name in one scope, which silently reused the first
declaration's symbol. A `def pi()` reached LLVM as a call that failed
verification.

**Resolved: the rules are read from the declarations, not from node types.**
Every site that declares a name leaves a symbol whose declaring node is known,
so one walk over the tree, consulting a table of those nodes, applies the
reserved-name rule to every declaration and the no-masking rule to every value
declaration. A new declaring site is covered without being named. A second
declaration in one scope - of a value, a `def` or a `type` - is a diagnostic of
its own, and it subsumes the `for` loop's older element-and-index duplicate
check. A second `def f` had been dropped silently, and a `var f` after a
`def f` reached BIR as a function address.

**No-masking spans one frame.** A frame is a `def` body with its parameters, or
the top-level code. Inside it, a block, loop, `with` or `case type` binding may
not reuse the name of a value an enclosing scope of the frame declared before
it; sibling scopes may. A `def`'s parameters and locals may reuse a top-level
name. Three reaches were weighed:

- *Frame-bounded* (chosen). Moves the cases that hide a top-level value from a
  top-level block - a `with` binding and a `using`-block `expr` among them -
  and keeps a `def`'s parameter names independent of what the file and its
  imports happen to declare.
- *Global*. Also refuses a parameter or local named like an earlier top-level
  or imported value. An import could then forbid a parameter name in an
  unrelated function, and ordinary parameter names in the suite moved with it.
- *Frame-bounded with `with` exempt*. Kept the documented `with` shadow, but
  exempted the one construct that exists to introduce names, so a binding
  could still silently stand in for a value.

**A symbolic binder is a declaration for the reserved-name rule only.** A range
index (`@sum[k = a..b]`, `@product`, `@table`, a definite `@integrate`) and an
`expr` formal may not take a predefined constant's name - `@sum[I = 1..2](I)`
summed the indices and never meant the imaginary unit. They stay exempt from
no-masking: each is the dummy variable of a compile-time term, an `expr`
formal deliberately wins over a same-named value, and a range index is
eliminated before scopes exist, so holding it to the rule would need a lexical
scope pass of its own inside the symbolic VM. A bare parameter such as the `x`
of `@d[x]` names a free symbol and binds nothing.

A record field and a constructor label are member names, not declarations.
Name resolution now leaves both unbound, so a field may be named `e`.

### DG-1-83-A — a `variant` argument converts as an initializer does

`var v: variant = 7`, `v = 2.5`, `return "x"` from a `-> variant` routine, a
record field and `list.append` all boxed a scalar into the variant they
targeted; `f(7)` against `def f(v: variant)` alone refused it, with a second
report of the same argument as `'error'`. Accepting it required lowering too:
core passes a variant parameter by address, so admitting the argument at
semantics alone would have spilled an `i64` into the tag/payload slot.

Chosen: **A by-value `variant` parameter accepts whatever a `variant` variable
accepts.** The guide states one rule for every target. A `ref variant`
parameter aliases storage, and boxing makes a new variant, so it accepts a
variant lvalue only — `ref whole` with `whole: int` was accepted before this
gate and crashed when the callee stored a string through it.

- Core's call check admits a by-value tagged-union parameter when its existing
  by-value rules admit one of the alternatives. It names no language, and it
  only answers whether the argument may cross. Which alternative is selected
  stays BUCHAR's question (`int8` selects `int`, a fixed string `string`).
- BUCHAR's call op boxes the argument into a staging buffer before the core
  call and registers the buffer with the statement drain, as a container's
  staging buffer is. Both engines dispatch that op, so the modes cannot differ.

Rejected:

- **No conversion; the caller passes a variant.** Smaller, but `return 7` would
  box while `f(7)` would not, and every caller would need a named temporary.
- **A BUCHAR flag on the core argument check that defers union parameters to
  the language hook.** The same behaviour through a new semantic-op argument
  in both packages, and a language that set the flag without a hook would
  accept every argument.

### DG-1-84-A — an aggregate's components are never converted

`buchar_types_compatible` compared an aggregate's components with the rule it
uses for a whole value, which converts: `int` widens to `float`, a fixed string
becomes a `string`, a scalar is boxed into a `variant`. An aggregate is copied
or aliased whole, so nothing performed the conversion, and the bits were read
as the other type. `ref whole` filled a `ref float`; a `tuple[int, int]` filled
a `tuple[int, float]` by declaration, assignment and unpacking; a
`vector[int, 2]` filled a `vector[float, 2]`; `def(int) -> int` filled a
`def(float) -> int`; a `tuple[int, string]` filled a `tuple[int, string[8]]`.
A `list` escaped only because its type's name happens to carry its element.

Chosen: **compare a component in place.** One mode of the one predicate,
taken by every recursion into a component - a referent, a tuple element, a
collection element, a function parameter. In place, a number matches only the
same domain and width, a string only the same kind and capacity, a variant only
itself, and a plain number never takes a unit. A literal still converts,
because its own type is rewritten to the slots it fills before the question is
asked. That now includes an unpacking declaration's annotation and an
unpacking assignment's targets. A non-literal tuple of other element types is
refused, as `list[float] = list[int]` already was.

Rejected:

- **Convert an unpacked element in lowering.** The targets are fresh scalars,
  so the conversion is meaningful. But an unpack would then follow a different
  rule from the whole-tuple copy beside it, and it would put BUCHAR's lowering
  in class L for a rule that semantics already states.
- **Fix the two reported arms only.** A smaller diff, which would leave
  `dynarray`, function values, string kinds and non-literal tuples silently
  wrong under the same mechanism.

A parenthesized tuple of targets, `(a, b) = (b, a)`, is a tuple literal on the
left of `=`. It parsed and did nothing, as `3 = a` did. Both are refused. The
documented unpacking form takes no parentheses, so admitting the parenthesized
one would be new syntax rather than a repair.

## Modules and the standard library

### DG-7-4-A — a module's name follows its folder

A module is named by its path: `import physics.units.si_units;` loads
`physics/units/si_units.bu`, and that file declares
`module physics.units.si_units;`. The directory tree is the namespace, matching
the two-level `Package`Subpackage`` convention the Wolfram Language sources this
library draws from already use.

A flat global namespace was rejected because the candidate library is roughly
forty further modules whose natural names collide several times over — `grid`,
`heap`, `solve`, `waves`, `signal`, and `scheme` each occur in more than one
subject — so a folder tree that the name does not follow would organise the
files without organising the names. Encoding the folder in a flat filename
(`physics_units_si_units.bu`) was rejected because the tree then duplicates
what the name already spells.

The decision was taken early deliberately. Renaming module identities costs one
edit per importing file, and that count only grows: with new stdlib modules, and
invisibly with every program written outside this repository. Nothing about the
migration gets cheaper by waiting.

The short handle at the use site already exists. `BUCHAR/3-10` shipped
`import <module> as <alias>;` with qualified-only access, so a long path is
written once per file and never at a use site.

### DG-7-4-B — the library root is discovered, not assumed

Module roots come from an ordered list: a repeatable `-I`/`--module-path`
option, then a `BUCHAR_MODULE_PATH` environment list, then the executable's own
installation, then the working directory. Resolution tries the importing file's
own directory first, then each root in order.

Deriving the root from the process working directory alone — the original
behaviour — was rejected because it makes `import sparse;` depend on where the
compiler happens to be invoked from, which no source file can state and no
diagnostic can explain. Deriving it only from the existing `--languages-dir`
was rejected as insufficient: a third-party BUCHAR library has no reason to live
under a directory whose purpose is language manifests.

The search-path list is language-neutral and belongs to the chassis, so
PASCALLI's unit resolution — which has no library root at all — can adopt it
without a second mechanism.

### DG-7-4-C — the tree is the authority for what a root contains

A root is searched by joining the module path to it, and the first root that
holds the file wins. No index file and no compiled-in subdirectory list
mediates: adding a folder requires no registration anywhere. Both alternatives
were rejected as hand-maintained sites that must track a tree they cannot see,
which is a class of drift this repository has paid for repeatedly.

### DG-7-4-D — folders name subjects

The top level is `math`, `physics`, `pde`, `optics`, `chem`, `data`, and `io`.
Mirroring the originating Wolfram package names was rejected because those
names record provenance rather than content, and — since an import is not
transitive and BUCHAR has no re-export — a folder name is read by users at
every import line. A shallower tree with everything numerical under `math` was
rejected because it reproduces one undifferentiated directory a level down.

### DG-7-4-E — conversion bridges are their own folder

Unit-system definitions live in `physics/units/` and the conversion bridges in
`physics/units/conv/`. A bridge declares only `rules A -> B`, which is a
different kind of file from a system definition, and the folder makes the `_conv`
filename suffix that already distinguished them redundant.

### DG-7-14-A — a plot is SVG geometry computed in BUCHAR

Resolved (2026-09-23) for `BUCHAR/7-14`: the module computes scales, ticks,
anchors and paths itself and emits SVG markup, wrapped in HTML when a page is
wanted. The artefact is a vector document, so it opens in a browser, in Inkscape
— already a build dependency — and in a paper, and prints at any size. Every
drawing decision stays in BUCHAR, where the harness can test it, and a PDF or
PNG backend later reuses the geometry layer rather than restating it.

Rejected: **HTML carrying a JavaScript renderer** as string constants inside the
module. It buys interactivity and animation cheaply, but it moves the drawing
algorithm into a second language the harness cannot reach, against the rule that
representation is builtin and algorithms are BUCHAR, and its output is a plot
only while a browser runs it. Rejected: **direct PDF**, which is tractable over
the base-14 fonts but supports neither live refresh nor animation and answers a
narrower question than SVG, which converts to PDF anyway. Rejected as the
deliverable, though worth doing beside it: **numbers only**, rendered by an
external tool, which is fifty lines of shipped builtins and is not a BUCHAR
module.

Deferred rather than rejected: **the program serving its own numbers over a
loopback HTTP port**, which is strictly better than any file for live work —
nothing half-written is ever observed, scroll and zoom survive an update, and
only new points travel. It is unreachable from BUCHAR library code because
there is no socket fragment, so it becomes `BUCLE/NETWORKING` and a successor
surface phase. The asymmetry that decides it: a `<meta http-equiv="refresh">`
is a navigation, which `file://` permits, while `fetch` is a subresource
request from an opaque origin, which it refuses. SVG geometry is a transport-
neutral value, so this resolution keeps that path open.

### DG-7-14-B — plotting is two modules under `io/plot/`

Resolved (2026-09-23): `io/plot/svg.bu` carries the primitives — the byte
buffer, colour, line, polyline, text, circle, rect and path — and
`io/plot/listplot.bu` carries scales, ticks, axis labels, legend and the plot
itself. The layering is what makes the epilog honest: graphics drawn over a
plot are the same primitives the plotter uses, called in data coordinates,
rather than a private vocabulary invented for the purpose. `pde.fdm` over
`math.sparse` already proves a library module may import another.

The plot layer is named for what it provides, not for its folder. DG-7-4-D
resolved that a folder name is read at every import line, and BUCHAR has no
re-export, so `import io.plot.plot;` would charge that stutter to every user;
`import io.plot.listplot;` does not, and names the Wolfram operation the module
answers to. The third level follows `physics/units/conv/` and
`physics/materials/`.

Rejected: a **top-level `graphics/`** folder, which matches the Wolfram area
name but duplicates the repository root's `graphics/`, where the brand marks sit
under `LicenseRef-BUCHAR-marks` rather than the source licence. That is not a
mechanical conflict — `check_license_notices.py` names `graphics/LICENSE` as an
exact path — but a future publication filter or licence rule written as a glob
would catch both, and the licence campaign should not have to defend the name.
Rejected: **`viz/`**, a clipping where the tree uses plain words, colliding with
the English *viz.* Rejected: **one module**, which leaves the epilog without
primitives to be made of.

### DG-7-14-C — a series is a record, not an offset into a shared buffer

Resolved (2026-09-23): the builder holds a `list` of per-series records, each
carrying its own `x` and `y` alongside its style and legend label. `fdm_history`
already proves a record with resizable fields crosses a module boundary, so the
safety argument for the alternative is weaker than it looks.

Rejected: **flat concatenated buffers with an offsets array**, where every field
is scalar. It is marginally safer and materially worse to read, and it puts
index bookkeeping into every routine that walks a series — the kind of cost that
is paid once in writing and forever in maintenance.

### DG-7-14-D — the first plot is static

Resolved (2026-09-23): `BUCHAR/7-14` ships the static plot, and both live
refresh and the frame player belong to a successor phase. The reason is not
scope discipline alone. Live refresh through a file is a workaround for having
only a file to communicate through, and every one of its defects — the
half-written document, the lost scroll position, the whole-document rewrite —
disappears once the program can serve. Building it now would mean building it
twice. A self-contained frame player survives either way, because a server
cannot be emailed and a result that cannot be sent is not finished.

### DG-7-15-A — a frame is a data layer, and the furniture is drawn once

Resolved (2026-09-25) for `BUCHAR/7-15`: a film is one SVG root holding N + 2
groups — the furniture below the data, one group per frame, the legend above —
and the page displays one frame group at a time. The frames are pre-drawn by
`io.plot.listplot`, so the page's script sets `display` and computes nothing.

The measurement that decides it: a 200-point two-curve frame is 11.5 KB, of
which 6.1 KB is furniture that does not change between frames and 13.5 bytes
per point is data that does. Repeating the furniture N times is therefore most
of what a naive film costs at the sizes a solve actually produces, and hoisting
it once recovers that without moving any drawing into the page. `DG-7-16-B`
had already split the layout into a display list bracketed by a clip push and
its pop, so the seam this needs was structural rather than invented: the three
layers concatenate to exactly the list the one-pass function still returns, and
`t1121` asserts that entry for entry.

Rejected: **frames as coordinate arrays rendered by the page**, which is
smaller again and buys smooth interpolation, but is the option `DG-7-14-A`
refused — it moves scales, ticks and path building into a second language the
harness cannot reach, and a film would then be a plot only while a browser ran
it. The gate expected this answer might legitimately differ here; it does not,
because a *visibility toggle* is not a renderer and gets the size benefit
anyway. Rejected: **a whole rendered document per frame**, which keeps frames
independent and costs about three times as much at typical sizes.

The price of drawing furniture once is that a film has ONE range, taken over
every frame at once rather than per frame. That is a restriction and also the
reason the result is readable: axes that rescale per frame slide about under
the curve and hide the very evolution the film exists to show. Where the
quantity decays, an explicit range is required, since autoscaling renormalises
the peak at every step.

The budget the gate asked for lives in `film_options` as `max_frames` and
`max_points`, defaulting to 600 and 300000 — about four megabytes. A film at
either limit keeps what it has, answers `false`, counts the refusal, and states
the count on the page, because a truncated run that says nothing is worse than
one that stops.

### DG-7-15-B — recording and serving are two objects

Resolved (2026-09-25): `io.plot.film` accumulates frames and writes a page;
serving, when it exists, is a separate module used beside it. The player
therefore has no socket dependency, works on a machine with no networking, and
ships without waiting for the other half — which is what the phase asked of
this gate.

Rejected: **one surface covering both**, which couples the player to the socket
surface and would have blocked the deliverable behind the harder half.
Rejected: **a server reading the film**, which is elegant — one `film_frame`
per step, the film as the single accumulation point — but the two have
different lifetimes: a film is bounded by its budget and a server runs
unbounded, so a film-backed server is bounded by nothing.

### DG-7-15-C — the fallback is asked for, not automatic

Resolved (2026-09-25): a program that cannot serve branches to
`plot_write_html_refresh` itself, and the guide and the reference page state
what that regime costs. Rejected: **an automatic silent fallback**, on its own
terms rather than on taste — the two regimes need *different* caller loops, one
polling and one rewriting a file, so a silent fallback leaves the loop wrong in
whichever case it did not get. Rejected: **a `watch` object owning both**,
which fixes the loop shape but hides the thing serving exists for; a caller who
does not ask which regime it got has silently lost scroll position and zoom.

The defects the gate asked to have stated are real and were confirmed against
the builtin table rather than assumed: there is no `rename` and no `flush`
anywhere in it, so a replacement cannot be made atomic and the whole document
goes out in one `writebytes` call — a torn-read window one write wide rather
than zero. A reloading page also loses scroll position and zoom on every
update and rewrites the whole document however little changed.

**The serving half is deferred, and not for scheduling reasons.** A BUCHAR
library module cannot hold or receive a socket handle today. A bare `listener`
as a module parameter or return is correctly refused; a *record containing*
one passes the signature check and then miscompiles, because the guard inspects
the signature's type spec and nothing walks record fields. Measured: a
`BIR->LLVM: missing SSA value` diagnostic with a garbage value, a leaked
handle, and — with `file` in place of `listener` — a field whose type is lost
entirely. It is general to `TypeKind::Resource` rather than specific to
sockets, so it reaches any module exposing a record with an open file in it.
`BUCHAR/1-39` recorded that `1-18A` added `Resource` to `isArcOwning` and the
release side while "every list of kinds that TAKES ownership was left as it
was", and fixed two such omissions; this is a third, in a file that phase never
touched. The fix is `module_resolution_pass.cpp`'s, which is a different write
set from this phase's, so it belongs to a successor rather than to `7-15`.

### DG-7-16-A — the second backend is PDF, and only PDF

Resolved (2026-09-24) for `BUCHAR/7-16`: the phase ships `io/plot/pdf.bu` and
no raster writer. PDF is what a journal asks for, and a program that writes its
own needs no converter on a machine that has none — which is the only situation
where a self-contained writer earns anything, since a browser or Inkscape
already converts the SVG for everyone else.

Rejected: **PNG beside it**, on two measurements rather than on scope. BUCHAR
has no bitwise operator and no bit builtin — the grammar, the guide's operator
list and `BuiltinKind` all agree — and PNG's CRC-32 is XOR-defined per byte, so
every byte of an 800x500 image would cost a 32-bit exclusive-or synthesised from
`% 2` and `// 2`. (That first measurement no longer holds: BUCHAR/1-60 added
`xor` and the shifts. The second, below, is unchanged.) That is ugly rather than
fatal. What is fatal is that a raster
must rasterise GLYPHS: the base-14 argument that makes PDF cheap — name
Helvetica, embed nothing — has no raster analogue, so a PNG backend either
ships a bitmap font inside the standard library or writes a plot with no title,
no tick labels and no legend. Rejected: **PNG without text**, which is not a
plot. Rejected: **PNG with an embedded glyph table**, which roughly doubles the
phase and puts a font asset in a tree that has never held one.

PNG therefore returns to the unowned plotting follow-ups carrying the glyph
finding, so whoever reopens it starts from the real cost rather than deriving it
again.

### DG-7-16-B — one geometry pass, two writers

Resolved (2026-09-24): the drawing functions stop writing markup and build a
device-space display list, which `io.plot.svg` and `io.plot.pdf` each render.
`DG-7-14-A` promised that a later backend would reuse the geometry layer rather
than restate it, and this is the shape that keeps the promise: with one layout
pass the two documents cannot place anything differently, and a harness case can
say so by counting the list and both documents.

What `BUCHAR/7-14` actually left backend-neutral was narrower than that sentence
implies. `_make_frame`, `_data_bounds`, `_pad_range`, `_ticks`, `_nice_step`,
`_axis_value`, `_mapx` and `_mapy` are pure and were reusable as written. All
five of `_draw_axes`, `_draw_series`, `_draw_epilog`, `_draw_legend` and
`_render` took a sink and called `svg_*` directly, so the SCALE layer was
shared and the LAYOUT layer was not.

Rejected: **a second `_draw_*` set** over the shared frame, which duplicates
roughly 175 lines of layout arithmetic. The objection is not the duplication but
that nothing would catch a drift between the copies: the SVG is the document
that gets looked at, so a divergence in the PDF would be found by a reader
rather than by a test. Rejected: **parameterising the drawing functions over a
backend**, which BUCHAR cannot express at library level — there is no interface
or vtable, and `variant` carries only scalars.

A polyline is the one primitive that does not fit a flat record, since a curve
holds as many points as the solve produced. It is a RUN in the list —
`g_poly_begin`, one `g_poly_point` per vertex, `g_poly_end` — rather than a
single entry carrying a vector pair, because every non-polyline entry would then
carry two empty vectors and a series drawn with markers produces one entry per
point.

### DG-7-16-C — text is measured, not estimated

Resolved (2026-09-24): `io.plot.canvas` carries the published Adobe Helvetica
advance widths for ASCII 32..126, and `canvas_text_width` sums them.

This gate was not in the phase's queue entry and the phase could not avoid it.
SVG takes `text-anchor="middle"` and lets the renderer measure; **a PDF has no
anchor**, so every centred tick label and every right-anchored y label is placed
by a width the writer computes or it is not placed correctly at all. A metric
was therefore owed whatever was decided.

Given that, the published table costs a 95-entry list and one sum, and it is
EXACT for the PDF, because that document names Helvetica and embeds nothing. It
is also a far better approximation for the SVG than what preceded it. So it
closes the standing plotting follow-up *the legend box is sized by estimate* for
both backends at once: the box was the longest label times `0.58` per character,
which charges ten `i`s and ten `W`s the same 69.6 points against true widths of
26.6 and 113.3 — the second overhanging its box, which is exactly what that
follow-up reported.

Rejected: **reusing the `0.58` constant**, which would have reproduced the
overhang in the PDF as well and left the follow-up open. Rejected: **the full
base-14 metric set**, thirteen tables for fonts nothing names.

The SVG writer keeps `text-anchor` rather than pre-shifting by the measured
width, although sharing one placement would make the documents agree to the
point. The reason is that `font-family="sans-serif"` is whatever the reading
machine has, so the renderer's own measurement is better information than this
table; the PDF names Helvetica, so there the table is better. Each backend
places text with the best information available to it, and the residual
disagreement is bounded by how far a machine's default sans-serif sits from
Helvetica.

### DG-7-16-D — the shared layer is a fourth module, `io/plot/canvas.bu`

Resolved (2026-09-24): the byte sink, the file door, the status enum, the
display list and the text metric move out of `io.plot.svg` into
`io.plot.canvas`. `io.plot.svg` and `io.plot.pdf` import it as peers and neither
imports the other; `io.plot.listplot` imports all three.

The forcing question is that the PDF writer needs the growable byte buffer and
the one door to a file, and both lived in the SVG module. Rejected: **leaving
them there and having `pdf.bu` import `svg.bu`**, which costs nothing to write
and makes the PDF backend depend on the SVG backend for no reason beyond
history, while `io.plot.svg` quietly becomes *SVG, plus the shared byte door* —
a name that has stopped describing its contents. Rejected: **a private sink in
`pdf.bu`**, two copies of the buffer and the door, which is the duplication
`DG-7-14-B` refused when it declined to give the epilog a private vocabulary.

The cost is one rename, `svg_status` to `canvas_status`, at eighteen annotation
sites. It was affordable because nothing outside the library imported
`io.plot.svg` at all — every caller reaches the status through
`io.plot.listplot` and answers it with `plot_ok` — and because the enumerator
ORDER is preserved, so no golden that prints `ord(status)` moved.

`DG-7-14-B` argued about folder depth and about naming a module for its folder;
it did not argue for exactly two modules, and four at this depth changes neither
of the things it decided.

## The example corpus

### DG-EX-A — the corpus is `examples/`, not `demos/`

It is the directory a reader looks for, matching Rust, Go, LLVM, and most
language repositories, and the two words promise different things: a *demo* is
run by its author to show what a system can do, an *example* is read and copied
by someone solving their own problem. The stated purpose is the second. The
tree read like scratch because it was scratch, not because of its name, so a
rename would have cost the `launch.json` paths and bought nothing the
reorganisation did not already buy. A showcase category, if one is ever wanted,
becomes `examples/showcase/` rather than a second top-level tree competing for
the same reader.

### DG-EX-B — the language level stays in the path

`examples/buchar/basic/`, with PASCALLI and BUBAS keeping their own trees.
Promoting BUCHAR to the root was rejected because `examples/math/` beside
`examples/bubas/` runs two different axes along one directory level, and a
reader cannot tell which axis a name belongs to. Keeping the level also lets
either other language grow bundles later with no second reorganisation.

### DG-EX-C — an example compiles and runs, and asserts nothing

`tests/examples/check_examples.py` compiles every example, runs it, and fails
on a non-zero exit or a crash. There are no goldens, so an example's printed
text is free to change with no maintenance and no `update` step; its expected
output lives in the file as a trailing comment, matching the convention the
language guide already uses, so a reader sees what a program should print
without running it and no second file has to be kept in step.

Leaving the corpus unchecked was rejected by measurement: three of the eight
BUCHAR examples did not compile, each for a reason unrelated to what it taught,
and a reader meeting a broken file cannot tell by reading it whether the
language or the example is at fault. Full goldens were rejected because they
turn every example into the test case it is meant not to be.

**There are no negative examples**, and this is the part of the gate that did
not survive contact with the corpus. An example that fails on purpose — one
that does not compile, or that stops at run time to show a diagnostic — is
indistinguishable, by reading, from one that is simply broken, which is the
same confusion the checker exists to remove and merely relocates it from the
tree to the reader's head. A diagnostic worth demonstrating is demonstrated by
a case under `tests/buchar/cases/`, where a golden states exactly what the
compiler must print. So the checker carries no `expect_error` marker: within
`examples/`, a failure is a failure.

### DG-EX-D — five bundles, split by the reader's question

`basic` (how do I write BUCHAR at all), `physics` (why would I use this instead
of C++ or Python), `math` (can it do real numerical work), `symbolic` (what can
it do that nothing else can), and `data` (how do I get my data in and out). The
split is by what a reader arrives wanting, not by which language feature is
exercised, which is what separates an example from a test case. A graphics or
reporting bundle is not proposed: BUCHAR has no plotting surface, and an example
that shelled out to one would teach the shelling out.
### DG-3-12-A — a module path has one representation

`import` and `module` carry their path as a `PATH` chain of `IdentifierASTNode`
segments, and the string field that used to hold the name is gone. One helper,
`module_path_text`, joins the chain with `.` and is the only definition of a
module's spelling; module resolution, the import hooks, the Symbolic VM's alias
scope, and lowering's link names all read it.

Keeping the string for the first segment and adding the chain only for the tail
was rejected: a consumer that read the string and forgot the chain would resolve
`physics.units.si_units` as `physics` - a wrong module that compiles, rather than
a failure. Keeping the string and having semantics write the joined path back
into it was rejected twice over: the formatter runs on a freshly parsed tree
with no semantic pass, so it needs the chain anyway, and a field that is
authoritative only after a pass has run is a trap for every later reader.

The removal is loud at run time rather than at compile time. Every consumer
reads the field by name through the reflective AST API, so a missed one compiles
and reads an empty name, which fails as `module not found` or a name mismatch.
What makes the removal complete is that no source reads the old field names at
all.

A segment is an identifier with the `module_path` role, so name resolution skips
it the way it skips any other structural name. A segment names a directory or a
file, never a value, and without the role a path segment would bind to — or be
reported as a forward reference to — a variable of the same name.

### DG-3-12-B — the modules of one program have distinct file names

Two modules whose paths end in the same file name - `a.x` and `b.x` - are a
source-located error, and so is a module sharing the program's own file name.
The comparison folds ASCII case.

This is a rule about the build, not about names. A program is compiled to one
object per file, named by the file name alone, so `a.x` and `b.x` would both
produce `x.obj` and one would overwrite the other. Before module names became
paths this could not happen, because a bare name could reach only one file.

Leaving it undiagnosed was rejected because the failure would surface at link
time naming neither import. Deriving object names from the module path instead
was rejected for this phase: it is the correct fix at the root, but it belongs
to the compile engine and the link line rather than to BUCHAR, and the rule can
be lifted without breaking any program once that change exists.

## Symbolic VM

### DG-3-F — canonical algebraic decision layer

BUCHAR uses a separate canonical polynomial/rational view as a decision
procedure while retaining source-shaped terms for rendering and materialisation.
Making the source term permanently canonical was rejected because it loses
intentional structure; local rewrite rules alone were rejected because they
cannot reliably decide algebraic equality. Simplification chooses among proven
equivalent candidates by accuracy and cost rather than by visual compactness.

### DG-3-W — unapplied symbolic names

A symbolic declaration with formals may stand bare only as the complete operand
of an operator that binds those formals. Elsewhere it must be applied. Letting a
bare declaration splice by name was rejected because caller spelling can capture
or silently zero a dependency. A nullary `expr` is rewritten to its zero-argument
application and is therefore a usable symbolic constant.

### DG-3-J — `@compile` and common-subexpression elimination

The proposed `@compile` operator was not adopted. Statement splicing shipped for
the consumers that actually require declarations, while CSE remains a backend
optimisation. A source operator controlling backend extraction would expose an
unstable cost model and duplicate work that belongs after BIR formation.

### DG-5-J — `derive`

`derive` is a closed compile-time recipe, not a general compile-time language.
Its body binds `expr` values and admits only explicitly statement-capable
symbolic effects. Outputs are named in the declaration header rather than
returned, and replay produces ordinary expression declarations. Runtime
statements and unbounded loops were rejected because they turn compilation into
a second execution environment with no termination boundary.

### DG-3-Y — exhaustive term-kind handling

The VM uses one `visitTerm` dispatcher tied to `TermKind::Count_`; every
representation visitor must handle a new kind. Enabling one compiler warning was
rejected as build-configuration-dependent, and independent switches were
rejected because defaults can silently treat a new kind as an existing one.
Sort policy is centralised separately through `sortOf` and algebraic guards.

### DG-3-Z — compile-time string representation

A compile-time string is one inert `Str` atom, and `+` beside a string folds
where it is written rather than building a node. A deferred concatenation was
rejected because `Add` is n-ary and unordered while concatenation is not
commutative, so a deferred form riding on the arithmetic algebra could
canonicalise `"Hello, " + name` into `name + "Hello, "` — a silent wrong answer
— and giving it a separate ordered kind would cost every arithmetic site and the
whole polynomial layer a refusal for a capability no consumer wants: building a
string over a formal that is still free. Representing a string as a listing of
character codes was rejected because it makes `@part` sort-changing, needs a
listing target to print, and stops a string being an atom `@log` can render.

The cost is stated rather than hidden: a string expression over an unbound
formal cannot be built, only evaluated once the formal is bound.

`Sort::String` is not an algebraic operand but is materialisable, which is the
distinction the sort layer had not yet had to make — admissibility as a summand
and compilability into ordinary AST are different questions, and a string is the
first kind that answers them differently. `ResultRule::AlgebraicExpression`
therefore admits `StringLiteralASTNode`, as it already admits four listing
shapes; the rule decides which nodes are a legal ordinary-value root, and `Sort`
decides algebraicity.

The **hygiene boundary is one-way and settled**: a term becomes a string, a
string never becomes an identifier. There is no `@symbol`, no `@name`, no
`@eval`, and no operator whose result is spliced back as source. It is the same
hole D's `mixin`, Lisp's `string->symbol` and Mathematica's `ToExpression` each
open, and closing it is what keeps the compile-time evaluator from becoming a
token-level macro language. It also protects DG-3-W's anti-capture guarantee,
which rests on a name being written rather than computed, and leaves the
unknown-identifier check able to reason over the declared name set.

`@slice`'s range is a named `chars = a..b` parameter rather than a bare
`@slice[a..b]`, because a parameter key is a single identifier terminal — the
constraint `@part[1]` and DG-3-K already met. Both earlier answers moved the
value into an operand; that is unavailable here, because `..` is not an
expression operator and `@slice(s, a, b)` would state the bounds with nothing in
the syntax saying whether the upper one is included. The range stays closed, as
every other `..` in BUCHAR is (DG-5-W).

### DG-3-AC — `Undefined`

Every proved non-finite numeric fold becomes the absorbing `Undefined` term:
poles, numeric domain failures, overflow, and indeterminate combinations. A call
with unresolved symbolic operands stays source-shaped because failure is not yet
proved. This stricter compile-time boundary was chosen over inheriting runtime
IEEE behaviour because materialising a known invalid symbolic result would hide
the point at which the proof failed.

### DG-3-AA — `derive` arguments and capture

A recipe is transparent to free symbols not bound by its formals. Arguments are
already-built terms and are never re-resolved inside the recipe, so same-spelled
locals cannot capture them. Requiring output formals to match occurring symbols
was tried and withdrawn: a valid specialisation can eliminate a dependency, and
the same observable shape also describes the common placeholder mistake. No
sound predicate separates them; `@log` provides explicit replay-time inspection.

### DG-3-AB — imported symbolic bodies

Imported `expr` and `derive` bodies are analysed in their defining module and
retained for replay. Serialising a typed symbolic package was rejected because
the existing AST plus scope facts already carry the source identity and lexical
environment; reparsing in the importer would lose both and duplicate semantics.

### DG-3-AE — qualified module imports

Resolved for BUCHAR/3-10: `import m as mx;` binds the module only as `mx`; it
does not also inject `m`'s exports as unqualified names. Conversely, the legacy
`import m;` form remains flat-only and does not acquire `m.name`. These two
forms therefore choose one lookup surface each, rather than exposing two routes
whose collision rules could disagree.

A module alias and an ordinary value binding may not share a visible name in
the importing file, including through a nested local, parameter, or another
import. Duplicate aliases are rejected too. Rejecting the declaration was
chosen over either context-sensitive precedence rule: `mx.name` has one reading
everywhere in an accepted program, and adding a nearer declaration cannot
silently turn a module lookup into aggregate member access or vice versa.

Alias state stays language-owned and importer-specific. It is reconstructed
from each root's own `UsesDeclarationASTNode` chain and the already resolved
module scopes, following the edge-recovery design established by BUCHAR/3-9.
A core `sem::Context` alias table was rejected because it would make every
language preserve BUCHAR policy across the dynamic interpreter reset and would
still need per-importer partitioning.

Qualification also survives the native ABI boundary. Every exported module
function and global receives a deterministic BUCHAR-owned link name whose
module, role, and source-name components are length-prefixed; lifecycle entry
points use the same mapping under a distinct role. The length prefixes are what
make the spelling injective, so a program declaration cannot accidentally
reproduce a module export's native spelling whatever the module string contains
(BUCHAR/7-4, F2). Source names remain unchanged in lookup and diagnostics.

The question this reasoning did not ask is what a program declaration collides
with when it is *not* an export. Until BUCHAR/1-42 an unexported top-level
`let`/`var`/`def` — every declaration in a program file, and a `_`-prefixed one
in a unit — kept its bare source spelling, and the module it landed in also held
the whole runtime. Those names now take core's language-neutral
`impl_source_link_name`; DG-1-42-A and DG-1-42-B in `docs/decisions/lowering.md` own the
reasoning, because the defect and the repair were core's rather than BUCHAR's. Keeping raw export names was rejected because two valid
qualified imports could then resolve unambiguously in semantics yet collide in
the linker or JIT. Program-time object rewriting was rejected as cross-component
infrastructure for a namespace fact already known during language lowering.

### DG-3-AD — `@dimcheck` abstract-domain boundaries

`@dimcheck` remains an abstract interpretation over dimensions and listing
shape, not a second exact-expression evaluator. `@numerator` and
`@denominator` are therefore permanently refused: their results require the
factor partition of the simplified expression, while the dimension domain has
already combined those factors into one vector. Reconstructing an exact term
would duplicate and couple the algebraic interpreter.

`@load` is also permanently refused. A `.buex` artifact stores an expression
and its formal interface, not a dimension contract; reparsing and materialising
that expression inside the checker would turn persistence into a second
semantic pipeline. `@snapshot` remains dimension-transparent because it returns
the expression it saves.

Tables, sums, and products take the narrower exact rule: definition-time-known
ranges are enumerated deterministically with the existing size bound. A range
depending on a replay-time formal is rejected. A symbolic cardinality domain
was rejected as disproportionate when the source already has an exact
compile-time form and an honest refusal for the other case.

### DG-9-1-A — three names in the dimensionless set that were not callable

`mathFnsRequiringDimensionless()` was authored from the mathematical class
"transcendental, trig, exp-log" rather than from BUCHAR's callable vocabulary,
so it named `log`, `log2` and `atan2` while each answered `is not callable`.
Three of its original twelve members were in that position; `asin`, `acos` and
`atan` were bound later and caught up, and these three had not.

Dropping all three was rejected. Neither `atan2` nor `log2` was abandoned or
lost to a toolchain change — no `BuiltinKind::Atan2` or `::Log2` has ever
existed — and the reason the set anticipated them is that they belong in it.
`atan2` in particular is not a convenience: `atan(y / x)` cannot resolve the
quadrant, because forming the ratio discards the two signs that decide it, so
the second quadrant and the fourth arrive as the same argument.

`atan2` and `log2` are therefore bound, and `log` is dropped. `log` is the only
one of the three carrying a naming question rather than an implementation: with
`ln` and `log10` already spelled, a bound `log` must either duplicate one of
them or become a two-argument `log(base, x)`, and BUCHAR needs neither. The set
now names exactly the twelve callable one-argument functions, so its name can be
read literally.

Binding cost less than the coverage phase's estimate, in a way worth recording.
`atan2` needed no new platform door — `bucle_rt_atan2` has existed since
BUCHAR/1-3D, where the principal argument of a complex number is this function,
so every program using complex numbers already linked it — and its lowering is
the two-operand shape `min` and `max` carry, minus their domain selection. Only
`log2` added a genuinely new demand on the C runtime.

### DG-9-1-B — `atan2` requires agreement, not dimensionlessness

`atan2` is the one checked math builtin whose arguments may carry a dimension,
and it left `mathFnsRequiringDimensionless()` rather than joining it.

Its two operands are a ratio rather than an argument each: only `y / x` has to
cancel. Two lengths are therefore an admissible pair, and the angle that comes
back is dimensionless whatever they measured. Requiring each argument to be
dimensionless was rejected because it refuses the case the function exists for —
the quadrant-correct direction of a 2-D displacement, whose components are as
dimensioned as any other measurement — and would force `atan2(dy / meter,
dx / meter)`, which is noise that also loses the quadrant when the two units
differ. Accepting anything was rejected for the obvious reason: it permits
`atan2(seconds, meters)`.

The contract is the one `abs`, `min` and `max` already carry in both modes —
`requireEqual` rather than `requireDimensionless` — and differs from theirs only
in the result. They hand back their operands' dimension; an angle has none.

This also re-reads a finding BUCHAR/7-6 left open. That phase recorded that the
concrete hook read one `ARGS` entry while `@dimcheck` looped over all of them,
and called the asymmetry a silent gap the moment `atan2` was bound. On this
reading `atan2` was never a member, so the loop is not what closes it — the
closure is that the set keeps its literal meaning and `atan2` has a rule of its
own. The hook loops regardless, because it costs nothing and means a later
multi-argument member cannot reintroduce the gap by being added to the set
alone.

### DG-2-1-A — `abs2` and `norm` read a real as well as a quantity

`abs2` and `norm` take a real, an integer and a dimensioned quantity, as `abs`
does, besides the complex scalar. A real magnitude is a `float` whatever domain
it came from, as `norm` of an integer vector already is. `norm` of a quantity
keeps its dimension; `abs2` squares it, as `sqrt` halves it, because `|q|^2` is
not a `q`.

Admitting the quantity alone was rejected. A ratio of like quantities is still a
quantity carrying an empty dimension, so `abs2(t / tau)` would have compiled
while `abs2(0.5)` was refused - one number accepted or refused by how it was
spelled. The real reading is also the one DG-1-3-A already implies:
`norm(x)` is `norm([x])` for a real exactly as for a complex `z`, and the
symbolic folder has always answered `abs2` and `norm` of a real. The runtime now
agrees with it.

### DG-3-11-A — how a complex constant is represented in the term algebra

A new `TermKind::Cpx` atom carrying a Gaussian pair, with `sortOf` assigning it
`Sort::Number` and `isNum` left meaning "real number". A `Cpx` never carries a
zero imaginary part: `makeCpx` returns a `Num` when it would, so "a `Num` is a
real number" stays true by construction.

Widening `Term::number` to `std::complex<double>` was rejected, and it is the
option that looks cheapest. Sixty-one lines across seven symbolic sources read
`->number` directly — an exponent tested for integrality, a listing index, a
range bound, a polynomial coefficient, a cost estimate — and none is routed
through `visitTerm`. Every one would have taken its real arm on a value that had
acquired an imaginary part, silently. That is the class of fallthrough DG-3-Y's
`Count_` discipline exists to prevent, and a widened field bypasses the
mechanism entirely. One enumerator instead breaks the `static_assert` and then
every visitor in the VM until each states its rule.

Leaving `I` a `Sym` and folding by pattern rewriting over
`Add{Num, Mul{Num, Sym I}}` was rejected at the materialiser rather than in the
algebra, where it is genuinely viable: `isNum` would be false for a complex
constant, so every "is this numeric" test would see one as symbolic and
`@init[x = I](x * x)` could not fold completely.

The invariant has one boundary, and it is stated in the code at both sites that
could cross it. `complex(re, 0.)` is **not** folded to a `Num`, because at
runtime it is complex-*typed* and `sqrt` of it takes the principal branch while
`sqrt` of the real -1 is `-nan(ind)`. The VM runs before types exist and cannot
tell the two apart, so it leaves the constructor standing rather than folding
into a value the branch rules would read in the wrong domain.

`I` may fold where `pi` and `e` may not, and the asymmetry is principled rather
than an inconsistency. Resolving `pi` would turn `sin(pi)` into
`1.2246467991473532e-16` and defeat every exact test downstream; `I^2` is
exactly -1, and an integer power of a complex constant is computed by repeated
complex multiplication rather than through `std::pow`, so no rounding enters.

### DG-3-11-B — the numeric domain of a free symbol

A free symbol is complex, so a component operator declines rather than guessing:
`real(x)` stands as `real(x)`, and only a substitution replacing `x` by an
actual constant lets it fold.

Taking the domain from the binding where one exists was the initial
recommendation and reduces to this in implementation, because there is no
binding to read. `symbolic-eliminate` runs before `build-scopes`, so when the
algebra executes there are no scopes, no resolved names and no types anywhere.
The only bindings that exist at that point are `@init` and `@substitute` values,
and a substituted constant already carries its own domain — a `Num` is real, a
`Cpx` is not — so the stated-domain rule and the conservative-superset rule
agree on every term the VM can reach.

Defaulting free symbols to real was rejected because it is wrong whenever a
formal is later bound to a `complex` actual, which is the phase's first
consumer. A silent real assumption is the guess the listing rules refuse
elsewhere in the VM for the same reason, and declining is the discipline
`@factor` already follows.

This makes an assumption operator **deferrable rather than required**. Ring
algebra over the complex numbers needs no assumption at all — `@expand` of
`(x + I*y)^2` is valid whatever `x` and `y` are — and only a declaration-time
component split with the formals still free would need `@assume`.

### DG-3-11-C — how far the complex vertical goes

The whole vertical in one phase: the term algebra, the operator surface, and
the materialiser. Splitting it into an algebra phase and a materialiser phase
was the initial recommendation on the ground that the third barrier lives in a
different tree, but the barrier turned out to be a routing change rather than
new machinery — `lower_ops.cpp` already carried the complex arithmetic layer,
and the symbolic expansion needed only to state its domain join and delegate to
it. Shipping the algebra alone was rejected outright: it would have left a
`complex` value unable to cross an `expr` in a phase named for complex numbers.

### DG-3-13-A — verifying a solution whose residual is rounding

`@solve` verifies each candidate by substituting it into the written equation.
A residual still carrying a free symbol is accepted when every coefficient of
its canonical polynomial passes the same scaled tolerance a bare numeric
residual already had. A wrong solution leaves a coefficient of order one and is
refused as before.

The defect was rounding, not size. `simplify` folds `-1/3` to a `double`, so a
correct Cramer answer substitutes back as `1.1102230246251565e-16 * h`: one ULP
on a coefficient that still multiplies `h`. The old rule tolerated rounding only
once the residual was a bare number, so this failed the exact structural test.
3x3 systems fail too, and the same system passes or fails depending on how its
equations are spelled.

Three alternatives were rejected. Lowering the declared limit to three unknowns
would not have fixed a 3x3 that fails. Fraction-free elimination keeps the
residual polynomial but still folds `1/3`, so it fixes nothing. Numerical
verification at fixed points swaps a structural proof for sampling and has to
choose points inside every `sqrt`, `ln`, and denominator domain. Exact rational
constants would remove the rounding at its source, but they are a new number
representation across the whole VM, so they are their own phase, BUCHAR/3-15.
When that lands, the per-coefficient tolerance can go.

### DG-3-14-A — the scope of an `expr` formal

A formal is visible only in its own declaration. Each `expr` owns a block scope
that holds its formals and encloses its body, the way a `def` owns its parameter
scope, while the declared name stays in the enclosing scope. A name in a body is
therefore a formal of that declaration or a declared value. It is never a formal
of some other declaration that happens to share the spelling.

The formals used to be declared in the file scope. A later `var` of the same
name then shared the formal's immutable symbol, so `ref` to it was refused with
a diagnostic naming a `let` the source did not contain. The same leak let a body
use a free name only when an unrelated declaration had a formal spelled that
way: `expr prod(x, y) = x * y * z;` compiled next to `expr sum3(x, y, z)` and
failed without it. The rule then depended on unrelated declarations. Six cases
relied on the leak and were rewritten to declare the names they use.

Two alternatives were rejected. Resolving any undeclared name in a symbolic
context to an implicit free symbol would keep those cases compiling, but it is a
language extension under which a misspelling in a body becomes a silent new
symbol. Keeping a file-wide formal namespace that value declarations merely
shadow would fix the `ref` refusal and keep the leak the phase set out to remove.
A block scope rather than a routine scope, because a body is instantiated at its
references and is not a call frame.

### DG-3-15-A — the representation of an exact rational

A `Num` term carries an exact numerator and denominator beside its `double`,
and the `double` is always the correctly rounded value of the fraction. Folded
coefficients and `Poly` coefficients use the same shape, a `Real` value with an
exactness flag. The fraction is an `int64` pair in lowest terms, bounded by
2^53 so that one IEEE division of the two parts gives the rounded value.
Arithmetic that would leave the bound falls back to the floating-point result
the VM computed before.

Two alternatives were rejected. A separate `Rat` term kind follows the Cpx
precedent, but it would get that precedent backwards. Cpx needed its own kind
because a complex number is *not* a real, so every real-only reader had to be
forced to decline it. A rational *is* a real. As its own kind, every
exponent-integrality, index, range, and cost site would stop recognising `1/2`
as a number, and each of those losses would be silent. A bignum rational never
overflows, but it would add the VM's first external dependency and a whole
arithmetic layer for coefficients that almost never pass 2^63.

### DG-3-15-B — which numbers are exact, and where they become floating point

An integer within 2^53 is exact by its value, whatever produced it, so integer
keys, rendering, and arithmetic stay byte-identical. A non-integral value is
exact only when exact arithmetic produced it: a sum, a product, or an integer
power of exact operands. A non-integral literal, a builtin fold, and a
non-integer power are doubles, and inexactness is contagious. An exponent is
never an exact fraction. `Poly` monomial exponents are doubles, and an exponent
kept exact on one path would round differently from the same exponent summed on
the other, so the two paths would stop agreeing about which powers are alike.

The exponent rule was reopened by BUCHAR/3-16, and an exponent is now exact on
the same terms as any other number. The agreement it protected still holds:
`Poly` monomial exponents became `Real`s, so `simplify` and the polynomial view
both add exact rationals. Two exponents are alike, and order, by their rounded
value, which is the identity the view always used. Rounding had cost the one
fact the language's dimension rule depends on. A dimensioned base admits
`x^(1/2)` and refuses `x^0.5`, and after a rounding `simplify` the two were the
same term, so `@d` of `x^(3/2)` came back as `1.5 * x^0.5` and was refused for
a quantity. The derivative is now `3 * x^(1 / 2) / 2`. Keeping the VM's
double exponents and recovering `p/q` from the double at materialisation was
rejected: it would admit the derivative of `x^0.5` on a quantity while
refusing `x^0.5` itself.

`@text` and `@latex` spell a fraction as one: `x^3 / 3`, `-1 / (3 * h)`,
`\frac{x}{3}`. `@numerator` and `@denominator` partition it the same way, so
`x / 2.` has the denominator `2`. That lifts the old "a numeric divisor is
invisible" limitation, and the partition law still holds. `@together` and the
AST bridge keep the fraction as a coefficient. For `@together`, a numeric
common denominator is a different operation. For the bridge, moving `q` under
the bar would turn a multiplication by a folded constant into a run-time
division. `@solve` decides an exact fraction left in a residual exactly and
keeps DG-3-13-A's scaled tolerance only for inexact coefficients and for
integers. Below a scale of 1e12 that tolerance refuses a non-zero integer just
as an exact test would.

Materialisation was first approved as one rounded literal and then refined.
The rewrite walk is child-first, so a nested operator, an `expr` body, and a
`let` all read a result back from the AST. A rounded literal therefore turned
every fraction inexact at the first hand-off. A fraction now materialises as
the quotient of two real literals, `p. / q.`, and the VM reads a quotient of two
integers with a non-zero divisor back as the same fraction. That costs nothing
at run time: IRBuilder's constant folder turns a division of two constants into
the one correctly rounded constant at every optimisation level, so the
executable is bit-identical, and only BIR shows the division. As a consequence,
an inspected literal quotient reads as its value, so `@text(2./4.)` is `1 / 2`.
A new `NumberLiteralASTNode` field was rejected: it would change the canonical
AST contract for a fact that only the VM uses.

An exponent is the exception (BUCHAR/3-16). It materialises with integer
lexemes, as `p / q` or `n`, because that is the form the power rule admits on
a dimensioned base, and the VM reads it back as the same fraction. Written as
`p. / q.`, it would be a real expression that no exponent reader recognises.

### DG-3-16 — one meaning for `^` and `sqrt`, inside and outside `expr`

Semantics, the Symbolic VM and two lowering sites each decided what an exponent
or a `/` meant. The type came from one reading and the value from another, so
`x^(3/2)` in an `expr` body computed `x^1` under a meter^3 dimension. Parity
could not see this, because both modes agreed on every wrong answer.

- **DG-3-16-A, where the exact exponent lives: a language-neutral
  `sem::Context::powerExponent`** — an exact `Rational` per power node. The
  BUCHAR `^` typing writes it for every base type, and the quantity algebra,
  `expr` body inference and both lowering sites read it. It is the only caller
  of the recogniser. Like the other facts the module bridge stamps on an
  imported body, it crosses the dynamic pipeline's two hand-offs, `execution.cpp`
  and the interpreter reset, and so does `resolvedCall`. Overwriting the
  exponent's `constValue` with a real was rejected, because an `int`-typed
  node would then carry a real constant. A second copy of the recogniser in
  core lowering was rejected, because duplication caused the defect.
- **DG-3-16-B, `/` in an `expr` body: exact, as the VM means it.** The
  expansion lowers a formal-free subtree whose `/` would truncate structurally,
  with real division, so `(1/2)*k*x^2` agrees with its own `@text` and `@d`.
  The walk follows only operator operands and admitted builtin arguments, so a
  subscript `xs[n/2]` stays an integer index. Outside an `expr` body, integer
  `/` still truncates. Truncating inside the body was rejected, because it would
  change the meaning of every `(1/2)` the corpus writes. Refusing an integer
  quotient there was rejected, because it breaks those same programs.
- **DG-3-16-C, which calls an `expr` body may contain: the math builtins with a
  dimension rule** — the dimensionless set, `atan2`, `min`, `max`, `abs`,
  `sqrt`, `norm` and `abs2`. Body inference types each call under the actuals'
  types by the same two shared predicates. A violated rule is reported at the
  call that supplied the actual, with the rule's own message. `min` and `max`
  are held to the equal-dimension rule that the guide states, and lowering
  emits each call in f64 under the language's own runtime names. User `def`
  calls are left to a phase of their own, because they bring overload and `ref`
  questions with them.
- **DG-3-16-D, an `int` base under a fractional exponent: `float`.**
  `k^(1/2)` is 1.41421. An integer exponent keeps `int`. Refusing the power was
  rejected: the exponent is known at compile time, so the type is decidable.

### DG-3-17-A — an integer past 2^53 inside `@`

**Resolved (BUCHAR/3-17): the exact rational widens to int64 for an integer.**
The VM read an integer literal through its `double`, so
`@simplify(9007199254740993 + 0)` printed `9007199254740992` while ordinary
code, exact since BUCHAR/1-51, printed the literal. DG-3-15-A's bound exists so
that one IEEE division of the two parts is the correctly rounded value. An
integer needs no division, and `double(n)` is itself correctly rounded, so the
bound costs an integer nothing it protects. An integer (`den == 1`) is now
exact across int64 but INT64_MIN, and a fraction keeps the 2^53 bound. A
literal enters the VM from its lexeme. A `Num` carries a ratio for such an
integer only past 2^53, so every smaller integer keeps its key, rendering, and
arithmetic byte for byte. Arithmetic that leaves int64 falls back to the double,
as arithmetic that leaves the fraction bound already does. A wide integer
materialises as its digits, with a negative one as a unary minus over them,
because a lexeme carries no sign. An index range whose ends and step are exact
integers is counted and stepped exactly; a real or fractional step keeps the
doubles it had. The options were:

- **(A) Widen the rational for an integer, chosen.** One exactness channel, and
  `Real`, `Poly` and the folders reach it with no edit of their own. The sites
  that asked "does this `Num` carry a ratio?" to mean "is this a fraction?" now
  ask `isFraction`.
- **(B) A separate `int64` field beside the rational.** It leaves DG-3-15-A
  untouched, but every operation and every reader would then reconcile two
  exactness channels whose overlap, an integer within 2^53, both claim.
- **(C) Refuse an integer literal past 2^53 inside `@`.** It is the smallest
  change, but `@` would then reject values that ordinary code accepts, and an
  arithmetic result crossing 2^53 would still round silently.

### DG-3-18-A — the compiler's stack under a 4096-element listing

**Resolved (BUCHAR/3-18): every compiler executable reserves an 8 MiB stack.**
A list is a chain of `NEXT` links, and the compiler's AST walks recurse, so
their depth grows with the element count. The symbolic pass's rewrite walk
spent about 1.3 KB per element and overflowed the Windows default of 1 MB at
about 770, with no diagnostic. It now walks a chain in a loop. The walks after
it, among them reserved-name validation and core's `BaseASTNode::traverse`,
still overflowed at about 2200, below `@table`'s 4096-element limit. 2 MB was
measured to pass 4096. `bucle_add_compiler_stack` links `bucle` and every cut
CLI with `--stack,8388608`, the stack clang and rustc give their compile
threads. A program `bucle run` JITs runs on that thread too, while an emitted
executable keeps the platform default. The options were:

- **(A) An 8 MiB link flag, chosen.** One build-wiring site covers every
  recursive walk, including one not yet written, with about four times the
  measured need.
- **(B) Compile on a dedicated 8 MiB thread.** It keeps the JIT'd program's
  stack unchanged, but it changes the core compile entry, and every
  thread-affine registry would need an audit.
- **(C) Make every walk iterative.** It removes each cause, but the number of
  sites was unknown, it reaches core AST infrastructure, and the next new walk
  would not be covered.
- **(D) Only the symbolic walk.** It would leave a silent crash between about
  2200 and 4096 elements, under a limit that promises them.

### DG-3-18-B — `floor` and `ceil` in an `expr` body

**Resolved (BUCHAR/3-18): both join DG-3-16-C's set, and `@dimcheck` agrees.**
A numeric call of an `expr` whose body called `floor` reached generic lowering
with its formal unsubstituted and was refused with an uncoded message about
program-lifetime storage. `floor` and `ceil` keep their argument's dimension,
as the concrete check types them, so body inference uses the `abs`/`norm` arm
and the expansion emits them under the language's runtime names. `@dimcheck`
treated both as opaque runtime functions, which disagreed with the concrete
check, and now keeps the dimension too. `round` and `trunc` return `int`,
which the f64 expansion does not compute, and stay outside the set.

### DG-3-22-A — a group binding inside a `derive` body

**Resolved (BUCHAR/3-22): (A), a body destructures another recipe's outputs.**
The grammar always admitted `expr {a(..), b(..)} = Other(...);` as a body
item, and its comment said why: the targets go into the replay's substitution
environment, so nothing is spliced. Semantics refused it, once per replay that
reached it. The body item now replays the callee in the recipe's own frame and
binds each target as a single body binding is bound. A body item does not
leave the recipe, so the top-level expansion into declarations is not
involved. A fault in a body, this form's refusals among them, is reported
once, however many binding sites replay the body. The options were:

- **(A) Implement it, chosen.** The grammar and its comment become true, the
  change is local to the replay, and the recursion reuses the per-output path,
  so an `undefined` output stays one output and the existing cycle check
  applies.
- **(B) Refuse it in the grammar.** It drops a form the grammar was written to
  carry, and it costs a parser regeneration to do so. The workaround is one
  single-output recipe per value.
- **(C) Keep the semantic refusal and print it once.** The grammar would keep
  accepting a form that semantics always rejects.

### DG-3-23-A — formals on a `derive` body binding

**Resolved (BUCHAR/3-23): (D), a body binding with formals is a helper private
to the recipe, and a body group target has none.** Both forms parsed and the
replay ignored their formals. A formal used in the body leaked out as a free
symbol, reported as an unknown identifier at the outer binding site, and
applying the local was an unknown identifier too. A group target's formals were
never read, so any names were accepted.

`expr ev(s) = y * s - U;` in a body now binds a helper. It closes over the frame
where it is written, so it reads the recipe's formals and earlier bindings, and
its own formals shadow them. `ev(x)` re-reads its body with `s` bound, as a call
to a top-level `expr` does; a bare `ev` is B0093 outside a symbolic operator's
operand; a wrong arity is B0056 and a self-reference B0092. A helper is not
visible outside the recipe and cannot be named in its `->` list, because a
binding site receives expressions in the recipe's formals and has nothing to
bind a helper's own formals to. A formal-less body binding applied to
arguments is B0056, as a formal-less top-level `expr` is.

A target of a group binding takes formals at top level and none inside a body.
The grammar makes them optional and semantics states each rule at the target,
because the two places mean different things by them: at top level they name the
free symbols a target's expression is written in; inside a body the recipe's
formals are already bound to the binding site's arguments when the group runs,
so a target formal could only capture a symbol the caller happened to spell the
same way. The options were:

- **(A) Refuse formals on a single body binding, in semantics only.** Group
  target formals stay mandatory and ignored, so half of the defect stays open.
- **(B) Refuse formals on every body item, with the grammar change above.** A
  helper is written as a top-level `expr` that takes everything as arguments,
  and is visible to the whole module.
- **(C) Honour every formal.** Group target formals would capture by name, as
  above.
- **(D) Honour a single binding's formals and refuse a group target's, chosen.**
  What a reader writing a helper inside a recipe expects, at the cost of a local
  binding kind in the replay and in the `@dimcheck` fold.

### DG-3-25-A - `@solve` bounds a linear system by measured size and solves it block by block

**Governs:** `languages/buchar/sem/src/symbolic_solve.cpp` · **Phase:** `BUCHAR/3-25` · **Resolved:** 2026-11-11 · **Status:** in force

Resolved: **(B) a measured size budget, and a block-triangular decomposition
before Cramer's rule.** `kMaxSystemSize = 6` capped the number of unknowns
because the cofactor determinant behind Cramer's rule grows as `n!` for dense
symbolic entries. The count was a poor stand-in for that cost. Measured on Dev
before the change, a dense numeric 6x6 system took 0.26 s and a symbolic
tridiagonal resistor ladder 6x6 took 0.42 s. A dense symbolic 5x5 took 3.8 s,
and a dense symbolic 6x6 was refused after 6.6 s because substitution could not
prove its residual zero. So the cap refused cheap systems and was not what
stopped the expensive one. Network models, the motivating case, are large
because most of their equations are bookkeeping (`v_k = R_k * i_k`, branch
definitions), while their coupled cores are small.

The system is matched equation-to-unknown and split into its strongly connected
blocks (Tarjan), the ordering Modelica compilers call BLT. The blocks are solved
in order, each result substituted forward. A block is solved by the existing
Cramer path, with its determinant expanded along the row or column holding the
most provably zero entries and its minors memoised. The count limit becomes a
budget on expression nodes. Nodes, not time, keep the refusal deterministic
across both compilation modes and every machine. The whole solution is still
verified against the equations as written, so the decomposition needs no proof
of its own.

Rejected: **(A) the budget and the sparse expansion alone**, because a
bookkeeping-heavy model would still go to one Cramer solve over all its
unknowns, which is the cost the decomposition removes.

Rejected for now: **(C) B plus exact Gaussian elimination on numeric pivots.**
Since BUCHAR/3-15 exact rationals make numeric elimination exact and
polynomial in `n`, which a large mostly numeric mesh needs. But it is a second
solve path beside Cramer's, the drift this file's design argues against, and no
measured case needs it yet. It is kept as a planned deferred phase, because
finite-element models and numerical meshes will need it.

Rejected: **(D) raise the constant**, because a dense 12x12 is 479 million
cofactor terms, so the compiler would hang where it now refuses.

Amended (2026-11-11, `BUCHAR/3-25`): a decomposed system is verified block by
block, not as a whole, by DG-3-25-B.

### DG-3-25-B - a decomposed system is solved and verified block by block, in its own terms

**Governs:** `languages/buchar/sem/src/symbolic_solve.cpp` · **Phase:** `BUCHAR/3-25` · **Resolved:** 2026-11-11 · **Status:** in force

Resolved: **(A) each block is solved and verified with the unknowns of earlier
blocks left as free symbols, and their answers are substituted in afterwards.**
Implementing DG-3-25-A as first recorded, substituting each block's answer into
the right-hand sides of later blocks and verifying the whole solution against
every equation at the end, measured badly on its motivating case. A chain of
twenty one-unknown blocks with symbolic coefficients took 87 s: 25 s solving,
because every later determinant carried the earlier answers' nested quotients,
and the rest verifying, because each equation received them all. Solved in
its own terms, each block is as small as it is written.

It remains a proof. A block's equations contain only its own unknowns and
earlier ones, which is what the block order guarantees, so a block answer
verified with the earlier unknowns free satisfies its equations identically in
them, and therefore at the values verified for them. Substituting introduces no
division the check did not see, because a block's denominator is its
determinant and holds coefficients only. A system that does not decompose is
one block, and is verified exactly as before.

Rejected: **(B) verify the whole solution at the end**, because its cost grows
with the depth of the chain. A model that decomposes into many small blocks,
the case DG-3-25-A exists for, would pay most for its own structure.

The composition still calls `simplify`, which is exponential in the depth of
nested quotients, so the twenty-block chain takes 24 s even so, against 0.24 s
without it. That is a defect of `simplify`, recorded as `BUCHAR/3-27`. The
work budget counts nodes and cannot see it.

## Collections, ownership, and numerical types

### Core collection decisions

| Gate | Decision and rationale |
| --- | --- |
| DG-5-A | Static arrays use `array[T, n…]`, the established type-parameter form. |
| DG-5-B | Sets use open addressing, cached hashes, and structural witnesses; unsupported key classes are semantic errors. |
| DG-5-C | Dense `vector`/`matrix` are rank-specialised `dynarray` spellings; sparse assembly and compute are distinct `sparsearray`/`sparsematrix` types. A named `storage=S` parameter was rejected because the grammar has no named type arguments and lifecycle matters more than storage decoration. |
| DG-1-15-A | Finalised `sparsematrix` storage uses the existing indexed foreach surface: `for value at row, col in matrix` visits stored CSR entries in deterministic row-major order. Both coordinates are mandatory, values are copied, and `for ref` is rejected. COO `sparsearray` iteration is excluded because its duplicate-preserving assembly lifecycle has neither finalised-entry meaning nor CSR order. An `entries()` view was rejected because it would require a new entry representation and lifetime contract; a sparse-specific callback was rejected as a second iteration language. Neutral locator-type metadata replaces the former all-locators-are-`int` assumption so associative iteration can later bind typed keys without a parallel contract. |
| DG-1-17-B | Collection iteration carries neutral locator types. BUCHAR supplies integer coordinates for dense and sparse collections; `assoc[K,T]` will supply one `K` locator. An assoc-only side table was rejected as a second iteration contract, and `.entries()` tuples were rejected because `at` already denotes collection-specific location. |
| DG-1-17-A | `assoc[K,T]` uses the neutral core `TypeKind::HashMap`, with key and value in `Type::params`, while its source spelling and runtime remain BUCHAR-owned. The runtime uses structure-of-arrays storage: bucket states and cached hashes are separate from independently strided key and value buffers. A BUCHAR-named core kind was rejected because language policy does not belong in core; composing a set and a list was rejected because it cannot preserve efficient association; interleaved buckets were rejected because type-erased key/value alignment adds complexity without a first-phase benefit. One global associative-container ARC descriptor serves every `K,T` instantiation so the fixed registry pays one slot, not one per instantiation. |
| DG-1-17-C | Associative mutation separates three intentions. `insert(key,value)` creates only and traps on a duplicate; subscript assignment replaces only and traps on a missing key; `put(key,value)` creates or replaces and returns `true` only when it created a new association. Missing `remove` is a no-op, while missing lookup traps. On replacement the stored key remains and the old managed value is dropped exactly once. `push` was rejected as sequence vocabulary, `force` as failure-policy vocabulary, `overwrite`/`replace` as implying prior presence, `update` because BUCHAR already uses it for existing-only sparse replacement, and `upsert` as unnecessary database jargon. |
| DG-1-19-A | Both ARC `string` and fixed-capacity `string[N]` expose the read-only `.len` property, parallel to `list` and `set`; the existing `len(s)` spelling remains equivalent. Keeping strings memberless was rejected because it makes the only other sequence family use a different count surface. A larger case-conversion, trimming, and search member API was rejected because it needs its own naming and mutation contract rather than being inferred from this semantic-hole fix. |
| DG-1-23-A | A narrow-integer element in `sparsearray` / `sparsematrix` is a semantic error, not a supported type. Every other collection allocates, strides, reads and writes a narrow element at its declared width (BUCHAR/1-13), but the sparse runtime sizes every buffer from the numeric DOMAIN alone - `sparse_domain_elem_size` answers 8 or 16 - and its numeric core copies one `int64_t` or one `double` per element. Correcting only the read width was rejected because it converts a compile-time IR-verification failure into a runtime frame overrun: the compiler sizes the read temp at the declared width while the runtime copies the domain width into it. Storing sparse elements at their domain width - an explicit documented exception to the narrow-storage rule - was rejected because a declaration would then not describe its own storage, and duplicate-merge would wrap at 64 bits rather than at the declared width. Widening the sparse element model to (domain x declared width x signedness) is the real answer and is a phase of its own; until then the type is refused where it is written, exactly as an unsupported set key is. RETIRED by BUCHAR/1-31, which built that model: a sparse element is now described by a packed (domain, declared bytes, signedness) tag, the numeric core loads and stores at the declared width with the element's own extension, and a duplicate merge wraps where the program's own arithmetic does. The refusal is gone and the two collections take every integer width the language spells. |
| DG-5-E | A module exports every name except `_`-prefixed private names, keeping privacy lexical and visible. |
| DG-5-F | BUCHAR-5 keeps opaque ARC pointers; transparent GEP remains a separate performance layer. |
| DG-5-G/P | Collection rank is semantic identity; dynamic extents are runtime state. This avoids compatibility changing with whether an extent happens to fold. |
| DG-5-H | `ref` denotes aliasing and `own` an independent callee-local value. `copy` was rejected because it is already a callable name and because ownership intent is clearer. |
| DG-5-I | Record equality stays in BUCHAR's Tier-C binary policy over generic comparison machinery. |
| DG-5-K/L/M/N | Collections and records have value semantics. Per-type witnesses clone/destroy ARC-owning leaves, allowing shared aggregate machinery without teaching core about BUCHAR types. Reference/share semantics were rejected because assignment would cease to mean value copy. |
| DG-5-O | String-plus-number auto-stringifies symmetrically. Rejection was less useful than the already established formatting intent, while implicit numeric narrowing remains forbidden. |
| DG-5-Q | Empty cleanup frames are no-ops, so shared block cleanup needs no language flag. A flag remains the fallback if another language later acquires different ARC block semantics. |
| DG-5-AC | Uninitialised ARC strings are constructed as empty values at their declaration, matching other owning types. Null was rejected after measurement showed ordinary reads segfault. |

### DG-5-33-A — where a reference write-through gets its assignment semantics

**Resolved in BUCHAR/5-33, option B.**

A write-through to a `ref[T]` binding used to emit a bare store into the
referent. That took none of the ownership an assignment applies, so the
overwritten value was never released and the new one was still a statement
temporary the boundary drain then freed — the caller was left naming freed
storage. It was the same single store for every referent kind, so it was never a
`string` defect: a `ref complex` kept its old imaginary part, a `ref string[15]`
took an ARC pointer into inline bytes, a `ref` record leaked its old ARC leaves,
and a whole-array assignment through a `ref array[T, n]` segfaulted.

Core's assignment engine already had a correct arm for each of those kinds. The
question was how BUCHAR reaches it, and that is a layer-boundary choice rather
than a repair.

| Option | Decision |
| --- | --- |
| A — core unwraps a `Reference` LHS | Rejected. Six lines, but core would then encode two BUCHAR semantic choices: that an assignment to a `ref[T]` writes through rather than rebinds, and that a `let`-bound reference is writable-through. Another language could reasonably decide either the other way, and core's own immutable-binding rejection would have had to learn the second. |
| **B — core exposes the store seam** | **Chosen.** `impl_lower_assign`'s tail is extracted into `impl_assign_value_at(C, rhsNode, addrV, storeSemTy, …)`; `impl_lower_assign` resolves its LHS and calls it, and BUCHAR calls the same helper with the referent's address and the referent's type. Core learns nothing about references. Both language decisions stay in `impl_buchar_lower_assign`, where the rebind test already lived. |
| C — keep it entirely in BUCHAR | Rejected. The wrapper would restate the per-kind discipline, which is exactly the defect class BUCHAR/1-22 and BUCHAR/1-39 each found: a `TypeKind` added later silently misses the copy and the two sites then disagree. |

**The seam is what the arms already were.** The extraction is a move rather than
a rewrite because that tail already depended on nothing but the address, the
store type, the RHS node and the two runtime-function-name parameters — the RHS
value is read from `C.val[rhsNode]` and was never passed. A caller therefore
lowers its RHS first and cannot hand the arms a value they disagree about.

**What this does not settle.** A reference is still reached through
`C.addr`/`C.slots` by the language, and 5-12B's static-array convention — the
slot IS the caller's element-zero pointer for that one referent kind — is stated
at each site that needs it rather than by a mechanism. 5-33 added the second
such site. A `var h: ref[array[T, n]]` LOCAL does not follow that convention at
all and is broken independently of this gate.

### Views — DG-5-R through DG-5-W

A view descriptor contains data, shape, and stride. Generic addressing is Tier A;
construction is Tier B because reading a dynamic array header uses
language-supplied accessor names. Views borrow dense `array`/`dynarray` storage
only. Lists, sets, and sparse collections were excluded because they are not
dense strided storage and belong to lazy selection instead.

Lifetime is unchecked, matching `ref` and C++ `span`; a generation counter is
the additive upgrade path. Compatibility is rank-only, with an extra diagnostic
when entirely constant annotation and slice extents disagree. `a..b` is closed,
matching symbolic ranges; giving one token two range meanings was rejected.

### Linear algebra — DG-5-X through DG-5-AB

Collections carry one uniform element dimension. Per-row/per-column dimensions
were rejected as disproportionate; mixed formulations can nondimensionalise.
`*` is contraction, consistently across the ranks it is defined over - rank 1
and rank 2 (DG-1-41-A) - while `><` is vector outer product. NumPy-style elementwise `*` was rejected because it makes the familiar
product spelling mean a different operation; `hadamard` is explicit.

Representation kernels (`dot`, `outer`, `norm`, `transpose`, `axpy`, sparse
access) are compiler builtins. Solver algorithms and stopping policy are BUCHAR
stdlib source. This split supports type-directed kernels before general
overloading exists while keeping numerical policy readable.

The stdlib keeps `residual(A, x, b)` as the residual vector `b - A*x` and
`relresidual(A, x, b)` as its scale-free scalar norm. Returning the vector from
the base operation preserves the information needed to inspect or compose a
correction, while callers that need a convergence metric have an explicit
scalar operation.

The old `quantity[D, n]` spelling was retired in favour of `vector[D, n]`; one
concept should have one representation. Finalised sparse structure is immutable:
subscript assignment is rejected, while `.update` changes an existing stored
coordinate. Trying to distinguish insertion at compile time was rejected because
structural presence is runtime data.

### DG-1-40-A - whether `a op= b` carries a conversion rule of its own

**Resolved in BUCHAR/1-40, option (A): it carries none.** `a op= b` means
`a = a op b`, so it is legal exactly where that spelling is legal and refused
exactly where it is refused. The price of that answer, and what made it a gate
rather than a mechanical fix, is that it required giving the narrow integer types
a binary operator first.

The gate was opened because the two spellings disagreed. `var i: int = 3;` then
`i += 2.5;` left 5 - the sum truncated - while `i = i + 2.5;` had always been
refused, because the augmented form converted its result back to the target
within the integer and real types. BUCHAR/5-34 had made the augmented form
consult the operator table but kept that conversion, and recorded it as the one
place the two spellings deliberately differ.

Four measurements, taken on the tree before the change, decided which way to
resolve it.

*The conversion was not the checked narrowing it was taken for.* With
`var i: int8 = 120`, `i += 10` left -126; the explicit spelling `int8(130)` traps
at run time with a positioned range error. So option (B) - keep it and state it
as the checked-narrowing spelling - described something that did not exist, and
was not the one-line change it looked like.

*On the domain axis it was not a truncation at all.* `i += 1.0e300` left
1755283128320: an `fptosi` poison value, undefined behaviour reaching a user
program with no diagnostic.

*One arm did not survive.* `i /= 2.0` emitted
`icmp eq double 2.000000e+00, i64 0` and failed IR verification - which SG1 names
as the signature of a missing semantic rule, and it was exactly that. What made
the other four arms look like a working rule was two *core* coercions written for
PASCALLI's int-to-real widening: `harmonizeForAddSubMul` in `bir_to_llvm.cpp`
casts a mixed int/fp operand pair silently, and the `Op::Store` arm casts again at
the slot. Division reached the divisor guard before either of them. BUCHAR never
had a narrowing rule for `op=`; it had the absence of one and two backstops
underneath.

*And the unsigned family had no arithmetic whatsoever.* `uint8` … `uint64` map to
`TypeKind::Longword`, `Byte` and `Word`, which core's `type_matches_name` names in
none of `scalar`, `numeric` or `integer` - so `a + b`, `a == b`, `a < b` and
unary `-` were all refused between two operands of one unsigned type. The single
door that existed was `u += 1`, open only because the augmented form consulted no
table; 5-34 closed it, leaving no way to add to a `uint8` except
`uint8(int(u) + 1)`. That reaches the byte-buffer vocabulary, since
`dynarray[uint8, n]` is what `readbytes`, the text reader and the plot writers
use.

Together these made the exception indefensible: it was the one hole in the rule
DG-INIT-C and DG-1-13-A settled - widening implicit, narrowing written - and its
observable behaviour was silent truncation, poison, and one IR failure.

**How the narrow types got their binary operator.** The result of an integer
operation is now the operand type both operands reach without loss, which is
`buchar_numeric_assignable` read as a join rather than as a check: the wider width
wins, and at equal widths the left operand's type is taken. A compile-time
constant first takes the other operand's narrow type when it fits, which is what
BUCHAR/1-13 already does at every expected-type position and what makes
`i8 + 1` an `int8` operation rather than a promotion. `int8 + int8` is therefore an
`int8`, `uint8 + 1` a `uint8`, and nothing narrows at the assignment for an
exception to have to excuse. Equal-width signed/unsigned pairs are silent because
`buchar_numeric_assignable` already treats them as assignable in both directions
and left tightening that to a separate question.

The two operators with no augmented spelling, `//` and `^`, keep the promoting
`int` result they had. The line is the gate's own: the narrow result exists so the
five operators that *do* have an augmented spelling can mean their binary
spelling, and where there is one spelling there is nothing to reconcile. Both are
also operations whose result routinely leaves the operand width behind.

Unary `-` stays refused on an unsigned operand, and that is the rule working
rather than a hole in it: under the join its result would be the operand's own
unsigned type, which cannot hold a negative value.

**The repair is in the language tree, not in `type_matches_name`.** Widening
those core categories would be a class-K change and would silently hand
PASCALLI's `byte`, `word` and `longword` an arithmetic nobody specified for them,
which is what LA1 exists to prevent. One BUCHAR hook, registered in both the
`binary_operator_type` and `aug_assignment_target_validation` chains, serves both
spellings instead.

**Two consequences worth naming.** `int8 - int8` now wraps at eight bits rather
than promoting, because that is what the rule says consistently; the language has
no overflow checking on ordinary arithmetic at any width, and this extends that
to the narrow widths rather than adding an exception for them. And the width
narrowing in `op=` is now refused rather than silently applied - `n += m` with a
64-bit `m` is a type mismatch - so a program that relied on the truncation must
write the conversion.

**Option (C), which the gate's own options did not include**, was to split the
axes: refuse the cross-domain conversion and keep the within-integer one. It was
rejected after (A) proved affordable: it keeps two numeric rules in the language
where (A) keeps one, and its residue is exactly the silent truncation that made
the exception indefensible in the first place.

### DG-1-41-A - how far the elementwise algebra extends past rank 2

**Resolved in BUCHAR/1-41, option (B): `+`, `-` and scaling by a scalar apply at
any rank; `*` and `/` between two collections stay at rank 1 and rank 2.**

The gate was opened by 1-41's survey, which set out to find where `a op= b` and
`a = a op b` disagree across the collection kinds and found that they do not -
anywhere. DG-1-40-A's rule holds for `array`, `list`, `set`, `assoc`, both sparse
kinds, every rank, and a collection on both sides, in acceptance, in result and
in diagnostic text. What the survey found instead was a rank bound that nobody
had decided.

`buchar_is_linalg_collection` admitted DynArray rank 1 and rank 2 only, so
`dynarray[int, 2, 2, 2] + dynarray[int, 2, 2, 2]` reported *no operator '+'*, and
so did scaling one by an `int`. Three things made that a defect rather than a
decision. §6 of the language contract promises `dynarray[T, ...]` at any rank and
lists elementwise arithmetic among the dense numerical operations with no rank
qualifier. The lowering had no bound at all - `buchar_linalg_alloc_result` takes
extents of any length, the elementwise arm folds every axis into one flat element
count, and the kernels receive a base pointer, a stride and a length whatever
shape produced them. And the bound appeared in exactly two predicates, the
semantic one and its lowering twin, with nothing underneath either.

So the extension cost two lines and no kernel work, which is the measurement that
decided the gate.

**Why `*` does not follow.** `+`, `-` and scaling are defined per element, and an
element does not know how many axes are above it, so they mean at rank 5 what
they mean at rank 1. Contraction has no such property. DG-5-Y chose "the left
operand's last axis against the right operand's first", and chose it against rank
1 and rank 2, where that single rule reproduces the inner product, both
matrix-vector products and the matrix product. Above rank 2 it is one convention
among several: NumPy's `matmul` broadcasts the leading axes instead, and
`tensordot` takes the contracted axes as an argument precisely because no single
choice serves. Letting the rank-2 arm run at rank 3 would have adopted one of
them by accident, so `*` and `/` between two collections are refused by name at
rank 3 and above, and the refusal says which operations do carry over.

The refusal names the bounded operators rather than excluding the rank-free ones.
The opposite default was tried first, because it would refuse an operator added
later until its author stated what it means above rank 2 - but it over-claims:
`%` has no collection arm at any rank, and the message told a reader it "is
defined over rank 1 and rank 2", sending them to a spelling refused there too. A
diagnostic that offers a fix must offer one that can be taken, which is the rule
that also moved `^`'s *write the repeated product* and `linsolve(A, b)` off the
ranks where neither can be written.

**Option (C), rejected: extend to `array[T, n]` as well.** A static array is
dense, numeric and shaped exactly like a `vector`, which is what makes it the most
convincing of the refused kinds. But it is inline fixed storage rather than an ARC
payload, so every kernel and the result-allocation path would have to grow a
second representation - and the result type of `array + array` is a question the
gate would have had to answer too. It reaches allocation and ownership, which is
the class-K risk this phase was scheduled to avoid. It keeps the refusal and gains
a diagnostic naming `dynarray[T, n](a)` instead.

**What the refused kinds say now.** `array`, `sparsearray` and `list` each have a
real operation to write instead - the conversion, the finalisation, and
`a.extend(b)` - so each gets a named refusal carrying it. `set` and `assoc` do
not: neither has a bulk operation to point at, so they keep the generic message,
on the rule that advice with nowhere to send the reader is worse than the message
it replaces.

### Numeric domains and `complex` - DG-1-3-A and DG-1-3-B

`complex` is a compiler-defined numeric scalar, not a library record and not a
user-defined operator overload. A record gives no mathematical syntax, and
general operator overloading is a far larger language feature than complex
arithmetic needs - overload resolution, mixed-type dispatch, ambiguity
diagnostics, and constant folding - so it is only worth building if BUCHAR wants
overloading for its own sake. `complex[T]` was rejected as premature while there
is exactly one floating-point domain to parameterise over.

Representation is a neutral `TypeKind::Complex` over an ordinary BIR
`struct { f64 real; f64 imag; }`. A dedicated BIR complex type and op family was
rejected because it expands the verifier, printer, LLVM emitter, and every
generic type switch before a second language needs it; a BUCHAR-only record-like
type was rejected because it misclassifies a numeric scalar and would leak
`.real`/`.imag` record semantics.

The type is introduced through an explicit numeric-domain lattice
(`Integer < Real < Complex`) in core, onto which the existing integer and float
rules are re-expressed rather than merely extended. The alternative - adding
complex beside the existing `bool fp = kind == Real` idiom - was rejected
because `-Wswitch` is off in this build, so a domain spelled as a boolean gives
no enumeration of its sites and every missed site silently takes the integer
arm. The category name `numeric` deliberately stays `Integer | Real`: it is what
makes ordering, `//`, and `%` reject complex operands by failing to match a
table row, with no new rejection code.

`I` is a value builtin beside `pi` and `e`, not a grammar token and not a
lexical suffix such as `2i`. A token would have removed `I` from the identifier
space permanently in exchange for nothing; `2i` was rejected because `i` is the
conventional index name. BUCHAR names are case-sensitive, so the lowercase `i`
stays free as an index, which is what makes the uppercase spelling affordable.

`let I := ...` does *not* shadow the constant: BUCHAR refuses to redeclare any
value builtin, and `I` inherits that rule from `pi` and `e`
unchanged. An earlier reading of the value-builtin binding - that it skips
declaration roles and therefore permits shadowing - described the binding op but
not the language, because a separate hook reports the redeclaration first. The
constraint covers every declaration, a parameter and a nested binding included
(DG-1-71-A).

Components are read through `real(z)` and `imag(z)` rather than exposed as
fields, so the two-`f64` representation stays private and can change. `z ^ n` is
integer-exponent only in the first campaign, because a complex exponent is a
branch-cut contract rather than an arithmetic one.

The squared magnitude is spelled `abs2(z)`. `norm(z)` remains the Euclidean
2-norm and therefore equals `abs(z)`, matching `norm([z])`; importing C++'s
`std::norm` meaning was rejected because it would make one name mean `|z|^2`
for a scalar and `|z|` for a one-element vector. Omitting the operation was also
rejected because numerical code would otherwise compute a square root only to
square it again or restate the component formula.

Complex elementary functions take their principal values. `arg` follows
`atan2`, `sqrt` selects the principal square root, and `ln` uses the principal
logarithm. IEEE signed zero, infinity, and NaN behaviour is preserved wherever
the underlying platform operations define it. A finite-input-only contract was
rejected because it would leave ordinary floating-point values without a
portable meaning; trapping them was rejected because BUCHAR's real arithmetic
already propagates IEEE exceptional values rather than inventing a second error
channel for them.

### Complex inner products and adjoints - DG-1-3-D

`dot(a, b)` is the Hermitian inner product: it conjugates the left operand and
then contracts it with the right. The rank-1 contraction `a * b` has the same
meaning, so `dot(v, v)` is real and non-negative apart from ordinary IEEE
rounding and exceptional values. `norm(v)` is `sqrt(dot(v, v))`, accumulated as
a sum of component squared magnitudes rather than by taking a complex square
root.

`transpose(A)` remains a plain axis exchange for every numeric domain.
Conjugate transpose is spelled `adjoint(A)` and never changes the meaning of
`transpose` based on the element type. For integer and real matrices `adjoint`
therefore has the same value as `transpose`; for a complex matrix it also
negates every imaginary component.

A non-conjugating dot product was rejected because a nonzero vector can then
have a zero or complex self-product, invalidating the squared-length assumption
used by norms and convergence tests. Making `transpose` conjugate only for
complex elements was rejected because one spelling would acquire different
algebraic meaning from its element domain.

Mixed-domain kernels widen on load. Each input buffer carries a BUCHAR-local
`Integer`, `Real`, or `Complex` tag; the output representation is fixed by the
semantic join `Integer < Real < Complex`. This avoids temporary ARC collections
and a cross-product of runtime symbols while keeping numeric-domain policy in
the language-owned kernel fragment.

### Operator table misses are reported, not lowered

An operator typing row that matches no operand pair leaves the node typed
`error` and says nothing. Before 1-3C the ill-typed expression then travelled to
lowering and surfaced as raw LLVM - `icmp slt { double, double }` for `z < w`,
`and double` for `1. and 2.`, an `fcmp` between a double and a pointer for
`1. < "x"` - which is an SG1 violation regardless of which domain provoked it.

The narrow fix available to 1-3C was a complex-only rejection hook. The general
one was chosen instead: a single backstop hook reports any table miss, so the
pre-existing non-complex cases are fixed by the same code rather than left as a
known-bad neighbour of a freshly-correct one. It runs last among the binary
hooks, because the five before it are allowed to repair a miss - quantity,
linalg, string, record, and enum operand pairs all legitimately match no row and
take their type from their own hook. Two suppressions keep it quiet where it has
nothing to add: an operand already typed `error` was reported at its own site,
and a diagnostic already standing at this operator's location means another hook
owns the node. That second rule is load bearing, because every reporting hook
leaves the `error` type in place after reporting, so "still `error`" alone does
not distinguish an unreported miss from a reported one.

`set[complex]` is a located semantic error, extending DG-5-B's unsupported
key-class rule. A complex value is two `f64` components and inherits the same
non-reflexive IEEE-754 equality that makes `set[float]` an error; admitting it
would have made the float rejection arbitrary rather than principled.

Sparse finalization receives explicit source and destination numeric-domain
tags and widens each value while converting COO assembly storage into CSR. A
single destination-domain tag was rejected because it cannot distinguish an
eight-byte integer source from an eight-byte real source; preserving the source
element width and reinterpreting it as the destination was rejected because it
breaks the language-wide implicit-widening contract and corrupts complex-width
destinations. The tags are BUCHAR runtime ABI values rather than
`NumericDomain` enum ordinals, whose numeric values are intentionally not a
contract.

## Sparse numerical representation

DG-7-2-B-A keeps CSR as BUCHAR's only public finalised sparse-matrix storage.
Transpose application traverses CSR directly, materialised transpose returns
another canonical CSR value, and an external provider may retain a private CSC
conversion inside its eventual factor resource. A public CSC tag was rejected
until a measured user-facing column-traversal or solver requirement justifies
doubling the storage-path contract.

DG-7-2-B-B exposes failure-atomic `sparsematrix.replace_values(values)` before
any borrowed mutable values view. Replacement checks the complete source length
before the first write and preserves shape, row offsets, column indices, storage
kind, and `nnz`. This enables numeric refactorization over one fixed pattern
without publishing CSR stored order or creating a borrowed lifetime and
invalidation contract.

DG-7-2-B-C represents in-tree ILU(0) and IC(0) factors as ordinary CSR values.
Their construction and repeated application expose the native structured
failure result as a recoverable BUCHAR value; allocation failure remains a trap.
Persistent symbolic and external direct factors belong to BUCHAR/7-2B2 and wait
for the neutral `TypeKind::Resource` substrate from BUCHAR/1-18. Raw factor
buffers and a BUCHAR-specific core handle kind were rejected because both would
bypass the established ownership and opaque-storage boundaries.

DG-7-2-B2-A selects one neutral direct lifecycle with two nominal resources:
`direct_analysis` owns a factor-class/index-width-qualified copy of one CSR
pattern, and `direct_factor` owns one successful numeric factor. The closed
`direct_factor_class` enum contains LLT, pivoted LDLT, pivoted LU, and QR. The
three constructing/using operations are failure-atomic `_into` calls returning
the existing native `{category, position}` status pair; explicit
`direct_release(ref resource)` clears a caller's handle, while ordinary ARC
scope cleanup remains the exactly-once backstop. A deterministic dense C
reference backend proves this contract without becoming a production sparse
solver. Optional provider discovery, sparse ordering/fill policy, and vendor
adapters remain BUCHAR/7-2C work behind the same opaque boundary. A
provider-first substrate was rejected because normal builds and the JIT must
not acquire a solver dependency merely to define the language contract.

The native entry points are `sptrsv_lower_into`,
`sptrsv_unit_lower_into`, `sptrsv_diagonal_into`, `sptrsv_upper_into`, and
their `_transpose_into` counterparts, followed by `ilu0_into`, `ic0_into`,
`ilu0_apply_into`, and `ic0_apply_into`. They return the native
`tuple[int, int]` `{category, position}`. The BUCHAR sparse library maps it to
`sparse_status(status: numerical_status, position: int)`. Category zero is
success; invalid input, singularity, loss of positive definiteness, breakdown,
and iteration limit remain recoverable values. Allocation failure traps at the
source call site, because BUCHAR has no recoverable allocation-failure value.
Factor construction is failure-atomic: a non-success result leaves the
destination CSR value unchanged.

DG-7-2-B-D exposes permutation and scaling as separate value-returning
operations: `permute_rows`, `permute_columns`, `inverse_permutation`,
`scale_rows`, and `scale_columns`. The permutation vector maps each old index to
its new index: old row `i` becomes row `p[i]`, old column `j` becomes column
`p[j]`, and `inverse_permutation(p)[p[i]] == i`. This wording is the semantic
contract, not sparse slice-assignment syntax; CSR storage remains opaque.
Separate operations match `transpose(a)` and compose without adding optional
arguments or a failure-atomic destination protocol. Invalid permutations and
runtime extent mismatches are structural input errors and trap before a result
is exposed.

DG-7-2-C-A makes a BUCHAR-owned sparse LU the mandatory default direct solver
and demotes every external package to an optional provider behind one neutral
ABI. The gate's original three options all assumed the in-tree alternative was
the dense reference — `O(n^2)` storage and `O(n^3)` work — and recommended
optional providers with that reference as the fallback. A genuine sparse LU
removes the premise. The rejected options fail on ownership rather than on
engineering: providers-with-dense-fallback ships an open-source compiler whose
most valuable numerical capability is conditional on a vendor download, and
bundling one provider makes every user pay its download, notices, and
security-update duty while making the bundled backend the path actually
exercised.

The resolution also fixes the order, which the option text left implicit:
**native first, oracle after.** 7-2C completes against the dense reference at
`n <= 200` plus residual checks, and SuperLU's independent differential lane
arrives with 7-2E and may retro-fix 7-2C. Building the providers first was
weighed and rejected: it would have given the native LU a mature oracle from its
first slice, which is materially safer, but it delays the vendor-free production
solver and — the deciding argument — a working SuperLU makes the native solver
easy to stop finishing. That is the same reasoning that keeps SuperLU out of the
BUCHAR distribution.

DG-7-2-C-B scopes 7-2C to general LU alone. `dfc_llt` and `dfc_ldlt` under
`dfp_native` report `ns_provider_capability_missing` until sparse Cholesky
lands; they stay available under `dfp_dense_reference`. Reporting a missing
capability is deliberately the loudest available answer, because the silent
alternative — routing an SPD system to the dense backend — is the packaging
failure the provider policy already refuses, arriving from the other direction.
Sparse Cholesky is named as the 7-2C2 successor rather than left unscheduled:
SPD systems are the majority of the finite-element and Poisson-shaped workloads
BUCHAR targets, and the elimination tree and column counts that phase builds are
the structures a supernodal Generation 2 needs. Building both in one phase was
rejected for having no intermediate merge point, and the asymmetry decides it —
adding Cholesky to a shipped LU is free, splitting a phase that shipped both is
not.

DG-7-2-C-C spells backend selection as a fourth argument to
`direct_analyze_into`, a neutral `direct_provider_policy` value:
`direct_analyze_into(a, dfc_lu, dfp_native, ref analysis)`. The policy has to be
chosen where the analysis is created, because an analysis owns its backend for
its whole life and may never be factored by another. A fourth argument makes
that structural; a process-global setter was rejected as ambient and
order-dependent, and a second builtin name for the four-argument form was
rejected as two permanent spellings for one operation. The five 7-2B2 cases the
change rewrites are parity-gated by the golden-update path, and the arity is
cheap to fix now and fixed forever once BUCHAR source outside this repository
calls it.

The enum stays vendor-free — `dfp_native`, `dfp_dense_reference`, `dfp_auto`,
`dfp_external_required` — and *which* external provider is reached is decided by
the pack an application ships, never by a language constant. A
`dfp_required_superlu` would put a vendor name into BUCHAR semantics, which the
whole provider architecture exists to prevent. The constants are interned in the
BUCHAR semantic hook beside `dfc_*` and `io_status`, so the addition is one name
array and one intern function and reaches no BUCHAR stdlib source.

DG-7-2-C-D splits the two core mechanisms rather than treating them alike.
`bucle_rt_ws_grow` — the growable workspace block Gilbert-Peierls needs, because
under partial pivoting the fill is value-dependent and the factor cannot be
sized before it is built — lands inside BUCHAR/7-2C. It is a new inline function
in `bucle_rt_workspace.h`, and a new inline cannot break an existing includer,
so the cross-language blast radius that would justify its own BUCLE branch does
not exist. The three neutral `BUCLE_RT_STATUS_PROVIDER_*` categories travel with
it, appended so every existing `numerical_status` `ord()` stays stable. The
alternative — the solver managing growable buffers through `bucle_rt_alloc.h` —
was rejected for reintroducing the hand-written free lists BUCLE/RUNTIME-7
removed.

Target-platform library loading stays a separate BUCLE phase. It is a new core
subsystem with a platform surface rather than a header addition, it is a
prerequisite of 7-2D rather than 7-2C, and the existing C++ `ProviderRegistry`
selects language frontends inside `bucle` and must not be reused or extended for
numerical DLLs.

DG-7-2-E2-A ships the SuperLU pack as one shared vendor library and keeps no
static switch beside it. One validated configuration, matching the shape a
proprietary provider needs anyway; what it costs is the smaller, skew-proof
single-file deployment.

DG-7-2-E2-B keeps the object trim defined as "the objects with a licence
problem" rather than widening it to whatever is believed unused. The narrow rule
is the one that can be defended on every vendor upgrade.

DG-7-2-E2-C links an adapter against the vendor import library rather than
resolving vendor entry points inside the adapter. Both adapters share that
shape.

## Input and output

### DG-1-18-A — I/O runtime ownership, handle types, and API shape

BUCHAR's I/O runtime is authored in C and embedded as bitcode, exactly as the
5-8b linear-algebra kernels are. Materialising buffered parsers, framing
scanners, and platform error handling through `IRBuilder` was rejected: a
`strtod`-class token scanner is a maintenance liability in hand-built IR, and
nobody unwinds one later. Waiting for BUCLE/B1 was rejected as blocking a
language-local capability on a cross-language decision. Because programs already
link `-defaultlib:msvcrt`, the bitcode path also needs no CRT declaration in
core, so it is strictly cleaner under LA1 than the neutral-getter option it
replaced.

The payload boundary is inverted relative to 5-8b. There, kernels take raw
buffers and lowering owns the layout, because the layout is lowering's. Handle
state is runtime-private, so the C runtime owns those structs and lowering sees
an opaque pointer; splitting them the 5-8b way would state the schema struct
twice.

Handles are one neutral core kind, `TypeKind::Resource` — an ARC-managed opaque
payload pointer named by a language-supplied descriptor, reusing
`BucleArcTypeDesc::destructor` as its close hook. Five separate core kinds for
`file`, `binwriter`, `binreader`, `textwriter`, and `textreader` were rejected:
`HashSet` and `SparseArray` earned core slots by being distinct representations,
whereas these five are one representation wearing five names, and each would
have to be hand-added to every core switch. Modelling a handle as a record
holding a raw pointer was rejected because core would not treat it as ARC-owning,
so ownership, scope-exit release, and destructor dispatch would all need
special-casing around a value-shaped type.

The API is method-first: constructors and the four one-shot conveniences stay
free builtins, and everything else is a method. A method resolves entirely in
the language tree, while each free builtin costs a core `BuiltinKind` entry and
a core name-mapping line — so the concept document's full free-function surface
would have put roughly twenty-three library names into core. Explicit naming,
which that surface existed to protect, survives unchanged in the method spelling.

### DG-1-18-D through DG-1-18-G — I/O under the deployment concept

The deployment and runtime-ownership concept confirms DG-1-18-A rather than
disturbing it: it reaches the same bitcode-first conclusion from the
maintainability side, names an I/O runtime source in its own layout, and states
the inverted payload boundary as policy. Four consequences were pinned so the
campaign neither blocks on that concept's migration nor accrues debt against it.

The I/O runtime holds no mutable process-wide state; every handle's file
pointer, buffers, schema, and offsets live in its own ARC payload. Waiting for
the concept's single-runtime-state phase was rejected as blocking a
language-local capability on cross-language infrastructure, and building on
today's per-module materialization was rejected because a split handle table or
buffer pool is data corruption rather than the wasted registry slot the same
split costs a string. A runtime with no globals cannot exhibit the hazard at
all, which makes that migration a no-op for I/O.

New runtime symbols take the versioned `buchar_rt_v1_*` prefix immediately. The
surface has no existing callers, so matching the target convention costs nothing
now and saves a rename across every lowering call site later; the mixed naming
visible in the tree until the wider migration is accepted deliberately.

One platform block owns every CRT call. Spreading `fopen`/`_fseeki64` through
the runtime was rejected because the MSVCRT-to-MinGW-UCRT transition would then
touch every function that seeks, and because a future Linux or macOS backend
wants exactly one replaceable boundary.

The bitcode stays a 5-8b-style one-off. Generalising the fragment/package
mechanism inside the campaign was rejected as turning a BUCHAR language phase
into BUCLE infrastructure affecting every language; the I/O bitcode migrates
into that mechanism when it is built, alongside the linear-algebra bitcode.

### DG-1-18-B — `.bud` format policy

The recommended package was approved with one departure: **a checksum on every
record, always**, rather than optionally. Framing detects a truncated or torn
file and cannot detect silent bit-rot, which is precisely the failure mode of
simulation output kept for months on spinning storage. The cost is a few bytes
and one pass per record.

The rest is little-endian fixed-width metadata with no ABI struct dumps ever;
one canonical row-major dense representation; framed records with a committed
length marker; a clean-close footer index for variable-size streams, with
scan-based recovery when it is absent and partial-tail rejection; and hard
refusal of a forward version. File length may recover a fixed-size dense stream;
a sparse stream requires validated framing.

Two things were placed in version 1 that the first slice did not use, so that a
later slice could add no header field and no version: a **descriptor tree**
carrying field names as well as structure, against which a reader performs a
structural comparison (DG-1-18-J4), and a **reserved back-reference encoding**
for a repeated ARC leaf (DG-1-18-J1). The byte-level reference and its fixtures
were written and approved before implementation rather than derived from it.

### DG-1-18-C — an error model built on status values

This replaced the gate's own recommendation, which was to trap, and it is one
design rather than eight bullets: **BUCHAR I/O does not terminate a program.**

The rationale, recorded because it should settle any later attempt to reopen it:
the scheme is deliberately safe and strict for the programmer, *and* a program is
not killed on its first I/O failure — so a long computation whose output disk
fills at hour six still has a live process, its results still in memory, and a
chance to run whatever rescue action it wants. Trapping would have thrown that
away to save a few characters per call site. The strictness and the
survivability are one decision rather than two in tension: the unused-result
rule exists precisely so that a program which survives a failure cannot also be
unaware of it.

What follows from it. `io_status` is a predeclared enumeration interned by the
language exactly as the handle types are, so a core builtin never returns a type
that exists only after an import; its categories mirror `bucle_rt_status.h` and
its spellings follow `sparse.bu`'s `numerical_status`. A failed `open` returns a
handle in a failed state rather than an out-parameter or a tuple. Every fallible
operation latches its outcome on `f.status`, which survives until
`f.clearstatus()` and survives `close` — the `ferror` model with the global
removed, since the state lives in the handle's own ARC payload. Action methods
return the status *and* latch it: the return value is what the unused-result
rule can enforce per call, the sticky property is what makes a check-once loop
safe. An operation on a closed or failed handle records `io_closed` and does
nothing. `close` flushes, latches, and stays idempotent, and the ARC destructor
runs the same path where nobody can read the result — which is the honest
argument for closing explicitly.

An unused `io_status` is a compile error everywhere, with `let ignored := …` as
the per-call opt out. This was chosen over scoping the rule to handle-less
builtins, and over a flow-sensitive exemption BUCHAR's single post-order sem
pass cannot express. The cost is one binding per fallible call in a hot loop;
the return is that every ignored failure is visible in review rather than
inferred.

Two transfer rules ride along. `readbytes` returns a count, because a short read
at EOF is an ordinary outcome for the byte API and is what makes the read loop
natural, while the typed API is exact-fill, because a half-read `float` is not a
value. A non-contiguous view is refused at compile time with a located
diagnostic: contiguity is a static property of how a view was formed, and
nothing is packed behind the program's back in an API whose stated property is
that it has no cost.

### The null handle, and whether a module may own one - BUCHAR/5-35

DG-1-18-C describes two handle states, open and closed. There is a third below
both, and the language could always reach it: `var h: file;` declares an ARC
slot and nothing assigns into it, so the slot holds null. Every member then
reached a runtime door with no payload behind it.

**A null handle is `io_invalid`, not `io_closed`, and it is answered rather
than trapped.** Closed means the handle was opened and its stream is gone;
invalid means it was never opened at all. Keeping the two apart is what lets a
program tell "I closed it" from "I never opened it", and folding them together
would have made the sticky-status model report a close that never happened.
There is nowhere to latch it - `status` is a field of a payload that does not
exist - so a null handle answers from the return value alone and forgets the
call, and a property answers the same neutral value its closed branch answers.

This was not a free choice. Three of the five resource fragments -
`bucle_text_rt.c`, `buchar_net_rt.c` and `buchar_direct_rt.c` - already tested
for null and already answered `*_INVALID`. The decision had been taken and
applied three times; `bucle_io_rt.c` and `bucle_bud_rt.c` were the two that
dereferenced instead, and every member of `file`, `binwriter` and `binreader`
segfaulted on a declared-but-unopened handle, in a module and in a plain `def`
alike. The fix is those two files brought to the convention the other three
kept, with the guard placed *before* each door's `!stream` test, because that
test is itself a dereference.

**A module global may own a process-lifetime handle, in any spelling.** The
question was whether to narrow `is_global_storable`, and the evidence answered
it: the capability already existed. `is_global_storable` admitted a `Record`,
so a module global whose record carried an open `file` was accepted, opened in
`<module>_init` and released by `<module>_final` - correct, heap-balanced, and
covered by `t1128`. Only the plainest spelling, `var log: file;`, was refused,
by both allowlists and with a diagnostic that said "not yet supported". So the
record was not a policy, it was a bypass, and the choice was to sanction the
capability or to remove one that already worked.

It is sanctioned. A module that opens something in its initializer and lets
`<module>_final` release it is what `initialization:`/`finalization:` are for,
and the failure path was already sound: a failed `open` in a module initializer
yields a readable handle whose status is the reason, not a null and not a trap.
Refusing it would have deleted `t1128`'s working shape to buy consistency in
the direction that removes a feature.

`Resource` is therefore class 1 in both allowlists - one ARC-owning pointer,
released once in `<module>_final`. It is the one class-1 kind that legitimately
stays **null**, and that is an exception to 5-24's reason rather than to its
rule: 5-24 constructs an empty `list` or `string` at declaration because a null
collection is a dereference waiting to happen. There is no default-constructed
open file, socket or stream - a handle exists because something opened it - so
`emit_class1_default_value` has no resource arm, and null is the readable state
"never opened" rather than a fault. Adding a resource arm there would be the
defect, not the fix: it would open something nobody asked to open.

The ordering between the two halves is not incidental. Admitting `Resource` to
the allowlists puts `var log: file;` - the easiest spelling there is - directly
on top of whatever a null handle does. It could only be admitted after a null
handle became readable.

### DG-1-18-H — the BUCHAR surface form

A file mode is a **validated string literal** — `open(path, "read")`, with
`read`, `write`, `append`, `readwrite`. One core `BuiltinKind` entry, and the
whole vocabulary lives in the BUCHAR sem hook where an unknown spelling and a
non-literal expression are both located diagnostics. It stays revisable and
claims no global identifier, in a language whose unknown-identifier check makes
every free name meaningful. The same shape was reused later for the stream modes
and for the delimiter words.

BUCHAR's own member rule decides the rest: an argument-less read of a stored
quantity is a property, anything that acts or takes an argument is a method. So
`f.size`, `f.position`, `f.eof`, `f.status` are properties and `f.seek(n)`,
`f.flush()`, `f.close()`, `f.clearstatus()` are methods — which renamed
DG-1-18-A's `tell()` to the noun `position`.

Copying a handle retains: two names denote one open file and the last release
closes it, which is what the ARC machinery already does and what makes a plain
`file` parameter work with no special case. The guide says so explicitly,
because "assigning it copies the file position too" is the reading a user would
otherwise reach for.

### DG-1-18-I — BUCLE owns the I/O runtime and the `.bud` format

The runtime and the format are BUCLE's from day one: the C source sits beside
`bucle_string_rt.c` and its siblings, its symbols are `bucle_*`, its ABI entries
go in `bucle_abi.json`, its CRT doors go in `bucle_rt_platform.h`, and the
format reference is an architecture document rather than a BUCHAR one. The
descriptor vocabulary is defined in terms of `TypeKind` and layout, never in
terms of BUCHAR spellings, so it describes a PASCALLI record as readily as a
BUCHAR one.

BUCHAR keeps every surface name, the mode vocabulary, the `io_status` spelling,
every diagnostic, the contiguity rules, and the emission of each per-type
witness — because layout is a language's. Another BUCLE language acquires files
by adding a surface over the same runtime, with no second implementation and no
second format.

This widens the core budget DG-1-18-A set, deliberately and on that gate's own
reasoning: the budget existed to keep language *policy* out of core, and a
neutral file handle is no more policy than `bucle_rt_sin` is. It is the same
judgement `RUNTIME-7I` made about the elementary functions and `RUNTIME-4` made
about the string algorithms.

### DG-1-18-J — general aggregate serialization, and the half that could not be kept

Four answers, of which three hold and one was later withdrawn by the
implementation that tried to deliver it.

**Sharing was to survive the round trip (J1).** The writer keeps a per-handle
identity table of ARC leaves already written and emits a back-reference for a
repeat, so two list elements that held one pointer still hold one pointer after
reload. **This is not delivered, and cannot be by a container alone.** A
collection is rebuilt through the owning language's own insertion; an insertion
copies in; a copy-in deep-clones a collection leaf — so two elements installed
from one object come back as two objects whatever the file said, and the object
a back-reference names is the staging value the insertion cloned and then
released. `BUCHAR/1-18F` therefore made the container decline the encoding in
both directions rather than half-implement it: `io_format` on meeting a
back-reference, `io_invalid` rather than emitting one. The encoding stays
reserved and specified in the format reference, and the promise waits for a
language whose insertion can *adopt* a leaf rather than copy it. A reader that
does implement it owes two obligations the reference now states: the
`FLAG_SHARED_LEAVES` cross-check, and the type of the descriptor node an ordinal
names, since ordinals are positional and a mistyped back-reference is a type
confusion no checksum can see.

**The walk carries a guard that reports rather than hangs (J2).** Delivered, but
not as written: the depth ceiling it began as could not fire, because the
emitted bracket it counted measured the type's nesting, which the descriptor's
node ceiling already bounds. What a damaged file actually controls is how many
elements it claims and how long it says its record is, so both are bounded
before anything is built from them, and both are proved by committed fixtures.

**Reconstruction discipline (J3).** No decision, only obligation: the read op
takes `+1` on every ARC leaf and releases whatever the destination held.
`expect_heap_balance` on every round-trip case is mandatory.

**The descriptor carries names and structure (J4).** A reader can say which
field was renamed, moved or retyped rather than only that the shapes disagree.
The bytes are paid once in the header and amortised over the whole file. A
physicist reloading last month's run is exactly the reader who needs the
specific diagnostic — though `io_status` is a category with no message channel,
so the surface that would *say* which field is still owed.

### DG-1-18-K — the text substrate

Dense rank-1/2 plus the two stream handles: `savetxt`, `loadtxt`, `textwriter`
and `textreader` over `vector`, `matrix` and rank-1/2 `array`/`dynarray`, with
whitespace, CSV and TSV. Rank-1/2 plain text is the format an outside tool
actually reads and is a complete surface on its own, while self-describing
rank-N dense text and COO sparse text need a header format of `.bud`'s size —
so those are refused by name in the diagnostics and left to a successor.

**A fixed extent binds; a heap extent is filled from the file.** A `.bud` file
carries a schema and is refused on mismatch; a text file carries nothing, so the
contract has to come from the destination, and the language already has the
rule: an `array`, `vector` or `matrix` guarantees its extents for the life of
the value, while a `dynarray`'s declared extents are an initial size only.
Rejected: strict everywhere, which makes `loadtxt` useless for a file whose row
count is not known in advance; and infer everywhere, which accepts a truncated
file as a legitimately shorter dataset and defeats the error model.

**A float is written at seventeen significant digits by default**, because
`%.17g` round-trips every double exactly, which is what makes `savetxt`/`loadtxt`
a round trip a test can assert with `==` rather than with a tolerance. An
optional trailing argument asks for fewer when the file is for a human.
Shortest-round-trip output was rejected: prettier, and it needs a
trial-and-reparse loop or a Ryu-class algorithm in the fragment for a cosmetic
gain.

**The delimiter is a validated literal word, not a character** — and that is
forced rather than preferred. BUCHAR performs no escape processing on a string
literal, so `"\t"` is the two characters `\` and `t` and a tab cannot be spelled
as a character at all; a vocabulary of `" "` and `","` with no way to spell the
third member would have been the worse half of both options. Predeclared value
builtins named `csv`/`tsv`/`whitespace` were rejected on DG-1-18-H1's argument:
each would be a core `BuiltinKind` entry and a global identifier.

### DG-1-18G-A through DG-1-18G-E — strings through the text substrate

`1-18D` shipped the text substrate for numbers and refused `char`, `string` and
`FixedString` in one arm whose reason named its own condition: such an element
"needs a quoting rule this format does not define". Five gates follow from
supplying that rule, and `1-18G` resolved all five.

**DG-1-18G-A — the quoting rule: RFC 4180 under `csv` and `tsv`, a refusal
under `whitespace`.** The two compose, and the reason the second half is not a
failure of nerve is in the reader rather than in taste: under `whitespace` a RUN
of blanks is one separator, so a field holding a space cannot be recovered
whatever the writer does with it. A quoting rule that cannot be read back is not
a quoting rule. Under `csv` and `tsv` the rule is the universally understood
one — quote on the delimiter, a quote, a newline or padding at either end;
double an embedded quote — so a file BUCHAR writes opens in a spreadsheet and
reads back here byte for byte.

Rejected: backslash escaping, which is simpler to scan and understood by nothing
else, so a file written with it stops being interchange, which is the whole
reason the text substrate exists beside `.bud`. Rejected: quoting under
`whitespace` too, which would need a convention over runs of spaces that no
external tool shares and that this reader's own separator rule contradicts.
Rejected: refusing everywhere, which would make a program writing a free-form
string into a `.csv` fail at run time for a format question that format answers.

Two additions to RFC 4180's own list, each forced by this reader rather than
chosen. **Padding at either end is quoted**, because this reader has always
trimmed blanks around a `csv` separator — that is what makes `1, 2` two fields
and not one with a leading space — so a field that is deliberately `" ab "`
survives only if the quotes say so. **An empty field is written `""` and never
as nothing**, because a one-column row of the empty string would otherwise be an
empty LINE, which this reader skips: the row would be written, read back, and
silently not be there. **A first field beginning with `#` is quoted** for the
same reason, a `#` line being a comment the reader passes over; under
`whitespace`, which cannot quote, that field is refused instead.

**DG-1-18G-B and DG-1-18G-C — a record is the row, and `append` goes exactly as
far as the element predicate.** They are one decision seen from each end, and
resolving them apart is what would have let a writer produce a file its own
reader could not read. A row of `3.5, "copper", 7` lands in a `record`: its
fields are the columns left to right, their types are the per-column contract,
and they NAME what each column means. `append` then admits any cell the element
predicate admits, and needs no per-column latch beyond the width latch it
already had.

Rejected: two destinations with a column map, which needs no new type rule but
adds an index to get wrong, and which cannot say what a column means. Rejected:
per-column accessors (`r.number(i)`, `r.text(i)`), the only option that admits a
column whose type varies by row, at the cost of a much larger surface for a case
no corpus program has. Rejected: homogeneous strings only, the smallest phase,
which leaves unserved the case the corpus actually wants — a label beside its
numbers, which is what three `pde` examples and `data/04` were working around.

**A record is one STREAMED row and not a whole-value transfer.** `savetxt` takes
an array of one element type; an array OF records would be a row schema repeated
down the file, which is a format design and stays with `1-32`. The rank
parameter that already separates the two callers separates this too, rather than
acquiring a second parameter that could disagree with it. A tuple is refused in
both directions: it has no column names, so a row made of one could not say what
its columns mean.

**DG-1-18G-D — all three character types travel.** They were never one question.
A `char` travels as a CHARACTER and not as its ordinal, which `1-38` settled by
making `char` first-class and `s[i]` yield one — a `char` column printed as a
number would now be the surprise. A `string` is the case that was asked for. A
`FixedString` reads back under its DECLARED capacity, which dissolves the
objection that "the file does not record the capacity": the destination records
it, exactly as a fixed `array`'s extent is the contract under DG-1-18-K2, and an
overlong field is `io_format` rather than a value cut to fit.

**DG-1-18G-E — the dense pair follows, by construction.** `savetxt`, `loadtxt`,
`textwriter.append` and `textreader.next` all reach one predicate,
`buchar_text_elem_ok`, so admitting a type there admits it in both pairs at
once. Declining for the dense pair would have meant writing a NEW refusal arm
specifically to exclude what the predicate now admits — more code, and a
diagnostic that would have had to explain why the same type crosses one door and
not its neighbour.

### DG-1-28-A through DG-1-28-D — keeping the untouched-destination promise

`1-18` promised, in the format reference and in the language guide alike, that a
failed read leaves its destination as it was found. Three read paths did not
keep it and a fourth branch could not be tested at all; these are the four
decisions `1-28` took to close that, and the alternatives it rejected.

**DG-1-28-A — the dense `.bud` load verifies before it writes, by reading the
payload twice.** A dense transfer reads straight into the destination, so a
checksum computed on the way in is computed after the bytes have landed - and a
heap destination has been resized before that, so its previous contents are gone
whatever the verdict. The payload is therefore streamed once through a fixed
stack scratch to compute `payload_crc`, compared, and only then re-read as the
single bulk transfer, with the reshape moved after verification. The cost is one
extra sequential read, measured rather than assumed: a one-million-element
`array[float]` load went from about 35 ms to about 40 ms on the authoring
machine.

Rejected: keeping the behaviour and sharpening the prose, which leaves a
correctly-written program with a clobbered variable; an opt-in verified load,
which is a new surface and a new `BuiltinKind` entry for a guarantee the
reference already claimed; and a payload-sized temporary buffer, which buys the
same guarantee by giving up the property the fast path exists for. A walked
record needs none of this - it reconstructs into a temporary the language
supplies and commits on success - so this is the dense arm alone.

**DG-1-28-B — one scanner serves both of `loadtxt`'s passes.** `loadtxt` walks
its buffer twice, once for the shape and once for the fill, and the destination
is resized between them. Two scanners meant two accepted sets: the shape pass
proved every field a double, the fill pass converted it to the destination's
element class, and a field only the second would reject had already cost the
first a resize. The shape pass now runs the fill pass's own code with no
destination, converting each cell into a stack scratch, so nothing in the fill
pass can fail and a destination is resized only when the fill is guaranteed.
`textreader.next` had the same shape and takes the same helper. The accepted set
of the call is unchanged - the fill pass rejected these fields already - and only
the moment of the rejection moves.

**DG-1-28-C — an untestable branch is deleted rather than tested.** The text
writer's block append carried a separate arm for a run larger than the whole
block. It was correct and unreachable: `savetxt` appends one cell at a time, and
the writer handle's only caller is its row flush, so reaching it needed a row
wider than 65 536 bytes - some 3 300 columns from one `append` loop. The append
now copies in block-sized chunks, flushing as it goes, so every row length takes
one path and a row wider than the block stops being a special case. The bytes on
disk are unchanged; only the number of `fwrite` calls differs.

**DG-1-28-D — a fixed string's length is bounded by its schema, in its own
container primitive.** The walked reader moved a `FIXSTR`'s u32 length and its
capacity block as one raw run, which is what those bytes are, so a file stating
a length past the capacity had it installed verbatim and the load reported
success. The destination then claimed more characters than its buffer holds, and
the first operation that trusted the length read off the end - with a length of
a megabyte, the program died after a load that said `io_success`. The compiler
now passes the capacity to `bucle_bud_walk_fixstr`, which moves the length,
refuses it against the capacity in both directions, and only then moves the
block.

The bound has to be the schema's rather than the frame's, which is why this is
its own entry point and not a use of `bucle_bud_walk_bound`: a `string`'s length
can be anything the record has room for, so `bucle_bud_walk_str` bounds it by
the bytes left, while a `string[n]`'s length cannot exceed `n` whatever the
record holds. Rejected: asserting it in the emitted witness as
`bucle_bud_walk_bound(walk, capacity - length, 0)`, which fails the walk on a
negative count and so needs no new symbol, but expresses a capacity bound as a
signed-count trick no later reader would recognise as one; and filing the defect
for a successor, which leaves a `.bud` file able to crash a correct program.

**Coverage and fixes were one phase, deliberately.** The fixtures are what find
the defects - `1-18F` had eight and three of them found a defect that terminated
the program, and `1-28`'s twenty-three found DG-1-28-D - so splitting the two
would have meant filing what the new fixtures found instead of fixing it.

### DG-1-36-A through DG-1-36-E — the last two node kinds, and the layout under one of them

`1-16` and `1-17` added `variant` and `assoc`; the I/O campaign never reached
either, and `savebin` refused both by naming a serializer rather than a reason.
Version 1 of the container had reserved `0x70 VARIANT` and `0x71 ASSOC` from the
start, so what remained was to decide their bytes and to fix what the two types
had accumulated on the way in. All five gates resolved to the recommended
option.

**DG-1-36-A — where a tagged union's payload width lives. Resolved: on
`sem::Type`, stated by the defining language.** Core had returned a hardcoded
`{i64, [2 x i64]}` for every `TaggedUnion` — BUCHAR's ABI written into core
lowering, with nothing checking that an alternative fit inside it. Three options
stood. Deriving it in core cannot disagree with itself, but BIR has no
compile-time `sizeof` — `Builder::size_of_ty` emits an `Op::SizeOf` that
DataLayout resolves at emission — so `bir_type` would have needed a second,
scalar-only width oracle and a new core rule about what a union may hold, bought
to avoid one field. Leaving the constant was rejected on its own terms: it is
one language's number in core, and it is why the fit check had nowhere to live.
`fixedStringCapacity` settled it — core does not compute a fixed string's
capacity either; the language states it and core lays it out.

**The fit check is an audit, not a diagnostic, and the specification was wrong
about that.** It first called for a located semantic diagnostic. A located
diagnostic needs a source that can reach the failure, and a closed
four-alternative union has none: the list is chosen in C++, so no program can
widen it. What has to be caught is a future EDIT adding a fifth alternative, and
what catches an edit is a check over the sources that edit would touch.

**DG-1-36-B — the two node encodings. Resolved: `TUPLE`'s node shape for
`VARIANT`, two children and interleaved pairs for `ASSOC`.** Both are permanent
bytes. A variant states `u16 alternative_count` and its children in tag order,
and its payload is a `u64` tag then the active alternative; **the tag is an index
into the children**, which is what lets a file name an alternative without
naming a type and without a reader learning one language's spelling. Alternative
names were declined — an alternative is a type and its node code already spells
it — and a narrow tag was declined because seven saved bytes are not worth a
second width rule. An assoc interleaves key and value so a reader can hand one
completed pair at a time to the owning language's insertion, which is how `LIST`
and `SET` already rebuild; two component runs, matching `COO`/`CSR`, would
oblige a reader to hold one run entire, and nothing in this format seeks
backwards. A future dense map over a POD key and value wants that layout and may
have a code of its own.

**DG-1-36-C — a repeated key in a file. Resolved: applied in file order, last
wins, with the rule stated in the format reference.** No writer here emits one,
so such a file came from elsewhere. The campaign's own principle decided it:
`1-18F` refused `0xF0` because a shared leaf could not be rebuilt *faithfully*
and the failure would have been silent, while a duplicate key can be rebuilt
faithfully under a written rule. Refuse what cannot be rebuilt; accept what can,
and write the rule down. Refusing instead would also have obliged `SET` to
change, since `buchar_set_add` already tolerates a repeated element.

The rule has a runtime consequence worth keeping: the reader must use
insert-or-replace. BUCHAR's strict `buchar_assoc_insert` aborts the process on a
duplicate, which is exactly what DG-1-18-C forbids and what `1-18F` and `1-28`
spent two phases removing from every other reader.

**DG-1-36-D — the assoc's element-kind numbering. Resolved: deleted, not
audited.** `dynarray`, `list` and `set` install an element descriptor through a
marker the emitter picks by name, so no number crosses the ABI; `assoc` alone
passed kind codes `0..5`, restated in C++ and in C and checked nowhere. The
emitter already computed the witness address the number stood in for, so
`buchar_assoc_new` lost two parameters and the translation table went with them.
Auditing it would have institutionalised a duplicate the other three
collections do not have.

**DG-1-36-E — the variant's tag order. Resolved: audited, because it cannot be
deleted.** The runtime must name an alternative to answer `.typename` and to
word a projection error, and the semantic side must order them to give a tag its
meaning, so three sources state one order. Generating the C enum from the
semantic list would put a generated header inside a fragment — DG-LA4-A's
allowlist question again, and disproportionate to a four-entry table. The sixth
`check_vocabulary_agreement.py` check covers the order across all three sources
plus the payload width, which is DG-1-36-A's fit check in the only form that can
catch what it is for.

### DG-1-38-A through DG-1-38-G — the `char` type

BUCHAR/1-37 typed `s[i]` as `int` and said so in as many words: "it now reads
one byte as `int`, the value `for c in s` yields". That was a placeholder for a
type that did not exist. This phase gives the byte a type and carries it through
every position a scalar occupies. It does **not** introduce a codepoint layer;
1-37's note stands, and a `char` is a byte of a byte string.

**DG-1-38-A — the literal. Resolved: `'x'`, reclaimed.** Both `'…'` and `"…"`
lexed to `TK_STRING`, so `'single'` was a working string literal with a second
spelling and no users: every apostrophe in the tree — 25 across `tests/buchar`,
`examples/buchar` and the stdlib — sat inside a double-quoted string. `'…'` now
lexes to its own `TK_CHARLIT`. A one-character string literal is accepted
wherever a `char` is expected as well, so `let c: char = "a";` stays legal; that
rule is folded into `buchar_check_narrow_int_literal` rather than added beside
it, because that function is the one every expected-type position already
consults and a parallel helper would have had to be wired into 21 sites.

**The escape rule follows from one BUCHAR already had.** BUCHAR decodes no
escapes anywhere — `print("a\nb")` prints `a\nb`, and always has. A backslash
exists only so the closing delimiter can be written. A character literal
therefore reads the same way: `'\''` is the quote, `'\\'` the backslash, and
`chr(10)` is how a newline is named. Giving character literals a richer escape
rule than strings would have given the language two escape languages.

**DG-1-38-B — conversion. Resolved: none implicit.** `ord`, `chr` and `str` are
the only doors, which is exactly the rule `enum` has had since BUCHAR/1-11:
"direct arithmetic on enums is invalid; `ord(value)` returns the `int` ordinal".
A second ordinal with the opposite rule would have been one rule too many. The
one convenience kept is `string + char`, and it is kept as a **row in
`binaryOperatorTyping`** rather than as a widening — visible in the typing
table, not hidden in a conversion. `chr` out of `0..255` traps, and a constant
out of range is a compile error, matching DG-1-37-C's bounds policy.

**DG-1-38-C — storage width. Resolved: one byte stored, 64 bits in flight.**
The BUCHAR/1-13 narrow-integer machinery already does exactly this for `int8`
and `uint8`, so `char` joins `impl_is_narrow_int` rather than acquiring a
mechanism. The width is stated on BUCHAR's own char type, not in core's
`builtin_int_width` name table, so PASCALLI's `char` — the same TypeKind, a
different Context — keeps its 64-bit default and every one of its goldens.

*This settled a disagreement that was already in the tree.*
`impl_scalar_storage_bytes` answered **8** for `K::Char` while
`impl_bud_scalar_bytes` answered **1** for `kBudChar`: the same value described
as eight bytes by one site and one byte by another. Nothing could reach it —
BUCHAR had no `char`, PASCALLI has no `.bud` — and a `char` would have walked
straight into it. `t1098_char_bud_roundtrip` is what keeps the two together.

**DG-1-38-D — the operators. Resolved: equality, the four orderings, and
concatenation with a string.** `char + char` is refused because it is ambiguous
between concatenation and arithmetic (`str(a) + str(b)` says which), and
`string == char` because a length-1 string and a character are different types
(`s[0] == c` is the spelling). Because `char` is in neither the `scalar` nor the
`numeric` category, every row it takes is written out — which is precisely what
keeps `c + 1` and `c * 2` refused without any rejection code.

**DG-1-38-E — mutation. Resolved: unchanged.** `s[i]` stays an rvalue,
`s[0] = c` and `for ref c in s` stay refused. The obvious reading of this phase
is that BUCHAR/1-37's refusal was a type mismatch waiting to be fixed; it was
not. A string's payload may be shared, and what a write through one binding
means for the others is a phase of its own whose hard part is ARC, not `char`.
`t1097_char_string_not_writable` states the refusal now that the types match.

**DG-1-38-F — what a string yields. Resolved: `char`, and it changes output.**
This is the only gate that changes what a shipped program prints:
`t354_foreach_indexed` went from `0 65` / `1 90` to `0 A` / `1 Z`. Two cases
needed their SOURCE changed rather than their golden, and both kept their
assertion: `t349_foreach_collections` sums a string's bytes and now writes
`ord(x)`, still totalling 155; `t1064_string_slice_runtime_bounds` was written
to be console-code-page independent (its own log says so) and keeps that by
reading its multi-byte bytes through `ord`.

**DG-1-38-G — the keyword. Resolved: yes, renumbering accepted.** Token ids are
assigned by first appearance in the flattened grammar, so `'char'` in
`<type_expr>` shifted every terminal after it by one: `TK_CHAR = 2024` and
`TK_STRING` moved 2025 → 2026. DG-1-37-A declined a new terminal for exactly
this reason. The measured cost was eleven `id=NNNN` golden lines, each moving by
one, and three `Expected one of { … }` lines, each gaining `'char'` and nothing
else — audited line by line rather than reflowed in bulk. The alternative was a
primitive type that the "expected one of" diagnostic never mentions, which is a
permanent discoverability hole traded for a one-time mechanical update.

**`variant` does not accept a `char`.** The closed alternative list is chosen in
C++ (BUCHAR/1-36) with a stated payload width, so adding to it is its own
decision with its own questions — whether `is char` and `as char` work, how a
boxed char prints. It was left out of this phase deliberately rather than
half-answered.

### DG-1-37-A through DG-1-37-E — runtime string slicing

The request was `s[from...to]`: a substring whose bounds are computed at run
time. BUCHAR strings are byte strings end to end — `s.len` counts bytes and
`for c in s` yields `int` byte values — so a slice is a byte slice, and nothing
here introduces a codepoint layer.

**DG-1-37-A — the spelling. Resolved: `a..b`, closed.** Three dots would be a
new lexer terminal, which renumbers the token table and shifts every `id=NNNN`
parser-error golden, and would give the language two range spellings. DG-5-W
already declined exactly that and fixed `..` as closed, matching the symbolic
range, so the slice reuses `TK_DOT_DOT` and the whole `<slice_spec>` family.

**DG-1-37-B — where a slice is written. Resolved: the constructor form
`string[a..b](s)`.** It mirrors `view[T, s1..sM](src)` and reuses
`<slice_spec_list>` verbatim, so `SubscriptASTNode` and every consumer of its
`INDICES` stay untouched. The subscript form `s[a..b]` would have wrapped every
subscript's indices in `SliceSpec` nodes across the sem subscript hook and the
lowering subscript implementation, and made `array` slicing parse only to be
refused. The constructor accepts **one range spec only**: `string[3](s)` beside
the `string[3]` capacity type would give one spelling two meanings, so a fixed
index is refused with a pointer to `s[i]`.

**DG-1-37-C — out-of-range bounds. Resolved: trap, with Rust's rule adapted to
closed bounds.** An omitted lower bound is `0` and an omitted upper bound is
`len - 1`, exactly as a view's are. `from` must lie in `0..len` and `to` in
`-1..len-1`, or the program stops with a diagnostic naming the operation; within
those, `from > to` is the empty string. So `string[len..](s)` is `""`, an empty
suffix, while `string[len+1..](s)` traps. Clamping was declined because it hides
an index bug, and because the other BUCHAR bounds checks — dynarray addressing,
sparse reads, the checked allocation doors — all trap. Without the limits on
`from` and `to`, "inverted is empty" combined with an open upper bound would have
turned `string[100..](s)` into a silent clamp.

**DG-1-37-D — a fixed-capacity source. Resolved: accepted, and the result is a
heap `string`.** A `string[N]` result would need a capacity the expression cannot
supply. Both string kinds present a `(data, length)` view to one kernel, so the
source kind costs nothing past the view.

**DG-1-37-E — `s[i]`. Resolved: in the same phase, for strings only.** It had
been silently accepted and emitted nothing. It now reads one byte as `int`, the
value `for c in s` yields, through the same checked view, and is an rvalue — a
string is not mutated through a byte. The terminal diagnostic for every other
kind with no subscript arm stays with the silent-accept class it belongs to.

**Two substring conventions coexist.** The Pascal-derived `copy(s, from, count)`
builtin is 1-based, counted and clamping, shared with PASCALLI through
`bucle_string_view_copy`; the slice is 0-based, closed and trapping, like every
other BUCHAR index. They answer different questions and neither was changed, but
a reader meets both.

### DG-1-102-A - `write` is `print` without the newline, and `flush()` flushes standard output

**Governs:** `languages/buchar/sem/buchar_sem.json` · **Phase:** `BUCHAR/1-102` · **Resolved:** 2026-11-25 · **Status:** in force

A long computation could not keep one progress line on the console. `print`
always ends the line, and nothing flushed standard output: to a console each
write appears at once, but through a pipe it is fully buffered and arrives at
exit. The only workaround was opening the Windows console device as a file.

Resolved: **(A) two builtins, `write(...)` and `flush()`.** `write` takes what
`print` takes, separates it the same way and refuses the same types, and
leaves the newline out. `flush()` flushes standard output and answers nothing.
It flushes nothing else: open `file` handles flush through their own
`f.flush()`. It is the file API's rule, one explicit operation per action, and
its lowering is the print arm with the trailing newline omitted, which both
modes already share. `flush()` answers no `io_status`: an unused status is a
compile error, and a failed flush of standard output, a closed pipe, has no one
to tell. Standard error stays out. BUCHAR writes nothing to it today, and its
runtime errors go to standard output, where the harness compares them, so a
second stream raises a question this gate does not answer.

Rejected: **(B) a `write` that always flushes**, which needs one builtin
instead of two but puts a system call into every call. A loop that builds a
redirected file one cell at a time would pay that cost without asking for it.

Rejected: **(C) `stdout` and `stderr` as `file` handles**, the only option that
also gives standard error. It takes two global names. The handle would need to
be marked as not owning its stream, so that `close` and the destructor never
close the real stdout. The C runtime's text-mode newline translation breaks the
file API's "binary always", and `size`, `seek` and `position` mean nothing on a
stream. It still moves bytes only, so a string needs a conversion loop or
another new method.

Rejected: **(D) keyword arguments on `print`** (`end=""`, `flush=true`), the
familiar spelling. It would answer DG-5-D, whether BUCHAR gains keyword
arguments at all, from inside a small phase. It would also sit beside a call
site that silently drops argument names today, which `BUCHAR/1-103` fixes.

## The finite-difference module

`pde/fdm.bu` ports two Wolfram packages, `FDM/LinearParametric.wl` and
`FDM/NonlinearParametric.wl`. The originals compile a boundary-value problem
into sparse-array generator functions when the notebook is evaluated. BUCHAR
does the same compilation while the program is compiled, so the executable
holds straight-line arithmetic and carries no symbolic engine at all. Four
gates were resolved on 2026-09-15, each on measured evidence rather than on
preference.

**DG-FDM-A - where the configuration lives: the hybrid (A3).** The Symbolic VM
runs only at compile time, so anything shaping the discretisation - the
equation, the scheme order, the variable set - must be known then. Everything
else is a number and can wait. That is the split, and it is forced rather than
chosen. Two further facts closed the alternatives: BUCHAR has no door from a
`string` to a file, so a run-time configuration is an unlabelled column of
numbers rather than `key = value`; and a `let` global cannot stand where a
compile-time literal is required, so the compile-time half is a module of
`expr` constants. A pure run-time configuration could not express a single
structural setting; a pure compile-time one would make a parameter sweep a
recompile.

**DG-FDM-B - where the engine lives: a module of recipes (B1).** A `derive`
crosses a module boundary and replays at the import site, and a recipe in a
module may call others beside it. So the discretiser is a library, not a
template the user copies. This is what makes the physicist's file short: the
equation, the settings, and one instantiation line.

**DG-FDM-C - how stencils are obtained: derived from the Lagrange basis (C1).**
The weights for the k-th derivative on a window are the k-th derivatives of the
window's Lagrange basis polynomials at the point, which `@product`, `@d` and
`@init` produce directly. This is not the original's method - it Taylor-expands
and solves - and the substitution was forced: `@solve` declines a 4x4 linear
system although its documented limit is six, so a fourth-order window cannot be
reached that way. The replacement is better than a workaround. It needs no
solver, it is exact on integer offsets, it handles one-sided boundary windows
by the same expression, and it produced the textbook fourth-order weights in
0.2 s.

**Premise superseded (2026-11-11, `DOCS/UPDATE-43`):** the `@solve` limit
cited here no longer holds. Since `BUCHAR/3-13` (DG-3-13-A) it solves this 4x4,
which `t1103` pins, and since `BUCHAR/3-25` (DG-3-25-A) no count of unknowns
caps it. C1 stands on its other grounds.

**DG-FDM-D - what the examples cover: staged, one idea each.** The 23 demo
notebooks vary along six axes, and six of them differ from a sibling only in a
parameter value. An example corpus reproducing them one-for-one would teach
less than four examples that each add one mechanism. Six settings-only variants
become an edit to the run-time file.

**DG-FDM-E - no cached stencil artifact (resolved 2026-09-15, against the
initial choice).** The `.buex` cache was chosen before compile cost was
measured, on the expectation that higher dimensions would make the derivation
expensive. Measurement reversed it. In one dimension the order-4 derivation
costs 0.2 s, so there is nothing to cache; and in two or three dimensions the
expensive computation is not merely affordable, it is *unnecessary*.

The Wolfram original does a genuine multivariate solve for every mixed
derivative of a box window, and caches the result to disk - `GenerateSchemes`
"calculates or loads", and `GenerateMultiaxialSchemes` ships a progress bar with
a time-to-go estimate, which is what 125 multivariate solves for a 3-D
fourth-order window costs. But on a tensor-product grid the multivariate
Lagrange interpolant is the product of the per-axis one-dimensional bases, so
the multi-dimensional weight is the product of the one-dimensional weights:
`d2/dxdy` over a 3x3 window is the outer product of `{-1/2, 0, 1/2}` with
itself, which BUCHAR produces at compile time from the same `fd_*` recipes.
Cost scales as `d * (order + 1)` rather than `(order + 1)^d`.

Two further facts make the cache the wrong instrument regardless of cost.
BUCHAR cannot perform the multivariate solve at all - `@solve` caps at six
unknowns and fails at four, while a 3-D fourth-order window has 124 - so the
expensive route was never available to cache. And the case where weights truly
cannot be derived while compiling is a non-uniform, adaptive or scattered grid,
where the node positions are not known until run time; a compile-time cache
cannot help there either. Those want weights computed numerically at startup,
once per distinct window geometry, from the linear algebra the standard library
already has.

The principle the resolution protects: **structure is compile-time, geometry is
compile-time only when it is genuinely known then.** A cache blurs that line
instead of drawing it, and adds an artifact whose staleness would be invisible -
a wrong stencil still converges, only slower.

**Premise superseded (2026-11-11, `DOCS/UPDATE-43`):** the `@solve` limits
cited here no longer hold. Since `BUCHAR/3-13` (DG-3-13-A) it solves a 4x4,
which `t1103` pins, and since `BUCHAR/3-25` (DG-3-25-A) a work budget replaces
the cap of six unknowns. A dense system of 124 unknowns still exceeds that
budget, so the multivariate solve remains out of reach, and the decision stands.

**The trap this design must keep naming.** `@select` in a replayed `derive`
body falls to its default, with no diagnostic, when its condition compares
against a symbol that is still free. A structural argument passed as a formal
rather than a literal therefore yields a plausible wrong stencil rather than an
error. Every recipe taking an order, a window or a centre index is replayed
with literals for that reason.

### Coupled fields and internal interfaces - DG-7-10-A through DG-7-10-D

Four gates were resolved on 2026-09-15, after a spike confirmed that
`@d[wrt = V](R)` with a listing on both sides gives `shape(operand)` by
`shape(wrt)`, that a `k` by `k` nested listing materialises into run-time
storage, and that a six-output `derive` crosses a module boundary under a group
binding. 7-9 never exercised any of those, and the whole stage rested on them.

**DG-7-10-A - how the per-point model reaches the assembler: channel-indexed
collections.** One wide matrix would need `k + 4k^2` columns - eighteen for two
fields - laid out by a documented formula, and every index would be a place to
be wrong. Separate collections make an extent catch a shape error that
arithmetic would otherwise absorb: `matrix[float, n, k]` for the residuals,
`dynarray[float, n, k, k]` for the value block, and `dynarray[float, n, 2, k, k]`
for each derivative block, the `2` being the derivative channels DG-7-10-C
needs. A record per point was rejected for the ARC traffic `n` records of
collections would put in the inner loop.

**DG-7-10-B - a field that does not exist in a region: the trivial equation.**
The node still has a row for it, and that row is `u_absent = 0` - an identity
row and a zero right-hand side. The matrix stays square, the cost is one
diagonal entry per absent field per node, and the fill loop says what it means.
Renumbering the unknowns so absent fields take no space saves memory,
complicates every index, and moves a mapping table into the caller.

**DG-7-10-C - a two-sided interface condition lands here after all, against the
phase's own recommendation.** The specification proposed deferring it as an
unrelated mechanism. The maintainer's requirement reversed that: modelling
ferroelectricity and flexoelectricity needs an internal condition in the general
form `F(k_L, u'(x-), k_R, u'(x+), u(x-), u(x+)) = 0`, with the one-sided
expansions implemented rather than approximated, and a node carrying that
condition in place of the bulk discretisation.

The reversal turned out to cost almost nothing, because the module already
derived the one-sided stencils: row 0 of the weight table is the fully forward
window and the last row the fully backward one, and `fdm_window_start` was
simply always choosing the centred one. What was missing was not a stencil but a
**choice**. So the mechanism is one datum per point per channel - which window
that channel's sensitivities refer to - and `u'(x-)` and `u'(x+)` at one node
become two channels pointing at two windows.

Two channels, not more: a node in one space dimension has two sides. The side is
per point and per channel rather than per field, which is enough for two fields
needing different windows at one node, since they can take one channel each.

The framing this resolution buys is worth more than the feature. The slid window
at point 0 *is* the fully forward one and at point `n-1` *is* the fully backward
one, so the general one-sided boundary form was always available at an outer
boundary; 7-10 makes the same form available at an interior node. Boundary
conditions and interface conditions stop being two mechanisms.

It also answers a limitation the module documented as physics advice rather than
as a defect. A bulk window straddling a material join fits a polynomial across a
kink and loses the order of accuracy the scheme promises. With the window a
per-point choice, a node next to the join takes the one-sided window on its own
side. Measured in `examples/buchar/pde/04_fdm_internal_interface` at order 4:
error `1.4e-12` with that rule, `0.18` without it, and no amount of refinement
repairs the second.

**DG-7-10-D - the solver became a caller choice, on evidence.** `fdm_step`
hardcoded `linsolve_bicgstab` and a GMRES restart of 30. An interface row mixes
a one-sided row into an otherwise near-symmetric discretisation, and the
resulting matrix breaks BiCGStab down at every tolerance rather than converging
slowly - measured, not predicted, on a two-material bar whose matrix was dumped
and confirmed correct. GMRES starved at restart 30; at restart `n*k` it solves
the system exactly.

So `fdm_control` gained `method` and `restart`, defaulting to `fm_bicgstab` and
30 - which is what the module always did, so the one-field path stays bit
identical. `restart = 0` asks for a subspace the size of the whole system, which
makes GMRES a direct method up to rounding.

The second half of that measurement is worth recording separately: `tolerance`
is a *relative* residual, and a `1/h^2` discretisation has a matrix norm that
grows as the grid refines, so a tolerance below `||A|| * eps` can never be
reached and every Krylov method reports `ns_iteration_limit` forever. The
module's own default of `1.e-14` is one such value on a fine grid. That is a
property of the problem, not a solver defect, and naming it in the reference is
the only thing that stops it reading as one.

**One assembler, not two.** `fdm_step` builds the `k = 1` collections and
forwards to `fdm_step_system`, so the module holds one chain rule rather than
two that could drift. That is only defensible if the forwarding is exact, so the
value block is folded into the first active channel's own column exactly where
the one-field assembler always put it, and `tests/buchar/cases/compile/t1090`
demands the two surfaces agree bit for bit rather than to a tolerance.

**DG-FDM-H - the residual is a number already, not a second unknown (resolved
2026-09-18).** Demo notebooks 11-16 obtain the residual by adding `res` to the
unknown list - `{du}` becomes `{du, res}`, a row `res[x] - DiffEqn[...]` is
appended - and then read its norm out of the solution vector. That is not a
technique, it is the only door the notebook had: its numeric residual existed
nowhere except inside the generated `bvecFunc` and `AmatFunc`, so solving for it
was the cheapest way to see it.

BUCHAR has the door already. The residual *is* the `res` input to
`fdm_step_system`, and column 0 of `fdm_model` is that same expression as a
number, which is what BUCHAR/7-13 established so that no caller writes its model
twice. Reproducing the original would double the unknown count - `{du, dv}`
becomes `{du, dv, resu, resv}` and the system grows from `2n` to `4n` - to
recover a value already in hand.

What those notebooks actually demonstrate survives the substitution intact:
convergence is declared only when the step test and the residual test both pass,
because an iteration can stop moving at a point the equation does not satisfy.
That pairing is BUCHAR/7-11's subject, and it is a *steady*-problem technique -
notebooks 11-16 are boundary-value problems - although this module met it first
in the evolutionary work.

### Globalization - DG-7-12-A and DG-7-12-B

Two gates were resolved on 2026-09-18, for the two strategies a Newton iteration
that will not start needs. The phase named both mechanisms; what it left open
was where each one lives.

**DG-7-12-A - the continuation policy is a module-owned record and one advance
function.** The alternative was a detector alone, with every caller writing its
own `mu` schedule in the file where its Newton loop already is - which is this
module's usual line, since it owns what is common and the caller drives.

What decided it against that line is that `fdm_history` and `fdm_advance` are
already exactly this shape: a module-owned state record and a function that
advances it by one step, with the loop still in the caller's file. A `mu`
controller is not a loop, it is a state advance, and `fdm_control` is already a
pure iteration-policy record with no assembly content at all. So the boundary
this gate was accused of crossing had already been drawn on the other side.

The failure modes settled it. A schedule that raises `mu` and never earns it
back, or that oscillates against its own detector, is easy to write and hard to
see, and the snap to exactly zero - without which a converged run has answered a
different equation - is the kind of thing that is obvious only once. Writing it
once, testing it once and documenting it once is worth a nine-field record.

**DG-7-12-B - the detector is a normalised ratio, not the bare alternating
sum.** The phase wrote it as `sum (-1)^i (du_{i+1} - du_i)`, which is what the
notebook computes. That number carries the units of `u`, grows with the point
count, and changes sign with the mode's phase, so a threshold on it is a
per-problem, per-grid tuning constant that every refinement invalidates - and
every caller would take its absolute value anyway.

Dividing by the total variation of the same differences gives a pure ratio that
is exactly 1 on a pure checkerboard and 0 on a step with no alternation, so
`0.5` means the same thing on every problem. A detector whose threshold is a
tuning constant is not a detector, and this module's whole line is that a caller
supplies physics rather than tuning.

It is computed in the pass that already applies the update and reported as
`fdm_report.oscillation`, which needed no gate: it is exactly the precedent 7-11
set for `residual_rms` - no second pass, and correct for `k` fields rather than
for the first one.

**What the schedule's ordering cost to get right, and why it is recorded here.**
The first implementation raised `mu` on the detector and lowered it on the
residual, each arm reading its own observation, on the reasoning that a single
quantity driving both directions would ring. Measurement reversed it. A step
near convergence is at rounding level, so its *shape* is noise: a converging run
reported `oscillation` of 0.92 on steps whose residual was falling by an order
of magnitude each time, and a schedule reading the detector first would have
armed a stabilizing term against a run that was landing. The residual now
decides first and the detector only qualifies a raise. Both orderings look
reasonable on paper and only one survives contact with a real trace.

**The measured result, which is not the expected one, and is the more useful
half of this phase.** The strategies work as specified and the model family the
phase named does not need them.

The detector is real and it fires: on a model nonlinear in `u'` in a
convection-dominated regime, started from a sawtooth, `oscillation` reaches
exactly 1 - a pure grid-frequency mode, the thing it was built to see. Newton
then converges through it anyway, to `1.0e-10` in eleven steps, from a zero
start and a sawtooth start alike. **A checkerboard step and a stalled iteration
are two different things**, and on these problems the first never becomes the
second.

Where Newton did fail on that family it failed *arithmetically*: an exponential
nonlinearity overflows once a step overshoots, and the next Jacobian is not a
matrix of numbers. No strategy that still evaluates the model can rescue that -
damping is what controls it, which 7-4's example already taught. So the corpus
does not yet contain a problem that stalls in the way these strategies are for,
and `examples/buchar/pde/09_fdm_globalization` says so in its own header rather
than implying a rescue it does not demonstrate.

What the example does demonstrate is that the term is not free in either
direction, which is worth as much. Armed against a run that was already working
it stalled that run three orders of magnitude short; armed where the steps
really were checkerboards it left an answer three orders better for two extra
iterations. One settings row separates those two runs, and nothing in the module
can decide which side a problem falls on.

**A defect the phase uncovered rather than introduced.** `step_norm` is the mean
relative step, so it divides by the iterate and skips a point whose magnitude is
not above zero - a guard against dividing by an exact zero, which a NaN fails
too. A wholly non-finite iterate therefore skipped every point and reported a
mean relative step of exactly zero, which every step test calls converged: the
measured run had `residual_rms` of `inf`, `step_norm` of `0`, and reported
success on an answer in which every point was NaN. The blended and residual
tests already refused it, so only the default one was blind.

`fdm_step_system` now reports `ns_breakdown` on a non-finite step. The fix is
deliberately narrow: it does **not** police `math.sparse`, where a `linsolve_*`
can still return `ns_success` with an answer that is not a number. Whether every
Krylov solver must validate what it hands back is a `math.sparse` question over
thirteen functions and is left open rather than answered in passing here.

### Decoupled rows - DG-7-22-A

Resolved on 2026-10-30. **A row whose Jacobian is its own nonzero diagonal
alone is solved exactly in `fdm_step_system`, not by the Krylov method.** Every
Dirichlet row and every absent field is such a row, and its Newton update is
exactly `-R/(dR/du)`.

The defect that opened it was a result file changing with the machine. Initial
data `A sin(pi x)` misses `u(1) = 0` by `A * 1.2e-16`, because the sine of the
double nearest pi is not zero. The unpreconditioned solve stops at a tolerance
relative to the whole right-hand side, which a residual that small sits far
below, so the endpoint was never corrected, and the remainder rode through
every later step as rounding noise. A result file printed it to twelve digits,
and the C runtime's `sin` and `cos` - the only numeric inputs a program takes
from outside, whose last bit moves with the runtime's own CPU-feature dispatch
on about one input in a hundred - reshaped it between machines.

Three mechanisms were weighed. A caller-side helper that imposes a boundary
value on the initial field was the smallest change, but it leaves the defect in
every caller that forgets it. Overwriting the decoupled rows' step after the
solve is simpler than eliminating them, but the coupled rows would then have
been solved against the method's approximation of the boundary update, an
inconsistency at the tolerance that only the next iteration absorbs.

Elimination was chosen because it is what a hand-written solver does with a
Dirichlet row, and it keeps every row consistent with the others in the same
solve. The exact update is lifted into the right-hand side of every row that
reaches the decoupled column, the row enters the solve with a zero right-hand
side and a column holding nothing but its diagonal, and every vector any method
builds - the transpose methods and `fm_steepest` included - is then exactly
zero there. The assembly is unchanged: every row is still built by the same
chain rule, and the elimination reads only the shape that came out of it.

Damping still scales a decoupled row's update like any other row's, so the
documented geometric approach of an endpoint under damping below 1 stands. A
wholly decoupled system hands the method a zero right-hand side, which
`fm_steepest` now answers with the zero step instead of a 0/0 breakdown.

### DG-IP-N - the finite-difference module is independent of the Wolfram packages that set its goals

**Governs:** `languages/buchar/stdlib/pde/fdm.bu` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **`stdlib/pde/fdm.bu` is independent of the author's own unpublished
Wolfram Language packages `FDM/LinearParametric.wl` and
`FDM/NonlinearParametric.wl`.** Those packages settle which problems the module
must be able to express. They contributed no code and no method. The module's
`# Derivation:` line states the same relation, and `DG-LICENCE-C` records how
it was established.

Two records of this home say otherwise and keep their words, because a record
is never reworded (DR6):
- the record opening *The finite-difference module* says `fdm.bu` "ports" the
  two packages;
- `DG-7-4-A` speaks of "the Wolfram Language sources this library draws from".

Both were written before `DG-LICENCE-C`. Their decisions stand: the hybrid
configuration, the module of recipes, the Lagrange-basis stencils, the
folder-named modules. What this record replaces is only their account of where
the module comes from. The same correction applies wherever a document of the
tree calls a package "the Wolfram original" of a module.

Rejected: **superseding the two records.** Their decisions are right, and a
superseding record would have to restate all of them to correct one sentence.
Rejected: **leaving them uncorrected.** A reader of this home would meet the
one claim the provenance record exists to refute, with nothing beside it.

## Cross-language benchmarks - DG-BENCHMARK-1-A

**What a cross-language benchmark compares. Resolved (BUCHAR/BENCHMARK-1): the
same program in every language, plus a labelled reference row.** Published
Chudnovsky pi benchmarks for C, Rust and Go call GMP, so they time GMP; BUCHAR
has no arbitrary-precision integer and would be setting hand-written code
against hand-tuned assembly. Each lane under `benchmarks/cross_language/`
therefore runs one algorithm over one hand-written data structure - for pi, a
base-10^9 bignum - so the figure measures code generation. A tuned library
(Python's `int`) may run beside the lanes as a reference row and as the source
of truth for correctness, but is never ranked with them, and no third-party
library was added to supply one. The rejected alternative, each language at its
best library, would have answered a question about libraries.

A lane is written the way a programmer would write it. It routes around a BUCHAR
defect only when the natural form would not compile or would compute the wrong
answer, and says so in its source; a defect that only costs time is left in
place, recorded as open work, and visible in the figures.

**DG-BENCHMARK-2-A - a third-party reference row. Resolved
(BUCHAR/BENCHMARK-2): allowed where the standard library has nothing tuned,
and then required.** A heat stencil has no reference row in Python's standard
library, so `heat2d` uses NumPy: the labelled reference row, and the oracle at
every size, including those the pure-Python lane is too slow to reach. Its
driver refuses to run without it. The rule above therefore reads: a reference
row comes from the standard library unless the standard library has no tuned
equivalent, and a third-party library supplies only a reference row, never a
lane. Rejected: no reference row for `heat2d`, which would leave the large
sizes checked only by two compiled lanes that could agree on a wrong answer;
and NumPy when present with C++ as the fallback oracle, a second path whose
check is weaker and which nothing would exercise.

**DG-BENCHMARK-2-B - where the cost of units is measured. Resolved
(BUCHAR/BENCHMARK-2): as a second BUCHAR lane of `heat2d`.** The question is
whether typing a loop's quantities costs anything at run time, so its comparison
is with the same BUCHAR program untyped, not with C++. A lane shares that
program's driver, oracle and sizes; a separate benchmark would have duplicated
the C++ and Python lanes or imported them across directories.

**DG-BENCHMARK-3-A - a benchmark no library can check. Resolved
(BUCHAR/BENCHMARK-3): published values, and the C++ lane as the oracle.**
`nbody` has no tuned equivalent in any library, and NumPy over five bodies would
be slower than the loop it replaced, so the rule above leaves it no reference
row. The C++ lane runs first at every size instead, its energies must equal the
Benchmarks Game's published ones wherever a size has them, and every other lane
is compared with it; it stays a ranked lane, and no reference row is printed.
The shared driver takes an oracle lane in place of a reference program for this.
Rejected: the Python lane run as a reference, which is not a tuned library and
takes hours at the published 50 000 000 steps; and the published values alone,
which leave every other size checked only by lanes that could agree on a wrong
answer - the weakness `DG-BENCHMARK-2-A` already refused.

**DG-BENCHMARK-4-A - C++ that keeps a guarantee BUCHAR does not. Resolved
(BUCHAR/BENCHMARK-4): two C++ lanes.** `mandelbrot`'s probe found that C++ as
written carries two checks BUCHAR's `complex` does not: clang follows the
inline product with C's Annex G NaN recovery, a test of each component and a
`__muldc3` call, and libc++'s `std::norm` tests both components for infinity
before squaring. Neither can fire in the program. `-fcx-limited-range` removes
the first, as `-ffp-contract=off` matches BUCHAR's contraction; no flag removes
the second. The benchmark therefore keeps `C++` as written, the baseline every
ratio is drawn against, and adds `C++ (unguarded)`: the same program built with
`-fcx-limited-range` and with the squared magnitude written out. The first pair
of lanes measures what the guards cost and the second pair code generation
alone. A lane carries its own flags and a record keeps them beside it. Rejected:
the flag on the only C++ lane, which removes the smaller of the two guards and
leaves the larger unexplained; C++ at its default alone, which reports the
guards' cost as a BUCHAR advantage in code generation; and the escape test
written out in the only C++ lane, which departs from the natural program with
nothing in the figure to say so.

**DG-BENCHMARK-4-B - what `mandelbrot` checks. Resolved (BUCHAR/BENCHMARK-4):
two counts, not the published bitmap.** Every lane prints the number of points
that never escape and the sum of the escape iterations of those that do, both
compared exactly. The sum is the stricter check of the complex arithmetic - a
point escaping one iteration early changes it, where the bitmap records only
membership - and nothing but the complex loop is inside the timed bracket.
Rejected: the Benchmarks Game's bit-packed P4 output as a digest, which puts
integer bit packing in the bracket and could not be held to the published file,
which is not in the repository; and both, for the same cost.

**DG-BENCHMARK-5-A - what checks `interpreter`. Resolved (BUCHAR/BENCHMARK-5):
the C++ lane as the oracle, held to the published sums.** No library interprets
the benchmark's bytecode, so `DG-BENCHMARK-3-A` applies: the C++ lane runs first
at every size, its sum must equal the published sum of the primes below `n`
(OEIS A046731) at each of the three sizes, and every other lane must equal it
exactly. There is no reference row. The specification, written before
`DG-BENCHMARK-3-A`, had named one: the same sum computed directly in Python,
labelled as not a library. Rejected: that row, which would have made a
reference row something other than a tuned library and needed the method page
and the generated tables to say so for one benchmark; and a reference row
running the sum directly in C++ to show what interpreting costs over native
execution, rejected for the same reason - the README states that cost from a
probe instead.

**DG-BENCHMARK-6-A - what checks `lu`. Resolved (BUCHAR/BENCHMARK-6): NumPy's
rank-1 updates.** The reference factors the same matrix without pivoting, one
column division and one outer product subtracted from the trailing block per
step - the library `matmul` already requires, written as its users write it.
Each entry goes through the lanes' operations in the lanes' order of `k`, so
it is bit-identical to the loops at every size and the check stays exact.
Rejected: `scipy.linalg.lu_factor`, a second third-party library and a
pivoting LAPACK factorisation, whose factors differ from the lanes' and could
be compared only through a solve; and no reference row, with the C++ lane as
the oracle as `DG-BENCHMARK-3-A` allows, which the probe made unnecessary by
showing the NumPy updates bit-identical. The original entry had asked for SciPy
only because it assumed no NumPy form would agree exactly.

**DG-BENCHMARK-6-B - `matmul` and `lu` in one phase. Resolved
(BUCHAR/BENCHMARK-6): two benchmarks, delivered together.** The driver reads
one `seconds` per program, and BUCHAR has no dense factorisation to set beside
the loop - the `direct_*` builtins take a `sparsematrix` and keep their
factors opaque - so one program timing the product and then the LU could not
give the operator lane a comparable figure. `matmul/` and `lu/` are therefore
two directories, each with its record and page, sharing the fill, the
checksum and the reference library. Rejected: two phases, which would have
split one specification and one probe; and the product alone, which drops the
triangular loop nest - the shape that turned out to keep its range checks.

**DG-BENCHMARK-8-A - what checks `symbolic_jacobian`. Resolved
(BUCHAR/BENCHMARK-8): the C++ lane as the oracle, held to the published
root.** No library has a tuned Newton iteration over this system, so
`DG-BENCHMARK-3-A` applies, as `DG-BENCHMARK-5-A` applied it: the C++ lane
runs first at every size, the root it reaches from Burden and Faires' start
`(0.1, 0.1, -0.1)` must be the published `(1/2, 0, -pi/6)` to `2 x 10^-9`, and
every other lane must equal its count of converged starts exactly, its sum of
the roots to a relative 1e-9, and its textbook root to one printed unit. There
is no reference row. Each program prints that textbook root, computed once
outside its timed trials, so the published answer has something to be checked
against; the lattice's count and sum have no published value. Rejected: SymPy's
`lambdify` as a reference row - a third-party library that is not a tuned one,
answering how fast Python's own symbolic route runs, a different question from
whether `@d` costs BUCHAR anything; and the hand-written Python lane as the
oracle, which the original entry recommended before `DG-BENCHMARK-3-A` existed,
and which stops at `side = 47`, leaving the largest size unchecked.

## `dynarray` element access and layout - DG-6-3-A and DG-6-3-B

**DG-6-3-A - how a loop stops re-reading the header. Resolved (BUCHAR/6-3):
the language hoists it, and alias facts in core follow as `6-5`.** An element
store carries no alias information, so it may overwrite the header; every
`a[i]` in a loop therefore re-read the store pointer, extent and element size
and kept its bounds check. Hand-annotating the optimized IR showed what LLVM
needs to hoist the header itself: element accesses with TBAA disjoint from the
header's fields *and* a handle known nonnull, aligned and dereferenceable.
Either alone leaves every load in the loop.

- **(A) Alias facts in core, LLVM hoists.** BIR `Load`/`Store` would carry an
  alias class and pointer facts would reach parameters and loads. General -
  lists, records and loops of any shape would benefit - but a change to the
  shared IR, and unsound for the commonest case as it stands: an `int` element
  tagged compatibly with C's `int64_t` still aliases the header's integer
  fields, and a tag private to BUCHAR is wrong wherever an inlined C runtime
  body reads elements through a typed lvalue, as the linear-algebra fragment
  reads `double`.
- **(B) Lowering hoists, chosen.** A loop whose syntax cannot change any header
  reads each subscripted array's store and extents once on entry, and each
  access becomes `buchar_dynarray_atK`, which reads no memory. "Cannot change"
  is an allowlist: no user call, since a by-value dynarray argument shares the
  caller's handle and a callee reaches every global; no method but
  `.dimensions`; no assignment to anything but a header-inert value; and any
  node kind not on the list stops the analysis. Language-only, no TBAA
  soundness question, and parity holds by construction because both pipelines
  run the same Tier-C code. A missed mutation path would read a stale header,
  which is why every rule answers "unstable" when unsure and costs only the old
  code when it does.

(B) covers the measured loops now; (A) is kept as `6-5` for the loops (B)'s
rule must refuse.

**DG-6-3-B - how many allocations a `dynarray` is. Resolved (BUCHAR/6-3): one.**
The header, its extents and - when the extents are known at creation - its
initial flat store share one ARC allocation, through a language-neutral sized
door, `bucle_arc_alloc_zeroed`. The store moves out of line the first time a
`resize` replaces it, and its inline bytes then stay unused until the array is
freed: memory traded for an allocation on the path every value takes. The
alternatives were three allocations, as before, and two - header with extents,
store separate - which cost the same new door for half the saving. Creation
became one `new_shaped` call carrying the extents, replacing core's
`new` / `set_extent` / `commit` protocol, because a store cannot join an
allocation that already exists.

## Where a `dynarray`'s inline store starts - DG-6-11-A

**DG-6-11-A - how the inline store is aligned for 32-byte vector access.
Resolved (BUCHAR/6-11): from the object's address, (A').** DG-6-3-B put the
store `round16(40 + 8 rank)` past the payload, which a 16-byte ARC header
follows. In a 32-byte-aligned block - the heap's large blocks - a rank-2 or
rank-3 store therefore began 16 bytes past a boundary, half of every 32-byte
load and store spanned two cache lines, and `matmul` at `n = 300` paid 15% for
it on the i5-8350U.

- **(A) A constant offset rounded for a 32-byte-aligned block.** One line, but
  it trades one assumption about the heap for another: a block placed 16 bytes
  off a boundary, as small ones can be, would lose the alignment it has.
- **(A') The first 32-byte boundary past the extents, computed from the
  object's address, chosen.** Every array reserves 31 bytes of slack, so the
  store is aligned whatever the heap returns and still shares the one
  allocation. The cost is the slack and an add-and-mask wherever the fragment
  asks whether a store is inline. Lowering never computes the offset - it reads
  `data` - so the change is the fragment's alone and parity holds unchanged.
- **(B) An aligned ARC allocation door.** A core change to the object model's
  allocation and release, and to the `calloc` naming the allocation-tracing
  redirect relies on, for a guarantee (A') gives inside one fragment.
- **(C) An out-of-line aligned store above a size.** Brings back the second
  allocation DG-6-3-B removed, with an aligned allocate and free pair besides.

32 bytes is the vector width of the `x86-64-v3` program baseline; 64 would
cost up to 48 bytes an array for a width no program is built for. The slack is
reserved even for an array created without a store, because its null `data` is
compared with the computed address, and an address past the object could be a
neighbouring block's store. A store moved out of line by a resize is the
allocator's, 16-byte aligned, as before.

## Assigning into a collection's own storage - DG-6-12-A and DG-6-12-B

**DG-6-12-A - where an assignment decides to copy into its target. Resolved
(BUCHAR/6-12): a runtime assign door per collection kind, (B).** An assignment
from a borrowed collection cloned the source, released the target and stored
the clone, so `factors = a;` between two `matrix[float, 100, 100]` values
allocated a store and freed one every time. On Windows a freed block of about
60-82 KB goes back to the system and faults in again, which made `lu` 1.8x C++
at `n = 100`. `std::vector`'s assignment copies into the storage it has.

- **(A) Lowering emits the test.** The reference count, the shape comparison
  and the copy as BIR, with a branch to the clone. Every collection's layout
  would be stated twice, in its fragment and in lowering, against RUNTIME-5's
  one C spelling. Core cannot hold it under LA1, and the language arm would
  have to repeat core's target resolution and borrowed-or-owned classification.
  It buys nothing: above `-O 0` the fragment body is inlined into the program
  (P5), so the optimizer sees the same code either way.
- **(B) A runtime door, chosen.** `buchar_<kind>_assign(target, source)` takes
  the contract of `bucle_string_arc_append`: it consumes the caller's reference
  to the target and answers the handle to store. A target nothing else holds
  whose shape fits is refilled, its elements released and the source's copied
  in; any other is released and replaced by a clone, which is what every
  assignment did before. Core calls the door when the language names it in the
  Tier-B clone table under `<kind>_assign`, and keeps clone, release, store
  otherwise, so PASCALLI's output is unchanged. No new op, so parity holds by
  the shared table.
- **(C) Core tests the count, a door copies.** The generic reference-count test
  in lowering and a `<kind>_copy_into` that checks the shape. One rule in two
  places, where DG-1-57-A keeps the string's whole in its fragment.

What a fitting shape is, per kind: a `dynarray` of the same rank, extents and
element; a `list` whose capacity holds the source's length, which keeps that
capacity as `std::vector` does, so `capacity` after an assignment reports the
target's buffer rather than an exact fit; a `set` or `assoc` of the same table
capacity and witnesses, which takes a copy of the source's table and so
iterates in the source's order; a `sparsearray` whose capacity holds the
source's entries; a `sparsematrix` with the same rows, columns, element and
nonzero count, because CSR keeps no spare capacity. The reference count proves
the target unshared because every borrow retains (DG-1-58-A); a count too high
costs the clone, never a wrong value. Only a borrowed source takes the door: an
owned value is moved in as before, and an array literal fills a new array.

**DG-6-12-B - how a whole aggregate refills its collection fields. Resolved
(BUCHAR/6-12): a per-type assign function in core lowering, (A).** A record,
tuple or static array was assigned in three steps over the whole value: the
element witness released every ARC leaf of the target, one copy moved the
bytes, and the witness copied every leaf in, cloning each collection. By the
third step the target's collections were gone, so no door could refill one.

- **(A) `__arc_assign_<T>(dst, src)`, chosen.** Emitted once per type from the
  Tier-B names the assignment already carries, it walks both values field by
  field: a field that owns nothing is copied as bytes, a `string` or resource
  is retained and the old one released, a collection goes through its door,
  and a nested record, tuple or static array recurses. It replaces the three
  steps only for a borrowed source whose type has a collection leaf with a
  door, and a type with a `variant` leaf keeps them, because the active
  alternative can differ between the two values. The witness, its calling
  convention and every string-only aggregate are unchanged.
- **(B) A fourth witness op, "assign from".** It would change the witness from
  `(op, slot)` to `(op, slot, src)`, the convention every collection fragment
  calls it by - a runtime ABI change for what only assignment needs.
- **(C) The walk inline at every assignment.** No new function, but each site
  unrolled per field, and per element for a static array.

## Appending to a list - DG-6-13-A

**DG-6-13-A - how an append's fast path inlines. Resolved (BUCHAR/6-13):
growth out of line, and a slot door for an element with no ARC part, (c').**
`buchar_list_append` stayed a call even though its body is in the program
module (P5): the doubling loop and the checked reallocation made it too large
for the inliner. After the call a loop reloaded and re-checked the header of
every `dynarray` it subscripted, so `dijkstra`'s breadth-first search over a
`list[int]` took 1.24-1.4x C++'s, against 0.73-1.0x over a pre-sized
`dynarray`. Forcing the call inline recovered only a fifth, because the
inlined body still copies the element with a `memcpy` of a size read at run
time and copies it in through the list's element descriptor. The first may
write anywhere, and the second is an indirect call.

- **(a) Growth out of line in the fragment.** A `noinline`, cold `list_grow`
  leaves the capacity test small enough to inline. This change is the
  runtime's alone, and it buys the measured fifth: the untyped copy and the
  indirect call remain.
- **(b) Lowering emits the fast path.** The capacity compare, a typed store
  and the length update in BIR, with a call only to grow. This would state
  `BucharList`'s layout twice, in its fragment and in lowering, against
  RUNTIME-5's one C spelling. That is the cost DG-6-12-A refused.
- **(c') Both, with (b) through a slot door, chosen.**
  `buchar_list_append_slot(list)` reserves, counts the new slot and returns
  its address, and its body inlines because growth is (a)'s `list_grow`. For
  an element of a plain integer or real type, which has no ARC part and so
  nothing to copy in, lowering stores the value into that slot with a typed
  store. Every other element keeps `buchar_list_append`, which inlines its
  capacity test too. The layout stays in the fragment, and lowering decides
  only between a typed store and a copy. The store's alias tag is the one
  DG-6-5-A gives a `dynarray` element. It is sound because every list kernel
  reads an element as bytes.

Insertion into a `set` or `assoc` hashes the key, so it has no fixed-size fast
path to emit. Moving their growth out of line was left until a benchmark asks
for it. A `list` read from a BUD file and a `list[T](collection)` conversion
still take the copying append, which now inlines its capacity test.

(c') alone left the growth call itself, and the maintainer asked for that to be
removed in the same phase. `list_grow` is opaque, so a loop that appended still
reloaded every `dynarray` header after each conditional append, and the search
stayed at 1.14-1.16x C++'s. Two established rules close it, and neither needed
a new gate:

- **The append joins DG-6-3-A's allowlist.** The loop reloaded headers because
  `LoopHeaderScan` refused every method but `.dimensions`, so the loop lost 6-3's
  entry hoisting. A list's `append` writes the list alone. When every argument
  is header-inert, the rule a builtin call meets, it copies in nothing that
  holds a collection. So it cannot change a `dynarray` header, and the loop
  keeps its hoisted headers past the call. A collection argument, or a `ref`
  receiver, still makes the loop unstable.
- **The list's counts take DG-6-5-B's type.** `len`, `cap` and `elemSize`
  became `dynarray_header_int`, for the reason the `dynarray` header did: the
  typed `long long` store into the slot otherwise might overwrite them, and the
  loop re-read them after every append.

With both, the loop holds `len`, the store pointer and the element size in
registers, and an append costs a capacity load and two stores. The search
then runs at 1.05-1.07x C++'s, whose queue is a `vector` grown by
`push_back`, at `n` = 1000 and 2000. A pre-sized
`dynarray` stays faster: it has no capacity to test and no length to store.

## Bounds checks a loop proves - DG-6-6-A

**DG-6-6-A - which in-range fact lowering states. Resolved (BUCHAR/6-6): the
extent's known value, and an unchecked access where a `range` proves it.**
After DG-6-3-A a hoisted extent is a header read on loop entry, and when an
opaque call ran before it - `new_shaped`, creating the result the loop fills -
LLVM cannot equate that read with the `na` the source already holds. In
`subtract` all four checks survived: the result's, and those of both operands,
whose extents are re-read after the call. Annotating the unoptimized IR by hand
and re-running `opt -O2` settled what each fact buys:

- **(A) The creation extent as the hoisted value.** Folds the result's checks
  only, half the measured gain.
- **(B) Every hoisted extent from the statement that established it** - a
  creation, or `let n = a.dimensions(k)` - when only header-stable statements
  lie between, chosen. All four folded, and LLVM drops a guarded one such as
  `if i < nb:` by itself, so the loop became branch-free. It cannot fold
  `dynarray[int, n + 1]` over `range(n)`: BUCHAR integers wrap, so no flag
  says `n + 1` did not, and an `extent >= 0` assumption did not help either.
- **(C) An unchecked access when lowering proves the index in range**, chosen
  with (B). The index is the variable of an enclosing `range(E)` loop, and the
  extent is E, `x.dimensions(k)` itself, or for rank 1 `E + c` with a literal
  `c >= 0`, which cannot have wrapped because a rank-1 extent is never
  negative. It covers what (B) cannot, and misses a guarded access, which (B)
  covers.
- **(D) A BIR assumption.** A core op and every P3 site, to state the same
  equalities (B) states by choosing a value; rejected.

Both chosen rules are Tier C, so the two pipelines agree by construction. Their
soundness rests on 6-3's allowlist: a fact travels only past statements it
accepts, and an error there is an unchecked access, not a stale check.

## Alias facts for a loop the allowlist refuses - DG-6-5-A, -B and -C

DG-6-3-A's option (A), kept as `6-5`. Hand-annotating the optimized IR of a
`subtract` loop that calls a user function, and re-running `opt -O2`, measured
what each fact buys: element TBAA alone hoisted one extent; pointer facts alone
nothing; both together every header read, leaving two element loads and one
store; `dereferenceable_or_null` in place of `nonnull` left every parameter's
header in the loop. Two TBAA rules shape every option: tags under different
roots always may alias, and differently named tags under one root never do.

**DG-6-5-A - how BIR carries an alias class. Resolved (BUCHAR/6-5): a typed
flag on `Load`/`Store`, realized in C's own type system.** A typed access
asserts that its memory is only ever accessed as its own scalar type, or as
bytes; `bir_to_llvm` derives the tag from the access type with clang's names
under clang's root, so inlined fragment code and generated code share one type
system and an element a C kernel reads as `double` or `int64_t` is the same
object to both. The language chooses which accesses are typed; core names no
language. The cost is a dependency on clang's spelling: if clang renamed
`long long`, ours and its would be siblings that never alias, which miscompiles
rather than fails, so `check_runtime_fragments.py` pins the names against the
fragments' bitcode. Rejected: named classes under a private root, which are
sound against C only because cross-root accesses always may alias - so the
header reads inlined from C would still alias every element, unless lowering
read the header itself and stated the fragment's layout a second time - and
scoped `noalias` domains, which meet the same boundary.

**DG-6-5-B - what retypes the header. Resolved (BUCHAR/6-5): `_BitInt(64)`.**
`rank`, `cap`, `elemSize` and `shape[]` were `int64_t`, which clang tags
`long long`, the tag of an `int` element. An `enum`, `uint64_t` and a wrapping
struct all keep that tag; `_BitInt(64)` alone has its own, with the same size
and alignment. `data` and `elemDesc` are `any pointer`, so a handle element
gains nothing and is left untyped. Rejected: tagging `float` elements only,
which leaves the integer loops that motivated the phase as they were.

**DG-6-5-C - where pointer facts come from. Resolved (BUCHAR/6-5): a
`dynarray` a program can read is never null.** LLVM speculates a header read
only from a handle known `nonnull`, aligned and dereferenceable. A null handle
exists only in a slot no source read reaches - the null-init before a
declaration, which a scope-exit release reads - because a read before a
declaration, of a global before its definition included, is refused. So a
parameter, a source read of a variable, and the call that produces a value
stored into one state `nonnull`, `align 8` and the header's size for the
array's rank. Facts sit on the value's origin as well as on loads because
promoting a slot to a register keeps `nonnull` and drops dereferenceability.
Rejected: `dereferenceable_or_null`, measured to hoist nothing from a
parameter, and a null check at loop entry, which returns loop knowledge to
lowering.

## Appending to a string - DG-6-9-A and DG-6-9-B

An assignment shares a string's payload by retaining it, so a string has value
semantics only while nothing writes a payload in place. Every append used to
build a new string, which kept that true and made a loop of appends quadratic.

**DG-6-9-A - where an in-place append lives. Resolved (BUCHAR/6-9): a shared
algorithm in BUCLE's string fragment, over a sixth adapter.**
`bucle_string_arc_append` writes in place only at a reference count of 1, and
concatenates into a fresh string otherwise. The language adds
`bucle_string_arc_reserve`, because only it knows how its payload owns its
bytes. The options were:

- **(A) Copy-on-write in BUCHAR's string fragment.** BUCHAR only, classes L and
  S.
- **(B) The same, with every unretained borrow made to retain**, so that a count
  of 1 is exact. This would have absorbed `1-58` and charged a retain to every
  string borrow.
- **(C) A shared algorithm, chosen.** The uniqueness rule is not a language
  decision, so a second language reaches it with one call and no fragment of
  its own. The cost is an adapter in every language that links the shared
  fragment, which is BUCHAR and PASCALLI; BUBAS links it for no symbol.

The count is not a uniqueness proof while an unretained borrow is live. A `for`
source and a plain parameter borrow without retaining, so an append through a
`ref` to the same storage is visible through the borrow. Before this the same
program read a freed payload. `1-58` closed it (DG-1-58-A).

**DG-6-9-B - which spellings append. Resolved (BUCHAR/6-9): `s += t`, and
`s = s + t` with the target the left operand of a top-level `+`.**
The second form covers a named `string` or a `ref` to one, and it admits a
`char` operand because its binary form does. `s = s + a + b` keeps its
concatenation, because appending `a` first would change what a later operand
naming `s` reads. A `string[N]` target keeps the concatenation as well: its
capacity is a property of its type, not something to grow.

## Borrows that hold a reference - DG-1-58-A and DG-1-58-B

A `for` over a named collection and a default parameter both borrow: each read
the caller's ARC handle without retaining it. A body that reassigned the
source, or a callee that reassigned the global it was passed, released the
payload still being read, and an append through a `ref` to the same storage
was visible through the borrow, because a count of 1 did not prove uniqueness.

**DG-1-58-A - how a borrow is made safe. Resolved (BUCHAR/1-58): it retains.**
A `for` over a borrowed source retains the handle on entry and releases it in
the loop's exit block, which `break` reaches as well; a `return` releases every
loop it leaves. A default parameter of a top-level ARC type is retained in the
prologue and released by core's scope-exit walk through `ownedValueParams`, the
contract core's own value-string parameter already used. The options were:

- **(A) Retain at the borrow, chosen.** Class L only, one non-atomic
  increment and decrement per loop and per ARC parameter per call, and the
  count becomes a uniqueness proof for a top-level handle - which is what
  DG-6-9-A's in-place append assumed.
- **(B) Retain only where an alias can reach the source** - a loop whose body
  writes it, an argument that is a global, a `ref` parameter, or passed `ref`
  in the same call. Cheaper, but its soundness is an alias analysis, and a case
  it misses is a use-after-free rather than a missed optimisation.
- **(C) Refuse the write in semantics.** It cannot see a callee writing a
  global it was passed without interprocedural effects, and it rejects
  programs that are correct.

**DG-1-58-B - which borrows. Resolved (BUCHAR/1-58): every top-level ARC kind.**
One `arc_retain` serves `string`, `list`, `set`, `assoc`, `dynarray`, sparse
and resource handles alike, and the `list` loop showed the same defect as the
`string` one. A `record` or `tuple` parameter's leaves stay borrowed: retaining
them is the witness copy-in, which deep-clones a `list` leaf and would change
Model B, under which only `own` acquires ownership. `1-63` owns that case.

**DG-1-63-A - how an aggregate parameter's leaves are held. Resolved
(BUCHAR/1-63): a retain-only walk.** A default `record`, `tuple` or `variant`
parameter is a byte copy of the caller's aggregate whose ARC leaves stayed the
caller's, so a callee that reassigned the global it was passed freed the leaves
the parameter read. The prologue now calls the type's element witness with its
retain op, and core's scope-exit walk destroys the leaves through
`ownedValueParams`, the contract DG-1-58-A used for a top-level handle. The
options were:

- **(A) The witness's retain op, chosen.** One increment and decrement per ARC
  leaf per call. A `list` leaf is retained, not cloned, so Model B is unchanged
  and the leaf counts become a uniqueness proof, as DG-1-58-A made the
  top-level ones. A caller-side append through a global to a `list` leaf stays
  visible through the parameter, as it does for a top-level `list` parameter.
- **(B) The witness's copy-in op.** It makes the parameter independent of the
  caller, but every call costs the size of every collection leaf, and a default
  parameter would then behave as `own` does - the change DG-1-58-B declined.

## Writing a shared string - DG-1-57-A

`insert` and `delete` wrote a string's payload in place with no uniqueness
test, so `var t: string = s; insert("!", s, 1);` changed `t` too, and so did a
string appended to a list, kept as a `set` key, or returned from a function. It
was the first observable answer to the question DG-1-38-E left open - what a
write through one binding means for the others - and the wrong one: a deleted
byte in a `set` key left the set unable to find either spelling. The same core
arms serve PASCALLI, whose `Insert` and `Delete` did the same.

**DG-1-57-A - where the uniqueness test lives. Resolved (BUCHAR/1-57): a door in
BUCLE's string fragment, called by core before every in-place write.**
`bucle_string_arc_unique` returns its argument when the reference count is 1
and an exact copy otherwise, consuming the caller's reference as
`bucle_string_arc_append` does. Core's `Bk::Insert` and `Bk::Delete` call it on
every ARC string target and store the result back through the target's lvalue
address - the path `ArcEnsure` already used - so a `ref` parameter or a
`for ref` element is replaced where it lives. The options were:

- **(A) The shared door, for every language, chosen.** DG-6-9-A's argument
  applies unchanged: the uniqueness rule is not a language decision. PASCALLI's
  `Insert` and `Delete` gain copy-on-write too, which is what an AnsiString
  does, and its `string_aliasing` case now prints the unchanged copy.
- **(B) The same door, opt-in through `lower.json`.** A key whose only purpose
  is to keep a language's known defect.
- **(C) A door in BUCHAR's string fragment.** Reverses DG-6-9-A for two
  mutators.
- **(D) A copy at assignment.** Every sharing site - assignment, append,
  `return`, field store, copy-in - changes, every `t = s` costs the string's
  length, and DG-6-9-A's in-place append loses its premise.

The count proves uniqueness only while no borrow is unretained, which 1-58 made
true for top-level handles (DG-1-58-A). A count that is too high costs a copy,
never a wrong value. A `record` parameter's leaf (`1-63`) cannot be an `insert`
target, because semantics admits only a mutable symbol there.

## Numeric literals - DG-1-51-A through DG-1-51-C

A number literal's node carries `value`, a `double`, beside `text`, the lexeme
as written. Every integer was read from `value`, so `9007199254740993` printed
`...992` and `9223372036854775807` rounded to 2^63 and wrapped, silently.

**DG-1-51-A - where the exact integer comes from. Resolved (BUCHAR/1-51): the
lexeme, through one core reader.** `sem::helpers::readNumberLexeme` reads the
decimal lexeme without a `double` and says whether its value is an exact
`int64`, fractional, or out of range. The core literal-typing op and the core
literal lowering op both read through it, as does `evaluateIntegerConstant`.
The options were:

- **(A) Read `text`, chosen.** No contract change: the AST already holds the
  exact source spelling, which is what a source-shaped AST is for. PASCALLI
  shares the two core ops and is fixed by the same change; BUBAS types its
  literals in its own pass. The cost is class K and the full suite of all three
  languages.
- **(B) An exact-integer field on the AST node**, filled when the parser builds
  it. A second copy of information `text` already holds, plus generator work
  and a new argument on a Tier-A op - which still touches core - and it fixes
  BUCHAR alone.
- **(C) A BUCHAR-only sem hook and Tier-C lowering op.** It stays out of core
  by copying a generic op into the language (LA1, LA2), and leaves the shared
  op wrong.

**DG-1-51-B - an integer literal past `int64`. Resolved (BUCHAR/1-51): refused
at the literal, in every context.** `9223372036854775808` is a positioned error
even in a `float` slot or under a unary minus, so `int64`'s minimum is written
`-9223372036854775807 - 1`. The refusal is the core literal-typing op's
`OutOfRange` arm, and `BUCHAR/5-38` lifts it where a `bigint` is expected
(DG-5-38-C).

**DG-1-51-C - which type a literal has. Resolved (BUCHAR/1-51): the spelling,
unless a declared type decides.** With nothing else to go on, a decimal point
or an exponent makes a `float` and digits alone an `int`, so `let x := 1e3;` is
a `float`, where it used to be an `int`. A declared type decides
instead: a real-spelled literal whose value is a whole number in the slot's
range is a value of the slot's integer type, so `let n: int = 1.5e3;` is 1500
and `let b: int8 = 2.0;` is 2. A fractional value takes the ordinary
float-to-int mismatch, and an integral one out of range takes the range error.
"Declared type" means every expected-type position: a declaration, an
assignment, an argument, a return, a field default, and a collection element.
Only the literal adapts, never an expression over it, so `let n: int = 1e3 + 1;`
is refused.
## Reading a line - DG-1-56-A

`input()` read a line into a fixed 4096-byte buffer and returned at most 4095
bytes with no diagnostic. The newline skip that followed then consumed a byte of
the line, not the newline, so the tail was read as the next line and every later
read was out of step.

**DG-1-56-A - what a line longer than the buffer does. Resolved (BUCHAR/1-56):
the result grows.** `buchar_input` reads the line in 4095-byte chunks through
the same scan-set door, appending each to the result with doubling growth, until
a chunk stops short at the newline or the end of input. The options were:

- **(A) Grow the result, chosen.** No language surface; the change stays in the
  string fragment, class S. A line is read whole, whatever its length, as a
  `readln` or a Python `input()` reads it.
- **(B) Trap with a diagnostic.** Also class S, but it keeps a hard limit in the
  language that a long data line, the case that found the defect, still cannot
  pass.
- **(C) Report a status.** A flag or status value the program tests is language
  surface - semantics and lowering, classes H and L - and still leaves the
  program unable to read the line.

## Unsigned 64-bit values - DG-1-52-A and DG-1-52-D

A `uint64` at or above 2^63 printed, divided, ordered and converted to `float`
as the negative `int64` with the same bits. Who decides that an operation is
unsigned, and who writes the value, are core questions recorded in
`docs/decisions/lowering.md` as DG-1-52-B and DG-1-52-C: BUCHAR sets `unsignedIntegers` in
its lowering contract, and BUCLE owns the writer.

**DG-1-52-A - which operations read the value unsigned. Resolved (BUCHAR/1-52):
every operation whose answer depends on the top bit.** `print`, `str()`, `/`,
`//`, `%` and their compound forms, the four orderings, and every conversion to
`float` - declared, assigned, returned, passed, mixed with a `float` operand,
`float()`, the math builtins and the complex widenings. An operation is unsigned
when either integer operand is a `uint64`, as the join already makes `uint64 +
int` a `uint64`. `+`, `-`, `*` and equality need no change: their bits are the
same either way. DG-1-76-A revised the orderings and equality between a
`uint64` and a signed operand. Rejected: only `print` and `//`, which the defect was first
reported as - it leaves `%`, `<` and `float(n)` wrong beside them.

**DG-1-52-D - a literal at or above 2^63. Resolved (BUCHAR/1-52): still
refused.** DG-1-51-B stands in a `uint64` slot too, so such a value is reached by
arithmetic (`zero - 1`, `half + half`). Lifting it means moving the range
diagnostic from the core literal-typing op into the expected-type hook and
making `ConstValue` folding unsigned-aware, which is `BUCHAR/5-38`'s path
(DG-5-38-C) rather than a separate one.

**DG-1-66-B - the type of an integer `min` or `max` beside a `uint64`.
Resolved (BUCHAR/1-66): the type that holds the answer exactly.** `max` is a
`uint64` when either operand is one, because it is at least that operand;
`min` is a `uint64` only when both are, and `int` otherwise, because it is at
most the other operand. Both choose exactly: a negative `int` is below every
`uint64`, so `min(2^63, -1)` is `-1`. Every other integer pair stays `int`.
Rejected: **the arithmetic common type**, under which the left operand wins at
equal width, so `max(int, uint64)` would print signed and `max(uint64, int)`
would not. Rejected: **`uint64` only when both are**, DG-1-52-B's rejected
rule, which leaves `max(2^63, 1)` signed. Exactness departs from DG-1-52-A's
C conversion for the orderings, under which `2^63 < -1` is true; `1-76` owns
that disagreement.

**DG-1-76-A - a comparison between a `uint64` and a signed integer. Resolved
(BUCHAR/1-76): exact, for all six comparisons.** A negative signed operand is
below, and unequal to, every `uint64`; otherwise both compare by magnitude. So
`0 < -1` is false, `2^64 - 1 == -1` is false, and the orderings agree with
DG-1-66-B's `min` and `max`. Core emits it beside `impl_emit_unsigned_min_max`,
under the same `unsignedIntegers` contract, as the unsigned predicate with the
negative case forced; a pair of the same signedness is unchanged. The options
were:

- **(A) Exact orderings and equality, chosen.** The six comparisons stay one
  consistent order: `a <= b and b <= a` is `a == b`. It costs one signed test
  and one logical op, only where the static signedness differs.
- **(B) Exact orderings only.** Equality keeps DG-1-52-A's bitwise reading, so
  `2^64 - 1` and `-1` are equal while neither is below the other.
- **(C) Keep C's conversion and document it.** `min(0, -1)` is `-1` while
  `0 < -1` is true - the silent disagreement the phase was opened for.
- **(D) Reject a mixed-sign comparison.** Exact by construction, but it
  refuses `u > -1` and `count < n` that read correctly once exact.

**DG-1-76-B - `minimum`, `maximum` and `norm` of a `uint64` vector. Resolved
(BUCHAR/1-76): unsigned kernels.** `buchar_linalg_min_u64`, `_max_u64` and
`_norm_u64` in the linalg fragment, chosen by the element type. A vector has
one element type, so DG-1-76-A's mixed-sign question does not reach a
reduction; only the kernel's signedness does. `sum` and `dot` wrap identically
either way and keep one integer kernel. Rejected: **the reduction lowered
inline**, as DG-1-66-A lowers scalar `min`. It is a second shape for one family
of reductions, it gives up the kernels' unit-stride vectorization, and the
suffix selection already exists for `_i64`, `_f64` and `_c128`.

## Bitwise words and shifts - DG-1-60-A through DG-1-60-E

BUCHAR had no bitwise operator and no shift. `and` and `or` took `bool` only,
programs synthesised bits from `% 2` and `// 2`, and the cross-language
campaign could not write a benchmark's published bit-packed form. BUCHAR/1-60
adds `xor`, `nand`, `shl`/`<<` and `shr`/`>>`. Where the shift rules live in
core, and PASCALLI's logical `shr`, is DG-1-60-F in `docs/decisions/lowering.md`.

**DG-1-60-A - which types each word takes. Resolved (BUCHAR/1-60): `and`,
`or`, `xor`, `nand` and `not` are logical on `bool` and bitwise on integers.**
One spelling for both, as PASCALLI already had; an integer and a `bool` never
combine. The options were:

- **(A1) Widen `and`, `or` and `not` too, chosen.** Without them integer `xor`
  has no mask and no complement. Safe only beside B2: on the old ladder
  `x == 1 or 2` would have meant `x == 3` where it had been a type error.
- **(A2) `xor` and `nand` only.** No mask, no complement; `nand` alone is
  complete but not something anyone writes.
- **(A3) Separate bitwise words.** Contradicts one spelling for `xor`/`nand`.

`nand` is `not (a and b)` and is evaluated exactly as `and` is. BUCHAR
evaluates both operands of `and` and `or` - the branch core emits selects the
result - so `nand` does too, and `xor` necessarily does.

**DG-1-60-B - precedence. Resolved (BUCHAR/1-60): Python's order for the
logical words.** Loosest to tightest: `or`, `xor`, `and` with `nand`, prefix
`not`, the comparisons (single, not chained), `is`, the shifts, `+ -`,
`* / // % ><`, `^`, unary `-`. Every level is left-associative, and `<<`/`>>`
share the level of `shl`/`shr`. The options were:

- **(B1) Keep comparison loosest** and slot the new levels in. The quirk that
  `(a > 1) and (b == 0)` needs its parentheses stays, and with A1 it turns
  `x == 1 or 2` and `not x > 0` into different answers instead of errors.
- **(B2) Comparison above the logical words, `not` just below it, chosen.**
  Every misreading is a type error, because `int and bool` has no meaning:
  `x == 1 or 2` is `(x == 1) or 2`, `n and 1 == 0` is `n and (1 == 0)`, and
  `not x > 0` is `not (x > 0)`. The cost is that an all-`bool` `a and b == c`
  changes meaning; an audit of 1704 `.bu` files found no such line, and the
  one case asserting the old quirk was rewritten.
- **(B3) B1 plus a diagnostic** for an ungrouped integer word under a
  comparison. Needs a grouping field in the canonical AST, and keeps the quirk.

**DG-1-60-C - a shift at its edges. Resolved (BUCHAR/1-60): Go's rule.** A count
of 64 or more saturates - `x shl n` is x * 2^n wrapped, so 0, and `x shr n` is
floor(x / 2^n), so 0 or -1. A negative count has no arithmetic meaning: a
literal or immutable `let` one is a compile error, and one only the run knows
is a runtime error, the split DG-RT-J makes for a zero divisor. `shr` of a
signed value is arithmetic, of an unsigned one logical; only the left operand
decides. The options were a masked count (Java, C#, Rust release), which makes
`1 shl 64` equal 1; saturation with a negative count reversing (Swift, Julia),
which hides a computed negative count; and a strict rule trapping every count
outside 0..63, which traps the correct `1 shl k` with `k` reaching 64.

**DG-1-60-D - widths. Resolved (BUCHAR/1-60): the arithmetic join, reduced to
the type's width.** `and`, `or`, `xor` and `nand` take the narrow join `+`
takes (`b and 15` with `b: uint8` is a `uint8`); `not` is its operand's type;
a shift is its left operand's type, and its count never widens it. A result
narrower than 64 bits is truncated and re-extended, so `not b` with `b = 200`
is 55 and `b shl 1` is 144, rather than the 64-bit -201 and 400. Rejected:
wrapping only at the store, as `+` does, under which the type and the printed
value of a complement disagree.

**DG-1-60-E - the lexer. Resolved (BUCHAR/1-60): both spellings, no compound
forms.** `xor`, `nand`, `shl` and `shr` are keywords and `<<`/`>>` terminals.
No identifier in the tests, the standard library, the examples or the
benchmarks used the four words. `<<=` and `>>=` were not added.

## Integer powers - DG-1-67-A

`int ^ int` was computed as `bucle_math_pow(double, double)` and converted
back with `fptosi`. That is exact only up to 2^53, so `3^39` printed a value
eleven short of `3 * 3 * ... * 3`. At and past 2^63 the conversion was LLVM
poison: above `-O 0`, `var t: uint64 = 2^63` printed a value that stayed fixed
until a reboot. Both contradicted the arithmetic contract, under which integer
arithmetic wraps at the declared width and is never undefined.

**DG-1-67-A - what `int ^ int` means past `int64`. Resolved (BUCHAR/1-67):
the repeated product's meaning, wrapped like `*`.** The result is exact, and
past 2^63 it wraps modulo 2^64 exactly as the repeated product does.
`two ^ 64` is 0, and a `uint64` exponent is never negative. The result type is
still the promoting `int` that DG-1-40-A kept, so `var f: float = 2^63` holds
-2^63; the real power is spelled `2.^63`. The options were:

- **(A) Wrap like `*`, chosen.** This is the contract's own rule. It agrees
  with the semantic folder, which already computed the exact value and declined
  to fold an overflow. It changes no typing.
- **(B) A runtime error on overflow.** That would be the language's first
  overflow check, and it would make `^` disagree with `*`, which wraps without
  one. DG-1-40-A recorded that no ordinary arithmetic is checked at any width.
- **(C) A `float` result.** This retypes every `var p: int = a ^ n` and is
  still inexact past 2^53, so it moves the defect rather than removing it.

**A negative exponent (A1, chosen) keeps the meaning it already had:** the exact
reciprocal truncated toward zero, as Fortran's integer `**` does. That is 1 for
a base of 1, -1 or 1 for a base of -1 by parity, and 0 for any other base. A
zero base has no reciprocal. `0 ^ n` with `n < 0` therefore takes the split
DG-RT-J makes for a zero divisor. It is a compile error where a literal or an
immutable binding states both operands, beside the zero-divisor and
negative-shift checks in core `sem_ops.cpp`. Where only the run knows, it stops
the program. Rejected: **(A2) a runtime error for every negative
exponent**, as a negative shift count has. It would change `2 ^ -1` from 0 to
a trap and would give no answer a program could rely on that A1 does not
already give.

Core owns the rule, as it owns the shift count's (DG-1-60-F). It is the `^`
arm of core `impl_emit_binary_op`. An exponent the semantic pass proved
non-negative is unrolled into square and multiply, so `n ^ 2` is one `mul`.
Any other exponent calls `bucle_arith_ipow`, or `bucle_arith_upow` for an
unsigned 64-bit exponent. Both are in the integer arithmetic fragment
`bucle_arith_rt.c` rather than in `bucle_math_rt.c`, so that an integer power
does not link the libm cluster.

## Narrow arithmetic results - DG-1-68-A

DG-1-40-A gave `int8 + int8` an `int8` result so that `a op= b` could mean
`a = a op b`. The lowering never reduced that result. It computed `+`, `-`,
`*` and `/` in 64 bits and truncated only at a store or an argument. So
`b * 2` with `b: uint8 = 200` was typed `uint8` and held 400. `print`, `str()`,
`b * 2 > 255` and `var d: int = b * 2` all saw 400, while `(b * 2) and 255`,
reduced by DG-1-60-D, was 144. `w * w` for `w: uint16 = 65535` printed
4294836225 as a `uint16`.

**DG-1-68-A - what a narrow arithmetic result holds. Resolved (BUCHAR/1-68):
the value of its type, reduced at the operation.** The result of integer `+`,
`-`, `*` and `/` typed narrower than 64 bits is truncated to its width
and re-extended by its signedness. This is the reduction DG-1-60-D already
applies to the bitwise words and shifts. The typing is unchanged. The language
contract's rule, that integer arithmetic wraps at the declared width, now holds
wherever the value is read. `int(b) * 2` is how to keep the wide value. A
remainder needs no reduction, since it is smaller than its divisor. Unary `-`
is typed `int` and is unaffected. The options were:

- **(A) Reduce at the operation, chosen.** Go's rule, which DG-1-60-C already
  follows for shifts. It retypes nothing, so the semantic tables, PASCALLI
  (whose join promotes to its 64-bit `integer`) and BUBAS are untouched. The
  price is the consequence DG-1-40-A named: `var d: int = b * 2` holds 144,
  because the operation is a `uint8` operation.
- **(B) Promote narrow arithmetic to `int`.** This would reopen DG-1-40-A.
  `b = b * 2` would become a refused narrowing, and with it `b *= 2`, which is
  the byte-buffer vocabulary DG-1-40-A opened. It would also split `b + 15`
  (an `int`) from `b and 15` (a `uint8`).

**The augmented form had a defect of its own.** `a op= b` on a scalar target
is lowered by BUCHAR's own arm, not by core's binary operator. That arm read
and wrote the target as a 64-bit value through an address that holds the
declared width. `a[0] += a[0]` over `dynarray[uint8]` read `a[1]` into the
high bytes and wrote seven bytes past the element. The value stored into the
target was right only because its low byte was. A `uint16` local inside a
`def` read its neighbour and stored 65535 for `65535 + 2`. The arm now reads
and writes through the narrow-aware load and store that every other access
uses.

## A bracket literal with no slot - DG-1-70-A

`for x in [1, 2]:` reported *for-in range is not iterable*, although
`var xs := [1, 2];` had held a `list[int]` since BUCHAR/1-10. Neither the
contract nor the guide said whether a bare literal could be iterated.

**DG-1-70-A - what a `for` over a bare bracket literal iterates. Resolved
(BUCHAR/1-70): the `list` that `:=` infers.** The range is typed by the same
helper as a `:=` initializer: leaves unified, `int` beside `float` to
`float`, one `list` level per bracket level. An empty or mixed literal is
refused at the literal, and the diagnostic says to iterate a typed variable.
The inferred list is a temporary, so `for ref` over one is refused as any
`for ref` over an immutable collection is. The options were:

- **(A) Infer as `:=` does, chosen.** BUCHAR/1-10 had already answered what a
  bracket literal is when no slot types it. DG-INIT-F's rule that one
  validator owns every value position then leaves one answer, and a second
  inference rule for one position would be the split regime DG-INIT-F removed.
- **(B) Refuse, and name the fix.** This keeps a `for` range typed only by its
  source, but makes `for x in [1, 2]` an error where `let xs := [1, 2]; for x
  in xs` is not - two spellings of one list with different acceptance.

## Three contracts the book found unstated - DG-1-81-A through DG-1-81-C

Writing *BUCHAR by Example* reached three rules that no document stated, and
two of them disagreed with the documents that did. `int(s)` and `float(s)` read
a leading number and yielded zero for anything else, so `int("12abc")` was 12
and `float(input())` past the end of input was 0. `builtins.md` wrote
`insert(text, ref target, index)`, while the compiler refused the `ref`. A
dropped `numerical_status` compiled without a word, although a dropped
`io_status` did not.

**DG-1-81-A - what `int` and `float` do with text that is not a number.
Resolved (BUCHAR/1-81): the whole string is one number, or the program
stops.** Surrounding ASCII whitespace and a sign are accepted. `int` is base
ten and stops on overflow rather than clamping. `float` takes what `strtod`
reads in full, which includes the `inf` and `nan` that `str(x)` writes, but not
the hexadecimal form a literal cannot spell. The error names the text. This is
the 7-C rule for a call with nowhere to put a status, which string indexing and
slicing already follow. The change is in the string fragment, class S. The
shared lenient `parse` doors stay as they are, because BUBAS's `VAL` wants
exactly them. The options were:

- **(A1) Document the lenient reading.** No change, but the silent zero at the
  end of input remains the commonest way for a reading loop to compute with
  data that is not there.
- **(A2) Strict, and stop, chosen.**
- **(A3) A2 plus a status-returning parse.** A program that must survive bad
  text needs it, but it is new surface. `current_limits.md` records its absence
  instead.

**DG-1-81-B - whether `insert` and `delete` take `ref`. Resolved (BUCHAR/1-81):
they require it.** Every other builtin that writes an argument already said so
at the call site: `loadbin`, `readbytes`, `axpy` and the `*_into` family. The
`ref` expression's own rule judges the target writable and addressable, so a
field or a `for ref` element is a target as a variable is. A missing `ref` is
reported by name. Core lowering gained a language-neutral arm for this: a
target whose semantic type is a `Reference` is the referent's address, with
the handle loaded through it. PASCALLI never produces such a target. The
options were:

- **(B1) Require `ref`, chosen.**
- **(B2) Accept both spellings.** This is a compatibility layer with two
  meanings for one call.
- **(B3) Refuse `ref` and correct the documents.** This keeps `insert` and
  `delete` as the only mutating builtins whose write is invisible at the call.

**DG-1-81-C - which returned statuses must be used. Resolved (BUCHAR/1-81):
`io_status`, `net_status`, and `math.sparse`'s `numerical_status`.** A dropped
`numerical_status` is a solve that did not converge, read as if it had. The rule
keys on the type that `math.sparse`'s unit scope declares, not on the name, so a
program's own enumeration called `numerical_status` stays exempt. The options
were:

- **(C1) Add `numerical_status` by its declaring module, chosen.**
- **(C2) Every enum result.** This is the widest net, and the false positive
  DG-1-18-C6 warned against: an enum result is often a classification nobody
  needs.
- **(C3) `io_status` and `net_status` only, documented.**

## A tuple value without parentheses - DG-SYNERR-7-A

`low, high = high, low;` was refused as `Expected ';', got ','` at the top level
and `Expected '::', got ','` inside a block, while `return a // b, a % b;` had
always built a tuple from the same spelling. Neither message said that the value
needed parentheses, and the core parser cannot know a language's tuple syntax
to say so.

**DG-SYNERR-7-A - whether a tuple value may be written without parentheses.
Resolved (BUCLE/SYNERR-7): yes, wherever a tuple is unpacked.** The unpacking
assignment `a, b = b, a`, the declarations `var (a, b) := 1, 2` and
`let (a, b): tuple[int, float] = ...`, and `return` share one grammar tail,
which wraps two or more values into the `TupleLiteralASTNode` the parenthesised
form builds. Semantics and lowering therefore see no new shape: the whole value
is read before any target is written, so the swap is a swap, and a count
mismatch is the same semantic error at the same caret. A single target
(`x = 1, 2;`) is still refused, because nothing there asks for a tuple. The
options were:

- **(A) Accept it in the unpacking assignment only.** The reported spelling,
  but `var (a, b) := 1, 2` would stay refused beside an accepted `a, b = 1, 2`.
- **(A2) Accept it wherever a tuple is unpacked, chosen.** One rule for every
  unpacking position, matching `return`.
- **(B) Accept it in the parser and refuse it in semantics, naming the
  parentheses.** The language is unchanged and the hint is exact, but a
  semantic pass would do a parser's work.
- **(C) A grammar directive that fails with an authored message.** The most
  general, and new infrastructure in the generator, both parsers and the
  scaffold, for one message.

## What a diagnostic says about the future - DG-8-3-A

Since `DOCS/WEB-15` an error page quotes its message verbatim, so a message
that promises something now promises it in the documentation as well. Several
did: matrix power "is not implemented yet", a sparse format "is not
implemented yet", references into reallocating containers "are a future
feature", a complex exponent needs a branch-cut rule "which BUCHAR does not
define yet". The language contract names none of these as planned.

**DG-8-3-A - what a message says about a feature the compiler lacks.
Resolved (BUCHAR/8-3): neutral present tense.** A message describes this
compiler, as a language guide does under LA7: "matrix power is not supported
for ... - write the repeated product", "only 'csr' is available". Where the
absence has a reason, the message gives the reason rather than a date -
"a structural operation may reallocate its storage, which would leave the
reference dangling". The options were:

- **(A1) Neutral present tense, chosen.** A promise in a message outlives the
  plan behind it, and nothing ties the message to the roadmap that would
  have to retract it.
- **(A2) Keep "not yet" where the language contract names the feature as
  planned.** Honest while the contract and the message agree, but it makes a
  diagnostic depend on a roadmap document, and the contract named none of the
  features these messages promised, so it would have kept nothing.

## A refusal that no case reached - DG-8-4-A and DG-8-4-B

`DOCS/WEB-15` wrote programs that read naturally and reached refusals no
regression case had, each printing without a code: an unknown record field,
`.size` on a list, one index on a rank-2 array, a non-positive extent, and
`v + [1., 0.]` beside a vector. DG-DIAG-CODE-C gives one code per rule, and
BUCHAR/8-2 coded only the sites a case reached.

**DG-8-4-A - which rule such a refusal joins. Resolved (BUCHAR/8-4): the
rule it already describes, and `v + [...]` joins B0007.** The record field
and the list member join B0065, the index count B0067, and every extent that
folds to a value its shape cannot hold B0033; the registry gains no code.
`v + [1., 0.]` is reported at the literal as B0007, exactly as `[1] == [1]`
has been since BUCHAR/1-76. The options were:

- **(A1) The existing rule, chosen.** Each is a mistake its rule's page
  already describes, so every page stays one rule and needs one more sentence
  rather than a twin.
- **(A2) A new code where the message differs.** Each would need a registry
  entry and a page of its own for the same mistake.
- **For `v + [...]`: B0007, chosen, over B0015.** B0007 names the cause, a
  literal nothing types; B0015 names the symptom, the operator, and would
  give one mistake two codes by whether the other operand is a vector.

**DG-8-4-B - how far. Resolved (BUCHAR/8-4): the reached forms, and the
bracket literal passed to a vector builtin.** The five forms have a coded case
each. `sum([1, 2])`, `norm([...])` and `dot([...], v)` reported B0057 for the
same cause as `v + [...]`, so they moved to B0007 with the operator. The
options were:

- **(B1) The forms a natural program reached.** The evidence was in hand,
  and each needed a case anyway.
- **(B1 with the builtins), chosen.** One cause keeps one code across the
  operator and the builtin that take the same literal.
- **(B2) Every uncoded semantic site.** Complete, but BUCHAR/8-2's catalogue
  saw only the sites a golden reaches, so the sweep would first have to find
  the rest; a campaign of its own.

## What a bare function name is - DG-1-90-A

BUCHAR names a call `f()`, so a bare `f` is the function itself. Core
`set_type_and_category_from_symbol` nevertheless typed a function's name as
its result, the rule PASCALLI needs because its bare name is a call. A few
BUCHAR sites corrected for it - a `:=` initializer (B0013), a typed
initializer and an assignment - and every other value consumer took `k` for
the `int` it returns: `k + 1`, `k == 41`, `print(k)` and `if ready:` failed
LLVM verification, `word + "!"` concatenated the function's code as a string
at run time, and `pair[1]` lowered to nothing.

**DG-1-90-A - how far the fix for `pair[1]` reaches. Resolved (BUCHAR/1-90):
the name's type, everywhere.** A BUCHAR identifier bound to a function, other
than a callee, has the function's type, and so does an uncalled qualified
export; a call is still typed through its callee's symbol. Each value consumer
then refuses a function by the rule it already applies to any type it does not
take - B0015 for an operator, B0057 for `print`, B0002 for an initializer - and
a subscript is B0067. The options were:

- **(A) The subscript alone, as a separate phase for the rest.** The phase as
  written; it leaves every other consumer accepting a function, each to be
  found by its own crash.
- **(B) Retype the name, chosen.** One rule at the one place the wrong type
  enters, so a consumer added later inherits the refusal. It moved one golden
  line in the existing corpus: the initializer of `let sink: Sink = describe`
  now has the type of the binding it initialises.
- **(C) A refusal at each consumer.** The half-applied rule: the next consumer
  repeats the defect.

An `if` condition was the one consumer with no rule to refuse by, because no
BUCHAR rule types a condition at all. BUCHAR/1-92 gave it one, below.

## What a condition is - DG-1-92-A

No BUCHAR rule typed the condition of an `if` or a `while`; only a foreach
`where` had one, B0002 for anything but `bool`. The backend compares a
non-`i1` branch condition against an integer zero, so an integer of any width
was tested for truth by accident, and a float, a string or a function name
failed LLVM verification.

**DG-1-92-A - which types a condition takes. Resolved (BUCHAR/1-92): `bool`
only.** The condition of an `if` or a `while` is refused by B0002 unless it is
`bool`, the rule `where` already applied; `n != 0` and `bool(n)` say what an
integer test meant. The options were:

- **(A) `bool` only, chosen.** One rule for all three condition positions,
  and DG-1-60-A's stance that an integer and a `bool` never combine. With
  `and` bitwise on integers, `if flags and mask:` is a type error rather than a
  silent truth test. No accepted source changed: every compile case, example,
  benchmark and standard-library module already wrote a `bool`.
- **(B) `bool` and every integer width.** Keeps the C reading the backend gave
  by accident, and leaves `where` stricter than `if`.
- **(C) B, with `where` widened too.** Consistent, but it reverses DG-1-60-A
  for the one place a truth test would be read.

## What `list.remove` compares - DG-5-40-A

`l.remove(x)` drops the first element equal to `x`, and the runtime compared
raw bytes. A `string` or collection leaf is a pointer, so an element holding
one matched only itself: an equal `array[string, 2]`, record, tuple or
`list[int]` built anywhere else was never removed, silently. BUCHAR has no
`==` for these types, but a `set` and an `assoc` key already compare them by
value, through the per-type key witness.

**DG-5-40-A - which equality `remove` uses. Resolved (BUCHAR/5-40): the set's
key equality, and a refusal where there is none.** An aggregate or collection
element that is a valid set key is compared through its key witness, so
`remove` agrees with `set.contains`. An element that owns no ARC and is not a
valid key - a `float`, a `complex`, a record of them - keeps the byte compare.
An element that owns a string or a collection but has no key equality, such as
a record holding a `string` and a `float`, is refused by B0040 at the call. A
`string` and a `variant` element keep their own value equality. The options
were:

- **(A) Key equality, and a refusal where there is none, chosen.** One
  equality for every container that looks an element up by value.
- **(B) Key equality, else bytes.** Leaves the identity compare in place for
  exactly the types the witness does not cover - a half-applied rule.
- **(C) Refuse `remove` wherever the type has no `==`.** No runtime change, but
  it narrows the language while `set` and `assoc` accept the same types with
  value equality.

## An assoc lookup that builds no key - DG-5-41-A and DG-5-41-B

knucleotide counts k-mers in an `assoc[string, int]` through `let key =
string[i..i + k - 1](seq)`, then `contains`, then `[key] += 1` or `insert`. Each
key was a heap string - two blocks, a copy, a destructor and two frees - for a
lookup that keeps nothing, and the key was hashed and probed twice. Editing the
program's IR one cost at a time priced the string at two thirds of the lane's
time at 1 000 000 bases and the second probe at about 6%.

**DG-5-41-A - how a lookup avoids building its key. Resolved (BUCHAR/5-41): a
view in lowering, materialised where a key is retained.** A string `let` bound
to a slice of an immutable string - a `let` or a parameter no write reaches -
whose every use is the first argument of `contains`, `remove`, `insert` or `put`
on a `string`-keyed assoc, the single index of a subscript of one, or `.len`, is
lowered to a stack payload pointing into the source's bytes. Its header carries
a refcount no release reaches, so the scope-exit release is unchanged. The key
witnesses read only the length and the bytes, so hashing and equality are the
same. `insert` and `put` copy it into a string first. A binding the analysis
cannot prove keeps an ordinary string, and an out-of-range slice traps with the
allocating slice's message. The options were:

- **(A) A view in lowering, chosen.** The source program is unchanged, and so
  is every other spelling.
- **(B) Only an inline slice argument.** A `let`-bound slice, the ordinary way
  to name a key used three times, would still allocate.
- **(C) Stack-allocate every non-escaping ARC temporary.** An escape analysis
  over every ARC value; the widest gain, and far wider than the cost measured.

**DG-5-41-B - how `contains` followed by `[key]` probes once. Resolved
(BUCHAR/5-41): a last-probe memo in the table.** `contains` records the slot it
found; the next `value_addr` tries that slot with one key comparison before
hashing, and consumes the memo either way. Rehash, `remove`, `clear` and
assignment clear it. The comparison decides, never the memo, so a different key,
a removal or a rehash in between finds the right slot or none. `insert` after a
`contains` miss still probes, on a warm cache: a miss cannot be confirmed without
one. The options were:

- **(A) A memo validated by one comparison, chosen.** Runtime-only and
  invisible to the language; it serves any spelling.
- **(B) Fuse the idiom in lowering.** Exact for one spelling of the pattern,
  and every other keeps both probes.
- **(C) A language-level insert-or-update.** A new surface, and the benchmark
  lane, which counts the way the language ordinarily does, would have to change.

**DG-5-42-A - how `m[k]` after `m.contains(k)` skips its comparison. Resolved
(BUCHAR/5-42): a pairing lowering proves, an identity the memo records, and
key bytes compared inline.** After 5-41 and `BUCLE/ARC-UPGRADE-1` the lane's
per-k sums at 1 000 000 bases were 21% above the counterfactual's. Editing the
IR priced the gap: the memo's one comparison - a length test and a C runtime
`memcmp` call - was nearly all of it. Dropping the comparison brought the sums
within 1% of the counterfactual; comparing the bytes inline, 11%; checking an
identity word in its place, 8%; both of the last two, 2%. `contains` now
records the probed key's word for an 8-byte key - a string's payload pointer,
an integer's value - and a subscript in the then-branch of `if m.contains(k):`,
whose `k` is an immutable binding and whose branch uses `m` only as the table
of a subscript or member access, calls `buchar_assoc_value_addr_paired`. That
call takes the memo's slot when the words match. While `k` is alive and
unchanged, a key with its word is `k`, so the match cannot name another key's
slot. Lowering's proof covers the identity, because a payload address can be
reused once its string dies. A `contains` of another key, a rehash or a
`remove` in between leaves another word or no memo, and the lookup is the
ordinary one. `buchar_string_eq` compares a word at a time in place of
`memcmp`. The options were:

- **(A) Pairing with an identity memo.** It serves every spelling that guards
  a subscript with `contains` on the same two names; it costs a lowering
  analysis and a runtime entry.
- **(B) Fuse the idiom in lowering.** The fastest, but sound only when nothing
  before the subscript can reach the table, and DG-5-41-B refused it for
  serving one spelling.
- **(C) Inline comparison alone.** Runtime-only and a gain for every string
  comparison, but 11% above the counterfactual, outside the phase's target.
- **(D) A and C, chosen.** 2% above the counterfactual.

## An arbitrary-precision integer - DG-5-38-A through DG-5-38-E

Resolved on 2026-11-10, each to its first option, by `BUCHAR/5-38`. The choice
of a builtin type over a `math/bigint.bu` module was made earlier: the library
rule is that representation is builtin and algorithms are BUCHAR, and without
operator overloading a module would be spelled `bigint_mul(a, b)`.

**DG-5-38-A - the arithmetic is this project's own C runtime fragment.** The
runtime is embedded in every compiled program, and
`NOTICE-COMPILED-PROGRAM.txt` promises the program's author no obligation from
this project. GMP and mini-gmp are LGPL and cannot keep that promise; an MIT
library would add an attribution obligation; libtommath's public-domain
dedication would keep it, at the price of a vendored tree, a provenance record
and the packaging class. Schoolbook multiplication with Karatsuba above 40
limbs and Knuth's algorithm D are a few hundred lines, and are the algorithms
Python's `int` uses, which is what makes `bigint` a fair reference row beside
it. The limbs are 32 bits, so every product and quotient digit fits `uint64_t`
and no 128-bit type or compiler-rt division helper is reached.

**DG-5-38-B - always one ARC object, immutable.** The alternative, an inline
`int64` that grows a heap form past its range, makes small values free and
every operation a branch on the representation. One representation gives one
code path, and immutability lets a copy be a retain, exactly as for `string`: no
operation writes its operands, so sharing is never observable. A null handle is
zero, which is what an uninitialised slot holds. The inline form remains
possible later without a language change.

**DG-5-38-C - an over-wide literal is a `bigint` by context.** The rule "a
literal must fit the type it is declared with" already admits it, so no new
spelling was needed. Number typing cannot see the context, so it records such a
literal as unresolved, and BUCHAR claims it in a `bigint` slot or beside a
`bigint` operand; anything left is refused with the message every other context
has always produced. A real-spelled whole number fills a `bigint` slot as
`1.5e3` fills an `int`.

**DG-5-38-D - `//` and `%` truncate.** Truncation toward zero, with the
remainder taking the dividend's sign, is the rule the integer types already
follow, so `a // b` and `a % b` give the same answer whichever integer type
holds `a` and `b`. A floored rule would have made the two disagree on negative
operands.

**DG-5-38-E - a neutral core `TypeKind::BigInt` with BUCHAR's surface.** An
arbitrary-precision integer depends on no language, and core already holds
kinds only BUCHAR uses - `PhysicalQuantity`, `DynArray`, `Complex`. A
language-visible type reaches core's builtin table, `isArcOwning` and the
assignment arm either way, so a BUCHAR-only type would still have touched core
while leaving it unable to name the kind. The runtime names stay the language's
(LA4): core widens a machine integer through entry points the language states
as `bigIntegerRuntime` in its lowering contract.

## A program that writes a run folder

### DG-1-95-B - the filesystem, digest, local-time and environment surface

**Governs:** `languages/buchar/sem/buchar_sem.json` · **Phase:** `BUCHAR/1-95` · **Resolved:** 2026-11-13 · **Status:** in force

Resolved: **all of it, in one phase**, because the operations are one
capability - a run folder written as `<id>.partial/`, renamed when complete,
with a manifest of dates and digests - and any one left out keeps the
`run_process` workaround that made the downstream programs Windows-only.

| Name | Result | Meaning |
| --- | --- | --- |
| `isdir(p)`, `isfile(p)` | `bool` | false on any failure |
| `mkdir(p)` | `io_status` | one level; `io_exists` when anything is already there |
| `mkpath(p)` | `io_status` | every missing parent too; success when `p` is already a directory |
| `rename(from, to)` | `io_status` | never replaces: `io_exists` when `to` exists; one volume only |
| `listdir(p, ref names)` | `io_status` | `names: list[string]` is replaced by the entry names, without `.` and `..`, sorted by byte order; empty on failure |
| `sha256(s)` | `string` | 64 lowercase hex digits of the bytes of `s` |
| `sha256_file(p, ref hex)` | `io_status` | `hex: string` receives the file's digest; empty on failure |
| `local_time()` | `string` | ISO 8601 with milliseconds and the UTC offset, `2026-11-13T14:05:09.123+01:00` |
| `getenv(name)` | `string` | `""` when the variable is unset, as `argv` past the end is |

The survey decided the spellings. Python and Julia both say `isdir`/`isfile`;
Julia's `mkdir`/`mkpath` is the pair, and the strict `mkdir` is what lets a
run claim its folder. Python's `os.rename` refuses an existing target on
Windows and Julia's `mv` refuses one without `force=true`, and a finished run
must not overwrite another. Julia's `readdir` sorts by default, and the order
is what makes a program's output repeatable. `now` is already the monotonic
clock, so the calendar reading is `local_time`. No name is a reserved word.
A status-returning call that also produces a value fills a destination it is
given by `ref`, as `loadtxt` does, rather than introducing a result record per
operation.
`getenv` reaches a door of its own: the BUCHAR/7-2D door stays the
deployment-configuration read it was written as.

Rejected: **a subset**, because a split leaves `cmd.exe` in the downstream
programs for the remainder. **`mkdir` creating parents** (MATLAB's choice),
because a program then cannot claim a folder. **A date-time record**, because
the reported need is a manifest line, and a record type is a semantic and
lowering addition for fields nobody asked for.

### DG-1-95-D - a text table may use any single-character delimiter and a comment prefix

**Governs:** `languages/buchar/sem/src/json_hooks.cpp` · **Phase:** `BUCHAR/1-95` · **Resolved:** 2026-11-13 · **Status:** in force

Resolved: **(1) any single printable ASCII character literal**, beside the
three words, which stay: the comma is `"csv"` and `","`, and the tab is still
spelled `"tsv"` because a BUCHAR literal processes no escape. A character
delimiter takes the `csv` quoting rule. A space, the quote, a digit, a letter,
`+`, `-` and `.` are refused with B0084, because each would be read as part of
a number - `e` as an exponent, `n` and `i` in `nan` and `inf`, `x` in a
hexadecimal float - or as the whitespace family. The readers take an optional
comment-prefix literal after the delimiter, default `"#"`, matched at the
first byte of a line after padding: one to eight printable characters, not
beginning with a digit, a sign, a point, a quote or the delimiter, any of which
would hide a data row. The writers share the delimiter check, so
a program can write the table it reads.

Rejected: **(2) only `"semicolon"` and a fixed `%`**, because the next export
would ask for the next word, and a delimiter that is a character needs no
vocabulary at all.

## Numbers spelled to a digit count

### DG-1-94-A - `fmt_sci` and `fmt_fixed` take every digit from an exact `bigint` fraction

**Governs:** `languages/buchar/stdlib/io/text/format.bu` · **Phase:** `BUCHAR/1-94` · **Resolved:** 2026-11-14 · **Status:** in force

Resolved: **(1) an exact decimal expansion in the library, for every finite
value.** A double is exactly an integer below 2^53 times a power of two, and
scaling a double by a power of two is exact, so the library splits the value
in BUCHAR source, holds it as a `bigint` fraction, scales it by a power of ten
and rounds once. The specification proposed keeping the `int64` path for
counts up to 15 significant digits; the measurement refused that: the path
multiplies before it rounds, so `fmt_fixed(2.675, 2)` was `2.68` although the
double is 2.67499999..., at two digits. No `int64` path is kept. A tie - a
double exactly halfway, such as `0.125` at two decimals - goes to the even
digit, `0.12`, as C's `printf`, the runtime's `textwriter` and Python's
`decimal` spell it; the library had rounded it away from zero. The digit caps
(17 after the point, 16 after the leading digit) and the scientific spelling
of a fixed value past 9e18 are unchanged.

Rejected: **(2) the runtime's conversion exposed as a builtin**, because it
costs the builtin addition sites and makes the library's promise depend on the
CRT's `printf` rounding. **(3) a documented 15-digit cap**, because it narrows
a shipped surface and, as the measurement showed, would still have left the
two-digit misrounding.

## Withdrawn directions

- Generic dimension-polymorphic `quantity` and exported symbolic `block` were
  replaced by `derive` plus explicit `@dimcheck` relations. Their guarantee was
  valuable; their unification machinery was not justified.
- `@dimension` and `@units` were withdrawn with that materialisation target.
- A single `Matrix[T, storage=S]` hierarchy was replaced by types that encode
  assembly versus compute lifecycle.
- `array2`, `ndarray`, `dynsparsearray`, `sparsebuilder`, and similar early
  spellings are design history, not aliases.

Open decisions are intentionally absent. They stay with their owning phase in
`docs/todo.md` until resolved.

### User documentation - DG-UPDATE-22-A through DG-UPDATE-22-D

Four gates were resolved on 2026-09-17 for the first documentation set written
for a programmer-physicist rather than a compiler developer.

**DG-UPDATE-22-A - a dedicated user subtree without moving established
references (A1).** New narrative pages live under `user/`; the established
linear-algebra and finite-difference references stay under `reference/`, which
also owns the new lookup references. This gives the installer a coherent set
without breaking inbound links merely to redraw the tree.

**DG-UPDATE-22-B - one syntax authority (B1).** The language AI guide remains
the single syntax reference. Task-shaped pages link to it instead of teaching a
second spelling of the same construct. Lookup tables may state signatures and
rules because that is the information they own, but they do not become syntax
tutorials.

**DG-UPDATE-22-C - a short first page (C1).** The getting-started page takes an
experienced programmer from installation to one running program and then
routes by task. It is not a chaptered tutorial: the intended reader already
knows loops and functions and needs BUCHAR's differences and references.

**DG-UPDATE-22-D - generated executable documentation (G2, replacing the
original D1).** Handwritten masters own prose and snippet placement, active
harness cases own BUCHAR source and expected outcomes, and a deterministic
renderer produces the user-facing Markdown. The rendered AI guide remains
cosmetically identical through migration except where a block mixing accepted
and deliberately rejected statements must be split. Positive, compile-error,
and runtime-error snippets are separate testable cases; no pre-existing guide
block is exempt from the generated-source rule. The same renderer governs new
user pages that contain BUCHAR fences, so the phase does not establish a weaker
rule beside the one it introduces.

Executable migration is also a truth audit. A source block that cannot satisfy
its declared outcome is corrected to current language behavior rather than
preserved for textual identity. UPDATE-22 found five such defects: a reserved
keyword used as an identifier, an obsolete claim that association values cannot
be BUD records, a quoted `@text` mode described as invalid although it is
accepted, a symbolic equation declaration described as invalid although it is
accepted, and a callee substitution described as a no-op although it is
rejected. Apart from those corrections, the guide changes only by the generated
notice and the approved fence separation.

The AI-guide master is authoring material rather than shipped documentation.
The generated guide is `overview/buchar_ai_guide.md`; the master remains
authoring material rather than shipped documentation.

### Dimensional polymorphism

**Governs:** `languages/buchar/sem/` · **Status:** in force

BUCHAR's implemented invariant is that a quantity is an `f64` magnitude at run
time and its dimension exists only in semantics. A proposed generic `quantity`
would have introduced compile-time dimension variables and unification over the
rational dimension-vector space, primarily so one symbolic transformation could
be checked across several physical theories.

That direction was withdrawn in 2026. `derive` supplies reusable symbolic
procedures, and `@dimcheck` proves their relative dimensional consistency from
explicit formal relations without adding dimension variables to the semantic
type system. The guarantee was the goal; inference would have bought shorter
source at substantially greater type-system cost.

Consequently, dimension-polymorphic record schemas remain inexpressible, and
bare generic `quantity`, exported symbolic `block`, `@dimension`, and `@units`
are not scheduled language features.

## The shipped BUCHAR guide names its language

**Governs:** `docs/languages/buchar/` · **Status:** in force


### DG-UPDATE-25-A — rename scope

**Governs:** `docs/languages/buchar/` · **Status:** in force

Resolved: **rename BUCHAR's guide and authoring master only.** BUCHAR is the
generated guide included in the install image and the subject of the requested
public filename. PASCALLI and BUBAS keep their handwritten
`language_ai_guide.md` files. Validation therefore uses an explicit
per-language filename map rather than implying that a mixed convention is a
universal path rule. BUCHAR/1-60, at the maintainer's direction, gave PASCALLI
the same shape: its guide is `pascalli_ai_guide.md`, generated from
`pascalli_ai_guide_master.md`. BUBAS keeps `language_ai_guide.md`.

### DG-UPDATE-25-C — public filename

**Governs:** `docs/languages/buchar/` · **Status:** in force

Resolved: **`buchar_ai_guide.md`.** It preserves the established AI-guide
identity while making the language visible in links, installed documentation,
and search results. The generated authoring source follows it as
`buchar_ai_guide_master.md`; the shared authoring-contract document keeps its
generic name because it governs all languages.

## A rank without extents

### DG-5-47-A - a collection's rank is stated with one whole-axis `..` per axis

**Governs:** `languages/buchar/grammar/modules/buchar_types.bg` · `languages/buchar/sem/src/json_hooks.cpp` · **Phase:** `BUCHAR/5-47` · **Resolved:** 2026-11-15 · **Status:** in force

Resolved: **(A) a whole-axis marker per axis, and (D) bare `vector[T]` and
`matrix[T]`.** `dynarray[float, .., .., ..]` has rank 3 and no extent; in a
parameter, a return type or a record field it states the rank, and in a
declaration it is an empty array of that rank. `vector[T]` is `vector[T, ..]`
and `matrix[T]` is `matrix[T, .., ..]`. Bare `dynarray[T]` stays refused,
because it states no rank.

The arguments of a collection type after the element type mean one thing across
the family: an extent per axis, as in `array[T, 3]` and `vector[T, 3]`. Where no
extent is meant, the rank had to be written as placeholder extents,
`dynarray[float, 1, 1, 1]`; at `91d4711e0` 144 signature sites in the tracked
`.bu` sources did so. The languages surveyed fall in two families. Julia
(`Array{T,3}`), Rust's ndarray (`Array3<f64>`), C++ `mdspan` (`dextents<…, 3>`)
and C# (`double[,,]`) keep sizes out of the type and allocate by a separate
call. Fortran (`a(:,:,:)` for an allocatable or an assumed-shape dummy), Ada
(`range <>`) and `mdspan`'s `dynamic_extent` give each axis a slot that holds
an extent or a placeholder. BUCHAR puts extents in the type (DG-5-G), so it is
of the second family, and the placeholder is its own whole-axis spelling, `..`
in a view slice (`BUCHAR/5-23`). `'..'` is already a terminal and is not in
FIRST(`<expr>`), so the grammar gains one LL(1) alternative and renumbers no
terminal. Every existing spelling keeps its meaning.

Deferred, not rejected: **(B) a named rank, `dynarray[T, rank = 3]`**, the
most explicit spelling, because it makes `rank` a word that cannot be a name -
the friction `BUCHAR/1-96` documents for `at` - unless contextual keywords come
first. It is the deferred phase `BUCHAR/5-46`.

Rejected: **(C) a number as the rank, `dynarray[T, 3]`**, because it changes
the meaning of every existing `dynarray[T, k]`. Measured at `91d4711e0`: 245
declarations write one literal extent, and the 466 sized declarations would
need a new allocation spelling, since `dynarray[T, n, m](src)` already means
conversion. Most misuse would be refused (an index count that disagrees with
the rank is B0067), but the 109 `dynarray[T, 1]` declarations would silently go
from one element to none, and a whole-array use - printing, `for`, a
rank-generic call - can still compile. It would also make `dynarray[T, 3]` mean
rank where `array[T, 3]` and `vector[T, 3]` mean length.

Rejected: **documenting the placeholder extents only** (DG-1-96-B option 1, for
this item), because the `1, 1, 1` spelling keeps reading as extents to a person
and to an agent, and a record field holding a runtime-sized table still has no
honest spelling.

### DG-5-47-B - an array literal does not fill a type that states no extent

**Governs:** `languages/buchar/sem/src/json_hooks.cpp` · **Phase:** `BUCHAR/5-47` · **Resolved:** 2026-11-15 · **Status:** in force

Resolved: **(1) a non-empty array literal that builds a new array of a
rank-only type is refused, B0005.** `var v: vector[int] = [4, 5, 6];`, a
literal argument for `v: vector[float]`, `return [1.0, 2.0]` from
`-> vector[float]` and a record field `R(c = [1.0, 2.0])` are each refused at
the literal, with the repair: write an extent for every axis. `[]` builds the
empty array the type declares and stays legal. An assignment `v = [7, 8]` is
not refused: it replaces an array that has extents by then, and is counted at
run time, as it is for a runtime extent (DG-INIT-B, DG-1-14-A).

A type written with `..` declares every extent 0 where a new array is built,
so a literal of any length meets an empty target. Left alone, the program
stopped at run time with `collection conversion length mismatch`, at a
position that is always wrong and is known while compiling, which SG1 does not
allow. The placeholder spelling already refuses the same program: against
`dynarray[float, 1]` a two-element literal is B0005, `declared size is 1`.

Rejected for this phase, not for good: **(2) the literal takes its own
shape**, so that `..` reads as "any extent" and the element count, or the
nested shape for a rank above 1, becomes the extent. It is the more useful
meaning, but every site that builds a literal against an expected type must
then take the literal's shape - a declaration, an argument, a returned value,
a record field - and some of those are core lowering, which this phase's
package could not share. Lifting the refusal later breaks no program.

## Newcomer friction

### DG-1-96-B - `at` stays a keyword, and the name-like keywords are documented

**Governs:** `languages/buchar/grammar/modules/buchar_statements.bg` · **Phase:** `BUCHAR/1-96` · **Resolved:** 2026-11-15 · **Status:** in force

Resolved: **(1) document in this phase.** `at`, `show`, `variant`, `unit` and
`bigint` read like names and are refused as names; the pitfalls page lists
them with the spellings to use instead. A keyword that is also a name where the
grammar allows one is a contextual keyword, a parser-wide mechanism for every
such word, and it is its own class-G phase.

Rejected: **(2) admit `at` as a contextual keyword here.** It changes the
grammar for one word of five, renumbers the terminals after it, and moves every
golden that prints a raw token id.

### DG-1-96-C - a `range` step is an integer that is not zero, and a `char` fills every `string` position

**Governs:** `languages/buchar/sem/src/json_hooks.cpp` · **Phase:** `BUCHAR/1-96` · **Resolved:** 2026-11-15 · **Status:** in force

Resolved, for `range`: **a literal zero step is refused while compiling, and a
computed zero step stops the program; the step is an integer.**
`range(start, end, step)` has Python's meaning: the end is excluded, a negative
step counts down, and a step that points away from the end gives no
iterations. The step is evaluated once, before the loop. A literal zero is
known to be wrong while compiling, so SG1 refuses it there (B0057, beside the
integer-bound rule); a computed one can only be found at run time. An integer
step only, as the bounds are (B0057).

Rejected: **both zero steps stop at run time**, because a literal zero is
wrong at a position known while compiling, which SG1 does not leave to run
time.

Resolved, for `char` to `string`: **every typed position.** A `char` fills a
`string` in a declaration, an assignment, an argument, a returned value, a
collection element and a record field. A one-character string literal already
fills a `char`, so the reverse is expected, and a rule with no exceptions is
the one a reader can predict.

Rejected: **declaration and assignment only.** It is smaller, but it leaves
an argument, a returned value, an element and a field refusing what a
declaration accepts, and BUCHAR semantics has no expected-type channel that
would make the rest follow later on their own.

## A dimension's display unit

### DG-7-24-A - a `dim` declared by an expression is its own display unit

**Governs:** `languages/buchar/sem/src/json_hooks.cpp` · **Phase:** `BUCHAR/7-24` · **Resolved:** 2026-11-22 · **Status:** in force

Resolved: **(1) keep the rule and document it.** A quantity declared with a
dimension name prints in that dimension's display unit. A `dim` whose
right-hand side is one unit name displays as that unit; a `dim` declared by an
expression, such as `dim newton = kilogram * meter / second^2`, displays as its
own name. The rule is how a program without a separate `unit` names what it
prints, and 51 golden lines across about 40 cases pin it, among them
`[newton]`, `[velocity]`, `[speed]` and `[area]`. The unit-system modules
therefore declare `area` and `volume` over named coherent units
(`square_meter` and `cubic_meter` in SI), as SI already declares `force` over
`newton`, so `3. in liter` declared as a `volume` prints
`0.003 [cubic_meter]`. The rule is stated in the units reference.

Rejected: **(2) a compound `dim` displays as its base formula**, because it
rewrites the goldens of about 40 cases across `print`, `.unit` and
`@text[mode=units]`, and a program's own `dim newton = ...` would lose the name
it prints unless the program also declared a `unit newton`.

Rejected: **(3) keep the rule, and also state it in the language contract.**
The maintainer kept the contract's section 8 as it is; the units reference
states the rule.

### DG-7-25-B - a unit expression takes the first-declared name of its vector

**Governs:** `languages/buchar/sem/src/json_hooks.cpp` · **Phase:** `BUCHAR/7-25` · **Resolved:** 2026-11-22 · **Status:** in force

A type written as a unit expression, such as `quantity[newton / meter^2]`,
took the alphabetically first name that one system declares with its vector
and scale (`dimAliasFor`). The same lookup gives a `dim` declared by an
expression its display unit. Before the phase, `quantity[1 / second]` printed
`[becquerel]` and, under `si_units`, `dim work = newton * meter;` printed
`[energy]`, a dimension's name where a unit belongs. The phase declares
aliases on shared vectors (`anisotropy_constant` beside `pressure`,
`exchange_stiffness` beside `force`, `flexocoupling_coefficient` beside
`voltage`), and each sorts ahead of its general name.

Resolved: **(1) the first-declared name wins.** The lookup first tries the
dimension that a computed value of the vector reports, the first declared,
and falls back to the alphabetical rule only when the tier does not declare
that one with the same scale. The type is named by that dimension's display
unit, not by the dimension: `quantity[newton * second]` is a `newton_second`,
and its `.dim` is `momentum`. Two systems share the dimension's name but not
its unit, and the full suite showed the difference. Named by the dimension,
GravFPS's `pound_force * second` refused where SI's `newton * second` is
declared read `cannot pass 'momentum' where 'momentum' is expected`, and the
Mars Climate Orbiter example quotes that diagnostic. A `dim` whose right-hand
side names a dimension, written so or matched by its vector, displays as that
dimension's unit: `dim work = newton * meter;` prints `[joule]`. This refines
DG-7-24-A without overturning it: a `dim` declared by an expression that
matches no declared name still displays as its own name. The change is in the
language's semantic hooks, which both compilation modes run.

Rejected: **(2) keep the alphabetical rule and document it**, because every
SI program would then report `quantity[newton / meter^2]` as an
`anisotropy_constant`, and a later alias would rename an earlier annotation.

Rejected: **(3) leave out or rename each alias that sorts ahead**, because
it drops or distorts standard names of the ferroic literature.

### DG-2-8-A - an unnamed vector's unit label joins its factors with `*`

**Governs:** `languages/buchar/sem/src/symbolic_dim.cpp` · **Phase:** `BUCHAR/2-8` · **Resolved:** 2026-11-22 · **Status:** in force

A quantity whose vector no `dim` names had three spellings for one unit.
`print` gave `0.5 [meter*second^-1]`; `.dim`, `.baseunit` and
`@text[mode=units]` gave `meter second^-1`; and `.unit` gave
`quantity[meter*second^-1]`, the internal type name. `print` builds its label
in core lowering, `rebase` builds its own with `*`, and diagnostics spell the
type `quantity[meter*second^-1]`.

Resolved: **(1) `*` everywhere.** `dimStrDisplay` joins factors with `*`, and
`.unit` takes the label `@text[mode=units]` uses
(`buchar_quantity_unit_label` in `json_hooks.cpp`). Five golden lines in four
cases moved, all from the space form. `.baseunit` changes for every quantity,
because it always reads the base formula. Core lowering is untouched.

Rejected: **(2) the space form everywhere**, because it moves 83 `print`
lines in 23 goldens, the example results and the guides, and makes core
lowering or a new Tier-B name carry a BUCHAR spelling policy (LA1).

Rejected: **(3) a solidus form such as `meter/second`**, because it moves
every golden of both other options and all four label sites.

## Unit-system module contents

### DG-7-25-A - specialist dimensions live in the system modules

**Governs:** `languages/buchar/stdlib/physics/units/si_units.bu` · **Phase:** `BUCHAR/7-25` · **Resolved:** 2026-11-22 · **Status:** in force

The ferroic dimensions and their units (about 40 names) were first planned
for an opt-in module per system. A probe showed that such a module cannot be
written today. Outside its system's own file, and outside a `using` block,
`meter` resolves in every imported system, so `unit
coulomb_per_square_meter = coulomb / meter^2;` fails with B0028 once a program
also imports `gaussian_cgs_units`. The grammar admits no `unit` inside a
`using` block.

Resolved: **(1) declare them in the five system modules.** No grammar or
semantic change is needed, and every system names what its base dimensions
allow (rule 4 of the phase).

Rejected: **(2) defer the ferroics to a language phase that lets a module
declare units for a system it does not own**, because the ferroic units would
wait for that phase.

Rejected: **(3) admit `unit` and `dim` inside a `using` block within this
phase**, because it is a language-contract change (a scoped block against the
program-wide unit tables) and makes the phase much larger.

## Finite-difference windows at an internal interface

### DG-7-26-A - the node beside an interface node reads a near window

**Governs:** `languages/buchar/stdlib/pde/fdm.bu` · **Phase:** `BUCHAR/7-26` · **Resolved:** 2026-11-22 · **Status:** in force

At order 4 the bulk node beside an interface node has a centred window that
reaches across the join. The reference advised the fully one-sided window
there (`fs_minus` / `fs_plus`), and that window leaves the interface node out.
A downstream wave equation with Newmark (beta = 1/4) blew up across an
interface between two identical media. Eliminating the interface row gives
`u_tt = A u`. With the far window, `A` has complex eigenvalues in every
configuration swept. With the window ending on (or starting at) the interface
node, `A` was real and non-positive in all of them: equal media on 15 to 201
points with the interface anywhere, and 300 random interfaces with stiffness
and density ratios up to 400.

Resolved: **(A) append `fs_minus_near` and `fs_plus_near` to `fdm_side`**,
the windows ending one point past the point and starting one point before it,
sliding inside the grid like the others. With orders 2 and 4 the only
supported ones, that one offset serves every node whose window crosses. They
come after `fs_plus`, so existing ordinals and the `fs_none`-first default
stay. The names are the ones the reporting project's patch already uses. The
reference's advice, its side table and example 04 move to them, and the
reference states that the stability is measured, not proven.

Rejected: **(B) A plus an `fdm_bulk_side(i, join, n, order)` helper**, one
more function where the fill loop's two lines already say the rule.

Deferred: **(C) a summation-by-parts closure with a penalty interface term**,
provably energy-stable but a different operator family. Its weights are
optimised, not polynomial, so `@d`/`@table` cannot derive them, and it changes
the assembler. It is recorded as BUCHAR/7-27.

Rejected: **(D) documentation only**, limiting the advice to static or order-2
problems, because it leaves a time-dependent order-4 interface with no stable
window.

### DG-7-27-A - the provable closure is diagonal-norm SBP on a shared interface node, with the flux imposed weakly

**Governs:** `languages/buchar/stdlib/pde/fdm.bu` · **Phase:** `BUCHAR/7-27` · **Resolved:** 2026-11-23 · **Status:** in force

Resolved: **(A) diagonal-norm summation-by-parts operators at orders 2 and 4,
with two regions sharing the interface node and the flux condition imposed
weakly.** The order-4 closure is the compatible second-derivative operator of
Mattsson and Nordstrom (2004), with the norm `17/48, 59/48, 43/48, 49/48`, and
the diagonal-norm first-derivative operator with the same norm. Its weights are
unique rationals at this order, not optimised, so they are a hand-written table
that a test checks against the SBP identities. The shared node keeps `u`
continuous exactly. The flux mismatch enters that node's own equation as a
penalty whose coefficient is the inverse of the boundary norm weight, so there
is no parameter to tune. A NumPy check before the gate measured:

- the identity `H D2 = -M + B S`, with `M` symmetric positive semidefinite, to
  rounding;
- the glued interface row equal to a symmetric positive definite stiffness over
  a positive diagonal mass, to about 1e-12, which proves the spectrum real;
- no imaginary eigenvalue part over 300 random interfaces, with 9 to 80 points
  a side and stiffness and density ratios up to e^6;
- a static problem across a 4:1 stiffness jump converging at rate 4.00.

The grid ends take the same weak form, so the proof covers the whole operator.
The proof needs coefficients constant within a region; a pointwise `k(x)` still
assembles and is unproven.

Rejected: **(B) duplicated interface nodes with a full penalty term**, the
textbook form, because two unknowns at one position break the uniform grid and
the one-row-per-point layout of the history, the energy and the plotting, and
its continuity penalty has a lower bound to respect, for no stability gain over
(A).

Rejected: **(C) a variable-coefficient SBP operator**, which proves
`(k(x) u')'` but whose rows depend on `k` at neighbouring nodes, so the
module's pointwise residual model cannot express it. It is a follow-up phase if
a caller needs it.

### DG-7-27-B - the SBP operator is reached through a layout record and parallel functions over one assembler loop

**Governs:** `languages/buchar/stdlib/pde/fdm.bu` · **Phase:** `BUCHAR/7-27` · **Resolved:** 2026-11-23 · **Status:** in force

Resolved: **(A) a layout record built from the point count, the order and the
join nodes, with SBP derivative and step functions beside the existing ones.**
The assembler's loop moves into one private function that reads each row's
window from a table, because an SBP closure row is up to six points wide and
the existing table is fixed at the scheme width. The existing functions fill
that table from their own weights and keep their arithmetic, so neither
surface can drift and no recorded result moves.

Rejected: **(B) a scheme-neutral operator record that the existing order-based
functions also wrap**, more general but rerouting every existing path, so every
recorded example result would have to be proven again.

Rejected: **(C) new `fdm_side` values plus a join list on the existing
signatures**, because it breaks the current signatures and leaves the
assembler to infer where each region ends.

## Qualified calls of an imported `expr`

### DG-3-28-A - the member-expression op receives the math-builtin names as its own arguments

**Governs:** `languages/buchar/lowering/buchar_lower.json` · **Phase:** `BUCHAR/3-28` · **Resolved:** 2026-11-23 · **Status:** in force

A call of an imported `expr` through a module alias, `m.f(x)`, is a
`MemberExprASTNode` carrying the export's symbol, which is also how the
Symbolic VM writes a qualified call back out. Expanding the body there needs the
runtime names of the math builtins it may call, and those reached lowering only
as the `CallASTNode` step's arguments, so the member-expression op could not
expand it.

Resolved: **(A) the `MemberExprASTNode` step carries `builtinFns` and
`pureFns`**, limited to the nineteen math builtins an `expr` body may call,
passed through the op-argument contract every Tier-C op uses: the lowering
JSON, the dynamic dispatcher, and the generator's BUCHAR supplement. The cost is
a second copy of those names in `buchar_lower.json`; each must equal the call
step's entry of the same key, which agreement 8 of
`tests/runtime/check_vocabulary_agreement.py` audits against the keys
`buchar_symbolic_builtin_call` reads.

Rejected: **(B) one shared table that both steps read**, which removes the copy
but makes the generator and the dynamic package loader learn a new section of
the lowering JSON for one table. It becomes the better answer if a third op
needs the same names.

Rejected: **(C) rewriting `m.f(x)` in the symbolic stage into a `CallASTNode`
whose callee is `m.f`**, which needs no lowering change but introduces a node
shape the parser never produces, against the shape the Symbolic VM itself
writes, and every `CallASTNode` consumer that reads its callee's name would have
to tolerate it.

## The finite-volume-element module follows `pde.fdm`'s conventions

`pde.fve` was written in the downstream project pump-probe and taken into the
standard library by BUCHAR/7-28. Its method, scope and placement were decided
there (that project's DG-DAW-1-C and DG-DAW-1-E); these gates fixed its
surface against this library's.

### DG-7-28-A - the Newton step reports a `numerical_status`, and convergence is a separate predicate

**Governs:** `languages/buchar/stdlib/pde/fve.bu` · **Phase:** `BUCHAR/7-28` · **Resolved:** 2026-11-26 · **Status:** in force

Resolved: **(A) the `pde.fdm` shape.** `fve_report` carries
`status: numerical_status` - `ns_success`, `ns_breakdown` for a diagonal block
that cannot be factored or a non-finite update, `ns_invalid_input` for a shape
that disagrees with the mesh - with `step_max`, `step_test` and
`residual_max`. `fve_control` gains `max_residual`, off at zero, and
`fve_newton_converged(report, ctl)` asks the step test and, when armed, the
residual test, as `fdm_step_converged` does. Unlike `fdm_step_converged`, it
answers `false` for a step whose status is not `ns_success`, so a caller's loop
stops on either answer without a second test. The module imports
`math.sparse` for the enum, as `pde.fdm` does. The transferred module carried
`converged` and `singular` booleans and decided convergence on the update
alone.

Rejected: **(B) a `converged` field computed with the same tests**, which
saves a call but lets the report decide on the caller's behalf where `pde.fdm`
separates the two. Rejected: **(C) the transferred booleans with a residual
test added**, against the style contract's rule that a status, not a flag,
says how a solver ended.

### DG-7-28-B - a steady solve calls `fve_newton_steady`

**Governs:** `languages/buchar/stdlib/pde/fve.bu` · **Phase:** `BUCHAR/7-28` · **Resolved:** 2026-11-26 · **Status:** in force

Resolved: **(B) `fve_newton_steady(mesh, m, ref u, ref w, ctl)`**, forwarding
to the one assembler with the steady weights, which are private, as `fdm_step`
forwards to `fdm_step_system`. `fve_newton` refuses steady weights, so each
entry point has one meaning.

Rejected: **(A) `fve_newton` with `fve_bdf_steady()`**, the transferred form,
which made a steady caller build a history that is never read.

### DG-7-28-C - `fve_accept` reads the caller's refilled model, unguarded

**Governs:** `languages/buchar/stdlib/pde/fve.bu` · **Phase:** `BUCHAR/7-28` · **Resolved:** 2026-11-26 · **Status:** in force

Resolved: **(A) no guard; the refill is documented** where the loop is shown,
in the module header and the reference. `fve_accept` keeps the densities the
model holds as those of the accepted level, so the caller refills the model at
the final Newton iterate first. The module cannot evaluate the caller's
`expr`s, so no design removes the refill; `fdm_advance` takes the space side
evaluated at the accepted `u` from the caller for the same reason.

Rejected: **(B) a stale stamp** set by `fve_newton` and refused by
`fve_accept`, because `fve_accept`'s `false` already means "rejected, retry",
and the refusal would need a third outcome: more surface than the hazard.
