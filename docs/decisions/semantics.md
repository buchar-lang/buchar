<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic-layer decisions

Resolved decision gates whose answer lives in core semantic analysis and
`sem::Context`. A record is appended and never rewritten; only its **Status**
changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## A subprogram is visible throughout the file that declares it

**Governs:** `src/compiler/sem/` · **Status:** in force


### DG-CALLBIND-A - is a forward reference legal?

**Governs:** `src/compiler/sem/` · **Status:** in force

Resolved (`BUCLE/CALLBIND-1`): **legal**. Every top-level subprogram of a file is
visible throughout it, in BUCHAR and in PASCALLI alike, and PASCALLI's `forward`
becomes an optional spelling rather than a requirement.

The gate was raised by a defect: a subprogram calling one declared further down
the same file compiled clean, linked, exited 0, and computed nothing. The call
was not mis-lowered - it was absent, and at `-O0` the caller returned an
uninitialised `alloca`. No diagnostic, no crash, a plausible-looking wrong
number, and `--verify-bir` / `--verify-llvm` both passed, because the module that
resulted was well-formed. It simply did not say what the source said.

Two premises the gate was written on did not survive the measurement, and both
narrowed the question. Semantics *does* bind such a callee: `--print-sem` shows
the callee identifier resolved to the later subprogram's symbol in both
languages, because `func_callee` is excluded only from the unknown-identifier
check and BUCHAR's forward-reference check deliberately guards `Variable`
symbols alone. And the silent return was not one site but four - a call with
arguments, a procedure call, the zero-argument function-value idiom, and a
subprogram passed as an argument - each of which declined to emit and said
nothing.

So both languages already *accepted* the shape; only lowering failed to honour
it. That is what settles the gate. Refusing forward references (A2) would have
meant adding a new refusal to two languages whose semantics admit the program
today, and making `forward` semantically mandatory in PASCALLI where it is
currently load-bearing only by accident - it happens to create the BIR function
early. Legality costs a pre-pass over one declaration list, and mutual recursion
is a shape no ordering rule can express at all.

The repair's shape matters as much as its answer. The pre-pass does not derive a
signature of its own: it hands each subprogram declaration back to the language's
own routine-declaration op with `LoweringContext::declareRoutinesOnly` set, so
the op builds exactly the signature it would build for the definition and stops
before the body. One place decides what a subprogram's BIR signature is. The
alternative - a second derivation from `sem::Type` - is the mistake BUCHAR's
cross-module stub path already records, where a hand-built signature silently
truncated an aggregate return to its first eight bytes.

Which node types declare a subprogram is the only language-specific input, so it
is a Tier-B parameter (`routineDeclNodeTypes`) supplied from
`languages/<lang>/lowering/<lang>_lower.json`, not a name in core.

The other half is repaired unconditionally, and would have been under either
answer: a lowering site that can decline to emit a call and say nothing is a
defect in any design. Each of the four now reports through `C.lowerError` instead
of returning. Under this answer they are internal-consistency checks that a
well-formed compile never reaches; under the refused answer they would have been
unreachable because semantics refused the program first. SG1 puts the diagnosis
of an unresolvable name in semantics either way.

## A diagnostic code names a rule, and the language owns it

**Governs:** `include/bucle/compiler/sem/context.hpp` · **Status:** in force

`BUCLE/DIAG-CODE-1` gave a semantic diagnostic an optional stable code, so a
message can name the page that explains it, as `rustc`'s `E0308` does. The
measurement and the phases are in
`docs/references/phases/bucle-diag-code.md`. Core carries the code and prints
it; every code belongs to a language and is listed in
`languages/<lang>/diagnostics/<lang>_diagnostics.json`, which
`tests/diagnostics/check_diagnostic_codes.py` holds equal to the call sites.
`BUCHAR/8-2` coded every BUCHAR semantic diagnostic a case reaches, under
DG-DIAG-CODE-C.

### DG-DIAG-CODE-A - the printed form

**Governs:** `include/bucle/compiler/sem/context.hpp` · **Status:** in force

Resolved: **`path:line:col: error[B0001]: message`, printed only where a code
is assigned.** An uncoded diagnostic prints exactly as before, so the mechanism
moved no golden but the one its proof coded. The three editor matchers and the
snippet renderer accept both forms, each with a fixture.
Rejected: **`error: [B0001] message`**, which every matcher already accepted
but which puts the code inside the message an editor shows. Rejected: **no
printed code**, registry and pages only, which costs nothing and leaves the
reader no way from the message to its page.

### DG-DIAG-CODE-B - numbering

**Governs:** `include/bucle/compiler/sem/context.hpp` · **Status:** in force

Resolved: **one capital letter per language and a four-digit number, issued in
sequence and never reused** - `B0001` onward for BUCHAR. A retired code stays
listed with status `retired`, and the checker refuses it at a call site. A
check that moves between passes keeps its code. Rejected: **ranges by
subject** (`B2xxx` types, `B3xxx` dimensions), readable until a range fills,
and misleading once a check moves layer.

### DG-DIAG-CODE-D - messages core emits

**Governs:** `include/bucle/compiler/sem/context.hpp` · **Status:** in force

Resolved: **a core call site passes a neutral key, and each language maps it
to its own code**, as a Tier-B op takes its runtime names from `lower.json`.
`helpers::addKeyedDiagnostic` records the key; a language registers each pair
with `registerDiagnosticKeyCode` and lists the key as its code's `core_key`;
the printer resolves it under the language being compiled. Core never holds a
code (LA1), and each language words its own page. Rejected: **a core range,
`C0001` onward**, one page shared by languages that word the rule differently.
Rejected: **core messages left uncoded**, which leaves a language unable to
document a rule it enforces through core.

### DG-DIAG-CODE-C - granularity

**Governs:** `include/bucle/compiler/sem/context.hpp` · **Status:** in force

Resolved: **one code per rule the user broke**, as `E0308` covers every
mismatched type. Every message template that reports one rule takes that rule's
code, at every call site that reports it, so `B0056` is every wrong argument
count and `B0049` every write to an immutable binding. A message that wraps a
reason - `'@solve' cannot solve this: <why>` - takes the code of the rule the
outer template states. Where one call site reports several rules, the code is
chosen where the message is, never at the site that relays it. A rule splits
only where its repairs differ: writing an immutable parameter (`B0050`, declare
it `ref` or `own`) is not writing an immutable binding (`B0049`, declare it
`var`), and a private module name (`B0064`) is not an unknown one (`B0063`).
`8-2` issued 108 codes this way, `B0002` to `B0109`.
Rejected: **one code per message template**, close to 400 codes for the 387
call sites `8-2` reached, most of whose pages would be one sentence. It would also have had to
carry a code through every reason a relaying site appends. And it fails the way
B1 cannot repair: merging two template codes leaves a retired number behind for
good, while a rule's code can always be split later by issuing a new one.

## A core message spells a type in the language's words

**Governs:** `src/compiler/sem/` · **Status:** in force

A message written by a core semantic op is read by a program's author, who
knows the type by its source spelling, not by `Type::name`, the core's key
(`list<int>`, `dynarray<float>[3]`). `BUCLE/TYPE-SPELL-1` resolved how core
reaches that spelling without learning it.

Resolved: **a language registers a type speller, and core consults it.**
`registerTypeSpeller(language, fn)` in `include/bucle/compiler/sem/type_spelling.hpp`
records it; `spellType(sem, type)` applies the one registered for
`sem.languageKey`, which both modes set, and answers the key for a language
that registers none. The spelling stays the language's (LA1); core holds the
seam and one call per quoted type. The rule a message reports stays written
once, in the core op, so a code `BUCHAR/8-2` assigns to it reaches the core
site through its neutral key (DG-DIAG-CODE-D). Rejected: **the language
reporting such arguments before the core check**, which copies the core's
compatibility rule - string-like arguments, the widening lattice, tagged-union
boxing, function arguments - into the language, where a drift reports a
mismatch twice or not at all. Rejected: **spelling at print time**, the way a
diagnostic code is resolved, which needs this same registry and also makes a
`SemDiagnostic` carry `Type` pointers whose lifetime must outlast the pass.

## A tagged union's alternative is decided once, by the typing that accepts it

### DG-VARIANT-1-A - core boxes and unboxes a tagged union, into the alternative semantics records

**Governs:** `include/bucle/compiler/sem/context.hpp` · `src/compiler/lowering/ops/lower_ops.cpp` · **Phase:** `BUCLE/VARIANT-1` · **Resolved:** 2026-11-16 · **Status:** in force

Resolved: **(B) core owns the box and the checked unbox, and the alternative
is a semantic fact.** `sem::Context::taggedUnionAlternative` maps a node to the
index of the alternative it enters or names: the value an accepting position
boxes, and the `is`, `as` or type-pattern arm that projects one. The language's
typing writes it where it accepts the value; core lowering reads it and knows
no acceptance rule. `impl_store_tagged_union` stores into alternative *k* in
three ownership modes, or copies a whole union; `lower_tagged_union_is` and
`lower_tagged_union_as` are Tier B, the language naming the type-error runtime;
`impl_tagged_union_bir_type` is the one layout. The alternative set, tag
order, width, spellings, boxing rule and every diagnostic stay the language's.

The evidence was that BUCHAR already decided the alternative twice. Its
typing accepted a value by "integer family to `int`, string-like to `string`"
and returned only a bool, while lowering restated the same rule as a
hardcoded tag table; its `is`/`as` checks computed the index and dropped it.
The precedent is DG-3-16-A: a power's dimension and its value come from one
`powerExponent`, so the type a value is accepted as and the alternative it is
stored in come from one record here. A box with no record is an internal
lowering error, never a guess, which is what made the positions the first
draft missed - list and assoc members, a qualified call - announce
themselves rather than store an unboxed scalar. The move left the BIR of every
existing variant case unchanged up to the struct name, and core's own store
paths now box: an assigned `dynarray[variant]` literal needs no BUCHAR claim,
and an assigned `array[variant]` literal, which no claim covered, stopped
failing.

Rejected: **(A) the same core mechanism, with a language callback answering
which alternative accepts a type**, because it keeps the decision in two
places - the typing that accepts and the callback lowering asks - and adds a
second seam by which core lowering calls back into the language. Its one
advantage, that a pure function over two types cannot be missed at a
position, is what the internal error recovers for B.

Rejected: **(C) the mechanism kept BUCHAR's, every core store into a union
routed through a BUCHAR callback**, because it leaves the hardcoded tags and
width, a second struct name for one layout, the rule stated twice, and the
generator naming BUCHAR's `is`/`as` ops (LA1) where they were.
