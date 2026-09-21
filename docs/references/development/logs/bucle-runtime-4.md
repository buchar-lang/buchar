<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-4 - BUCLE shared substrate

**Commit:** `423d6554` (2026-08-20)

Sixth slice of the BUCLE/RUNTIME campaign, and the one that removes a
textual conversion table from the middle of BUCLE. `docs/visions.md` has carried
its first half as the B1 follow-through since before the campaign existed; the
second half is what the slice statement asked for and what makes the first half
worth doing.

**The layout half.** `BucleString { i64 len, i64 cap, i8* data }` is now stated
twice and nowhere else: `src/compiler/backend/runtime/fragments/bucle_rt_string.h`
for a C fragment, beside `bucle_rt_arc.h` in the directory a fragment already
includes from, and `getBucleStringStructTy` in `llvm_runtime_helpers.hpp` for a
language whose string runtime is still IRBuilder. The same header states the
fixed-string layout `{ i32 len, [N x i8] data }`, which core had been spelling
as a bare offset-4 GEP in fifteen places. `struct PascalString` is gone from
`pascalli_string_rt.c` and `getBucharStringStructTy` from `buchar_runtime.cpp`.

**Both languages keep the ARC type, and the reason is narrower than the
principle.** `kPascalStringDesc` and `kBucharStringDesc` are field-for-field
identical - typeName `string`, payloadSize 24, a destructor that frees `data`,
null `copy`/`trace`/`repr` - and nothing observes the difference between them:
`bucle_arc_type_id` and its two siblings are called by no language, no harness
and no `--heaptrc` path, so the registry's only use of a type id is finding a
destructor at release, and a program is single-language by construction, so two
string type ids never share a registry. "ARC type identity is per language" is
therefore an assertion rather than an observable property. The honest reason to
keep it is that the descriptor's `copy`, `trace` and `repr` slots are language
policy: the first language to fill one - BUCHAR's symbolic heap walker is the
near case `bucle_rt_arc.h` already anticipates for `trace` - would find a shared
descriptor unable to serve both, and unification is a one-way door because the
language-prefixed names sit in the ABI baseline and in every golden naming a
descriptor. That reasoning is in `bucle_rt_string.h`, where a future language
author will read it.

**The algorithm half, and why the first attempt was wrong to defer it.**
`src/compiler/backend/runtime/fixed_string_runtime.cpp` was 445 lines of
IRBuilder implementing fifteen algorithms that were already BUCLE's, made
name-parameterized over nineteen slots purely so PASCALLI could call them
`pascal_*` and BUCHAR `buchar_*`. It is deleted. The algorithms are
`fragments/bucle_string_rt.c` under BUCLE names - `bucle_fixed_string_*`,
`bucle_string_view_*` - matching the live `bucle_arc_*` convention rather than
the `bucle_rt_v1_` freeze RUNTIME-0 deferred. Under **LA2** these ops move from
Tier B to Tier A: Tier B is "shared logic whose runtime names are parameters"
and they qualified only because the names were parameters; Tier A is generic
logic *and* runtime vocabulary, which is what they always were.

The first pass at this slice deferred that half, reading the slice statement's
"each keeps its own public symbol names" as covering it. That sentence is about
the ARC string *type*; the fixed-string algorithm surface is a different set of
symbols with no ARC identity at stake, named only inside lowering JSON and
visible in no language's source. Applying the sentence there was an
over-reading, and the deferral was reversed.

**The nineteen-name table became a five-symbol protocol.** BUCLE declares
`bucle_string_arc_{data,length,length_address,capacity,from_bytes}` in the
generated `bucle_rt_abi.h`, and the owning language defines them - PASCALLI in
its C fragment, BUCHAR in IRBuilder until RUNTIME-5. A fragment referencing a
symbol another part of the runtime supplies into the same module is the
established pattern: PASCALLI's string fragment already reaches `bucle_arc_alloc`
that way, and `collectRuntimeFragmentSurface` partitions it by asking the
mechanism rather than a maintained list - it classifies all three adapters the
BUCLE fragment references as runtime-supplied without being told.

The scalability change is the point. A language implements five small adapters
and inherits fifteen algorithms; it no longer supplies a name for each one
through lowering JSON that core threads through `lower_ops`, the dynamic
interpreter and the generated emitter. 62 name slots left the two `lower.json`
files - 41 from PASCALLI, 21 from BUCHAR - and what stayed is genuine language
policy: `pascal_string_copy` is 1-based, `pascal_string_pos` is Pascal's `Pos`.
PASCALLI now registers no language materializer at all, the shape BUBAS reached
in RUNTIME-3B.

**Ownership followed the code, and the baseline measures it.**
`bucle_abi.json` described none of BUCLE's own string algorithms and now
describes all twenty; `pascalli_abi.json` fell from 39 functions to 21 and
`buchar_abi.json` from 183 to 164. The emitted baseline fell from **242 symbols
to 224**: eighteen fewer runtime symbols across the 639-module corpus, because
two copies of one algorithm set collapsed into one. That number is the whole
argument for the slice.

**Two defects in the fragment mechanism, both latent, both exposed by this being
the first BUCLE-owned fragment.**

`linkRequiredRuntimeFragments` was not idempotent.
`materializeBuiltinRuntime` links fragments, runs the language materializers,
then links again, because a materializer may declare a symbol a fragment
provides; before this slice no fragment was reachable in both passes. Now
BUCLE's string fragment declares the adapter protocol a language fragment
defines, so a language fragment linked in pass one for one of its own symbols is
re-reached in pass two for an adapter. Re-linking duplicates everything: the
first link internalized whatever the module had not asked for, an internal
definition cannot be overridden, and the second copy lands beside it as
`name.NN`. `fixed_string_read` carried five copies of the PASCALLI string
runtime before this was found, and the ABI audit is what found it - the harvest
reported `pascal_string_free.28` and four siblings as undescribed symbols. The
guard adopted is content-based: a fragment is linked whole, so one of its
symbols already carrying a body means it has been linked. A module-metadata
record was implemented first and rejected on measurement: it put a
`!bucle.runtime.fragments` node into all 96 PASCALLI `expected.ll` goldens, a
large permanent cost for bookkeeping.

Internalization ran too early. Internal linkage does not participate in linking,
so a symbol internalized by one fragment's link is invisible to the next
fragment linked, and the reference survives to `lld` as an undefined symbol -
which is what `bucle_string_arc_from_bytes` did the moment the once-only guard
stopped the accidental second link from covering it up. Ordering the registry
would have fixed it and would have made registration order load-bearing, which
is the fragility this campaign exists to remove. The rule states the fact
instead: the union of what every registered fragment leaves undefined is derived
from the registry itself and exempted from internalization while linking runs,
and `releaseRuntimeFragmentLinkageExemption` gives the exemption back at the end
of `materializeBuiltinRuntime`, so an adapter nothing references is internalized
and dropped exactly as any other unused cluster member is. Without that release
the five adapters appeared in every program that has no string at all; the deep
PASCALLI goldens caught it as 90 unrelated cases changing at once.

**Files changed** - new
`src/compiler/backend/runtime/fragments/bucle_rt_string.h` (both layouts, the
adapter protocol, and the ownership reasoning) and
`fragments/bucle_string_rt.c` (the fifteen algorithms);
**deleted** `src/compiler/backend/runtime/fixed_string_runtime.cpp` and
`include/bucle/compiler/backend/runtime/fixed_string_runtime.hpp`.
`llvm_runtime_helpers.hpp` gains `getBucleStringStructTy`;
`runtime_fragment.{hpp,cpp}` gain the once-only guard, the inter-fragment
symbol set, `releaseRuntimeFragmentLinkageExemption`, and the registration of
the first fragment BUCLE owns; `llvm_runtime.cpp` captures the module's
pre-declaration set and releases the exemption at the end.
`lower_ops.{hpp,cpp}` drop the `stringViewFns` table and eleven name
parameters across five ops and gain the `rt::` name constants;
`dyn-lower/interpreter.cpp` and `src/gen/emit_lower_package.cpp` follow, which
is the **P3** three-site rule. `pascalli_lower.json` and `buchar_lower.json`
lose 41 and 21 slots; `pascalli_runtime.cpp` loses its language materializer and
its fragment gains the five adapters; `buchar_runtime.cpp` loses the
nineteen-name call and its accessors become the adapters;
`languages/buchar/lowering/{include/.../lower_ops.hpp,src/lower_ops.cpp,src/dynamic_lowerer.cpp}`
follow the narrowed Tier-C signatures. `bucle_abi.json`, `pascalli_abi.json`
and `buchar_abi.json` re-attribute twenty symbols; `runtime_abi_baseline.json`
re-recorded at 224. `CMakeLists.txt` declares the fragment, wires it to
`bucle_runtime`, adds the new header to every fragment's `DEPENDS`, and drops
the deleted source. Ten PASCALLI goldens (`expected.bir`/`expected.ll` for the
five fixed-string cases). Plus `docs/references/phases/bucle-runtime.md`,
`docs/visions.md`, `docs/todo.md`,
`docs/references/development/phase_index.md`, and this record.

The `BucharString` and `PascalString` names remain live and unchanged as the
*handle* spelling - `handle:BucharString` in `buchar_abi.json`,
`typedef struct PascalString PascalString;` in the generated
`pascalli_rt_abi.h`. That is the split this slice draws: the payload layout and
the algorithms are BUCLE's, the handle type and the ARC type are the language's.
`AGENTS.md`/`CLAUDE.md` are unchanged - **LA2** already draws the Tier-A/Tier-B
line this slice applies, and **LA4** already names the headers a fragment may
include; `bucle_rt_string.h` is a layout statement in the same directory and
under the same ownership as `bucle_rt_arc.h`.

**Generated files regenerated** - `bucle gen --language pascalli` and
`--language buchar` followed by `bucle submit --language <lang> --what all`
(76 and 66 indexed files), because the lowering JSON and the emitter both
changed; `tests/runtime/runtime_abi_baseline.json` via
`harvest_runtime_abi.py --write-baseline` (224 symbols over 639 modules);
`docs/references/development/phase_index.md` via
`python tests/docs/generate_phase_index.py`. `test.py idempotence` is clean for
all three languages.

The generator had to be bootstrapped by hand once: `bucle gen` lives in the
fused CLI, which links the language providers, which contain the generated
lowering engine, so the stale generated engine blocked the build that would have
produced its replacement. The four affected call sites in
`out/generated/languages/pascalli/lowering/src/lowering_engine.cpp` were edited
to the new signatures, the CLI built, and the file regenerated over the edit.
Regeneration idempotence confirms the hand edit left nothing behind.

**Validated** - dev preset reconfigured and rebuilt clean, no warnings. Full
parity in both modes: `pascalli compile --strategy parity --deep` 99/99 - the
run that carries the weight, PASCALLI being the only harness that compares LLVM
IR - `pascalli frontend` 36/36, `buchar compile --strategy parity` 774/774,
`buchar frontend` 2/2, `bubas compile` 15/15, `bubas frontend` 15/15. Under the
JIT: `pascalli` 99/99, `buchar` 774/774, `bubas` 15/15. All three runtime audits
pass: `check_runtime_abi.py` reports 243 described symbols agreeing with the
224-symbol baseline; `check_runtime_fragments.py` resolves 19 of 19 fragment
externals under the JIT, classifies the three adapters the BUCLE fragment
references as runtime-supplied, and reports all seven CRT-surface programs
clean; `check_runtime_ownership.py` holds the one-runtime-state invariant across
five programs plus the BUBAS type-id linkage. `--heaptrc` is unchanged over the
converted domain: `pascalli/string_functions` reports the same 24 allocations
and 0 frees as before the slice and its emitted allocation calls are identical
call-for-call; `buchar/t761_string_member_len` is balanced;
`pascalli/fixed_string_basic` gains one out-of-line function body
(`bucle_string_arc_from_bytes`), whose two `malloc` sites are the adapter's own
inlined copy of the allocation chain rather than a new dynamic allocation - the
per-function distribution is otherwise identical to the pre-change golden.
`git diff --check` clean.

**Remaining risk** - the two layout statements in `bucle_rt_string.h` and
`llvm_runtime_helpers.hpp` are kept in step by hand, as `bucle_rt_arc.h` already
is with `llvm_runtime_helpers.hpp` and `include/bucle/runtime/arc.hpp`:
`runtime_abi.schema.json` describes functions and globals, not aggregate
layouts, so no audit compares the spellings and a divergence would surface as a
wrong offset at run time rather than as a failing check. RUNTIME-7 owns that gap
for typed kernel pointers; this slice adds one layout to it while removing three
duplicate spellings. The five adapters are declared in `bucle_abi.json` with
provenance `ir` but are *defined* by whichever language owns the program, which
the descriptions cannot express - a reader of `bucle_abi.json` sees them as
BUCLE's and only the `doc` line says otherwise. `bucle_string_view_pos` still
searches with `strstr` and therefore ignores both lengths it is handed, faithful
to the IRBuilder body it replaces and wrong for a string with an embedded NUL;
the signature has room for a length-honouring search without an ABI change, and
no case observes the difference today. The PASCALLI string leaks
(`string_functions`, 24 allocations and 0 frees) are pre-existing, unchanged,
and unowned by this campaign.
