<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-23 - N-D strided `view[T, n1…nN]`: slicing and rank reduction

**Commit:** `f7c21654` (2026-07-28)

Recorded 2026-07-28. Supersedes the deferred 5-3 residual "`view[T]` slicing",
whose rank-1 `data[i ..< j]` sketch is dropped in favour of a constructor form
that expresses both operations the feature is actually for:

- **slicing** — cropping the extent of one or more axes;
- **redimensioning** — lowering the rank of a tensor by fixing one or more
  indices.

**Surface syntax.**

Type position, mirroring `array`/`dynarray` sizes-in-type (DG-5-G):

```buchar
var v: view[T, n1, n2, …, nN];        # rank N
```

Expression position — `M` specs, one per axis of the *source*, `M == rank(src)`:

```buchar
view[T, s1, s2, …, sM](src)
```

| Spec form | Meaning | Effect on rank |
|---|---|---|
| `<expr>` | fix this index | axis is **dropped** |
| `<a>..<b>` | crop at both ends | axis kept |
| `<a>..` | crop at the start | axis kept |
| `..<b>` | crop at the end | axis kept |
| `..` | whole axis | axis kept |

Result rank `N = M − (number of fixed specs)`. Both `M` and the fixed-spec count
are syntactic, so `N` is always a compile-time constant — the descriptor's shape
and stride vectors can live inline in the value, with no heap and no ARC.

Sources in scope for this phase: `array` (`TypeKind::StaticArray`) and
`dynarray` (`TypeKind::DynArray`). See DG-5-T (`list`) and DG-5-U
(`sparsearray`).

**Current state, verified 2026-07-28.**

- *Frontend* — `view[T]` type syntax exists
  (`languages/buchar/grammar/modules/buchar_types.bgsyn`, `'view' '[' <type_expr> ']'`)
  and builds `ViewTypeASTNode`. There is **no** `view` alternative in
  `<primary_expr>`, so no constructor form exists, and no slice syntax exists
  anywhere — `a[i..j]` is a parse error.
- *Semantics* — substantially implemented already: `TypeKind::View`,
  `helpers::ensureViewType`, `hook_buchar_resolve_view_type`, subscript typing
  (rank 1, LValue), `.rank`/`.dimensions(i)` member typing, iteration and
  indexed-`at` typing, conversion-source classification, and the `own v: view[T]`
  rejection (t388). `isArcOwning`/`transitivelyOwnsArc` correctly exclude `View`.
- *No producer* — `ensureViewType` is reached only from the type-annotation
  resolver and the cross-module type-spec walker
  (`languages/buchar/sem/src/module_resolution_pass.cpp`). **No expression in the
  language can construct a view value**, so a `view[T]` variable can only ever
  hold garbage and a `view[T]` parameter has no constructible argument.
- *Lowering* — BIR type is `{ T* data, i64 len }` (rank-1 contiguous) in **both**
  core `bir_type` (`src/compiler/lowering/ops/lower_ops.cpp`) and buchar
  `sem_to_bir` (`languages/buchar/lowering/src/lower_ops.cpp`). Foreach,
  collection length, copy, by-value parameter passing and return all lower
  correctly. Subscript **miscompiles**: the `View` case is folded into the
  DynArray branch, so `load_dynarray_ptr` loads the view's *data pointer* and
  hands it to `buchar_dynarray_addr1`, which reinterprets it as a
  `BucharDynArray*` header. Valid IR, no diagnostic, silent type confusion.
  `.dimensions(i)` on a view has the same defect.
- *Tests* — no positive case anywhere. Only two error goldens mention `view[T]`
  (t315 export rejection, t388 `own` rejection). t149's `.view[UNIT]` is the
  unrelated physical-quantity dot specifier.

**Substrate that already exists in this repository's favour.**

- **DG-5-P gives the type model for free.** `dynarray` already separates rank
  (type identity) from extents (runtime state, `kDynExtentRuntime` sentinel in
  `arrayDims`, rank-only `buchar_types_compatible`). `view[T, n1…nN]` maps onto
  it 1:1 — no new type-system machinery.
- **`<expr> '..' <expr>` is already proven LL(1) here.**
  `languages/buchar/grammar/modules/buchar_symbolic.bgsyn` parses
  `@int[x = a .. b]`. `TK_DOT_DOT` is an existing terminal
  (`languages/buchar/lexer/src/buchar_lexspec.cpp`), so the four-way spec fork is
  decidable on one lookahead token and **no new terminal is introduced**.
  *Corrected 2026-07-28 during step A:* that does **not** imply stable token ids.
  Terminal ids follow **first-appearance order** across grammar modules, so using
  `'..'` in `buchar_expressions.bgsyn` — which precedes `buchar_symbolic.bgsyn`,
  its only previous user — moved `TK_DOT_DOT` 2064 → 2039 and shifted every
  terminal in between. Actual fallout was exactly one golden: t221
  (`TK_COLON` 2054 → 2055), fixed. `TK_COLON_COLON` held at 2072, so
  t195/196/214/219/220 were untouched.
- **Both in-scope sources are dense row-major**, so strided descriptors are
  computable: static arrays are a flat `[n1*…*nN x T]` alloca, and
  `BucharDynArray` is `{ data, shape, rank, cap, elemSize, elemDesc }` with
  row-major `data`.

The one thing the substrate does **not** provide: `BucharDynArray` deliberately
stores no stride vector — "addressing is computed row-major from `shape`
directly" (`languages/buchar/lowering/src/buchar_runtime.cpp`). A cropped or
rank-reduced view is **non-contiguous**, so it cannot reuse
`buchar_dynarray_addrK` and needs its own addressing. Views are the first
construct in BUCHAR that needs strides at all; that is the bulk of this phase.

---

## 5-23 decision gates — all resolved 2026-07-28

**All six gates and the minor rules were resolved 2026-07-28.** The chosen
option is marked on each below; the rejected options are retained because they
are the fallback if a choice proves wrong during implementation.

**DG-5-R — View descriptor representation, and which tier owns the addressing.**

The descriptor must become at least
`{ T* data, [N x i64] shape, [N x i64] stride }`. The question is where that type
and its arithmetic live (LA2 classification).

The feature splits into two halves with **different** correct answers:

- *Addressing* on an existing descriptor —
  `addr = data + Σ idx[k]·stride[k]·elemSize`, plus extent/length reads — is
  pure arithmetic over `{ data, shape, stride }`. It needs no runtime call and
  no knowledge of where the descriptor came from.
- *Construction* from a source must read that source's base pointer and shape.
  For `dynarray` that means the `BucharDynArray` layout, which is **language**
  property (`languages/buchar/lowering/src/buchar_runtime.cpp`). Core already
  refuses to know it: `bir_type` calls a dynarray an "ARC-managed opaque heap
  pointer", and `src/compiler/lowering/ops/lower_ops.cpp` receives
  `dynarray_new` / `dynarray_set_extent` / `dynarray_commit` /
  `dynarray_flat_addr` as *names* supplied by the language JSON.

1. **Split — Tier A addressing, Tier B construction.** Descriptor and
   subscript/extent as generic core ops; construction as a core op parameterized
   with the source's accessor names from `buchar_lower.json`, exactly like the
   existing dynarray helpers.
   - *Pros*: each half sits where LA2 actually puts it. Addressing carries no
     language vocabulary at all (Tier A by definition); construction carries
     nothing *but* vocabulary, and the parameterized-accessor pattern is already
     load-bearing in core for `dynarray`. Core never learns a language runtime
     layout, so LA1 holds. One implementation, so dynamic/hardcoded parity comes
     free through the shared ops, and 5-8 `Vector`/`Matrix` and PASCALLI inherit
     the addressing half without duplication.
   - *Cons*: two op families rather than one, and the addressing half has
     exactly one consumer today (speculative generality).
2. **All Tier B.** Both halves in core, everything name-parameterized.
   - *Pros*: one uniform mechanism; matches DG-5-J / DG-5-M framing.
   - *Cons*: the addressing half has no runtime names to carry — its parameter
     block would be empty, making it Tier A wearing a Tier B costume.
3. **All Tier C — the whole feature under `languages/buchar/lowering/`.**
   - *Pros*: zero core churn, fastest to land, no speculative generality.
   - *Cons*: the View BIR type **already lives in core `bir_type`**, so this
     would *regress* the current split rather than preserve it. Duplicated or
     retrofitted the moment 5-8 or PASCALLI wants slices.

*Resolved 2026-07-28: **Option 1 (split)**.* It is the only option where neither
half is placed against its nature, and it reuses a core pattern that already
exists for the very source type views are built from.

*Non-issue, checked 2026-07-28 (do not re-raise).* The descriptor is
rank-dependent, but this creates **no** type-identity hazard and needs no naming
convention. `Builder::typeStruct` does not intern at all — `append_type` pushes
a fresh `Type` per call — and `bir_to_llvm.cpp` lowers every BIR struct through
`llvm::StructType::get(C, fieldTys)`, the anonymous form uniqued **structurally**,
so the BIR `name` never reaches LLVM. Distinct ranks have distinct field lists
and separate automatically; equal ranks unify, which is what the GEP/alloca
type agreement requires. The BIR struct `name` is consumed only by
`src/compiler/bir/printer.cpp`, so a `view1`/`view2` convention (mirroring the
existing `tuple_N`) is a BIR-dump readability nicety, not a correctness
requirement. Rank-dependence is also a property of the inline-`[N x i64]`
representation, not of any tier — it reads identically under all three options.

**DG-5-S — Lifetime / dangling-view policy. The one genuine safety hole.**

`dynarray.resize()` reallocates `data`; `list` growth `realloc`s; a view of a
local `array` can outlive its frame. BUCHAR has no borrow checker, and `view` is
non-owning so ARC contributes nothing here.

1. **Unchecked (C++ `span` / Fortran-pointer semantics).** Document that
   reallocation or source scope exit invalidates a view; violation is UB.
   - *Pros*: zero runtime cost; descriptor stays three fields; ships now.
     Crucially, BUCHAR **already** ships `ref[T]` (BUCHAR/1-1) with exactly this
     exposure, so this introduces no new *class* of hazard.
   - *Cons*: silent memory corruption on an entirely natural sequence
     (`var v := view[…](d); d.resize(…); print(v[0]);`) with no diagnostic
     anywhere. Hard to debug, though `--heaptrc-trace` may help localize it.
2. **Generation counter.** `BucharDynArray` gains a `gen` field bumped by every
   reallocating operation; the descriptor stores `{ owner, gen }` and access
   traps on mismatch.
   - *Pros*: converts silent corruption into a located runtime trap; composes
     with the existing `buchar_dynarray_oob` error path.
   - *Cons*: descriptor grows to five fields; the `BucharDynArray` layout change
     touches every dynarray site and its goldens; a per-access branch in hot
     loops is exactly what BUCHAR-6 transparent-GEP exists to remove. Does
     nothing for a view of a stack `array` that outlives its frame.
3. **Escape restriction.** Views may not be returned, stored in globals/records,
   or captured — locals and parameters only.
   - *Pros*: statically eliminates the frame-outlives case at zero runtime cost
     and with no layout change.
   - *Cons*: does **not** address `resize`-invalidation, which happens in the
     same frame. Rules out the most useful pattern (a function returning a row
     view). Needs escape analysis that BUCHAR sem does not have.
4. **Forbid views of reallocating sources — `array` only.**
   - *Pros*: fully safe for the static case; trivial to implement.
   - *Cons*: guts the feature. `dynarray` is where N-D slicing matters most.

*Resolved 2026-07-28: **Option 1**, with Option 2 designed in as the upgrade
path.* — do not design the `{owner, gen}` fields out of the descriptor,
and state the invalidation contract explicitly in the language contract. The
`ref[T]` precedent means Option 1 adds no new hazard class, and Option 2's
layout change is far cheaper once the addressing is proven than as speculation
now. This is a language-safety policy call and is squarely the developer's.

**DG-5-T — Is `list[T]` a legal slice source?**

- *Include* — *pros*: uniformity across the collection family; 1-D list slicing
  is a natural ask. *Cons*: `list` is rank-1 by definition, so redimensioning —
  half of this feature — is meaningless for it; doubling growth `realloc`s, making
  it the most dangling-prone source of the three; under DG-5-S Option 1 that
  aims the footgun at the most commonly used collection.
- *Exclude* — *pros*: smaller surface, and the one omitted source is the
  dangerous one; `array` + `dynarray` cover the tensor use case that motivates
  the feature. *Cons*: an asymmetry users will notice.

*Resolved 2026-07-28: **exclude**.* A list view is just the rank-1 case, so
admitting it later is purely additive with no rework — revisit once DG-5-S is
settled.

**DG-5-U — `sparsearray`, and the dense/sparse split.**

A strided descriptor cannot address a sparse structure: a sparse view is an
index-mapping / predicate view, which is exactly the `selection[…]` design
already owned by **5-21**.

1. **Two distinct types** — `view` is dense and strided; `selection` is lazy,
   filtered and sparse.
   - *Pros*: each gets a representation that fits, with no
     lowest-common-denominator descriptor. 5-21 already designs `selection`.
   - *Cons*: two iteration paths in `buchar_lower_for_in`; users must know which
     one they hold.
2. **One unified iterable-view abstraction.**
   - *Pros*: a single user-facing concept.
   - *Cons*: forces a dispatch/vtable representation onto the dense case,
     destroying the entire performance rationale for a strided view and running
     directly against BUCHAR-6's transparent-GEP direction.

*Resolved 2026-07-28: **Option 1**, with the source split fixed:* `view` covers
**`array` and `dynarray`**; **`list`, `set` and future `sparsearray` are
`selection[...]` (5-21)**. A list has no rank to reduce and reallocates, a set
has no index order, and a sparse structure has no dense stride layout — none is
a strided slice. This also subsumes DG-5-T.

**DG-5-V — Are the type annotation's extents checked?**

In `var v: view[int, 3, 4] = view[int, 1, .., ..](t);` the annotation claims 3×4
but the real extents come from `t`'s runtime shape.

1. **Rank-only, following DG-5-P exactly.** Extents are decorative.
   - *Pros*: identical to `dynarray`, so there is one rule to learn, not two;
     runtime-bounded slices just work; one branch in `buchar_types_compatible`.
   - *Cons*: an annotation that documents something nothing verifies.
2. **Checked when statically known, rank-only otherwise.**
   - *Pros*: catches the common constant-bounds mistake.
   - *Cons*: type identity would depend on whether bounds happened to fold, so
     two spellings of `view[int,3,4]` might or might not be the same type —
     precisely the identity mess DG-5-P was resolved to avoid.
3. **Runtime-trap the mismatch at construction.**
   - *Pros*: honest and total. *Cons*: per-construction cost, and SG1 says
     semantics — not a runtime trap — should own a type-annotation mismatch.

*Resolved 2026-07-28: **Option 1, plus an SG1 diagnostic** (not a trap, not a
compat rule) when *every* annotation extent and *every* slice bound is a
compile-time constant and they disagree. That buys Option 2's error catching
without letting constness leak into type identity.

**DG-5-W — Is `a..b` closed or half-open?**

1. **Closed** — `b` is included.
   - *Pros*: consistent with the only `..` BUCHAR already ships, the symbolic
     bound `@int[x = a .. b]`, which is a mathematical **closed** range. Matches
     the maths-first audience; `..` reads as "through".
   - *Cons*: `0..n-1` becomes the full-axis idiom — off-by-one bait, and
     unlike most modern slicing languages.
2. **Half-open** — `b` excluded.
   - *Pros*: `0..n` for a full axis; adjacent slices tile; length is `b-a`;
     matches Python/Rust/Go intuition.
   - *Cons*: **contradicts** the shipped symbolic `..`, giving one token two
     meanings inside one language — the worst available outcome.
3. **Closed `..` plus a separate half-open `..<`** (the original 5-3 spelling).
   - *Pros*: both conventions, each unambiguous.
   - *Cons*: a new lexer terminal renumbers the token table and therefore breaks
     the `id=NNNN` error goldens; two spellings to teach.

*Resolved 2026-07-28: **Option 1 (closed)**.* One token must not carry two
meanings in one language, and the symbolic `..` is already shipped and closed. If half-open
demand materializes, Option 3 remains an additive escape hatch.

**Minor rules — all accepted as recommended, 2026-07-28:**

- *All-axes-fixed, `N == 0`.* Recommend an SG1 error directing the user to plain
  subscripting — a rank-0 view is a strictly worse spelling of `src[i, j]`.
- *Bare `view[T]`.* Recommend it become an SG1 error, exactly like bare
  `array[T]`/`dynarray[T]`. Requires updating t315 and t388, which use
  `view[int]` today.
- *Mutability.* Sem already marks view subscript as an LValue, so write-through
  is today's implicit answer. Recommend keeping it and stating it in the
  contract; overlapping-view aliasing is then explicitly the user's business.
- *Reverse and empty slices.* `b..a` with `b > a`: recommend an empty view
  (extent 0), not an error and not a reversal — a negative stride is
  representable but nothing else in BUCHAR iterates backwards yet.
- *Bound expressiveness.* Slice bounds want a full `<expr>` (`..n-1`, `i..i+k`)
  far more than extents do. Note that `dynarray[int, n + 1]` does not parse today
  for the same reason; **5-20** already carries widening `<array_size_opt>` to
  `<expr>`. Coordinate the two — it is one grammar change.

---

## 5-23 implementation steps — as built

**A. Grammar and AST.**

- In `languages/buchar/grammar/modules/buchar_types.bgsyn`, replace
  `'view' '[' <type_expr> ']'` with `'view' '[' <type_expr> <view_size_opt>`,
  mirroring `<array_size_opt>`/`<dynarray_size_opt>`: `']'` → bare (SG1 error at
  sem), `',' <expr> [',' <expr>]* ']'` → `DIMS`.
- Add `<view_spec_list>` for the constructor:
  `'..' <opt_bound>` | `<expr> ['..' <opt_bound>]`, producing
  `SliceSpecASTNode { LOWER, UPPER, kind }` with
  `kind ∈ fixed | range | from | to | all`.
- Add a `view` alternative to `<primary_expr>` in
  `languages/buchar/grammar/modules/buchar_expressions.bgsyn` alongside the
  existing `array`/`dynarray`/`list`/`set` constructors, followed by
  `<ctor_call_opt>`, producing `ViewConstructorASTNode { TYPE, SPECS, ARGS }`.
- `languages/buchar/ast/buchar_ast.json`: add `DIMS` to `ViewTypeASTNode`; add
  `SliceSpecASTNode` and `ViewConstructorASTNode`.
- Regenerate the parser and confirm the LL(1) tables build. No new terminal is
  added, so verify the token ids in the `id=NNNN` error goldens are unchanged.

**B. Semantics.**

- Extend the local `ensureViewType` and `hook_buchar_resolve_view_type`
  (`languages/buchar/sem/src/json_hooks.cpp`) to carry rank + `arrayDims`
  exactly as `ensureDynArrayType` does, including the `kDynExtentRuntime`
  sentinel. `dynArrayRank` can be reused for the view's rank — `kind`
  discriminates — but note the reuse where it is set.
- New `hook_buchar_resolve_view_ctor`: check `M == rank(source)`; check the
  source kind is in scope per DG-5-T/DG-5-U; check every bound is integer-typed;
  compute result rank and element type; apply the DG-5-V constant-mismatch
  diagnostic and the `N == 0` rule.
- Extend the `View` branch of `buchar_types_compatible` to rank-only (DG-5-V).
- Keep `isArcOwning`/`transitivelyOwnsArc` excluding `View` — already correct,
  and correct for any rank.
- Register the new hook in `languages/buchar/sem/buchar_sem.json`, declare it in
  the hand-written `json_hooks.hpp`, **and** add the pass to the hardcoded pass
  plan in `buchar_control_panel.cpp` — the JSON alone covers dynamic mode only,
  and omitting the plan is a parity defect (P1).

**C. BIR type mapping.**

- Replace the `View` case in **both** core `bir_type`
  (`src/compiler/lowering/ops/lower_ops.cpp`) and buchar `sem_to_bir`
  (`languages/buchar/lowering/src/lower_ops.cpp`). These are two parallel
  mappings that must agree on layout; changing only one corrupts aggregates.
- Encode the rank in the struct name so distinct ranks do not intern together.

**D. Lowering.**

- **Construction**: evaluate bounds; bounds-check against the source's runtime
  shape; `data = base + offset` where fixed specs and lower bounds contribute to
  `offset`; fill `shape`/`stride` from the source's row-major stride product,
  dropping fixed axes and cropping sliced ones.
- **Subscript**: replace the broken `View`-with-`DynArray` branch in
  `languages/buchar/lowering/src/lower_ops.cpp` with strided addressing
  (`addr = data + Σ idx[k]·stride[k]·elemSize`). This *is* the fix for the
  miscompile recorded above.
- **`.dimensions(i)`**: read the descriptor's shape instead of calling
  `buchar_dynarray_dimension`.
- **Foreach / indexed `at`**: the current paths assume a contiguous
  `{data, len}`; rework them to walk strided N-D, optionally fast-pathing the
  contiguous case.
- **Collection length**: `product(shape)`.
- `ViewTypeASTNode` stays `buchar_lower_noop` in
  `languages/buchar/lowering/buchar_lower.json`; `ViewConstructorASTNode` maps to
  the new op.
- Any new generic op updates all of `src/compiler/dyn-lower/validator.cpp`,
  `src/compiler/dyn-lower/interpreter.cpp`, `src/gen/emit_lower_package.cpp` and
  the lowering JSON atomically, then regenerate and submit (P3; LA5 if Tier C is
  chosen against the DG-5-R recommendation). An op missing from the emitter
  silently becomes a generated no-op.

**E. Runtime.**

Under the DG-5-R recommendation there is **no new runtime function**: addressing
is inline arithmetic, construction reuses the source's existing accessors through
the Tier B name parameters, and the out-of-range trap reuses
`buchar_dynarray_oob`. Confirm the accessor set is sufficient to read a
`dynarray`'s base pointer and per-axis extent for construction; if it is not,
this step adds one language-side accessor (**not** a core one) and registers its
name in `languages/buchar/lowering/buchar_lower.json`. If DG-5-S Option 2 is
chosen, this step also gains the `BucharDynArray.gen` field and its trap helper,
and step C's descriptor grows accordingly.

**F. Tests.** BUCHAR harness high-water mark is t436, so sequentially from t437:

- `*_view_slice_1d` — `dynarray[int, n]` cropped both ends, read and write-through.
- `*_view_slice_open` — the `a..`, `..b` and bare `..` forms.
- `*_view_rank_reduce` — a row and a column of a 2-D `dynarray` via one fixed index.
- `*_view_rank_reduce_3d` — two fixed indices out of three (rank 3 → 1).
- `*_view_static_array` — the same over static `array[T, n1, n2]`.
- `*_view_foreach` — foreach over a non-contiguous (column) view.
- `*_view_param_return` — a view passed to and returned from a function.
- `*_view_write_through` — a write through a view observed in the source.
- `*_view_empty` — `b..a` yields an extent-0 view (per the minor rules).
- `*_view_rank_mismatch_error` — `M != rank(src)`, SG1.
- `*_view_all_fixed_error` — `N == 0`, SG1.
- `*_view_bare_error` — bare `view[T]`, SG1.
- `*_view_bad_source_error` — a `list`/`set`/scalar source, SG1.
- `*_view_dim_mismatch_error` — the DG-5-V all-constant disagreement diagnostic.
- Update t315 and t388, which spell `view[int]` and would become SG1 errors.
- Add the `*_with_view` case deferred from **5-7**, now unblocked.

**G. Documentation.** `docs/languages/buchar/language_contract.md` (the views
entry currently sits under "milestone 2"), the language AI guide, and the
implementation-status page. The invalidation contract from DG-5-S must be stated
explicitly wherever `view` is introduced.

**Optional pre-phase hardening, independent of every gate.** The subscript
miscompile is live today and needs no design decision to close: making the
`View` case of the subscript branch bail out (leaving no value, as the sibling
`slice/view: not yet lowered` comment already does for members) converts a silent
type confusion into nothing at all. Worth doing standalone if 5-23 is deferred.

**Validation.**

```powershell
cmake --build --preset "build-clang-cl-release-(buchar/dev)"
python tests/buchar/harness/run_compile.py
python tests/harness/python/check_regen_idempotence.py
python tests/harness/python/test.py pascalli sem
python tests/harness/python/test.py bubas compile
```

PASCALLI and BUBAS must be run because steps C and D touch **core** `bir_type`
and, under DG-5-R Option 1, core lowering ops. Both languages must stay
byte-identical: neither has a `View` type, so any golden churn is a defect.

**Parity obligations.**

- Dynamic and hardcoded modes must agree on diagnostics, BIR/LLVM and stdout for
  every new case (P6). No permanent skip is acceptable for a correctly
  implemented op.
- The new sem pass must be registered in both the JSON and the hardcoded pass
  plan (P1), and the hook declared in the hand-written header.
- Regenerate with `bucle gen --language buchar` and submit with
  `bucle submit --language buchar --what all`; confirm `out/generated` equals
  `languages/` and that regeneration is idempotent.

---
