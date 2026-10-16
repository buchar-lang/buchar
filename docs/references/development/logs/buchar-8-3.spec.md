<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/8-3 - diagnostic wording: ASCII, and the messages that mislead

Specification for one phase. Authoring rules:
`docs/references/development/work_tracking_contract.md`.

**Status: delivered.** The record is [buchar-8-3.md](buchar-8-3.md); DG-8-3-A
was resolved A1 and is recorded in `design_visions_and_plans.md`.

Recorded 2026-10-16. Found by `DOCS/WEB-15`, whose writers read every coded
message beside a program written to trigger it. A message is now quoted
verbatim by its error page, so a message that misleads now misleads in the
documentation too. Text only: no rule, code, caret or position changes.

## 1. Every diagnostic literal is ASCII

A non-ASCII byte in a message reaches its golden as mojibake (`—` becomes
`â€”`), and `render_snippet_docs.py` refuses to quote one on an error page.
`DOCS/WEB-15` fixed B0030's arrow. Twenty literals remain, all em dashes,
found by scanning the string literals of `languages/buchar/sem/src/*.cpp`:

- `json_hooks.cpp` - bare `dynarray[T]` and `view[T]` (B0034); the view
  source, rank and all-fixed messages (B0042); two string-slice messages
  (B0043); `.resize` arity; one array-literal message.
- `block_integrity_pass.cpp` - the eight "unterminated '...' block" messages.
- `module_resolution_pass.cpp:674` - a module global whose type cannot cross
  modules (B0022).
- `symbolic_ops.cpp:140`.

Write `-` (or reword), regenerate each golden that held one with `--force`,
and finish with no hit from
`grep -rlP '[^\x00-\x7F]' tests/buchar/cases/compile/*/expected*.txt`. A checker that fails on a non-ASCII diagnostic literal would keep it
so; `check_diagnostic_codes.py` already reads these sources.

## 2. Messages that mislead

| Code | Message, or its part | Defect |
| --- | --- | --- |
| B0101 | `@load` with a wrong extension: "'@load' writes a saved expression ... '@load' truncates the file it writes" | `@load` reuses `@save`'s check with `who = "load"`; both claims are false for it |
| B0014 | an `enum` called as `color(1)`: "type alias 'color' is not a constructor" | an enum is not an alias, and has no underlying type to write |
| B0017 | "convert one to the other's storage first" | no such conversion exists: `matrix[...](s)` is refused, `sparsematrix[...](m)` is B0037 |
| B0028 | "use it inside a 'using' block that selects one of them" | impossible where it fires - a `def` signature or record field is top-level only |
| B0042 | a rank-2 `dynarray` source named `'matrix[int, 3, 4]'` | names a type the user did not write |
| B0024, B0109, the `^` exponent check | "quantity [quantity[second]] is not allowed" | `dimStr` already spells `quantity[...]`; the message wraps it again |
| B0092, and others in `symbolic_pass.cpp` | "the Symbolic VM cannot expand it" | an internal name; say "the compiler" |
| B0096 (form in `ai173_log`) | "'IdentifierASTNode' is not available at compile time" | an AST class name; `nodeTypeName` is not a user word |
| B0105 | `@limit` after L'Hopital: "the denominator vanishes ... and the numerator does not" | describes the differentiated quotient, not the user's expression |
| B0060 | "for-in range is not iterable" | "range" reads as `range(...)`; it means the loop's source |
| B0035 | "'bool' has no zero to leave unstored" | odd for `bool`; say the element type must be numeric |
| B0018, B0022, B0036, B0048 | "not implemented yet", "a future feature" | a promise in a message; see DG-8-3-A |

Internal errors ("internal error: the Symbolic VM ...") are compiler defects
reaching a user and keep their wording.

## Gate

- **DG-8-3-A - what a message says about the future.** (A1) neutral present
  tense - "matrix power is not supported; write the repeated product",
  "only 'csr' is available" (recommended: a message describes this compiler,
  as the guides do under LA7, and a promise in it outlives the plan); (A2)
  keep "not yet" where the language contract names the feature as planned.

## Constraints

- Class H (`json_hooks.cpp`). Wide: it moves goldens it did not add, every
  one quoting a reworded message - so it is a package's one wide member.
- **An error page explains some messages in its prose**, which the renderer
  cannot see: B0022, B0060 and B0105 describe the wording this phase changes,
  and B0017, B0028, B0042 quote it. Re-render, then re-read the page of every
  code whose message changed. `render_snippet_docs.py --check` catches only
  the quoted block.
- The editor fixtures `tests/editors/check_buchar_vim.vim` and
  `check_buchar_emacs.el` carry `error[B...]` lines; none quoted a message
  listed here on 2026-10-16, but check them against every reworded message.
