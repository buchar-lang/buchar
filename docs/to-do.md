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
| 5-1 `uses` grammar/AST | `UsesDeclarationASTNode` and grammar rule exist. | Finish semantic/module-resolution behavior or document the intentional limit. |
| 5-1 stdlib | `languages/buchar/stdlib/SIUnits.bu` exists. | Decide whether to split into the planned multi-file BaseSI/BaseCGS/Rules layout. |
| 5-2 static arrays | Implemented and tested through t60-t69 coverage. | Keep compile-error cases manual or extend the harness with expected-error support. |
| Dynamic arrays/views | Type and constructor stubs exist. | Implement runtime, sem, lowering, and ARC behavior. |
| Lists/sets | Type and constructor stubs exist. | Implement runtime-backed operations. |
| Records/keyword args | Not implemented as BUCHAR record/keyword feature. | Add grammar, AST, sem, lowering, and tests. |
| `with` binding | Not implemented. | Add scoped binding AST, sem, lowering, and tests. |
| Vector/matrix/linalg/sparse | Not implemented. | Depends on collection/runtime foundations. |

##### 5-1 completion - `import` module system (complete - validated 2026-06-07, pending commit + done.md move)

Goal: `import ModuleName;` imports exported top-level names from another `.bu`
file. BUCHAR has no separate interface section and no `unit` keyword; all
top-level names are exported except names beginning with `_`.

Decision-gate outcomes (confirmed 2026-06-07):

- Keyword: rename the grammar terminal spelling from `'uses'` to `'import'`
  (the internal `UsesDeclarationASTNode` AST type name is retained - this is a
  surface-syntax rename only, no AST shape change).
- Syntax shape: keep the existing one-module-per-statement form
  (`UsesDeclarationASTNode { module_name: string }`), matching the documented
  contract ("multiple import lines allowed; order does not matter"). No
  comma-separated list (PASCALLI's `UNITS` sequence shape was rejected as
  unnecessary scope growth).
- Architecture: a BUCHAR-specific `BucharModuleResolutionPass` mirroring
  PASCALLI's `ModuleResolutionPass` pattern (bridge pass per P1, same
  `sem::Context` fields/lifecycle), not a shared/generic core abstraction.

##### Module-vs-program architecture (decision gate, confirmed 2026-06-07)

Validating `import` surfaced a genuine architectural gap: BUCHAR's flat-package
grammar has no syntactic way to tell "compile as importable module" from
"compile as entry program" (both parse as `ProgramASTNode`), which produced a
`duplicate symbol: main` link error once a `.bu` dependency file was compiled
alongside the program. Resolving this required a real design decision, not a
workaround. Outcome - explicit, declared, compile-time-checked module identity
(the Go `package main` vs `package foo` model), not Python's runtime
`__name__ == "__main__"` heuristic and not an inferred/structural
classification:

- New leading declaration `module Name;` marks a `.bu` file as a module file.
  It must be the first top-level declaration when present (mirrors Pascal's
  `unit X;` convention). The declared `Name` is cross-checked against the
  filename `import` resolves by (mismatch is a sem error).
- A module file can be `import`ed but can **never** sensibly be the program
  entry point. This is enforced **structurally** by lowering, not by a
  sem-level "entry file cannot carry `module Name;`" diagnostic (that check
  was attempted and removed - decision gate, confirmed 2026-06-07, see note
  below): `module`-declared files always lower to `isUnit = true` BIR with no
  `main`, in every compile context, so the original `duplicate symbol: main`
  link error is now structurally impossible. Directly compiling a
  `module`-declared file as the program produces a link-time
  "undefined symbol: main"-class diagnostic - a narrow misuse case left
  unrefined by design choice, not oversight.
- A file **without** a `module` clause keeps today's loose, Python-style
  top-level-statement freedom and may be the program entry point. Such a file,
  when reached only as an `import` dependency, is itself an error under the
  rule above only if it carries `module Name;` - a plain program-shaped file is
  simply not expected to be imported as a dependency in this design (no
  "compile a script as a library" duality is supported).
- Rejected alternatives: (a) the user's original `run:`/`export:`/
  `initialization:`/`finalization:` four-construct proposal - rejected as
  larger surface than needed and because `export:` would duplicate the
  already-decided `_`-prefix export rule (DG-5-E); (b) "structural
  classification" (infer module-vs-program from absence of top-level
  statements) - rejected because it is inferred rather than declared, leaving
  a seam ("this file could in principle be compiled standalone someday");
  (c) Python's `__name__ == "__main__"` runtime-check style - rejected outright
  as contrary to BUCHAR's clarity goal ("Buchar must be much cleaner in this").

##### Module lifecycle - `initialization:` / `finalization:` (decision gate, confirmed 2026-06-07)

A module needs a place to run setup/teardown code on import/unload. Outcome:

- `initialization: <stmts> .` and `finalization: <stmts> .` are new optional
  named blocks, legal **only** inside `module`-declared files, in canonical
  order (declarations, then optional `initialization:`, then optional
  `finalization:`, each at most once). Block body shape reuses the existing
  colon-body-terminated statement-sequence pattern (`using:`/`def:`).
- Inside a `module`-declared file, **only declarations and these two named
  blocks are legal at the top level** - any bare top-level executable
  statement is an error. This is intentionally stricter than program files,
  for clarity: a module reads top-to-bottom as "what it provides / what
  happens on load / what happens on unload", with no third, implicit,
  Python-style "module-level code runs on import" channel competing with the
  explicit blocks.
- Enforcement of the "declarations + named blocks only" restriction is pushed
  to **semantic analysis** (in `BucharModuleResolutionPass` or a small
  dedicated check), not the grammar/parser. Rationale: BGSYN is
  context-free, and making `<top_decl>` exclude `<stmt>` conditionally on an
  earlier `module` clause would be parser-state contextuality the grammar does
  not use anywhere else. Parsing stays permissive (existing `<top_decl>`
  shape); sem walks `DECLS` and flags any bare `<stmt>` outside
  `INITIALIZATION`/`FINALIZATION` as a semantic error.
- `initialization:`/`finalization:` are **not** legal in program (non-module)
  files - a program has no "load" event distinct from running its own body,
  and no natural "unload" event beyond process exit. Keeping the two grammars
  disjoint (module: strict/declared-lifecycle; program: loose/Python-style)
  is what keeps the design unambiguous.
- Rejected alternative: a single combined load/unload construct (D-style
  `static this()`/`static ~this()`) - two separate named blocks map directly
  onto the already-existing, separate `unitInitNames`/`unitFinalNames`
  `sem::Context` fields and read more explicitly; no reason to invent
  something less direct than what the infrastructure already expects.
- Maximizes PASCALLI-infrastructure reuse (the phase's founding goal): a
  BUCHAR module becomes structurally homologous to a PASCALLI unit
  (declarations -> `initialization:` -> `finalization:`), differing only in
  dropping the `interface`/`implementation` split - which DG-5-E's `_`-prefix
  export rule already replaces. Reuses, with no new core fields:
  `sem::Context::unitInitNames`/`unitFinalNames`/`unitInitSet`/`unitFinalSet`,
  `BIR::Module::isUnit`/`exportedFunctions`, the `<name>_init`/`<name>_final`
  DFS-ordered call generation in `lower_ops.cpp`, and the P5 `InternalLinkage`
  rule for unit-module runtime helpers.

Already present:

- Grammar rule for `uses Name;` (being renamed to `import Name;`).
- `UsesDeclarationASTNode`.
- Stable generated AST/parser artifacts for the node.
- Generic core fields for unit lifecycle (`unitInitNames`/`unitFinalNames`/
  `unitInitSet`/`unitFinalSet`, `BIR.isUnit`/`exportedFunctions`) - populated
  today only by PASCALLI; BUCHAR will populate the same fields via its own
  pass, per P1.

Phase plan:

1. Grammar: rename `'uses'` keyword spelling to `'import'` in
   `buchar_declarations.bgsyn` (+ doc comment in `buchar.bgsyn`); add the
   `module Name;` leading-declaration rule and `initialization:`/
   `finalization:` block rules (new `ModuleDeclarationASTNode` and lifecycle
   block AST shapes, reusing the colon-body-terminated block pattern);
   regenerate and submit lexer/parser/AST artifacts.
2. New `BucharModuleResolutionPass` (`languages/buchar/sem/`): resolves
   `import Name;`, searches the source file's directory first then
   `languages/buchar/stdlib/`, parses `Name.bu`, injects exported top-level
   symbols (skipping `_`-prefixed names) into a `Unit` scope, and replays
   `basedim`/`dim`/`prefix` declarations through the existing hooks
   (`hook_buchar_declare_basedim`/`_dim`/`_prefix`) so the dimension side
   tables (`dimSystems`/`dimVectors`/`dimScales`/`dimPrefixes`) propagate.
   Cycle detection and "module not found" diagnostics mirror PASCALLI's
   `resolve_unit`. Also: populate `unitInitNames`/`unitFinalNames`/
   `unitInitSet`/`unitFinalSet` from presence of `INITIALIZATION`/
   `FINALIZATION` children (mirrors `resolve_unit` lines 197-210), and run the
   "declarations + named blocks only" structural check for `module`-declared
   files (sem-level enforcement per the lifecycle decision gate above), plus
   the declared-name-vs-filename cross-check. (A sem-level "entry file cannot
   carry `module Name;`" check was attempted and removed - see the
   module-vs-program decision gate above for why; entry-point safety is
   structural, via lowering, not a sem diagnostic.)
3. Wire the bridge pass: `buchar_sem.json` `extensions.bridgePasses`
   (`pre-package`, `preserveContextFields` matching PASCALLI's set), plus
   `buchar_control_panel.cpp` (`registerFactory`, `resolve-uses` alias, and
   default AST pass plan ordering with `resolve-uses` first).
4. Lowering: map `UsesDeclarationASTNode` to `buchar_lower_noop` in
   `buchar_lower.json`; add lowering for `ModuleDeclarationASTNode` (sets
   `C.M.isUnit = true`, suppresses `main` emission, applies `InternalLinkage`
   per P5) and for `initialization:`/`finalization:` blocks (lower into
   `<name>_init`/`<name>_final`, mirroring `impl_lower_unit`); regenerate and
   submit lowering artifacts.
5. Tests: `t58_import_basesi` (`import SIUnits; using SI: ...` resolves
   imported dimensions - requires `SIUnits.bu` to gain a `module SIUnits;`
   declaration), `t59_import_not_found` (expected-error case, manual
   verification via `harness.skip` like `t69`), `t70_import_symbols`
   (cross-file `def` function import and `_`-prefix export filtering -
   **scoped to functions only in this phase**; cross-file `let`/`var`
   *variable* reference is deferred to 5-1b, see decision gate below), plus
   new cases for: a module with `initialization:`/`finalization:` whose side
   effects are observable on import; a module file with an illegal bare
   top-level statement (sem error); a declared-name/filename mismatch (sem
   error).
6. Validate: rebuild, parity-check both pipelines, `run_compile.py`,
   `check_regen_idempotence.py`.

Completion notes (2026-06-07):

- All six phase-plan steps implemented as specified above. Lowering for
  `ModuleDeclarationASTNode`/`InitializationBlockASTNode`/
  `FinalizationBlockASTNode` lives in `lower_module_program` (BUCHAR
  `lower_ops.cpp`), gated by a `node_type_is` suffix-match dispatch at the top
  of `impl_buchar_lower_program` (no `buchar_lower.json` entries needed - these
  nodes are intercepted before the generic dispatch chain, confirmed against
  `lowering_engine.cpp::dispatchStmt`).
- A second cross-module bridging gap surfaced beyond the deferred-to-5-1b
  variable-export gap: the regular program "main" lowering path
  (`impl_buchar_lower_program`) had no predeclare step for imported *function*
  symbols and never invoked imported modules' `_init`/`_final` lifecycle
  functions - only `lower_module_program` (a module importing another module)
  had this. Fixed by factoring `predeclare_external_function_stubs` and
  `call_unit_lifecycle_fns` into shared helpers used by both paths, mirroring
  core's `impl_lower_program` predeclare/lifecycle-call blocks
  (`lower_ops.cpp:2077-2113`).
- A third parity gap (P2 violation) surfaced in dynamic mode: `dimSystems`/
  `dimVectors`/`dimScales` populated by `replay_dim_decl` during the
  `resolve-uses` bridge pre-pass were dropped twice before
  `interpretSemanticPackage` ran its JSON-driven pass - first because
  `run_dynamic_pipeline` (`src/compiler/sem/execution.cpp`) never copied them
  from the bridge pre-pass context (`pre`) into `result.sem` (alongside
  `unitScopes` etc.), and second because `interpretSemanticPackage`'s
  save/restore-around-`sem = {}` block (`src/compiler/sem/interpreter.cpp`)
  didn't carry them either. Both fixed; `dimSystems`/`dimVectors`/`dimScales`
  added to `buchar_sem.json`'s `preserveContextFields` (descriptive contract
  metadata) and regenerated/submitted.
- `t58_import_basesi`/`t59_import_not_found`/`t70_import_symbols` updated for
  the new strict module-file shape; `t70`'s `mathutil.bu` rewritten
  function-only (the old `let factor`/`var _hidden` shape is now a sem error -
  `is_unsupported_module_value_declaration`). New cases added:
  `t71_import_lifecycle` (observable `initialization:`/`finalization:` side
  effects through `import`), `t72_module_bare_statement` and
  `t73_module_name_mismatch` (sem-error cases, `harness.skip`-documented per
  the `t09`/`t69` convention - error messages verified to match verbatim).
- Validated: `run_compile.py` (65/65 OK, full dynamic==hardcoded parity
  including new `t71`/goldens bootstrapped for `t58`/`t70`), `run_sem.py`
  (PASCALLI parity harness - OK, confirming the core `execution.cpp`/
  `interpreter.cpp` changes preserve PASCALLI behavior), and
  `check_regen_idempotence.py` (OK for buchar/pascalli/bubas, dev==stable).

##### Cross-module variable export (decision gate, confirmed 2026-06-07) - deferred to 5-1b

While wiring module lowering, validating `t70_import_symbols`'s
`import mathutil; ... print(factor);` (referencing an exported `let factor` from
another file) surfaced a second, larger architectural gap: **BIR has no
global-variable construct at all** (`include/bucle/compiler/bir/module.hpp:28`
is a literal `// TODO: globals, data layout, attrs`). Core's existing
cross-unit symbol bridging (`lower_ops.cpp:2084,2138`, used by PASCALLI)
pre-declares stub *functions* for external `Procedure`/`Function` symbols only
- there is no mechanism at any layer (BIR, lowering, LLVM materialization,
linkage) for an external `Variable` symbol to resolve to persistent,
cross-translation-unit storage. `print(factor)` in `main.obj` needs to read a
value living in `mathutil.obj` - exactly what a global variable is.

Outcome - **option 1 chosen**: this is a separate, larger phase
(`5-1b`, below), not part of `5-1`. `5-1` ships with cross-module *function*
import working (the use case that motivated `import` - `SIUnits` dimensions and
shared `def` helpers); `t70_import_symbols` is scoped to function-only import
and `_`-prefix filtering for this phase. Rejected alternatives: (a) implement
minimal BIR globals now as part of `5-1` - rejected as scope creep, this is a
multi-layer infrastructure project in its own right; (b) inline exported `let`
constants at the import site (constant substitution, sidestepping storage
entirely for immutable bindings) - rejected for now because it would make
cross-module `let` access semantically different from same-module access
("inlined value" vs. "loaded value", with its own P6 parity obligations) -
worth reconsidering as a complementary optimization once 5-1b lands proper
global storage, but not as a substitute for it.

##### 5-1b - BIR global variables and cross-module variable access

Goal: complete the cross-module symbol story that `5-1` deliberately deferred -
let exported `let`/`var` top-level declarations resolve to real, addressable,
linkable storage so importing modules can read (and, if allowed, write) them.

Scope:

- **BIR core** (`include/bucle/compiler/bir/module.hpp`): replace the
  `// TODO: globals` placeholder with a generic `Global` construct - name,
  type, mutability (`const`/`var`), optional constant initializer. Tier A
  (LA2): purely structural, no language policy.
- **Lowering** (Tier A op in `bucle_lower_ops`, parity rules P3/P6 apply):
  a generic declare/reference-global op. Module-level `let`/`var` declarations
  lower to BIR globals (instead of today's `main`-local allocas) when
  `C.M.isUnit` is set; the existing external-symbol bridging
  (`lower_ops.cpp:2084,2138`, currently function-only) extends to `Variable`
  symbols, declaring an external reference to the exporting module's global.
- **Initialization-order semantics** (decision point - resolve at phase start):
  trivial constant initializers go directly into the global's LLVM initializer
  (data-section, no runtime code); non-constant initializers become assignment
  statements run once at module load - which dovetails directly with the
  `initialization:` infrastructure `5-1` just built (no separate "implicit
  global-init" mechanism needed). ARC-managed global values (string/array/list)
  release in `finalization:`.
- **LLVM materialization** (`bir_to_llvm.cpp`): emit `llvm::GlobalVariable` per
  BIR global; linkage follows the already-established P5 rule
  (`InternalLinkage` for non-exported names in unit modules, `ExternalLinkage`
  for exported names and the importing side's extern declarations).

Open decision points to resolve when this phase starts (do not pre-decide
here - flag at the phase's own decision gate):

- Should mutable `var` be exportable/shared across modules at all, or should
  cross-module shared mutable state be restricted/disallowed as a language
  policy choice (with consequences for future concurrency semantics)?
- The exact rule for "trivial enough to be a data-section constant initializer"
  vs. "needs runtime `initialization:` code".
- Multi-import safety for ARC-managed globals - a module imported from many
  places must initialize/finalize exactly once; the existing `unitInitSet`/
  `resolved`-set dedup machinery (already in `BucharModuleResolutionPass`)
  looks like the natural fit, but must be confirmed against the BIR/LLVM
  materialization side too (P6).

Tests: extend `t70_import_symbols` (or add `t70b_import_variable`) once globals
land, covering live cross-module `let` read (and `var` read/write if allowed),
plus an ARC-managed exported value (string/array) to validate init/final
release ordering across multiple importers.

Potential stdlib split from the original roadmap (not part of this phase):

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

---

### Pascalli language completeness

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
