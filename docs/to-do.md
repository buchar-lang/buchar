# BUCLE / BUCHAR / PASCALLI - To-Do

Active tracking of planned engineering work.
Completed implementation history lives in `docs/done.md`. Long-term vision
lives in `docs/visions.md`.

---

## Ongoing

---

## Planned

---

### BUCHAR language implementation

Language contract: `docs/languages/buchar/language_contract.md`
Design rationale: `docs/languages/buchar/design_visions_and_plans.md`
Current status: `docs/languages/buchar/overview/implementation_status.md`

BUCHAR's current baseline includes schema-v2 generation/submit, generated
frontend/AST/semantic/lowering packages, Tier C lowering registration, runtime
helpers, physical dimensions, tuples, grouped declarations, static arrays, and
the BUCHAR compile parity harness.

#### BUCHAR-3 follow-up - Symbolic VM completion

Symbolic syntax and the first symbolic declaration/evaluation path exist, but
the full Symbolic VM stage is still incomplete. Finish the pre-lowering stage
that rewrites or eliminates symbolic operator nodes before BIR lowering.

Remaining scope:

- Complete the S2 pre-lowering pass over symbolic AST forms.
- Ensure symbolic calls used as substitution never fall through to ordinary
  runtime calls.
- Preserve dynamic == hardcoded behavior for symbolic transformations.
- Add or update BUCHAR harness cases for symbolic lowering results.

#### BUCHAR-4 - Full symbolic operator set and `@eval`

Scope: remaining symbolic operators and `@eval` partial application.

- `@int[x]`, `@int[x=a..b]` - indefinite and definite integral.
- `@expand`, `@factor`, `@canonical`.
- `@substitute[x=a, ...]` - explicit substitution.
- `@series[x=p, order=n]` - Taylor expansion.
- `@text`, `@latex` - symbolic expression to string.
- `@units`, `@dimension` - infer/check unit/dimension.
- `@eval[bindings] expr` - named full evaluation and partial application.

#### BUCHAR-5 - Collections, module system, and scientific stdlib

Concept documents:

- `docs/languages/buchar/dynamic_arrays_concept.md`
- `docs/languages/buchar/lists_concept.md`
- Language contract Sections 9, 10, 11

`unsafe: <block> .` is intentionally excluded from this phase.

Recommended remaining order:

```text
5-1 completion -> 5-1b -> 5-3 -> 5-3b -> 5-7 -> 5-4 -> 5-5 -> 5-6 -> 5-8 -> 5-9 -> 5-10
```

Grammar substrate already provides `array[T]`, `view[T]`, `list[T]`, and
`set[T]` type syntax and constructor expressions as AST stubs. Static
multi-dimensional arrays (`array[T, n1, n2, ...]`) are implemented separately
and are no longer a blocker for the rest of BUCHAR-5.

##### BUCHAR-5 audit status

Audited against the current tree:

| Area | Current status | Remaining action |
|---|---|---|
| 5-1 / 5-1b `import` + module system | Complete - `import`, `module Name;`, lifecycle blocks, and BIR global variables all implemented and validated (see `docs/done.md`). | None. |
| 5-1 stdlib | `languages/buchar/stdlib/SIUnits.bu` exists. | Decide whether to split into the planned multi-file BaseSI/BaseCGS/Rules layout. |
| 5-2 static arrays | Implemented and tested through t60-t69 coverage. | Keep compile-error cases manual or extend the harness with expected-error support. |
| Dynamic arrays/views | Type and constructor stubs exist. | Implement runtime, sem, lowering, and ARC behavior. |
| Lists/sets | Type and constructor stubs exist. | Implement runtime-backed operations. |
| Records/keyword args | Not implemented as BUCHAR record/keyword feature. | Add grammar, AST, sem, lowering, and tests. |
| `with` binding | Not implemented. | Add scoped binding AST, sem, lowering, and tests. |
| Vector/matrix/linalg/sparse | Not implemented. | Depends on collection/runtime foundations. |

##### 5-1 and 5-1b - `import` module system and BIR global variables (complete - validated 2026-06-07)

Both phases are complete and validated:

- **5-1**: `import ModuleName;` cross-module symbol resolution, `module Name;`
  declarations (explicit module-vs-program identity, Go `package main`-style),
  `initialization:`/`finalization:` lifecycle blocks, and `_`-prefix export
  filtering - scoped to function-level symbols.
- **5-1b**: BIR global variables and cross-module `let`/`var` *variable* access
  (the gap `5-1` deliberately deferred) - constant-folded scalar globals,
  ARC-managed string globals with runtime init/release, and mutable `var`
  cross-module sharing.

See `docs/done.md` for the 5-1b summary and decision-gate record (5-1's
decision gates and phase-plan history are preserved in git history of this
file as of the 2026-06-07 commits).

Potential stdlib split from the original roadmap (not part of any phase yet):

- `BaseSI.bu` - SI base dimensions, prefixes, and derived dimensions.
- `BaseCGS.bu` - CGS base dimensions.
- `RulesSI2CGS.bu` - conversion rules between SI and CGS.

##### 5-2 status - Static fixed-size arrays

Static fixed-size arrays are implemented, including 1-D and multi-dimensional
forms, row-major indexing, `.rank`/`.dimensions` member support, static-array
initializer validation, and immutable `let` array element-assignment checking.

Current implementation points:

- `TypeKind::StaticArray` and `sem::Type::arrayDims`.
- `StaticArrayTypeASTNode` with a `DIMS` sequence.
- `hook_buchar_resolve_static_array_type`.
- `impl_buchar_lower_value_decl`, `impl_buchar_lower_subscript`, and
  `impl_buchar_lower_member_expr`.
- `buchar_lower_subscript` and `buchar_lower_member_expr` covered by dynamic and
  generated hardcoded lowering paths.
- Tests t60-t69 cover static arrays and adjacent grouped declaration behavior.

Remaining risk:

- Some compile-error behavior is manually verified because the BUCHAR harness
  currently skips expected-error cases.
- After future generator changes, run a regeneration/idempotence check so stable
  driver files keep matching the JSON contracts.

##### 5-3 - Dynamic arrays `array[T]` and `view[T]`

Upgrade the `array[T]` and `view[T]` stubs to real heap-allocated types with ARC
integration. See `docs/languages/buchar/dynamic_arrays_concept.md`.

Runtime model:

```c
struct BucharArray {
    void*   data;
    int64_t len;
    int64_t delta;
    int64_t cap;
};
```

Sem/lowering requirements:

- Add or complete `TypeKind::Array` and `TypeKind::View` handling.
- `array[T]` lowers to ARC-managed opaque pointer (`typePtr(typeI8())`).
- `view[T]` is non-owning slice state `{ T* data, int64_t len }`.
- Implement member/method behavior for `.len`, `.delta`, `.capacity`,
  `.append`, `.extend`, `.resize`, `.reserve`, `.clear`, indexing, and slicing.
- Register runtime destructors through BUCLE ARC.

Runtime helpers: `buchar_array_new`, `buchar_array_new_with_cap`,
`buchar_array_append`, `buchar_array_extend`, `buchar_array_resize`,
`buchar_array_resize_fill`, `buchar_array_reserve`, `buchar_array_clear`,
`buchar_array_free`, `buchar_array_get`, `buchar_array_set`,
`buchar_array_slice`.

Tests:

- `t70_array_basic`
- `t71_array_resize`
- `t72_array_view`
- `t73_array_arc`

##### 5-3b - Dynamic N-dimensional arrays `ndarray[T, N]`

Decision DG-5-G: static multi-dimensional arrays use
`array[T, n1, n2, ...]`; dynamic rank-N arrays use `ndarray[T, N]`.

Grammar:

```text
ndarray[T, N] -> NdarrayTypeASTNode { ELEM_TYPE: child, rank: scalar }
```

Runtime model:

```c
struct BucharNdarray {
    void*    data;
    int64_t* shape;
    int64_t* strides;
    int64_t  rank;
    int64_t  total;
};
```

Sem/lowering requirements:

- Add `TypeKind::Ndarray`; `params[0]` is the element type.
- Store compile-time rank on the semantic type.
- Constructor takes exactly `N` integer dimensions.
- `.rank` is compile-time constant; `.shape` and `.len` read runtime header.
- Multi-index subscript validates index count against rank.
- ARC destructor releases `data`, `shape`, and `strides`.

Runtime helpers: `buchar_ndarray_new`, `buchar_ndarray_free`,
`buchar_ndarray_get1/2/3/4`, `buchar_ndarray_set1/2/3/4`,
`buchar_ndarray_reshape`.

Tests:

- `t74_ndarray_2d`
- `t75_ndarray_3d`
- `t76_ndarray_reshape`
- `t77_ndarray_arc`

##### 5-4 - Lists `list[T]`

Upgrade the `list[T]` stub. Lists are distinct from arrays, have no `view[T]`
companion, grow by doubling, and expose Python-style mutation APIs.

Runtime model:

```c
struct BucharList {
    void*   data;
    int64_t len;
    int64_t cap;
};
```

Operations:

| Method | Semantics |
|---|---|
| `lst.len` | load len |
| `lst.capacity` | load cap |
| `lst.append(x)` | push; double capacity if needed |
| `lst.insert(i, x)` | shift-right then store |
| `lst.pop()` | return and remove last element |
| `lst.pop(i)` | return and remove element at `i` |
| `lst.remove(x)` | remove first occurrence |
| `lst.extend(other)` | bulk append |
| `lst.reverse()` | in-place reverse |
| `lst.clear()` | set len to zero |
| `lst[i]` | bounds-checked load/store |
| `lst[i ..< j]` | independent list copy |

Sem/lowering: `TypeKind::List`, element type in `params[0]`, BIR
`typePtr(typeI8())`, runtime helpers named `buchar_list_*`.

Tests:

- `t78_list_basic`
- `t79_list_insert_remove`
- `t80_list_pop_reverse`
- `t81_list_slice`

##### 5-5 - Sets `set[T]`

Decision DG-5-B: open-addressing hash table. No duplicate elements.

Runtime model:

```c
struct BucharSet {
    void*   buckets;
    int64_t count;
    int64_t cap;
};
```

Load factor threshold: 0.75. Use tombstones for deletion. Initial hash support:
integer and string keys. Non-primitive element types are compile-time errors in
this phase.

Operations:

| Method | Semantics |
|---|---|
| `s.len` | load count |
| `s.add(x)` | hash and insert |
| `s.remove(x)` | mark tombstone, shrink when appropriate |
| `s.contains(x)` | probe for key |
| `s.clear()` | clear all buckets |

Sem/lowering: `TypeKind::Set`, element type in `params[0]`, BIR
`typePtr(typeI8())`, runtime helpers named `buchar_set_*`.

Tests:

- `t82_set_add_contains`
- `t83_set_remove`
- `t84_set_rehash`

##### 5-6 - Typed option records and keyword arguments

Introduce record-like option types and compile-time keyword argument matching.

Grammar:

```text
type Name: fields .
field: name ':' type ['=' expr] ';'
record literal: '{' key ':' expr, ... '}'
call args: expr | name '=' expr | '**' expr
```

AST nodes:

- `TypeDeclASTNode`
- `FieldDeclASTNode`
- `RecordLiteralASTNode`
- `RecordFieldASTNode`
- `RecordUnpackArgASTNode`

Sem/lowering:

- `TypeKind::Record`; `params` are ordered field types.
- Store field names on the semantic type.
- Reorder keyword arguments at compile time against callee parameters.
- Lower record literals as structs; lower `**opts` as field-by-field expansion.

Tests:

- `t85_type_record_decl`
- `t86_keyword_args`
- `t87_record_unpack`

##### 5-7 - `with name := expr:` scope binding

Introduce scoped immutable binding:

```text
with name := expr:
    body
.
```

AST: `WithBindingASTNode { name, INIT, BODY }`.

Sem/lowering:

- Create a block scope for the binding.
- Declare `name` as immutable inside the block only.
- Lower initializer into a hoisted slot and lower the body.
- Release ARC-managed values on scope exit where applicable.

Full view-invalidation analysis is deferred to BUCHAR-6.

Tests:

- `t88_with_basic`
- `t89_with_view`

##### 5-8 - `Vector[T]` and `Matrix[T, storage=S]`

Decision DG-5-C: `Matrix[T, storage=S]` is a special-cased named type
parameter, not a general generic type system.

Grammar:

```text
Vector[T]
Matrix[T, storage=dense|csr|csc|coo|lil|bsr]
```

Sem/lowering:

- Add `TypeKind::Vector` and `TypeKind::Matrix`.
- Store matrix storage format on the semantic type.
- Enforce storage-format constraints: dense permits arbitrary assignment;
  CSR/CSC assignment is limited to existing structural nonzeros; COO/LIL can
  assemble new entries.
- In BUCHAR-5, lower vectors/matrices to ARC-managed opaque pointers.

BUCHAR-6 follow-up: replace hot-path helper calls with direct field-aware BIR
GEP lowering once collection layouts are stable.

Tests:

- `t90_vector_basic`
- `t91_matrix_dense`
- `t92_matrix_csr_read`
- `t93_matrix_csr_assign_error`

##### 5-9 - Linear algebra standard library

Create `languages/buchar/stdlib/linalg.bu` with dense and sparse linear algebra
operations. C-level backing belongs in `languages/buchar/lowering/src/`, with
BLAS/LAPACK optional and reference implementations available by default.

Initial functions:

```buchar
def zeros(n: int) -> Vector[float];
def ones(n: int) -> Vector[float];
def linspace(a: float, b: float, n: int) -> Vector[float];
def zeros_matrix(m: int, n: int) -> Matrix[float, storage=dense];
def eye(n: int) -> Matrix[float, storage=dense];
def sparse_zeros(m: int, n: int) -> Matrix[float, storage=coo];
def dot(a: Vector[float], b: Vector[float]) -> float;
def norm(a: Vector[float]) -> float;
def matvec(A: Matrix[float, storage=dense], x: Vector[float]) -> Vector[float];
def matmul(A: Matrix[float, storage=dense],
           B: Matrix[float, storage=dense]) -> Matrix[float, storage=dense];
def spmv(A: Matrix[float, storage=csr], x: Vector[float]) -> Vector[float];
def to_csr(A: Matrix[float, storage=coo]) -> Matrix[float, storage=csr];
def to_dense(A: Matrix[float, storage=csr]) -> Matrix[float, storage=dense];
```

Tests:

- `t94_linalg_dot`
- `t95_linalg_matvec`
- `t96_linalg_spmv`

##### 5-10 - Sparse solver interface

Create `languages/buchar/stdlib/sparse.bu` exposing a sparse linear system
solver. Initial methods (`"cg"`, `"gmres"`) should be pure BUCHAR over `spmv`
and `dot`, with no mandatory external solver dependency.

Interface:

```buchar
type SolverOptions:
    method: string = "cg";
    tolerance: float = 1e-10;
    max_iter: int = 1000;
.

def solve(A: Matrix[float, storage=csr],
          b: Vector[float],
          **opts: SolverOptions) -> Vector[float];
```

Sparse pattern support:

```buchar
type SparsePattern:
    row_ptrs: array[int];
    col_indices: array[int];
    nnz: int;
.

def build_pattern(num_rows: int, num_cols: int,
                  entries: list[tuple[int, int]]) -> SparsePattern;

def allocate_sparse(pattern: SparsePattern) -> Matrix[float, storage=csr];
```

Tests:

- `t97_solve_cg`
- `t98_sparse_pattern`

##### BUCHAR-5 decision gates

| ID | Decision | Chosen |
|---|---|---|
| DG-5-A | Static array size syntax | `array[T,n]` fork |
| DG-5-B | Set runtime implementation | Open-addressing hash table |
| DG-5-C | Matrix type parameter model | Named `storage=S` parameter |
| DG-5-D | Keyword argument matching | Compile-time name-based reorder |
| DG-5-E | Module export model | Export all except `_`-prefixed private names |
| DG-5-F | ARC/lowering model | Opaque ARC pointer in BUCHAR-5; transparent GEP in BUCHAR-6 |
| DG-5-G | Multidimensional arrays | Static `array[T,n...]`; dynamic `ndarray[T,N]` |

##### BUCHAR validation

After BUCHAR roadmap work:

```powershell
cmake --build --preset "build-clang-cl-debug-(buchar/dev)"
python tests/buchar/harness/run_compile.py
python tests/harness/python/check_regen_idempotence.py
```

Use narrower filters first when touching one case. For docs-only roadmap edits,
a compiler rebuild is not required.

##### 5-11 - Cross-module non-scalar declared-type propagation (planned, recorded 2026-06-08)

Schedule once BUCHAR's full type inventory exists - i.e., after the
type-introducing phases of BUCHAR-5 land (5-3/5-3b dynamic & N-dimensional
arrays, 5-4 lists, 5-5 sets, 5-6 typed option records, 5-8 Vector/Matrix).
Only at that point is there a real, representative set of composite shapes to
design and validate the mechanism against.

Origin: a documented, scoped limitation surfaced by L9c-pre (`docs/done.md`,
2026-06-07). `inject_symbol` in `module_resolution_pass.cpp` (mirrored in both
PASCALLI and BUCHAR) now populates `declaredType` for cross-unit/cross-module
`Variable`/`Function` symbols whose type spec is a simple named scalar
(`integer`, `string`, ... via `helpers::ensureBuiltinType` name+kind
equivalence lookup - the correct mechanism given each `sem::Context` owns its
own `Type` instances). Symbols whose exported type is a record, array, list,
set, option type, pointer, `Vector`/`Matrix`, or user-defined alias still get
`declaredType == nullptr` -> `Error`, because no scalar type-name field exists
to resolve. That is currently harmless only because no test fixture exports a
non-scalar global/function across a module boundary yet.

Risk if left unaddressed once such fixtures appear: an `Error`-typed cross-
module symbol can fall through to whatever default codegen path handles
unknown types (the same "accidentally correct only because the test data is
all `int`" failure mode already identified in `t74_module_globals` for
scalars) - for composites this means wrong field offsets, wrong element
strides, or misinterpreted pointee layouts: silent type confusion at the
memory level, not just a missing `print`.

Goal: extend the cross-context type-resolution mechanism beyond the scalar
name+kind lookup to materialize equivalent composite `Type*` shapes
(element/member types, array dimensions, record field layouts, etc.) in the
importing context - or explicitly and deliberately decide the scoped
limitation should remain (e.g. require non-scalar cross-module values to be
accessed only through functions, never as raw globals) and encode that as a
real, diagnosed semantic error instead of a silent `Error`/`nullptr` fallback.
This is a decision-gate question - the right shape of "cross-context composite
type materialization" is an architecture choice, not a small patch, and must
be presented with options before implementation begins (rule 8 / dynamic vs.
hardcoded parity applies in full: both pipelines must materialize identical
composite `Type*` shapes).

Scope (mirror in both languages, identical structural gap):
- `languages/pascalli/sem/src/module_resolution_pass.cpp`
- `languages/buchar/sem/src/module_resolution_pass.cpp`
- possibly `src/compiler/sem/helpers.cpp` (`ensureBuiltinType` is scalar-only
  by design; a composite equivalent would be new shared infrastructure)

Tests: extend `t74_module_globals` (or add a new BUCHAR fixture) and
`uses_basic`/a new PASCALLI fixture to export and read back at least one
array, one record/option type, and one collection type across a module/unit
boundary; full `run_sem.py` and `run_compile.py` parity.

---

##### BUCHAR-RET - `void` as a declarable return type and `return` strictness (planned, recorded 2026-06-08)

Origin: developer noticed BUCHAR has zero semantic analysis of `return`
statements (`ReturnASTNode` appears nowhere in `buchar_sem.json`/`json_hooks.cpp`)
and that `void` is currently an internal-only type used solely as `print`'s
return type (`builtinReturnTypes`) - it cannot be written in source. Decision
gate held 2026-06-08: confirmed scope and design choices below before any code
changes.

Design decisions (confirmed):
- `void` is extended from a `print`-only internal concept into a real,
  user-declarable return type: `def f() -> void: ...` becomes valid grammar
  and semantics. The implicit return type for `def f():` (no `-> T` clause)
  remains `void` - explicit `-> void` and the omitted clause resolve to the
  *same* `Type*` (option "(a)": one concept, two spellings; no new
  type-compatibility surface to design).
- The `none` type/value concept raised in the same discussion is explicitly
  **deferred** - out of scope for this phase, to be revisited later as its own
  decision gate.

Scope (three independent strictness rules, each follows the established
`hook_call` -> `hook_buchar_check_*` -> `s.sem.errors.push_back(...)` idiom
already used by e.g. `hook_buchar_check_subscript_assignment_target`):

1. **Grammar - make `void` declarable.** Add a `void` keyword token to the
   BUCHAR lexer (`languages/buchar/manifest.json` / lexer spec) and a `'void'`
   alternative to `<type_expr>` producing `PrimitiveTypeASTNode{name:'void'}`
   (mirrors the existing `'bool'`/`'int'`/... alternatives in
   `languages/buchar/grammar/modules/buchar_types.bgsyn`); regenerate + submit
   lexer/parser, rebuild, smoke-test `def f() -> void: ...`.

2. **DONE (2026-06-08). Missing-`return` reachability check (option 1B - full
   analysis, not just syntactic presence).** Added `hook_buchar_check_function_returns`
   (`languages/buchar/sem/src/json_hooks.cpp`), wired postorder onto
   `DefFunctionDeclASTNode` via the new `def_function_returns_check` rule in the
   `resolve_types` pass (`buchar_sem.json`). A recursive `buchar_stmt_always_returns`
   /`buchar_stmt_chain_always_returns` pair walks the `BODY` `StmtItemASTNode`
   chain and `if`/`match`/`with` control flow (treating `while`/`for` as never
   guaranteeing a return, since their bodies may run zero times); the check is
   skipped entirely when the resolved `RETURN_TYPE` is `void` (including the
   implicit no-clause case). Regenerated + resubmitted
   (`bucle gen --language buchar --sem on` / `bucle submit --language buchar
   --what sem`); rebuilt `clang-release-win`. Validated dynamic == hardcoded via
   new goldens `tests/buchar/sem/t75_def_fn_missing_return` (expect_error) and
   `tests/buchar/sem/t76_def_fn_exhaustive_return` (positive `if`/fallthrough
   path), both passing `tests/buchar/harness/run_compile.py`; full BUCHAR
   compile-harness run (76 cases) and PASCALLI `run_sem.py` parity harness both OK.

3. **DONE (2026-06-08). `return`-statement type checking (options 2A+B
   combined).** Added `hook_buchar_check_return_type`
   (`languages/buchar/sem/src/json_hooks.cpp`), wired onto `ReturnASTNode` via
   the new `return_statement_type_check` rule in the `resolve_types` pass
   (`buchar_sem.json`, placed immediately before `def_function_returns_check`).
   The hook walks the scope-parent chain for the nearest `Scope` with
   `kind == ScopeKind::Routine` whose `owner` is a `DefFunctionDeclASTNode`,
   then enforces: declared `void` + `return <expr>;` -> "function declared to
   return 'void' cannot return a value"; declared non-`void` + bare `return;`
   -> "function declared to return 'X' must return a value"; declared
   non-`void` + `return <expr>;` -> checked via the existing
   `buchar_types_compatible`/`buchar_report_type_mismatch` "type mismatch:
   cannot initialize 'X' from 'Y'" diagnostic.

   Two blocking issues surfaced during implementation were resolved as a
   decision gate (both per developer direction, "1A"/"2A"):

   - **Grammar gap - bare `return;` was unparseable.** BUCHAR's grammar had no
     production for a valueless `return`. Per developer's refinement of option
     1A, `<return_stmt>` was factored into `'return' <return_stmt_tail>` with
     a new `<return_stmt_tail>` LL(1) fork on `'void' ';'` / `';'` / `<expr>
     <return_tail> ';'` (`languages/buchar/grammar/modules/buchar_statements.bgsyn`):
     **`return;` is defined as sugar for `return void;`** - both alternatives
     produce an identical `ReturnASTNode` with `VALUE` left unset, so the new
     hook needs no extra "which spelling" branching. Regenerated + resubmitted
     parser/lexer (`bucle gen --language buchar --parser on` / `bucle submit
     --language buchar --what parser`); rebuilt; smoke-tested both spellings
     with full dynamic == hardcoded parity (compile + run).

   - **Latent core bug - `<int literal> op <int variable>` inferred as
     `float`.** The new return-type check was the first consumer to compare an
     expression's `resolvedType` against a declared type, exposing a
     pre-existing defect in shared `helpers::type_matches_name`
     (`src/compiler/sem/helpers.cpp`): `"integer"`/`"real"` were matched as
     *literal type names* rather than *type-kind categories* (unlike
     `"numeric"`/`"ordinal"`/`"set"`, which are kind-based). Untyped integer
     literals carry the abstract category name `"integer"` (assigned by
     `infer_number_type_and_const`), while BUCHAR's concrete declared type is
     named `"int"` - so e.g. `n * 2` (param `n: int`) failed the
     `{"lhsType":"integer","rhsType":"integer"}` row, fell through to the
     generic `{"lhsType":"numeric","rhsType":"numeric","resultType":"float"}`
     row, and was silently mistyped `float` (masked until now because lowering
     doesn't consult `resolvedType` for binary-op codegen). Fixed (option 2A)
     by making `type_matches_name` treat `"integer"`/`"real"` as kind-based
     categories (`TypeKind::Integer`/`TypeKind::Real`), mirroring
     `builtin_type_kind`'s existing synonym handling - a small, language-
     agnostic core fix (confirmed harmless to PASCALLI, whose concrete
     `integer`/`real` types already carry the matching `TypeKind`, via a full
     `run_sem.py` pass).

   Validated dynamic == hardcoded via five new goldens under
   `tests/buchar/sem/`: `t77_return_void_legal` (positive, both `return;` and
   `return void;` spellings), `t78_return_value_arith` (positive, regression
   coverage for the literal/variable arithmetic typing fix - `n * 2`, `0 - n`),
   `t79_return_missing_value`, `t80_return_unexpected_value`,
   `t81_return_type_mismatch` (expect-error, one per diagnostic). Full BUCHAR
   compile-harness run (72 cases) and PASCALLI `run_sem.py` parity harness both
   OK.

4. **UNBLOCKED — Caller-side assignment type check (option 3A - close the
   general gap).** The `buchar_types_compatible` gaps that previously blocked
   this step are now fixed (see infrastructure fix committed 2026-06-09):
   - Gap 1 (Real literal `"real"` vs declared type `"float"` name mismatch):
     resolved by making `impl_sem_infer_number_type_and_const` stamp literals
     with language-specific names from `SemanticNamePolicy.literalIntTypeName`/
     `literalRealTypeName` (sourced from `namePolicy` in each language's
     sem.json, baked into generated `semantic_registry.generated.cpp` at codegen
     time - zero JSON I/O in the hardcoded pipeline). BUCHAR declares `"int"` /
     `"float"`; PASCALLI keeps `"integer"` / `"real"`. The `Integer&&Integer`
     shortcut in `buchar_types_compatible` was removed as now redundant.
   - Gap 2 (numeric literal → PhysicalQuantity coercion): resolved by adding
     an explicit `PhysicalQuantity ← Integer/Real → true` rule in
     `buchar_types_compatible` (before the kind-gate), consistent with the
     language-semantics decision that a bare numeric literal takes on its
     declared unit by contract.
   - Gap 3 (tuple cascade from Gap 1): resolved by Gap 1 fix.
   Full harness (`run_sem.py`): OK after the infrastructure fix.

   **Remaining work**: implement the step 4 check itself: extend
   `hook_buchar_propagate_name_type` (or wire a sibling hook into
   `let_value_decl_type`/`var_value_decl_type`) to call
   `buchar_types_compatible`/`buchar_report_type_mismatch`, so
   `let x: int = "str";` and any other initializer type mismatch is caught
   uniformly. Test with new goldens proving both the diagnostic (expect_error)
   and the happy path (typed/inferred declarations compile and run).

Pipeline parity (P6/LA6): every new rule/hook must be exercised through
`run_sem.py`/`run_compile.py` with goldens captured from the dynamic pipeline;
both positive cases (`def f() -> void:` compiles and runs) and each new
diagnostic (missing return, return type mismatch, void-with-value,
non-void-without-value, caller assignment mismatch) need dedicated test cases
proving dynamic == hardcoded for both the AST/sem/diagnostic shape and (for the
positive cases) the executable output.

Tests: new cases under `tests/buchar/sem/` (and `tests/buchar/compile/` for the
positive `-> void` path) - at minimum one golden per diagnostic plus the
`def f() -> void:` happy path; bootstrap via `update_golden_sem.py --write-missing`.

---

### Pascalli language completeness

#### L9c - Unit-level shared global variables (planned, recorded 2026-06-07)

Goal: complete the unit-system feature set L9/L9b built - exported
(`interface`-section) and internal (`implementation`-section) unit-level `var`
declarations become real, addressable, linkable BIR globals, so importing
units (and the program) can read and write them across translation units -
giving PASCALLI the same cross-module shared-storage capability BUCHAR's 5-1b
just delivered, reusing the now-proven generic infrastructure it built.

Architecture decision (confirmed 2026-06-07): the lowering logic lives in the
**shared, generic `impl_lower_unit`/`impl_lower_program`** in
`src/compiler/lowering/ops/lower_ops.cpp`, not in a PASCALLI-specific override.
Rationale - PASCALLI already relies on these shared functions for all other
unit structure (unlike BUCHAR, which has its own language-specific
`lower_module_program` because its module model differs structurally from
Pascal units), and PASCALLI's case requires **zero language policy**: `var`
declarations carry no initializer (`VarDeclarationItemASTNode` has only
`IDENTIFIERS`/`TYPE` - always zero-initialized) and `const` is already
constant-folded/inlined at use-sites (`SymbolKind::Constant`, `lower_ops.cpp:581`
- never needs storage). The added logic is therefore purely structural -
classify the symbol, create a zero-initialized `Global`, cache in
`symToGlobal` - true Tier A / LA2 generic infrastructure that benefits any
future unit-based language for free, with no risk of language-policy
contamination (no const-folding split, no deferred-init thunks, no ARC
release to encode).

Confirmed existing gap (concrete fixture already in the tree):
`tests/pascalli/sem/uses_basic/mylib.pas` declares `var RunCount: Integer;` in
its `interface` and assigns `RunCount := 0;` in its `initialization` block -
but `impl_lower_unit` never lowers interface/implementation-level `var`
declarations to any storage at all, so that assignment silently creates a
phantom local alloca inside `mylib_init` that is discarded on return. The
existing test only "passes" because nothing ever reads `RunCount` back - this
is the bug L9c fixes, not a separate concern (the fix is the same mechanism).

Scope:

- **Cross-unit bridging** (`impl_lower_unit` line ~2148 and `impl_lower_program`
  line ~2094, currently `Procedure`/`Function`-only): extend both predeclare
  loops to also bridge `SymbolKind::Variable` external symbols into
  `C.symToGlobal` via `C.B.createExternalGlobal` (mirrors the existing
  `symToFn` bridging pattern - fully generic, parallels BUCHAR's
  `predeclare_external_function_stubs` extension from 5-1b).
- **Unit-level var lowering**: `impl_lower_unit` currently only walks
  `IMPLEMENTATION.DECLARATIONS` for routine bodies and never touches
  `INTERFACE.DECLARATIONS` `var`/`const` blocks. Add a walk over both
  `INTERFACE` and `IMPLEMENTATION` declaration sequences that intercepts
  `VarDeclarationBlockASTNode`/`VarDeclarationItemASTNode` (before the generic
  `lowerStmtCallback` alloca-based dispatch reaches them), resolves each
  identifier's `Symbol`, and creates a zero-initialized `Global` via
  `C.B.createGlobal` - `isConst = false` always (no `let`-equivalent for unit
  vars in Pascal), type from the existing `bir_type`/`sem_to_bir` machinery
  (parity with however local `var` types already lower). `const` blocks remain
  untouched (already correctly inlined, no storage). Exported vs. internal
  linkage follows the existing P5-established rule: names declared in
  `INTERFACE` go into `C.M.exportedGlobals` (mirrors the existing
  `exportedFunctions` collection from `INTERFACE.DECLARATIONS`); names declared
  only in `IMPLEMENTATION` get `InternalLinkage` at the LLVM materialization
  layer (already implemented generically in `bir_to_llvm.cpp` from 5-1b - no
  further core change needed there).
- **`impl_lower_program`**: top-level program `var` declarations are
  intentionally out of scope - they are not exportable (programs cannot be
  `uses`d) and correctly remain `main`-local allocas; no change needed there
  beyond the cross-unit bridging extension above (so the program can read/write
  `var`s exported by units it uses).

Tests: extend `uses_basic` (`mylib.pas`'s existing `RunCount` fixture is ready
- add a read/write of `RunCount` from `main.pas` to turn the latent gap into an
explicit, golden-validated case) and/or add a new `uses_shared_var` case
covering: cross-unit `var` read, cross-unit `var` write observed by the
exporting unit's own code (and vice versa), and an internal
(`implementation`-only) unit-level `var` that must NOT be visible/exported.

Validate: rebuild, parity-check both pipelines (`run_sem.py`), full
`run_compile.py`-equivalent for PASCALLI if one exists, `check_regen_idempotence.py`.
No `buchar_lower.json`/`pascalli_lower.json` regeneration is expected - this is
a change to the generic C++ lowering routine, not to op contracts (P3 does not
apply; no new op is introduced).

---

#### L8 - Nested procedures and static links (optional)

Implement only if real use cases require it.

- Nested procedure declarations inside a procedure body.
- Static link parent-frame pointer passed as a hidden first argument.
- Access to enclosing scope variables through the static link.
- Calling convention changes and scope-chain frame address tracking.

---

### BUCLE infrastructure phases

#### B1 - Runtime ownership decision

Decide whether the BUCLE/PASCALLI runtime stays LLVM-materialized or is
externalized as a separately compiled and linked library. The decision must
account for PASCALLI distribution and the longer-term BUCHAR deployment model.

SEP-2 completed the language runtime registration foundation via
`registerLanguageRuntime`, so B1 can now be evaluated without the previous core
runtime contamination.

---

### Source formatter - `bucle fmt`, `pascalli fmt`, `bubas fmt`

Architecture and opcode reference:
`docs/references/architecture/fmt_system_reference.md`.

#### FMT-5 - Grammar annotation support for `fmt.json` skeleton generation

Deferred until prioritized.

- Extend the `.bgsyn` grammar parser to recognize optional `fmt:{}` annotation
  blocks without changing existing grammar behavior.
- Let `bucle gen` produce a `<lang>_fmt.json` skeleton from annotated grammar
  rules.
- Keep `fmt.json` as the canonical source of truth; annotations only reduce
  initial authoring cost.

---

## Notes

- Final fixes must remain in canonical sources, not only in generated outputs.
- BUCHAR compile parity harness: `python tests/buchar/harness/run_compile.py`.
- Pascalli semantic/lowering parity harness: `python tests/harness/python/run_sem.py`.
- Regeneration audit: `python tests/harness/python/check_regen_idempotence.py`.
- Preferred development build preset: `build-clang-cl-debug-(buchar/dev)`.
- Runtime ABI naming and shared string ownership remain part of B1.
