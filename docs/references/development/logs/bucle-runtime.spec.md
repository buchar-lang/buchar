<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME - runtime ownership, implementation model, and kernel ABI

Specification for one open campaign. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.
Shared-substrate rationale: `docs/visions.md`, "Shared string representation".

Supersedes `BUCLE/B1`, whose question - keep the runtime LLVM-materialized or
externalize it as a linked library - this campaign answers with neither:
runtime algorithms move to C compiled to embedded bitcode, and nothing extra
ships. `B1` leaves the queue when this entry joins it.

Every file/line reference was read at authoring time. Treat a line number as a
hint and the surrounding function name as the identity.

## What is true today

Four runtime materializers construct LLVM IR by hand:

| File | Lines | Owner |
| --- | --- | --- |
| `languages/buchar/lowering/src/buchar_runtime.cpp` | 5226 | BUCHAR |
| `src/compiler/backend/runtime/llvm_runtime.cpp` | 776 | BUCLE (ARC, CRT wrappers) |
| `languages/pascalli/lowering/src/pascalli_runtime.cpp` | 627 | PASCALLI |
| `languages/bubas/lowering/src/bubas_runtime.cpp` | 532 | BUBAS |

`buchar_runtime.cpp` holds roughly 140 `define*BodyIfNeeded` and `getOrCreate*`
functions across seven domains: strings and print (1-830), element-ARC
witnesses (831-1183), dynarray (1184-2175), list (2176-2809), set (2810-3587),
sparse (3588-4990), and the linear-algebra bitcode bridge plus the master
materializer (4991-5226).

The scaling problem is not the line count. It is that **definition order is
load-bearing and nothing enforces it.** `materializeBucharRuntime` documents the
rule in prose - "from_literal/concat declare `buchar_string_alloc`;
`buchar_string_alloc` (when filled) declares `buchar_strings_init`" - and one
comment records a bug the ordering already nearly caused:

> Power first, division second: the power helper's negative-exponent arm
> *declares* `buchar_complex_div`, and a declaration is what the div definer
> looks for. The reverse order leaves an undefined symbol in any program that
> writes `z ^ -n` without ever writing a complex `/`.

That failure mode is invisible at build time, invisible in most programs, and
surfaces as a link error in one source pattern. Every domain added to the file
deepens the graph.

Five facts about the current runtime are load-bearing for this campaign:

- **The bitcode path already works.** `buchar_linalg_rt.c` (385 lines of C) is
  compiled to bitcode by the build, embedded as a byte array, and linked per
  module by `materializeBucharLinalgRuntime`. Nothing extra ships. This campaign
  generalizes that one-off rather than inventing a mechanism.
- **Runtime state was per-module, by construction.** Until RUNTIME-1,
  `compile_engine.cpp` called `materializeBuiltinRuntime(*llmod)` once per
  module, then demoted every non-exported defined function in a unit to
  `InternalLinkage` to avoid duplicate symbols - the rule recorded as **P5** in
  `AGENTS.md`/`CLAUDE.md`. Each unit therefore carried its own copy of every
  runtime body it touched, including its own ARC type-id caches.
  `makeSharedTypeIdCache` (LinkOnceODR + COMDAT) patched exactly one consequence
  of this - type identity - and nothing else. **P5** now records the replacement
  rule for the hazard RUNTIME-1 closed.
- **JIT symbol resolution is hand-maintained and minimal.**
  `src/compiler/backend/llvm/jit.cpp` defines exactly three symbols by hand
  (`printf`, `scanf`, `snprintf`) and installs no process-symbol generator. Any
  broadening of the runtime's external CRT surface lands here first.
- **BUBAS already tried the native route and abandoned it.**
  `languages/bubas/runtime/bubas_runtime.cpp` is 41 lines of ordinary C++
  defining `bubas_print_number`, `bubas_print_string`, `bubas_print_newline`,
  `bubas_print_tab`, and `bubas_pow` as `extern "C"`. It appears in the
  manifest's `ownership.handwritten.sources` but deliberately **not** in
  `handwrittenBuildFiles`, so it is generated into no CMake list and compiles
  nowhere; all five symbols are today materialized as IR in
  `languages/bubas/lowering/src/bubas_runtime.cpp`. It is the campaign's own
  prehistory, and RUNTIME-2 revives it rather than deleting it.
- **BUBAS's ARC type-id cache silently diverged.** `kBubasStringTypeId` was a
  plain `InternalLinkage` global, not the `LinkOnceODR` + COMDAT that
  `makeSharedTypeIdCache` gives BUCHAR. Nothing caught it because BUBAS has no
  unit or module system, so a BUBAS program is always one module, and the
  divergence would have stayed invisible until the day BUBAS gained modules -
  exactly the class of latent defect RUNTIME-0's inventory exists to surface.
  RUNTIME-1 normalised it and asserts the linkage structurally rather than
  trusting the suite.

## What this campaign is for

Four outcomes, in the order they unblock each other:

1. **Ownership.** One runtime state per final program, not one per module, with
   a versioned C ABI whose boundaries are stated rather than implied.
2. **Scalability.** Runtime algorithms authored in C17 and embedded as
   compiler-matched bitcode, so adding a domain is writing a function rather
   than extending a dependency graph.
3. **Unlocking numerical builtins.** Direct solvers, Cholesky, LU, QR, and
   sparse factorizations. The blocker here is *not* the ability to write C -
   5-8b already proves that - but the absence of a workspace-and-status
   contract for kernels. See RUNTIME-7.
4. **Deployment encapsulation.** The runtime half: one runtime object per
   program, no installed `.lib`, and a CRT surface narrow enough that the
   toolchain phase can swap it.

**Explicitly out of scope**, and belonging to a separate `BUCLE/TOOLCHAIN`
phase: the LLVM-MinGW UCRT sysroot, target-descriptor abstraction, portable CPU
baseline, deterministic linking, the installer, and the optional `/MT` compiler
rebuild. Those are packaging and
licensing work with a different risk profile, and none of this campaign's value
depends on them. The one coupling is discharged inside RUNTIME-2: runtime
fragments reach the CRT only through a platform header, so the toolchain phase
changes one file rather than every fragment.

Also out of scope: the direct solvers themselves. RUNTIME-7 delivers the
contract they need; the kernels are a BUCHAR numerical phase.

## Staging

Eight slices. Sizes are relative effort, not calendar estimates.

### RUNTIME-0 - ABI inventory, naming freeze, audit harness (S)

No behavior change. Everything downstream references this slice, and it is the
measurement that tells you whether a later slice regressed.

- Inventory every runtime symbol and every runtime global across the four
  materializers: name, signature, owner, whether it is ABI (called by generated
  code) or internal, and whether it carries state.
- Author the ABI description as the single source of truth. It must be machine
  readable, because RUNTIME-2 generates C declarations, LLVM declarations, and
  the audit from it: lowering declarations and runtime definitions never
  duplicate signature knowledge.
- Freeze the versioned names `bucle_rt_v1_*`, `pascalli_rt_v1_*`,
  `buchar_rt_v1_*`. Do **not** rename anything yet; carry a mapping from current
  name to target name so the audit runs against today's tree.
- Land the audit test: every declared ABI entry is defined, no unexpected public
  symbol exists, signatures and integer widths match, nothing is C++-mangled.
- Deliverable that pays for itself immediately: the inventory tells you which
  globals are genuinely process-wide state, which is the input RUNTIME-1 needs.

**Status: complete.** The inventory, the four descriptions, the generator and
the audit are landed:
`tests/runtime/harvest_runtime_abi.py` compiles the three compile suites at
`-O 0` and reads the module symbol tables; `tests/runtime/check_runtime_abi.py`
validates the descriptions against that ground truth. 261 symbols are described
across `bucle_abi.json`, `buchar_abi.json`, `pascalli_abi.json` and
`bubas_abi.json`, of which 232 are verified against emitted IR and 29 are
source-only because no case in the corpus emits them. Still outstanding in this
slice: nothing. Adoption of the generated declaration helpers by the
materializers and lowering is deliberately excluded - replacing a hand-built
`FunctionType` at each `getOrInsertFunction` site is conversion work and belongs
with RUNTIME-1 and RUNTIME-2.

RUNTIME-1 committed the baseline this slice left outstanding.
`tests/runtime/runtime_abi_baseline.json` records owner, symbol, and signature -
and nothing corpus-dependent, so a new test case does not churn it -
`harvest_runtime_abi.py --write-baseline` re-records it and `--check-baseline`
compares a fresh harvest against it, turning the audit into a regression
detector whose failures read as a reviewable diff. `check_runtime_abi.py` now
defaults to the committed baseline, so a fresh worktree audits the descriptions
without first spending four minutes on a harvest.

`src/gen/gen_runtime_abi.py` emits, per owner, the C header a fragment source
includes (`<owner>_rt_abi.h`) and the LLVM `FunctionType`/declaration helpers
lowering calls (`<owner>_rt_decls.hpp`), both into the build directory via the
`bucle_runtime_abi` CMake target. `runtime_abi.schema.json` states the contract
and `check_runtime_abi.py` enforces it, so the schema is binding without adding
a `jsonschema` dependency to the test path.

Three findings the inventory produced, each recorded in the owning description:

- **Optimized IR is not valid ground truth.** Runtime bodies are materialized
  `internal` per module, so at `-O 2` dead-argument elimination rewrites their
  signatures per program - `buchar_sparsematrix_finalize` appears with one,
  three and four parameters. At `-O 0` the same corpus yields zero conflicting
  signatures. The harvester enforces `-O 0` and warns if conflicts appear.
- **Ten BUCLE symbols carry no prefix at all**: `write_i64`, `write_f64`,
  `write_bool`, `write_char_i64`, `write_cstr`, `write_fixed_cstr`,
  `write_newline`, `read_i64`, `read_f64`, `read_line`. They occupy the global
  C namespace of every generated program. This is a concrete defect the
  `bucle_rt_v1_` freeze fixes, independent of ABI versioning.
- **A prefix cannot discriminate runtime from generated user code.** BUBAS
  lowers `def fn sq(x)` to `bubas_fn_sq`, so an audit keyed on `bubas_` alone
  would flag every `DEF FN` in every BASIC program. Descriptions therefore
  carry an explicit `emittedNamePatterns` exclusion list, and the versioned
  rename removes the ambiguity by construction.

Twenty-nine symbols across the four owners are reachable from lowering tables
but emitted by no case, and are marked `coverage: untested`. Two patterns
recur: BUCHAR's five print-with-newline variants are superseded by their
`_noeol` twins, and both `buchar_string_concat` and `pascal_string_eq` are
superseded by view-based paths the lowering prefers. Whether those are dead
code or a test gap is for the owning conversion slice to decide.

BUBAS is the smallest complete instance and worth inventorying first, as a
shakedown of the inventory format itself: 21 ABI symbols
(`bubas_print_*`, `bubas_pow`, `bubas_sgn`, `bubas_rnd`/`bubas_rng_init`,
`bubas_chr`/`bubas_code`/`bubas_str_fn`/`bubas_val`, `bubas_string_*`,
`bubas_input_number`/`bubas_read_string`, `bubas_error`) and three distinct
kinds of state in one 532-line file - the `InternalLinkage` type-id cache noted
above, a static input buffer global, and CRT-resident RNG state seeded by
`srand(42)`. Any inventory format that cannot express those three has not yet
described the problem.

### RUNTIME-1 - one runtime module per program (M)

The ownership fix. Deliberately **before** any conversion to C, because it closes
the hazard independently of implementation language and because a C fragment
defines its symbols once by construction, so the two changes would otherwise be
entangled.

- Replace per-module materialization with: lower every module; collect the union
  of runtime symbols that are declared and undefined; materialize once into a
  dedicated runtime module; emit it as `program_runtime.obj`; add it to the link.
- The existing IRBuilder materializers are reused unchanged - they already work
  by filling declared-but-empty functions, so seeding a fresh module with the
  collected declarations and running them is the same operation they perform per
  module today.
- JIT: add the same runtime module to the JIT domain. `executeInMemory` already
  takes a module vector, so this is one more entry, not a new path.
- **Retire P5.** The unit `InternalLinkage` demotion in `compile_engine.cpp`
  exists only because units carry duplicate runtime definitions; once they carry
  none, it is dead and its removal is part of the slice. P5 is a documented
  parity rule, so `AGENTS.md` and `CLAUDE.md` change together, and
  `python tests/docs/validate_agent_docs.py` runs after.
- Tests: allocate a string, list, dynarray, and set in a unit and release in the
  main program, and the reverse; nested collections across the boundary; several
  ARC types registered in different source-order permutations; the same cases
  under AOT and JIT; an assertion that exactly one ARC registry exists.
- **BUBAS is the cheapest check that the invariant holds and the cheapest place
  to get it wrong unnoticed.** It has no module system, so it cannot exhibit the
  cross-unit hazard and its 18 compile cases will stay green whatever this slice
  does to it - which is precisely how `kBubasStringTypeId` came to diverge in the
  first place. Assert the invariant structurally here (one runtime module, one
  type-id cache, one registry) rather than trusting the suite, and normalise that
  global onto the shared pattern while the inventory is fresh.

**Status: complete.** `ProgramRuntimeRequirements` in
`src/compiler/backend/runtime/runtime_module.cpp` collects, per program module,
every undefined non-intrinsic function declaration as a context-independent
description, and `buildProgramRuntimeModule` declares that union into a fresh
module, runs `materializeBuiltinRuntime` over it, promotes any body a
materializer gave local linkage, and drops the requirements nothing answered.
`finalize_program_runtime` in `compile_engine.cpp` emits it as
`program_runtime.obj` on the link line or pushes it into the JIT module vector.

Requirements are collected by name and structural signature rather than by
consulting the ABI descriptions, so the mechanism does not depend on a
description being exhaustive; a seeded declaration no materializer fills is
simply unreferenced and erased before emission.

**Scope of the runtime module, resolved during implementation.** DG-RT-A settles
the program build but says nothing about a standalone emission, which has no
link step. The rule adopted: a program build - `--emit exe`, `bucle run`,
in-memory - materializes no runtime into its own modules; a unit never
materializes one even standalone, because a unit is never a program; and a
standalone non-unit emission still does, so it stays independently linkable and
remains the artifact `harvest_runtime_abi.py` reads as ABI ground truth. The
consequence is that every `expected.ll` golden is unchanged by this slice and
runtime materialization stays under golden observation, at the cost of
`main.obj` from `--emit obj` differing from the `main.obj` inside an
`--emit exe` build.

**The DG-RT-A cost, measured.** On a representative numerical program - repeated
24x24 dense matrix products, `local/playground/buchar/rt1_bench_numeric.bu` -
the object boundary costs nothing measurable: -1.7% on the best of seven runs,
+1.3% on the median. LTO on the program link is therefore not taken. On a
deliberate worst case whose loop body is a single collection-runtime call -
dynarray element addressing, `list.append`, and `list` indexing over 9000
iterations, `local/playground/buchar/rt1_bench.bu` - it costs +55% on the best
of nine runs. Both programs emit byte-identical IR under the pre-change and
post-change compilers, so the delta is the object boundary and nothing else.
The pre-change build is exactly the fully-inlined upper bound LTO would
approach, so that 55% is also the ceiling on what LTO could recover, and it
constrains RUNTIME-6 rather than this slice.

### RUNTIME-2 - the fragment mechanism (M/L)

The scalability unlock. Generalizes the 5-8b one-off into a mechanism any
language can use.

- A fragment is a C source file plus a declared set of provided ABI symbols. A
  registry maps fragment name to embedded bitcode and its symbol set.
- One CMake helper declares a fragment (source to `.bc` to embedded header),
  replacing the hand-written 5-8b block. Deriving `clang` from `CMAKE_C_COMPILER`
  stays as it is - `clang-cl` cannot `-emit-llvm`.
- Requirement collection: after RUNTIME-1's union of undefined runtime symbols is
  known, link only the fragments that provide them; internalize everything not in
  the ABI set; let global DCE take the rest.
- **The platform header.** Fragments call the CRT only through one BUCLE-owned
  header of thin wrappers. This is what keeps `BUCLE/TOOLCHAIN` cheap, and it is
  the same discipline BUCHAR/1-18 adopted for its I/O runtime (DG-1-18-F).
- **JIT symbol resolution is the sharp risk in this slice.** `jit.cpp` defines
  three symbols and installs no process-symbol generator; C fragments will
  reference a materially larger CRT surface. Add a process-symbol generator,
  keep the explicit host mappings for the Windows stdio thunks that need them,
  and land a test that enumerates every fragment's undefined externals and
  proves each resolves under JIT. Do this early in the slice, not at the end.
Two acceptance proofs, both no-behavior-change, chosen because they exercise
different paths:

- Migrate `buchar_linalg_rt.c` onto the mechanism. It already exists and is
  covered, so a green suite means the mechanism is faithful for a **kernel**
  fragment - code generated code calls with raw buffers.
- Revive `languages/bubas/runtime/bubas_runtime.cpp`: translate its five
  functions to C17, add them to `handwrittenBuildFiles` as a fragment, and
  delete their IRBuilder definers. This proves the mechanism for a **language
  runtime** fragment, and it proves the case that every later slice depends on -
  a program whose runtime module is assembled from a fragment *and* from
  IRBuilder definers at the same time, since BUBAS's other sixteen symbols stay
  materialized until RUNTIME-3B. Mixed-source assembly is the normal state of
  this campaign for its whole duration, so prove it at forty lines rather than
  discovering it at five thousand.

**Status: complete.** `bucle::runtime::RuntimeFragment` in
`include/bucle/compiler/backend/runtime/runtime_fragment.hpp` is one C
translation unit's embedded bitcode plus the ABI symbols it declares it
provides; `linkRequiredRuntimeFragments` links a fragment into a module only
when that module has declared one of those symbols and left it empty - the same
condition every IRBuilder definer uses, which is what makes a fragment and a
definer interchangeable to the module that needs the symbol. It is called from
`materializeBuiltinRuntime`, so the program's single runtime module and a
standalone non-unit emission reach it by one path and neither acquires a special
case. `bucle_add_runtime_fragment` in `CMakeLists.txt` is the whole build
contract (source to `.bc` to embedded header, one shared output directory), and
`src/gen/embed_bitcode.py` is the 5-8b embedder with the namespace as a
parameter.

**Internalization is keyed on requirement, not on the ABI set.** The slice
statement says "internalize everything not in the ABI set; let global DCE take
the rest". Implemented literally that keeps every kernel of a linked fragment
external, so the 24 kernels a program does not call survive into
`program_runtime.obj` instead of being dropped. The rule adopted is the stricter
one the old `materializeBucharLinalgRuntime` already applied: a provided symbol
the module actually declared stays external, every other symbol the link brought
in is internalized, and the ordinary optimizer pipeline removes what is
unreachable. No DCE pass is added at `-O 0`, because emitted `-O 0` IR is the
runtime ABI audit's ground truth and dropping symbols there would move the
baseline for no gain. The one visible consequence in a standalone emission is
that a *used* kernel is now `external` where it used to be `internal`, which is
what every other runtime body in a standalone module already was.

**The platform header pins the CRT surface by declaring it.**
`src/compiler/backend/runtime/fragments/bucle_rt_platform.h` declares `malloc`,
`free`, `memset`, `pow` and `printf` itself rather than including `<stdio.h>`
and friends. That is not tidiness: on the MSVC target `<stdio.h>` does not
declare `printf`, it defines it as an inline over `__stdio_common_vfprintf`
through `__acrt_iob_func`, so including it would silently widen the emitted
surface past what the IRBuilder materializers emit and past what `jit.cpp`
resolves by hand. The wrappers are `always_inline` for a second reason worth
recording: HEAPTRC's redirect pass is keyed on the called function's name, so an
out-of-line wrapper would make a fragment's allocations invisible to `--heaptrc`
while looking correct.

Two compile flags follow from the same rule. `-fno-builtin-printf` and
`-fno-builtin-pow` stop clang rewriting `printf` into `putchar` and `pow` into
the `llvm.pow` intrinsic, both of which were measured, not guessed.
`-fno-builtin` wholesale was rejected on measurement too: it also stops `memset`
being recognized, which costs the dense kernels their vectorization.

**JIT symbol resolution, and what the check actually proves.** `jit.cpp` gains
`DynamicLibrarySearchGenerator::GetForCurrentProcess`, keeping the three
hand-defined Windows stdio thunks, which still win because a JITDylib's own
definitions are found before its generators run. Measured with the generator
disabled and the compiler rebuilt: the BUBAS suite still passes 15/15 under
`--execution jit`, because the object linking layer's memory manager already
falls back to an in-process search while it links. So the generator is not a
repair - it states the policy instead of inheriting it from an object-layer
default, and unlike that fallback it answers a bare `lookup`, which is what
makes the enumeration checkable at all. With it disabled, `bucle run
--check-runtime-fragments` reports 5 of 6 externals unresolved; with it, 6 of 6.

`bucle run --check-runtime-fragments` enumerates every registered fragment's
undefined externals and resolves each through exactly the symbol setup
`executeInMemory` installs. It lives on the existing `run` command rather than
in its own binary because the fragment registry is populated by the language
composition adapters, so any separate executable would have to link every
provider and LLVM a second time. It has to run inside the compiler at all
because on Windows `printf` is not an exported symbol of anything, so no
out-of-process approximation gives the right answer.
`tests/runtime/check_runtime_fragments.py` drives it and adds the import-side
half the campaign's validation list asks for: `program_runtime.obj` carries the
whole of a program's runtime, so its undefined symbols are what the runtime
requires of the CRT, and a fragment that quietly widens that surface arrives as
a new name against a stated allowlist.

**Both acceptance proofs landed.** The linear-algebra kernels moved onto the
mechanism with their emitted IR unchanged - identical defined-function set,
identical CRT surface (`malloc`, `free`, plus the `memcpy`/`memset` the backend
synthesizes), only attribute-index noise in the diff. The BUBAS print and `pow`
runtime is now `languages/bubas/runtime/bubas_rt.c`, a real fragment, and its
five IRBuilder definers are deleted, so a BUBAS program's runtime module is
assembled from a fragment and from sixteen IRBuilder-materialized symbols at
once - the mixed state every later slice lives in.

**The revived file's behaviour had drifted from the emitted runtime's**, which
is worth recording because it is the failure mode of a file nothing compiles.
`bubas_runtime.cpp` took a `const char*` in `print_string` where lowering has
always passed a `BubasString` payload, and tracked a 14-column tab zone where
the emitted runtime has always printed one tab. The emitted behaviour is
authoritative - converting a runtime is not the place to change what a program
prints - and `bubas_abi.json` is corrected to describe it: `print_string` takes
`handle:BubasString`, `print_tab` carries no state. Neither correction changes a
signature, so the ABI baseline is untouched; LLVM's opaque pointers are why the
harvest could not have caught the first one.

**One deviation from the slice statement, and its reason.** The kernel fragment
does not include its generated `buchar_rt_abi.h`, so DG-RT-C's "a fragment
cannot define a symbol with a signature the compiler does not expect" holds for
the BUBAS fragment and not for the kernels. The descriptions spell every kernel
buffer `ptr`, because LLVM pointers are opaque and the descriptions were
harvested from emitted IR, so the generated prototypes say `void*` where the
kernels take `double*` and `const bu_i64*` - incompatible declarations in C, not
merely coarser ones. Giving the description a typed and const-qualified pointer
spelling touches the schema, the generator, the audit and all four descriptions,
and belongs with RUNTIME-7, which owns the kernel ABI contract. Recorded in
`docs/todo.md` as a constraint on that slice.

The BUBAS fragment source is not listed in `languages/bubas/manifest.json`.
`handwrittenBuildFiles` is the provider adapter's C++ source list, so a `.c`
compiled to bitcode cannot go there without being compiled into the compiler
itself; `buchar_linalg_rt.c` set the precedent of a fragment source living
outside the manifest, and the fragment's build wiring is in `CMakeLists.txt`
beside the BUCHAR one, where a hand edit is not lost to the next regeneration of
`<lang>_init.cmake`. The orphaned file's now-stale manifest entry is removed.

### RUNTIME-3A - PASCALLI pilot (M)

- Convert `pascalli_runtime.cpp` (627 lines) to C fragments; retain IRBuilder
  only for program-specific glue.
- PASCALLI is the right pilot on both counts: it is a small real runtime, and
  its harness observes sem, BIR, LLVM, and stdout, so a regression surfaces
  loudly rather than silently. BUBAS is slightly smaller but its cases compare
  stdout only, which makes it a poor place to learn what conversion breaks.
- PASCALLI also has units, so it is where the RUNTIME-1 invariant meets a real
  cross-module string lifecycle rather than a synthetic test.
- Gate: PASCALLI deep parity plus AOT/JIT equivalence, and a distribution check
  that no runtime library is searched or installed.

**Status: complete.** `pascalli_runtime.cpp` fell from 627 lines to 96: three C
translation units under `languages/pascalli/runtime/` now define all twenty-five
symbols the file used to materialize, and what is left is fragment registration
plus the call into the core, name-parameterized fixed-string runtime, which is a
Tier-B facility shared with BUCHAR rather than a PASCALLI algorithm and belongs
to RUNTIME-4/5.

**Three fragments for three clusters**, per DG-RT-B at its stated granularity.
`pascalli_string_rt.c` is the whole PascalString closure - alloc reaches
strings_init, which publishes the descriptor that names arc_destructor, and
from_literal, concat and copy all reach alloc - and cutting inside it would
reintroduce exactly the ordering fragility this campaign removes.
`pascalli_math_rt.c` holds the six scalar builtins, which share no state and
call nothing, merged because they are one builtin-table group whose combined
residue in a program that calls one of them is five three-instruction functions.
`pascalli_set_rt.c` is the set bitset alone, so a program that uses sets and no
strings links one small fragment.

**A fragment that allocates needs the ARC object model in C**, which existed
only as C++ (`llvm_runtime_helpers.hpp`) and as documentation
(`include/bucle/runtime/arc.hpp`). `bucle_rt_arc.h` joins `bucle_rt_platform.h`
in `src/compiler/backend/runtime/fragments/`: BUCLE owns ARC, so a language
fragment includes the layout rather than restating it, and RUNTIME-3B, 5 and 6
each convert a runtime that allocates. It is the one part of the runtime ABI the
description cannot generate - `runtime_abi.schema.json` describes functions and
globals, not aggregate layouts - so extending the schema is the same
generator/audit change RUNTIME-7 already owns for typed kernel pointers, and
until then the header states the layout once and names its two authorities.

**The pilot found a defect in the mechanism, which is what a pilot is for.**
Clang stamps every function it compiles with the flags and the subtarget it was
compiled under, and both stamps make a fragment body un-inlinable into the
generated code that calls it - so a fragment and an IRBuilder definer were *not*
interchangeable after all. The `no-builtin-*` attributes are what actually
blocked it: the inliner refuses a callee whose `TargetLibraryInfo` differs from
the caller's, and nothing an IRBuilder definer generates disables a builtin, so
every fragment function was `cost=never: conflicting attributes` at every call
site. `nobuiltin` on the call sites cost more still - it also stops constant
folding, so `pascal_round(3.7)` emitted a runtime `round` call where the
IRBuilder body folded to 4. `linkRequiredRuntimeFragments` now strips both,
along with `target-cpu`/`tune-cpu`/`target-features`, from everything the link
touched. This does not weaken `-fno-builtin-*`: that flag pins what the
*bitcode* references, which is what `--check-runtime-fragments` enumerates and
what `jit.cpp` must resolve, and its work is finished once the bitcode is
embedded. After the link the body is an ordinary module function under the
ordinary optimizer, where every IRBuilder-emitted `printf` and `pow` call has
always been. The defect was invisible in RUNTIME-2 because the kernels never
wanted inlining, the BUBAS print runtime is not hot, and PASCALLI is the only
harness that compares LLVM IR - which is the reason the slice statement chose it.

**The check for JIT resolution had to learn that an external is not
automatically the host's problem.** The string fragment calls `bucle_arc_alloc`
and three siblings, which no fragment provides and no process exports: they are
filled by the IRBuilder ARC definers into the same runtime module the fragment
was linked into. `collectRuntimeFragmentSurface` now partitions the union of
every fragment's externals by asking the mechanism rather than a maintained
list - the externals are declared into a probe module,
`materializeBuiltinRuntime` runs over it, and whatever acquired a body is
runtime-supplied. Eleven of eleven host-supplied externals resolve under the JIT;
the four runtime-supplied ones are reported and not looked up.

**Two conversions depart from the emitted IR, both deliberately.**
`pascal_string_insert`'s IRBuilder body called `realloc` unconditionally and then
*selected* between the returned pointer and the original, keeping the original
when the buffer was already large enough - a use-after-free whenever `realloc`
moves the block, with the discarded new pointer leaked and the `memmove` writing
through the dangling old one. The guard is the condition the body already
computes, so the C version restores the body's own intent; no test observes the
difference, which is why converting the domain is where it surfaces. And
`pascal_trunc` drops its CRT `trunc` call, because the conversion it already
performed truncates toward zero on its own and the call did no work - narrowing
the CRT surface by one name without changing a result, including the
out-of-range inputs, which are poison either way. `pascal_sqrt` moves to
`__builtin_sqrt` per the platform header's stated policy, identical in value and
differing only in `errno`, which PASCALLI never reads. Everything else is
faithful, including where the emitted body is looser than a fresh implementation
would be: `Copy` and `Delete` still compute a negative offset for a 1-based
position below 1.

**Two description defects, corrected rather than papered over.**
`kPascalStringTypeId` was described as `linkonce_odr+comdat` and has always been
emitted `internal`; RUNTIME-1 made the registry per program, so `internal` is now
the right linkage and the description follows the source. And `write_cstr` was a
BUCLE-owned unprefixed name that PASCALLI alone emits and defines, taking a
`PascalString` handle rather than the C string the description claimed - the same
drift RUNTIME-2 found in the BUBAS print runtime. Its description moves to
`pascalli_abi.json` and `harvest_runtime_abi.py` carries it as the one
unprefixed PASCALLI symbol; the `bucle_rt_v1_` rename removes the exception by
construction.

**What the conversion costs, measured.** Linking one cluster brings the whole
closure, so five symbols that RUNTIME-0 marked `coverage: untested` are now
emitted (`string_free`, `copy_heap`, `eq`, `ref_capacity`,
`ref_length_address`) and 87 of 96 `expected.ll` goldens gain
`bucle_arc_retain`/`release`/`alloc`, which those five declare before being
internalized. At `-O 2` the cluster's unused members are dropped; the three ARC
functions are external and survive. The gain is that five signatures are now
checked against emitted IR instead of read off the source; the cost is a few
hundred bytes of unreferenced runtime per program. A targeted erase of
link-introduced unreferenced symbols would recover it and is worth reconsidering
in RUNTIME-6, where a cluster is ten times larger.

### RUNTIME-3B - BUBAS completion (S)

Finishes what RUNTIME-2 started, with the pilot's lessons already paid for.

- Convert the remaining sixteen BUBAS symbols: the ARC string chain
  (`bubas_string_alloc`, `from_cstr`, `concat`, `cmp`, `arc_destructor`,
  `strings_init`), the BASIC scalar surface (`bubas_chr`, `bubas_code`,
  `bubas_str_fn`, `bubas_val`, `bubas_sgn`, `bubas_rnd`, `bubas_rng_init`),
  input (`bubas_input_number`, `bubas_read_string`) and `bubas_error`.
- The static input buffer and the RNG seed move into the fragment as ordinary C
  file-scope state. Note the JIT consequence and record it: `srand`/`rand` are
  CRT-process state, so under `bucle run` a BUBAS program shares the compiler
  process's RNG. The fixed seed makes that unobservable today; it stops being
  unobservable the moment a seed becomes settable, which is a BUBAS language
  decision, not this campaign's.
- After this slice `bubas_runtime.cpp` (the lowering materializer) should retain
  only genuine program-specific glue, and the orphaned native file has become
  the real runtime rather than dead weight in the manifest.
- Cheap and low-risk by construction, which makes it the campaign's schedule
  shock absorber - see Timing.

**Status: complete.** Twenty-one symbols and roughly 400 lines of IRBuilder
became two C translation units under `languages/bubas/runtime/`, and
`bubas_runtime.cpp` is now fragment registration and nothing else - BUBAS has no
shared Tier-B facility to call into, so unlike PASCALLI it registers no language
materializer at all and `materializeBuiltinRuntime` simply finds no `bubas`
callback to run. BUBAS is the first language whose runtime is entirely C.

**Two fragments, and the boundary is the payload layout.**
`bubas_string_rt.c` is every symbol that reads or writes a `BubasString`, so the
layout has exactly one C spelling; `bubas_rt.c` is the scalar surface, which
touches no payload and is what a BUBAS program with no strings links alone. That
moved `bubas_print_string` out of the RUNTIME-2 fragment and into the string
one - it takes a payload and reads its `data` field - which is what ends the
duplicated `struct BubasString` that RUNTIME-2 recorded as the cost of a half
conversion. `bubas_input_number` went the other way, into the scalar fragment:
it reads into a stack slot and knows nothing about strings, so the input surface
is split between the two fragments along the same layout boundary as everything
else.

**The platform header absorbed the widening, which is what it is for.** BUBAS
reaches materially more CRT than PASCALLI did - `scanf`, `snprintf`, `atof`,
`strcmp`, `strlen`, `rand`, `srand` and `exit` - and every one of them is now
declared once in `bucle_rt_platform.h` behind a wrapper, so `BUCLE/TOOLCHAIN`
still changes one file. One of them could not be a wrapper: `scanf` takes its
field width *inside* the format string, where a `size_t capacity` parameter
cannot reach, so `BUCLE_RT_READ_WORD(buffer, max_chars)` is a macro. Every
caller's buffer is a fixed-size array, so the width is a literal at every call
site anyway, and the CRT surface stays pinned to one symbol exactly as a wrapper
would pin it. The audit confirms the result: the two fragments' externals are
exactly the declared names and nothing else, and all 19 host-supplied externals
across five fragments resolve under the JIT.

**The type-id cache changed linkage, and the audit changed with it.** RUNTIME-1
asserted `LinkOnceODR + COMDAT` on `kBubasStringTypeId` because the IRBuilder
definers materialized a copy per module and the COMDAT fold was what collapsed
them onto one registry slot. A file-scope `static` in C is `internal`, and since
RUNTIME-1 gave the program one runtime module that is now the correct answer -
the same one `kPascalStringTypeId` reached in RUNTIME-3A.
`check_runtime_ownership.py` asserts `internal` instead, and what it protects has
changed with it: not the folding of duplicates, but that the cache never
acquires external linkage.

**Three description defects, corrected rather than papered over**, continuing
what RUNTIME-2 and RUNTIME-3A found in the same file. `input_number` was
described as sharing a static input buffer with `read_string` and never has -
the emitted body allocas its destination, and the buffer is `read_string`'s
alone - so its state class moves from `module` to `crt` and the `stateNotes`
paragraph is rewritten around the one buffer that exists. `print_tab` was
classed `none` while printing through stdio, where `print_newline` beside it was
already `crt`. And `string_arc_destructor` was described as impossible to
internalize because the descriptor takes its address, which the emitted IR
contradicts in every module; the same sentence is still in `pascalli_abi.json`,
where RUNTIME-3A left it, and is a one-line correction for whichever slice
touches that file next.

**What the conversion costs, measured.** Every BUBAS program declares
`bubas_rng_init`, so every BUBAS program links the scalar cluster whole: `sgn`,
`rnd`, `pow`, `input_number` and `error` reach emitted IR whether called or not,
and `error` drags `exit` and `input_number` drags `scanf` into the `-O 0`
declaration set of a program that does neither. At `-O 2` the unused members are
dropped. The gain is that `bubas_sgn` and `bubas_string_cmp` - the two symbols
RUNTIME-0 marked `coverage: untested`, reachable from the lowering tables but
called by no case - now have signatures checked against emitted IR instead of
read off a materializer, which is the whole of the baseline diff: two added
lines and nothing removed.

**Faithfulness.** Every conversion reproduces the emitted body, including where
it is looser than a fresh implementation would be. `RND` still scales `rand()`
by 2^-31 rather than by `RAND_MAX + 1`, so on a CRT whose `RAND_MAX` is 32767
the result is confined to `[0, 2^-16)`; neither reader checks its conversion
count, so a failed `INPUT` still yields whatever the destination held; `CHR$`
still wraps a code outside 0..255 rather than rejecting it. Each is a BUBAS
language decision and none is a conversion's to make. The one departure is
shape, not behaviour: `bubas_error` writes its message in three calls where the
emitted body used one `printf` with an embedded conversion, because the platform
door offers text and integer printing rather than a format string. The bytes
reaching stdout are the same.

Confirmed rather than assumed: `--heaptrc` reports byte-identical allocation and
free counts on eight BUBAS programs against a compiler rebuilt from the
pre-change sources, and the BUBAS suite passes under the JIT, where `srand`/
`rand` are the compiler process's own.

### RUNTIME-4 - BUCLE shared substrate (S/M)

The item `docs/visions.md` already specifies as the B1 follow-through, now
actionable.

- Extract `BucleString { i64 len, i64 cap, i8* data }` and the fixed-string core
  algorithms into a BUCLE fragment.
- PASCALLI and BUCHAR drop their private struct definitions and reference the
  shared getter, while each **keeps** its own ARC type descriptor, destructor,
  and public symbol names: a PASCALLI string and a BUCHAR string remain distinct
  ARC types even with identical payloads.
- The motivation is documentation, not performance - a named shared protocol
  stops a future language inventing an incompatible layout.

**Status: complete.** Both halves landed, and the second one is where the
slice earns its keep.

**The layout half.** `BucleString { i64 len, i64 cap, i8* data }` is stated
twice and nowhere else: `fragments/bucle_rt_string.h` for a C fragment, beside
`bucle_rt_arc.h`, and `getBucleStringStructTy` in `llvm_runtime_helpers.hpp` for
a language whose string runtime is still IRBuilder. The same header states the
fixed-string layout `{ i32 len, [N x i8] data }`, which core had been spelling
as an offset-4 GEP. `struct PascalString` and `getBucharStringStructTy` are
gone. Each language keeps its own ARC type descriptor, destructor and type
identity: the descriptors are field-for-field identical today and nothing
observes the difference - `bucle_arc_type_id` and its two siblings are called by
no language, no harness and no `--heaptrc` path, and a program is
single-language, so two string type ids never share a registry - but the
descriptor's `copy`, `trace` and `repr` slots are language policy, and the first
language to fill one would find a shared descriptor unable to serve both.

**The algorithm half, which the slice statement asked for and the first attempt
deferred.** `fixed_string_runtime.cpp` - 445 lines of IRBuilder implementing
fifteen algorithms that were already BUCLE's, parameterized by nineteen names so
each language could call them by its own - is deleted. The algorithms are
`fragments/bucle_string_rt.c` under BUCLE names, matching the live `bucle_arc_*`
convention rather than the deferred `bucle_rt_v1_` freeze. Under **LA2** those
ops move from Tier B to Tier A: they were Tier B only because their names were
parameters, and Tier A is generic logic *and* runtime vocabulary.

**The nineteen-name table became a five-symbol protocol.** BUCLE declares
`bucle_string_arc_{data,length,length_address,capacity,from_bytes}` in the
generated `bucle_rt_abi.h`; the owning language defines them. A language now
implements five small adapters and inherits fifteen algorithms, instead of
supplying a name for each one through lowering JSON that core threads through
`lower_ops`, the dynamic interpreter and the generated emitter. 62 name slots
left the two `lower.json` files - 41 from PASCALLI, 21 from BUCHAR - and what
stayed is genuine language policy, `pascal_string_copy` being 1-based and so on.
PASCALLI now registers no language materializer at all, the shape BUBAS reached
in RUNTIME-3B.

**Ownership followed the code.** `bucle_abi.json` went from describing none of
BUCLE's own string algorithms to describing all twenty; `pascalli_abi.json` fell
39 to 21 and `buchar_abi.json` 183 to 164. The emitted baseline fell from 242
symbols to **224**: eighteen fewer runtime symbols per corpus, because two
copies of one algorithm set collapsed into one. That number is the whole
argument for the slice.

**Two defects in the fragment mechanism, both latent and both exposed by being
the first BUCLE-owned fragment.**

`linkRequiredRuntimeFragments` was not idempotent. `materializeBuiltinRuntime`
links, runs the language materializers, then links again; before this slice no
fragment was reachable in both passes. Now BUCLE's string fragment declares the
adapter protocol that a language fragment defines, so a language fragment linked
in pass one for one of its own symbols is re-reached in pass two for an adapter.
Re-linking duplicates everything, because the first link internalized whatever
the module had not asked for and an internal definition cannot be overridden -
the second copy lands beside it as `name.NN`. The guard is content-based: a
fragment is linked whole, so one of its symbols already carrying a body means it
has been linked. A metadata record was tried first and rejected: it put a
`!bucle.runtime.fragments` node into all 96 PASCALLI `expected.ll` goldens, which
is a large permanent cost for bookkeeping.

Internalization ran too early. Internal linkage does not participate in linking,
so a symbol internalized by one fragment's link is invisible to the next
fragment linked - the reference survives to `lld` as an undefined symbol. The
fix states the fact rather than ordering the registry, which would make
registration order load-bearing: the union of what every registered fragment
leaves undefined is derived from the registry itself and exempted from
internalization while linking runs, and
`releaseRuntimeFragmentLinkageExemption` gives the exemption back at the end of
`materializeBuiltinRuntime`, so an adapter nothing references is internalized and
dropped exactly as any unused cluster member is. Without that release the five
adapters appeared in every program that has no string at all, which the deep
goldens caught immediately.

**What it cost, measured.** Ten PASCALLI goldens changed - five `expected.bir`
and five `expected.ll`, the fixed-string cases - and no other golden in any
language moved. `--heaptrc` allocation and free counts are unchanged: the pure
ARC case `string_functions` is identical call-for-call, and `fixed_string_basic`
gains one out-of-line function body, `bucle_string_arc_from_bytes`, whose two
`malloc` sites are the adapter's own inlined copy of the allocation chain rather
than a new dynamic allocation. The adapter cannot fold into
`pascal_string_from_literal` because both are external ABI symbols.

### RUNTIME-5 - BUCHAR scalar, string, and ARC knot (L)

- Convert print, numeric formatting, casts, `input`, quantity formatting,
  complex helpers, and the string/ARC chain **as one slice**. These are one
  declarer-before-definer dependency knot; splitting them keeps the ordering
  fragility alive across the seam, which is the defect this campaign exists to
  remove.
- Roughly 1200 lines of IRBuilder become C.
- Watch `input`: it carries the fixed 4096-byte truncation that BUCHAR/1-18's
  successor phase intends to replace. Convert the behavior faithfully here and
  change it there; a silent fix would move a golden under another phase's feet.

**Status: complete.** `buchar_runtime.cpp` fell from 5172 lines to 3982, and
what left it was the whole scalar and string surface: 42 symbols across the two
domains the description already grouped as this slice's, now three C translation
units under `languages/buchar/runtime/` totalling 686 lines. What is left in the
file is the collections runtime and the element-ARC witnesses, plus fragment
registration.

**Three fragments, cut on two boundaries.** `buchar_string_rt.c` is every symbol
that reads or writes a `BucharString` payload - the alloc/init/destructor
closure, `from_literal`, `concat`, `eq`, `length`, `hash`, the two `byte_at`
readers, `reserve`/`ref_insert`/`ref_delete`, both string prints, both
`int()`/`float()` parses, both `str()` renderings, `format_quantity`, `input`,
and the five `bucle_string_arc_*` adapters - so the layout has one C spelling,
which is the boundary BUBAS drew in RUNTIME-3B. `buchar_complex_rt.c` is
`print_complex_noeol`, `complex_div` and `complex_pow_int`: a closure of its own,
and the one DG-RT-B's finest granularity pays for visibly: a program that only
prints a complex used to carry the ARC string chain, the registry, `malloc`,
`free` and `memcpy` into its `-O 2` module, and now carries none of them. The
imported DLL set is unchanged either way - the CRT startup pulls
`api-ms-win-crt-heap` whether the program allocates or not - so the measurement
that shows it is the emitted module, not the import table.
`buchar_rt.c` is the rest of the scalar surface, which knows no payload.

**The knot the slice statement names is gone rather than reordered.**
`materializeBucharRuntime` opened with two paragraphs of ordering prose - that
`from_literal`/`concat` declare `alloc`, that a filled `alloc` declares
`strings_init`, that a filled `strings_init` builds the descriptor naming
`arc_destructor`, and separately that `input()` must be materialized before every
other string helper for the same reason - plus the comment recording that
`complex_pow_int` had to precede `complex_div` or `z ^ -n` left an undefined
symbol. All of it is deleted. A translation unit has no declarer-before-definer
rule, which is the whole argument the campaign makes.

**The description now generates the fragment's own prototypes**, which is what
DG-RT-C asked for and RUNTIME-2 could not deliver for the kernels. The string and
scalar entries carried RUNTIME-0's opaque-harvest spellings, and four of them
were wrong in a way only a C compiler would catch: `string_from_literal` took a
`handle:BucharString` where it has always taken a byte run, `string_eq`'s second
parameter was a plain pointer where it is a handle, `string_reserve` returned a
handle where it returns a byte pointer, and `string_ref_insert`/`ref_delete` took
a handle where the lowering passes the `(data, length_address, capacity)` triple
it has already computed. Every parameter in both domains is now named and typed,
and the fragments include the generated header, so a fifth such drift is a build
error. The collection domains still spell every pointer beyond the receiver as
`ptr`; that refinement belongs with RUNTIME-6's conversion.

**Seven doors were added to the platform header**, and one CRT name with them.
`print_u64` and `print_f64_g_signed` are the formats BUCHAR reports lengths and
imaginary parts in; `format_i64` joins `format_f64_g`; `abs_f64` is
`__builtin_fabs`, which is what the optimizer already turned an emitted `fabs`
call into; `BUCLE_RT_READ_LINE` is `input`'s scan set, a macro for the reason
`READ_WORD` is one; `skip_char` consumes the newline the scan set leaves; and
`parse_i64` is the integer half of the parse pair. `strtoll` behind it is the
one new CRT entry point. `strtod` left in
exchange: `cast_to_f64` reaches `atof` now, which is the same call with the end
pointer discarded, so the audit's allowlist is one name shorter rather than one
longer.

**What the conversion costs, measured.** The emitted baseline rose from 224
symbols to **233**, and the nine are exactly the ones RUNTIME-0 marked
`coverage: untested` in these two domains - the five print-with-newline variants,
`string_concat`, `fixed_string_byte_at`, `abs_i64` and `trunc_to_i64`. They are
emitted because a fragment is linked whole, and the gain is the same one
RUNTIME-3A and 3B recorded: nine signatures are now checked against emitted IR
instead of read off a materializer. No signature changed and nothing left the
baseline. At `-O 2` the linker drops every one of them, and the residue is
tighter than before the slice: `t24_cast_builtins` links a `program_runtime.obj`
carrying five runtime functions plus the ARC chain, with `string_from_literal`,
`strings_init` and `string_alloc` inlined away entirely.

Three symbols changed linkage, and the mechanism rather than a decision chose
it: the fragment link internalizes a provided symbol the module did not declare
and leaves the rest external, so `string_hash`,
`collection_convert_length_error` and `narrow_cast_range_error` - each named by
generated code - are external where their IRBuilder definers forced
`InternalLinkage`, while `string_alloc` and `hash_bytes`, which no generated
code names, stay internal. `kBucharStringTypeId` became a file-scope `static`
and so `internal`, the answer `kPascalStringTypeId` reached in RUNTIME-3A and
`kBubasStringTypeId` in RUNTIME-3B; `check_runtime_ownership.py` asserts it,
its BUBAS-specific check generalized to a table the remaining five collection
caches join as RUNTIME-6 converts them.

**Faithfulness, and the two places the shape changed without the bytes
changing.** `input` still truncates at 4095 characters and reports nothing, which
is BUCHAR/1-18's successor phase to change and not a conversion's. Where the
IRBuilder body used one `printf` with an embedded format, the platform door
offers text and numbers, so `print_quantity` is four calls and
`print_complex_noeol` is three - the shape `bubas_error` took in RUNTIME-3B, and
the bytes reaching stdout are the same. `format_quantity` spells its own
truncation at 127 bytes rather than inheriting `snprintf`'s, for the same reason.
`abs_i64` computes on the unsigned reading, which is what reproduces
`sub i64 0, INT64_MIN` exactly instead of being undefined behaviour in C.
`--heaptrc` allocation and free counts are byte-identical over twelve programs
against a compiler rebuilt from the pre-change sources, including the two
pre-existing leaks it reports.

### RUNTIME-6 - BUCHAR collections (L)

- dynarray, list, set, and sparse container algorithms to C - roughly 2800 lines.
- Element-ARC value witnesses stay IRBuilder where they are per-type,
  program-specific glue. It is the same boundary 5-8b already respects.

**Status: complete.** `buchar_runtime.cpp` fell from 3979 lines to 401, and the
runtime algorithm is gone from it entirely: what remains is the element-ARC
layer and fragment registration. The 3578 lines that left are 89 symbols across
five domains, now two C translation units under `languages/buchar/runtime/`
totalling 1448 lines.

**Two fragments, and the cut is not the one the domain table suggests.**
`buchar_collections_rt.c` is dynarray, list and set together, because they are
one ABI cluster rather than three. The tie is a genuine cycle in the call graph
rather than a family resemblance: `buchar_dynarray_mark_list` installs the
witness that deep-clones a list element and so names `buchar_list_clone`,
`buchar_list_mark_dynarray` names `buchar_dynarray_clone` back, and
`buchar_set_mark_list` with `buchar_list_mark_set` closes the third side. A
`list[dynarray[T]]` and a `dynarray[list[T]]` are both ordinary BUCHAR types, so
no cut through that cycle leaves independently linkable pieces.

`buchar_sparse_rt.c` is the COO/CSR pair, and it is the cut that pays. A sparse
element is numeric by semantic rule, so neither payload carries an element
descriptor, neither needs a witness, and nothing in the file reaches the
collection cycle or is reached from it; its only outward calls are the three
error reporters already in `buchar_rt.c`. Measured: `t622_sparsematrix_finalize`
emits 43 defined functions at `-O 0` where `t244_dynarray_basic` emits 127 - a
program that assembles a stiffness matrix links no hash table and no ARC string
chain to do it.

**The markers went with the layouts, not with the witnesses.** That is
RUNTIME-5's boundary applied again: a marker writes the container's `elemDesc`
field and must know the payload, while a witness only ever sees an element slot.
So the fourteen `*_mark_*` entry points are in the collection fragment and the
four fixed witnesses, the three guarded dispatchers and the two count loops stay
IRBuilder, which is what the slice statement asks for. The consequence is the
mixed assembly the mechanism exists for,
running in the ordinary direction for the first time at this size: the fragment
*declares* nine element-ARC symbols and calls them, and
`materializeBucharRuntime` fills them after the link.

**The fixpoint loop is gone with the bodies it governed.**
`materializeBucharRuntime` ran its whole collection batch up to eight times,
because the definers referenced each other on demand across layers - a
`list[dynarray[...]]` marker pulled in the dynarray clone, which pulled in the
whole dynarray sub-runtime, none of which the program constructed directly - so
a single ordered pass could leave a late-declared body unfilled. What replaces
it is six calls in call order, and no ordering rule to state: no dispatcher
names a witness by symbol (it calls through the pointer the container carries)
and every clone a witness does name is defined by the fragment linked ahead of
it. RUNTIME-5 deleted the declarer-before-definer prose; this deletes the loop
that prose had already been generalized into.

**The description now generates the collection prototypes**, which is the
refinement `buchar_abi.json`'s own note deferred to this slice, and it exposed
drifts the C compiler catches and a comment would not: `dynarray_addr1/2/3` were
described as *returning* a `BucharDynArray` handle where they have always
returned an element address, `set_slot_key` likewise, `sparsematrix_adopt`'s
first parameter was a matrix handle where all three of its buffers are raw,
`sparsematrix_finalize`'s first parameter was a matrix handle where it is the
COO array being converted, and `list_extend` and `list_eq_with` took an opaque
pointer where they take a list. `buchar_dynarray_addr4` joins the inventory
outright: it has been emitted since 5-3, and RUNTIME-0 harvested only the three
arities the corpus reached. Every parameter in all five domains is named and
typed now, and the two `set` markers RUNTIME-0 filed under `elem-arc` moved to
the domain they belong to.

**One CRT door was added, and it was already on the allowlist.**
`bucle_rt_alloc_zeroed` is `calloc`, which every collection runtime reaches for
a committed dynarray, a set's bucket table and a CSR row-offset vector.
`check_runtime_fragments.py` already permitted the name - the IRBuilder definers
emitted it - so the allowlist is unchanged in content and only moves the name
from the materializer group to the platform-header group. The door matters for
two reasons beyond tidiness: the emitted call still reads `calloc`, which is the
name HEAPTRC's redirect pass is keyed on, and an alloc-then-zero pair would have
moved a large zero-filled block off the allocator's freshly-mapped pages.

**What the conversion costs, measured against a compiler rebuilt from the
pre-change sources.**

| program | `-O 0` defined fns | `-O 2` runtime obj | `-O 2` exe bytes |
| --- | --- | --- | --- |
| `t01_hello_int` | 19 -> 19 | 3 -> 3 | 9728 -> 9728 |
| `t244_dynarray_basic` | 31 -> 127 | 16 -> 22 | 10752 -> 11264 |
| `t253_list_insert_remove` | 35 -> 127 | 18 -> 23 | 11776 -> 11776 |
| `t308_set_string_key` | 62 -> 128 | 29 -> 29 | 12288 -> 12288 |
| `t622_sparsematrix_finalize` | 34 -> 43 | 21 -> 27 | 12800 -> 12800 |

The emitted ABI baseline rose from **233 symbols to 242**, and the nine are
exactly the ones RUNTIME-0 could not reach: eight carried `provenance: source`
because nothing emitted them - `dynarray_append`, `dynarray_capacity`,
`dynarray_resize`, `dynarray_eq_with`, `dynarray_hash_with`,
`sparsearray_clone`, `set_mark_dynarray`, `set_mark_witness` - and the ninth is
`dynarray_addr4`. All nine now have their signature checked against emitted IR
rather than described from the source, and their descriptions say `ir`. No
signature changed and nothing left the baseline.

**The `-O 0` cost is the largest this campaign has paid, and it is the argument
against recovering it.** A collection program emits four times the runtime IR it
used to, because a fragment is linked whole and the collection cluster is 68
symbols; a dynarray program additionally links the whole `BucharString` closure,
because `buchar_list_remove_str` compares content with `buchar_string_eq` and
that one edge crosses to the string fragment. RUNTIME-2 declined a DCE pass at
`-O 0` "for no gain", and `docs/todo.md` recorded that this slice owns the
question at the largest scale left. The answer is to decline it again, for a
reason the earlier slices could only state in the abstract: the `-O 0` IR is the
runtime ABI audit's ground truth, so a targeted erase of link-introduced
unreferenced symbols would delete precisely the nine signatures the same link
brought under audit. The two goals are one mechanism read from opposite ends,
and the `-O 2` column is why the trade favours the audit: nothing ships. The
linker drops the cluster, and the residue is a handful of string literals from
the platform door's text-and-numbers decomposition plus, in a POD dynarray
program, `buchar_string_eq` and `bucle_arc_retain` surviving as unreferenced
external definitions - the effect RUNTIME-3A already recorded and priced at a
few hundred bytes.

**A latent hazard in the mechanism surfaced, and the audit is where.** The
element-ARC definers give their bodies `InternalLinkage`, and local symbols do
not participate in linking: a fragment linked *after* them, carrying
declarations of the same names, makes LLVM rename the body to `name.NN` and
leaves the module with a fresh undefined external. No compilation reaches that
ordering - a fragment is linked in the first pass whenever a program needs any
of it, and would fail loudly at link time if it were not - but
`--check-runtime-fragments` builds a probe module that deliberately declares
nothing a program declares, so the collection fragment was selected by the
second pass and nine runtime-supplied symbols read as host-supplied. The fix is
in the probe rather than in the linker: it asks for every *provided* symbol as
well, so every registered fragment is required and linked in the first pass, and
the classification is then made with the whole mechanism present. 21 of 21 host
externals resolve under the JIT.

**Faithfulness, and the two places the shape changed without the bytes
changing.** `buchar_dynarray_commit` still frees the old buffer without
releasing the ARC elements in it, `buchar_dynarray_resize` still neither retains
what it keeps nor releases what it drops, both `list` pops still move ownership
to the out-parameter without balancing it, and `buchar_set_remove` still never
shrinks: each is a BUCHAR language decision recorded against its own phase and
none is a conversion's. The two `oob` reporters are five platform-door calls
where the IRBuilder body was one `printf` with an embedded format, which is the
shape `bubas_error` took in RUNTIME-3B and the same bytes on stdout. And
`buchar_sparsematrix_finalize`'s insertion sort and merge step are
short-circuited where the emitted IR computed both operands before combining
them - which in the sort's case meant loading one element *before* the start of
the column buffer on every row beginning at index zero. The value was discarded
either way, so no program could observe it; in C it would be undefined behaviour
rather than a harmless load, and a conversion does not get to leave that in.

`--heaptrc` allocation and free counts are byte-identical over sixteen
collection programs against the pre-change compiler, including the one
pre-existing leak `t283_list_string_element` reports (`allocs=10, frees=8`).
That is the evidence that matters most here: the ARC element balance - copy-in
on insert, release on remove, retain-survivors-then-release-all in
`resize_nd` - is the highest-risk part of this conversion, and it is unchanged.

### RUNTIME-7 - numerical kernel ABI (M)

The slice that actually unlocks direct solvers, and the reason this campaign is
worth more than a refactor.

Writing a Cholesky in C is already possible. What is missing is the contract
around it, and today's kernels show the gap precisely:
`buchar_linalg_spadd_f64` and `buchar_linalg_spmm_f64` allocate their own output
buffers with `malloc`, hand them back through out-parameters, and return a bare
`int` where 0 means failure - with no way to distinguish an allocation failure
from a numerical one. A factorization must distinguish "out of memory" from
"singular at column k" from "not positive definite at column k", and a Krylov
method must distinguish convergence from breakdown from iteration-limit.

This slice delivers:

- **A workspace ownership convention.** Who allocates scratch, who frees it, and
  how a kernel-allocated buffer is wrapped by ARC on return. The existing sparse
  kernels' informal convention is re-expressed onto it rather than left as
  precedent by accident.
- **A structured status channel.** A kernel returns a status carrying a category
  and a position (column, row, iteration), and lowering maps it to a located
  BUCHAR diagnostic or trap. Without this, every new factorization invents its
  own convention and numerical failure has nowhere to go.
- **Reporting policy.** Which statuses trap and which are recoverable. This
  connects to `DG-5-D` (keyword arguments / options records), which remains open
  and governs how tolerances and pivoting thresholds are eventually spelled - so
  RUNTIME-7 pins the *runtime* contract and leaves the *surface* to that gate.

Note that the existing Krylov solvers - CG, BiCGSTAB, GMRES, Jacobi - are
written in BUCHAR itself in `languages/buchar/stdlib/sparse.bu`, composed from
`spmv`/`dot`/`axpy`. That is the right home for anything expressible over
existing kernels, and it stays. Direct factorizations are the opposite case:
pivoting, permutation vectors, elimination trees, and fill-in management want
native code and a real status channel.

**Staging, and what the review of BUCHAR/7-2A added to it.** Reviewing the
solver family against the kernels it stands on turned up two classes of gap the
three bullets above do not cover, both measured rather than argued. First, the
kernel boundary is the one place in BUCHAR that writes a whole buffer without a
bounds check: a destination shorter than its source is written past its end with
no diagnostic, and `.resize()` defeats the only static check there is. Second,
the contract stops at linear algebra - the seventeen elementary functions bypass
the fragment mechanism entirely and are emitted as bare libm calls into the
user's own module, ordinary integer division by zero is undefined behaviour, and
generated code and fragment code disagree about floating-point contraction. Ten
slices:

- **7-A - typed, const-qualified, aliasing-classified kernel pointers.** The
  constraint `docs/todo.md` already recorded against this slice, and a
  performance feature rather than hygiene: without `restrict` clang emits a
  runtime overlap check and raises the vectorization threshold. Resolves
  DG-RT-F.
- **7-B - the extent contract.** Every destination-taking kernel carries the
  destination extent, and lowering compares it. Resolves DG-RT-H.
- **7-C - the status struct and the reporting policy** (DG-RT-D), including
  retiring `spadd`/`spmm`'s bare `int`.
- **7-D - the non-finite contract.** `buchar_linalg_norm_f64` answers `0.0` for
  an all-NaN vector, because its running-maximum test never fires on a NaN and
  the `scale == 0.0` arm then reads as "all zero"; combined with a `_clear` that
  multiplies by zero, every solver in the family reports `ns_success` on a NaN
  answer. Adds `fill_into` and `copy_into` so zeroing and copying stop being
  spelled as arithmetic.
- **7-E - the workspace ownership convention.** Measured: this buys nothing for
  Krylov throughput. It exists so a factorization can ask for its elimination
  tree and numeric workspace without owning an allocation policy, and so a
  failed factorization is atomic.
- **7-F - strided kernels and view operands.** Landed. The largest measured item
  in the numerical stack: the element-by-element basis-row copying GMRES(30) did
  is gone rather than made cheaper, because `dot` and `axpy` now read the basis
  row where it lies. Every rank-1 kernel carries an element stride beside each
  buffer, and a rank-1 `view` - already a strided descriptor - is an operand and
  a destination everywhere a `vector` is. 4.19x on GMRES(30) at n=2000, same
  answer, contiguous path unchanged. Adds `divide_into`, without which the two
  loops that normalise a basis vector could not become kernel calls without
  trading the solver's arithmetic for speed.
- **7-G - fused and reduction kernels, and an O(1) handle swap.** Landed, in
  two of the three halves it was staged with. `axpby_into` makes `d = r + beta*d`
  and `r = b - Ax` one pass each, at no new symbol, being the kernel the `+` and
  `-` operators already reach; `sum`, `minimum` and `maximum` join `dot` and
  `norm`; and `swap` exchanges two ARC handles, which removes five whole-vector
  copies per MINRES iteration rather than the three the staging counted. 1.42x
  on MINRES at 500000 unknowns, where the working set does not fit in cache -
  and nothing measurable at 40000, where it does.

  **The elementwise map family is handed to 7-I.** It has no caller in the
  corpus, and `bucle_rt_platform.h` has no `exp`, `ln` or trig door, so its
  members would have been whatever arithmetic alone can reach - which is exactly
  the claim below that 7-I "is what makes 7-G's elementwise half meaningful",
  taken seriously rather than worked around.
- **7-H - the SIMD baseline for numerical fragments.** Landed, at one CMake
  argument. `bucle_add_runtime_fragment` takes a `TARGET`, `buchar_linalg_rt.c`
  passes `x86-64-v3`, and nothing else changes: the source has no intrinsic and
  no ISA assumption, and the target attributes are still stripped at the link, so
  the backend keeps the host CPU rather than being capped at the named
  architecture. What the flag buys is the width clang's own vectorizer chooses
  while compiling the fragment - `<4 x double>` instead of `<2 x double>` - which
  is the one thing nothing downstream can recover. 1.79x on `axpy` in cache,
  1.57x on a 300x300 `matmul`, and nothing out of cache, where the loop is
  memory-bound. Resolves DG-RT-G.
- **7-I - the elementary-function ABI.** Landed, and DG-RT-I amended on the way
  in. The gate approved a BUCHAR fragment; the survey that implemented it found
  the same defect in BUBAS, whose `ABS ACS ASN ATN COS EXP INT LN SIN SQR TAN`
  lower to bare libm names in the user's module exactly as BUCHAR's seventeen
  builtins do. So the eighteen shared leaves - the seventeen plus `pow`, which
  the `^` operator emits from core and which nothing had counted - are one BUCLE
  fragment both languages name, rather than a fragment per language. The import
  audit now reads the program's OWN module, which is the object every earlier
  check looked past and the reason the gap survived six slices.
- **7-J - the arithmetic and floating-point contract.** Landed, and the last
  slice of the campaign. DG-RT-J's zero-divisor split is built - semantics
  rejects a divisor it can prove, a compare-and-branch catches the rest - and
  the three questions 7-D and 7-G handed forward are settled, each by removing a
  divergence rather than choosing a side to live with. Every fragment compiles
  at `-ffp-contract=off` and `-fwrapv`, so C-authored and IRBuilder-authored
  arithmetic are the same arithmetic; `min`/`max` propagate a NaN as the
  reductions do; and `!=` on reals is unordered, so it is the negation of `==`
  and `x != x` is the NaN test. One defect fell out of the survey: `A / s` on a
  collection was `A * (1/s)`, which cost the reals their last bits and the
  integers everything.

- **7-K - the elementwise map family.** Landed, on DG-RT-K option (a). Fifteen
  `<fn>_into(v, ref d)` builtins over sixteen kernels, and the membership rule
  is stated once rather than enumerated: unary, real to real, and already a
  `bucle_math_*` leaf 7-I made owned. The measurement the gate said nobody had
  taken is now taken, and it splits the family in two - `sqrt` and `abs`
  vectorize to `llvm.sqrt.v4f64` and `llvm.fabs.v4f64` and are worth 7.0x in
  cache and 2.2x out of it, while a transcendental is within noise of the
  language's own loop. `floor` and `ceil` could join the first group and
  deliberately do not; see the finding below.

7-A and 7-B change every kernel signature and land together as one ABI revision,
so the baseline is re-recorded once. 7-K re-records it a second time, moving it
from 277 symbols to 293.

## Timing

**The window is now, and it closes.**

All four ongoing BUCHAR phases are gate-blocked on decisions only the maintainer
can make: `1-3D` behind `DG-1-3-C`; `1-16` behind `DG-1-16-A/B/C`; `1-17` behind
`DG-1-17-A/C`; `1-18` behind `DG-1-18-B/C`. None of those gates touches runtime
ownership or the implementation model, so RUNTIME-0 through RUNTIME-2 can run
without waiting on any of them and without competing for the same files.

That matters because of what those phases will otherwise write:

| Phase | Runtime footprint if it lands before RUNTIME-2 |
| --- | --- |
| `1-17` assoc | a hash table mirroring `set` - roughly 700 lines of new IRBuilder |
| `1-3D` complex | complex `abs`/`sqrt`/`exp`/trig, directly into the knot RUNTIME-5 must untangle |
| `1-16` variant | tagged-union copy/drop witnesses |
| `1-18` I/O | already decided as a C fragment; smallest collision of the four |

Landing RUNTIME-0..2 first converts that from work-then-rewrite into
write-once. `1-17` alone justifies the ordering.

**Recommended sequence** with the two agent worktrees:

1. **Now.** One worktree runs RUNTIME-0, then RUNTIME-1, then RUNTIME-2. The
   other runs `1-18Z` (harness working directory - no runtime contact at all)
   and any gate-free preparation.
2. **After RUNTIME-2.** `1-3D`, `1-16`, `1-17`, and `1-18A` author their runtime
   in C from day one, as fragments. This is where the campaign repays itself.
3. **In parallel with BUCHAR language phases.** RUNTIME-3A, RUNTIME-3B, and
   RUNTIME-4 touch the PASCALLI, BUBAS, and BUCLE trees, so none of them
   competes with BUCHAR feature work for files or for review attention.
4. **Not in parallel.** RUNTIME-5 and RUNTIME-6 rewrite `buchar_runtime.cpp`
   wholesale and collide directly with `1-3D`, `1-16`, and `1-17`. Schedule them
   in a gap after those land, never alongside.
5. **Before any direct-solver phase.** RUNTIME-7, any time after RUNTIME-2.

**BUBAS was the schedule's shock absorber, and has been spent.** `docs/todo.md`
carries no open BUBAS phase - the section is a heading and a note - and the only
queued item that touches BUBAS at all is `PASCALLI/L11`, which extends parser
recovery and never reaches the runtime. RUNTIME-3B therefore had zero collision
risk with anything in the queue and could be pulled forward or pushed back
freely to fill a gap. RUNTIME-4 is the remaining slice with that property.

**Consequence for BUCHAR/1-18.** `DG-1-18-G` chose the 5-8b one-off embedding
specifically because the fragment mechanism did not exist. If RUNTIME-2 lands
before `1-18A` implements, that gate should be revisited - 1-18 would use the
mechanism directly and skip its own later migration. `DG-1-18-D` (no
runtime-globals in the I/O runtime) stays regardless: RUNTIME-1 makes it less
load-bearing, but a stateless runtime is still the right design.

Also update the 1-18 constraint "Do not pre-empt BUCLE/B1", which this campaign
resolves.

## Resolved - DG-RT-K: one `<fn>_into` per member, and the family is fifteen

Approved as option (a), 2026-08-23, and implemented as `RUNTIME-7K`.

The gate's four options differed on how much surface to buy for a family with
no measured caller, and its own closing sentence was the decisive one: "(a)
through (c) all assume the answer without it." So the first thing 7-K did was
take the measurement, and it does not support one answer for the whole family.

**What the family is.** Fifteen members, fixed by a rule rather than a list, so
a later slice extends it by satisfying the rule instead of by arguing about
taste: **unary, real to real, and already a `bucle_math_*` leaf**. That admits
`sqrt abs floor ceil sin cos tan asin acos atan exp ln log10 expm1 log1p` and
excludes exactly five of the eighteen leaves - `pow`, `fmin` and `fmax` are
binary, `round` and `trunc` land in an int and have no real destination. The
gate estimated "roughly thirteen"; the rule says fifteen, and the two members
the estimate dropped (`floor`, `ceil`) have no principle separating them from
`abs`.

**Sixteen kernels for fifteen builtins**, and the extra one is where 7-K departs
from the gate's "`f64` only". That restriction is argued from transcendentals,
and `abs` is the member the argument does not reach: the scalar `abs` returns
`arg0`, so declining an int vector would make `abs_into` the one member whose
whole-vector form is narrower than its per-element form. `buchar_linalg_abs_i64`
exists for that reason and nothing else does.

**What the measurement says**, interleaved, three passes each, on the same
machine and in the same session:

| Member | Working set | Kernel | Language loop | Ratio |
| --- | --- | --- | --- | --- |
| `sqrt_into` | 40000 (in cache) | 0.19 s | 1.34 s | **7.0x** |
| `sqrt_into` | 4000000 (out of cache) | 0.57 s | 1.24 s | **2.2x** |
| `exp_into` | 40000 (in cache) | 13.4 s | 13.7 s | within noise |

The gap is not the loop overhead the gate assumed it would be. Each body calls a
`bucle_rt_*` door rather than the `bucle_math_*` symbol - "share the door", the
mechanism `bucle_math_rt.c`'s own header states and `pascal_sqrt` already uses -
and a door is `always_inline`, so `sqrt` becomes an instruction inside the loop
and then vectorizes at the fragment's `x86-64-v3` target: the emitted bitcode is
`llvm.sqrt.v4f64` over `<4 x double>`. The language's own
`for i in range(n): d[i] = sqrt(v[i]);` cannot reach that at any optimization
level, because since RUNTIME-1 the scalar builtin's leaf lives in
`program_runtime.obj` and is a call across an object boundary.

`exp_into` is the honest half of option (d)'s objection and it stands unchanged:
a transcendental is one CRT call per element on both sides, there is no vector
math library here, and 7-J's `-ffp-contract=off` is not fast-math. Option (c)
would have bought the whole measured gain for four symbols. It was declined for
the reason (a) was preferred in the first place - a family whose membership is a
measurement is a family that argues about every future addition, and the eleven
transcendental members cost one macro line each.

**One finding, deliberately not fixed here.** `floor` and `ceil` are algebraic
and would vectorize to `vroundpd` exactly as `sqrt` does, and they do not,
because 7-I added `-fno-builtin-floor` and `-fno-builtin-ceil` to the fragment
build so that emitted bitcode NAMES its CRT dependency instead of hiding it
behind an intrinsic. That is what makes the CRT-surface audit readable and what
`jit.cpp` resolves by hand. Reversing it inside 7-K would trade an ownership
property the campaign spent a slice establishing for two vectorized loops
nothing in the corpus calls. Whoever wants those two loops owns the audit
question with them.

**What the surface inherits, and what it adds.** Structurally the family is
`copy_into` - a rank-1 vector or `view` source, a `ref` rank-1 destination, the
length taken from the source and required of the destination by lowering
(DG-RT-H), a stride per buffer (7-F), and no `restrict`, `sqrt_into(v, ref v)`
being a legal call. What it adds is an element rule, and that is why the family
is typed in the semantic hook rather than left to the generic collection
compatibility check: the destination's element type is a *different type* from
the source's for `sqrt`.

| Class | Members | Element rule |
| --- | --- | --- |
| halving | `sqrt` | destination dimension is the source's to the power 1/2, matching the scalar sugar `sqrt(q) = q^(1/2)` |
| preserving | `abs`, `floor`, `ceil` | destination dimension equals the source's |
| dimensionless | the eleven transcendentals | both element types must carry no dimension - BUCHAR-DIM6 applied per vector |

The preserving row is a **departure from the scalar `floor` and `ceil`**, whose
declared return type is `float` and which therefore drop a dimension silently.
A typed destination cannot express that drop. Preserving is the answer that
agrees with what the reader wrote, and the scalar side is recorded as a finding
rather than changed under a runtime phase.

**Where the family is named.** `isMapIntoBuiltin` in
`include/bucle/compiler/sem/builtin.hpp` is the membership authority and the
enumerators are contiguous so that it can be. Both consumers reach the whole
family through it and then index their own single-purpose table - the semantic
hook's carries the diagnostic spelling and the three dimension classes, the
lowering table's carries the kernel stem and nothing else - so the two are not
copies of one another and neither can silently disagree about who is a member.

## Resolved - DG-RT-C: the ABI description generates both sides

Approved. The description is the single source of truth for a runtime symbol's
signature, and it **generates** both consumers:

- the C header that fragment sources include, so a fragment cannot define a
  symbol with a signature the compiler does not expect;
- the LLVM declaration helpers that lowering calls, replacing the hand-built
  `FunctionType` at each `getOrInsertFunction` site.

A CI audit then compares the emitted module's symbols against the description.
Generating only the C side and validating the LLVM side was rejected: it leaves
two hand-written copies of every signature and demotes a preventable class of
defect to a detectable one. Validate-only was rejected for the same reason,
more strongly.

The description is partitioned by owner, one file per language plus one for
BUCLE, each living in its owner's tree:

```text
src/compiler/backend/runtime/bucle_abi.json
languages/buchar/runtime/buchar_abi.json
languages/pascalli/runtime/pascalli_abi.json
languages/bubas/runtime/bubas_abi.json
```

A single central description was rejected because it would put language symbol
names into a core-owned file, which is the LA1 pressure the repository
consistently refuses; extending each `manifest.json` was rejected because that
file describes file ownership and would acquire an unrelated second concern.
The audit unions the four.

## Resolved - DG-RT-A: one runtime object for the whole program

Approved. RUNTIME-1 emits a single `program_runtime.obj` carrying the runtime
definitions for every language present in the program, and the link line stays
two-part. One object per language was rejected as multiplying artifacts without
strengthening the invariant; merging the runtime into the main module before
code generation was rejected as a larger change to the emission path than the
invariant requires.

**The accepted cost, recorded for RUNTIME-1 rather than re-argued.** Runtime
bodies are materialized `internal` in each module today, so LLVM inlines them,
specializes them, and strips their dead arguments per program - measurably so:
`buchar_sparsematrix_finalize` appears at `-O 2` with one, three and four
parameters across the corpus. Moving the definitions into a separate object
makes them external calls across an object boundary and gives that up. For a
language whose workload is numerical, RUNTIME-1 should therefore measure the
effect on a representative program and, if it matters, recover it with LTO on
the program link rather than by reopening the packaging decision. Nothing about
this cost is hypothetical, and nothing about it changes the invariant.

## Resolved - DG-RT-A revisited: inlinable copies by default, LTO behind `--lto`

`BUCLE/RUNTIME-14` measured the condition this gate left open. The numerical
workload stays unaffected by the object boundary, but a loop whose body is one
element access is not: list indexing ran 2.26x slower and dynarray access 1.32x
slower than the fully inlined build, and a unit exporting a list accessor lost
1.71x. The condition is met, and the recovery is split in two.

**Option B, the default.** Every optimized program module carries an inlinable
copy of the runtime bodies it calls; external functions in the copy are
`available_externally` and runtime state is declared, so `program_runtime.obj`
remains the only definition of both. It recovers exactly the measured
object-boundary cost in `bucle compile` and `bucle run` alike and leaves the
link line untouched. LTO on the program link, the recovery this gate named, was
not made the default because it changes the emission contract, and its extra
reach - inlining a unit's own functions, and making program-wide values private
- is better offered than imposed.

**Option A, `--lto[=thin|full]`.** Five gates settled its shape:

- **DG-RT14-A** - `bucle run --lto` merges the program's modules into one before
  optimizing, so an in-memory run sees the same whole program an `--lto`
  executable does. Rejecting the flag was the alternative; it would have let the
  two commands optimize one program differently.
- **DG-RT14-B** - `--lto[=thin|full]`, bare `--lto` meaning ThinLTO, on `bucle
  compile` and `bucle run` only, following `--cpu`. ThinLTO won list and dynarray
  indexing and both unit workloads, full LTO the collection mixes and `append`;
  ThinLTO also links in parallel.
- **DG-RT14-C** - `--lto` is rejected together with `--heaptrc`, `--heaptrc-trace`
  and `--fault-alloc`: link-time optimization may delete an allocation it proves
  unused, which moves the counts those regimes are read against.
- **DG-RT14-D** - verification is a harness `--lto` lane over the compile suites'
  existing goldens plus `check_program_target.py --lto`, read against the same
  import allowlist and instruction baseline, so any instruction LTO introduces is
  a reviewable diff. A separate LTO baseline was the rejected alternative.
- **DG-RT14-E** - `--write-baseline` audits the corpus as the default build and
  as both LTO modes and records the union, so one command writes the one file
  and no order of partial recordings leaves it describing only some builds.

## Resolved - DG-RT-E: the ABI generator is a build-time step

Approved. `src/gen/gen_runtime_abi.py` runs from CMake, mirroring
`src/gen/embed_templates.py` and the linear-algebra `embed_bitcode.py` step, and
writes its headers into the build directory.

A `src/gen/` emitter driven by `bucle gen` was rejected on a concrete
mismatch rather than on cost: `bucle gen` requires `--language` and every
product it emits is driven by that language's `manifest.json`, while the BUCLE
core description has neither a manifest nor a language key - so the one
description that matters most for a shared ABI would have needed a special case
or a pseudo-language. A standalone script writing generated files into the
source tree was rejected because it would put unindexed generated output in the
tree, outside the `bucle submit` contract.

Because the products are build artifacts rather than source-tree products,
nothing enters `generated_files.json` and no submit step is involved.

## Resolved - DG-RT-B: one fragment per ABI cluster

Approved, at the finest granularity. A fragment is one ABI cluster rather than
one language or one domain, so a program links the smallest set of runtime
definitions it actually needs, bitcode parse and link cost scale with use, and
dependency boundaries are explicit rather than implied by file layout.

**What "cluster" has to mean, so the choice does not reintroduce the defect
this campaign removes.** A cluster is a whole mutually-dependent closure of
runtime symbols, not an individual function. The string chain is the worked
example: `from_literal` calls `alloc`, `alloc` calls `strings_init`,
`strings_init` builds the descriptor that names `arc_destructor`. Split that
across fragments and the requirement collector has to link them in dependency
order - which is precisely the declarer-before-definer ordering fragility that
`materializeBucharRuntime` documents in prose today and that RUNTIME-5 exists to
delete. Cut between closures, never inside one.

The practical rule: compute the strongly-connected components of the runtime
call graph and make each one a fragment, then merge any component that is only
ever reached together with its neighbour. RUNTIME-0's descriptions already give
the call-free part of that input; RUNTIME-2 derives the rest when it builds the
registry.

Per-domain granularity was the recommendation and is not what was chosen; per
language was rejected outright as linking a program's whole runtime whether it
uses it or not.

## Resolved - DG-RT-D: a small return struct

Approved. A kernel returns a small struct carrying a category and a position -
enough to distinguish an allocation failure from "singular at column k", from
"not positive definite at column k", from "breakdown at iteration k". Lowering
maps that to a located BUCHAR diagnostic or a trap per the reporting policy
RUNTIME-7 pins.

A packed integer and an out-parameter struct were both rejected: they cost the
same at the ABI level while inviting exactly the sentinel overloading the
current sparse kernels already show, where `buchar_linalg_spadd_f64` and
`spmm_f64` return a bare `int` whose 0 cannot distinguish out-of-memory from a
numerical failure.

**Amended in 7-C: on this target the three options are the same option.**
Implementing the gate measured what the alternatives actually compile to, and
the distinction it was decided on does not exist here. At the fragment's own
flags and triple:

```
{i32 category; i64 position;}   ->  void @f(ptr sret(%struct.st), i64)
{i32 category; i32 position;}   ->  i64  @f(i64)          ; packed into RAX
{i64 category; i64 position;}   ->  void @f(ptr sret(%struct.st), i64)
```

There is no LLVM-level struct return at all on `x86_64-pc-windows-msvc`. A
returned struct over eight bytes *is* the out-parameter struct the gate
rejected, and one at eight bytes or under *is* the packed integer it rejected;
which of the two a C author gets is decided by the field widths alone. What
survives of the gate is its real content, which was never about the ABI: the
kernel author writes and reads named fields rather than hand-rolling sentinel
overloading, and how the calling convention carries them is invisible at the
source level.

The maintainer chose the 16-byte form with a 64-bit position, so the pair is
returned in memory. A position is a BUCHAR index and BUCHAR indices are 64-bit;
the eight-byte alternative would have bought a register return at the price of
truncating one, on a call that happens once per factorization rather than once
per element.

That makes `status` the one type spelling whose C and LLVM forms differ in
*shape* rather than only in precision, so three places must perform the same
rewrite - drop the return to `void`, prepend one pointer parameter -
`gen_runtime_abi.py` when it emits the declaration, `check_runtime_abi.py` when
it builds the expected signature, and lowering when it emits the call. They do,
and the harvested signature confirms it: the emitted call and the compiled
fragment are both `void(ptr, ptr x10, double, i64)`, one definition, no rename.

A fourth place had to change for the description to be able to express this at
all. The harvester's attribute table predates `sret` and was leaving
`dead_on_unwind`, `writable` and `sret(T)` in the harvested signature, where a
description can only say `ptr`. Worse, `T` is not stable across the corpus: the
same kernel harvests as `sret(%struct.bucle_rt_status)` from a module that kept
the fragment's named type and as `sret({ i32, i64 })` from one where the linker
unified it with lowering's anonymous literal, which counted one ABI as two
divergent signatures. Both are now normalized away.

## Resolved - the reporting policy: the channel belongs to the call site

Pinned in 7-C, closing the third bullet RUNTIME-7 owed. A kernel status is
reported according to *where the kernel was called from*, never according to
which category came back.

A kernel reached through an operator or a plain builtin **traps**. `let c = a *
b;` has nowhere to put a status: the expression yields a matrix, and `DG-5-D`,
which governs how options and results are eventually spelled, is still open. A
kernel reached through a builtin declared to return `numerical_status` **returns
it**, and never reaches the trap at all.

Keying on the category instead was rejected for making the surface incoherent:
"singular is recoverable" is only meaningful where the caller has somewhere to
receive it, and under an operator it would have to trap anyway - so the category
would not in fact be deciding.

The immediate consequence is that `+` and `*` on sparse matrices now trap on
allocation failure. Before 7-C the bare `int` was discarded at the call site and
the null out-parameters were adopted into an ARC matrix, so exhausting memory
produced a **silently empty result** - the failure mode this campaign's whole
status argument was written against, present in the shipped compiler.

`ALLOCATION_FAILED` deliberately has no counterpart in BUCHAR's
`numerical_status`: a BUCHAR program has no answer to out-of-memory, so it stays
a trap rather than becoming a value the surface language must handle.

## Resolved - the non-finite contract

Pinned in 7-D. Four rules, each of which some kernel was breaking:

1. **A kernel never manufactures a non-finite value the arithmetic did not
   produce.** Multiplying by zero to clear a buffer broke this: `0 * Inf` and
   `0 * NaN` are both NaN, so a workspace that had gone non-finite stayed
   non-finite through the clear meant to reset it.
2. **A reduction propagates non-finiteness the way IEEE 754 does.** A NaN
   anywhere gives NaN; failing that, an infinity anywhere gives infinity.
   `norm` broke this in both directions and only for whole vectors of one kind,
   which is why it survived: an all-NaN vector answered **0.0**, because every
   comparison against a NaN is false, the running maximum never fired, and the
   "nothing but zeros" arm answered; two infinities answered **NaN**, the second
   one reaching an `Inf/Inf`.
3. **Setting and moving are not arithmetic.** `fill_into` and `copy_into` write
   the value they are given, so they are exact for every input - NaN, +-Inf and
   -0.0 included - and cannot manufacture a NaN. A move also stops costing a
   multiply per element.
4. **What a solver may therefore rely on:** clearing a workspace clears it, and
   a residual norm is NaN exactly when the residual holds a NaN.

Rules 1 and 2 compounded into the failure that made this a slice rather than a
bug fix. A solver clears its solution vector, forms a residual from it, and
tests that residual's norm against a tolerance. Given a caller's vector left
non-finite by an earlier solve, the clear left NaN (rule 1), the residual became
all-NaN, and its norm answered 0.0 (rule 2) - so `0.0 < tolerance` held and the
solver returned `ns_success` on an answer that was never a number. Every solver
in the family shared the two helpers and so shared the defect.

The classifiers are arithmetic rather than `<math.h>`, which a fragment has no
door to: `v != v` holds only for NaN, and for non-zero `x`, `x * 0.5 == x` holds
only for an infinity. Both are measured to survive `-O2` at the fragment's own
flags, which do not include `-ffinite-math-only`. Each test returns the observed
value rather than a synthesized one, so a NaN keeps its payload and no infinity
constant - and therefore no new header - is needed.

## Resolved - the workspace ownership convention

Pinned in 7-E, closing the first bullet RUNTIME-7 owed. A kernel that allocates
does so through a `bucle_rt_workspace`, which owns the bookkeeping and not the
allocation policy: every block is still an ordinary `bucle_rt_alloc`, so the CRT
surface is unchanged and `--heaptrc` sees each one at the call site it always
saw.

Three properties carry the contract, and each of them replaces something the two
allocating kernels were doing by hand:

1. **A request is sticky-failing.** It returns NULL and sets a flag rather than
   unwinding, and the next request is still legal. A kernel asks for its eight
   blocks in a row and tests once. `spmm` needed two separate null tests with two
   separate free lists because it could not do that.
2. **Scratch and result are distinguished at request time**, by which door was
   called, rather than at cleanup time by remembering which is which.
3. **Every exit runs through exactly one terminator.** `abort` frees the whole
   table whatever the flags say, so a failed kernel leaves its out parameters
   null and nothing half-built - which is what lets the caller trap on the status
   rather than adopt a partial result. `commit` frees the scratch and releases
   the rest. `abort` returns the status it is given, so the pairing is visible
   inside the `return` at every exit.

**The handover rule is what constrains the layout.** A released block is plain
allocator memory - no header, no offset - so the pointer that reaches
`buchar_sparsematrix_adopt` is the pointer the ARC destructor will hand to
`free`. That is why the arena is a side table and not the more compact intrusive
list of block headers, which would hand ARC a pointer past the start of its own
allocation.

**Measured: it costs no ABI.** Every door is `always_inline`, so the fragment
defines the same 25 symbols as before, leaves the same two undefined (`malloc`,
`free`), and the runtime ABI baseline stays at 248. That was the deciding
property when the alternative - the same semantics as six exported BUCLE runtime
symbols - was weighed: it buys one out-of-line definition instead of an inlined
copy per exit path, for two callers, at the price of six baseline entries and six
hand-maintained names in the fragment's symbol vector, where an omission fails
only at run time.

**Persistence is a separate axis, and nothing here forecloses it.** The struct
lives in the kernel's own frame and dies at its return, which is the right
lifetime for a factorization: one call does the whole thing. A solver whose loop
is in BUCHAR rather than in C - the Krylov family in `sparse.bu` - would want one
workspace across iterations, and that is a change of where the struct is
*stored*, not of these doors. A kernel taking `bucle_rt_workspace*` reaches them
identically, and lowering already allocates and mirrors a struct of exactly this
kind in the entry block for `bucle_rt_status`. Making it a value the surface
language holds, ARC-released like any other collection, is `DG-5-D`'s to spell
and 7-F/7-G's to want.

**What re-expressing the two existing kernels onto it actually fixed.** The
convention was precedent, and the precedent had a hole: `spadd` sized its buffers
with an unchecked `(size_t)(m + 1) * sizeof(bu_i64)` from an `upper` that is
itself the sum of two indices. Both are now the door's to check - a negative
extent, which is how an overflowed sum arrives, and a byte count that would wrap
`size_t`, are ordinary sticky failures reported as `ALLOCATION_FAILED`. The
`upper > 0 ? upper : 1` each call site used to spell moved into the door too, so
a zero-length request still yields a distinct freeable pointer and an empty
result stays an ordinary result rather than three nulls the adopt path and the
destructor would each have to special-case.

**A defect found while validating it, outside this slice.** An ARC collection
temporary produced by a linear-algebra operator and consumed as an operand by
another operator in the same statement is never released. `(a + b) + b` leaks the
inner sum - four blocks for sparse, the ARC object and its three CSR buffers;
three for a dense matrix - while the flat `a + b` in the next statement is
balanced, and nested *string* concatenation is balanced, which places it in the
linalg operator arm of lowering rather than in ARC or in the kernels. Measured
identically on the committed 7-D kernels, so it predates this slice. The cause is
`buchar_lower_linalg_binary` never registering its result with `noteArcTemp`,
which every collection constructor in the same file does. Not fixed here - it
spans every collection-returning linalg operator, dense and sparse alike, which
is wider than the kernel boundary this slice owns - and scheduled as
`BUCHAR/1-20`.

## Resolved - DG-RT-F: the kernel aliasing contract is stated per parameter

Approved, at per-parameter granularity. Each buffer parameter in the description
carries its aliasing class: `restrict` means it may not overlap any other
parameter of the call, and its absence means exact overlap is permitted and the
kernel body must stay correct under it.

A blanket `restrict` on every kernel pointer was rejected on a fact rather than a
preference: `sparse.bu` already calls `scale_into(f, d, ref d)` twice - once as
`_scale_inplace`, the natural spelling of a Krylov direction update, and once as
`_clear` - so a global `restrict` would make shipped standard-library calls
undefined behaviour and would need a duplicated `*_inplace` kernel family to
avoid it. Permitting aliasing everywhere was rejected because it keeps the cost
on every structural kernel for the benefit of the few elementwise ones.

The split as implemented: elementwise (`scale`, `hadamard`, `axpy`, `axpby`,
`spscale`) carry none; the read-only pairs (`dot`, `norm`) carry `const` and no
`restrict`, because nothing is written and `restrict` between two readable
buffers buys nothing; structural (`matvec`, `matmul`, `outer`, `transpose`,
`spmv`, `spadd`, `spmm`) carry it on every buffer. Measured on the emitted
assembly, adding it removes ten overlap-check pairs from `matvec_f64` and four
each from `outer_f64` and `transpose_f64`, and changes `axpy_f64` and
`hadamard_f64` not at all - which is the split doing exactly what it says.

Removing a `restrict` is always safe. Adding one to an elementwise kernel makes
existing standard-library calls undefined, so the class belongs in the
description where the C compiler enforces it, not in a comment.

## Resolved - DG-RT-H: lowering owns the extent check

Approved. Lowering reads both runtime extents, compares them, and emits a
located diagnostic before the call; the kernel signature carries both extents but
asserts nothing.

SG1 is the whole argument: semantics and lowering own located diagnostics, and
the backend is not a diagnostic fallback. A status crossing back from a kernel to
be turned into a message is precisely that fallback. The branch sits outside the
hot loop under either option, so nothing is traded for it. Checking in both
places was rejected as answering a need nothing has - the kernel ABI serves
BUCHAR lowering and no other caller today - and can be added without changing
the signature if that stops being true.

The diagnostic reads like `buchar_dynarray_oob`, which is the standard the
language already sets one line away: `d[5]` on a two-element vector says so, and
`scale_into` writing six elements past the end currently says nothing.

## Resolved - DG-RT-G: numerical fragments target x86-64-v3

Approved. `bucle_add_runtime_fragment` takes an explicit target, and the
numerical fragments are built at `x86-64-v3` (AVX2 + FMA); the collection and
string fragments stay at the portable baseline.

The measurement is the argument. The fragments compile with no `-march`, so the
bitcode carries `target-features="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87"` and the
vectorizer freezes the width at 128 bits before the backend ever sees the
module; RUNTIME-2's attribute stripping later lets the backend re-encode with VEX
and FMA, which is why the shipped kernel emits `vfmadd213pd`, but nothing widens
it. On `buchar_linalg_axpy_f64` verbatim: 88 ms at the current baseline, 87 ms
with v3 features but the width forced to 128, 46 ms at 256 bits, 44 ms at
`-march=native`. The middle row is where BUCHAR sits today, so the whole 1.9x is
available and none of it is being taken.

Multi-versioned fragments with load-time dispatch were rejected for now as
buying portability nothing has asked for at the cost of a dispatch mechanism and
an ISA-dependent path inside the ABI audit's own ground truth; they remain the
follow-on if a portability requirement appears. `x86-64-v2` was rejected on
measurement - 87 ms against the baseline's 88 - it costs compatibility and
recovers essentially none of the gain.

The accepted cost is that BUCHAR binaries require Haswell-era hardware or later,
which is newer than the portable baseline and older than the project's own
toolchain. Unlike a sysroot this is one line to reverse.

The campaign scoped "portable CPU baseline" to `BUCLE/TOOLCHAIN`. What is pulled
forward here is only the numerical fragments' target, because that is where the
1.9x is and because it is a compile flag rather than packaging work. Nothing
else about the toolchain phase changes.

## Resolved - DG-RT-I: the elementary functions become a fragment

Approved: doors now, own implementations selectively later. BUCLE gains the
eleven missing `bucle_rt_*` doors beside the four it already has, BUCHAR gains a
`buchar_math_rt.c` fragment modelled on `pascalli_math_rt.c`, and the description
carries an implementation field so a symbol can move to a BUCLE implementation
one at a time when accuracy or a vector form justifies it.

**BUCHAR is the outlier, which is what makes this cheap.** The mechanism already
exists and PASCALLI already uses it for exactly this class of symbol -
`pascal_sqrt` is a fragment function calling `bucle_rt_sqrt`, `pascal_round`
calls `bucle_rt_round` - so this is not inventing an elementary-function ABI, it
is giving BUCHAR the fragment PASCALLI has. What the precedent does not cover is
the hard half: PASCALLI's builtin set is `Abs Sqr Trunc Round Sqrt` with no
transcendentals, so nobody had decided who owns `sin`.

What is being fixed: BUCHAR's seventeen scalar math builtins are mapped in the
language lowering table straight to bare libm names, which lowering emits as
external calls into the user's own module. They reach no fragment, no platform
header, no ABI description and no audit, and they put thirteen symbols and a
whole CRT DLL - `api-ms-win-crt-math-l1-1-0.dll` - into every program that uses
them. RUNTIME-2's claim that a CRT swap "changes one file rather than every
fragment" is true and beside the point for these, so the campaign's fourth stated
outcome is not achieved for the numerical half of the language until this lands.

Writing correctly-rounded transcendentals in BUCLE up front was rejected as a
numerical-library project this campaign should not absorb; describing and
auditing the current emission without changing it was rejected because it leaves
the encapsulation claim false while making it look watched.

**The migration costs nothing at the optimizer, and that was checked rather than
assumed.** The obvious objection is that renaming `sin` loses LLVM's libcall
recognition - its constant folding, its identities, its vectorization hooks. It
does not, because the platform doors are `always_inline`: `bubas_pow` calls
`bucle_rt_pow` and the fragment bitcode contains `tail call double @pow(...)` at
the call site. That property is now load-bearing for a third reason, beside
HEAPTRC's redirect pass and pinning the CRT surface, and `bucle_rt_platform.h`
says so.

**Amended in 7-I, by the maintainer, before implementation.** The fragment is
BUCLE's rather than BUCHAR's, and there is no `buchar_math_rt.c`. What the gate
above could not know is that BUBAS has the same defect: `impl_lower_bubas_
numeric_unary_fn` maps `ABS ACS ASN ATN COS EXP INT LN SIN SQR TAN` to bare libm
names, so a BASIC program's own module named eleven of them too. A per-language
fragment would have fixed one language and left the other.

Every one of the eighteen is a leaf over binary64 with no language policy in it
at all - `sin(x)` is `sin(x)` in BASIC and in BUCHAR - which is exactly the test
LA1 applies and the same test that put the shared string algorithms in
`bucle_string_rt.c`. So `bucle_math_rt.c` holds them, both languages name the
same symbols, and neither defines one of its own. `pow` joins them: the `^`
operator's kernel is emitted by core lowering rather than by a builtin table, it
was the eighteenth bare libm name in the module, and `bucle_math_pow` is Tier-A
vocabulary in LA2's sense - BUCLE owns the name as well as the logic, so it needs
no `lower.json` parameter.

**PASCALLI keeps its own five, and that is the boundary rather than an
oversight.** `pascal_abs_f64` returns `-0.0` where `fabs` returns `0.0`,
`pascal_round` is half away from zero *into* an `int64`, `pascal_trunc` is a
conversion rather than a call. Each carries a decision, so each stays in
`pascalli_math_rt.c` - and shares this file's implementations the other way,
through the `always_inline` `bucle_rt_*` doors, which is what `pascal_sqrt`
already did. Rewiring it to `bucle_math_sqrt` would trade an inlined `sqrtsd`
for a cross-fragment call. Sharing the door and sharing the symbol are two
mechanisms, and a language picks the one that fits what it is adding.

**Fifteen doors rather than eleven, and the four extra were measured rather than
counted.** The gate's eleven are the transcendentals. `floor`, `ceil`, `fmin` and
`fmax` are four more bare libm names in the same tables, and they must move with
the rest or the audit's whole point is defeated. `floor` and `ceil` do not become
`__builtin_floor` although that is equally exact: `llvm.floor.f64` is `roundsd`
only from SSE4.1, and the fragments compile for the generic baseline, so the
builtin becomes a libcall the bitcode no longer NAMES.

**The exclusion list grew by thirteen for the same reason it exists.** Measured
on the emitted bitcode: `sin cos tan asin acos atan exp log log10 floor ceil` are
each rewritten by clang into the `llvm` intrinsic of the same name, and every one
of those lowers back to a libcall at the generic baseline - so without
`-fno-builtin-<n>` the fragment CALLS the CRT while its bitcode names only an
intrinsic, which is precisely the state `--check-runtime-fragments` cannot
enumerate. `fmin`/`fmax` are excluded for a second reason: `llvm.minnum` IS
instructions on SSE2, but clang stamps the call `nsz`, and this slice moves no
arithmetic. `expm1` and `log1p` have no intrinsic and need no flag.

**What the slice does NOT buy, stated because the gate's wording invites the
opposite reading.** `api-ms-win-crt-math-l1-1-0.dll` is still in the import table
of a program that calls `sin`. It has to be: nothing here writes a sine. What
moved is WHERE the dependency enters - out of the user's own module, which no
audit read, and into `program_runtime.obj`, which two of them do - and behind one
file the toolchain phase can swap. Encapsulation and auditability, not removal.

**Cost, measured.** Six of the eighteen stop being CRT calls entirely once the
program runtime module optimizes them under the host's target machine:
`bucle_math_sqrt` is `vsqrtsd; ret`, `bucle_math_floor` is `vroundsd; ret`, and
`bucle_math_fmin` is `vminsd/vcmpunordsd/vblendvpd; ret`. The eleven
transcendentals become a bare tail `jmp`, and 50 million `sin` calls through one
measure 579 ms against 571 ms direct, interleaved and best of five - inside a
spread of 571-632 ms, so the extra branch costs nothing beside the callee.

The one real loss is constant folding at the call site: `sin(0.)` folded while
the name was `sin` and does not fold now, because the fragment is linked into the
program's runtime module and the user's module holds only a declaration. Nine of
seventeen calls in a literal-argument program folded before and none does now.
That is also why `t839` and BUBAS `t19` take their argument from stdin - a
literal-argument case cannot observe the defect this slice removed, which is how
seventeen unowned symbols survived `t33` and `t119` through `t124` without a
single case noticing.

## Resolved - the arithmetic and floating-point contract

Pinned in 7-J, which is where DG-RT-J's answer was built and where the three
questions 7-D and 7-G handed forward were settled. The shape of all four is the
same: a divergence removed rather than a side chosen.

**A zero divisor, in the two halves DG-RT-J named.** Semantics rejects every
integer divisor it can prove is zero - a literal, or an immutable binding whose
initializer folded - and lowering guards the rest with a compare against zero
and a branch to `bucle_arith_divide_by_zero`, a BUCLE fragment of one symbol.
The two halves are exactly complementary, because lowering reads the same proof
semantics reads and skips the guard for a divisor proven NON-zero: `17 div 5`
emits the instructions it always emitted, with no branch, no literal and no
reporter in the program's runtime at all. That is what keeps
`bitwise_integer_ops` byte-identical through a change to the operator it
exercises.

A compare-and-branch rather than a runtime symbol that divides. The division
stays visible to the backend, the guard folds away wherever the optimizer can
see the divisor is non-zero, and the numerical code that never divides by a
runtime value pays one predictable branch. Routing every integer division
through a call would have bought a check that code does not need at the price of
the instruction it does.

The reporter is BUCLE's because the five spellings - `/`, `div`, `//`, `mod`,
`%` - are lowered by core, which serves three languages and may name none of
them. It is a fragment of its OWN rather than three lines in `bucle_math_rt.c`
because a cluster is linked whole: a program that divides two integers must not
acquire the entire libm declaration set to say so.

**Contraction, and the disagreement 7-G could not resolve.** Clang's default is
`FP_CONTRACT ON`, so a fragment fused a multiply and an add into one rounding
while generated IRBuilder code, carrying no fast-math flag, never did - 116
`llvm.fmuladd` calls in the numerical fragment alone. 7-G met the consequence
head on: `copy_into`-then-`axpy` was already one multiply-add while
`scale_into`-then-`axpy` rounded the product first, so NO fused kernel
reproduced both, and `t827` could assert only a bound on the second.

`-ffp-contract=off`, on every fragment, dissolves it. With the product rounded
separately all three spellings become the same arithmetic, and `t827`'s bound is
now an exact match. Measured cost: none. Interleaved, best of five, three
rounds, in cache (n=2000, 120x120) and out of it (n=40000, 300x300), `off` was
faster in five of twelve comparisons and every answer was identical - `dot` is
bound on its reduction dependency chain and `axpy` and `matmul` on load/store,
so the fused instruction was never the limit.

**Wraparound, stated on both sides.** Generated integer arithmetic carries no
`nsw`/`nuw`, so overflow is two's-complement wraparound. `-fwrapv` makes the
fragments agree instead of carrying C's undefined behaviour, and it is a
property of the mechanism rather than of a fragment: a runtime symbol must mean
the same thing whichever side authored it. Measured: the numerical fragment's
`<4 x double>` count is unchanged at 325, the string fragments move only `nsw`
flags and one derived `range` attribute, and one loop in `pascalli_set_rt.c`
loses a 2x unroll clang had justified with signed-overflow reasoning - 75 IR
lines to 43. Eight PASCALLI `expected.ll` goldens moved, and no
`expected.stdout.txt`, `expected.sem.txt` or `expected.bir` did.

**A NaN is not hidden by a selection, at either arity.** 7-G pinned `minimum`
and `maximum` on the non-finite contract's rule 2 and recorded that the scalar
`min(a, b)` and `max(a, b)` disagreed, reaching libm `fmin`/`fmax`, which return
the non-NaN operand. They converge on the reduction's answer: that behaviour was
chosen on a numerical-computing argument, and the scalar's was inherited from
whichever libm happened to be linked. Three lines each in `bucle_math_rt.c`, at
no ABI cost, and the non-NaN path still goes through the door so the
`-0.0`/`+0.0` case moves nowhere.

**`!=` on reals is UNORDERED, and the ordering operators stay ordered.** `one`
made `!=` and `==` something other than negations of each other - both answered
false for a NaN - so a language whose purpose is numerical computing had no
idiomatic way to detect one, and `t807` and `t831` both worked around it with a
pair of ordered comparisons and said so in their headers. `une` restores the
negation identity, makes `x != x` the NaN test, and is what C, C++ and IEEE-754
mean by `!=`. It differs from `one` only when an operand is a NaN, so the change
reaches exactly the programs that were getting the wrong answer. `<`, `<=`, `>`
and `>=` stay ordered, which is the other half of the same statement: an
unordered `<` would let a NaN win a convergence test.

One site serves all three languages, and the same site carries the `x != 0.0`
truth test each of them lowers a real condition through - where unordered is
also what C means by `if (x)`.

**One defect the survey turned up, and it is the largest thing in the slice.**
`A / s` on a collection was lowered as `A * (1/s)`: one kernel for both
operators, one division instead of one per element. That is the exact trade 7-F
rejected by name when it added `divide_into`, left in the operator because
nobody had looked. The reals lost their last bits to it. The INTEGERS lost
everything - the reciprocal of any divisor with magnitude above one truncates to
zero, so `v / 2` answered a vector of zeros, measured on the shipped compiler
before the change. `buchar_linalg_divide_f64` and `_i64` already existed, so the
dense fix is a routing change at no ABI cost; the sparse arm had no kernel that
divided and gains `buchar_linalg_spdivide_f64`, the slice's one new
language-owned symbol.

**What the audit learned.** A fifth check in
`tests/runtime/check_runtime_fragments.py`, and the two halves are checked
differently because they are observable differently. Contraction leaves an exact
mark in the bitcode - `llvm.fmuladd`, or a `contract` fast-math flag - so the
rule is zero, in every fragment. Signed wrap leaves none: `-fwrapv` removes most
`nsw` flags but the optimizer re-derives some from provable ranges, so a count
is not a contract, and that half is pinned by reading the flag list in
`CMakeLists.txt` instead. Negative-tested in both directions: deleting either
flag fails the check by name.

## Resolved - DG-RT-J: a zero divisor is a semantic error where provable, a trap otherwise

Approved. A literal or constant-folded zero divisor is a compile-time diagnostic;
a runtime check catches the rest and reads like the dynarray out-of-range
message.

Today it is undefined behaviour, and observably so: `a // z` kills the process
with no diagnostic while `10 // z` prints `1`, the difference being only whether
the divisor folded. One line away the language does this properly. SG1 already
says semantics owns what it can prove and that the backend is not a diagnostic
fallback, so a constant zero divisor should never reach lowering; the split is
also the one the language already uses for collection extents.

Defining the result to a value was rejected as inventing an arithmetic no reader
expects and converting a bug into a plausible-looking number. Leaving it
undefined and documenting it was rejected as the one outcome that is hard to
defend for a language whose purpose is numerical computing.

Two neighbouring facts are settled at the same time rather than left to be
rediscovered. Generated integer arithmetic carries no `nsw`/`nuw`, so overflow is
defined two's-complement wraparound - that is stated rather than changed, and the
integer kernels gain `-fwrapv` so the fragments agree instead of carrying C's
undefined behaviour. And the elementary functions keep quiet IEEE-754
propagation, as a stated default the status channel's `non_finite` category is
designed against rather than an accident of which libm is linked.

## Resolved - the stride contract, and where the view surface stops

Pinned in 7-F. Every rank-1 kernel carries an element stride beside each buffer
it walks, and a rank-1 `view` is a kernel operand everywhere a `vector` is,
including the `ref` destination.

**A stride counts elements, never bytes**, and is the step between consecutive
indices of the operand in the storage it borrows. A whole dynarray payload
passes 1. A row of a row-major matrix also passes 1. A column of an m-by-n
matrix passes n.

**Each such kernel branches once on all-unit strides into the loop it ran
before, and that guard is the whole design.** The alternative considered was a
parallel `_strided` family with the contiguous kernels left byte-identical, and
it fails on the case the slice exists for: a matrix ROW is stride 1, so a static
"is this operand a view" dispatch would send GMRES's basis rows down the slow
kernel. Only a runtime test recovers the fast path, and that test belongs inside
the kernel rather than duplicated at eighteen call sites. It also costs sixteen
baseline symbols and sixteen more hand-maintained names in the fragment's symbol
vector, where an omission fails only at run time.

Two kernels state an exception at the kernel that makes it, and each is a loop
that would not vectorize at any stride: `norm` applies its stride
unconditionally, because three data-dependent branches per element keep it
scalar and the index multiply is noise beside them; `outer` guards only its
inner operand, its outer one being read once per row and its destination never a
view at all, the outer product always returning a value.

**Measured, on the same program and with the same answer.** GMRES(30) at n=2000,
50 outer iterations, four builds run round-robin so machine drift hits all of
them equally, best of fifteen each - every one printing the identical 168.101:

| build | best of 15 | |
| --- | --- | --- |
| pre-7F, element loops | 0.561 s | 1.00x |
| 7-F views, division still element loops | 0.163 s | 3.44x |
| 7-F views + `divide_into` | **0.134 s** | **4.19x** |
| 7-F views + reciprocal multiply (rejected) | 0.131 s | 4.30x |

The last row is the one that settles the `divide_into` question: taking the
reciprocal buys 0.003 s over dividing properly, which is inside the noise, so
the exact spelling costs nothing and there was never a reason to trade
arithmetic for it.

Interleaving matters and is worth stating, because a first pass measured the
same two builds at 0.511 s and 0.242 s - the ratio moves from 2.1x to 3.4x
purely on when each run happened. Only the round-robin figures above are
comparable.

The contiguous path is unchanged - 0.175 s against 0.172 s on a copy-bound
program - and the emitted -O2 IR shows why: the fragment inlines at the call
site and the stride comparison folds away completely, leaving the same
vectorized loop the caller had before. The import table of the GMRES program is
byte-identical before and after.

**The surface stops in two places, both deliberate.** A rank-2 view is not a
matrix operand: the matrix kernels assume a contiguous row-major buffer, and a
leading-dimension contract is a different thing from a per-buffer element
stride. And the operators - `*`, `+`, `-`, `><` - keep taking collections rather
than views, so `axpby`, `matvec`, `matmul`, `transpose` and `spscale` carry no
stride at all. `col >< row` is therefore declined by name while `outer(col,
row)` accepts exactly the same two operands, which is a boundary a case states
rather than a gap.

**The two dividing loops needed a kernel that divides.** GMRES normalises a
basis vector twice per restart cycle - `basis[0, j] = residual[j] / beta` and
`basis[i+1, j] = work[j] / next_norm` - and `scale_into` multiplies. `x * (1/b)`
is not `x / b` in binary64, so the cheap substitution would have traded the
solver's arithmetic for speed, which a performance slice must not do. Hence
`divide_into`, the one builtin this slice adds: `d = a / s`, following the
language's own `/` - IEEE for reals, truncating for integers.

The evidence that the distinction is real rather than theoretical is that
`divide_into(src, 3.)` and `scale_into(1./3., src)` disagree on one element of
six in a case that tests exactly that, and `fdiv` survives in the -O2 IR. The
evidence it costs nothing is the table above.

Worth recording honestly: on this problem the reciprocal is *not* observably
different in the answer - the two agree to about twelve significant digits, so
deferring the loops would have been safe in practice. The kernel is right
anyway, because that agreement is a property of this problem rather than of the
method, and near a tolerance boundary a last-ulp change moves an iteration
count.

`divide_into` is the only place this slice grows the ABI: 250 symbols rather
than 248, and two more hand-maintained names in the fragment's symbol vector.
An integer zero divisor is undefined in it exactly as it is for the scalar `/`
operator - `let q: int = 7 / z;` with a runtime zero faults today - so it adds
no new hazard class and DG-RT-J covers the operator and the kernel together.

**Cost.** Eighteen signatures changed - nine operations across f64 and i64 - at
no new symbol, plus the two `divide_into` twins, so the baseline moves 248 to
250 and the diff is eighteen `sig` lines and two additions.

**One defect fixed alongside, because this slice made it reachable.** A
`ref v: view[T, n]` parameter resolved to the reference slot rather than to the
descriptor: field 0 read the descriptor's own address as if it were `data` and
field 2 read sixteen bytes past an eight-byte alloca. It looked like a design
restriction - a view usable only as a plain parameter - but DG-5-S explicitly
rejected an escape restriction, so there was never such a rule. The cause is
that the subscript path unwraps the Reference *type* so the view branch fires,
while the slot itself is never dereferenced; the comment beside that unwrap
reasons about `ref a: array[T, n]`, whose prologue binds the slot straight to
element zero, where no load is indeed wanted. `ref[dynarray]`, `ref[array]`,
`ref[list]` and `ref[matrix]` were all already correct, so view was the only
broken kind, and every view site funnels through the one resolver. 7-F is what
makes it matter rather than merely exist: a `ref view` is now a legal kernel
operand.

## Resolved - the fused, reducing and renaming contract

Pinned in 7-G, in the two halves that had callers.

**`axpby_into(x, s, y, ref d)` writes `d = x + s*y`, and adds no symbol.**
`buchar_linalg_axpby` already carried exactly that expression as the `+` and `-`
operators' kernel, so the builtin reaches the kernel the operators reach and the
kernel gains 7-F's strides on the way. Four arguments rather than a two-scalar
`alpha*x + beta*y`: every fusable site in the corpus has alpha = 1, and a
runtime multiply by a runtime 1.0 is a multiply the kernel would perform per
element without being asked for.

**Where the arithmetic moves, and why no choice avoids it.** The two spellings
this replaces do not agree with each other on a target whose multiply-add fuses.
`copy_into`-then-`axpy` is already one multiply-add over the same three
operands, so the fused kernel matches it bit for bit. `scale_into`-then-`axpy`
rounds the product before adding it, so it rounds twice where the fused kernel
rounds once. There is therefore no spelling of the kernel that reproduces both
pairs, and the one chosen is at least as accurate as either - but the six update
sites in the standard library did change in their last bits, and which way is
the target's. `t827` asserts the exact match against the first pair and only a
bound against the second, because a golden must not pin that. 7-J owns the
contraction contract, and this kernel is not an exception to it in either
direction.

**Three reductions, and the one place a SELECTION reads the non-finite contract
differently.** `sum`, `minimum` and `maximum` take the same
`{ data, stride, length }` triple `norm` takes and answer the element's own type
- `sum(vector[int])` is an `int` that wraps as `+` does, `minimum(vector[meter])`
is a `meter` - so unlike `norm` none of them widens. `sum` accumulates left to
right, because that is the order the BUCHAR loop it replaces accumulates in.

7-D's rule 2 applies to `minimum` and `maximum` as propagation of NaN and NOT as
propagation of infinity: a NaN anywhere gives that NaN, because nothing is
ordered against it and a workspace holding one is the poison rule 2 exists to
stop a solver reading as a number; an infinity wins only when it is the
extremum. This diverges from the scalar `min(a, b)` and `max(a, b)`, which lower
to libm `fmin`/`fmax` and hide a NaN. The divergence is real and is 7-J's to
settle; `t831` states it as a test rather than as a comment.

**An empty operand has no answer and does not get one.** `sum` returns its
identity. `minimum` and `maximum` trap through `buchar_linalg_empty_error`,
because synthesizing an extremum would be a kernel manufacturing a value the
data never held - the non-finite contract's first rule in different clothes.
Lowering makes the test for DG-RT-H's reason: it holds the runtime length before
any pointer reaches C, while the kernel would have to read `a[0]` to discover it
had nothing to read.

**`swap(ref a, ref b)` is two loads and two crossed stores, and costs no runtime
symbol.** No reference count moves - each object keeps the single reference it
had, in the other variable - so every scope still releases exactly what it owns,
exactly once. The surface is every ARC-managed handle kind rather than the
numeric ones the solvers needed, because the operation is the handle's and a
handle is one pointer whatever it points at. A `view` is declined although a
descriptor swap would be equally cheap: a view borrows, so exchanging two of
them swaps what they point AT while their owners keep what they own, which is a
different operation with a different lifetime story. A value kind is declined
because swapping one is a copy through a temporary, which would make the name a
lie about the cost. Extents are not compared: an extent is runtime state
(DG-5-P) and a swap writes no element.

**Measured, interleaved, best of nine, both builds printing the identical
answer.** Two programs compiled by one compiler from one solver source,
differing only in the spelling, on a 500000-row tridiagonal system - sixty
iterations, three repeats. Setup is timed separately (0.168 s) and subtracted.

| solver | before | after | |
| --- | --- | --- | --- |
| MINRES, 500000 (out of cache) | 3.348 s | **2.354 s** | **1.42x** |
| CG, 500000 (out of cache) | 1.692 s | 1.602 s | 1.06x |
| MINRES, 40000 (fits in L3) | 1.105 s | 1.161 s | within noise |

**The last row is the one that generalizes.** At 40000 the seven MINRES vectors
are 2.2 MB together and live in L3, so the five copies per iteration ran at
cache bandwidth and cost about what the swap costs. A copy is expensive only
when it is a trip to memory, and a slice measured only at a size that fits in
cache would have reported "no effect" for a change worth 1.42x one order of
magnitude up. This is the same discipline 7-F's interleaving note states, one
axis over: say which size, as well as which run.

**Cost.** Seven new symbols - six reductions and the empty-operand reporter -
plus two signature changes for `axpby`'s strides, so the baseline moves 250 to
257. The operator path is unchanged and checked: all three strides are the
literal 1 there, the emitted -O2 IR shows the guard folded away and the
vectorized `fadd` loop intact, and the benchmark's import table is
byte-identical before and after.

**A latent gap closed alongside.** `buchar_linalg_extent_error` and
`buchar_linalg_status_error` are defined in `buchar_rt.c` but were absent from
that fragment's `provides` list, so a program that called a kernel and printed
nothing would declare the symbol, find no fragment claiming it, and fail at the
link. Every BUCHAR program prints, which is why it never showed; 7-G's new
reporter would have joined the hazard, so all three are now listed.

## Validation

- RUNTIME-0's ABI audit runs from the slice it lands in onward, in every later
  slice, as the regression net.
- Every slice keeps hardcoded/dynamic parity and the full language suites; a
  runtime change is shared-infrastructure by definition, so the complete suite
  applies rather than a narrow filter.
- Cross-unit ownership cases (RUNTIME-1) become permanent: allocation and
  release in opposite modules, both directions, AOT and JIT.
- AOT/JIT equivalence is asserted per converted domain, not once at the end.
- `--heaptrc` balance over the converted domains, since the conversion moves
  every `malloc`/`free` in the runtime.
- Import-table audit of a representative program per slice
  (`llvm-readobj --coff-imports`), so a fragment that quietly widens the CRT
  surface is visible as a diff rather than discovered by the toolchain phase.
- Regeneration idempotence after any generated-contract change.

## Constraints

- Ownership boundaries hold throughout: BUCLE owns
  ARC, allocation, and genuinely neutral primitives; each language owns its
  semantic runtime. Sharing an implementation never transfers semantic
  ownership - LA1 and LA4 are unchanged by this campaign.
- IRBuilder stays for program-specific glue: per-type witnesses, thunks,
  constructors whose contents depend on compiled functions, and diagnostics
  instrumentation. The campaign removes it as the primary language for runtime
  *algorithms*, not as a tool.
- Runtime fragments reach the CRT only through the platform header.
- No language-runtime library becomes a deployment requirement. An optional
  static library built from the same sources remains permitted for ABI tests and
  external SDK use, and never becomes the primary source of truth.
- The embedded bitcode is compiler-matched. LLVM bitcode is not a cross-version
  distribution format, and nothing in this campaign may invite a user to supply
  their own.
- No slice lands a cross-layer half. A domain is converted, validated, and green
  before the next begins.
