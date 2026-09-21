<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2D - `@snapshot` / `@save` / `@load`: an expression that outlives its compile

**Commit:** `ee619379` (2026-07-30)

Three operators that carry a Symbolic VM expression across a compile boundary.
`@snapshot[file="e.buex"](expr)` writes the expression and **keeps** it, so it
stands inside a declaration; `@save[file="e.buex"](expr)` writes it and produces
nothing, so it stands as a statement of its own; `@load[file="e.buex"](a, b)`
reads one back and binds its saved formals to the operands. Gates DG-3-D1..D5 were
presented and resolved as split / option 3 / option 1 / option 1 / option 1, with
D1a (`Placement`), D3a (declaration header) and D3b (extension guard) added during
the discussion.

**One capability, two operators, split by position (DG-3-D1).** `@snapshot` and
`@save` do the same work and differ only in whether they keep the result. Making
that a single operator with a position-dependent result contract would have meant
a new `ResultDomain`; splitting it reuses two contracts that already exist —
`algebraicResult()` and 3-2C's `voidResult()`/`Effect` — so `materialize()` is
untouched and no position argument threads into the contract layer. The two share
one implementation (`performSnapshot`), called twice: `@snapshot` returns
`AlgebraicResult{term}`, `@save` discards the term and returns `VoidResult{}`.
Deliberately *not* an operator-level call between them, which would have re-run
shape validation, re-entered the evaluator, and created a node the rewrite walk
never owned.

**`OperatorSig::Placement` (DG-3-D1a).** `Anywhere` (default, so no existing row
changes), `StatementOnly` (`@log`, `@save`), `ValueOnly` (`@snapshot`).
`effectPositionOk` became a table-driven `placementOk`, and each operator names its
sibling as the repair — `@save` in value position says to write `@snapshot`, and
vice versa — so the split is discoverable rather than a second spelling to
memorise. `@log` has no sibling and keeps its message byte-for-byte.

**No grammar change at all (DG-3-D2).** `@load` first appeared to need an empty
operand list, which `<sym_op>` does not accept. Giving the operands *meaning*
instead — they bind the saved formals positionally, so a bare name renames and an
expression substitutes — removed the grammar edit, `bucle gen`, `submit`, the
idempotence obligation and the `id=NNNN` error-golden exposure from the phase
entirely. The reading is deliberately the one an ordinary symbolic call already
has: `@load[file=...](a, b)` is the call you would have written had the declaration
been in this file, and it reuses `inlineDeclaration`'s `Env::subst` verbatim. The
alternative (dropping the parentheses) was analysed and rejected: it puts
FIRST(operands) = `{ '(' }` against FOLLOW(`<sym_op>`) which contains `'('`, `'.'`
and `'['` via `<postfix_suffix>`, making `@d[x](energy)` ambiguous between an
operand list and a call on the result — and BUCHAR's `.` is also the block closer,
adding a second conflict axis.

**A `.buex` file is ordinary BUCHAR source (DG-3-D3).** A module whose payload is
the expression as a symbolic declaration and whose metadata is value declarations.
Written by `renderText` (already built for `@text`), read by the real parser via
the provider path `ModuleResolutionPass` already uses, so a loaded expression is
checked as though typed by hand — and so the load path needed **zero build-system
change**, `symbolic_pass.cpp` and `module_resolution_pass.cpp` being in the same
object library already.

**The header is declarations, not comments (DG-3-D3a), and the lexer decided it.**
`LexerSpec::skipCommentsToWhitespace` is `true` and `DelimiterDef::isComment` is
documented as "they vanish": comments never reach tokens or the AST, so a
`// buex 1` header could only be read by hand-scanning the raw file — a second
ad-hoc parser beside the real one. As `let _buex_version: int = 1;` and
`let _buex_key: string = "...";` the header is validated by the same parse as the
payload, and "is this a saved expression?" became a question about the AST. Two
findings on the way: a BUCHAR value `let` **requires** a type annotation
(`let a = 1;` does not parse), and the `_` prefix makes the metadata private under
the existing export rule, so a `.buex` renamed to `.bu` and imported yields the
expression alone — `LetSymbolicDeclASTNode` is already both a legal module-level
declaration and exported by `inject_export`.

**The checksum is keyed over the normal form, and it earned that on its first
run.** Keyed as written, a saved `Mul(-1, Mul(k, x))` renders `-k * x` and reparses
as `Mul(Mul(-1, k), x)` — the same expression associated differently, so the check
failed on every round trip while proving nothing. `buexKey` applies `simplify`
first, so the key tests meaning rather than spelling: it still catches a hand edit
that changes the expression or a renderer the parser reads back differently, and
ignores only differences `simplify` erases.

**The extension guard (DG-3-D3b).** A save truncates, so a `.bu` path would let one
mistyped `file = "..."` destroy hand-written source. The writer refuses any path
not ending in `.buex` — the reason the artifact keeps a distinct extension even
though its content is exactly BUCHAR source.

**The nullary hole DG-3-D2 reserved does not exist.** A symbolic declaration must
have at least one formal (`let two() = 2;` does not parse), so every path to the
writer yields a non-empty formal list and the deferred empty-parens grammar change
is not needed. The guard is kept, re-commented as a forward guard, because what
makes it unreachable is a property of the grammar rather than of that file.

**Harness: a new `expected.saved/` channel** in `run_compile.py`, alongside
`check_compile_log`. Every file in the golden directory is compared to the same
relative name under `local/tmp/buchar_save_sink/`, cross-mode first and then
against the golden, silent when the directory is absent. The sink is wiped before
**every** compile, not only for cases that assert on it: without that the dynamic
run could find what the hardcoded run wrote and parity would be vacuous, and a
stale `.buex` could satisfy an `@load` whose `@save` was deleted.

- **Files changed** — `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_ops.hpp`,
  `languages/buchar/sem/src/symbolic_ops.cpp`,
  `languages/buchar/sem/src/symbolic_pass.cpp`;
  `tests/buchar/harness/run_compile.py`; tests t482–t495 (new);
  language contract §7/§8, AI guide, `todo.md`, `done.md`.
- **Generated files regenerated** — none, and none required. No grammar, lexer,
  AST, semantic-JSON or lowering change; no new pass and no new op, so
  `buchar_sem.json` and the `buchar_control_panel.cpp` pass plan are untouched and
  no `bucle gen`/`submit` was needed. `check_regen_idempotence.py` confirms all
  three languages still match their stable trees.
- **Validated** — dev + stable presets clean; BUCHAR harness 476/476 (462 + 14
  new), no skips, dynamic == hardcoded for every case including the saved
  **file bytes**;
  PASCALLI sem and BUBAS frontend + compile green; `validate_agent_docs.py` OK; no
  pre-existing golden moved (one did briefly — t480's `@log` message gained a
  trailing period from the shared repair clause; the clause was fixed rather than
  the golden). New-case values hand-checked: t484 `-k * x` then `-k`; t486 the four
  precedence hazards `x / (y * 2)`, `(x^2)^3`, `(x + y)^2`, `-2 * k * x` all
  round-trip identically; t487 `-a * b` and `-2 * (t + 1)`.
- **Remaining risk** — the checksum only detects drift in a file written by an
  *earlier* compiler, so t485's checked-in fixture is the only case that can
  observe it; do not regenerate that fixture. `provenance` writes a timestamp
  declaration and so makes a file non-reproducible — it is deliberately used by no
  goldened case. Captures (free names that are not formals) re-bind lexically at
  the load site, which is the documented contract, not a defect.
