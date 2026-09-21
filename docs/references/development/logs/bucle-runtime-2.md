<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-2 - the fragment mechanism

**Commit:** `761f64d0` (2026-08-19)

Third slice of the BUCLE/RUNTIME campaign, and the scalability unlock. A runtime
domain can now be authored in C17, compiled to compiler-matched bitcode by the
build, and embedded in the compiler as a **runtime fragment**; adding a domain
becomes writing a function rather than extending a declarer-before-definer
graph. The BUCHAR/5-8b one-off that already did this for the linear-algebra
kernels is generalized into the mechanism rather than duplicated.

A fragment is one C translation unit plus the ABI symbols it declares it
provides. `linkRequiredRuntimeFragments` links one into a module only when that
module has declared one of those symbols and left it empty - the same condition
every IRBuilder definer uses, which is what makes a fragment and a definer
interchangeable to the module that needs the symbol, and what lets a domain
convert one symbol at a time. It is called from `materializeBuiltinRuntime`, so
the program's single runtime module and a standalone non-unit emission reach it
by one path and neither acquires a special case.

**Internalization is keyed on requirement, not on the ABI set.** Implementing
"internalize everything not in the ABI set" literally would keep every kernel of
a linked fragment external, so the 24 a program does not call would survive into
`program_runtime.obj`. The rule adopted is the stricter one the old
`materializeBucharLinalgRuntime` already applied: a provided symbol the module
declared stays external, everything else the link brought in is internalized,
and the ordinary optimizer removes what is unreachable. No DCE pass is added at
`-O 0`, because emitted `-O 0` IR is the runtime ABI audit's ground truth.

**The platform header pins the CRT surface by declaring it, not by including
it.** On the MSVC target `<stdio.h>` does not declare `printf`; it defines it as
an inline over `__stdio_common_vfprintf` through `__acrt_iob_func`, so including
it would silently widen a fragment's emitted surface past what the IRBuilder
materializers emit and past what `jit.cpp` resolves. `bucle_rt_platform.h`
therefore declares `malloc`, `free`, `memset`, `pow` and `printf` itself, and
`BUCLE/TOOLCHAIN` rewrites that one file rather than every fragment. Its
wrappers are `always_inline` for a second reason: HEAPTRC's redirect pass is
keyed on the called function's name, so an out-of-line wrapper would make a
fragment's allocations invisible to `--heaptrc` while looking correct. Two
compile flags follow from the same rule and were chosen on measurement:
`-fno-builtin-printf` and `-fno-builtin-pow` stop clang rewriting `printf` into
`putchar` and `pow` into `llvm.pow`, while `-fno-builtin` wholesale is rejected
because it also stops `memset` being recognized and costs the dense kernels
their vectorization.

**JIT symbol resolution, measured rather than assumed.** `jit.cpp` gains
`DynamicLibrarySearchGenerator::GetForCurrentProcess`, keeping the three
hand-defined Windows stdio thunks, which still win because a JITDylib's own
definitions are found before its generators run. With the generator disabled and
the compiler rebuilt, the BUBAS suite still passes 15/15 under `--execution jit`:
the object linking layer's memory manager already falls back to an in-process
search while it links. The generator is therefore not a repair - it states the
policy instead of inheriting it from an object-layer default, and unlike that
fallback it answers a bare `lookup`, which is what makes the enumeration
checkable. Disabled, `bucle run --check-runtime-fragments` reports 5 of 6
externals unresolved; enabled, 6 of 6.

That check lives on the existing `run` command because the fragment registry is
populated by the language composition adapters, so a separate test binary would
have to link every provider and LLVM a second time; and it has to run inside the
compiler at all because on Windows `printf` is not an exported symbol of
anything, so no out-of-process approximation of JIT resolution gives the right
answer.

**Both acceptance proofs landed.** The kernel fragment moved onto the mechanism
with its emitted IR unchanged - identical defined-function set, identical CRT
surface, only attribute-index noise in the diff. The BUBAS print and `pow`
runtime became `languages/bubas/runtime/bubas_rt.c` and its five IRBuilder
definers are deleted, so a BUBAS program's runtime module is now assembled from
a fragment and from sixteen IRBuilder-materialized symbols at once - the mixed
state every later slice lives in, proved at forty lines rather than at five
thousand.

**The revived file's behaviour had drifted from the emitted runtime's**, which
is the failure mode of a file nothing compiles. `bubas_runtime.cpp` took a
`const char*` in `print_string` where lowering has always passed a `BubasString`
payload, and tracked a 14-column tab zone where the emitted runtime has always
printed one tab. The emitted behaviour is authoritative, and `bubas_abi.json` is
corrected to describe it. Neither correction changes a signature, so the ABI
baseline is untouched; LLVM's opaque pointers are why the harvest could not have
caught the first one.

**Files changed** - new
`include/bucle/compiler/backend/runtime/runtime_fragment.hpp`,
`src/compiler/backend/runtime/runtime_fragment.cpp`,
`src/compiler/backend/runtime/fragments/bucle_rt_platform.h`,
`src/gen/embed_bitcode.py` (the 5-8b embedder, namespace parameterized) and
`languages/bubas/runtime/bubas_rt.c`; deleted
`languages/buchar/lowering/runtime/embed_bitcode.py` and
`languages/bubas/runtime/bubas_runtime.cpp`; `CMakeLists.txt` replaces the
hand-written 5-8b block with `bucle_add_runtime_fragment` and adds the new core
source; `src/compiler/backend/runtime/llvm_runtime.cpp` calls
`linkRequiredRuntimeFragments`; `src/compiler/backend/llvm/jit.cpp` and
`include/bucle/compiler/backend/llvm/jit.hpp` add the process-symbol generator,
a shared `makeJIT`, and `resolveSymbolsInJIT`;
`src/tools/bucle/commands/run_command.cpp` adds `--check-runtime-fragments`;
`languages/buchar/lowering/runtime/buchar_linalg_rt.c` reaches the CRT through
the platform header; `languages/buchar/lowering/src/buchar_runtime.cpp` and
`languages/bubas/lowering/src/bubas_runtime.cpp` register fragments and lose
their definers; `languages/bubas/runtime/bubas_abi.json` and
`languages/bubas/manifest.json`; new
`tests/runtime/check_runtime_fragments.py`; `AGENTS.md` and `CLAUDE.md` extend
**LA4**; `docs/references/phases/bucle-runtime.md`; `docs/todo.md`;
`docs/references/development/phase_index.md`; and this record.

**Generated files regenerated** - `docs/references/development/phase_index.md`
via `python tests/docs/generate_phase_index.py`. `bucle gen --language bubas`
was run after the manifest edit and changed no submitted product, so no
`bucle submit` step is involved.

**Validated** - dev preset reconfigured and rebuilt clean, no warnings.
`test.py run buchar compile --strategy parity --jobs auto` 774/774;
`pascalli compile --strategy parity --deep` 99/99, which is the proof that all
96 PASCALLI `expected.ll` goldens are byte-identical; `bubas compile --strategy
parity` 15/15. JIT: `--execution jit --jobs 1` 15/15 BUBAS and 99/99 PASCALLI.
`bucle run --check-runtime-fragments` reports 6/6 externals resolved across the
two fragments, and 5/6 unresolved when the process-symbol generator is disabled,
so the check has teeth. `check_runtime_fragments.py` passes both halves on four
programs across three languages. `check_runtime_ownership.py` passes on five
programs. `check_runtime_abi.py` reports 261 described symbols agreeing with the
235-symbol baseline, and `harvest_runtime_abi.py --check-baseline` reports no
drift over 639 harvested modules - so no runtime symbol appeared, disappeared or
changed signature. `--heaptrc` reports a clean balance on four programs whose
allocations happen inside the kernel fragment, including cross-module.
`validate_agent_docs.py` OK.

**Remaining risk** - the kernel fragment does not include its generated
`buchar_rt_abi.h`, so DG-RT-C's signature guarantee holds for the BUBAS fragment
and not for the kernels; the reason is that the descriptions spell every kernel
buffer `ptr` and the generated prototypes would be incompatible rather than
merely coarser, and the fix belongs with RUNTIME-7. Recorded in `docs/todo.md`.
The fragment source is not listed in `languages/bubas/manifest.json`, following
`buchar_linalg_rt.c`: `handwrittenBuildFiles` is the provider adapter's C++
source list, so a `.c` compiled to bitcode cannot go there without being
compiled into the compiler itself. The `ALLOWED_CRT` set in
`check_runtime_fragments.py` is a stated allowlist, so it will need extending
whenever a converted domain legitimately reaches a new CRT entry point - which
is the intent, but it means the audit reports a widening as a failure the author
must justify rather than silently. Beyond that: the four stale BUCHAR `--deep`
goldens (`t583`, `t584`, `t585`, `t761`) noted by RUNTIME-1 are unchanged and
still fail identically, and the `bucle run` output-reordering flakiness under
parallel load is why the JIT suites were run single-jobbed.
