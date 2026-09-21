<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE / BUCHAR / PASCALLI / BUBAS

## Critical implementation notes memory

Dense, high-leverage gotchas for anyone (human or AI agent) changing this
codebase. Each is a real trap that has silently broken parity, corrupted memory,
or leaked a semantic error to LLVM. They are point-in-time observations — verify
file paths/behaviour against current code before relying on a detail.

### Workflow, build & tests

- **Release presets only — never debug.** Use `llvm-mingw-release-dev` +
  `build-llvm-mingw-release-dev` for all work; the corresponding `stable`
  presets are for submission/parity validation. Debug presets are forbidden
  (different optimisation/LLVM-assertion behaviour, used by no harness). `dev`
  links the **generated** parser/lexer from `out/generated/`; `stable` links the
  **canonical** trees under `languages/<lang>/`.
- **Compile artifacts → `out/` or `local/` only.** The CLIs have **no default
  output dir** — an omitted `--output-dir` drops `.exe`/`.ll`/`.obj`/`.bir` into
  the CWD. Always pass `--output-dir out/ir/…` / `local/playground/…`. Throwaway
  `.bu`/`.pas`/`.bas` probes go under `local/playground/` (gitignored). Do **not**
  use the harness scratchpad (a user-profile temp folder) for either.
- **`run_compile.py --write-golden` is global unless scoped.** With no positional
  pattern it rewrites **every** golden (CRLF→LF churn on Windows). Pass a
  substring pattern (`run_compile.py <name> --write-golden`) to scope both which
  cases run and which goldens are written; after a no-pattern run,
  `git checkout -- tests/buchar/cases/compile/` to drop the churn. The BUCHAR harness stores
  only stdout/error goldens and checks dynamic==hardcoded live (no `.ll`/`.bir`
  goldens).
- **A handful of error goldens embed raw numeric token IDs** (`got token:
  id=NNNN`). Tokens are generated from grammar terminal literals, so adding or
  removing **any** lexer terminal renumbers the table and breaks exactly those
  goldens (find with `grep -rln "id=20" tests/buchar/cases/compile/`) — regenerate just
  them, confirming the only delta is the number.

### BUCLE core (all languages)

- **Dynamic == hardcoded parity is non-negotiable and has several hand-sync
  points.** Dynamic mode interprets the JSON sem/lowering packages at runtime;
  hardcoded mode runs generated C++. A change made in only one path is a silent
  parity defect (symptom: one mode compiles correctly, the other miscompiles).
  New **lowering op** → three sites (`dyn-lower/validator.cpp`,
  `dyn-lower/interpreter.cpp`, `gen/emit_lower_package.cpp`) + node→op in
  `<lang>_lower.json`, then regen + submit. An op missing from the emitter
  silently generates a no-op stub.
- **`interpretSemanticPackage` begins with `sem = {}`.** Any `sem::Context` field
  populated *before* that reset (by a bridge pass or init) must be saved/restored
  in `interpreter.cpp` (rule P2); owned `unique_ptr<Scope>` before raw `Scope*`
  containers. A bridge-populated node-keyed map (e.g. `constValue`,
  `retainedModuleAsts`) needs transfer at **both** hops — the `execution.cpp`
  `run_dynamic_pipeline` bridge→result copy **and** the `interpreter.cpp` reset.
- **Two independent sem-`Type`→BIR-`Type` mappings must agree on aggregate
  layout** or aggregate copies corrupt memory: `sem_to_bir` (buchar
  `lower_ops.cpp`) and core `bir_type` (`src/compiler/lowering/ops/lower_ops.cpp`).
  The trap: a `StaticArray` *value* decays to an 8-byte pointer, but embedded by
  value in a record/tuple/dynarray element it must be laid out **inline**
  (`[N x elem]`). If one mapping inlines and the other decays, `sizeof` disagrees
  → `memcpy` copies half the aggregate → silent corruption. Both have `*_inline`
  helpers; both Record/Tuple arms must build fields through them.
- **`impl_copy_aggregate` handles only Record/Tuple.** It declines a top-level
  `StaticArray` (bir_type decays it to a pointer; forcing an inline memcpy into a
  pointer-sized temp corrupts the heap) and ignores `FixedString`. Do inline
  static-array copies locally per-site (`*_inline` size + `memcpy` from the source
  address); FixedString via `impl_initialize_fixed_string`.
- **ARC finalizer model.** ARC-managed heap types own an optional per-type
  destructor slot (type descriptor field 2). A heap type owning nested buffers
  (`dynarray` owns data/shape/strides; string) frees them in its destructor; ARC
  frees the payload itself. Local ARC values are released at scope exit by a
  predicate keyed on `TypeKind::String` — broaden it (owning kinds only, never
  non-owning `view`) when adding an owning kind.
- **An imported unit is never sem-analysed** — the importer only harvests its
  symbols. Any value the normal sem rules would record (const values, enum
  ordinals, routine signatures, composite type shapes) must be **injected by
  hand** in `ModuleResolutionPass` to cross a `uses`/`import` boundary.

### BUCHAR

- **BGSYN register timing — capture `$` immediately after its `$` terminal.** `$`
  yields the *current* token's lexeme; if the action block is attached after a
  later terminal, `$` is that terminal's text, not the identifier. Attach
  `SETA <field> $` to the `$` terminal itself, or use an `<ident>` subrule that
  pushes an `IdentifierASTNode` before any other terminal is consumed. Same care
  for `#`.
- **New sem pass → also add it to the hardcoded pass plan.** `buchar_sem.json`'s
  `passes` array drives dynamic mode only. Hardcoded mode runs a hand-maintained
  ordered plan in `languages/buchar/interface/src/buchar_control_panel.cpp`
  (`registerAstPassAlias` + `registerDefaultAstPassPlan`). A pass in the JSON but
  not the plan runs only in dynamic mode → parity defect.
- **New sem hook → also declare it in the hand-written
  `json_hooks.hpp`.** The generated hardcoded `passes.cpp` calls each hook by
  name; without a visible declaration the build fails. Three sites move together:
  def in `json_hooks.cpp`, decl in `json_hooks.hpp`, rule in `buchar_sem.json`.
- **Sem has no expected-type (top-down) channel.** `resolve_types` is a single
  post-order pass and `SemOpState` carries no expected type, so a parent's
  declared type is unknown when a child literal resolves. Propagate a declared
  type to a bare literal by **rewriting at the parent hook** (var/let-decl,
  assignment, return) which fires post-order with both the declared type and the
  resolved literal available — no JSON/regen, parity-safe.
- **`ArrayLiteralASTNode` has no sem self-typing hook**, so its `resolvedType` is
  null and `buchar_types_compatible(expected, null)` is vacuously permissive —
  element checking must be done by a dedicated parent-hook helper or ill-typed
  elements leak to LLVM (SG1 violation). Lowering dispatches a polymorphic literal
  by **op-remap + null-guard** (remap `ArrayLiteralASTNode` to the collection's
  construct op in `buchar_lower.json`; the op early-returns unless `resolvedType`
  matches). Reusable pattern for future collection literals.
- **`set[T]` is `TypeKind::HashSet` (ARC hash table, `ptr-i8`), NOT
  `TypeKind::Set`** (that is PASCALLI's value bitset). Never conflate; `isArcOwning`
  includes HashSet. When adding a `TypeKind`, audit exhaustive switches with no
  `default` (e.g. `areTypesStructurallyEquivalent`).
- **Undeclared identifiers are now reported** (`hook_buchar_check_unknown_identifier`,
  post-resolve pass). Its exclusion set is fragile — an identifier is skipped by
  structural role (`func_callee`/`for_name`/`arg_name`/`field_name`, marked in
  grammar), by `resolvedSymbol`/`resolvedCall`/non-error `resolvedType`, or by
  naming a physical-dimension registry entry (`dimSystems`/`dimVectors`/
  `dimScales`/`dimPrefixes`). A **new** structural-identifier context not covered
  by a test will false-positive — mark it with a structural role and add the role
  to the hook's skip list.
- **Foreach loop variables are loop-local.** The element and `at` indices are
  declared into the loop's own block scope (`owningScope[ForASTNode]`), not the
  enclosing scope, so they don't leak past the loop; the `where`/body see them via
  the block scope. Using one after its loop is a compile error.
- **BUCHAR releases ARC locals at scope exit (5-12B).** `impl_buchar_lower_def_fn`,
  `impl_buchar_lower_program`, and `impl_buchar_lower_return` call core
  `emit_scope_releases(C, skipReturned)` before every `ret` (BUCHAR owns its
  function/program lowering, so — unlike core `lower_subroutine_body` — it must
  invoke the release explicitly). Three coupled invariants keep it balanced: (1) an
  **uninitialised** ARC local (`var s: string;`, ARC-leaf record/tuple with no
  initializer) MUST be null/zero-inited at its decl or the release (and the
  reassign/unpack "release old value") reads stack garbage; (2) a value **returned
  by identity** (`return xs`) is passed as `skipReturned` so it moves to the caller
  instead of being freed here (double-free otherwise); a borrowed sub-object return
  (`r.field`) is retained instead. (3) `own`/`Copy` ARC params are released (their
  prologue copy-in balances it); borrow/ref params are not. Adding a new ARC
  `TypeKind` or a new local/return shape must preserve all three.
- **The ARC type registry is process-wide shared (`linkonce_odr` + COMDAT).**
  `bucle_arc_registry`/`bucle_arc_count` (core `llvm_runtime.cpp`) are shared across
  every separately-compiled module so a type id (an index into the table, stored in
  each object header) denotes the same descriptor regardless of which module
  allocated vs released the object. A per-module `internal` table segfaults on a
  cross-module release (id space mismatch). The table is a fixed 64 slots with no
  bounds check and per-module registration is not deduplicated — a distant overflow
  edge to fix if a program ever registers >64 (types × modules).
- **`ref[T]` transparency: consult the symbol, not `resolvedType`.** A reference
  identifier's `resolvedType` is rewritten to the *referent* `T`
  (`hook_buchar_ref_transparent_deref`, forced to a mutable LValue) so ordinary
  value/write-through contexts "just work" — but that means `resolvedType[node] !=
  sym->declaredType` for a reference. Any site that must know a node *is* a
  reference (rebind detection, `ref`-of-`ref`, call forwarding) must read
  `resolvedSymbol[node]->declaredType->kind == Reference`, never the transparent
  `resolvedType`. Rebind vs write-through is discriminated purely by the RHS being
  a `RefExprASTNode` (a bare reference RHS reads transparently → write-through,
  §1-1.5). In lowering the `ref[T]` slot holds the referent *address*: a value use
  double-loads, write-through stores through the held pointer, rebind overwrites
  the slot — all keyed on `sym->declaredType`, so `impl_buchar_lower_assign` /
  `_aug_assign` bypass the immutable-binding guards (a `let` reference is
  writable-through). A `ref x: T` parameter is just a `ref[T]` binding whose slot
  holds the caller's address (sugar wrapped in sem; def-fn lowering must take the
  param BIR type from `sym->declaredType`, not the annotated `TYPE` node).

### PASCALLI

- **PASCALLI `set of ordinal` is `TypeKind::Set`** — a value bitset
  (`lowBound`/`highBound` word array, core `ptr-i64`, **not** ARC-owning). Distinct
  from BUCHAR's `HashSet` (see above); the two share no representation, ARC model,
  or runtime.
- **Cross-unit const values / enum ordinals must be injected by hand** in
  PASCALLI `module_resolution_pass.cpp` (`materialize_const_value` reads the
  const's VALUE literal and records `sem.constValue` keyed on the decl node),
  because the imported unit is not sem-analysed (see BUCLE-core note). Core
  `impl_load_symbol_value` folds Int/Real/Bool/String constants (String via a
  Tier-B `stringFromLiteralFn` param sourced from `<lang>_lower.json`).

### BUBAS

- **BUBAS name-policy registration is a hand-maintained literal.**
  `languages/bubas/manifest.json` has `sem.enabled: false`, so `bucle gen`
  produces no compiled-in `get_bubas_semantic_package()`. Its
  `registerLanguageNamePolicy("bubas", {false, "ascii"})` in
  `languages/bubas/sem/src/json_hooks.cpp` is deliberately **unlinked** from
  `bubas_sem.json`'s `namePolicy.caseSensitive` — if that JSON ever changes, the
  literal must be updated by hand or BUBAS dynamic==hardcoded parity silently
  breaks. (When BUBAS sem generation is enabled, replace the literal with
  `get_bubas_semantic_package().namePolicy`.)

---
