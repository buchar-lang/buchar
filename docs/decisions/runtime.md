<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Runtime decisions

Resolved decision gates whose answer lives in core runtime materialisation and
the runtime fragments. A record is appended and never rewritten; only its
**Status** changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## Strings, arrays and console input

### Shared string representation — BucleString

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

The fixed-capacity substrate is shared independently of that deferred ARC
representation decision. A fixed string is an inline capacity-bounded value;
its checked copy, fixed/ARC view algorithms, mutation, and capacity trap are
language-neutral. BUCLE therefore owns one parameterized LLVM materializer for
those operations, while each language supplies every runtime symbol name and
its ARC adapters. This avoids duplicating BUCHAR's algorithms in PASCALLI
without placing a language name or ARC policy in core.

This boundary is deliberately narrower than a common heap-string type. The
fixed-string substrate can be shared now because its representation and
operations are already common; the ARC descriptor layout and ownership model
remain language-owned.

**BUCLE/RUNTIME-4 landed the layout half of this.** PASCALLI wrote
`struct PascalString { i64 len, i64 cap, i8* data }` and BUCHAR emitted
`BucharString` with the identical layout, independently defined, which LA1 and
LA4 permitted as an interim measure because neither tree could see the other.
Both are now gone. `BucleString` is stated twice and nowhere else:
`src/compiler/backend/runtime/fragments/bucle_rt_string.h` for a C fragment, and
`getBucleStringStructTy` in `llvm_runtime_helpers.hpp` for a language whose
string runtime is still IRBuilder. The motivation was never performance — the
duplication cost nothing to execute and the extraction moved no emitted
instruction. It was documentation, and the header carries it: a future language
finds the protocol written down instead of inventing a fourth spelling.

Each language keeps its own ARC type descriptor (`kPascalStringDesc`,
`kBucharStringDesc`), its own destructor, and every one of its public runtime
symbol names, so a PASCALLI string and a BUCHAR string remain distinct ARC types
with identical payloads. That distinction is worth stating precisely, because
the obvious justification for it is wrong. Nothing observes ARC type identity
today: the two descriptors are field-for-field identical, `bucle_arc_type_id`
and its two siblings are called by nothing, the registry's only use of a type id
is finding a destructor at release, and a program is single-language by
construction, so two string type ids never share a registry. The real reason is
forward-looking — the descriptor's `copy`, `trace` and `repr` slots are language
policy, and the first language to fill one (BUCHAR's symbolic heap walker is the
near case for `trace`) would find a shared descriptor unable to serve both.
Unified identity is a one-way door; a shared layout is not.

A payload layout is not a type. That is the whole distinction this extraction
draws, and the handle spellings preserve it: `handle:BucharString` remains
BUCHAR's in `buchar_abi.json`, `PascalString` remains PASCALLI's in its
generated ABI header, and both name an incomplete type that only its owning
runtime completes.

**RUNTIME-4 also converted the algorithms, which is where the extraction stopped
being cosmetic.** `fixed_string_runtime.cpp` was 445 lines of IRBuilder
implementing fifteen algorithms that were already BUCLE's, made
name-parameterized over nineteen slots purely so each language could call them
by its own prefix. It is now one C fragment under BUCLE names. Under **LA2**
those ops moved from Tier B to Tier A — Tier B is "shared logic whose runtime
names are parameters", and they qualified only because the names were
parameters.

The nineteen-name table became a five-symbol protocol. BUCLE declares
`bucle_string_arc_{data,length,length_address,capacity,from_bytes}`; the owning
language defines them. **A language now implements five small adapters and
inherits fifteen algorithms**, rather than maintaining a name table that core
threads through `lower_ops`, the dynamic interpreter and the generated emitter.
62 name slots left the two `lower.json` files, and the emitted runtime ABI fell
from 242 symbols to 224 because two copies of one algorithm set collapsed into
one. BUCHAR/6-9 added a sixth adapter, `bucle_string_arc_reserve`, so that a
shared algorithm can grow a string it appends to in place (DG-6-9-A).

That is the shape to hold to when a shared facility meets a language boundary:
if only the *names* vary, the names are the defect, not the sharing. A textual
conversion table in a language's lowering JSON is a cost that grows with every
language and every op; a small named protocol the language implements is a cost
that is paid once. Prefer the protocol.

### Where a heap string's bytes live - DG-ARC-UPGRADE-1-A

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

A `BucleString` was two heap blocks - the ARC object, then its bytes - and two
frees when it died. knucleotide's analysis priced the second block at 629 to
448 ms of its per-k sums at 1 000 000 bases.

**Resolved (BUCLE/ARC-UPGRADE-1): option (A), the bytes after the payload with
`data` pointing into the block, and the allocator's rounding taken as
capacity.** The options were:

- **(A) After the payload, chosen.** Every reader of `data` - three runtimes,
  the witnesses, the lowering through `bucle_string_arc_data` - and the struct
  type `llvm_runtime_helpers.hpp` gives the backend are unchanged. What changes
  is every writer, and the writers became three helpers in
  `bucle_rt_string.h`, so the three runtimes that build the layout cannot
  disagree: construction puts the bytes in the block, growth moves them out the
  first time, because inline bytes can never be `realloc`'d, and the destructor
  frees `data` only when it is a buffer of its own.
- **(B) A true short-string form.** It saves a load as well as an allocation,
  but every reader branches, and the struct type changes with every LLVM golden
  that prints it.
- **(C) Slack: rounded, chosen.** A block is served whole to the allocator's
  sixteen-byte grain, so its spare bytes are capacity and a short append grows
  in place. No language exposes a string's capacity, so no program can see it.

### Which allocator a program's blocks come from - DG-ARC-UPGRADE-1-B

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

Every block a program allocated was a C runtime heap call, and
`RtlAllocateHeap` with `RtlFreeHeap` were 55% of knucleotide's samples.

**Resolved (BUCLE/ARC-UPGRADE-1): option (A), a BUCLE-owned size-class
allocator, bound beneath the diagnostic regimes rather than standing aside for
them.** The options were:

- **(A) A size-class pool in the runtime module, chosen.** `bucle_pool_rt.c`
  serves blocks up to 256 bytes from sixteen classes and passes larger ones to
  the C runtime. The instrument question it raised - HEAPTRC and
  `--fault-alloc` see an allocation only where a call reads `malloc` - is
  answered by order rather than by either regime giving way: the runtime keeps
  spelling the C names, both regimes run, and `bindProgramAllocator` then
  renames what is left, wrappers included. The chain is heaptrc → faultalloc →
  pool → C runtime, so a diagnostic run counts every logical allocation and is
  still served by the allocator a program ships with. The sixty-line
  counterfactual it was measured as kept one free list per class; the shipped
  allocator gives each class 64 KiB pages and resets a page whose last block is
  freed, because one list per class handed a rebuilt structure the dead one's
  blocks in the dead one's order, and knucleotide's k = 18 lookups then missed
  the cache on every key: 95 ms against 49 ms for that k.
- **(B) A vendored allocator such as mimalloc.** Faster to obtain, but the
  runtime is embedded in every compiled program and an attribution licence
  would give its author an obligation `NOTICE-COMPILED-PROGRAM.txt` promises
  them they do not have; it would also reach packaging, and leave the
  instrument question open.
- **(C) The operating system's segment heap.** No allocator code, and
  unmeasured; not taken.
- **(D) Per-type free lists inside ARC.** Narrower: table and list storage
  would still reach the C runtime.

### Where the checked string index lives - DG-STR-PLUS-A

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

BUCHAR's `s[i]` read one byte through `buchar_string_index`, a bounds-checked
kernel over the `(data, length)` view both string kinds present, in BUCHAR's
own fragment. PASCALLI needed the same read, and a write.

**Resolved (PASCALLI/STR-PLUS): the kernel moves to BUCLE's string fragment as
`bucle_string_view_index`, beside a new `bucle_string_view_set_index`, and both
languages call it.** The one language decision in it - which position is the
first byte - is a `base` argument: 0 for BUCHAR, 1 for PASCALLI, named in
`pascalli_lower.json` as `stringIndexBase`. The trap prints the index as the
program wrote it, so BUCHAR's message is unchanged. The options were:

- **(A) Promote to core, chosen.** One copy of the check and its message, for
  the reason DG-STR-APPEND-1-A gave.
- **(B) A PASCALLI copy** in its own fragment, named through `lower.json`. Smaller,
  with the range check and the message stated twice.
- **(C) An unchecked inline byte access** in core lowering. Smallest, and an
  index past the end reads or writes whatever follows, where BUCHAR stops.

### Where console input lives - DG-STR-PLUS-D

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

PASCALLI's `Read` gained a `char` target, which needs the next character
exactly, and `ReadLn` gained its line end, which needs the rest of a line
discarded. Neither existed in any fragment.

**Resolved (PASCALLI/STR-PLUS): `bucle_read_char` and `bucle_read_skip_line`
are a fragment of their own, `bucle_console_rt`, over two new platform doors.**
They were first placed in `bucle_string_rt`, and a program reading only numbers
then linked the string algorithms, the language's string adapters and ARC to
discard a line end: `readln_scalar`'s optimised module grew from 362 lines to
596. The options were:

- **(A) A console fragment, chosen.** DG-RT-B's whole-cluster rule applied as
  `bucle_args_rt` and `bucle_proc_rt` apply it: a program pays for what it reads.
- **(B) Stay in the string fragment.** No new files, at that cost.
- **(C) IRBuilder definers in `llvm_runtime.cpp`** beside `read_i64`, `read_f64`
  and `read_line`. No bloat, against the rule that new runtime is written in C.

### Where the array index check lives - DG-ARRAY-BOUNDS-A

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

BUCHAR's fixed-extent `array` checked each axis through `buchar_array_index`,
in its own fragment. PASCALLI's `impl_lower_array_access` and BUBAS's `DIM`
subscripts turned an index into a bare offset, so an index past the bounds read
and wrote whatever followed the array.

**Resolved (PASCALLI/ARRAY-BOUNDS): the check moves to `bucle_arith_rt` as
`bucle_array_index(index, low, extent)`, which returns the zero-based offset,
and all three languages call it.** The one language decision in it - the first
index - is the `low` argument: 0 for BUCHAR, the declared low bound for
PASCALLI, 1 for BUBAS. The trap prints the half-open range BUCHAR always
printed, so BUCHAR's message is unchanged. Beside it, `bucle_range_check`
checks a value entering a PASCALLI subrange. Both sit with the divisor's
report because their closure is the same two platform doors, and they follow
DG-RT-J's split: semantics refuses the value it can prove is outside, and the
runtime catches the rest. The options were:

- **(A) Promote to core, chosen.** One check and one message, for the reason
  DG-STR-PLUS-A gave.
- **(B) A PASCALLI copy** named through `lower.json`. BUCHAR untouched, and the
  check stated twice.
- **(C) An inline compare and branch** in core lowering. No kernel, and more
  code at every subscript; BUCHAR/5-37 moved the report out of line for that
  reason.

BUBAS's `DIM` subscripts had the same defect and were widened into the phase
(DG-ARRAY-BOUNDS-C) rather than recorded as their own: with the kernel in core,
the fix is one call per axis.

## An allocation failure is a diagnostic, and a FAIL names a defect

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

Two settlements from `BUCLE/RUNTIME-8`, kept together because the second is what
made the first measurable.

### DG-RT-L - what an unguarded allocation failure does

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

Resolved: **trap at the origin, with a diagnostic naming the operation.**

The question had been parked behind `DG-5-D` on the reading that closing it
chose a language contract - `let s = a + b;` has nowhere to put a failure. The
measurement changed the premise. Every allocation a compiled program performs
originates inside a runtime fragment, with the single exception of `Op::New`;
lowering only ever *consumes* a handle a fragment produced. So the failure has
exactly one origin per site, and that origin is a place where a diagnostic can
be issued with no surface-language channel existing to receive it. No answer
from `DG-5-D` is needed.

Threading a status out to the surface was declined as before, and for
`RUNTIME-7C`'s reason rather than a new one: the reporting policy already keys
on the call site, and a kernel reached through an operator traps. This makes an
allocation failure obey the policy the rest of the runtime already obeyed.
Leaving it alone was declined because a four-line string program crashed on 5 of
its 12 allocations, and `a.resize(1000000000000)` - an ordinary out-of-memory on
a plausible input - was an access violation with no flag set at all.

The recoverable path is untouched and remains the better answer wherever it
applies: a kernel with a workspace tests `bucle_rt_ws_failed` and aborts,
returning `ALLOCATION_FAILED` for its caller to report. There are two answers
and no third. `bucle_arc_alloc` keeps the null-returning contract `arc.hpp`
documents, because that null is what makes `BUCHAR/7-2B2`'s direct-factor
constructors failure-atomic.

### DG-RT-M - whether the diagnostic names its site

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

Resolved: **it names the operation**, at the cost of one string literal per
site: `runtime error: out of memory in 'dynarray.resize'`. This is how every
other trap in the runtime already reads - `buchar_dynarray_oob` prints the index
and the bound, `buchar_linalg_status_error` names the operator, and
`bucle_arith_divide_by_zero` takes the operator spelling as a compile-time
literal. The name is the language-level operation, not the C helper that held
the pointer: what a reader needs is which operation ran out.

### DG-RT-N - whether a bad extent traps in the same door

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

Resolved: **yes, both a negative count and one whose byte product would wrap.**
They are the same defect wearing two hats, and `bucle_rt_ws_take` has performed
exactly these two tests since `RUNTIME-7E`; folding them into the checked doors
is that check reaching the thirty call sites that never adopted the workspace.
Before it, `a.resize(2305843009213693952)` wrapped `2^61 * 8` to zero,
reallocated nothing and zero-filled `2^64` bytes.

The visible consequence is that `a.resize(-3)` traps at the `resize` instead of
silently setting an extent of -3 and leaving the next index to land on an
out-of-range trap reading `[0, -3)`. No golden moved, so nothing in the corpus
depended on the old behaviour.

## A rule's purpose outranks its form

**Governs:** `tests/runtime/check_runtime_fragments.py` · **Status:** in force

**DG-LA4-A resolved: a language may share one audited private header among its
own fragments.**

LA4 says a runtime fragment restates neither a CRT declaration, nor an ARC
layout, nor a string layout, nor an allocation convention of its own. That is a
negative rule, and it earns its place: a fragment that declares `malloc` itself
diverges from `bucle_rt_platform.h` where the CRT audit cannot see it, and a
fragment that restates the ARC object layout diverges silently and forever.

It was written as a positive allowlist of includes, which is cheap to check by
eye and was correct for every case its author had. BUCHAR/7-2C found the case
they did not have: two fragments of one language needing to agree on that
language's own struct - `BucharDirectAnalysis`, describing BUCHAR's own resource,
about which no BUCLE header has any opinion. The letter forbade it. The purpose
did not care.

What the phase did instead is the part worth recording. It kept one fragment,
and wrote into the sequencing notes that two future phases must not share a
worktree wave - a scheduling constraint on work that has nothing to do with
scheduling, invented to serve a rule that was not aimed at it. That is the
signature of this failure: not a blocked change, but process debt accreting
around the block, in a document that then teaches the debt to everyone who
reads it.

So the resolution widens the allowlist by exactly one category, scoped to a
single language's own fragments, and makes the constraint that justified the
original rule machine-checked for the first time -
`check_runtime_fragments.py` rejects a private header that includes anything
outside the BUCLE-owned set, declares a CRT or `bucle_*` symbol, or redefines a
type a BUCLE header owns. The rule is now enforced where it was previously
trusted, which is a net tightening even as the allowlist grows.

The rejected alternatives are worth naming. Splitting with opaque handles - each
backend's state hidden behind `void*` and nine described ABI symbols - preserved
LA4's letter and made ownership worse, since the dispatcher that owns a
resource's lifetime could no longer see its state. Dropping the allowlist for the
negative rule alone was more principled and declined: the allowlist's cheapness
is a feature, and it would have admitted cross-language sharing, which is a real
coupling hazard nobody asked for.

The general form, because it will recur. **When a rule's purpose is negative but
its implementation is an allowlist, an over-block is a defect in the
implementation, not a constraint to design around.** The fix is to widen the
allowlist by one auditable category. Anyone who finds themselves adding a
scheduling rule, a naming convention, or a documentation note to accommodate such
a block should raise the rule instead - the maintainer owns architecture, and a
rule that has started costing more than it protects is an architectural question.

**It recurred in the next phase.** BUCHAR/7-2D's provider registry has to read
the layout of `buchar_direct_provider_v1`, the frozen table a third-party
adapter fills in - and that header is not private, which is the whole point of
it: it is the one file such an adapter includes, outside this repository, with
nothing else from this tree. The allowlist admitted the private category and not
that one.

The alternative was a host-side copy of the layout. That is worse than the
7-2C case it resembles, because the two statements would live on opposite sides
of a distribution boundary: nothing keeps them equal, nobody rebuilds both, and
a divergence miscomputes rather than failing to link. It is exactly what the
private category's third limit forbids, one level further out where the audit
could not see it.

So the allowlist grew by a second audited category on the same terms, with the
limits restated for a reader who has nothing else from this tree - freestanding
C headers only, no symbol declared at all, no type a BUCLE header owns, never
included across languages - and `check_runtime_fragments.py` gained the check
that enforces them. Two applications is enough to call the general form load
bearing rather than a rationalization of one case.

## A program computes the same numbers on every machine

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force


### DG-7-23-A - how the elementary functions are made machine-independent

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

Resolved on 2026-10-31: **a program carries its own elementary functions.**
`BUCLE/RUNTIME-15-LIBM` replaces the C runtime behind every `bucle_rt_*` math
door with code compiled into the program, and the compiler folds constants with
the same code.

The defect that opened it was two examples, `pde/02` and `pde/09`, whose
tracked results changed with the machine that recorded them. The cause was
measured rather than inferred. Their solves are pure arithmetic and `sqrt`; the
only function they take from outside is `pow`, which the residual calls with
the exponents 3 and 4. The executables built on an Intel Core Ultra 5 238V
(Windows 11, `ucrtbase` 10.0.26100) and run unchanged on an Intel i7-10700
(Windows 10, `ucrtbase` 10.0.19041) rewrote 18 result files, and `pde/02`'s
output there was byte for byte the state the alternating re-recordings had
carried. A digest of each function over two million inputs agreed between the
two runtimes for `sin`, `cos`, `exp`, `log` and `log10`, and disagreed for every
`pow`. The executable is identical, so the answer depends on which
`ucrtbase.dll` the machine happens to have - a system component that Windows
updates on its own.

Two explanations did not survive the measurement. UCRT's own FMA3 dispatch,
which moves `sin` and `cos` on about one input in a hundred, changes nothing in
either example: neither reaches `sin` or `cos`, and the newer runtime's `pow`
has no FMA3 path at all. And the solver tolerance is not where the difference
starts: it starts in the residual, so a tighter solve moves the same digits.

Four mechanisms were weighed:

- **Unroll a real power whose exponent is a known integer** into
  multiplications, as DG-1-67-A does for integers. It removes `pow` from both
  examples and is a local change, but it leaves every other function to the
  machine, and `pde/07` already shows `sin` doing the same thing.
- **Own the elementary functions**, chosen. It removes the dependence for every
  function and every program at once, and makes `bucle run` and `--emit exe`
  compute with the same code rather than with whatever each one binds to.
- **Print only the digits the computation resolves.** Rounding to fewer digits
  makes a flip rarer and never impossible, because two values a bit apart can
  always straddle the cut, and these examples print quantities that are
  rounding error by construction.
- **Compare result files with a tolerance** in `check_examples.py`. It stops
  the re-recordings without making the output the same, which was the
  requirement.

### DG-7-23-B - where the elementary functions come from

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

Resolved on 2026-10-31: **LLVM libc, at the tag the toolchain is built from,
compiled as a C++ runtime fragment.** The pinned copy lives under
`third_party/`; the same sources serve the program's runtime module and the
compiler's constant folding.

The licence decided it. `DG-LICENCE-F` tells the author of a compiled program
that this project asks nothing of them, because the runtime is Apache-2.0 WITH
LLVM-exception and the exception waives attribution for code embedded by
compiling. Code that enters every program has to keep that true. LLVM libc is
under the same licence; CORE-MATH, the other correctly rounded C library, is
MIT, and would have given every compiled program a notice to carry.

At `llvmorg-22.1.8` LLVM libc's double `sin`, `cos`, `tan`, `asin`, `acos`,
`exp`, `expm1`, `log`, `log2`, `log10`, `log1p` and `hypot` are correctly
rounded; `pow`, `atan` and `atan2` are within one ulp. Either is enough here:
what makes the result the same everywhere is that the code is fixed and inside
the program, and correct rounding adds that it is also the same as any other
correctly rounded library. It has no double `sinh`, `cosh` or `tanh`, so those
are written over its `exp` and `expm1`.

Rejected: **translating LLVM libc into C** to fit the existing C17-only
fragment build. It is a large hand translation of templated code that stays
correctly rounded only if every detail survives, and it drifts from upstream the
day it lands. Rejected: **CORE-MATH**, for the licence above, although it is C,
correctly rounded throughout and would have fitted the existing build
unchanged. Admitting one C++ fragment is the cost of the choice: the fragment
build, its audit and LA4's wording each learn that a fragment may be C++.

## A program reads its command line from the platform, not from `main`

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

`BUCLE/CMDLN-ARGS-1` gave compiled programs their command-line arguments. Its
four gates were resolved together, each on the recommended option.

### DG-CMDLN-A - how the arguments reach the runtime

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

Resolved: **the runtime parses the platform command line and the JIT supplies
it.** `bucle_args_rt` reads `GetCommandLineW` through a door in
`bucle_rt_platform.h` and splits it with the UCRT's own rules on every call.
Under `bucle run`, `jit.cpp` defines `GetCommandLineW` in its hand-defined table
as a host thunk returning a command line composed from the `run` arguments,
quoted by the same rules.

Rejected: **`main(argc, argv)`.** It changes `main`'s signature in every
language's BIR and LLVM, enters core lowering, keeps process-wide state, and
inherits the C runtime's code-page-converted `argv`, which is lossy in an
executable without a UTF-8 manifest. Rejected: **a host-seeded runtime global.**
It is two code paths agreeing rather than one, caches process state against
DG-1-18-D, and its table is an allocation HEAPTRC would have to forgive.

What settles it is that one splitter serves both domains, so an executable and a
JIT run agree on where an argument ends by construction, and the answer needs no
state and no golden it does not add.

### DG-CMDLN-B - the neutral ABI

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

Resolved: `bucle_args_count() -> i64` is the number of user arguments, excluding
the program name; `bucle_args_get(i64) -> ptr` returns index 0 as the program
name and `1..count` as the user arguments, as a fresh language string. An index
out of range yields an empty string rather than a trap, so the primitive carries
no language policy. The program name differs by domain - the executable's path,
or the source file's path under `run` - and no golden prints it. Neither symbol
is ever marked pure: the getter allocates a fresh +1 per call.

### DG-CMDLN-D - the language spellings

**Governs:** `src/compiler/backend/runtime/` · **Status:** in force

Resolved, each on the language's own precedent for a runtime-backed builtin:

| Language | Surface | Mechanism |
| --- | --- | --- |
| BUCHAR | `argc() -> int`, `argv(i: int) -> string` | `tables.builtins`, as `now()` |
| PASCALLI | `ParamCount`, `ParamStr(i)` | `valueBuiltins` and `builtins`, as Turbo Pascal |
| BUBAS | `COMMANDCOUNT`, `COMMAND$(i)` | a keyword atom as `TIMER`, and a string function as `CHR$` |

Rejected for BUCHAR: `args() -> list[string]`, which is better written later as
BUCHAR library code over the two primitives. Rejected for BUBAS: QuickBASIC's
argument-less `COMMAND$` returning the whole tail, which cannot express an
argument that contains a space.

## A program asks the filesystem, not the C runtime, what a path is

### DG-1-95-A - `exists` answers whether the path exists, of any kind

**Governs:** `src/compiler/backend/runtime/fragments/bucle_io_rt.c` · **Phase:** `BUCHAR/1-95` · **Resolved:** 2026-11-13 · **Status:** in force

Resolved: **(1) the path exists, as a file or a directory**, answered by one
attribute query at a platform door, which also answers whether it is a
directory or a file. Whether the file can be read stays `open`'s answer. A
downstream project found `exists(".")` false, and nobody reading the name
expects an open-for-read probe. No case relied on the old meaning: the four
callers ask about a file they have just written or removed.

Rejected: **(2) keep the open-for-read meaning, documented, beside new
`isdir`/`isfile`**, because a predicate named `exists` that answers false
for an existing directory is a defect, whatever its comment says.

### DG-1-95-C - SHA-256 is an in-house C fragment

**Governs:** `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` · **Phase:** `BUCHAR/1-95` · **Resolved:** 2026-11-13 · **Status:** in force

Resolved: **(1) an in-house C fragment**, checked against the FIPS 180-4 test
vectors. It is portable, it brings no new import library, and it needs no
platform door at all.

Rejected: **(2) Windows CNG (`bcrypt`)**, because it brings a link library to
the link line and the sysroot staging list, and leaves a run-writing program
Windows-shaped in exactly the place the phase set out to make portable.

### DG-1-95-E - every path crosses into the platform as UTF-16

**Governs:** `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` · **Phase:** `BUCHAR/1-95` · **Resolved:** 2026-11-13 · **Status:** in force

Resolved: **(1) every path door converts UTF-8 to UTF-16 and calls the wide
entry point**, the existing file doors (`_wfopen`, `_wremove`) as well as the
new ones. The phase found that `open` called narrow `fopen`, so a path's bytes
were read through the process's active code page. `bucle.exe` carries a UTF-8
`activeCodePage` manifest and a generated executable does not, so one
non-ASCII path named a different file under `bucle run` than in the built
program. Every `.bud`, text and handle open goes through the one door, so the
change is one door, and the strings a BUCHAR program holds are already UTF-8.

Rejected: **(2) only the new doors wide, and the narrow `open` recorded as a
defect**, because a directory made by `mkdir` would then be unreachable by
`open` whenever its name left the code page. **(3) the narrow Windows entry
points throughout**, because it keeps every non-ASCII path tied to the code
page and keeps the `run`/executable divergence.
