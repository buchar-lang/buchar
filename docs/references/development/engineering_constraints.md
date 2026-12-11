<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Standing Engineering Constraints

Rules that closed phases measured and that bind whoever next touches what they
name. None of them is visible from reading the code alone: each records a trap
that once built and passed, or a convention the code does not enforce. They
belong to no open phase, which is why they are not in `docs/todo.md`.

Read the section for the layer you are about to change. BUCHAR-only rules are in
[BUCHAR Implementation Constraints](../../languages/buchar/implementation_constraints.md);
packaging and release rules are in [Release Constraints](release_constraints.md).
A measurement behind a rule is in the phase log the rule names.

## Runtime fragments and the runtime ABI

**Write new runtime in C.** The one exception is below.
`bucle_add_runtime_fragment` declares a fragment,
`registerRuntimeFragment` registers it beside the language materializer, and a
fragment reaches the CRT only through `bucle_rt_platform.h`. Since DG-LA4-A a
fragment may also include one header private to its own language,
`languages/<lang>/runtime/<lang>_rt_shared.h`, for what two of that language's
fragments must agree on and core has no opinion about;
`check_runtime_fragments.py` enforces its limits. A language adopting the
shared string runtime implements six adapters -
`bucle_string_arc_{data,length,length_address,capacity,from_bytes,reserve}` -
and inherits sixteen algorithms; adding a name parameter back to a string op in
`lower.json` is a regression of that boundary.

**A fragment includes only what LA4 admits.** Its own generated
`<owner>_rt_abi.h`, the BUCLE-owned headers under
`src/compiler/backend/runtime/fragments/`, and at most one header private to its
own language. The BUCLE-owned set is: `bucle_rt_platform.h` for the C runtime
and, since `BUCLE/DYNLOAD-1`, for the target platform's own entry points too,
always; `bucle_rt_alloc.h` for the checked allocation doors, whenever it
allocates at a site with no status channel to fail into; `bucle_rt_arc.h` for the
ARC object model when it allocates one; `bucle_rt_status.h` for the structured
kernel result; `bucle_rt_workspace.h` for the scratch-and-result ownership
convention; and `bucle_rt_string.h` for the shared heap-string payload when it
reads or writes one. It restates neither a CRT declaration, nor a platform
declaration, nor an ARC layout, nor a string layout, nor an allocation
convention of its own.

**A language-private fragment header** lives at
`languages/<lang>/runtime/<lang>_rt_shared.h` and is included only by fragments
of that language (DG-LA4-A). It carries what two of one language's own fragments
must agree on and core has no opinion about - a resource payload struct, a
backend vtable - and it obeys four rules
`tests/runtime/check_runtime_fragments.py` enforces rather than trusts: it
includes only BUCLE-owned fragment headers and freestanding C headers; it
declares no CRT symbol and no `bucle_*` symbol; it defines no type name a
BUCLE-owned header already defines; and it is never included by another
language's fragment. The build enforces the last by construction too - the
directory reaches a fragment through `bucle_add_runtime_fragment`'s
`PRIVATE_HEADERS`, named per fragment rather than added for every language. This
category exists because LA4's purpose is negative - restate nothing core owns -
while its form is an allowlist, and an allowlist over-blocks whatever its author
did not foresee. Widening it by one audited category is the fix; routing around
it is not.

**A public provider ABI header** lives at `languages/<lang>/providers/*.h` and is
the frozen contract a third-party implementation compiles against outside this
repository (BUCHAR/7-2D). The fragment that negotiates with such an
implementation reaches it through `bucle_add_runtime_fragment`'s
`PROVIDER_HEADERS`, again named per fragment. Its four limits are LA4's purpose
restated for a reader who has nothing else from this tree, and
`tests/runtime/check_runtime_fragments.py` enforces each: it includes only
freestanding C headers - not a BUCLE-owned fragment header, not a generated
`<owner>_rt_abi.h`, not the language's private one; it declares no symbol at
all, carrying types, macros and function-pointer typedefs alone, because a
provider ABI is a table a loaded module fills in and there is nothing in it to
link against; it defines no type name a BUCLE-owned header already defines; and
it is never included by another language's fragment.

The category is DG-LA4-A's own precedent, applied to the case that gate did not
have. The alternative was a host-side copy of the layout a third party
compiles against - one layout stated twice, with nothing to keep the two equal
and a miscomputation rather than a link error when they drift, which is exactly
what the private category's third limit exists to prevent, one level further out
where no audit could see it.

**Selecting, linking, and internalizing fragments is core and carries no
language name**, as is neutralizing the compile-time stamp clang leaves on a
fragment body so it inlines into generated code exactly as an IRBuilder body
does. A fragment and an IRBuilder definer are interchangeable to the module that
needs a symbol, so a domain converts one symbol at a time.

**The one C++ fragment wraps vendored code; it is not a second language for
new runtime.** `bucle_libm_rt` is C++ because LLVM libc is (`BUCLE/RUNTIME-15-LIBM`,
DG-7-23-B). Its entry points are `extern "C"` and described in
`bucle_abi.json`. It compiles with `-fno-exceptions -fno-rtti -nostdinc++` on
top of every C fragment flag, reaches no C runtime, no platform and no C++
runtime, and includes only its generated ABI header and the vendored tree, so
it includes no platform door. Its bitcode leaves nothing undefined, and check 12 of `check_runtime_fragments.py`
holds it there. Its vendored sources are `UNITS`, each under its own
`LIBC_NAMESPACE`: `log2`, `log10` and `log1p` define file-scope tables under one
name, and a name `llvm-link` had to invent (`BIG_COEFFS.9`) is one
`buildProgramRuntimeModule` refuses to bind, because an address-taken constant
table is runtime state owned by `program_runtime.obj`. The pinned tag is
recorded in `third_party/llvm-libc/README.md`; moving it is a phase, not a side
effect of a toolchain upgrade. A second C++ fragment, or one that needs the C++
standard library, is a decision gate.

**A transcendental value the compiler folds comes from `bucle::runtime::libm`,
never from `std::`.** The program computes with `bucle_libm_rt`, so a fold with
the host's `std::sin` or `std::pow` can differ from the run-time value and from
another machine's fold. `bucle_libm` is the fragment's own sources compiled into
the compiler at `x86-64-v3`, because LLVM libc picks its FMA or non-FMA
algorithm at compile time and the two differ in the last bit of `atan` on about
1% of inputs and of `pow` on about 0.07%. Complex folds use
`buchar_complex_rt.c`'s formulas over those functions, not `std::complex`.
Exact operations - `sqrt`, `fabs`, `floor`, `ceil`, `round`, `trunc`, `fmin`,
`fmax` - stay `std::`. The compiler therefore needs an AVX2+FMA host to fold a
transcendental constant. A `bucle_libm` translation unit includes no C++
library header: an inline function it shared with the generic-x86-64 rest of the
compiler would be one ODR definition the linker could take from the v3 copy.

**The backend folds a libm call on constants itself, and only by name.**
`LibmFoldPass` (`src/compiler/backend/llvm/libm_fold.cpp`, `BUCLE/LIBM-FOLD`)
replaces a `bucle_libm_*` call whose arguments are all constants with
`bucle::runtime::libm`'s value, at every pipeline above `-O 0`: emission, JIT
and LTO pre-link. It sees only what reaches it as such a call, which takes two
rules. The entry-point declarations in `bucle_rt_platform.h` are `const`, which
is what lets LLVM merge repeated calls; it cannot infer that itself, because
LLVM libc reads the rounding mode through a volatile. The entry-point
definitions in `bucle_libm_rt.cpp` are `noinline`, because an inlined wrapper
(`exp`, `sinh`) leaves calls to LLVM libc's internals, which carry neither the
claim nor a name the pass knows. A new entry point therefore takes both
attributes and a row in the pass's table. The pass folds nothing on a host
without AVX2 and FMA, leaving the call to the program; the language-level fold
sites that call `bucle::runtime::libm` have no such guard.

**A slice that adds a runtime symbol must touch three hand-maintained places.**
The fragment's `provides` vector in the owning `*_runtime.cpp` - an omission
builds and links cleanly and fails only when a program calls the builtin, as a
JIT `Symbols not found`. The `*_abi.json` description. And
`tests/runtime/runtime_abi_baseline.json`, via
`harvest_runtime_abi.py --write-baseline`. The first two are audited from
source in both directions by `tests/runtime/check_vocabulary_agreement.py`,
which also holds the pairing between a language's mode and delimiter words and
the ordinals the I/O fragments act on - so renumbering either side of any of
those five agreements fails there rather than silently. Its source reader
cannot see a definition a macro produces unless the macro is invoked at file
scope, which is the one gap left to the compiler's own bitcode audit.

**A runtime fragment reaches no language until a surface phase follows it**, so
nothing in the corpus exercises its symbols until then and its own audit is the
whole of its coverage. `BUCLE/DYNLOAD-1` is still the fragment with no caller.

**A program module's runtime copy owns no state.** Above `-O 0` every program
module carries an inlinable copy of the runtime bodies it calls, and the copy
defines nothing the program can tell apart by identity: external functions are
`available_externally`, and every global except a local `unnamed_addr` constant
is declared and owned by `program_runtime.obj`. A runtime global is therefore
bound by name across modules, so a new one needs a stable name - a static that
collides with another fragment's is renamed inside one module and fails the
build rather than splitting state. A cold local helper may be emitted as a
private copy; `check_runtime_ownership.py` accepts that and refuses any copy of
state. `check_runtime_fragments.py`'s program-module check reads `-O 0` objects
for the same reason.

**An allocation result is never stored unchecked.** A kernel with a workspace
tests `bucle_rt_ws_failed` and aborts, returning `ALLOCATION_FAILED` for its
caller to report; everything else takes a checked door from
`bucle_rt_alloc.h`, which traps with a diagnostic naming the operation. A new
allocating kernel picks one of the two - there is no third answer, and a raw
`bucle_rt_alloc` whose result reaches a struct field is a defect the
`expect_alloc_fault` lane will find.

**A numerical fragment states its compile target in
`tests/runtime/check_runtime_fragments.py` or it is not audited at all.** A
fragment's target is invisible to every language harness - same answers, same
goldens, same CRT surface - so deleting one CMake argument halves kernel speed
with every case still passing. The same file pins `-ffp-contract=off` and
`-fwrapv`, which every fragment carries so that C-authored and
IRBuilder-authored arithmetic are the same arithmetic.

**A fragment's loops are decided once, by the clang that compiles it.** When a
fragment is linked, `freezeFragmentLoopDecisions` marks every loop that carries
no decision with `vectorize.width 1`, `interleave.count 1` and
`unroll.runtime.disable`, so the program's middle end, which tunes for the
program CPU, neither re-vectorizes nor re-unrolls it (`BUCLE/OPT-3`). A loop
that should be wider is widened by the fragment's `TARGET`, never by `--cpu`.
A `#pragma clang loop` in fragment source is a decision and is kept, and a full
unroll stays open where inlining makes a trip count constant. The marking is
invisible to every harness, so `check_runtime_fragments.py` check 10 is its
only guard. The SLP vectorizer reads no loop marking and still runs over
fragment code; measured as noise and kept (DG-OPT-4-A). A vector-count growth
in a fragment is not evidence of SLP: switch SLP and partial unrolling off one
at a time before attributing it.

**An emitted name that carries a runtime prefix is not automatically runtime.**
The owner prefix decides only who a symbol would belong to; each description's
`emittedNamePatterns` decides whether it belongs to anyone. Two kinds qualify
for exclusion - generated user code, such as BUBAS's `bubas_fn_<NAME>` for a
`DEF FN`, and a C fragment's own `static` helper, which nothing can bind to.
Both `harvest_runtime_abi.py` and `check_runtime_abi.py` must apply them,
because the harvest is what writes the baseline and an exclusion honoured only
by the reader still commits the name. Do not filter on `internal` linkage
instead: genuine runtime bodies are materialized `internal` too. Whoever adds a
`static` helper carrying its owner's prefix to a fragment will fail
`--check-baseline` and owes a reviewed line in that owner's description. The
`bucle_rt_v1_` rename removes the first kind by construction.

**Two branches that both add a runtime symbol merge the baseline by harvesting
it.** `tests/runtime/runtime_abi_baseline.json` is harvested rather than
authored, so its merge is a re-run of `harvest_runtime_abi.py --write-baseline`
on the merged tree, not a hand resolution.

**A program's blocks come from the program allocator, and nothing names it.**
`bucle_pool_rt.c` serves every allocation a program makes (DG-ARC-UPGRADE-1-B),
but runtime source, IRBuilder definers and core lowering keep calling `malloc`,
`calloc`, `realloc` and `free`: HEAPTRC and `--fault-alloc` are keyed on those
names. `bindProgramAllocator` renames what remains after both regimes have run,
and it must run on every module of a program build and on a standalone emission.
A block that crosses from one allocator to the other is a crash, not a leak - a
pool `free` of a C runtime block reads a header that is not there, and
`BUCLE/ARC-UPGRADE-1`'s counterfactual relink that renamed a module's remaining
calls back to the C runtime, leaving the allocator inlined into it, died with an
access violation. So a new emission path calls the bind and refuses the module
when the bind returns false, which it does when a C name survives outside the
allocator's own bodies (`BUCLE/RUNTIME-16`). Code inside the allocator calls the
C allocator only from its four exported functions, which every pass skips by
name; a helper there that allocates is `BUCLE_RT_INLINE`, or its page
allocations are counted as the program's. A runtime that takes memory from a C
runtime function other than those four - one that returns a buffer for the
caller to free - may not hand it to `free`. Every block the allocator hands out
carries `POOL_STAMP` in its header's second word, and `free` and `realloc` stop
the program with a runtime diagnostic when it is missing. That catches a
foreign block at the call that would corrupt the heap; it does not catch a
double free, because a freed block keeps its stamp. A new path that writes a
block header writes the stamp too. The bind restores what the optimizer
knew of `malloc` by name as attributes, but the memory effects only on a
declaration: the allocator's own body writes its globals, so a definition
carrying `malloc`'s effects is undefined behaviour the optimizer may act on.

**A heap string's bytes may live in its own ARC block.** A `BucleString`'s `data`
points either just past its three fields, inside the block, or at a buffer the
payload owns (DG-ARC-UPGRADE-1-A). Readers cannot tell and need not. Writers
must: construct with `bucle_rt_string_new`, grow with `bucle_rt_string_grow`,
and free with `bucle_rt_string_free_bytes`, all in `bucle_rt_string.h`. A
`realloc` or `free` of `data` written by hand corrupts the heap whenever the
bytes are still inline, and nothing in the harness tells the two layouts apart
until a string grows. A payload built elsewhere - BUCHAR/5-41's stack key view -
owns nothing and is never destroyed, so it needs neither.

## Grammars and the program lexer

**Every reader of a grammar merges its `#lexer` lines before it maps a lexer
specification.** `bucle::syntax::apply_lexer_directives` merges a grammar's
`#lexer` lines over a manifest's `generator.lexer.spec`, and the lines win.
`bucle gen` and the dynamic `lex`, `parse` and `compile` call it, and so does
`bglab`. A new reader that maps `generator.lexer.spec` without it makes the
generated and the interpreting lexers disagree for any grammar that carries a
`#lexer` line, and nothing fails until a source uses the difference
(`CLI/BUCLE-LAB-1`).

**A lexer specification has one reader.** `bucle::parser::lexer_presets_from_spec`
maps the `generator.lexer.spec` shape for `bucle gen`, the dynamic `lex`,
`parse` and `compile`, and `bglab`; an absent key keeps the engine's default
(`LexerSpec`, `DelimiterDef`), and a delimiter token that is not a builtin is
refused. Three readers once mapped it with their own defaults, and
`handleDirectives` and `includeDelims` meant different things to the generated
and the interpreting lexer. A new reader calls the function rather than
mapping the JSON, and a new key is added there once (`BUCLE/LEXER-1`).

**The AST factory has no catch-all.** `bglab` registers generic nodes for the
types its grammar names (`GenericNodeSet`), as an opt-in; a type nobody
registered is still refused, so `bucle parse` keeps refusing a grammar whose
`CREATE` names a node its language does not define.

**Every place a parser runs a snippet announces it first.** The dynamic
`CodeParser` (`runIR`) and a generated parser (`runSnippet`, from the node
table's `site` column) call the `SnippetObserver` with the same `SnippetSite`
before every snippet, including one that only logs; `bglab --ast` names the
snippet that built a node from it. A new execution site in one parser only, or
a site named differently - the file is always `grammar_file_leaf` of the
origin - makes `bucle parse --trace-snippets` differ between the modes, which
the frontend parity run and `tests/harness/check_snippet_trace_parity.py`
catch (`CLI/BUCLE-LAB-4`).

**A grammar's expression levels are stated twice, and the formatter's copy must
agree.** No AST keeps source parentheses, so `fmt` re-creates them from the
ranks, `operatorAssociativity` and operand sides in `<lang>_fmt.json`. A level a
grammar moves, an operator it adds, or a chain it allows or forbids changes
those too, or formatting changes the meaning of a program without failing
anything else; a new node needs a print hook, which `bucle gen` enforces.
`tests/harness/check_fmt_roundtrip.py` compares the reparsed AST of every
repository source after formatting (`BUCLE/FMT-8`).

**A grammar action reads `$` at its own terminal.** `$` is the lexeme of the
token just consumed, so an action block attached after a later terminal reads
that terminal's text, not the identifier. Attach `SETA <field> $` to the `$`
terminal itself, or route it through an `<ident>` subrule that builds the
`IdentifierASTNode` before another terminal is consumed. The same holds for `#`.

## Semantic pipeline

**A map a bridge pass fills crosses two hops.** P1 and P2 in `AGENTS.md` carry
a pre-populated `sem::Context` field across the interpreter reset. A node-keyed
map a bridge pass fills, such as `constValue` or `retainedModuleAsts`, is also
copied from the bridge's result in `run_dynamic_pipeline`
(`src/compiler/sem/execution.cpp`); missing either hop empties it in dynamic
mode only.

**An imported unit is not semantically analysed.** The importer harvests the
unit's symbols, so a fact the ordinary rules would record for a declaration - a
constant's value, an enum ordinal, a routine signature, a composite type's
shape - crosses a `uses` or `import` boundary only if the language's
`ModuleResolutionPass` injects it. PASCALLI's `materialize_const_value` is the
example.

**Semantics has no expected-type channel.** `resolve-types` runs post-order and
`SemOpState` carries no expected type, so a child literal resolves before its
parent's declared type is known. A declared type reaches a bare literal through
a rewrite in the parent's hook - declaration, assignment, return - which fires
with both in hand and needs no JSON change.

## Core types and lowering

**Class K is the widest write set there is.** Core lowering
(`src/compiler/lowering/ops/lower_ops.cpp`) and the neutral type record
(`include/bucle/compiler/sem/type.hpp`) are read by all three languages, so a
change there owes PASCALLI and BUBAS regressions and a full-suite gate, not a
BUCHAR one. A phase adding a `TypeKind` to `isArcOwning` must extend every list
that TAKES ownership, not only the ones that release.

**A string append goes through `impl_lower_string_append`.** It writes the
payload in place only at a reference count of 1, so every borrow of an ARC
`string` that code can write through must retain it. A value or `const`
parameter retains on entry and releases at scope exit (`BUCLE/STR-APPEND-1`).
A new borrowing site that does not retain makes the append visible through that
borrow. A language opts in through `lower_assign`'s `stringAppend` shapes, never
by naming the kernel in `lower.json`.

**An inline aggregate is two sem kinds.** PASCALLI's is `TypeKind::Array`,
BUCHAR's is `TypeKind::StaticArray`, and a core site that asks "is this an
inline aggregate" must name both. `PASCALLI/SEM-FIX-1B` found three that named
only BUCHAR's - whole-aggregate assignment, the hidden-destination return, and
by-address parameter passing - and each failed in silence rather than loudly.

**An inline footprint is asked of `bir_type_inline`, never of `bir_type`.**
`bir_type` decays an `Array` and a `Set` to one scalar; `bir_type_inline`
answers both at full size (`PASCALLI/FIELD-INDEX`), so a record field, an array
element, a copy length and a pointee all agree. A `Set` is the value bitset,
not an ARC collection - that is `HashSet` - and wherever it lives, as a
variable, an element, a field or a pointee, its value is its words' address.

**A narrow integer is 64-bit in flight and its declared width at rest.** Any
site that reads or writes a narrow integer through an address goes through
`impl_load_scalar` / `impl_store_scalar`, never a `load_ty` / `store_ty` of
its 64-bit value type. Such a load reads the neighbour's bytes and such a store
writes past the slot, and the low byte of the result hides both. An operation
whose result is typed narrow reduces it with `reduce_to_type_width`, because a
store is not the only place the value is read (DG-1-68-A).

**The middle end eliminates range checks it cannot prove away** (DG-6-8-A in
`docs/decisions/backend.md`). `registerRangeCheckElimination` in
`src/compiler/backend/llvm/opt_pipeline.cpp` adds IRCE at the peephole
extension point, and must stay registered in any `PassBuilder` that file
builds. It also sets LLVM's process-wide `irce-skip-profitability-checks`;
nothing else in BUCLE parses LLVM's command line, and anything that starts to
must not set that option a second time. It skips the first peephole round of
each pipeline, which in LLVM 22 is the global cleanup before the inliner, and
runs `LICM` and `EarlyCSE` ahead of IRCE in the others, so that a bound read
from an array's header is invariant when IRCE parses the loop (`BUCLE/OPT-5`). An LLVM upgrade must confirm that is still the first round:
otherwise a triangular nest silently keeps its checks again. `t1295` and
`t1296` pass either way, because no test observes optimized IR; look for
`loop_constrainer.loop.clone` in `t1295`'s `factor_inplace` at `-O 2`.

**A program's functions are internal, other than `main`** (DG-OPT-6-A). Step
1 of `bir_to_llvm` makes every defined function internal unless it is `main` or
a unit's export, so a program module defines no external code symbol but
`main`. Something new that must name a program's function from outside its
module - a runtime callback by name, a JIT lookup, an object linked against it
- needs an export set the program module does not have. It must not be met by
making every function external again. That one condition is what lets LLVM
inline a function called once without `--lto`.

**A BIR `alloca` is a slot in the function's frame** (DG-LOWER-4-A).
`bir_to_llvm` creates every constant-size `alloca` in the entry block,
wherever the lowering emitted it, so a temporary created in a loop body is one
slot that every iteration reuses. A lowering that needs fresh memory each
iteration, or a slot that outlives the next iteration's write, cannot get it
from `alloca`. An `alloca` counted by a run-time value stays in place.

**A value cached for the whole frame is defined in the entry block**
(`BUCHAR/1-101`). `C.slots` maps a symbol to one value that every later use in
the frame reuses, so that value must dominate all of them, and only the entry
block does. `impl_materialize_global_slot` therefore places a global's
`Op::GlobalAddr` at `C.allocaInsertIdx` whenever a frame exists. Emitted at the
insertion point, a first read inside an `if` arm or a short-circuit operand
left a read after the merge naming a value its block never defined; the backend
printed `missing SSA value`, substituted `undef`, and the compile still exited
0. A new per-frame cache - in `C.slots` or beside it - hoists the same way.
`C.allocaInsertIdx` indexes the CURRENT frame's entry block, so every site
that opens a frame saves it, sets it to 0 and restores it, as it does
`C.slots`; one that does not hoists into a stale position, past the end of a
short entry block. Both failures are now refused rather than compiled: the BIR
verifier rejects an operand not defined earlier in block order, and
`lowerBIRtoLLVM` returns null when any operand has no value.

**A typed BIR access is tagged by clang's names, and the names are a soundness
contract** (DG-6-5-A). `bir_to_llvm`'s `cTypeAliasName` gives a typed load or
store the alias tag clang gives the matching C type, under clang's root, so
generated code and an inlined fragment share one type system. A tag differing
from clang's by spelling alone is assumed never to alias it, which miscompiles
rather than fails; `check_runtime_fragments.py` check 11 compiles a probe
through the fragment compiler and refuses any drift. A new access type gets a
probe there before it gets a name. Core never decides that an access is typed
or that a pointer is non-null: `Builder::mark_typed_address`,
`Instr::ptrFacts` and `Function::paramFacts` transport a language's claim.

**A diagnostic code belongs to a language, and only a semantic error carries
one** (`BUCLE/DIAG-CODE-1`). `SemDiagnostic::code` is opaque to core, which
prints `error[<code>]:` when it is set and `error:` otherwise; a core call site
never holds a code, and passes a neutral key through `addKeyedDiagnostic` that
each language maps with `registerDiagnosticKeyCode`. Nothing in the compiler
reads `languages/<lang>/diagnostics/<lang>_diagnostics.json`, so
`check_diagnostic_codes.py` is the only thing keeping it equal to the call
sites. A code is assigned together with a case that reaches it, and never
reissued. Lowering errors stay uncoded - under SG1 one reaching a user is a
defect - and `run_pipeline_on_ast` re-parses them at the literal `": error: "`.

**A core message names a type through `spellType`, never through
`Type::name`** (`BUCLE/TYPE-SPELL-1`). The name is the core's key, which a
language need not be able to write; `spellType(sem, type)` applies the speller
the compiling language registered with `registerTypeSpeller` and falls back to
the key, so a language that registers none reads exactly what it read before.
Nothing enforces this: a new core message that writes `->name` for a type
still compiles.

**An AST walk recurses once per list element, so the compiler's stack is a
budget** (DG-3-18-A). A list is a chain of `NEXT` links, so a walk's depth
grows with the element count, and an overflow ends the compiler with no
diagnostic. `bucle_add_compiler_stack` gives `bucle` and every cut CLI 8 MiB;
a 4096-element listing was measured to need 2 MB. A new executable that hosts
the compiler takes the helper, or it compiles at the 1 MB Windows default. A
walk whose frame is large walks a chain in a loop, as the symbolic pass's
rewrite does: at 1.3 KB per element it alone overflowed 1 MB at 770 elements.

**An expression walk leaves a short-circuit operand to its op** (`BUCHAR/1-96`,
DG-1-96-A). Under `shortCircuitLogical` both engines' `collect_post_order` ask
`ops::defer_logical_operand` and skip the right operand of a `bool` `and`, `or`
or `nand`; the binary op lowers it in its own block, inside an ARC frame
drained there. A new walk over expressions makes the same call, or it lowers
the operand twice. A new op that consumes such a node's operands reads the
right one only through `C.deferredLogicalOperands`, because before the op runs
it has no value.

## Harness, goldens and audits

**A heap-balance marker is a claim, and the harness checks it both ways.**
`expect_heap_balance` fails a case that allocates nothing as loudly as one that
leaks, so a phase adding a marker must put it on a case that exercises the
lifetime it means. Which cases those are is a query rather than a judgement:
mark every case in a suite, run it, and each reports itself balanced, leaking,
or allocating nothing. The marker stays opt-in and does not default on;
`BUCLE/HARN-10`'s log records why and carries the corpus-wide measurement.

**A `--deep` divergence is not a parity defect until one mode has been run
twice.** `C.slots` is keyed by `const Symbol*`, so anything that iterates it
follows the addresses the host handed out; `release_scope_slots` sorted to
recover a stable order and sorted on a key that was not total, which made the
same compiler emit different BIR for the same source from one run to the next.
Deep parity reports that as *hardcoded and dynamic deep artifacts differ*,
identically to a real disagreement. Compile hardcoded twice and compare those
before comparing the two modes: an artifact that is unstable says nothing about
parity, and attributing it costs a diagnosis aimed at the wrong pipeline. Two
of the 143 failures `BUCLE/PARITY-1` opened on were this and not parity at all.

**A corpus-wide audit must leave no artifact in the repository root.**
`@save`, `@snapshot` and `@log` resolve a relative `file=` against the
compiler's working directory, and `ai175_snapshot_save_load` names bare
`energy.buex`/`force.buex` because its lines render into the AI guide. A case
that writes relative to its directory carries the harness's `compile_cwd`
marker. So does a case whose program writes a bare name at run time: under
`--execution jit` one process compiles and runs, from the compiler's
directory, while the exe lane runs `main.exe` in its own output directory and
hides the litter. Every corpus audit honours that marker - importing
`COMPILE_CWD_MARKER` rather than restating it - instead of giving every case a
scratch directory: `t485_load_fixture` reads a committed fixture through a
repository-relative path, and moving it would make it one more silent "did not
compile" in the corpus the audit reads. `harvest_runtime_abi.py` owns the
rule as `compile_cwd()`, and `check_program_target.py` imports it; a new corpus
audit imports it too.

**Adding a BUBAS terminal renumbers that language's terminals** and moves the
expected-error goldens that print a raw token id - twenty when last counted.
They are refreshed through
`test.py update bubas compile --case <case> --force` after checking that the
difference is the id and nothing else. The same holds for BUCHAR's grammar
files, which is what class G records.

**BUBAS frontend and compile are checked independently.** A green compile suite
does not imply a green frontend suite.

## Paths and reproducibility

**A binary states its version and never its build path, and neither does a
tracked file.** `tests/runtime/check_reproducible_paths.py` refuses any
occurrence of a root of this machine's own - a worktree, the directory holding
them, the build tree, the user profile - in three places: `--build` over the
build tree and `out/package/`, `--image` over a staged image, and `--tracked`
over every file Git tracks. Run the first after anything that changes how a
runtime fragment is compiled, and the last after writing a document that quotes
a command or a compiler diagnostic. A file that genuinely cannot be edited is
excused by name in `TRACKED_EXCEPTIONS`, with its reason, never by pattern. A
fragment declared through `bucle_add_runtime_fragment` inherits the remedy; one
compiled by some other rule would not. The tree holds no `__DATE__` or
`__TIME__` and must not acquire one - a timestamp defeats the same property by
a route no path scan would notice. The version and commit a binary reports are
fixed when its build tree is configured, so a release build re-runs
`cmake --preset ...` first.

**A vendored binary takes a prefix map.** Anything built from source under this
repository's control is compiled with `-ffile-prefix-map`, or the shipped
binary states the maintainer's directory layout. That covers the provider
scripts and, because they do not go through `bucle_add_runtime_fragment`, the
two provider adapters' own `add_custom_command` compiles: a compile outside
that function states the flag itself or silently opts out. The image audit is
what proves it, and since `BUCLE/REPRO-2` the scan reaches past the image, so a
library staged under `out/package/` for a benchmark lane is scanned too, and a
zip is opened rather than searched as a container.

## Measurement

**Measure interleaved, and say which working-set size.** One pass put the same
two builds at 0.511 s and 0.242 s, moving a ratio from 2.1x to 3.4x purely on
when each run happened; a handle swap worth 1.42x on MINRES at 500000 unknowns
is unmeasurable at 40000, where the working set fits in L3. A figure quoted
without both of those means little.
