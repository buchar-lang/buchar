<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR and lowering decisions

Resolved decision gates whose answer lives in BIR, the dynamic lowerer and core
lowering. A record is appended and never rewritten; only its **Status** changes.
How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## BIR and its lowering

### A BIR alloca is a slot in the frame - DG-LOWER-4-A

**Governs:** `src/compiler/lowering/` · **Status:** in force

**DG-LOWER-4-A - where an expression temporary's `alloca` is placed. Resolved
(BUCLE/LOWER-4): in `bir_to_llvm`.** The backend emitted each BIR `alloca`
where it stood, and about 27 lowering sites across the core and all three
language lowerers allocate a temporary where an expression needs it: a hidden
result destination, the slot behind a short-circuit `and`, a complex
intermediate, a record result's field. Inside a loop each iteration took new
stack: three million iterations crashed the JIT at `-O 0` for each of those
four kinds, and at `-O 2` for PASCALLI `p := Pair`.

- **(a) The backend places every constant-size `alloca` in the entry block,
  chosen.** One site serves every language, every generated lowerer, every
  site yet to be written and both compilation modes. It is what clang does,
  and what LLVM's promotion of a stack slot to a register requires. BIR does
  not change.
- **(b) The BIR builder hoists every `alloca` emitted outside the entry block.**
  BIR would show where each slot lives, at the cost of changing a builder call
  every lowerer uses and moving the entry-block insertion index out of the
  lowering context into the builder.
- **(c) Each in-place site hoists its own temporary.** About 27 edits in four
  files, BUCHAR's lowerer among them, and nothing stops the next site from
  allocating in place again.
- **(d) Only the four hidden-destination sites the defect was found at.** It
  would leave the `and`, complex and record crashes to another phase.

A BIR `alloca` therefore names a slot in the function's frame, not memory that
is fresh each time control passes it: a temporary created in a loop body is
the same slot in every iteration. Nothing depended on the difference - each
temporary is consumed or released within its statement, so a slot reused by
the next iteration holds nothing still live - and the complete `--deep` parity
of all three languages moved only the LLVM goldens whose allocas were hoisted.
An `alloca` whose element count is a run-time value stays where it stands,
because its size is not known at the function's entry.

### Which lowering reaches the in-place append - DG-STR-APPEND-1-A

**Governs:** `src/compiler/lowering/` · **Status:** in force

DG-6-9-A put the append algorithm in BUCLE's fragment, but the lowering that
recognises `s = s + t` and calls it stayed Tier C in BUCHAR, so PASCALLI linked
the adapter and never reached it.

**Resolved (BUCLE/STR-APPEND-1): the recogniser and the append lowering move to
core, and both languages call them.** The numeric casts are Tier-B names; the
append is BUCLE's string vocabulary, which no `lower.json` names. A language
opts in by naming the shapes the recogniser reads, so BUBAS, which defines no
adapter, never reaches it. The options were:

- **(A) A core arm in `impl_lower_assign` under a Tier-B name**, beside BUCHAR's
  own copy. Smallest, but two implementations of one shape rule.
- **(B) A PASCALLI-only Tier-C op.** It would be PASCALLI's first, and a third
  copy of the recogniser.
- **(C) Promote BUCHAR's working code to core, chosen.** Code that is
  language-neutral apart from its runtime names belongs in BUCLE, and
  promoting it is cheaper than keeping two copies in step. The cost is a
  phase in classes K and L, with a full three-language suite.

## A name a user wrote is not a name the linker may resolve

**Governs:** `src/compiler/lowering/` · **Status:** in force

A program module owns exactly one runtime (P5), so it carries every symbol its
fragments and IRBuilder bodies reference beside everything the program declared.
Until `BUCHAR/1-42` a top-level declaration reached both BIR and the native
symbol table under its source spelling, which put the user's namespace and the C
runtime's into one table. Every language had the defect, because the naming was
core's: `var pow: int = 2 ^ 3;` in BUCHAR and `var printf: integer;` in PASCALLI
both produced an accepted compile and a program that segfaulted.

The phase's own subject was the second of those spellings. What made it worth a
general answer is that the failure is **silent at every gate a compiler has**.
Under opaque pointers a call through a `ptr` is well-formed IR, so a module
holding `call double @pow(double 2.0, double 3.0)` against `@pow = global i64 0`
passes both the BIR and the LLVM verifier; `bucle compile` exits 0 and writes
the binary. The three observed outcomes — a segfault, a silently wrong program,
and an internal diagnostic naming `main` — differ only in which symbol was hit.

BUCHAR had already answered a narrower form of this question. `BUCHAR/3-9` gave
every module export a length-prefixed, injective link name so two valid
qualified imports could not collide in the linker, and `BUCHAR/7-4`'s F2
restated that the length prefixes, not the absence of dots from identifiers,
are what carry injectivity. That reasoning stopped at *export against program
declaration* and never asked what a program declaration collides with when the
whole runtime is in the module beside it.

### DG-1-42-A - where the link identity is established

**Governs:** `src/compiler/lowering/` · **Status:** in force

Resolved: **in core, for every language at once.**

The alternative of refusing the collision in semantics was rejected for what it
would hand the user. The names a program module may contain are core's
implementation detail — 63 come from the runtime fragment headers alone,
including `pow sin cos exp log round floor free malloc remove send recv bind
listen accept socket rand` — and that set grows with every fragment added. A
reserved list over it would refuse `var log`, `var send`, `var round` and
`var free`, and would retroactively invalidate a working program each time a
fragment arrived. It also cannot be scoped to the names a program actually
reaches without making acceptance flow-dependent: adding a call elsewhere in the
file would refuse a declaration that compiled before.

Fixing it in BUCHAR alone was rejected because the naming is not BUCHAR's.
PASCALLI reproduces the fault from core's own generic lowering, and its
case-insensitive identifiers widen the surface rather than narrow it — `Strlen`,
`STRLEN` and `strlen` fold to one canonical spelling, and
`character_scalar_leaves` has carried an `IsDigit` that canonicalizes onto CRT
`isdigit` since long before this phase. BUBAS is unaffected, and by accident
rather than by design: its variables are allocas and its functions already carry
a `bubas_fn_` prefix.

Detecting the collision in the backend and renaming or refusing there was
rejected twice over. It has no source location, it arrives after semantics
accepted the program, and it is flow-dependent in the same way the reserved list
is.

### DG-1-42-B - which layer mints it

**Governs:** `src/compiler/lowering/` · **Status:** in force

Resolved: **lowering, where the repository already mints link names.**

There are two layers at which a bare source name merges with a runtime one, and
only the earlier choice closes both. In LLVM, a global variable and a runtime
declaration of one spelling become one symbol. In BIR, *before the backend runs
at all*, a find-or-create by name merges a user routine with a bodiless runtime
stub into a single `bir::Function`: `def write_newline() -> int: return 7;` made
core's newline writer a function that returns 7 and writes nothing, and a
PASCALLI `function Strlen` beside a fixed string produced `runtime error 8`.

A backend-side transform cannot separate those two — by then they are one
entity — so it would have fixed the reported case and left its twin. Minting the
name in lowering closes both, and costs less code: no BIR contract field and no
change to `bir_to_llvm.cpp`, because outside lowering a BIR entity's name is only
printed and quoted in diagnostics. `impl_source_link_name` is language-neutral
(LA1): it encodes no language's naming policy, only the requirement that a source
name not be spelled as a runtime one. A lowering that has already made a name
injective — a BUCHAR module export — does not pass it through a second time.

The price paid knowingly is readability. A BIR dump and an LLVM module now name
a user's `trig` as `__bucle.src.4.trig`, and 20 BUCHAR deep goldens moved to say
so. That was accepted because the alternative spends the same readability on a
repair that is half as large.

## A backend that cannot see a declaration must still not invent its shape

**Governs:** `src/compiler/lowering/` · **Status:** in force

`Op::FnAddr` takes the address of a function by name. When the name is one the
BIR module carries, the address is that function's; when it is not - a runtime
fragment's symbol, an imported unit's subprogram - the backend declares it and
the linker resolves it, exactly as `Op::GlobalAddr` does for a global whose
definition lives in another module.

Until `BUCLE/LOWER-1` the two siblings disagreed about where the shape of that
declaration comes from. `GlobalAddr` read its pointee from the instruction's own
type. `FnAddr` computed the same thing, discarded it on the next line, and
declared `void()`:

```cpp
llvm::Type* ptrTy = I.ty ? lowerType(I.ty, C) : llvm::PointerType::get(C, 0);
(void)ptrTy;
```

A `void()` declaration is adequate for a name only ever handed on as an opaque
pointer, and under opaque pointers nothing in LLVM objects to it. It is wrong for
a name anything later *inspects*. BUCHAR's `defineElemWitnessPtr` fills the body
of a witness the collection fragment declares, reads two arguments off it, and
found a function with none: `bucle compile` died with SIGSEGV before writing
anything, and a compiler that segfaults tells the author nothing about which of
twenty-two `fn_addr` sites did it.

The workaround was for every caller to declare the name itself first, which
`assoc_elem_desc` did under nine lines of comment explaining why. That is a
convention no mechanism held, on a core op all three languages reach.

### BUCLE/LOWER-1 - what an undeclared `Op::FnAddr` means

**Governs:** `src/compiler/lowering/` · **Status:** in force

Resolved: **an external reference, declared with the signature the instruction
already carries.**

The premise that made this look like a design question was that the backend
cannot know the signature. It always could. `bir::Builder::fn_addr(name,
fnPtrTy)` takes a pointer to the function type, `bir_type` returns exactly that
for a sem `Function` or `Procedure`, and all twenty-two producers in core and in
BUCHAR build it that way. The type was in `I.ty->params[0]` at every call - the
same slot `GlobalAddr` reads eleven lines below.

Refusing an undeclared `FnAddr` in the backend was rejected for the reason SG1
gives generally: `bir_to_llvm.cpp` translates BIR and holds no source location,
so its refusal can name an instruction index and no program text. The case it
would have to refuse is also legitimate - a fragment's symbol is *supposed* to be
undeclared here - so refusing would have made the declare-first crutch permanent
rather than removable. The defect it was proposed against is already refused
where a diagnostic can be positioned: three `set_lower_error` sites
(`BUCLE/CALLBIND-1`) reject taking the address of a subprogram lowering never
declared.

Hardening each definer against a zero-argument function was rejected as treating
the symptom. It repairs the one crash shape observed and leaves the class - a
wrong-signature declaration still miscompiles whatever *calls* it - and the guard
would have to be repeated in five BUCHAR definers and in every one a future
language writes.

The shape the inference depends on is checked rather than trusted. The BIR
verifier rejects an `FnAddr` whose type is not a pointer to a function type,
naming the callee, so a producer that passed a bare function type is refused at
the layer that can still say which instruction did it instead of reaching the
emitter's last-resort `void()`. That last resort stays, because a verifier the
caller bypassed is not a reason to dereference nothing.

`assoc_elem_desc`'s pre-declaration is removed in the same change, which is what
gives the new path coverage: `t957_assoc_contract` compiles an `assoc` with a
string element, so ordinary BUCHAR source now reaches the fallback that used to
be unreachable by construction. The emitted module is unchanged in content - the
witness definition's position in it moved, and nothing else.

## Two maps answer one question, so one statement connects them

**Governs:** `src/compiler/lowering/` · **Status:** in force

`LoweringContext` records where a symbol lives twice. `slots` maps a symbol to
the address of its storage, which every read, write and GEP goes through.
`symToGlobal` maps a symbol to a named BIR global, which is where that storage
actually is for a module-level declaration or a cross-module import. Connecting
them is one step - the global's address, at the pointer type the global's own
type gives - and it is the step that decides what a global-backed slot *is*.

That step lived inside core's `ensure_slot`, which is reached only from an
identifier lowering. A language needing a base pointer for a spelling that
lowers no identifier therefore could not call it, and BUCHAR restated it twice:
`GlobalValueLowerer` priming a program's own top-level global at its declaration,
and `impl_buchar_lower_resolved_subscript` priming an imported one under a
qualified subscript (`BUCHAR/1-44`). Both were correct; neither was checked
against core.

### BUCLE/LOWER-2 - who owns materialising a symbol's slot

**Governs:** `src/compiler/lowering/` · **Status:** in force

Resolved: **a generic core entry point, `impl_materialize_global_slot`, that
`ensure_slot` and the languages both call.**

The deciding fact is that the restatement was not one copy but a copy and a
*variant*: the subscript site reproduced core's global branch exactly, while the
declaration site needed the same address hoisted into the entry block, because it
primes a slot where the global is declared and some uses are already emitted. A
shared entry point covers both with one parameter and keeps the hoist decision at
the call site, where the reason for it is visible. Leaving them restated would
have left one concept stated three times, with the two language copies free to
diverge from core and from each other.

Exposing it widens no boundary that was not already open. `lower_ops.hpp` is the
export surface core already offers the language trees - roughly sixty `impl_*`
entry points, of which `impl_source_link_name` is the precedent for a helper a
language calls rather than an op the generator dispatches - and the function names
no language and reads nothing but the generic context, so LA1 is satisfied by
construction rather than by review.

Giving `LoweringContext` a member instead was rejected, although it describes the
thing better: what is being maintained *is* an invariant between two of the
context's own fields. The context is a data holder whose only members are two
pure reads, and a member that emits BIR instructions would be new in kind for
that type - it would move an emission decision out of the one file that owns
lowering decisions, to buy a cleaner noun for six lines.

Declining the phase was a real option and is what `BUCHAR/1-44` shipped, on the
grounds that `t1152` detects the drift by asserting a qualified and an
unqualified spelling of one export against each other. It was rejected because
that detector covers one of the two sites: a core change reaching the declaration
site is caught by nothing designed for it. Both sites are now proven to reach
core rather than assumed to - disabling the hoisted branch alone fails
`t523`, `t524` and `t634`, and removing the subscript call alone fails `t1152`.

The third apparent restatement is not one. PASCALLI's `ensure_symbol_slot` in
`bir_lowerer.cpp` allocates a scalar and never consults `symToGlobal`, and
`BirLowererVisitor` is constructed nowhere: the live PASCALLI entry is
`generated_lower_entry_checked`. It is a legacy reference implementation, and
removing it is not this phase's to do.

## Signedness is a language's promise, and core keeps it only when told

**Governs:** `src/compiler/lowering/` · **Status:** in force

`BUCHAR/1-52` found a `uint64` at or above 2^63 printing, dividing, ordering
and converting to `float` as the negative `int64` with the same bits. Core
lowering asked one question of every integer - is it an integer - and answered
with signed instructions. BIR already had `UDiv`, `URem` and the unsigned
predicates; nothing chose them.

### DG-1-52-B - who decides that an integer operation is unsigned

**Governs:** `src/compiler/lowering/` · **Status:** in force

Resolved: **core logic, switched on by the language.** `unsignedIntegers` at
the top of a lowering contract says that a 64-bit integer kind
`isUnsignedIntKind` names is read as unsigned. With it set, core divides, takes
remainders, orders, converts to `f64`, prints and stringifies such a value
unsigned, and an integer operation is unsigned when either operand is: the
other operand is then no wider, so this is C's conversion, and it is the one
BUCHAR's join already states (`uint64 + int` is a `uint64`). A narrower unsigned
value is zero-extended into 64 bits and exact under the signed instructions, so
only the wide one decides. The dynamic interpreter and the generated engine
copy the setting onto `LoweringContext::unsignedIntegers`, and the generator
emits it only when it is set.

Rejected: **always on, keyed on the kind alone.** PASCALLI's `byte`, `word` and
`longword` share BUCHAR's kinds and, by `BUCHAR/1-13`'s choice, its 64-bit
representation, without promising its range. The kind alone would read a
wrapped PASCALLI negative as a huge number and turn `b < i` with `i = -1` from
false to true - a changed answer, not a changed instruction. Rejected: **both
operands unsigned.** It keeps PASCALLI still, but leaves BUCHAR's `n > i` for a
`uint64` `n` and an `int` `i` signed, contradicting the language's own join.
Rejected: **BUCHAR Tier C.** It copies a generic op into a language (LA2).

What settles it is that the representation is shared and the promise is not.
The promise is the language's to make, so it is stated once, in the language's
contract, and the logic that honours it stays generic.

### DG-1-52-C - who writes an unsigned 64-bit value

**Governs:** `src/compiler/lowering/` · **Status:** in force

Resolved: **BUCLE, Tier A.** `bucle_print_u64` and `bucle_string_from_u64` live
in the BUCLE string fragment beside `bucle_fixed_string_print`; the second
builds the language's own ARC string through the `bucle_string_arc_from_bytes`
adapter. Core names them directly, so a language that sets `unsignedIntegers`
supplies no writer of its own. Rejected: **Tier-B keys** (`PrintU64`,
`CastStrU64`) naming language wrappers over the same doors - the scalar-writer
pattern, but a second vocabulary for a spelling no language decides
differently.

### DG-1-66-A - who chooses an unsigned `min` or `max`

**Governs:** `src/compiler/lowering/` · **Status:** in force

`BUCHAR/1-66` found integer `min` and `max` still calling the language's
`MinInt`/`MaxInt`, which compare `int64_t`, so `max(2^63, 2^62)` was `2^62`.

Resolved: **core, inline, on the unsigned arm only.** When either operand is
`impl_is_unsigned_wide`, core chooses the answer itself in a hoisted slot and
two branches - a negative signed operand first, then an unsigned compare - and
the signed arm still calls `MinInt`/`MaxInt`, so its BIR is unchanged.
Rejected: **Tier-B twins** (`MinUInt` naming `buchar_min_u64`), for
DG-1-52-C's reason - a second vocabulary for a choice no language makes
differently. Rejected: **realizing BIR's declared `Op::Select`** in the builder
and `bir_to_llvm` - new shared BIR surface for one builtin, when the
slot-and-branch form `and` and `or` already use becomes a `select` under
mem2reg.

### DG-1-60-F - where a shift's meaning is decided

**Governs:** `src/compiler/lowering/` · **Status:** in force

`BUCHAR/1-60` gave BUCHAR shifts. Core already lowered PASCALLI's `shl` and
`shr` to a bare LLVM `shl` and `lshr`, which make a count outside 0..63 poison:
`1 shl 64` printed whatever x86 happened to leave.

Resolved: **core owns the count rule in every language, and a language states
only the signedness of `shr`.** A negative count traps through
`bucle_arith_negative_shift`, and is a compile error where the source states
it, beside the zero-divisor check; a count of 64 or more saturates. A narrow
result is reduced to its type's width. Core shifts a signed value right
arithmetically; `logicalShiftRight` in a lowering contract makes it logical,
and PASCALLI sets it, because Pascal's `shr` is. Rejected: **Tier-B flags for
the count rule too**, which would let a language keep poison by configuration.
Rejected: **a BUCHAR Tier-C op**, a copy of a generic op (LA2) that leaves
PASCALLI's shifts undefined.

The count rule is not a language's to vary for the reason a zero divisor is
not: no language that lowers through BUCLE has undefined behaviour, so none
can want the poison. Which way `shr` fills is a promise the language makes, as
DG-1-52-B's signedness is, and it is stated once, in its contract.

## An operand the answer does not need is not evaluated

### DG-1-96-A - `and`, `or` and `nand` on `bool` short-circuit where the language says so

**Governs:** `src/compiler/lowering/ops/lower_ops.cpp` · `src/compiler/dyn-lower/interpreter.cpp` · `src/gen/templates/lower/` · **Phase:** `BUCHAR/1-96` · **Resolved:** 2026-11-15 · **Status:** in force

Resolved: **(1) short-circuit on scalar `bool` operands, chosen per
language.** A lowering contract that sets `shortCircuitLogical` makes core
evaluate the right operand of a `bool` `and`, `or` or `nand` only when the
left one leaves the answer open; `nand` is `not (a and b)`. Integer `and` and
`or` stay bitwise and evaluate both, and `xor` needs both. BUCHAR and PASCALLI
set it - it is Free Pascal's and Delphi's default - and BUBAS does not,
because classic BASIC evaluates both. A contract that names nothing keeps its
output byte for byte.

The setting names the binary node, its operator field and its right-operand
field, because the expression walk needs them before any op runs. Both
engines' walks - the generated engine's and the dynamic interpreter's - leave
such a right operand out of the post-order list, and the core arm lowers it
inside its own `and.rhs` or `or.rhs` block, in an ARC-temporary frame drained
in that block: the model a control-flow test already has. A skipped operand
therefore neither runs nor releases anything. The result is an `i1`, so
nothing owned leaves the frame.

The arm already branched before the gate, but over operands both engines had
computed, so the branch selected an answer and skipped nothing. The guard
`i < n and s[i] == c` - the commonest use of `and` in code written by people
and agents coming from Python or C - stopped the program at the edge of the
data (`buchar-feedback`, 2026-11-13).

Rejected: **(2) a separate spelling, `and then` and `or else`.** It keeps every
existing meaning, but it is a grammar change that renumbers terminals, and a
spelling a newcomer will not guess, so the guard written the natural way stays
a run-time stop.

Rejected: **(3) a warning** where the right operand indexes with a value the
left one bounds. It needs a non-fatal diagnostic channel, the deferred
`BUCLE/DIAG-SEVERITY`, and it covers only the indexing shape of the trap.

Rejected: **(4) documentation only.** The trap stays, and it costs a run-time
stop on data at the edge, which no test of ordinary data finds.
