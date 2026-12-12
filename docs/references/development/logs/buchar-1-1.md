<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-1 - `ref[T]` first-class reference type (Stages 1–3)

**Commit:** `9668335e` (2026-07-18)

`ref[T]` is now a genuine semantic type: a typed, non-null, non-owning, writable,
lifetime-checked alias to one existing mutable storage location. Decision gates
resolved with the developer (DG-1-1-A: a new core `TypeKind::Reference`, all
policy in BUCHAR sem; DG-1-1-B: a `ref x: T` parameter is a non-rebindable
`ref[T]` binding; DG-1-1-C: full escape + scope-depth lifetime checking).

- **Core (LA1-clean):** new `TypeKind::Reference` (referent in `params[0]`,
  lowers to a plain pointer, never ARC-owning). Only the pointer-sized layout is
  in core (`bir_type`, `sem_to_bir`, and the one exhaustive
  `areTypesStructurallyEquivalent` switch — the HashSet-note trap); every rule
  lives in `languages/buchar/`.
- **Stage 1 — the type + transparent deref.** Grammar `ref[T]` (type) and
  `ref <lvalue>` (prefix expr, new `RefExprASTNode`); `RefTypeASTNode`. A
  reference identifier reads/writes transparently as its referent (§1-1.4) via a
  post-`set_type_and_category` hook that rewrites the per-node type to the
  referent and forces a mutable LValue (a reference is always writable-through);
  the reference identity stays on the *symbol*, which the assignment / `ref` /
  forwarding sites consult. `= v` write-through vs `= ref x` rebind are
  classified on the symbol (a bare reference RHS reads transparently → write of
  the referent value, §1-1.5). Diagnostics: mandatory initializer, literal /
  temporary / immutable-storage not addressable, `let`-binding rebind rejected,
  `ref[ref[T]]` rejected. Lowering: the slot holds the referent address;
  identifier read double-loads, write-through stores through the held address,
  rebind overwrites the slot; `impl_buchar_lower_ref_expr` yields the operand
  address, `impl_buchar_lower_assign` wraps the core assign for reference targets,
  aug-assign RMWs through the referent (bypassing the rebindability guard).
- **Stage 2 — reference parameters (§1-1.6).** A `ref x: T` parameter (grammar
  `<def_param_head>` fork; `DefParamASTNode.mode`) is sugar for a `ref[T]`
  binding — sem wraps the type, and the by-reference ABI is just the pointer
  `sem_to_bir(ref[T])` yields, so the callee body reuses all of Stage 1. Call
  with `ref lvalue` (temporary reference); forward an existing reference with
  `ref hook` (ref-of-ref = same held address). Missing `ref` and `ref <literal>`
  are rejected.
- **Stage 3 — containers + full borrow/escape analysis (§1-1.7/1-1.8).** `ref`
  into a static-array element / record field works (stable storage). Escape
  rejections: `ref` return type, module-unit reference global, and a reference
  stored in a record / tuple / array / list / set / dynarray / view element.
  A scope-depth lexical-lifetime check rejects binding/rebinding to a referent in
  a shorter-lived (nested) scope (the §1-1.7 `if`-local case). A `ref` into a
  reallocating container (list / dynarray) element is rejected in this first cut
  (a resize could dangle it).

**Files changed:** `include/bucle/compiler/sem/type.hpp`,
`src/compiler/sem/helpers.cpp`, `src/compiler/lowering/ops/lower_ops.cpp`,
`src/gen/emit_lower_package.cpp`; `languages/buchar/{ast/buchar_ast.json,
grammar/modules/buchar_{types,expressions,declarations}.bgsyn,
sem/buchar_sem.json, sem/src/json_hooks.cpp, sem/include/.../json_hooks.hpp,
lowering/buchar_lower.json, lowering/src/{lower_ops.cpp,dynamic_lowerer.cpp},
lowering/include/.../lower_ops.hpp}`.

**Generated files regenerated:** yes — `bucle gen --language buchar` +
`submit --what all` (59 files: lexer/parser, AST, sem `passes.cpp`, lowering
registry/engine). New Tier-C ops `buchar_lower_ref_expr` / `buchar_lower_assign`
wired across the four sites (JSON `ops`, dynamic dispatcher, hardcoded emitter,
impl); new sem hooks declared in the hand-written `json_hooks.hpp`.

**Validated:** dev + stable build clean; full BUCHAR harness **366/366 OK**,
dynamic == hardcoded on every case; stable binary matches dev on the reference
programs. Tests t368–t385 (writethrough, rebind, transparent read, init /
addressability / immutable / nested-type errors; ref-param mutate / forward /
missing-ref / literal errors; array-element & record-field refs; container-element
/ local-escape / ref-return / aggregate-field errors). The six token-ID goldens
(t195/196/214/219/220/221) were regenerated for the new `ref` terminal.

**Remaining risk / deferred (conservative first cut):** (1) forwarding an
existing reference requires the explicit marker `ref hook`; bare `hook`
forwarding (spec §1-1.6) is not yet accepted — it needs call-argument
reference-awareness in the core arg-check + address forwarding in call lowering.
(2) `ref` into a list / dynarray element is rejected rather than tracked with
element-borrow liveness (§1-1.8 structural-mutation-while-live). (3) The missing-
`ref` call diagnostic is the generic `'int' cannot be passed as 'ref<int>'`.
Closures/FFI (§1-1.9) are out of scope. None of these miscompile; they are
tighter-than-spec rejections or an explicit-marker requirement.
