<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/SYNERR-8 - a keyword naming a parameter

**Commit:** `43a906d2` (2026-10-15)

`def f(record: int)` now reads `'record' is a keyword and cannot be used as a
name.`, where it read `Expected ')', got 'record'`, and a later parameter,
`def f(a: int, unit: int)`, no longer reads `Expected <def_param_head>`. Core
and language-neutral, with byte-identical output from the dynamic and the
generated parser. Split from `BUCLE/SYNERR-7`.

## Two causes, not one

The entry named `ref`/`own`, wanted beside the parameter name, which SYNERR-6
read as constructs that could start there. That silenced the later parameter.
The first parameter had a second cause: the list may be empty, so the parser
fell back to its empty alternative, and SYNERR-6 dropped every want at an
epsilon, including the name, leaving only `')'`.

## DG-SYNERR-8-A - a word a name follows is derived from the grammar

The maintainer chose the derived rule over a role declared in the grammar and
over no change; the option analysis is in `docs/visions.md`.

- A wanted keyword says nothing when the element after it can begin only with
  an identifier and never be empty: `syntax::terminal_leads_name`, in the shared
  FIRST-table solver both parsers already use. A predict pair carries the same
  answer for every terminal that begins its branch with the token
  (`PredictBranch::leadsName`).
- An empty alternative keeps a name it passed over when that name was all it
  wanted. When a literal or a construct-starting keyword was also wanted, the
  name goes with them, as before.

The first draft kept the name unconditionally. PASCALLI frontend
`proc_call_missing_parentheses` (`P( end`) then reported `end` as a misused
name: the argument list may be empty, and its identifier want came from an
expression position. The condition above restores it.

## What changed

- `predict_dispatch.hpp/.cpp`: `terminal_leads_name`, and per-token
  `leadsName` on each predict branch.
- `code_parser.cpp/.hpp`: the dynamic parser passes the flag at a terminal
  mismatch and for each predict pair; `forgetKeywordWants` keeps a pure name
  want.
- `parser_ir.hpp/.cpp`, `emit_parser_rules.cpp`: the generated node tables gain
  a `leadsName` column and a `predLead` per-pair array (emitted only where a
  flag is set: three predict forks in BUCHAR, two in PASCALLI, one in BUBAS).
- `scaffold_class.tpl`, `scaffold_methods.tpl`: the same rule in the generated
  parser scaffold; `rememberMismatch` takes the flag.

## Cases

- `t1331_keyword_as_parameter_name` - `def f(record: int)`.
- `t1332_keyword_as_later_parameter_name` - `def f(a: int, unit: int)`.

## Generated files regenerated

`bucle gen` and `bucle submit --what all` for BUCHAR, PASCALLI and BUBAS: the
parser products of all three (scaffold header and source, every rule TU)
changed; nothing else.

## Validated

- Dev and Stable release presets build without warnings.
- `test.py run <lang> <compile|frontend> --strategy parity`, all six suites,
  on both trees: BUCHAR compile 1486, BUCHAR frontend 201, PASCALLI compile
  272, PASCALLI frontend 80, BUBAS compile 147, BUBAS frontend 30 - every case
  passed, hardcoded and dynamic. No existing golden moved.
- The two new goldens were written through the parity-gated `test.py update`.
- `test.py idempotence` for BUCHAR, PASCALLI and BUBAS, Dev and Stable: OK.
- `validate_agent_docs.py`: OK; `git diff --check`: clean.

## Remaining risk

- `var`, `let`, `def` and `type` are words a name follows by the same
  derivation. They change a message only where nothing else that starts a
  statement is wanted beside them; no golden in the six suites is such a
  position, so the effect there is unmeasured.
- Wants accumulate per token across several optionals. An empty alternative
  that wanted a value drops a name an earlier one kept, which errs towards the
  ordinary message.
