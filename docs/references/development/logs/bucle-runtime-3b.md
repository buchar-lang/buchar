<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-3B - BUBAS completion

**Commit:** `a8f7fe74` (2026-08-20)

Fifth slice of the BUCLE/RUNTIME campaign, and the one that finishes a language.
`languages/bubas/lowering/src/bubas_runtime.cpp` fell from 489 lines to 58: two
C17 translation units under `languages/bubas/runtime/` now define all
twenty-one symbols BUBAS emits, and what remains is two `registerRuntimeFragment`
calls. There is no `registerLanguageRuntime` call at all - BUBAS has no shared
Tier-B facility to call into the way PASCALLI has the fixed-string runtime, so
`materializeBuiltinRuntime` simply finds no `bubas` callback to run. BUBAS is
the first language whose runtime is entirely C, which is the shape RUNTIME-5/6
are aiming BUCHAR at.

**Two fragments, and the boundary is the payload layout.** `bubas_string_rt.c`
is every symbol that reads or writes a `BubasString` - the allocation chain, the
two derivations, and the five BASIC builtins that produce or consume a string -
so the layout has exactly one C spelling. `bubas_rt.c` is the scalar surface,
which touches no payload and is what a BUBAS program with no strings links
alone. That moved `bubas_print_string` *out* of the RUNTIME-2 fragment and into
the string one: it takes a payload and reads its `data` field, and having it on
the wrong side of the boundary is exactly what forced RUNTIME-2 to spell
`struct BubasString` twice. That duplication is what this slice ends.
`bubas_input_number` went the other way, into the scalar fragment - it reads
into a stack slot and knows nothing about strings - so even the input surface
splits along the layout boundary rather than along the BASIC keyword.

**The platform header absorbed the widening, which is what it is for.** BUBAS
reaches materially more CRT than PASCALLI did: `scanf`, `snprintf`, `atof`,
`strcmp`, `strlen`, `rand`, `srand` and `exit`. Each is declared once in
`bucle_rt_platform.h` and reached through a wrapper, so `BUCLE/TOOLCHAIN` still
changes one file and `jit.cpp` still sees a surface somebody wrote down. One of
them could not be a wrapper: `scanf` takes its field width *inside* the format
string, where a `size_t capacity` parameter cannot reach, so
`BUCLE_RT_READ_WORD(buffer, max_chars)` is a macro. Every caller's buffer is a
fixed-size array, so the width is a literal at every call site anyway, and the
CRT surface stays pinned to one symbol exactly as a wrapper pins it. The
measurement confirms the whole surface: the two fragments' undefined externals
are precisely the declared names and nothing clang invented, and 19 of 19
host-supplied externals across five fragments resolve under the JIT.

**The type-id cache changed linkage, and the audit changed with it.** RUNTIME-1
asserted `LinkOnceODR + COMDAT` on `kBubasStringTypeId`, because the IRBuilder
definers materialized a copy of the cache into every module and the COMDAT fold
was what collapsed them onto one registry slot. A file-scope `static` in C is
`internal`, and since RUNTIME-1 gave the program one runtime module that is now
the right answer - the same one `kPascalStringTypeId` reached in RUNTIME-3A.
`check_runtime_ownership.py` asserts `internal` instead, and what it protects
changed with it: no longer the folding of duplicates, but that the cache never
acquires external linkage, which a program with more than one runtime module
would see as two of them.

**Three description defects, corrected rather than papered over**, continuing
what RUNTIME-2 and RUNTIME-3A already found in this file. `input_number` was
described as sharing a static input buffer with `read_string` and never has: the
emitted body allocas its destination, and the buffer is `read_string`'s alone.
Its state class moves from `module` to `crt` and the `stateNotes` paragraph is
rewritten around the one buffer that exists. `print_tab` was classed `none`
while printing through stdio, with `print_newline` beside it already `crt`. And
`string_arc_destructor` was described as impossible to internalize because the
descriptor takes its address, which the emitted IR contradicts in every module -
it is `define internal` before and after this slice. The identical sentence is
still in `pascalli_abi.json`, where RUNTIME-3A left it; it is a one-line
correction for whichever slice touches that file next, and is not taken here.

**What the conversion costs, measured.** Every BUBAS program declares
`bubas_rng_init`, so every BUBAS program links the scalar cluster whole: `sgn`,
`rnd`, `pow`, `input_number` and `error` reach emitted IR whether called or not.
RUNTIME-3A recorded this effect on definitions; here it reaches *declarations*
too, because `error` calls `exit` and `input_number` calls `scanf`, so both
names enter the `-O 0` declaration set of a program that does neither. At `-O 2`
the unused members are dropped. The gain is the two symbols RUNTIME-0 marked
`coverage: untested` - `bubas_sgn` and `bubas_string_cmp`, reachable from the
lowering tables but called by no case - whose signatures are now checked against
emitted IR instead of read off a materializer. That is the entire baseline diff:
two added lines, nothing removed, across 639 harvested modules.

**Faithfulness.** Every conversion reproduces the emitted body, including where
it is looser than a fresh implementation would be. `RND` still scales `rand()`
by 2^-31 rather than by `RAND_MAX + 1`, so on a CRT whose `RAND_MAX` is 32767
the result is confined to `[0, 2^-16)`; neither reader checks its conversion
count, so a failed `INPUT` still yields whatever the destination held; `CHR$`
still wraps a code outside 0..255 rather than rejecting it; `read_string` still
truncates at 255 characters. Each is a BUBAS language decision and none is a
conversion's to make - the deviations RUNTIME-3A allowed itself were a
use-after-free and a dead call, not behaviour a program can see. The one
departure here is shape rather than behaviour: `bubas_error` writes its message
in three calls where the emitted body used one `printf` with an embedded
conversion, because the platform door offers text and integer printing rather
than a format string. The bytes reaching stdout are identical.

**Files changed** - new `languages/bubas/runtime/bubas_string_rt.c`;
`languages/bubas/runtime/bubas_rt.c` gains `sgn`, `rnd`, `rng_init`,
`input_number` and `error` and loses `print_string` and its copy of the payload
layout; `languages/bubas/lowering/src/bubas_runtime.cpp` reduced to two fragment
registrations; `src/compiler/backend/runtime/fragments/bucle_rt_platform.h`
declares `strcmp`, `strlen`, `atof`, `rand`, `srand`, `snprintf`, `scanf` and
`exit` and adds the wrappers plus the `BUCLE_RT_READ_WORD` macro;
`CMakeLists.txt` declares the `bubas_string_rt` fragment and wires both to the
BUBAS provider adapter; `languages/bubas/runtime/bubas_abi.json` corrects the
type-id linkage, three state classes and the `stateNotes`, and promotes
`bubas_sgn` and `bubas_string_cmp` to provenance `ir`;
`tests/runtime/check_runtime_ownership.py` asserts `internal` on the type-id
cache and records why the invariant changed;
`tests/runtime/check_runtime_fragments.py` moves eight CRT names into the
platform-header group of `ALLOWED_CRT` and adds a BUBAS string program, so both
BUBAS fragments are audited; `tests/runtime/runtime_abi_baseline.json`
re-recorded; `docs/references/phases/bucle-runtime.md`; `docs/todo.md`;
`docs/references/development/phase_index.md`; and this record.

No manifest change: `languages/bubas/manifest.json` has listed neither fragment
source since RUNTIME-2 removed the orphaned `runtime/bubas_runtime.cpp` entry,
following `buchar_linalg_rt.c` and the PASCALLI fragments -
`handwrittenBuildFiles` is the provider adapter's C++ source list, so a `.c`
compiled to bitcode cannot go there without being compiled into the compiler
itself. `AGENTS.md`/`CLAUDE.md` are unchanged: **LA4** already states the
fragment's three headers and the attribute neutralization, and this slice adds
no rule.

**Generated files regenerated** - `tests/runtime/runtime_abi_baseline.json` via
`harvest_runtime_abi.py --write-baseline` (242 symbols over 639 modules);
`docs/references/development/phase_index.md` via
`python tests/docs/generate_phase_index.py`. No `bucle gen`/`bucle submit` step
is involved; `test.py idempotence --language bubas` confirms 9 files idempotent
and 47 indexed files matching the stable tree. No golden changed anywhere: BUBAS
compares stdout only, and the PASCALLI and BUCHAR trees are untouched by a
BUBAS-only fragment split.

**Validated** - dev preset reconfigured and rebuilt clean, no warnings.
`test.py run bubas compile --strategy parity` 15/15 (three string cases carry a
pre-existing `harness.skip` and did before this slice);
`bubas compile --strategy parity --execution jit --jobs 1` 15/15, which is the
run that matters for `rnd` because the JIT draws from the compiler process's own
`rand`. `pascalli compile --strategy parity --deep --jobs auto` 99/99 and
`pascalli compile --execution jit --jobs 1` 99/99, which is what proves the
platform-header change added declarations and moved no PASCALLI instruction -
PASCALLI is the only harness comparing LLVM IR. `buchar compile --strategy
parity --jobs auto` 774/774 and `buchar frontend` 2/2. `buchar compile
--strategy hardcoded --deep` 770/774, failing on exactly the four goldens
RUNTIME-1 recorded as stale (`t583`, `t584`, `t585`, `t761`) and no others;
`t583` was re-run alone and its diff is the RUNTIME-1 string-runtime staleness,
unrelated to BUBAS. `bucle run --check-runtime-fragments` reports 19/19
host-supplied externals resolved across five fragments and names the four
runtime-supplied ones. `check_runtime_fragments.py` passes both halves on seven
programs across three languages. `check_runtime_ownership.py` passes on five
programs plus the type-id linkage assertion. `check_runtime_abi.py` reports 261
described symbols agreeing with the 242-symbol baseline, and
`harvest_runtime_abi.py --check-baseline` reported the two-line addition above
and nothing else before the baseline was re-recorded. `--heaptrc` reports
byte-identical allocation and free counts on eight BUBAS programs against a
compiler rebuilt from the pre-change sources - 2/42/32/2 allocations on
`t01`/`t09`/`t12`/`t16` and no heap traffic on the other four, before and after.
`test.py idempotence --language bubas` OK. `validate_agent_docs.py` OK.

**Remaining risk** - a BUBAS program still never releases a string: `--heaptrc`
reports `frees=0` on every string program, before and after this slice. That is
the language's ARC policy and not the runtime's, and converting the runtime
neither caused nor cured it. The `bucle run` output-reordering flakiness
RUNTIME-2 recorded is unchanged and is why the JIT suites are run single-jobbed.
`bubas_error` calls `exit`, so a BUBAS runtime error under `bucle run`
terminates the compiler process; that was true of the IRBuilder body too and is
a `bucle run` question rather than a conversion one. The scalar cluster's
uncalled members are dead weight in every BUBAS program, quantified above and
left to RUNTIME-6 to decide on together with PASCALLI's. `bucle_rt_arc.h` still
states the ARC layout by hand and must track `llvm_runtime_helpers.hpp` and
`include/bucle/runtime/arc.hpp` until RUNTIME-7 extends the schema; BUBAS is now
a second fragment depending on it, so the ARC ownership audit covers two
languages rather than one. String literals inside a fragment still reach the
emitted module under MSVC-mangled COMDAT names, so `kBubasStringDesc` now names
`??_C@_0N@LBICOLEM@bubas_string?$AA@` where it named `.str.bubas_typename`;
cosmetic, invisible to the BUBAS goldens, and the same effect RUNTIME-3A
recorded.
