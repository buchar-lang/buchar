<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-96 - Newcomer friction: the guard idiom, `range` step, `string` from `char`

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Kind:** feature-implementation. Owed: the BUCHAR feature-catalogue entries it
adds or changes (logical operators, `range`, conversions), and PASCALLI's or
BUBAS's if DG-1-96-A reaches them.

**Origin.** A downstream project (`buchar-feedback`, reports
`2026-11-13-pump-probe-and-guard-index-crash` and items 1-3 plus the notes of
`-usability-observations`). Each item is documented or deliberate and each
diagnostic is clear; together they cost the reporter one compile cycle each,
and the first one stops a program only at run time, only on data at the edge.
Each reproduces at `cdbc504ff` (Stable build).

## U1 - `i < n and s[i] == c` does not guard the index

```buchar
let s: string = "ab";
let k: int = 2;
if k < s.len and s[k] == 'x':
    print("never");
::
```

`runtime error: string index 2 out of range for a string of length 2`, exit 1,
at `-O 0` and `-O 2`. Documented: core `impl_emit_binary_op`
(`src/compiler/lowering/ops/lower_ops.cpp`) lowers both children before the
`and`/`nand` arm selects the result, and the essentials say "Both operands are
always evaluated". It is the commonest use of `and` in code written by people
and agents coming from Python, C or Fortran, and nothing warns. Downstream
workaround: a `char_at(s, i)` helper answering `chr(0)` outside the string, or
nested `if`s.

**Gate DG-1-96-A - what `and` and `or` evaluate.** Resolved 2026-11-15:
option 1, recorded in `docs/decisions/lowering.md`. Both engines' expression
walks defer the right operand, which the core arm lowers in its own block and
ARC frame.
1. **Short-circuit on scalar `bool` operands, chosen per language** (recommended):
   the core arm branches before lowering the right operand, behind a Tier-B
   parameter in each language's `lower.json`, so the language decides. BUCHAR
   on; PASCALLI on (Free Pascal's and Delphi's default); BUBAS's choice is its
   own (classic BASIC evaluates both). `nand` short-circuits as `not (a and
   b)`; `xor` cannot. Integer `and`/`or` stay bitwise and evaluate both. A
   program whose right operand has a side effect changes meaning, so every case
   pinning both-operand evaluation is found and changed under this gate's
   approval, never edited to pass, and the guides and essentials masters change
   with it. Classes K, plus the semantic pass if it must mark the operand as
   conditionally evaluated for ARC temporaries.
2. **A separate short-circuit spelling** (`and then` / `or else`): keeps every
   existing meaning; a grammar change (class G, terminal renumbering) and a
   spelling newcomers will not guess.
3. **A compile-time warning** when the right operand indexes with a variable
   the left operand bounds: needs a non-fatal diagnostic channel, which is the
   deferred `BUCLE/DIAG-SEVERITY`.
4. **Document only**: the idiom and its rewrite on the limits and pitfalls
   pages and in the *coming from Python, MATLAB, Fortran* page.

## U2 - `range` takes no step

```buchar
for k in range(5, -1, -1):
    print(k);
::
```

`error[B0056]: 'range' expects 1 or 2 arguments (an end, or a start and an
end), got 3` (`json_hooks.cpp`, the `range` arity check). Workaround: a
counting-down `while`. Sites: the arity and type check (class H), core
`impl_lower_for_range` (class K), and BUCHAR's wrapper in
`languages/buchar/lowering/src/lower_ops.cpp`, which records a range loop's
`lo >= 0` fact in `C.rangeLoops` for index-check elision (class L). **A
negative step invalidates that fact**, so the elision must be keyed to a step
known positive at compile time, or it removes a bounds check it no longer
proves.

Mechanical given DG-1-96-C: Python's meaning (end exclusive, descending for a
negative step, empty when the step points away from the end).

## U3 - a `string` cannot be initialised from a `char`

```buchar
let nl: string = chr(10);   # error[B0002]: cannot initialize 'string' from 'char'
```

A one-character string literal fills a `char`, so the reverse widening is
expected. Workaround: `"" + chr(10)`. Semantics has no general expected-type
channel, so the widening is applied at each typed position explicitly, and
every position a `string` is expected gets it or none does: declaration,
assignment, argument, return, collection element and record field (class H,
plus the lowering of a one-character string).

**Gate DG-1-96-C - the step and the widening rules.** Resolved 2026-11-15:
the recommended rules, recorded in `docs/languages/buchar/decisions.md`.
For `range`: a literal zero step is a compile-time refusal and a computed zero
step a runtime error (recommended), or both runtime errors; integer steps only
(recommended). For `char` to `string`: every typed position (recommended), or
declaration and assignment only.

## U4 - a grammar-shaped item: `at` as a name

`let at: int = ...` - `'at' is a keyword and cannot be used as a name.` `at` is
the index binder of `for x at i in xs`; it also breaks a member `r.at(...)` and
the `@slice[at = ...]` parameter name. The same holds for `show`, `variant`,
`unit` and `bigint`.

The report's other grammar-shaped item, a rank-only `dynarray` type, is
`BUCHAR/5-47` (DG-5-47-A, resolved 2026-11-15).

**Gate DG-1-96-B - change the grammar, or document.** Resolved 2026-11-15:
option 1, recorded in `docs/languages/buchar/decisions.md`.
1. **Document in this phase** (recommended): the reserved words that look like
   names, with the alternatives, on the pitfalls page. Contextual keywords are a
   parser-wide mechanism for every such word, and are their own phase, class G.
2. Admit `at` as a contextual keyword here (class G, terminal renumbering, every
   golden printing a raw token id moves).

## U5 - module search root from the command line

Not in this phase: `CLI/HELP-FIX-1` adds `-I`/`--module-path` to the cut CLIs,
because it edits the same templates and regenerates the same `tools` products.

## Documentation owed

`docs/languages/buchar/user/current_limits.md`, `diagnostics_and_pitfalls.md`
and `coming_from_python_matlab_fortran.md` state whatever this phase leaves as
it is; every changed guide statement is edited in its authoring master and
regenerated with `python tests/docs/render_snippet_docs.py`.

## Validation owed

Cases for each delivered item, success and refusal, at `-O 0` and `-O 2`,
under `parity`; `--deep` where BIR changes (U1, U2). A class-K change owes the
complete suites of all three languages, which its package runs. A
descending-`range` case indexing an array proves the bounds check survives.
