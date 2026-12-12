<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-1 - Symbolic VM: `@d` and `@simplify` evaluated at compile time

**Commit:** `5dad73d0` (2026-07-28)

The Symbolic VM stage now exists and eliminates symbolic operator nodes by
computing their results. `@d` and `@simplify` compile to real code; the
reference program's symbolic section runs and produces hand-verified numbers.

**Decision gate DG-3-A (2026-07-28) — where the stage runs.**

Approved as option B (rewrite after typing, then re-run the resolution passes).
**That premise was then falsified by measurement and the approved fallback,
option A, was taken instead.** Doubling the resolution tail
(`resolve-names, resolve-builtins, resolve-types, fixup-recursive-call-types`)
and running the harness produced 320 passed / 116 failed — and crucially **19 of
the failures were success cases, not duplicated diagnostics**:

- `t54_rebase_basic` — `5000 [gram]` became `5e+06 [gram]`, `300 [centimeter]`
  became `30000`: the unit-conversion factor is applied again on the second run.
- `t20_symbolic_decl` — `'energy' has type energy and is not callable`: the
  symbolic declaration's `TypeKind::Expression` was overwritten by the dimension
  `energy` on the second run.

`resolve_types` is a stateful accumulator across 57 rules, not an idempotent
map-fill. Making it re-runnable is a rework of the dimension subsystem and was
out of scope.

**What was built instead.** `symbolic-eliminate` is a **pre-package bridge
pass**, ordered after `resolve-uses` and before `build-scopes`:

- **Zero core changes.** It occupies the slot `block-integrity` and
  `resolve-uses` already use. `PassManager::runOnAST(const&)` already
  `const_cast`s to a mutable root, so AST mutation was already anticipated.
- **Parity by construction** — bridge passes run in both modes; no new phase, no
  new wiring, no hand-maintained duplicate.
- **Synthesised nodes are typed and dimension-checked once, by the real
  checker.** This is the payoff of running early: the subtrees are ordinary
  BUCHAR expressions, so `resolve-names`/`resolve-builtins`/`resolve-types`
  process them as if hand-written. A post-typing stage would have had to
  re-establish every fact itself, because `sem::Context` is keyed by node
  pointer and a fresh node is in none of its maps.
- **It needs nothing but the AST.** To differentiate `@d[x](energy)` the VM
  needs `energy`'s formal list; inside that body a name is a formal iff it is in
  the list and a captured constant otherwise — the language contract stated
  structurally, so no symbol table is involved.

**The term algebra** (`symbolic_term.{hpp,cpp}`) is deliberately not the AST.
Terms are normalised — subtraction and division do not exist as nodes, Add/Mul
are n-ary — so differentiation and simplification handle one case rather than
five. Terms are immutable and structurally shared. The unit has **no AST
dependency at all**, which keeps it independently testable and means the stage's
pipeline position cannot leak into it. Children are ordered by a canonical key
so both modes synthesise byte-identical trees (P6).

**Implemented.** `@d` with `@d[x]`, `@d[x:n]`, mixed `@d[x, y]` / `@d[x:2, y:3]`;
`@simplify` (like terms, cancellation, constant folding, like bases, identity
and zero laws, integer-exponent distribution over products); nesting; unary
minus; the chain rule through `sin`/`cos`/`tan`/`exp`/`ln`/`sqrt`; inlining a
symbolic expression by name or by call.

**Two defects found and closed while building.**

- **Forward reference.** Inlining a declaration whose own body still contains an
  un-eliminated `@` (because it is declared *later*) was first mistaken for a
  reference cycle. Fixed by evaluating nested operators **into terms on demand**
  rather than assuming the rewrite walk reached them — so declaration order does
  not matter. Locked in by `t462_symbolic_forward_reference`.
- **Silent stub.** `body_has_symbolic_op` in lowering lowered a symbolic body to
  `const_f64(0.0)` — a plausible-looking wrong answer with no diagnostic. Now a
  hard lowering error. `symbolic_op_check` was likewise inverted from a check
  into an internal-error backstop, turning "no `@` node reaches BIR" from a
  convention into an assertion.

**Files changed** — new `sem/include/bucle/langs/buchar/symbolic/symbolic_{term,pass}.hpp`
and `sem/src/symbolic_{term,pass}.cpp`; `manifest.json` (3 ownership lists);
`buchar_sem.json` (`symbolic-eliminate` bridge pass); `interface/src/buchar_control_panel.cpp`
(factory, alias, pass plan); `sem/src/json_hooks.cpp` (`hook_buchar_check_symbolic_op`
inverted to a backstop); `lowering/src/lower_ops.cpp` (stub → hard error);
tests t456–t463 (new), t455 (golden refreshed — it was the 3-0 ledger of
"not eliminated yet"); language contract §7/§8, AI guide, `todo.md`, `done.md`.

**Generated files regenerated** — `bucle gen --language buchar` +
`submit --what all` (59 files; the generated `buchar_init.cmake` picks up the two
new sources from the manifest).

**Validated** — dev + stable presets configure and build clean, zero warnings;
**BUCHAR harness 444/444** (436 prior + 8 new; t455 re-goldened), dynamic ==
hardcoded for every case; PASCALLI sem + frontend, BUBAS frontend + compile
green; `gen`+`submit` idempotent by snapshot comparison. Values are hand-computed
and independently checked, not merely dynamic==hardcoded self-consistency:
t456 `160/80`, t457 `54/54/36/12`, t458 `20/20/4/10`, t459 `14/7/7/14`,
t462 `12/12`, t463 (reference-program shape) `29 [joule] / -20 [newton] / 10`.

**Remaining risk** — (1) Differentiating `b^e` requires a numeric constant `e`;
the general rule needs a logarithm and is deferred, and says so rather than
emitting something unsound. (2) Symbolic expressions work over physical
quantities, not plain `float`: a symbolic call returning a bare `float` fails
with `expr_var`. **This predates the Symbolic VM** — it reproduces with no `@`
anywhere and is a property of the SEX call path — but it constrains every usable
example and is now documented in both the contract and the AI guide. (3) Running
before typing means `@units`, `@dimension` and `@eval`'s numeric-versus-symbolic
rule cannot be built in this stage; they need a second post-typing invocation in
3-2. (4) Symbolic declarations are collected program-wide rather than lexically;
a name declared twice is reported as ambiguous rather than resolved by scope.

---
