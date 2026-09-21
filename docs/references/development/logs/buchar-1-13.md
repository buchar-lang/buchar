<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-13 - narrow integer types: storage width, access width, conversion rule

**Commit:** `2186102c` (2026-08-16)

`int8`...`int64` all resolved to `TypeKind::Integer` and `uint8`...`uint64` to
`TypeKind::Longword`, so an integer's width survived only in its type name. Two
sem-to-BIR mappings then disagreed about what that name meant: the BUCHAR
`sem_to_bir` keyed off the name and gave `int8`/`uint8` an `i8` slot and
`int32`/`uint32` an `i32` one, while core `bir_type` keyed off the kind and
loaded and stored every one of them as `i64`. The BIR store carried the narrow
type faithfully; the BIR-to-LLVM store coercion handled only int-to-float and
passed the mismatch through. Gate DG-1-13-A chose fixed width over the two
cheaper answers; DG-1-13-B settled the conversion spelling. Both are in
`docs/languages/buchar/design_visions_and_plans.md`.

**Five sites, three of which did not compile at all.** A narrow global overran
its own storage and was saved only by alignment padding. Three adjacent `int8`
locals plus one write segfaulted, each one-byte slot being written eight bytes at
a time. A narrow *parameter* emitted its signature at the declared width while
the call site passed 64 bits; a narrow *record field* and a narrow *array
element* were laid out at the declared width and then loaded at it, so an `i8`
reached `print(i64)` - all three failed IR verification rather than corrupting
silently, which is why no working narrow-integer code existed to preserve. The
name table was also partial: `int16`, `uint16` and `uint64` fell through to
`i64`, making `int16` accidentally sound while `int8` was not. It dated to
`142dd83f`, the first BUCHAR commit, and had never been reconciled with core.

**One invariant.** A narrow integer exists only in storage: every load widens to
64 bits, every store truncates from them, and SSA values, arithmetic, call
arguments and signatures stay uniformly 64-bit - D4=C restated. An `i8`
therefore never reaches a call boundary, which dissolves the three verification
failures without a special case. Signedness needed no new field, being already
carried by the kind, so the type-model change is one `intWidth` on `sem::Type`
defaulting to 64; `-Wswitch` is off in this build, and that default is what makes
an unvisited site keep its present meaning. PASCALLI's `byte`, `shortint`, `word`
and `longword` take the default and are byte-identical. `impl_narrow_int_bir_type`
is the single definition of the rule, and `impl_load_scalar`/`impl_store_scalar`
the two conversions; each caller keeps its own mapping for the non-narrow case,
because core and BUCHAR genuinely disagree about dynarray, view and the set kinds
(LA1). Both stale width tables were deleted, including the dead third one in
`languages/buchar/lowering/src/context.cpp` with its `f64` fallback.

**A latent size bug, exposed.** `Op::SizeOf` folds to a byte count during BIR
lowering, but the backend was the first to stamp a data layout on the module, so
every size query was answered from LLVM's default layout - where `i64` has 4-byte
ABI alignment rather than the target's 8. That was invisible while every
aggregate field was 8 bytes wide, since a struct with no padding measures the
same under both. Narrow fields introduced real padding: `record { int64; int8 }`
measured 12 and was `memcpy`'d 12 bytes into a 16-byte object, silently dropping
the trailing field. The layout now reaches lowering through
`BIRToLLVMOptions::dataLayout`, supplied by the compile engine from the backend's
`hostDataLayoutString()`. It is deliberately *not* stamped on the module there:
doing so also changes the alignment LLVM attaches to every load and store it
creates, which is more accurate but rewrites the IR of every language - a
separate improvement with its own golden cost.

**The rules.** Widening stays implicit; narrowing is rejected and written
`int8(...)` ... `uint64(...)`, extending DG-INIT-C's one numeric rule to the
width axis. A constant filling a narrow slot is judged by range rather than by
that rule, so `var a: int8 = 5;` is legal and `var a: int8 = 200;` names the
range it missed - wired at every initializer position: declaration, grouped
declaration, assignment, collection-literal leaf, record field default, record
constructor argument, call argument and return. The casts are *checked*, not
truncating: `int8(x)` asserts that x is an int8, deciding a foldable operand at
compile time and trapping otherwise through `buchar_narrow_cast_range_error`, the
same trap-and-exit shape collection conversion already used. All eight spellings
bind to the existing `BuiltinKind::CastInt` and take their width from the
callee's spelling in `hook_buchar_narrow_cast_type`; eight separate BuiltinKinds
would have bought eight copies of one conversion. They reuse the terminals the
type grammar already declares, so no lexer terminal was added and the 12 error
goldens embedding literal `id=NNNN` were untouched - verified identical after
regeneration.

**Files changed:** `include/bucle/compiler/sem/type.hpp`,
`include/bucle/compiler/sem/helpers.hpp`, `src/compiler/sem/helpers.cpp`,
`src/compiler/sem/printer.cpp`, `include/bucle/compiler/bir/builder.hpp`,
`src/compiler/bir/builder.cpp`,
`include/bucle/compiler/lowering/ops/lower_ops.hpp`,
`src/compiler/lowering/ops/lower_ops.cpp`,
`include/bucle/compiler/lowering/bir_to_llvm.hpp`,
`src/compiler/lowering/bir_to_llvm.cpp`,
`include/bucle/compiler/backend/llvm/pipeline.hpp`,
`src/compiler/backend/llvm/pipeline.cpp`, `src/cli/cmd/compile_engine.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`,
`languages/buchar/lowering/src/buchar_runtime.cpp`,
`languages/buchar/sem/src/json_hooks.cpp`,
`languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`,
`languages/buchar/sem/buchar_sem.json`,
`languages/buchar/grammar/modules/buchar_expressions.bgsyn`,
`docs/languages/buchar/overview/language_ai_guide.md`,
`docs/languages/buchar/design_visions_and_plans.md`,
`docs/references/phases/buchar-1-13.md`, `docs/todo.md`, plus ten new cases
`t701`...`t710`.

**Generated files regenerated:** BUCHAR regenerated and submitted (66 indexed
files) because the grammar and the semantic JSON changed; PASCALLI and BUBAS were
not regenerated, since no shared signature moved.

**Validated:** BUCHAR compile parity 671/671, PASCALLI compile parity 99/99 and
PASCALLI deep (sem/BIR/LLVM) 99/99 byte-identical, BUBAS compile parity 15/15,
BUBAS frontend parity 15/15; BUCHAR regeneration idempotence and Dev/Stable
equivalence OK; lexer terminal ids diffed identical before and after the grammar
change; `python tests/docs/validate_agent_docs.py` OK. The segfault, the three
IR-verification failures and the truncated record copy were each reproduced
before the fix and re-run after. Every snippet added to `language_ai_guide.md`
was compiled and run.

**Remaining risk.** Heap-collection elements (`dynarray`, `list`, `set`) are laid
out and strided through `sem_to_bir_inline`, so a narrow element type does narrow
them - allocation and subscript derive from the same function and stay
self-consistent, and `buchar_linalg_alloc_result` was moved onto it for that
reason - but no test declares a narrow-element heap collection, so that
consistency is argued rather than measured. Equal-width signed/unsigned
assignment stays permissive (`int64` from `uint64` reinterprets rather than
truncates); tightening it is a separate question from storage width. The range
arithmetic in both the sem check and the lowering guard is computed in
`long long`, which is exact for every width below 64 but would need care if a
128-bit type were ever added. The module data layout is still unset during BIR
lowering, so the `align` annotations LLVM attaches during lowering remain the
conservative default-layout values; correcting them is the follow-up the layout
comment names. `lo8`/`hi8`-style bit extraction and the shift and mask operators
BUCHAR still lacks were moved to their own phase by DG-1-13-B.
