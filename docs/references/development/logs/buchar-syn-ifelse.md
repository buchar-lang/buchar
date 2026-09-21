<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/SYN-IFELSE - compact `if … else … ::` (implicit then-block close)

**Commit:** `145af86f` (2026-07-27)

Grammar-only change to `<if_stmt>` in
`languages/buchar/grammar/modules/buchar_statements.bgsyn`. The `::` that used to
close the then-block before `else` is gone; the whole construct is closed by a
single trailing `::`:

```buchar
if cond:
    then-body
else:
    else-body
::
```

Same mechanism the match arms already use: `'else'` cannot start a `<stmt>`, so
`<stmt_list>` terminates naturally in front of it (`<block_tail>` / `<after_simple>`
fall back to their `empty` alternative), exactly as they already did in front of
`'::'`. The rule became `'if' <expr> ':' <stmt_list> {…} [ 'else' ':' <stmt_list> {…} ] '::'`
— the `'::'` moved out of both arms to the end of the rule. Dangling-else stays
unambiguous because every `if` still owns exactly one `::`.

**AST unchanged:** the assembler snippets are byte-identical, so an `if`/`if-else`
still produces `IfASTNode(COND, THEN_BODY, ELSE_BODY)`; sem and lowering are
untouched.

**Panic-recovery stop token.** `'else'` is now a *branch boundary*, so it was added
to the SYNERR-3 sync set: `recover(';', '::') → recover(';', '::', 'else')` on
`<stmt_seq>`. Without it, `skipToSync` would consume the `else` while skipping to
the next `;` and silently append the whole else arm to the then body (with
`ELSE_BODY` left null) — a recovered parse with a *wrong tree*. Stopping before
`else` hands it back to `<if_stmt>`, which resumes with the else clause. In a body
that has no else arm (def/while/for/with) the list simply ends and the enclosing
rule reports the stray `else`. Recovery cannot loop on it: an `else` passes no
`cut`, so `<stmt_seq_body>`'s plain `predict` soft-fails and ends the list instead
of re-entering recovery — the same property `'::'` already relies on. Bonus: match
arms inside a recovering statement list gain the same protection at their
`case`/`else` boundary. No token renumbering (both terminals are registered earlier,
in `<if_stmt>`).

**Side effect — token ids renumbered.** Terminal ids follow first-appearance order
in the grammar, and `'else'` now precedes `'::'` inside `<if_stmt>`:
`TK_ELSE 2072 → 2071`, `TK_COLON_COLON 2071 → 2072`. Five expected-error goldens
embed the literal id (t195, t196, t214, t219, t220) and were updated.

- **Files changed** — `languages/buchar/grammar/modules/buchar_statements.bgsyn`
  (`<if_stmt>` and the `<stmt_seq>` recover set);
  tests `t430`, `t432`, `t434`, `t435` (`main.bu`, dropped the pre-`else` `::`),
  `t432/expected.error.txt` (line 9 → 8), `t195/t196/t214/t219/t220`
  `expected.error.txt` (`id=2071` → `id=2072`);
  `docs/languages/buchar/language_contract.md` §5 (the `:: else:` snippet).
  `docs/languages/buchar/overview/language_ai_guide.md` already documented the new
  form.
- **Generated files regenerated** — `bucle gen --language buchar` +
  `bucle submit --language buchar --what all`: `parser/src/rules/buchar_statements.cpp`,
  `parser/src/rules/buchar_declarations.cpp`, `lexer/.../buchar_tokens.hpp`.
- **Validated** — dev and stable presets build clean; full BUCHAR harness
  (dynamic == hardcoded) green on both, 417 cases; regen idempotent and
  `out/generated` == `languages/` for the three regenerated files; PASCALLI sem
  and BUBAS compile green (zero churn). Emitted sync table checked directly:
  `g_sync_stmt_seq_0[] = {2078 ';', 2072 '::', 2071 'else'}`. Playground probes
  (`local/playground/buchar/if_else_compact/`): nested if/else-in-else dangling-else
  resolves correctly in both modes; the old `:: else:` form is now a localized parse
  error; a hard-failing then-statement with no `;` before the `else` now reports
  `Expected <stmt_list>, got 'else'. While matching rule: if_stmt` — i.e. `else` was
  handed back to `<if_stmt>` instead of being swallowed by the skip (the old build
  consumed it and merged the arms), and recovery terminates.
- **Remaining risk** — when panic-mode discards the *only* statement of a then body,
  the now-empty `<stmt_list>` produces one extra cascade diagnostic
  (`Expected <stmt_list>, got 'else'`) where the old set reported a single error and
  silently mis-parsed. Diagnostic quality only; accepted language unchanged.
- **Unrelated drift fixed in passing — BUBAS frontend goldens.** `test.py bubas
  frontend` was failing on numeric attribute formatting (`value=120.000000` expected
  vs `value=120` emitted). Root cause is `ff500428`, which switched the generated
  `getterStr` for `double` fields from `std::to_string` (`%.6f`) to `std::to_chars`
  (shortest IEEE 754 round-trip) in `src/gen/templates/ast/field_descriptor_double.tpl`
  and regenerated all three languages — but never refreshed the BUBAS parse goldens.
  The emitted form is the intended one (`0.500000 → 0.5`, now matching the sibling
  `text` field), so the goldens were stale, not the code. Refreshed with
  `tests/bubas/harness/update_golden.py`: 15 `expected.ast.txt` files, 285 changed
  lines, **all** of them `value=` attributes and nothing else; the 15
  `expected.tokens.txt` were rewritten byte-identical. `bubas frontend` and
  `bubas compile` now green.
- **Same drift fixed in PASCALLI** — `test.py pascalli frontend --update --force`:
  15 `expected.ast.txt`, 48 changed lines, again **all** `value=` attributes and
  nothing else. No error-case golden (`expected.diagnostics.txt` / `.got.txt` /
  `.loc.txt`) changed and no file was added or removed — worth checking, because the
  PASCALLI updater deletes `.got.txt`/`.loc.txt` under `--force` when the extractor
  finds nothing. Negative values round-trip correctly (`-1.000000 → -1`).
  `pascalli frontend` now green; `pascalli sem` was and stays green.
- **Still stale, deliberately untouched** — `tests/bubas/legacy/flat/golden/*.txt`
  carry the same `%.6f` format but are referenced by no harness. Every active golden
  in `tests/` is now consistent with `std::to_chars`.
