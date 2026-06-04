# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Planned

---

### BUCHAR language implementation

Language contract: `docs/languages/buchar/language_contract.md`
Design rationale: `docs/languages/buchar/design_visions_and_plans.md`

BUCHAR-0 complete — see `done.md`.

BUCHAR-1 complete — see `done.md`.

BUCHAR-1a complete — see `done.md`.

BUCHAR-1b complete — see `done.md`.

BUCHAR-1c complete — see `done.md`.

BUCHAR-2 complete — see `done.md`.

BUCHAR-2a complete — see `done.md`.

---

#### BUCHAR-2a — (complete — see `done.md`)

Concept document: `docs/languages/buchar/physical_units_concept.md`

**Design decisions locked:**

- DG-1 (scope): `using NAME:` is a true lexical scope. Variables declared inside are not accessible outside.
- DG-2 (rebase): `rebase TARGET:` is scoped and reversible via shadow variables. After the block, all quantities revert to their original values.
- DG-3 (rule syntax): Inside `rebase TARGET:`, left-hand side is the bare source dimension name; right-hand side uses the qualified `TARGET.dim_name` form.
- DG-4 (expression): `expression[D]` variables require an active `using` scope.
- DG-5 (conversion completeness): Missing conversion rules are compile-time errors.
- DG-6 (quantity arrays): `quantity[D, n]` 1-D array type is included in BUCHAR-2a, backed by `array[f64]`.
- Keywords: `using` / `rebase` / `rule` / `prefix` / `rules SRC -> DST:`.
- `print(quantity)` inside `using` always shows the canonical unit: `5. [kg]`.
- `dim` and `prefix` declarations are top-level — they do NOT require a `using` block.
- `rules SRC -> DST:` is a top-level declaration; `rebase` uses pre-loaded rules implicitly.

---

##### 2a-1 — `prefix` declaration and scale factors in `PhysicalQuantity` type

Introduce `prefix NAME = FACTOR;` as a new top-level declaration. Extend the
`PhysicalQuantity` type to carry a `scale` factor and `canonicalName` string.
These additions enable prefixed units (`km`, `mm`, `mg`) and proper unit printing.

**Grammar:**

```text
'prefix' <ident> '=' # ';'  →  PrefixDeclASTNode { name:scalar, factor:scalar }
```

Extend `<dim_expr>` to allow a prefix name or a numeric literal as a scale
multiplier at the left of a multiplication:

```text
kilo * meter   →  DimScaleASTNode { SCALE:PrefixRef or NumLit, BASE:dim_expr }
3600 * second  →  DimScaleASTNode { SCALE:NumLit(3600), BASE:DimNameASTNode }
```

New AST nodes: `PrefixDeclASTNode { name:scalar, factor:scalar }`,
`DimScaleASTNode { SCALE:child, BASE:child }`.

**`sem::Type` changes:**

Add two fields to `sem::Type` (or to the PhysicalQuantity-specific data):

- `scale: double` — scale factor relative to the base units of the active system (default 1.0).
- `canonicalName: std::string` — the human-readable alias used for printing (e.g. `"km"`, `"newton"`).

`hook_buchar_declare_dim` updated: if the dim expression contains a `DimScaleASTNode`, evaluate the numeric factor and store it in the resulting PhysicalQuantity type's `scale` field.

`hook_buchar_resolve_dim_type` / `hook_buchar_resolve_primitive_as_dim` updated: propagate `scale` and `canonicalName` from the named alias into the resolved type.

**Sem context:**

New `sem::Context` field: `dimPrefixes: map<string, double>` (populated by `hook_buchar_declare_prefix`).

New sem hook: `hook_buchar_declare_prefix` called from `collect_decls` for `PrefixDeclASTNode`.

New test case: `t48_prefix_dim` — declare `prefix kilo = 1e3; dim km = kilo * meter;` and verify `km` resolves with scale 1000 and canonical name `"km"`.

---

##### 2a-2 — Replace `setbase` with `using NAME: body .`

Remove `setbase` from the grammar and introduce `using` as the dimensional scope.
`basedim`, `dim`, and `prefix` declarations remain top-level and are NOT restricted
to `using` blocks — they are available file-wide once declared.

**Grammar:**

```text
using <ident> ':' <stmt_list> '.'  →  UsingDeclASTNode { system_name:scalar, BODY:child }
```

New AST node: `UsingDeclASTNode { system_name:scalar, BODY:child }`.
Remove `SetbaseDeclASTNode` (or keep as noop stub for a deprecation cycle).

**Sem:**

- `build_scopes`: `using_scope` rule creates a block scope for `UsingDeclASTNode`.
- `collect_decls` rule `declare_using_context`: validates `system_name` refers to a declared `basedim`; pushes onto `sem.activeDimSystemStack` (replaces the current single `activeDimSystem` field — stack supports nested `using` blocks).
- `var`/`let` with a PhysicalQuantity type annotation outside any active `using` scope → compile-time error.
- `rebase` outside a `using` scope → compile-time error.
- `expression[D]` outside a `using` scope → compile-time error.

**Lowering:**

`UsingDeclASTNode` → body lowered normally; no BIR emitted for the scope boundary.

New test cases:

- `t49_using_scope_basic` — `using SI:` wrapping; verify dim checking works; existing t17–t23 patterns must pass.
- `t50_using_scope_boundary` — `harness.skip`; quantity variable declared inside `using` not accessible outside fires a compile error.

Validation: update t17–t23 to use `using SI:` instead of `setbase(SI)`.

---

##### 2a-3 — `quantity[D, n]` 1-D array type

Extend the `quantity` type to support an optional fixed-size 1-D shape parameter,
backed by `array[f64]`.

**Grammar:**

```text
'quantity' '[' <dim_expr> ',' # ']'  →  QuantityArrayTypeASTNode { DIM_EXPR:child, size:scalar }
```

New AST node: `QuantityArrayTypeASTNode { DIM_EXPR:child, size:scalar }`.

**Sem:**

Add `arraySize: long long` field to `sem::Type` (0 = scalar). New hook
`hook_buchar_resolve_quantity_array_type` sets `arraySize` and evaluates the
dimension expression as for scalar quantities. Binary op dimension checking:
element-wise; both operands must have the same shape and the same dimension.

**Lowering:**

`sem_to_bir` for PhysicalQuantity with `arraySize > 0` → `typePtr(typeF64())`
backed by ARC-managed `array[f64]` of the given size.

New test case: `t51_quantity_array` — compile-only; `var vel: quantity[meter/second, 3]` inside `using SI:`.

---

##### 2a-4 — `expression[D]` first-class type

Introduce `TypeKind::Expression` so symbolic expressions are a first-class
typed value, not just a declaration form. Required by BUCHAR-3's Symbolic VM.

**Grammar:**

```text
'expression' '[' <dim_expr> ']'  →  ExpressionTypeASTNode { DIM_EXPR:child }
```

New AST node: `ExpressionTypeASTNode { DIM_EXPR:child }`.

**Sem:**

`TypeKind::Expression` added to `sem/type.hpp`. `params[0]` = result PhysicalQuantity
type; `params[1..n]` = formal parameter types. New rule `expression_type_resolve`
with `hook_buchar_resolve_expression_type`. `LetSymbolicDeclASTNode` gets
`TypeKind::Expression` instead of `TypeKind::Function`.

**Lowering:**

`ExpressionTypeASTNode` → noop; symbolic computation is BUCHAR-3.

New test case: `t52_expression_type` — compile-only; `let f: expression[joule]` inside `using SI:`.

---

##### 2a-5 — `rules SRC -> DST:` top-level conversion declaration

Introduce a top-level declaration that pre-registers unit-conversion factors
between two dimensional systems. These rules are used implicitly by `rebase`.

**Semantics:** `SRC` = what you know (on the **right-hand side** of each rule);
`DST` = where you are going (on the **left-hand side**). Each rule defines
one DST base dimension in terms of SRC:

```text
rule DST.base_dim = factor * SRC.base_dim
```

**Grammar:**

```text
'rules' <ident> '->' <ident> ':' <rule_list> '.'
  →  RulesDeclASTNode { source_name:scalar, target_name:scalar, RULES:child }

rule <ident> '=' <expr> ';'
  →  ConversionRuleASTNode { dst_dim:scalar, FACTOR:child }
```

`<ident>` on the LHS names a DST base dimension. The RHS `<expr>` is a
constant-foldable expression using numeric literals, `prefix` names, and
qualified `SRC_system.dim_name` references. Example: inside `rules SI -> CGS:`,
`SI.meter` and `SI.kilogram` are valid RHS references.

New AST nodes: `RulesDeclASTNode { source_name:scalar, target_name:scalar, RULES:child }`,
`ConversionRuleASTNode { dst_dim:scalar, FACTOR:child }`.

**Sem:**

New `sem::Context` field: `conversionRules: map<(src,dst), map<string,double>>` —
keyed by `(source_system, target_system)`, maps each **DST** base dimension name
to the numeric `factor` such that `1 DST.dim = factor × SRC.base_unit`.

New hook `hook_buchar_declare_rules`: validates `source_name` and `target_name` are
known `basedim` systems; evaluates each rule's FACTOR using constant folding;
populates `sem.conversionRules[(source_name, target_name)]`.

**Lowering:** `RulesDeclASTNode` → noop; rules are compile-time only.

New test case: `t53_rules_decl` — compile-only; declares `rules SI -> CGS:` with
full rules, verify no errors.

---

##### 2a-6 — `rebase DST:` with implicit rule lookup and shadow variables

Implement the unit-conversion scope. Rules come from imported `rules` declarations
(implicit lookup); inline `rule` overrides are also accepted and take precedence.

**Grammar:**

```text
rebase <ident> ':' <inline_rule_list_opt> <stmt_list> '.'
  →  RebaseDeclASTNode { target_name:scalar, RULES:child, BODY:child }
```

`RULES` is null when no inline overrides are present.

New AST node: `RebaseDeclASTNode { target_name:scalar, RULES:child, BODY:child }`.

**Sem:**

`collect_decls` rule `declare_rebase`:

1. Validates `target_name` refers to a declared `basedim`.
2. Looks up `sem.conversionRules[(active_system, target_name)]`. If missing and no inline rules provided → compile-time error ("no conversion rules defined for SRC → DST").
3. Merges inline `rule` overrides on top of the pre-loaded rules.
4. Validates that ALL base dimensions of the active system have a rule (DG-5: strict).
5. Stores the merged rule set on the `RebaseDeclASTNode`'s sem annotation for use by the lowering.

**Lowering — shadow variable approach:**

New Tier C op `buchar_lower_rebase`:

1. Before the BODY: for each `quantity` symbol in the enclosing `using` inventory, compute the total conversion factor using the rule direction `1 DST.dim = rule_factor × SRC.dim`, which gives a SRC→DST multiplier of `1/rule_factor` per base dim. Total factor = `symbol.type.scale × product_over_base_dims((1/rule_factor_i)^exponent_i)`. Alloca a shadow f64 slot, store `original_val × total_factor` into it, set the shadow's canonical unit name to the DST rule's LHS dim name, and replace `C.slots[sym]` with the shadow slot.
2. Lower BODY normally with shadow slots in effect.
3. After BODY: restore all `C.slots[sym]` to the original slots. Shadow allocas are simply abandoned (they were hoisted; LLVM discards the alloca via DCE).
4. For `quantity[D, n]` arrays: element-wise multiplication on the backing `array[f64]`.

**Sem context for shadow unit names:**

During the `rebase` block, the canonical unit name of each quantity switches to
the target system's alias. `print(mass)` inside `rebase CGS:` outputs `5000. [gram]`.
After the block, the original name is restored.

New test cases:

- `t54_rebase_basic` — functional: `using SI:` declares mass (5 kg) and distance (3 m); `rebase CGS:` block prints 5000 [gram] and 300 [centimeter]; after block prints 5 [kilogram] and 3 [meter].
- `t55_rebase_missing_rule` — `harness.skip`; `rebase` with no loaded rules fires a compile error.

---

##### 2a-7 — `print(quantity)` with unit display

Inside a `using` block, `print(x)` where `x` has a `PhysicalQuantity` type
emits the value followed by the canonical unit name in brackets.

**Sem:**

`set_type_from_builtin_call_table` and `builtinReturnTypes` require no change
(Print → void). The `print` dispatch in `emit_std_function` gains a new branch:
when `argTy->kind == TypeKind::PhysicalQuantity`, dispatch to a new keyed function
`"PrintQuantity"` with two arguments: the f64 value and a compile-time string
constant containing the canonical unit name.

**BIR/Lowering:**

New BUCHAR runtime helper `buchar_print_quantity(f64 value, ptr unit_name_cstr)`:
emits `printf("%g [%s]\n", value, unit_name_cstr)`.

The unit name string is resolved at compile time from `argTy->canonicalName` and
embedded as a `const_cstr` literal in the BIR call.

For compound expression results (e.g. `mass / time` → dimension but no alias):
the canonical name falls back to the formatted dim-vector string, e.g. `"kilogram*second^-1"`.

**Lowering JSON / buchar_lower.json:**

Add `"PrintQuantity": "buchar_print_quantity"` to `builtinFns` in `CallASTNode`.

New test case: `t56_print_quantity` — `using SI:` prints `5. [kilogram]` and `10. [newton]`.

---

##### 2a-8 — Scope protection and quantity inventory

Enforce that `var`/`let` with a quantity-type annotation can only appear inside
a `using` block. `dim`, `prefix`, and `rules` remain freely top-level.

Each `using` block maintains a `quantityInventory`: the ordered list of
`quantity`-typed symbols declared directly within it (not in nested `rebase`
sub-scopes). This is what `rebase` converts.

**Sem context changes:**

New `sem::Context` fields:

- `activeDimSystemStack: vector<string>` — replaces the current single `activeDimSystem` field.
- `usingInventoryStack: vector<vector<Symbol*>>` — one entry per active `using` scope; each entry grows as `var`/`let` quantity declarations are processed.

`hook_buchar_propagate_name_type` updated: when the declared type resolves to
`TypeKind::PhysicalQuantity` and `usingInventoryStack` is non-empty, append
`sym` to `usingInventoryStack.back()`.

Validation in `collect_decls`:

- `VarValueDeclASTNode`/`LetValueDeclASTNode` with a PhysicalQuantity type outside any active `using` scope → error.
- `RebaseDeclASTNode` outside any active `using` scope → error.
- `ExpressionTypeASTNode` outside any active `using` scope → error.

New test case: `t57_scope_protection` — `harness.skip`; quantity declared outside `using` fires a compile error.

---

##### Validation for BUCHAR-2a

Run order: 2a-1 → 2a-2 → 2a-3 → 2a-4 → 2a-5 → 2a-6 → 2a-7 → 2a-8.

After each sub-phase, run `python tests/buchar/harness/run_compile.py`.
All existing t17–t23 physical-unit tests must pass throughout (updated to use
`using` instead of `setbase` at the start of 2a-2).

Final validation: all 55+ harness cases pass; zero drift on `bucle gen` + `bucle submit`.

---

BUCHAR-CORE complete (CORE-1 through CORE-13, CORE-G, CORE-10, CORE-11) — see `done.md`.

---

#### BUCHAR-3 — Symbolic expressions and Symbolic VM (milestone 1 complete)

Scope: symbolic expression declarations, symbolic operators (`@d`, `@simplify`),
Symbolic VM stage (S2), numeric evaluation. Milestone 1 reference program
compiles and produces correct output.

- `let name(formals): dim_type = expr;` — symbolic expression declaration
- Formal variable vs. captured constant distinction in the semantic pass
- Symbolic VM stage (S2): dedicated pre-lowering pass that walks the AST,
  eliminates `@...` nodes by computing their symbolic results, and produces
  a clean AST for BIR lowering
  - `@d[x]` — partial derivative (polynomial and product/chain rule)
  - `@d[x:n]` — nth derivative
  - `@simplify` — algebraic simplification to canonical polynomial form
- Symbolic call as substitution: `name(arg_exprs)` where callee is a symbolic
  expression resolves as symbolic substitution, not runtime call
- Zero-argument symbolic expressions lower to compile-time constants
- Numeric evaluation: `f(concrete_values)` evaluates a symbolic expression
  numerically (result is `float` / `quantity`)
- Pipeline operator `|>` desugared to nested prefix application in the parser

Validation: reference program (contract Section 12) compiles, runs, and produces
the correct numeric values for `equilibriumForce` and `effectiveStiffness`.
Parity harness passes (dynamic == hardcoded).

---

#### BUCHAR-4 — Full symbolic operator set and @eval

Scope: remaining symbolic operators; `@eval` partial application.

- `@int[x]`, `@int[x=a..b]` — indefinite and definite integral
- `@expand`, `@factor`, `@canonical`
- `@substitute[x=a, ...]` — explicit substitution
- `@series[x=p, order=n]` — Taylor expansion
- `@text`, `@latex` — symbolic expression → string
- `@units`, `@dimension` — infer/check unit/dimension
- `@eval[bindings] expr` — named full evaluation (Form B) and partial
  application (Form C): partial subset of free variables → new symbolic expression

---

#### BUCHAR-5 — Collections, matrix types, and standard library

Scope: `Vector[T]`, `Matrix[T, storage=...]`, sparse formats, built-in solvers.

- Generic type parameters: `Matrix[T, storage=S]`
- Dense and CSR/CSC/COO/LIL storage formats as distinct semantic types
- `SparseMatrix[T, F]` and `DenseMatrix[T]` aliases
- Safe mutable value views (`with values := K.values_view(mut=True):`)
- `unsafe` block: raw pointer access
- Typed option records (`type Name: fields.`)
- Keyword argument passing and `**opts` unpacking
- Standard library: linear algebra, sparse solver interface

---

### Semantic generation

- Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

---

### Pascalli language completeness

#### L8 — Nested procedures and static links (optional, last)

Hardest phase; conflicts with the performance goal due to added indirection.
Implement only if real use cases require it.

- Nested procedure declarations inside a procedure body.
- Static link (parent frame pointer) passed as hidden first argument.
- Access to enclosing scope variables through the static link.
- Changes calling convention; requires the scope chain to carry frame addresses.

---

### BUCLE infrastructure phases

#### B1 — Runtime ownership decision

Decide whether the BUCLE/PASCALLI runtime stays LLVM-materialized (current model,
implemented via `llvm_runtime.cpp`) or is externalized as a separately compiled
and linked library. Decision must account for PASCALLI distribution and the
longer-term BUCHAR deployment model.

Note: SEP-2 is complete — runtime is now organised with language runtimes
registered via `registerLanguageRuntime`. B1 can now be evaluated with that
clean foundation.

---

### BUCHAR preparation

- ARC framework (B0) is the primary shared infrastructure step toward BUCHAR.
  BUCHAR object types will register with `bucle_arc_register_type` the same way
  Pascalli strings do in L1b.
- The SEP refactoring (SEP-1 through SEP-3c, see `done.md`) addressed the open
  item "Identify which Pascalli semantic/lowering helpers are genuinely
  language-agnostic." Tier A ops are immediately reusable; Tier B ops are
  reusable via JSON parameterisation. BUCHAR will use both without modification,
  providing only its own function names in `buchar_lower.json`.
- Design a clearer long-term runtime ABI naming and ownership strategy (see B1).

---

### Source formatter — `bucle fmt`, `pascalli fmt`, `bubas fmt`

FMT-1 through FMT-4 are complete — see `done.md`. Architecture and opcode reference:
[`docs/references/architecture/fmt_system_reference.md`](references/architecture/fmt_system_reference.md).

#### FMT-5 — Grammar annotation support for `fmt.json` skeleton generation (deferred)

The prerequisite (real `fmt.json` authoring experience for two languages) is now satisfied
by FMT-2 (Pascalli) and FMT-3 (BUBAS). Implementation may proceed when prioritized.

When ready:

- Extend the `.bgsyn` grammar parser to recognise optional `fmt:{}` annotation blocks
  (additive change; existing grammars remain valid)
- `bucle gen` gains the ability to produce a `<lang>_fmt.json` skeleton from annotated grammar
  rules; language developer starts from the skeleton and refines
- Reduces `fmt.json` authoring cost for future languages; does not replace `fmt.json` as the
  canonical source of truth

---

## Notes

- PASCALLI remains the active proving ground; work done here should prepare
  reusable infrastructure for BUCHAR.
- Final fixes must remain in canonical sources, not only in generated outputs.
- The `run_sem.py` harness is the gating validation path for any lowering change.
- Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
- Correct sem harness: `python tests/harness/python/run_sem.py`
- Correct test cases root: `tests/pascalli/sem/`
- Open question: `src/cli/` eventual home — stays at `src/cli/` for now; revisit
  if a second tool is added.
- **Future (post-B1):** Extract a shared `BucleString { i64 len, i64 cap, i8* data }`
  into `llvm_runtime.cpp` so PASCALLI and BUCHAR share one ARC-managed string struct.
  BUCHAR-1a uses its own `BucharString` (identical layout, fully independent) as a
  deliberate interim step. The extraction belongs in the B1 runtime ownership decision.
  See `docs/visions.md` for the architectural rationale.
