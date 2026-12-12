<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2B - Symbolic name-use discipline: reference position and lexical scope

**Commit:** `e10078c9` (2026-07-29)

Closes a silent wrong-answer class. A bare identifier matching a symbolic
declaration was spliced *anywhere* it appeared, so `tan(a*x)` with
`let a(x, y) = x + y;` in scope silently became `tan((x + y) * x)`, and the
spliced formals were then captured by whatever carried those names at the use
site: `@simplify(a * 10.)` with `let x: float = 2.; let y: float = 3.;` compiled
clean and evaluated to 50. Found in
`local/playground/buchar/experimento_mortale/main17.bu`; options A/B/C/D were
presented at a decision gate and **A + C** approved, bare reference legal at an
operator-operand root only.

The zero-argument exemption in `inlineDeclaration` could not simply be deleted —
it is what makes `@d[x](energy)` mean "differentiate energy's body w.r.t. its own
formal x" (t458, t462, t463, t466 depend on it). It was restricted instead to the
one position where a reference says what it does.

**A — positional rule.** A symbolic expression now has exactly two use forms.
An *application* `energy(x, v)` is arity-checked unconditionally, which also
closes the `f()` hole (an empty argument list previously skipped the check and
spliced). A *reference* — a bare name, formals left free — is legal only as the
root of a symbolic operator's operand, where the operator is what binds them.
Anywhere else it is a source-located error naming both repairs. A `Position`
enum threaded through `termFromAst` is the whole mechanism: `Reference` at the
operand root in `evaluateResult`, `Value` at every recursive site, including a
declaration body being inlined.

**C — lexical binding inside stage 1.** The VM's declaration table was
program-wide and flat, so two sibling functions each declaring `let h(t) = ...`
were rejected with "declared more than once" — legal BUCHAR, verified to
reproduce at HEAD. Stage 1 now builds its own `DeclScope` chain over the 11
scope-introducing node types of `build_scopes` and the declaring node types of
`collect_decls`, so a name resolves to the declaration actually visible; an
ordinary value, parameter, function, type, dim or unit binding of the same name
shadows the symbolic reading (which is also what keeps (A) from firing falsely);
a declaration's body is resolved in the scope it was written in, not the use
site's; and only two symbolic declarations *in one scope* are ambiguous. This is
a separate, smaller structure than `sem::Scope` by necessity — stage 1 is a
pre-package bridge pass and no scope or symbol exists yet.

**Why not the real symbol table.** Running `build-scopes`/`collect-decls` before
the VM was considered and rejected for this phase: they are package passes, and
a pre-package bridge pass runs before `interpretSemanticPackage` resets `sem`,
so it would need them promoted to handwritten bridge passes with
`preserveContextFields` and removed from the package to avoid double
declaration. Recorded as the eventual direction, not built here.

**Files changed** — `languages/buchar/sem/src/symbolic_pass.cpp`; tests t474
(expected-error) and t475 (accepted) under `tests/buchar/sem/`; language contract
§7 (new "Using a declared symbolic expression" section), AI guide, `docs/todo.md`,
`docs/done.md`. Demonstration copy of the reference program at
`local/playground/buchar/experimento_mortale/main17_fixed.bu`.

**Generated files regenerated** — none. No grammar, AST, semantic-JSON or
lowering change; no new pass and no new op, so `buchar_sem.json` and the
`buchar_control_panel.cpp` pass plan are untouched and no `bucle gen`/`submit`
is required.

**Validated** — dev and stable presets build clean; BUCHAR harness 456/456
(454 + 2 new) with dynamic == hardcoded for every case; PASCALLI sem and BUBAS
frontend + compile green. Every pre-existing accepted case used the bare form
only at an operand root, so no golden moved. New-case values hand-checked: t475
prints `2 * t`, `3`, `7`, `2 * u` — the two sibling `h` declarations resolve
independently, and the local `let g: int = 7` hides the global `let g(u) = u*u`.

**Remaining risk** — the stage-1 scope model is a second, smaller implementation
of BUCHAR scoping and can drift from `build_scopes`/`collect_decls` if either
grows a scope-introducing or declaring node type; the two lists are named
together in one place in `symbolic_pass.cpp` to make that visible. A declaring
form missed there costs a false "cannot stand here as a plain symbol" error on a
name that collides with a symbolic declaration, not a wrong answer.
