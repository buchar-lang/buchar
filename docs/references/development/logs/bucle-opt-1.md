<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/OPT-1 - middle-end pass pipeline and a purity channel

**Commit:** `0eece1f8` (2026-08-07)

BUCLE ran no middle-end LLVM pass pipeline at all: `OptLevel` reached only
`llvm::CodeGenOptLevel` on the TargetMachine, so `-O0` and `-O3` produced
identical IR and every optimisation that is not instruction selection was
absent for all three languages. Both halves specified by the phase shipped, and
a third piece the phase did not anticipate had to ship with them.

**The headline result, on the phase's own example.** For
`sin(x)*cos(x) + sin(x)*cos(x)*sin(x)*cos(x)`, six `sin`/`cos` calls fold to
two. `-O0` correctly skips the middle end and keeps six. Hardcoded and dynamic
lowering produce byte-identical `.ll` (P6), which is expected because both modes
share the backend, and was verified rather than assumed.

**The errno gate, resolved by measuring instead of arguing.** The phase left
open whether `memory(none)` on libm — an `-fno-math-errno` claim — is
acceptable. LLVM 23 has an `errnomem` memory-effect location that looked like it
might model errno honestly *and* allow the fold. It does not:

| Attribute on `sin`/`cos` | `early-cse` | `default<O2>` |
| --- | --- | --- |
| `memory(none)` | **6 → 2** | **6 → 2** |
| `memory(errnomem: write)` | 6 → 6 | 6 → 6 |
| `memory(argmem: none, errnomem: write)` | 6 → 6 | 6 → 6 |

The mechanism behind that table is narrower than "errno blocks CSE", and the
precise version matters because it is what decides which names need annotating.
An `errnomem`-writing call bumps EarlyCSE's memory generation and invalidates
previously recorded call results, so two identical *adjacent* calls still fold
while any intervening math call breaks the chain — which is exactly why the
interleaved `sin`/`cos` rows fold nothing. Realistic numeric expressions
interleave, so the fold survives only in the trivial case and collapses in the
case worth optimising. The choice is therefore effectively binary and was made
in favour of the numerics; the option analysis is in `docs/visions.md`, not
here. A related discovery: LLVM's own libm inference
stamps `memory(errnomem: write)` on `sin`/`cos` unprompted, and would have
silently defeated the phase had it overridden the language's claim. It
intersects rather than overrides, so `memory(none)` survives — verified in the
emitted IR, not inferred from the source.

**Purity lives on the declaration, against the phase's own wording.** The
specification said the channel runs "through `bir::Instr`". That was diagnosis
of the gap, not the right shape: purity is a property of a declaration, not of
a call site. `bir::Function::isPure` is set once at the single find-or-create
chokepoint (`ensure_fn`) and realised once in `bir_to_llvm`'s existing
declaration loop, as `memory(none)` + `willreturn` + `nounwind`. The `Instr`
alternative would have required every Call producer to set a flag and then a
scan over calls to derive the declaration attribute.

The claim itself stays out of core (LA1): the language names the pure runtime
functions in `pureFns`, a Tier-B parameter beside the existing `builtinFns`
name table, exactly as `stringConcatFn` and `stringViewFns` already work. Core
transports and realises; it never decides that a name is pure. BUCHAR names the
libm set; PASCALLI and BUBAS name nothing, because their math builtins
(`pascal_sqrt`, `pascal_abs_f64`) are their own runtime wrappers whose purity is
a separate claim that nobody has made. Both still gain the pipeline.

**A data layout had to be established before any pass could run.** The module's
data layout was set inside `emitOBJ`, i.e. after the emission switch. Middle-end
passes read pointer sizes and alignments off the module, so optimising before
that is unsound. The host triple and layout are now stamped in
`optimizeAndEmit` ahead of the pipeline, which has the visible side effect that
emitted `.ll` and `.bc` carry the `target datalayout` / `target triple` header a
real compiler emits.

**Turning the optimiser on is a correctness event, and it caught one.**
`t331_module_static_array_return` printed garbage at `-O2` and was correct at
`-O0`. BUCHAR lowered a static-array return as `ret ptr` of the callee's own
`alloca` — a dangling pointer the instant the callee returned, which the caller
then `memcpy`'d 24 bytes from. This was always undefined; it only ever read
correctly because nothing had ever exploited the dead frame. It is general, not
module-specific (a same-file `def` returning `array[int,3]` printed `0 0`), and
specific to `StaticArray`: records return by value as `{i64,i64}` and are
correct at every level. The root is `bir_type` decaying `StaticArray` to a
pointer.

The fix generalises the FS-7 hidden caller-provided destination (sret-style) ABI
from `FixedString` to `StaticArray`: the callee returns void and takes the
destination as a leading pointer, the caller allocates it with the full inline
footprint (`bir_type_inline`, since `bir_type` would under-allocate to one
element's width), and `return` copies the aggregate in. The destination pointer
type differs between the two — `sem_to_bir` already decays a static array to its
element-zero pointer, so that *is* the destination, while a fixed string's is
the struct and needs one more indirection. Three sites had to agree: the BUCHAR
callee ABI, the core caller, and the imported-unit stub whose comment explicitly
(and, as of this phase, wrongly) claimed a static array is "returned by value".

**The ARC element case, closed rather than left open.** The hidden-destination
copy is a `memcpy`, which moves raw element references, and the callee then
destroys its local's references at scope exit — so for an ARC-owning element
type the caller was left holding references it never owned. `return` now runs
the same per-type element witness (op 0, copy-in: retain a `string`, deep-clone
a `list`/`set`/`dynarray`) on the destination that an `own` aggregate parameter
already runs on its slot, and the scope-exit destroy balances it. The emitted
IR pairs them: witness op 0 on the caller's destination, op 2 on the local.
No-op for a POD element type, which is every other case in the suite.

Worth recording precisely, because the naive reading of this is wrong: the bug
was **latent, not live**. A separate pre-existing defect cancels it. BUCHAR's
ARC element assignment retains an rvalue instead of moving it
(`concat` returns +1, the store retains to +2, the temporary's reference is
never released), so every element carried one reference too many and the
unbalanced destroy merely returned it to +1 instead of freeing it. Measured
under `--heaptrc`: the returning program and a non-returning control that builds
the same data both leak the same 6 blocks, before and after this fix. So the
copy-in changes no observable behaviour today. Its value is that it removes a
landmine — without it, fixing the over-retain (a separate phase) would have
silently converted this into a real use-after-free.

**Files changed**

- `include/bucle/compiler/bir/function.hpp` — `Function::isPure`
- `include/bucle/compiler/backend/llvm/opt_pipeline.hpp` — new
- `src/compiler/backend/llvm/opt_pipeline.cpp` — new; `runMiddleEndPipeline`,
  `OptLevel` → `buildPerModuleDefaultPipeline`, O0 skips
- `src/compiler/backend/llvm/pipeline.cpp` — `createHostTargetMachine` extracted
  from `emitOBJ`, `setHostModuleLayout`, pipeline run plus a post-optimisation
  verify ahead of the emission switch
- `src/compiler/backend/llvm/jit.cpp` — same pipeline after the JIT's data
  layout is set, so `bucle run` and `bucle compile` optimise identically
- `src/compiler/lowering/bir_to_llvm.cpp` — purity realised as LLVM attributes
  in the declaration loop
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/lowering/ops/lower_ops.cpp` — `pureFns` parameter on
  `impl_emit_call`, `ensure_pure_fn` in `emit_std_function`, and the
  `StaticArray` branch of the hidden-destination caller
- `src/compiler/dyn-lower/interpreter.cpp` — `pureFns` for the dynamic
  `emit_call`
- `src/gen/emit_lower_package.cpp` — `emit_pure_fns_argument`, wired into
  `emit_call` and `buchar_lower_call`; emits nothing when the list is absent, so
  languages making no purity claim keep byte-identical generated text
- `languages/buchar/lowering/buchar_lower.json` — `pureFns` (17 libm names)
- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp`,
  `languages/buchar/lowering/src/lower_ops.cpp` — `pureFns` pass-through; the
  `StaticArray` callee ABI, return copy, and imported-unit stub signature
- `languages/buchar/lowering/src/dynamic_lowerer.cpp` — `pureFns` parsing
- `CMakeLists.txt` — `Passes` LLVM component; new `bucle_llvmopt` target linked
  by both `bucle_llvmutil` and `bucle_jit`, so the JIT need not link the LLD
  driver that `pipeline.cpp` pulls in
- `tests/buchar/cases/compile/t583_libm_purity_cse/` — new; its `expected.ll`
  is the only golden anywhere that witnesses the CSE and the `memory(none)`
  attribute
- `tests/buchar/cases/compile/t584_static_array_return_same_file/` — new; t331
  covered only the cross-module shape
- `tests/buchar/cases/compile/t585_arc_static_array_return/` — new; ARC-owning
  element types through the same ABI
- `tests/pascalli/cases/compile/*/expected.ll` — 91 regenerated
- `docs/visions.md` — Machine 4 gains the middle-end/purity section carrying the
  resolved gate (DT4)
- `docs/todo.md` — BUCLE/OPT-1 entry and gate row removed
- `docs/references/phases/bucle-opt-1.md` — deleted, phase closed
- `docs/done.md` — this entry

**Generated files regenerated** — `bucle gen` + `submit --what all` for all
three languages. Only BUCHAR's stable products moved
(`lowering/src/lowering_engine.cpp`, `lowering/src/package.cpp`); PASCALLI and
BUBAS are byte-identical, which is the intended consequence of emitting the
`pureFns` argument only when the language supplies one. Reconfigure was required
for the new `bucle_llvmopt` target and the `Passes` component.

**Validated**

- `cmake --preset "clang-cl-release (buchar/dev)"` and
  `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` — clean, no
  warnings
- BUCHAR compile, `--strategy parity` — **566 passed, 0 failed** (baseline 556,
  plus t583, t584 and t585; the intermediate 563/1 failure was `t331`, fixed by
  the static-array return ABI above, not by touching its golden)
- BUCHAR frontend, parity — 2 passed, 0 failed
- PASCALLI compile, `--strategy parity --deep` — 91 passed, 0 failed
- PASCALLI frontend, parity — 35 passed, 0 failed
- BUBAS frontend, parity — 15 passed, 0 failed
- BUBAS compile, parity — 15 passed, 0 failed
- `test.py idempotence` for buchar, pascalli, bubas — OK
- Golden movement audited rather than assumed: of the PASCALLI deep goldens only
  `expected.ll` changed content. All 91 `expected.stdout.txt`, `expected.sem.txt`
  and `expected.bir` are unchanged, and the full suite passed against the
  *pre-existing* goldens before any of them were rewritten — so behaviour,
  semantic tables and BIR are demonstrably untouched and only the backend moved.

**Remaining risk**

- No `TargetMachine` is supplied to `PassBuilder`, so target transform info is
  generic. This is deliberate — it keeps AOT and JIT identical — but leaves
  target-specific tuning to instruction selection only.
- `pureFns` covers names reachable through `emit_std_function`, i.e. the
  `builtinFns` table. `pow`, created directly by `emit_binary_op` for `^`, is
  outside that table and keeps LLVM's inferred `memory(errnomem: write)`.
  Measured consequence: `x^y + x^y` folds, `x^y + x^z + x^y` keeps all three
  calls where `memory(none)` would keep two. Closing it means a `pureFns`
  parameter on the binary-op lowering; core already spells the name `pow` (a
  pre-existing LA1 wrinkle) but must not also decide it is pure.
- t585 pins the ARC-element return but does not discriminate the missing-copy-in
  bug today, because the over-retain described above masks the imbalance. It
  becomes a discriminating test once that defect is fixed.
- BUCHAR's ARC element assignment over-retains by one (rvalue retained rather
  than moved). Pre-existing, unrelated to this phase, and the reason the ARC
  return case leaked before and after it. It deserves its own phase.
- `.ll` and `.bc` output is now host-specific (`target triple` /
  `target datalayout` headers). Harmless on this repository's native-Windows
  target, but the 91 PASCALLI `.ll` goldens would need regenerating on a
  different host.
