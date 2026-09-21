<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2C - `@log`: the Symbolic VM's first effect operator

**Commit:** `1a67a5bb` (2026-07-29)

`@log[<specs>](<msg>)` prints a message while compiling and then disappears — no
value, no AST node, no BIR. Its purpose is watching a slow compile: as the
Symbolic VM's operator set grows, compile-time symbolic manipulation is expected
to dominate compile time, and this is how a programmer sees it make progress and
inspects what an operator actually produced. The intended shape is therefore
`@log(@text(@simplify(e)))`. Gates DG-3-C1..C4 were presented and approved as
option 2 / 1 / 1 / 1, with the `rewrite` switch added to C3 at the developer's
request.

**Doability was measured, not assumed.** Before any code, a probe under
`local/playground/buchar/log_probe/` established that
`@log[date, time, tag="trace", file="build.log"]("m");` **already parsed** as a
statement — `<postfix_stmt>` → `<postfix_expr>` → `<primary_expr>` → `<sym_op>`,
with `<postfix_stmt_tail>`'s `empty` branch — reaching the VM's shape validation
with only *unknown symbolic operator*. So the phase needed no grammar, lexer or
AST change, and no regeneration.

**The `Effect` result contract (DG-3-C2).** `ResultDomain::Effect` +
`ResultRule::VoidEffect` + a `VoidResult` variant alternative. `materialize`
now returns a three-way `RewriteOutcome` (`Replace` / `Erase` / `LeaveStanding`)
instead of a `unique_ptr` whose null had come to mean two different things —
"failed" and "deferred". An effect operator makes that conflation observable,
since one outcome leaves the node standing and the other must take it away.
Erasure stores a null child: `impl_buchar_lower_stmt_sequence` calls
`lower_item`, which returns on a null item, so nothing downstream learned
anything new.

**Position is computed by the walk, not read off the parent.** A statement inside
any body is a `StmtItemASTNode.STMT`, but a *top-level* one is a
`SequenceItemASTNode.ITEM` — and that same node type also carries a symbolic
operator's operands, so `@d[x](@log("m"))` is indistinguishable from a top-level
statement by parent alone. The first implementation checked only `StmtItem` and
was caught by the probe: the `def` case worked while every top-level `@log` was
rejected. `rewrite` now threads a `topLevelChain` flag marking links of
`ProgramASTNode.DECLS`, and only those admit an effect operator. The check runs
**before** evaluation — an effect operator in the wrong place must not run,
because running it is the thing that would be observed — and `evaluateToTerm`
carries the same guard for the inlining path.

**`@log(@text(@simplify(e)))` needed no support at all.** The rewrite walk
rewrites a node's children before the node itself, so the inner operators have
already folded to an ordinary `StringLiteralASTNode` by the time `@log` runs. The
operand reader only ever handles a literal: a string, number or boolean, or those
joined with `+`. A run-time variable is an error, and a still-standing
`@text[mode=units]` gets a diagnostic naming the repair rather than a shapeless
refusal.

**The `rewrite` switch, and a specification bug found by testing.** The roadmap
first specified "all `@log` sites naming one file must agree on `rewrite`". The
file-sink probe showed that rule forbids the only natural usage — one `rewrite`
at the top of a build, appends after — so it was replaced: `rewrite` describes
how a log *starts*, takes effect at the open, and every later site appends to the
same handle. Only re-`rewrite`ing an already-open path is an error, because that
alone would discard lines already written. One open handle per path per compile,
flushed per line (a progress log stuck in a buffer is not progress), opened
binary so the file holds LF everywhere.

**No new LLVM dependency.** The buchar language target includes no LLVM header
today, so the sinks use `std::cout` (the compiler's established console channel)
and `std::ofstream`, with `std::filesystem` for parent directories — rather than
pulling `raw_ostream`/`LLVMSupport` into a target that has never linked it.

**Testing a channel nothing observed (DG-3-C4).** `run_compile.py` compared an
executable's stdout for a success case and the compile log only for an
`expect_error` case, so compile-time output from a *successful* compile was
checked by nothing. A new optional `expected.compile_log.txt` channel compares
hardcoded-vs-dynamic and against a golden, skipped when absent. It drops compiler
chrome (banner, `wrote <path>` — those embed the per-mode output directory) and
normalises `<date>`/`<time>`/`<elapsed>`, so a clock-bearing case is goldenable
rather than excluded. The check runs before the `compile_only` exit, since
compile-time output is the whole point of a case that never runs anything.

**Files changed** — `languages/buchar/sem/src/symbolic_pass.cpp` (the bulk),
`symbolic_ops.cpp` (the `log` row and `voidResult()`),
`sem/include/bucle/langs/buchar/symbolic/symbolic_ops.hpp` (`Effect`,
`VoidEffect`), `symbolic_term.hpp` (`VoidResult`);
`tests/buchar/harness/run_compile.py` (the compile-log channel); tests t476-t481
under `tests/buchar/sem/`; language contract §7 (operator table + `@log`
subsection) and §8 (effects in stage 1, the two orderings), AI guide (`@log`
section), `docs/todo.md`, `docs/done.md`. Probes left at
`local/playground/buchar/log_probe/`.

**Generated files regenerated** — none. No grammar, AST, semantic-JSON or
lowering change; no new pass and no new op, so `buchar_sem.json` and the
`buchar_control_panel.cpp` pass plan are untouched and no `bucle gen`/`submit`
is required. This is the property DG-3-C1 was decided to preserve: `type` is a
BUCHAR keyword (`TK_TYPE`) and cannot be a parameter key, so the classification
switch is spelled `tag` rather than spending a grammar alternative and a frontend
regeneration on one word.

**Validated** — dev and stable presets build clean; BUCHAR harness 462/462
(456 + 6 new) with dynamic == hardcoded for every case; PASCALLI sem and BUBAS
frontend + compile green. Goldens were written with a scoped pattern, so no
pre-existing golden moved. New-case values hand-checked: with
`energy = (1/2)k*x^2` and `force = -@d[x](energy)`, t477 asserts `-k * x`,
`-2 * k * x` and `-k`. t479 leaves exactly three lines in its log file after two
compiles, which is what proves `rewrite` truncates per compile rather than per
harness run.

**Remaining risk** — the statement-position rule names two AST shapes
(`StmtItemASTNode.STMT`, `ProgramASTNode.DECLS` → `SequenceItemASTNode.ITEM`); a
future statement context built from a third shape would reject a legal `@log`
until added, which is a false error rather than a wrong answer. The compile-log
channel's chrome filter is a prefix list, so new unconditional compiler output
would land in every `@log` golden. And `@log` fires as the walk reaches it, so a
compile that later fails still emits the lines that ran before the failure —
intended, but it means log output is not evidence that a compile succeeded.
