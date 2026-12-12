<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-8 - an allocation failure is a diagnostic, not an access violation

**Commit:** `645874b4` (2026-08-27)

`BUCLE/HARN-7` built the instrument and `BUCLE/HARN-9` proved the exit-code
channel reports faithfully. What both measured is that a compiled program
crashed on almost every allocation failure it could have. This is the repair.

## The measurement corrected HARN-7's reading

`t649_linalg_sparse_ops` crashing at 26 of 34 injection points was recorded as a
sparse-kernel finding. Swept over whole programs it is not:

| program | allocations | crashed, before | after |
| --- | --- | --- | --- |
| four-line BUCHAR string concatenation | 12 | 5 | 0 |
| nine-line BUCHAR dynarray/list/set | 7 | 6 | 0 |
| PASCALLI `string_aliasing` | 5 | 3 | 0 |
| `t649_linalg_sparse_ops` | 34 | 26 | 0 |

The crash rate was *higher* in a program that does nothing but concatenate two
strings, because the numerical kernels were the only code in the repository
already routing allocations through a checked door. The eight survivable
allocations in `t649` were the eight landing in `bucle_rt_ws_take`.

Two of the classes needed no fault injection at all. On an ordinary build,
`a.resize(1000000000000)` was an access violation - a plain out-of-memory on a
plausible input - and `a.resize(2305843009213693952)` wrapped `2^61 * 8` to zero,
reallocated nothing, and zero-filled `2^64` bytes. Both now report and exit 1.

## Forty-one sites, and where they actually were

| origin | sites | checked before |
| --- | --- | --- |
| `bucle_rt_ws_take` and its two doors | 32 | **32** |
| `bucle_rt_alloc` / `_alloc_zeroed` / `_realloc`, called directly | 30 | 0 |
| `bucle_arc_alloc` | 12 | 2 (`buchar_direct_rt.c`, from `BUCHAR/7-2B2`) |
| `Op::New` in `bir_to_llvm.cpp` | 1 | 0 |

`HARN-7` concluded that "the hole is not in the runtime but in what lowering
emits around it" and parked the repair behind `DG-5-D`. The crash does surface in
lowering-emitted code - `bucle_string_arc_data(s)` on the null a failed
constructor returned - but **lowering emits no allocation except `Op::New`**: it
only ever consumes a handle a runtime fragment produced. Every failure therefore
has exactly one origin, and that origin is inside the runtime, where a diagnostic
can be issued with no surface-language channel existing to receive it. That is
what made `DG-RT-L` decidable now rather than after `DG-5-D`.

`bucle_arc_alloc` was never the defect. `BUCHAR/7-2B2` had already hardened it to
validate the registry index, reject an unregistered descriptor and return null on
a failed malloc, exactly as `include/bucle/runtime/arc.hpp` has always promised.
Ten of its twelve callers stored that null in a struct pointer and dereferenced
it on the next line.

## The shape

`DG-RT-L` resolved to option (a): trap at the origin, following the idiom
`buchar_dynarray_oob` and `bucle_arith_divide_by_zero` already set.

`bucle_oom_rt.c` is the fifth fragment BUCLE owns outright, providing
`bucle_rt_out_of_memory(site)` and `bucle_rt_extent_error(site, count)`. A
fragment of its own on `DG-RT-B`'s closure rule, argued the opposite way from
`bucle_arith_rt`'s: practically every program links this one, so what matters is
that it stay two symbols over two platform doors rather than avoid a neighbour's
surface.

`bucle_rt_alloc.h` is the checked door, and a header of its own rather than more
lines in `bucle_rt_platform.h` because it calls symbols declared in the
*generated* `bucle_rt_abi.h`, and the platform header is the one file
`BUCLE/TOOLCHAIN` rewrites to swap a C runtime. `bucle_rt_workspace.h` is the
precedent for the shape.

Every door is `always_inline`, and that is load-bearing rather than a
preference: HEAPTRC's redirect and `--fault-alloc`'s injection are module passes
keyed on the *called function's name*, so they see an allocation only while the
call site still literally reads `malloc`. An out-of-line checked wrapper would
have made every converted allocation invisible to the instrument that produced
this phase's own measurement.

The counted doors carry `bucle_rt_ws_take`'s `count < 0` and
`n > SIZE_MAX / size` tests (`DG-RT-N`), so the byte-count wrap dies at the same
place as the null dereference. Checked `realloc` matters twice over: `p =
realloc(p, n)` *loses* the old block when realloc returns null, so an unchecked
failure there leaked before it crashed.

`bucle_arc_alloc_checked` wraps rather than replaces. The null-returning form
stays exactly as `arc.hpp` describes it, because `buchar_direct_rt.c` and every
workspace kernel depend on that null to be failure-atomic - they have a status
channel and `RUNTIME-7C`'s reporting policy is unchanged.

## Three more defects, found by scanning rather than by a case

- `bucle_arc_register_type` had no capacity check. Type 65 wrote a pointer past
  the end of `bucle_arc_registry` - corruption rather than a diagnosable failure,
  and `bucle_rt_workspace.h` names this very global as the anti-pattern its own
  checked capacity was written against. The bound is now `kArcRegistryCapacity`,
  stated once and compared against by every reader. It is deliberately not
  raised: `1-16`, `1-17` and `1-18` are about to put pressure on it that the
  sequencing note wants visible.
- `bucle_arc_release` and `bucle_arc_type_desc` read the registry with no bound
  and no null test, then dereferenced the result. A wild pointer or a
  use-after-free supplies that id. A bad id now skips the destructor rather than
  trapping: the block is being freed either way, and turning a corrupted header
  into a diagnostic at teardown would report the symptom at a site that did not
  cause it.
- `bucle_arc_type_id` and `bucle_arc_refcount` had no null guard, unlike `retain`
  and `release`. Each now answers the zero value, which is the answer the
  question has.

The ARC definers are declarers now, so `materializeBuiltinRuntime` links
fragments a third time after them. It costs nothing: a fragment with no empty
declaration left to fill is skipped without being parsed, and in practice
`bucle_oom_rt` is already linked by the first pass.

## The verdict contract, restated by the maintainer

`HARN-7` made a marked case **fail** under `--execution jit`, believing an access
violation there reached the harness as exit 0. `HARN-9` measured `0xC0000005` at
every injection point in both modes and corrected `docs/cli/run.md`, but left the
refusal standing. What it produced was a `[FAIL]` with no defect behind it.

The maintainer restated the contract during this phase, and
`tests/harness/README.md` now carries it: **a `[FAIL]` names a defect that must
be fixed**, and there are exactly six outcomes - expected data, wrong data,
expected error, unexpected error, a leak, a segfault - with a leak and a segfault
never accepted, under `--emit exe` or the JIT alike. There is no seventh. A lane
that cannot run is a `[SKIP]` with its reason printed, which is what `exe_only`
already did; a `[FAIL]` no fix can clear teaches a reader to ignore red.

So the sweep now runs under the JIT too, against **one golden**, because the
classification is a property of the emitted program rather than of how it was
executed - and a difference between the two modes would itself be a parity
defect (P6). A JIT sweep needs no separate compile and no probe directory:
`bucle run --fault-alloc N --heaptrc` compiles in memory and executes in one
process, so `fault.sweep` accepts a `None` compile command. All four marked cases
pass under the JIT against goldens recorded from the exe.

The lane also asserts the property instead of recording it. `HARN-7` recorded a
classification because the property did not hold; it does now, so any run
classified `crash` fails the case. The golden stays as the record of which
language-level operation each allocation belongs to.

## Validated

Both LLVM-MinGW Release Dev and Stable presets configure and build. BUCHAR
compile parity 884/886 on Dev, 884/886 on Stable, and 884/886 under
`--execution jit` - the same two cases in all three, `t286` and `t902`, which are
`BUCLE/HARN-9`'s pre-existing `DYNARRAYVALUEINIT-B3b-(3)` ARC over-release and
are unrelated to this phase. Before it, the JIT lane was 880/886, the extra four
being the marker refusal. **Every remaining failure in the suite now names a real
codebase defect**, which is the contract above.

BUCHAR frontend 2/2; PASCALLI compile 101/101 and frontend 36/36; BUBAS compile
17/17 and frontend 15/15. Harness self-tests 55/55, including four rewritten for
the asserted property and two new ones covering the JIT sweep - that it runs one
process per injection point, and that a JIT access violation is scored exactly as
an exe one.

Runtime fragment, ABI and ownership audits pass on Dev and Stable; the harvested
baseline grows from 343 to 345 symbols, the two being the new reporters.
`test.py idempotence --language buchar --build dev` idempotent, 66 indexed files
matching the stable tree. `validate_agent_docs.py` OK; `git diff --check` clean.

Directly measured, per the table above: 0 crashes across 58 injection points that
previously produced 40, plus the three no-injection cases -
`a.resize(1000000000000)`, `a.resize(2^61)` and `a.resize(-3)` - each now a
located diagnostic and exit 1.

**Files changed.** New `src/compiler/backend/runtime/fragments/bucle_oom_rt.c`
and `bucle_rt_alloc.h`; `bucle_abi.json` (the `oom` domain and its two symbols),
`runtime_fragment.cpp` (registration), `CMakeLists.txt` (the fragment, the
header dependency, the `bucle_runtime` target); `llvm_runtime.cpp` (the capacity
constant, the extent trap emitter, four hardened ARC bodies, the third link
pass); `lower_ops.cpp`/`.hpp` (`impl_emit_nonnull_guard` and the `Op::New` call
site); the forty converted call sites across `bucle_io_rt.c`,
`bucle_string_rt.c`, `buchar_collections_rt.c`, `buchar_sparse_rt.c`,
`buchar_string_rt.c`, `pascalli_string_rt.c`, `bubas_string_rt.c`;
`tests/harness/bucle_harness/fault.py`, `languages/behavior.py`,
`languages/buchar.py`, `selftest/test_fault.py`, `tests/harness/README.md`;
`tests/runtime/runtime_abi_baseline.json`; `t649`'s golden, three new markers
and their goldens; `AGENTS.md`/`CLAUDE.md` (LA4's header list); phase tracking.

**Generated files regenerated.** `bucle gen` for buchar, pascalli and bubas
before the first Dev build, per the stale-`out/generated` rule. No canonical
language input changed, so no `bucle submit` was required and no generated
product moved. `runtime_abi_baseline.json` regenerated with
`harvest_runtime_abi.py --write-baseline`.

**Remaining risk.** A null ARC handle that was never allocated is out of scope
and still faults: `buchar_dynarray_dimension` carries the comment "must keep
failing loudly on a null array", so the hoisted-null path of `5-22` is a
deliberate current design rather than an oversight, and strings are already
null-safe end to end. It wants a phase of its own, and it is now the largest
remaining member of the segfault class.

`a.resize(-3)` changing from a silent extent of -3 to a trap is a visible
behaviour change (`DG-RT-N`). No golden moved, so nothing in the corpus depended
on the old behaviour - but a BUCHAR program that passed a negative extent
deliberately would now terminate.

Only four cases carry `expect_alloc_fault`, and each sweep is one process per
allocation per mode per execution - 49 allocations, so roughly 200 runs. The
200-allocation cap still guards the suite, but marking many more cases would be
felt in wall time before it was felt in coverage.

`kArcRegistryCapacity` is still 64 and now traps rather than corrupting. That is
strictly better and still a ceiling; `1-16` and `1-17` will reach it, and raising
it is a separate decision with the pressure now visible rather than latent.

The three sub-second `local/playground/buchar/rt8/` probes were removed. The
`t649` `expected.stdout.txt` shows as modified in `git status` with an empty
`git diff` - a stat-cache artifact of the golden writer rewriting identical
content, not a change.
