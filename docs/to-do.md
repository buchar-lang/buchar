# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Ongoing

---

### BUCHAR declarations completion - grouped declarations and tuple unpack variants

Scope: complete the explicit declaration forms that preserve clear mutability
and avoid assignment/declaration ambiguity. Do not introduce default immutable
declarations without `let`; BUCHAR declarations must state mutability through
`let` or `var`.

Canonical sources:
- Grammar: `languages/buchar/grammar/modules/buchar_declarations.bgsyn`
- Statement fallback interactions: `languages/buchar/grammar/modules/buchar_statements.bgsyn`
- Tuple literal expression grammar: `languages/buchar/grammar/modules/buchar_expressions.bgsyn`
- AST contract: `languages/buchar/ast/buchar_ast.json`
- Semantic contract: `languages/buchar/sem/buchar_sem.json`
- Semantic hooks: `languages/buchar/sem/src/json_hooks.cpp`
- Semantic hook declarations: `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`
- Lowering contract: `languages/buchar/lowering/buchar_lower.json`
- BUCHAR Tier C lowering ops: `languages/buchar/lowering/src/lower_ops.cpp`
- BUCHAR dynamic lowering dispatcher: `languages/buchar/lowering/src/dynamic_lowerer.cpp`
- BUCHAR lowering declarations: `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp`
- Hardcoded lowerer emitter supplement: `src/gen/emit_lower_package.cpp`
- Tests: `tests/buchar/sem/` and `tests/buchar/harness/run_compile.py`

Accepted declaration forms for this phase:

```buchar
var a, b, c: T = va, vb, vc;
let a, b, c: T = va, vb, vc;
let (a, b) := tuple_value;
var (a, b): tuple[T1, T2] = tuple_value;
let (a, b): tuple[T1, T2] = tuple_value;
```

Rejected forms for this phase:

```buchar
a: T = v;
a := v;
a, b: T = va, vb;
a, b := va, vb;
var a, b := va, vb;
let a, b := va, vb;
var a, b := tuple_value;
let a, b := tuple_value;
var a, b: T = single_value;
let a, b: T = single_value;
```

Rationale:
- `name = expr;` is assignment to an existing mutable variable.
- Declarations must not be visually confusable with assignment.
- Grouped typed declarations require one initializer per declared name.
- Tuple unpacking remains syntactically explicit through parentheses.
- Grouped type inference without parentheses is rejected to prevent confusion
  with tuple unpacking and multi-value expression syntax.

#### Implementation Plan

1. Grammar substrate

Add a BUCHAR identifier-sequence helper modeled after PASCALLI's
`<variables_sequence>`, but using BUCHAR `IdentifierASTNode` and roles:

- `let` grouped names: mark identifiers with role `let_name`.
- `var` grouped names: mark identifiers with role `var_name`.
- tuple declaration targets: keep or extend role `tuple_target_decl` so
  `resolve_names` skips declaration targets.

Add an expression-sequence helper for grouped initializers:

- parse `<expr> [ ',' <expr> ]*`
- build a `SequenceItemASTNode` chain under a `VALUES` child
- do not reinterpret a single expression as a tuple unpack source

Keep the existing single declaration forms intact:

```buchar
var a: T = v;
let a: T = v;
var a := v;
let a := v;
var (a, b) := tuple_value;
```

Extend grammar dispatch:

- after `var <ident>`, fork on `,`, `:`, or `:=`
- after `let <ident>`, fork on `,`, `(`, `:`, or `:=`
- after `var (` / `let (`, parse tuple declaration forms separately
- do not add `<ident_led_stmt>` alternatives for bare default immutable
  declarations

2. AST contract

Add one grouped declaration node:

```text
GroupedValueDeclASTNode
  mutability: scalar string
  NAMES: child
  TYPE: child
  VALUES: child
```

Use `mutability = "true"` for `var` and `"false"` for `let`.

For typed tuple unpack declarations, extend `TupleUnpackASTNode` rather than
introducing a second tuple-unpack node:

```text
TupleUnpackASTNode
  declare: scalar string
  mutability: scalar string
  TARGETS: child
  TYPE: child
  VALUE: child
```

Existing `var (a, b) := expr;` should set:

```text
declare = "true"
mutability = "true"
TYPE = null
```

New `let (a, b) := expr;` should set:

```text
declare = "true"
mutability = "false"
TYPE = null
```

New typed tuple declaration forms should set `TYPE` to the parsed
`TupleTypeASTNode`.

3. Semantic declaration collection

Add a `collect_decls` rule for `GroupedValueDeclASTNode` that calls a new
BUCHAR hook:

```text
hook_buchar_declare_grouped_value
```

The hook must:

- collect `NAMES`
- declare each name in the enclosing scope
- use `SymbolKind::Variable` for both `var` and `let`
- set each symbol's `isMutable` flag to match the declaration
- bind each identifier node to its declared symbol in `resolvedSymbol`
- report duplicate declaration errors through existing semantic helper behavior
  where possible

Update `hook_buchar_declare_tuple_unpack`:

- keep `declare != "true"` as non-declaration assignment
- read `mutability`
- declare targets as mutable variables for `var`
- declare targets as immutable variables for `let` by setting `isMutable=false`
- preserve existing behavior for older generated ASTs where `mutability` is absent
  by treating absent mutability as `"true"` for compatibility with current
  `var (a, b) := expr;`

4. Semantic type resolution and validation

Add a `resolve_types` rule for `GroupedValueDeclASTNode` that calls:

```text
hook_buchar_resolve_grouped_value_types
```

The hook must:

- collect `NAMES` and `VALUES`
- require `names.size() == values.size()`
- emit a semantic error when counts differ
- require `TYPE` to be present in this phase
- propagate the resolved `TYPE` to every name and symbol
- record the grouped declaration node's type if useful for diagnostics
- compare every initializer's resolved type with the declared type using the
  same compatibility policy already used by BUCHAR assignments/declarations

Update `hook_buchar_resolve_tuple_unpack_types`:

- if `TYPE` is present, require it to resolve to `TypeKind::Tuple`
- if `VALUE` is present, require its resolved type to be `TypeKind::Tuple`
- require target count to equal tuple element count
- if both declared tuple type and value tuple type are present, require equal
  arity and compatible element types
- propagate each tuple element type to the matching target and symbol
- report semantic errors for non-tuple RHS, non-tuple annotation, or arity
  mismatch

5. Lowering contract and Tier C op coverage

Add a BUCHAR Tier C statement opcode:

```text
buchar_lower_grouped_value_decl
```

Update all required Tier C sites atomically:

- `languages/buchar/lowering/buchar_lower.json`
- `languages/buchar/lowering/src/lower_ops.cpp`
- `languages/buchar/lowering/src/dynamic_lowerer.cpp`
- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp`
- `src/gen/emit_lower_package.cpp`

The lowering op should:

- iterate `NAMES` and `VALUES` in lockstep
- get each target symbol from `sem.resolvedSymbol`
- use the resolved symbol type, falling back to the declaration `TYPE`
- allocate one hoisted slot per symbol
- lower each value expression independently
- store each value into its corresponding slot
- stop lowering after semantic validation errors are already reported

Update tuple-unpack lowering only if needed:

- current `impl_buchar_lower_tuple_unpack` already allocates missing slots for
  declaration form
- ensure typed tuple declarations work because semantics assigned each target
  symbol a concrete tuple element type before lowering
- no runtime distinction is required between mutable and immutable targets

6. Regeneration

After changing grammar, AST, sem JSON, or lower JSON:

```powershell
bucle gen --language buchar
bucle submit --language buchar --what all
```

Do not leave final fixes only in `out/generated/`.

7. Tests

Add positive compile parity tests under `tests/buchar/sem/`:

- grouped mutable typed declaration:
  `var a, b, c: int = 1, 2, 3;`
- grouped immutable typed declaration:
  `let a, b, c: int = 1, 2, 3;`
- tuple immutable inferred unpack:
  `let (a, b) := returns_tuple();`
- tuple mutable typed unpack:
  `var (a, b): tuple[int, int] = returns_tuple();`
- tuple immutable typed unpack:
  `let (a, b): tuple[int, int] = returns_tuple();`

Add negative or compile-error coverage if the current harness supports it
without broad infrastructure work; otherwise document as follow-up:

- grouped typed declaration with count mismatch
- grouped inferred declaration without parentheses
- default immutable declaration without `let`
- typed tuple annotation with wrong arity
- typed tuple annotation with incompatible element type

8. Validation

Run the narrow BUCHAR parity harness:

```powershell
python tests/buchar/harness/run_compile.py
```

For parser-only failures while developing grammar, first use the narrow parse or
compile case through `bucle` in both modes. Final validation must prove
dynamic == hardcoded behavior for all added positive cases.

If generator or JSON behavior changes unexpectedly, run the full schema-v2
idempotence check:

```powershell
python tests/harness/python/check_regen_idempotence.py
```

#### Locked Decisions

- No default immutable declaration syntax in this phase.
- No grouped type-inferred declaration syntax in this phase.
- Grouped typed declarations require equal name and initializer counts.
- Tuple unpack declaration syntax uses parentheses and may be mutable or
  immutable.
- Typed tuple unpack declarations are accepted when the annotation is a tuple
  type and arity/type checks pass.
- Dynamic and hardcoded paths must remain equivalent from the first submitted
  implementation.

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

#### BUCHAR-2a — complete — see `done.md`

Concept document: `docs/languages/buchar/physical_units_concept.md`
Design decisions DG-1 through DG-6 locked; all 8 sub-phases (2a-1 through 2a-8) implemented and validated. Tests t48–t57 pass.

---

BUCHAR-CORE complete — see `done.md`.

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

#### BUCHAR-5 — Collections, module system, and scientific stdlib

Concept documents:
- `docs/languages/buchar/dynamic_arrays_concept.md`
- `docs/languages/buchar/lists_concept.md`
- Language contract Sections 9, 10, 11

**Note:** `unsafe: <block> .` is intentionally excluded from this phase.

Sub-phases and recommended implementation order:
5-1 → 5-2 → 5-3 → 5-3b → 5-7 → 5-4 → 5-5 → 5-6 → 5-8 → 5-9 → 5-10

Grammar substrate from BUCHAR-CORE-G already provides: `array[T]`, `view[T]`,
`list[T]`, `set[T]` type syntax and constructor expressions as AST stubs that
lower to noop. Each sub-phase below upgrades the relevant stubs to real
implementations.

---

##### 5-1 — `uses` module system

Introduce `uses ModuleName;` as BUCHAR's file-based module import statement.
All top-level names in the imported `.bu` file become visible in the importing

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

#### BUCHAR-5 — Collections, module system, and scientific stdlib

Concept documents:
- `docs/languages/buchar/dynamic_arrays_concept.md`
- `docs/languages/buchar/lists_concept.md`
- Language contract Sections 9, 10, 11

**Note:** `unsafe: <block> .` is intentionally excluded from this phase.

Sub-phases and recommended implementation order:
5-1 → 5-2 → 5-3 → 5-3b → 5-7 → 5-4 → 5-5 → 5-6 → 5-8 → 5-9 → 5-10

Grammar substrate from BUCHAR-CORE-G already provides: `array[T]`, `view[T]`,
`list[T]`, `set[T]` type syntax and constructor expressions as AST stubs that
lower to noop. Each sub-phase below upgrades the relevant stubs to real
implementations.

---

### BUCHAR-5 roadmap — finalized

11 sub-phases designed, 7 design gates confirmed (DG-5-A through DG-5-G). Full specification in `docs/to-do.md`. Test numbering t58–t93.

| Gate | Decision |
|---|---|
| DG-5-A | `array[T,n]` fork-on-comma syntax |
| DG-5-B | Open-addressing hash table for `set[T]` |
| DG-5-C | Named keyword `storage=S` for `Matrix[T, storage=S]` |
| DG-5-D | Compile-time name-based argument reorder |
| DG-5-E | Export-all module model; `_` prefix = private |
| DG-5-F | Opaque ARC ptr now; GEP transparent lowering in BUCHAR-6 |
| DG-5-G | `array[T,n1,n2,...]` static + `ndarray[T,N]` dynamic |

---

### BUCHAR-5 sub-phase 5-2 — partial infrastructure (BLOCKED, not complete)

**Infrastructure already in place (build is clean):**

| Component | Status |
|---|---|
| `TypeKind::StaticArray` in `sem/type.hpp`; `arrayDims: vector<long long>` on `sem::Type` | ✓ done |
| `StaticArrayTypeASTNode { ELEMENT_TYPE, DIMS }`, `DimSizeASTNode { size, NEXT }` in `buchar_ast.json` | ✓ done |
| `alloca_array_hoisted()` in BIR builder (`builder.hpp`/`.cpp`) | ✓ done |
| `TypeKind::StaticArray` in core `bir_type()` | ✓ done |
| `hook_buchar_resolve_static_array_type` in `json_hooks.cpp`; `static_array_type_resolve` in `buchar_sem.json` | ✓ done |
| `impl_buchar_lower_subscript` — GEP element access, sets `C.addr`+`C.val`; registered Tier C expr op in all three lowering triplets | ✓ done |
| `impl_buchar_lower_value_decl` — `StaticArray` allocates hoisted contiguous buffer | ✓ done |
| `<var_type_init_opt>` grammar rule — allows `var a: array[int, 4];` without `= expr` | ✓ done |
| `QuantityArrayTypeASTNode.SIZE_NODE` child; hook reads `SIZE_NODE.text` | ✓ done |

---

**Blocker 1 — `emit_lower_package.cpp` missing Tier C case**

`bucle gen --language buchar` exits with code 2 during the LOWER generation phase
because `buchar_lower_subscript` appears in `buchar_lower.json` as a Tier C op
but `src/gen/emit_lower_package.cpp` has no emitter case for it. This prevents
the parser rule files (`languages/buchar/parser/src/rules/buchar_types.cpp` etc.)
from being regenerated — the stable parser is stale from the previous gen run.

**Fix for Blocker 1:**

Open `src/gen/emit_lower_package.cpp`. Find where other BUCHAR Tier C ops are
emitted (search for `"buchar_lower_aug_assign"` to locate the pattern). Add:

```cpp
if (opName == "buchar_lower_subscript") {
    os << "ops::impl_buchar_lower_subscript(C_, node, "
       << quoted(args.value("objectField", "OBJECT")) << ", "
       << quoted(args.value("indexField",  "INDEX"))  << ");\n";
    return;
}
```

After adding, rebuild `bucle`. Confirm `bucle gen --language buchar` completes
without exit code 2 and generates updated `buchar_types.cpp` with a fresh
timestamp.

---

**Blocker 2 — grammar dimension capture (BGSYN `#` timing)**

**Root cause (confirmed by code inspection):**

In the BGSYN assembler, `PlaceholderHash` resolves to `currentLexeme()` — the
CURRENT token text BEFORE it is consumed. The code attached to a terminal node
fires when that terminal matches (before `consume()`).

For the sequence `',' # ']' : { SETA size #; }`:
- The generator attaches the action to `']'` (the LAST terminal).
- When the action fires, `currentLexeme()` = `"]"` — not the number.

For `# : { SETA size #; }` as the ONLY terminal in an alternative:
- The action fires when `#` is current.
- `currentLexeme()` = the number text — CORRECT.

This is why PASCALLI's `<number> = # : { ... SETA value #; ... }` works: `#` IS
the last (and only) terminal in the alternative.

**Why previous approaches failed:**

1. `<dim_size_item>` sub-rule — the BGSYN compiler inlines trivial single-terminal
   rules from Kleene star bodies into the auto-generated `<dim_size_list>` recursive
   rule, where the action ends up on `']'` instead of `#`.

2. Cross-file reference — the compiler still inlines `<dim_size_item>` in Kleene
   star bodies regardless of which file it is defined in.

3. `<primary_expr>` in a Kleene star — `<primary_expr>` is also inlined into
   `<dim_size_list>` when used inside `[ ',' <primary_expr> ]*`.

4. Explicit depth-limited rules (`<array_size_rest>`, etc.) with `<dim_size_item>`
   — the compiler still recognizes the recursive structure and generates a
   `<dim_size_list>` that inlines `<dim_size_item>`.

**Fix for Blocker 2 — explicit depth rules WITH `<primary_expr>`:**

The key: `<primary_expr>` is a COMPLEX multi-alternative rule (numbers, strings,
identifiers, etc.) that the compiler CANNOT inline. Explicit depth-limited rules
(`<array_size_rest>`, etc.) with `<primary_expr>` as the element parser produce
proper non-terminal calls (`parse_primary_expr()`) in each depth rule, NOT the
`<dim_size_list>` pattern.

The grammar change in `buchar_types.bgsyn`:

```bgsyn
<array_size_opt> =
    ']' : { ... ArrayTypeASTNode ... }
    ,
    ',' <primary_expr> <array_size_rest>
    ;

<array_size_rest> =
    ']' : {
        // 1-D: [elem_type, NumberLiteralASTNode]
        POP RA;                          // RA = NumberLiteralASTNode
        CREATE RB SequenceItemASTNode;
        SETNODEB ITEM RA;
        POP RC;                          // RC = elem_type
        CREATE RD StaticArrayTypeASTNode;
        SETNODED ELEMENT_TYPE RC;
        SETNODED DIMS RB;
        PUSH RD
    }
    ,
    ',' <primary_expr> <array_size_rest2>
    ;

<array_size_rest2> =
    ']' : {
        // 2-D: [elem_type, num1, num2]
        POP RA;                          // dim2
        CREATE RB SequenceItemASTNode; SETNODEB ITEM RA;
        POP RA;                          // dim1
        CREATE RC SequenceItemASTNode; SETNODEC ITEM RA; SETNODEC NEXT RB;
        POP RA;                          // elem_type
        CREATE RD StaticArrayTypeASTNode;
        SETNODED ELEMENT_TYPE RA; SETNODED DIMS RC;
        PUSH RD
    }
    ,
    ',' <primary_expr> <array_size_rest3>
    ;

<array_size_rest3> =
    ']' : {
        // 3-D: [elem_type, num1, num2, num3]
        POP RA; CREATE RB SequenceItemASTNode; SETNODEB ITEM RA;    // seq3
        POP RA; CREATE RC SequenceItemASTNode; SETNODEC ITEM RA; SETNODEC NEXT RB;  // seq2
        POP RA; CREATE RB SequenceItemASTNode; SETNODEB ITEM RA; SETNODEB NEXT RC;  // seq1
        POP RA;
        CREATE RD StaticArrayTypeASTNode;
        SETNODED ELEMENT_TYPE RA; SETNODED DIMS RB;
        PUSH RD
    }
    ,
    ',' <primary_expr> ']' : {
        // 4-D: [elem_type, num1, num2, num3, num4]
        POP RA; CREATE RB SequenceItemASTNode; SETNODEB ITEM RA;
        POP RA; CREATE RC SequenceItemASTNode; SETNODEC ITEM RA; SETNODEC NEXT RB;
        POP RA; CREATE RB SequenceItemASTNode; SETNODEB ITEM RA; SETNODEB NEXT RC;
        POP RA; CREATE RC SequenceItemASTNode; SETNODEC ITEM RA; SETNODEC NEXT RB;
        POP RA;
        CREATE RD StaticArrayTypeASTNode;
        SETNODED ELEMENT_TYPE RA; SETNODED DIMS RC;
        PUSH RD
    }
    ;
```

Why this works:
- `<primary_expr>` is called as a NON-TERMINAL at each depth level.
- Inside `parse_primary_expr()`, the number alternative `# : { CREATE NumberLiteralASTNode; SETA value #; PUSH }` fires correctly AT the number token.
- No Kleene star → no `<dim_size_list>` → no inlining of the action.
- `NumberLiteralASTNode.text` (or `.value`) gives the actual integer.

Same pattern for `<quantity_size_opt>`:
```bgsyn
<quantity_size_opt> =
    ',' <primary_expr> ']' : {
        POP RB;   // RB = NumberLiteralASTNode
        POP RA;   // RA = dim_expr
        CREATE RC QuantityArrayTypeASTNode;
        SETNODEC DIM_EXPR RA;
        SETNODEC SIZE_NODE RB;
        PUSH RC
    }
    ,
    ']' : { ... QuantityTypeASTNode ... }
    ;
```

**Updated sem hooks:**

`hook_buchar_resolve_static_array_type` — walk `SequenceItemASTNode.ITEM`:
```cpp
const ::bucle::ast::BaseASTNode* itemNode = nullptr;
cur->getField("ITEM", itemNode);
if (itemNode) {
    std::string sizeStr;
    // NumberLiteralASTNode.text holds the lexeme ("4", "3", etc.)
    if (!itemNode->getField("text", sizeStr) || sizeStr.empty())
        itemNode->getField("value", sizeStr);  // fallback to double string
    long long sz = 1;
    try { sz = llroundl(std::stold(sizeStr)); } catch (...) {}
    dims.push_back(sz > 0 ? sz : 1);
}
```

`hook_buchar_resolve_quantity_array_type` — read `SIZE_NODE.text`:
```cpp
const ::bucle::ast::BaseASTNode* sizeNode = nullptr;
s.currentNode->getField("SIZE_NODE", sizeNode);
std::string sizeStr;
if (sizeNode) {
    if (!sizeNode->getField("text", sizeStr) || sizeStr.empty())
        sizeNode->getField("value", sizeStr);
}
```

---

**Complete unblocking sequence:**

1. Fix `src/gen/emit_lower_package.cpp` (Blocker 1 above) → rebuild `bucle`.
2. Update `buchar_types.bgsyn` with explicit depth rules + `<primary_expr>` (Blocker 2 above).
3. Run `bucle gen --language buchar` — verify no exit code 2 and parser files get new timestamps.
4. Run `bucle submit --language buchar --what all` — promote stable parser.
5. Update sem hooks in `json_hooks.cpp` (read `NumberLiteralASTNode.text`).
6. Rebuild `cmake --build out/build/clang-release-win -- -j 1`.
7. Parse-test: `buchar parse tests/buchar/sem/t60_static_array_1d/main.bu` — verify `StaticArrayTypeASTNode.DIMS` chain has `SequenceItemASTNode { ITEM: NumberLiteralASTNode { text="4" } }`.
8. Compile-test all t60–t64 tests.
9. Run `python tests/harness/python/run_sem.py` — all existing tests must pass, no regressions.
10. Capture goldens: `python tests/harness/python/update_golden_sem.py --write-missing tests/buchar/sem/`.

Once 5-2 is unblocked, proceed to 5-7 (`with` binding) as the next simplest sub-phase.

---

##### 5-1 — `uses` module system

Introduce `uses ModuleName;` as BUCHAR's file-based module import statement.
All top-level names in the imported `.bu` file become visible in the importing
scope. This is deliberately simpler than PASCALLI's `unit/interface/implementation`
model: BUCHAR has no separate interface section — all top-level names are exported.
Names beginning with `_` are private by convention (not exported).

**Grammar:**

```text
'uses' $ ';'  →  UsesDeclarationASTNode { module_name: scalar }
```

New AST node: `UsesDeclarationASTNode { module_name: scalar }`.
Must appear at the top of a file before any `def`/`let`/`var` declarations.
Wire into `<top_decl>` in `buchar_declarations.bgsyn`.

**Sem:**

`collect_decls` rule `declare_uses` → `hook_buchar_declare_uses`.
The hook records the module name in `sem::Context::unitFilePaths`.
`ModuleResolutionPass` must be registered in the BUCHAR provider's
`run_dynamic_pipeline` (P1 rule) and its hardcoded equivalent (P4 rule).
Module file search order: directory of the source file, then the BUCHAR stdlib
directory at `languages/buchar/stdlib/`.

Scope injection: when the module AST is compiled (always via hardcoded pipeline,
P4 rule), its exported `Scope` is merged into the importing file's root scope.

**Lowering:**

`UsesDeclarationASTNode` → noop. All module resolution is compile-time.
Unit object files are linked with `InternalLinkage` on runtime helpers (P5 rule).

**Standard library — `languages/buchar/stdlib/` (multi-file, per Section 12 of `physical_units_concept.md`):**

`BaseSI.bu`:
```buchar
basedim SI = meter kilogram second ampere kelvin mole candela;

prefix yotta = 1e24;   prefix yocto = 1e-24;
prefix zetta = 1e21;   prefix zepto = 1e-21;
prefix exa   = 1e18;   prefix atto  = 1e-18;
prefix peta  = 1e15;   prefix femto = 1e-15;
prefix tera  = 1e12;   prefix pico  = 1e-12;
prefix giga  = 1e9;    prefix nano  = 1e-9;
prefix mega  = 1e6;    prefix micro = 1e-6;
prefix kilo  = 1e3;    prefix milli = 1e-3;
prefix hecto = 1e2;    prefix centi = 1e-2;
prefix deka  = 1e1;    prefix deci  = 1e-1;

dim hertz   = 1 / second;
dim newton  = kilogram * meter / second^2;
dim pascal  = newton / meter^2;
dim joule   = newton * meter;
dim watt    = joule / second;
dim coulomb = ampere * second;
dim volt    = watt / ampere;
dim ohm     = volt / ampere;

dim minute  = 60 * second;
dim hour    = 3600 * second;
dim day     = 24 * hour;

dim km      = kilo * meter;
dim cm      = centi * meter;
dim mm      = milli * meter;
dim nm      = nano * meter;
dim gram    = milli * kilogram;
dim mg      = milli * gram;
dim tonne   = kilo * kilogram;
dim km_per_h = km / hour;
```

`BaseCGS.bu`:
```buchar
basedim CGS = centimeter gram second statampere kelvin mole candela;
```

`RulesSI2CGS.bu`:
```buchar
uses BaseSI;
uses BaseCGS;

rules SI -> CGS:
    rule centimeter  = 1/100  * SI.meter;
    rule gram        = 1/1000 * SI.kilogram;
    rule second      = SI.second;
    rule statampere  = 1/3e9  * SI.ampere;
    rule kelvin      = SI.kelvin;
    rule mole        = SI.mole;
    rule candela     = SI.candela;
.
```

**Test cases:**

- `t58_uses_basesi` — `uses BaseSI;` followed by `using SI:` with `kilogram`,
  `meter`, `newton`; verify dim names resolve from the imported module.
- `t59_uses_not_found` — `harness.skip`; `uses NonExistent;` fires a compile error.

---

##### 5-2 — Static fixed-size arrays `array[T, n]` and `array[T, n1, n2, ...]`

**Decision DG-5-A = A + DG-5-G = B (confirmed).**

The existing `array[T]` grammar stub (CORE-G) is the dynamic 1-D type. 5-2
introduces static fixed-size arrays — both 1-D and multi-dimensional. The grammar
uses a single fork-on-comma rule that collects a comma-separated list of positive
integer size literals after the element type.

**Grammar:**

```text
array[T]             →  ArrayTypeASTNode { ELEM_TYPE: child }   (dynamic, unchanged)
array[T, n1]         →  StaticArrayTypeASTNode { ELEM_TYPE: child, DIMS: child }
array[T, n1, n2]     →  same node, DIMS is a 2-element chain
array[T, n1, n2, n3] →  same node, DIMS is a 3-element chain
```

New rules in `buchar_types.bgsyn`:

```text
<array_size_opt>
    = ']'                   →  ArrayTypeASTNode (dynamic)
    | ',' <dim_size_list>   →  StaticArrayTypeASTNode { ELEM_TYPE: inherit, DIMS: child }

<dim_size_list>
    = # ']'                 →  DimSizeASTNode { size: scalar }
    | # ',' <dim_size_list> →  DimSizeASTNode { size: scalar, NEXT: child }
```

New AST nodes:
- `StaticArrayTypeASTNode { ELEM_TYPE: child, DIMS: child }` — replaces the
  earlier single-`size` design.
- `DimSizeASTNode { size: scalar, NEXT: child? }` — linked-list element.

**Sem:**

New `TypeKind::StaticArray` in `include/bucle/compiler/sem/type.hpp`.
`params[0]` = element type. New field `arrayDims: std::vector<int64_t>` on
`sem::Type` (distinct from the existing `arraySize` used by `quantity[D, n]`;
`arraySize` remains for backward compatibility).

`hook_buchar_resolve_static_array_type`:
- Walks the `DimSizeASTNode` chain; fills `type->arrayDims`.
- Validates all sizes are positive integer literals.
- Sets `type->arraySize` = product of all dims (total element count).

Properties visible on the type:
- `a.rank` → `arrayDims.size()` (compile-time; folds to `const_i64`)
- `a.shape` → tuple `(n1, n2, ...)` (compile-time; all elements `const_i64`)
- `a.len` → total element count = n1 × n2 × … × nN (compile-time `const_i64`)

**Lowering:**

Storage: single flat contiguous alloca `[n1 × n2 × … × nN x T]` in row-major
order. The BIR slot holds a `T*` to element zero.

`sem_to_bir` → `typePtr(elemBirType)` backed by `alloca_ty_hoisted`.

Multi-dimensional indexing `a[i1, i2, ..., iN]`:
offset = `i1×n2×…×nN + i2×n3×…×nN + … + iN`
This is entirely computed at compile time as a sequence of `mul_i64` + `add_i64`
BIR ops (all constants are folded), then a single GEP.
For 1-D, reduces to the existing `getelementptr [n x T]*, i64 i` path.

Bounds check: each `ik` compared against `nk` at compile time if `ik` is
constant; emitted as a runtime check otherwise.

`bir_type` in core: add `TypeKind::StaticArray` case → `typePtr(elemBirType)`.

**Runtime helpers:** none — stack-allocated; ARC not required.

**Test cases:**

- `t60_static_array_1d` — `var a: array[float, 4]`; assign all elements; read back.
- `t61_static_array_2d` — `var M: array[float, 3, 3]`; assign `M[i, j]`; read back;
  verify `M.rank == 2`, `M.len == 9`.
- `t62_static_array_3d` — `var T: array[int, 2, 3, 4]`; write and read random
  `T[i, j, k]`; verify `T.len == 24`.
- `t63_static_array_len` — `a.len` and `M.shape` return correct compile-time values.
- `t64_static_array_bounds` — `harness.skip`; `a[4]` on `array[float, 4]` fires
  compile error.

---

##### 5-3 — Dynamic arrays `array[T]` and `view[T]`

Upgrade the `array[T]` and `view[T]` CORE-G stubs to real heap-allocated types
with ARC integration. See `docs/languages/buchar/dynamic_arrays_concept.md`.

**Runtime struct (materialized in `buchar_runtime.cpp`):**

```c
struct BucharArray {
    void*   data;    /* heap-allocated element buffer */
    int64_t len;     /* number of live elements */
    int64_t delta;   /* growth increment (elements) */
    int64_t cap;     /* allocated capacity */
};
```

BIR type: `typePtr(typeI8())` — ARC-managed opaque pointer.

**Sem:**

New `TypeKind::Array` (upgrades stub) and `TypeKind::View` in `sem/type.hpp`.
`params[0]` = element type. New resolve rules and hooks.

`TypeKind::View`: non-owning slice `{ T* data, int64_t len }`. ARC count not
incremented on copy. BIR type: inline struct `{ ptr(T), i64 }`.

**Operations (all via method dispatch on `MemberExprASTNode`):**

| Method | Semantics |
|---|---|
| `a.len` | load `BucharArray.len` |
| `a.delta` | load `BucharArray.delta` |
| `a.capacity` | load `BucharArray.cap` |
| `a.append(x)` | amortised push: `buchar_array_append` |
| `a.extend(b)` | bulk copy: `buchar_array_extend` |
| `a.resize(n)` | resize with zero-init: `buchar_array_resize` |
| `a.resize(n, fill=v)` | resize with fill value |
| `a.reserve(n)` | ensure capacity ≥ n |
| `a.clear()` | set len = 0 |
| `a[i]` | bounds-checked element load/store |
| `a[i ..< j]` | produce `view[T]` |

**ARC integration:** register `BucharArray` destructor via
`bucle_arc_register_type`; on scope exit `buchar_array_free` releases element
ARC refs (if element type is reference-counted) and frees the data buffer.

**Runtime helpers** (all in `buchar_runtime.cpp`): `buchar_array_new`,
`buchar_array_new_with_cap`, `buchar_array_append`, `buchar_array_extend`,
`buchar_array_resize`, `buchar_array_resize_fill`, `buchar_array_reserve`,
`buchar_array_clear`, `buchar_array_free`, `buchar_array_get`,
`buchar_array_set`, `buchar_array_slice`.

**Test cases:**

- `t65_array_basic` — construct, append, index read/write, len.
- `t66_array_resize` — resize with/without fill; verify len and values.
- `t67_array_view` — slice `a[2 ..< 5]`; verify view len and element access.
- `t68_array_arc` — array out of scope; AddressSanitizer shows no leak.

---

##### 5-3b — Dynamic N-dimensional arrays `ndarray[T, N]`

**Decision DG-5-G = B (confirmed).**

`ndarray[T, N]` is a heap-allocated N-dimensional array whose shape is specified
at construction time. `N` (the rank) is a compile-time constant embedded in the
type; the size of each dimension is a runtime value stored in a shape header.
This is the NumPy/array model for PDE grids, neural network activations, and
general multi-dimensional numerical data.

**Grammar:**

```text
'ndarray' '[' <type> ',' # ']'  →  NdarrayTypeASTNode { ELEM_TYPE: child, rank: scalar }
```

New AST node: `NdarrayTypeASTNode { ELEM_TYPE: child, rank: scalar }`.
Wire into `<type>` in `buchar_types.bgsyn` alongside the existing array rules.

Construction:
```buchar
var grid: ndarray[float, 2] = ndarray[float, 2](nx, ny);
var cube: ndarray[float, 3] = ndarray[float, 3](Nx, Ny, Nz);
```

Constructor takes exactly `N` integer arguments (rank mismatch is a compile error).

**Runtime struct:**

```c
struct BucharNdarray {
    void*    data;      /* heap-allocated element buffer: total × sizeof(T) */
    int64_t* shape;     /* heap-allocated int64_t[N]: size of each dimension */
    int64_t* strides;   /* heap-allocated int64_t[N]: stride in elements (row-major) */
    int64_t  rank;      /* == N (redundant with type; kept for runtime checks) */
    int64_t  total;     /* product of shape[0..N-1] = total element count */
};
```

Strides are row-major by default: `strides[N-1] = 1`,
`strides[k] = strides[k+1] * shape[k+1]`.

**Sem:**

New `TypeKind::Ndarray` in `sem/type.hpp`. `params[0]` = element type;
new `ndarrayRank: int` field on `sem::Type`. BIR type: `typePtr(typeI8())`.
New resolve rule `ndarray_type_resolve` → `hook_buchar_resolve_ndarray_type`.
Validates that `rank` is a positive integer literal (1, 2, 3, …).

**Operations:**

| Method / Indexing | Semantics |
|---|---|
| `a[i]` (rank-1) | bounds-checked load/store: `data[i]` |
| `a[i, j]` (rank-2) | `data[i*strides[0] + j]` via `buchar_ndarray_get2` |
| `a[i, j, k]` (rank-3) | `data[i*s0 + j*s1 + k]` via `buchar_ndarray_get3` |
| `a.shape` | returns runtime tuple `(shape[0], shape[1], ...)` |
| `a.rank` | compile-time constant `N` |
| `a.len` | `total` (product of all dims) |
| `a.reshape(n1, n2, ...)` | validate same total; update shape/strides; returns same `ndarray` |
| `a[i ..< j, :]` | deferred to BUCHAR-6 (slice semantics require stride views) |

Multi-index subscript `a[i, j]` is parsed via the existing `SubscriptASTNode`
postfix chain; the compiler counts the comma-separated arguments and matches them
to the rank in the type. Rank mismatch at index site is a compile error.

**ARC integration:** register `BucharNdarray` destructor via
`bucle_arc_register_type`. `buchar_ndarray_free` releases the `data`, `shape`,
and `strides` heap blocks.

**Runtime helpers** (in `buchar_runtime.cpp`): `buchar_ndarray_new` (takes rank
+ variadic shape args), `buchar_ndarray_free`, `buchar_ndarray_get1/2/3/4`
(rank-specific for performance), `buchar_ndarray_set1/2/3/4`,
`buchar_ndarray_reshape`.

**`bir_type` in core:** add `TypeKind::Ndarray` case → `typePtr(typeI8())`.

**Test cases:**

- `t69_ndarray_2d` — `var M: ndarray[float, 2] = ndarray[float, 2](4, 4)`;
  write `M[i, j] = i * 4 + j`; read back; verify `M.len == 16`.
- `t70_ndarray_3d` — `var C: ndarray[float, 3] = ndarray[float, 3](2, 3, 4)`;
  write `C[1, 2, 3]`; read back; verify `C.rank == 3` and `C.len == 24`.
- `t71_ndarray_reshape` — create `ndarray[float, 1](12)`, reshape to `(3, 4)`,
  verify element access unchanged.
- `t72_ndarray_arc` — ndarray out of scope; AddressSanitizer shows no leak
  (data, shape, and strides buffers all freed).

---

##### 5-4 — Lists `list[T]`

Upgrade the `list[T]` CORE-G stub. Design contract: distinct from `array[T]`;
no `view[T]` companion; 2× growth; Python-style manipulation API.
See `docs/languages/buchar/lists_concept.md`.

**Runtime struct:**

```c
struct BucharList {
    void*   data;
    int64_t len;
    int64_t cap;  /* no delta; doubles on growth */
};
```

**Operations:**

| Method | Semantics |
|---|---|
| `lst.len` | load len |
| `lst.capacity` | load cap |
| `lst.append(x)` | push; 2× growth if needed |
| `lst.insert(i, x)` | shift-right then store |
| `lst.pop()` | return + remove last element |
| `lst.pop(i)` | return + remove element at `i` |
| `lst.remove(x)` | remove first occurrence (runtime error if absent) |
| `lst.extend(other)` | bulk append |
| `lst.reverse()` | in-place reverse |
| `lst.clear()` | set len = 0 |
| `lst[i]` | bounds-checked load/store |
| `lst[i ..< j]` | returns new `list[T]` copy (not a view) |

**Sem:** `TypeKind::List` in `sem/type.hpp`. `params[0]` = element type.
BIR type: `typePtr(typeI8())`. Runtime helpers named `buchar_list_*`.

**Test cases:**

- `t73_list_basic` — append, len, index read/write.
- `t74_list_insert_remove` — insert at index, remove by value.
- `t75_list_pop_reverse` — pop() and pop(i), reverse.
- `t76_list_slice` — slice produces an independent copy; mutation does not
  affect source.

---

##### 5-5 — Sets `set[T]`

Upgrade the `set[T]` CORE-G stub. Unordered; no duplicate elements.

**Decision DG-5-B = A (confirmed): open-addressing hash table.**

Full O(1)-average runtime in BUCHAR-5. No deferred stub.

**Runtime struct:**

```c
struct BucharSet {
    void*   buckets;   /* array of (hash, key) pairs; NULL = empty slot */
    int64_t count;     /* number of live elements */
    int64_t cap;       /* number of bucket slots (always a power of 2) */
};
```

Load factor threshold: 0.75 — when `count / cap >= 0.75`, rehash to `cap * 2`.
Tombstone slots used for deletion (marked with a sentinel hash value).

**Operations:**

| Method | Semantics | Complexity |
|---|---|---|
| `s.len` | load `count` | O(1) |
| `s.add(x)` | hash and insert; rehash if above threshold | O(1) amortised |
| `s.remove(x)` | mark tombstone; shrink if load < 0.25 | O(1) amortised |
| `s.contains(x)` | probe for x | O(1) |
| `s.clear()` | zero all buckets, set count = 0 | O(cap) |

Hash function: FNV-1a for integer and string keys (initial element types).
`T` must be a primitive type (`int`, `float`, `string`) to be hashable.
Non-primitive element type is a compile-time error in this phase.

**Runtime helpers** (in `buchar_runtime.cpp`): `buchar_set_new`,
`buchar_set_add`, `buchar_set_remove`, `buchar_set_contains`,
`buchar_set_len`, `buchar_set_clear`, `buchar_set_free`,
`buchar_set_rehash` (internal).

**Sem:** `TypeKind::Set` in `sem/type.hpp`. `params[0]` = element type.
BIR type: `typePtr(typeI8())`.

**Test cases:**

- `t77_set_add_contains` — add integers, check `contains`, verify `len`.
- `t78_set_remove` — add three elements, remove one, verify `contains` and `len`.
- `t79_set_rehash` — add enough elements to trigger a rehash; verify all still
  `contains` correctly afterwards.

---

##### 5-6 — Typed option records and keyword arguments

Introduce `type Name: fields .` and wire up keyword-argument passing.

**Grammar — type declaration:**

```text
'type' $ ':' <field_list> '.'  →  TypeDeclASTNode { name: scalar, FIELDS: child }
<field>  ::= $ ':' <type> ['=' <expr>] ';'
  →  FieldDeclASTNode { name: scalar, TYPE: child, DEFAULT: child? }
```

New AST nodes: `TypeDeclASTNode`, `FieldDeclASTNode`.
Wire `TypeDeclASTNode` into `<top_decl>` in `buchar_declarations.bgsyn`.

**Grammar — record literal:**

```text
'{' <kv_list> '}'  →  RecordLiteralASTNode { FIELDS: child }
<kv_item>  ::= $ ':' <expr>  →  RecordFieldASTNode { key: scalar, VALUE: child }
```

**Grammar — keyword argument at call site:**

```text
<arg>  ::= <expr>           (positional, existing)
         | $ '=' <expr>     (keyword; lookahead fork after ident)
         | '**' <expr>      →  RecordUnpackArgASTNode { EXPR: child }
```

**Decision gate DG-5-D: keyword argument matching**

Names are matched at compile time against the callee's parameter list and
re-ordered into positional BIR calls. No runtime name lookup. `**opts` requires
`opts` to be a `TypeKind::Record` type-compatible with the callee's keyword
parameters; mismatch is a compile error.

**Sem:** `TypeKind::Record` in `sem/type.hpp`. `params` = ordered field types;
field names in a companion `fieldNames: vector<string>` on `sem::Type`.
BIR type: `typeStruct(fieldBirTypes)`.

**Lowering:** `RecordLiteralASTNode` → alloca struct, fill fields.
Keyword args → positional in BIR after compile-time reordering.
`RecordUnpackArgASTNode` → load each field and pass positionally.

**Test cases:**

- `t80_type_record_decl` — declare `type Point: x: float; y: float .`; create
  record literal `{x: 1., y: 2.}`; access fields.
- `t81_keyword_args` — `def f(a: float, b: float, c: float=1.0) -> float:`; call
  `f(2., c=3., b=4.)`; verify argument reordering and default value.
- `t82_record_unpack` — declare `type Opts: tol: float; .`; call
  `f(x, **opts)`; verify field-by-field expansion.

---

##### 5-7 — `with name := expr:` scope binding

Introduce `with name := expr: body .` as a scoped binding statement.
The binding is immutable within the block. On block exit it goes out of scope
(ARC release if reference type). Used primarily for safe mutable value views.

**Grammar:**

```text
'with' $ ':=' <expr> ':' <stmt_list> '.'
  →  WithBindingASTNode { name: scalar, INIT: child, BODY: child }
```

New AST node: `WithBindingASTNode { name: scalar, INIT: child, BODY: child }`.
Wire into `<stmt>` in `buchar_statements.bgsyn`.

**Sem:**

`build_scopes`: `with_scope` rule creates a block scope for `WithBindingASTNode`.
`collect_decls`: `declare_with_binding` — declares `name` as an immutable
(`let`-like) symbol in the inner scope, typed to the result of the `INIT`
expression. `name` is not accessible outside the block.

Note: full view-invalidation analysis (preventing array reallocation while a
mutable view is live) is deferred to BUCHAR-6. In BUCHAR-5, `with` is a clean
lexical scope binding without invalidation checks.

**Lowering:**

Lower `INIT`, store result in a hoisted alloca slot for `name`; lower `BODY`;
on scope exit, emit ARC release if `name` is a reference type. No special BIR
instruction needed; the scope closes naturally at `.`.

**Test cases:**

- `t83_with_basic` — `with x := compute():` uses `x` inside block; verify `x`
  is not accessible after the closing `.`.
- `t84_with_view` — `with v := a[1 ..< 4]:` writes through view; reads back
  via original array.

---

##### 5-8 — `Vector[T]` and `Matrix[T, storage=S]` type system

**Decision gate DG-5-C: generic type parameter model**

`Matrix[T, storage=S]` requires a named keyword type parameter. Treat this as a
special case wired directly into the grammar — not a general generic type system.

```text
'Vector' '[' <type> ']'
  →  VectorTypeASTNode { ELEM_TYPE: child }

'Matrix' '[' <type> ',' 'storage' '=' <storage_format> ']'
  →  MatrixTypeASTNode { ELEM_TYPE: child, storage_format: scalar }

<storage_format>  ::=  'dense' | 'csr' | 'csc' | 'coo' | 'lil' | 'bsr'
```

Type aliases at sem level: `DenseMatrix[T]` = `Matrix[T, storage=dense]`;
`SparseMatrix[T, F]` = `Matrix[T, storage=F]`.

**Sem:**

`TypeKind::Vector`, `TypeKind::Matrix` in `sem/type.hpp`.
`Matrix`: `params[0]` = element type; new `matrixStorage` field on `sem::Type`
(small enum: `{Dense, CSR, CSC, COO, LIL, BSR}`).

Storage-format–dependent constraints:
- `dense`: arbitrary element assignment `M[i, j] = v`.
- `csr`/`csc`: read any; assignment only to existing structural nonzeros.
- `coo`/`lil`: assignment anywhere (assembly formats).

Structural nonzero insertion into `csr`/`csc` is a compile error.

**Lowering — BUCHAR-5 (Decision DG-5-F = C confirmed):**

All matrix and vector types lower to `typePtr(typeI8())` — an ARC-managed opaque
pointer. Struct layouts are known only to the C-level runtime helpers
(`buchar_matrix_dense_*`, `buchar_matrix_csr_*`, etc.). This keeps BUCHAR-5
implementation tractable and correct.

`Vector[T]` backed by `array[T]` internally. BIR type: `typePtr(typeI8())`.

**Long-term goal (BUCHAR-6): LLVM-transparent GEP lowering.**

The opaque-pointer model is a deliberate first step, not a final architecture.
Once correctness is established, BUCHAR-6 will replace it with direct struct
lowering: the compiler will know the concrete field layout of each collection
and matrix type and will lower element access to `getelementptr` + `load`/`store`
directly in BIR — eliminating the C helper call overhead for hot paths such as
inner loops over CSR values or dense matrix rows. This is the same progression
LLVM itself underwent (typed pointers → opaque pointers for correctness, then
re-introduced optimization passes on top).

The ARC ownership model is orthogonal to GEP transparency and will not change
between BUCHAR-5 and BUCHAR-6: the struct header (ARC ref-count block) is
allocated once; the GEP changes concern only the field accesses *inside* the
already-owned struct.

Safe mutable value view (requires 5-7):

```buchar
with values := K.values_view(mut=True):
    values[slot] = compute_value(slot, state).
```

`values_view(mut=True)` returns `view[T]` over the CSR values array.
Type-checked at compile time; `T` must match the matrix element type.

**Runtime helpers:** `buchar_vector_*`, `buchar_matrix_dense_*`,
`buchar_matrix_csr_*`, etc. in `buchar_runtime.cpp`.

**Test cases:**

- `t85_vector_basic` — `var v: Vector[float]`; fill, access elements.
- `t86_matrix_dense` — `var M: Matrix[float, storage=dense]`; assign, read.
- `t87_matrix_csr_read` — `var K: Matrix[float, storage=csr]`; read values.
- `t88_matrix_csr_assign_error` — `harness.skip`; new-position assignment to
  CSR fires compile error.

---

##### 5-9 — Linear algebra standard library

Create `languages/buchar/stdlib/linalg.bu` exposing dense and sparse linear
algebra operations. C-level backing in
`languages/buchar/lowering/src/buchar_linalg.cpp`; calls BLAS/LAPACK when
available, falls back to reference implementations otherwise.

**Initial function set:**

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

**Test cases:**

- `t89_linalg_dot` — `uses linalg; dot(zeros(3), ones(3))` → `0.0`.
- `t90_linalg_matvec` — identity matrix × vector equals the vector.
- `t91_linalg_spmv` — sparse CSR × vector; verify result.

---

##### 5-10 — Sparse solver interface

Create `languages/buchar/stdlib/sparse.bu` exposing a sparse linear system
solver. Initial methods (`"cg"`, `"gmres"`) implemented in pure BUCHAR over
`spmv` and `dot` — no external solver dependency.

**Interface:**

```buchar
type SolverOptions:
    method:   string = "cg";
    tolerance: float  = 1e-10;
    max_iter:  int    = 1000;
.

def solve(A: Matrix[float, storage=csr],
          b: Vector[float],
          **opts: SolverOptions) -> Vector[float];
```

**SparsePattern support:**

```buchar
type SparsePattern:
    row_ptrs:    array[int];
    col_indices: array[int];
    nnz:         int;
.

def build_pattern(num_rows: int, num_cols: int,
                  entries: list[tuple[int, int]]) -> SparsePattern;

def allocate_sparse(pattern: SparsePattern) -> Matrix[float, storage=csr];
```

The mutable-values iteration idiom (FEM nonlinear assembly):

```buchar
with values := K.values_view(mut=True):
    for slot in active_slots:
        values[slot] = compute_value(slot, state).
```

**Test cases:**

- `t92_solve_cg` — `uses sparse; uses linalg;` solve 2×2 diagonal system with CG.
- `t93_sparse_pattern` — build pattern, allocate sparse matrix, update values,
  verify nonzero structure.

---

##### Decision gates summary for BUCHAR-5

| ID | Decision | Chosen | Notes |
|---|---|---|---|
| DG-5-A | Static array size syntax | **A — `array[T,n]` fork** | Same fork-on-comma pattern as `quantity[D,n]` |
| DG-5-B | Set runtime implementation | **A — open-addressing hash table** | FNV-1a hash; load factor 0.75; tombstone delete |
| DG-5-C | Generic type params for Matrix | **A — named keyword `storage=S`** | Special-cased grammar; not a general generics system |
| DG-5-D | Keyword argument matching | **A — compile-time name-based reorder** | No runtime overhead; mismatch = compile error |
| DG-5-E | Module export model | **A — export all** | `_`-prefix names are private by convention |
| DG-5-F | ARC / lowering model | **C — opaque ARC ptr now; GEP in BUCHAR-6** | See long-term goal note in 5-8 |
| DG-5-G | Multidimensional arrays | **B — `array[T,n1,n2,...]` + `ndarray[T,N]`** | Static multi-dim in 5-2; dynamic rank-N in 5-3b |

**DG-5-G confirmed = B.** Static multi-dimensional arrays implemented in 5-2
(`array[T, n1, n2, ...]`). Dynamic rank-N arrays implemented in 5-3b
(`ndarray[T, N]`). See those sub-phases for full specifications.

---

##### Validation for BUCHAR-5

Run `python tests/harness/python/run_sem.py` after each sub-phase.
All existing t1–t57 cases must continue to pass throughout (regression check).
Target at phase completion: all t58–t93 functional tests pass; `harness.skip`
cases produce expected compile errors; zero drift on `bucle gen` + `bucle submit`.
BLAS/LAPACK linkage is optional; fallback reference implementations must allow
CI to pass without external library dependencies.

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
