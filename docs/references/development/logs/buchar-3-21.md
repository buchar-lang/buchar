<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-21 - B0078 miscounts a replay whose result is undefined

**Commit:** `c7ab2fff` (2026-10-29)

A group binding now counts the outputs its `derive` header names, and an
output whose replay is `undefined` is refused under B0107 with that output
named. With `root_steps(f, x) -> (newton, halley)` simplifying `x - f / df`,
`expr {pn(g, y), ph(g, y)} = root_steps(g, y);` used to be refused with
*"this binding names 2 target(s) but the 'derive' produces 1"*; it now reports
*"'pn' is bound to output 'newton' of 'root_steps', which derives 'undefined'"*
at the target. No gate was needed: the entry fixed the expected behaviour, and
B0107 is the code that already reports compiling `undefined`.

## Cause

`runDerive` returned a recipe's outputs as one `Listing` term, and
`expandDeriveCallToTerms` split that listing back apart to count it. An
`Undefined` term is absorbing (DG-3-AC), and `makeListing` applies that rule to
its arguments, so a listing with one undefined output became a single
`Undefined` term. The split then saw one output.

The single-output sibling had the same root, with a different symptom:
`expr pn(g, y) = newton_step(g, y);` reached `astFromTerm`, which has no AST
for `Undefined`. `expandDeriveCall` returned no replacement and recorded no
diagnostic, so the call was left standing and ordinary semantics reported
*"unknown identifier 'newton_step'"* (B0063). This is a bug-fix phase, so it
was fixed here rather than queued.

## What changed

Class H only. No canonical JSON, generator input, lowering or runtime changed.

- `languages/buchar/sem/src/symbolic_pass.cpp`: the replay is
  `runDeriveOutputs`, which returns one term per `->` name. `runDerive` wraps
  it and still builds the listing, because a derive call inside a term is a
  term, and there the absorption is correct. `expandDeriveCallToTerms`, the
  one path that counts outputs, reads the vector directly.
- `expandExpressionGroup` refuses an undefined target under B0107. The message
  names the target, the output it is bound to, and the recipe.
  `expandDeriveCall` does the same for a single output, except inside another
  operator's operand. There the result is passed rather than compiled: it is
  left standing, so `@text` shows `undefined` and any other operator reports
  its own B0107. This is the rule an operator's own `undefined` result already
  follows.
- `docs/languages/buchar/authoring/errors/B0107_master.md`: the opening
  sentence names a `derive` output beside a symbolic operator. The page was
  re-rendered.

## Behaviour change

`@text(root_steps(g, y))` with two undefined outputs printed `undefined`
before, and is now refused with *"'root_steps' produces 2 expressions, so it
needs a group binding"*. The old output came from the collapse itself: the
same call with finite outputs was always refused that way. Both now take the
same path.

## Cases

- `t1362_derive_group_undefined_output_error`: the second output of a
  two-output recipe is undefined, so the refusal must count two and name
  `step` and `st`, not the first target.
- `t1363_derive_single_undefined_output_error`: the single-output form,
  previously B0063.
- `t1364_derive_undefined_output_inspect`: `@text` of an undefined
  single-output replay still prints `undefined` beside a finite one.

## Validation

- All three languages were regenerated, and the
  `build-llvm-mingw-release-dev` build has no warnings.
- `test.py run buchar compile --strategy parity --build dev`: 1796 passed,
  0 failed, including the three new cases. Their goldens were written through
  `test.py update --write-missing`, which enforces parity, and converted to LF.
- `check_diagnostic_codes.py`, `render_snippet_docs.py --check`,
  `validate_agent_docs.py` and `git diff --check` all pass.
- Nothing generated or submitted changed, so `bucle submit` was not needed.
- The Stable preset was not rebuilt. It compiles the same handwritten source
  file.

## Remaining risk

- When several outputs are undefined, only the first target is reported. This
  matches the existing non-finite-value check beside it.
