<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-3A - PASCALLI pilot

**Commit:** `bcbd82c6` (2026-08-20)

Fourth slice of the BUCLE/RUNTIME campaign, and the first real conversion.
`languages/pascalli/lowering/src/pascalli_runtime.cpp` fell from 627 lines to
96: three C17 translation units under `languages/pascalli/runtime/` now define
all twenty-five symbols it used to build with IRBuilder, and what remains is
fragment registration plus the call into the core, name-parameterized
fixed-string runtime - a Tier-B facility shared with BUCHAR rather than a
PASCALLI algorithm, and therefore RUNTIME-4/5's to convert. With the definers
went the dependency ordering the file documented in prose and enforced by the
order of its calls; a translation unit has no such rule, which is the point of
the campaign.

**Three fragments for three ABI clusters**, per DG-RT-B at its stated
granularity. `pascalli_string_rt.c` is the whole PascalString closure - alloc
reaches strings_init, which publishes the descriptor that names arc_destructor,
and from_literal, concat and copy all reach alloc - and cutting inside it would
reintroduce the ordering fragility the campaign exists to remove.
`pascalli_math_rt.c` holds the six scalar builtins, merged because they are one
builtin-table group whose residue in a program that calls one of them is five
three-instruction functions. `pascalli_set_rt.c` is the set bitset alone, so a
program using sets and no strings links one small fragment.

**A fragment that allocates needs the ARC object model in C.** It existed only
as C++ (`llvm_runtime_helpers.hpp`) and as documentation
(`include/bucle/runtime/arc.hpp`), so `bucle_rt_arc.h` joins
`bucle_rt_platform.h` in `src/compiler/backend/runtime/fragments/`. BUCLE owns
ARC, allocation, and the object layout, so a language fragment includes them
rather than restating them - LA1 and LA4, and the header RUNTIME-3B, 5 and 6
each need. It is the one part of the runtime ABI the description cannot
generate: `runtime_abi.schema.json` describes functions and globals, not
aggregate layouts, and extending it is the same schema/generator/audit change
RUNTIME-7 already owns for typed kernel pointers. Until then the header states
the layout once and names the two authorities it must track.

**The pilot found a defect in the mechanism, which is what a pilot is for.**
Clang stamps every function with the flags and the subtarget it was compiled
under, and both stamps make a fragment body un-inlinable into the generated code
that calls it - so a fragment and an IRBuilder definer were *not*
interchangeable after all. The `no-builtin-*` attributes are what actually
blocked it: the inliner refuses a callee whose `TargetLibraryInfo` differs from
the caller's, and nothing an IRBuilder definer generates disables a builtin, so
every fragment function was `cost=never: conflicting attributes` at every call
site. The `nobuiltin` marker on the call sites cost more still - it also stops
constant folding, so `pascal_round(3.7)` emitted a runtime `round` call where
the IRBuilder body folded to 4. `linkRequiredRuntimeFragments` now strips both,
and `target-cpu`/`tune-cpu`/`target-features`, from every function the link
touched, declarations included: the fragment declares `bucle_arc_alloc`, so
after the link that *is* the module's declaration and the ARC definer fills it a
moment later, handing an IRBuilder body a function object that still carries
clang's stamp.

Stripping does not weaken `-fno-builtin-*`. That flag pins what the *bitcode*
references, which is what `--check-runtime-fragments` enumerates and what
`jit.cpp` must resolve, and its work is finished once the bitcode is embedded;
after the link the body is an ordinary module function under the ordinary
optimizer, exactly where every IRBuilder-emitted `printf` and `pow` call has
always been, and `check_runtime_fragments.py` audits the resulting object's CRT
surface either way. Dropping the subtarget attributes is safe rather than merely
convenient: fragments are compiled with no `-march` and no `-mtune`, so they
name exactly the generic baseline the destination module's target machine
selects anyway. The defect was invisible in RUNTIME-2 because the kernels never
wanted inlining, the BUBAS print runtime is not hot, and PASCALLI is the only
harness that compares LLVM IR - the reason the slice statement chose it.

**An external is not automatically the host's problem**, and the JIT check had
to learn it. The string fragment calls `bucle_arc_alloc` and three siblings,
which no fragment provides and no process exports: they are filled by the
IRBuilder ARC definers into the same runtime module the fragment was linked
into, so asking the JIT for them would fail and would mean nothing.
`collectRuntimeFragmentExternals` is replaced by `collectRuntimeFragmentSurface`,
which partitions the union by asking the mechanism rather than a maintained
list - the externals are declared into a probe module,
`materializeBuiltinRuntime` runs over it, and whatever acquired a body is
runtime-supplied. 11 of 11 host-supplied externals resolve under the JIT; the
four runtime-supplied ones are reported and not looked up.

**Two conversions depart from the emitted IR, both deliberately and both
recorded at the function.** `pascal_string_insert`'s IRBuilder body called
`realloc` unconditionally and then *selected* between the returned pointer and
the original, keeping the original when the buffer was already large enough -
a use-after-free whenever `realloc` moves the block, with the returned pointer
leaked and the `memmove` writing through the dangling old one. The guard is the
condition the body already computes, so the C version restores its own intent;
no test observes the difference, which is why converting the domain is where it
surfaces. `pascal_trunc` drops its CRT `trunc` call because the conversion it
already performs truncates toward zero on its own, narrowing the CRT surface by
a name without changing a result. `pascal_sqrt` moves to `__builtin_sqrt` per
the platform header's stated policy - identical in value, differing only in
`errno`, which PASCALLI never reads. Everything else is faithful, including
where the emitted body is looser than a fresh implementation would be: `Copy`
and `Delete` still compute a negative offset for a 1-based position below 1.

**Two description defects, corrected rather than papered over.**
`kPascalStringTypeId` was described as `linkonce_odr+comdat` and has always been
emitted `internal`; RUNTIME-1 made the ARC registry per program, so `internal` is
now the right linkage and the description follows the source rather than the
other way round. And `write_cstr` was a BUCLE-owned unprefixed name that
PASCALLI alone emits and defines, taking a `PascalString` handle rather than the
NUL-terminated C string its name and its description claimed - the same drift
RUNTIME-2 found in the BUBAS print runtime. Its description moves to
`pascalli_abi.json`, `harvest_runtime_abi.py` carries it as the one unprefixed
PASCALLI-owned symbol, and the `bucle_rt_v1_` rename removes the exception by
construction. Neither correction changes a signature.

**What the conversion costs, measured.** Linking one cluster brings its whole
closure, so five symbols RUNTIME-0 marked `coverage: untested` are now emitted
(`string_free`, `copy_heap`, `eq`, `ref_capacity`, `ref_length_address`) and 87
of the 96 changed `expected.ll` goldens gain `bucle_arc_retain`, `release` and
`alloc`, which those five declare before being internalized. Nothing disappears
from any golden. At `-O 2` the cluster's unused members are dropped; the three
ARC functions are external and survive, a few hundred bytes of unreferenced
runtime per program. The gain is that five signatures are now checked against
emitted IR instead of read off the source. A targeted erase of link-introduced
unreferenced symbols would recover the cost and is worth reconsidering in
RUNTIME-6, where a cluster is ten times larger; RUNTIME-2 declined a DCE pass at
`-O 0` "for no gain", and that premise is what changed.

**Files changed** - new `languages/pascalli/runtime/pascalli_string_rt.c`,
`pascalli_math_rt.c` and `pascalli_set_rt.c`, and new
`src/compiler/backend/runtime/fragments/bucle_rt_arc.h`;
`languages/pascalli/lowering/src/pascalli_runtime.cpp` reduced to fragment
registration and the fixed-string call;
`src/compiler/backend/runtime/fragments/bucle_rt_platform.h` declares `realloc`,
`memcpy`, `memmove`, `memcmp`, `strstr` and `round` and wraps them;
`src/compiler/backend/runtime/runtime_fragment.cpp` and
`include/bucle/compiler/backend/runtime/runtime_fragment.hpp` add the attribute
strip and replace `collectRuntimeFragmentExternals` with
`collectRuntimeFragmentSurface`; `src/tools/bucle/commands/run_command.cpp`
reports the partition; `CMakeLists.txt` declares the three fragments, wires them
to the PASCALLI provider adapter, adds `bucle_rt_arc.h` to the fragment
dependency list and swaps `-fno-builtin-memcmp` (measured unnecessary) for
`-fno-builtin-round` (measured necessary);
`languages/pascalli/runtime/pascalli_abi.json` gains `write_cstr`, corrects the
type-id linkage and promotes five symbols to provenance `ir`;
`src/compiler/backend/runtime/bucle_abi.json` loses `write_cstr`;
`tests/runtime/harvest_runtime_abi.py` learns the one unprefixed language-owned
symbol and writes LF; `tests/runtime/check_runtime_fragments.py` extends
`ALLOWED_CRT` and adds two PASCALLI programs chosen for the CRT names they pull;
`tests/runtime/runtime_abi_baseline.json` re-recorded; 96
`tests/pascalli/cases/compile/*/expected.ll` goldens; `AGENTS.md` and `CLAUDE.md`
extend **LA4** with the fragment's three headers and the attribute
neutralization; `docs/references/phases/bucle-runtime.md`; `docs/todo.md`;
`docs/references/development/phase_index.md`; and this record.

**Generated files regenerated** - the 96 PASCALLI `expected.ll` goldens via
`test.py update pascalli compile --deep --force`, each parity-gated;
`tests/runtime/runtime_abi_baseline.json` via
`harvest_runtime_abi.py --write-baseline`;
`docs/references/development/phase_index.md` via
`python tests/docs/generate_phase_index.py`. The three fragment sources are not
listed in `languages/pascalli/manifest.json`, following `buchar_linalg_rt.c` and
`bubas_rt.c`: `handwrittenBuildFiles` is the provider adapter's C++ source list,
so a `.c` compiled to bitcode cannot go there without being compiled into the
compiler itself. No `bucle gen`/`bucle submit` step is involved;
`test.py idempotence --language pascalli` confirms 13 files idempotent and 76
indexed files matching the stable tree.

**Validated** - dev preset reconfigured and rebuilt clean, no warnings.
`test.py run pascalli compile --strategy parity --deep --jobs auto` 99/99, which
is the gate the goldens were accepted behind; `bubas compile --strategy parity`
15/15; `buchar compile --strategy parity --jobs auto` 774/774 and
`buchar frontend` 2/2. `buchar compile --strategy hardcoded --deep` 770/774,
failing on exactly the four goldens RUNTIME-1 recorded as stale (`t583`, `t584`,
`t585`, `t761`) and no others. JIT: `pascalli compile --execution jit --jobs 1`
99/99 twice. `bucle run --check-runtime-fragments` reports 11/11 host-supplied
externals resolved across five fragments and names the four runtime-supplied
ones. `check_runtime_fragments.py` passes both halves on six programs across
three languages. `check_runtime_ownership.py` passes on five programs.
`check_runtime_abi.py` reports 261 described symbols agreeing with the
240-symbol baseline, and `harvest_runtime_abi.py --check-baseline` reports no
drift over 639 harvested modules against the re-recorded baseline. `--heaptrc`
reports byte-identical allocation and free counts to the pre-change compiler on
four string-heavy programs. `validate_agent_docs.py` OK.

**Remaining risk** - the `bucle run` output-reordering flakiness under parallel
load that RUNTIME-2 recorded is unchanged and is why the JIT suites are run
single-jobbed; measured on 60 concurrent runs of `goto_loop`, the pre-change
compiler misorders 4 and the post-change compiler 2, so the slice neither caused
nor cured it. The three ARC functions the string cluster drags into 87 modules
are dead weight in programs that never release a string, quantified above and
left to RUNTIME-6 to decide on. `bucle_rt_arc.h` states the ARC layout by hand
because the description cannot generate an aggregate, so it has to be changed
together with `llvm_runtime_helpers.hpp` and `include/bucle/runtime/arc.hpp`
until RUNTIME-7 extends the schema; the ARC ownership audit is what would catch
a divergence. String literals inside a fragment reach the emitted module under
MSVC-mangled COMDAT names (`??_C@_06ICGJLFIM@string?$AA@`), which is what clang
emits for this target and is visible in every changed golden; it is cosmetic and
folds correctly across fragments. The three PASCALLI error-diagnostic cases with
no `expected.ll` still have none - `--force` created empty and near-empty
goldens for them and they were removed, because expanding golden coverage is not
this slice's job.
