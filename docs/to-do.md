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

---

BUCHAR-CORE (CORE-1 through CORE-9 and CORE-G) complete — see `done.md`.

---

#### BUCHAR-CORE remainder — Tuples and match

#### CORE-10 — Tuple type and multiple return values

Scope: `tuple[T1, T2]` type annotation, tuple literals, multi-value return, and
tuple-unpacking assignment. The motivating example:

```buchar
def two_out_params(x: float, required_error: float) -> tuple[float, int]:
    value := 0.5 * (x + required_error);
    iterations := round(x / required_error);
    return value, iterations;
    .

value, iterations = two_out_params(10.0, 0.01);
```

**Grammar:**

Type position — extend `<type_expr>`:

```text
'tuple' '[' <tuple_type_list> ']'
<tuple_type_list> = <type_expr> (',' <type_expr>)*  →  TupleTypeItemASTNode chain
```

Tuple literal — extend `<primary_expr>` parenthesised form:
after parsing `'(' <expr>`, if the next token is `,` enter a tuple path:

```text
'(' <expr> [',' <expr>]+ ')'  →  TupleLiteralASTNode
```

Plain `'(' <expr> ')'` with no `,` continues to behave as grouping (unchanged).

Multi-value return — extend `<return_stmt>`:

```text
'return' <expr> [',' <expr>]* ';'
```

Multiple expressions auto-wrap in `TupleLiteralASTNode` before wiring to `ReturnASTNode.VALUE`.

Tuple unpacking assignment — extend `<ident_led_fork>` with a `,` alternative:

```text
',' <ident> [',' <ident>]* '=' <expr> ';'  →  TupleUnpackASTNode
```

**Decision gate — unpacking and declaration:**
`a, b = expr;` where `a` and `b` are not yet declared raises a design question:

Option A (Python model): the statement declares `a` and `b` as mutable variables
inferred from the respective tuple element types. Implicit `var`.

Option B (explicit): only valid when `a` and `b` are already declared. Require
`var (a, b) := expr;` or `var a, b := expr;` as the declaration form.

**New AST nodes** (`buchar_ast.json`):

- `TupleTypeASTNode { ELEMENTS:child }` — the tuple type; ELEMENTS is a chain
- `TupleTypeItemASTNode { TYPE:child, NEXT:child }` — one element in the type chain
- `TupleLiteralASTNode { ELEMENTS:child }` — tuple value; reuse `ArgItemASTNode`-style chain
- `TupleUnpackASTNode { TARGETS:child, VALUE:child }` — unpacking assignment/declaration;
  TARGETS is a chain of `IdentifierASTNode` nodes

**Sem:**

- Type resolution: `TupleTypeASTNode` → new `TypeKind::Tuple` with element types list
- `collect_decls` / `resolve_names` for `TupleUnpackASTNode` TARGETS (one symbol per target)
- `infer_types` propagates individual element types to each target
- Return type checking: multi-value return type must match the declared `-> tuple[...]`

**Lowering:**

- `tuple[T1, T2]` → LLVM struct `{ T1, T2 }` (SROA will scalar-replace in most cases)
- `TupleLiteralASTNode` → alloca the struct, store each element
- `ReturnASTNode` with a tuple VALUE → return the struct directly by value
- `TupleUnpackASTNode` → call expr, then extract each element via `getelementptr`+`load`
- `exec_TupleLiteralASTNode` and `exec_TupleUnpackASTNode` in `lowering_engine.cpp`
- New test cases `t34_tuple_basic`, `t35_tuple_unpack_return`

---

**CORE-11 — `match` statement**

Status: core Tier A `impl_lower_case` exists with full equality-dispatch semantics:
discriminant vs. per-case selector expressions, multiple selectors per arm, and an
optional otherwise/else body. BUCHAR needs only grammar, AST nodes, and wiring.

`impl_lower_case` signature (fields it reads from the node):

- `valueField` — the discriminant expression
- `caseItemsField` — a sequence chain of case-item nodes (each has selectors + body)
- `selectorsField` — per case-item: a sequence chain of selector expressions
- `statementField` — per case-item: the body statement
- `otherwiseField` — the else body (direct child of the match node)

**BUCHAR grammar** (proposed surface syntax):

```text
match <expr> ':'
    'case' <expr> [',' <expr>]* ':' <stmt_list> '.'
    ['case' ...]*
    ['else' ':' <stmt_list> '.']
'.'
```

**New AST nodes** (`buchar_ast.json`):

- `MatchASTNode { VALUE:child, ITEMS:child, OTHERWISE:child }`
- `CaseItemASTNode { SELECTORS:child, BODY:child, NEXT:child }` — SELECTORS is a chain
- `CaseSelectorItemASTNode { EXPR:child, NEXT:child }` — one selector in the chain

**Sem:**

- `build_scopes`: block scope per case body and for the otherwise body
- `collect_decls` / `infer_types` / `resolve_names`: no special rules needed beyond
  what existing passes already provide for child nodes

**Lowering JSON:** `lower_case` op on `MatchASTNode` with:

```json
{ "op": "lower_case", "args": {
    "valueField": "VALUE",
    "caseItemsField": "ITEMS",
    "selectorsField": "SELECTORS",
    "statementField": "BODY",
    "otherwiseField": "OTHERWISE"
}}
```

`exec_MatchASTNode` in `lowering_engine.cpp`.
New test cases `t36_match_basic`, `t37_match_multiselect`.

---

**CORE-12 — `list[T]` type (grammar substrate)**

Status: not at any layer. In BUCHAR's scientific-computing context, `list[T]`
and `array[T]` (concept doc) may share a runtime representation; the design
question is whether they are distinct types or aliases.

**For BUCHAR-CORE (grammar substrate only):**

- Extend `<type_expr>`: `'list' '[' <type_expr> ']'` → `ListTypeASTNode { ELEMENT_TYPE:child }`
- Constructor: `'list' '[' <type_expr> ']' '(' <arg_list_body> ')'` in expression position
  → `ListConstructorASTNode { ELEMENT_TYPE:child, ARGS:child }`

**Design note:** If `list[T]` is purely an alias for `array[T]`, `ListTypeASTNode` can
resolve to the same runtime struct in BUCHAR-5. If distinct (e.g. singly-linked vs.
contiguous), they require separate runtime implementations. Decision belongs to BUCHAR-5.

Full semantics (element access, `append`, `len`, etc.) deferred to BUCHAR-5 alongside
`array[T]`. Lowering emits `buchar_lower_noop` until then.

---

**CORE-13 — `set[T]` type (grammar substrate)**

Status: not at any layer. Hash-set semantics with Python-compatible surface syntax.

**For BUCHAR-CORE (grammar substrate only):**

- Extend `<type_expr>`: `'set' '[' <type_expr> ']'` → `SetTypeASTNode { ELEMENT_TYPE:child }`
- Constructor: `'set' '[' <type_expr> ']' '(' <arg_list_body> ')'` in expression position
  → `SetConstructorASTNode { ELEMENT_TYPE:child, ARGS:child }`

Full semantics (`s.add(x)`, `x in s`, `s | t`, `s & t`, `s - t`, iteration) deferred
to BUCHAR-5. Lowering emits `buchar_lower_noop` until then.

---

#### CORE-G — Grammar substrate for objects and dynamic arrays

These items add grammar and AST structure only. Sem passes and lowering are
deferred to BUCHAR-5. The goal is a grammar that can parse all surface forms
from the dynamic arrays concept doc without emitting errors.

##### CORE-G1 — Postfix expression chain (member access and method calls)

Current expression grammar has no postfix level. `<after_ident_primary>` handles
only `(args)` immediately after an identifier. `expr.field` and `expr.method(args)`
need a general postfix operator chain after any primary.

Grammar change: replace `<after_ident_primary>` with a `<postfix_expr>` level:

```text
<postfix_expr> = <primary_expr> <postfix_suffix>*
<postfix_suffix> =
    '.' $ ['(' <arg_list_body> ')']    // member access or method call
```

New AST node:

- `MemberExprASTNode { member_name:scalar, OBJECT:child, ARGS:child }` —
  `ARGS` is null for plain field access, non-null for method call.

Impact: `<unary_expr>` delegates to `<postfix_expr>` instead of `<primary_expr>`.
All existing tests must continue to pass after this grammar restructuring.

##### CORE-G2 — Subscript expression `a[i]`

Extend the postfix suffix chain with:

```text
<postfix_suffix> +=
    '[' <expr> ']'                     // subscript / index
```

New AST node:

- `SubscriptASTNode { OBJECT:child, INDEX:child }` —
  `INDEX` may be a `RangeExprASTNode` for slices `a[i ..< j]`.

##### CORE-G3 — `array[T]` and `view[T]` type expressions

Extend `<type_expr>` with:

```text
'array' '[' <type_expr> ']'   →   ArrayTypeASTNode { ELEMENT_TYPE:child }
'view'  '[' <type_expr> ']'   →   ViewTypeASTNode  { ELEMENT_TYPE:child }
```

New AST nodes: `ArrayTypeASTNode`, `ViewTypeASTNode`.

Sem: type expressions for these nodes must resolve without error; lowering emits
`buchar_lower_noop` until BUCHAR-5 implements the runtime representation.

##### CORE-G4 — Array/view constructor expression

`array[T]()` and `array[T](n)` require parsing `array[T]` as a callable expression
(not just a type annotation). Options:

  Option A: Treat `array` as a keyword callable in `<primary_expr>`, parsed as
  `'array' '[' <type_expr> ']' '(' <arg_list_body> ')'` → `ArrayConstructorASTNode`.

  Option B: Parse `array[T]` in expression context as a `TypeExprASTNode` and
  then allow any `<type_expr>` to be followed by `(args)` in expression position.

`ArrayConstructorASTNode { ELEMENT_TYPE:child, ARGS:child }` in `buchar_ast.json`.
Lowering emits `buchar_lower_noop` until BUCHAR-5.

---

#### Validation for BUCHAR-CORE

Every procedural fix (CORE-1 through CORE-8) must:

- Pass the full parity harness: `python tests/buchar/harness/run_compile.py`
- Include a new test case with both dynamic and hardcoded golden output
- Leave all existing t01–t25 test cases passing

CORE-G grammar changes must not break any existing test.
Recommended validation order: CORE-1 → CORE-4 → CORE-3+2 (together) →
CORE-5 → CORE-6 → CORE-7 → CORE-8 → CORE-G1 → CORE-G2 → CORE-G3 → CORE-G4.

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
