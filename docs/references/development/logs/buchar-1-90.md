<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-90 - a bare function name is the function

**Commit:** `ec4265be` (2026-11-06)

`pair[1]` with `def pair() -> array[int, 2]` is now refused as
`error[B0067]: 'pair' is a function and cannot be indexed - call it to index
its result`, where it compiled and printed an empty field. DG-1-90-A widened
the phase from the subscript to the cause: a BUCHAR identifier bound to a
function, other than a callee, now has the function's type, so every value
consumer refuses a function by the rule it applies to any type it does not
take. Indexing a qualified call's result, `m.pair()[0]`, which lowered to
nothing, now reads the element.

## Cause and blast radius

The entry blamed core `resolve_array_access_type`, which BUCHAR never calls.
The type came from core `set_type_and_category_from_symbol`, which types a
Function symbol as its result - right for a PASCALLI bare-name call, wrong for
BUCHAR, where a call is `f()`. `hook_buchar_resolve_subscript_type` then read
`pair[1]` as an element of `pair()`, and lowering found no array to index.
Measured on Dev before the change, hardcoded and dynamic alike, at `-O 0` and
`-O 2`; Stable, built from the same baseline, agreed wherever it was run:

| Form | Before |
| --- | --- |
| `pair[1]`, `word[1]`; any result kind, a function taking arguments | empty field |
| `note[0]`, a function with no result | empty field |
| `f[1]`, a variable holding a function | empty field |
| `g[1]`, a parameter holding a function | IR verification failed |
| `selfref[0]` inside `selfref`'s own body | read the stack (printed 7) |
| `pair[1] = 3` | B0049 "assignment to field of immutable binding" |
| `m.pair[1]`, a qualified export | refused, uncoded "not indexable" |
| `k + 1`, `k == 41`, `print(k)`, `if ready:` | IR verification failed |
| `word + "!"` | run-time "out of memory in 'string.concat'" |
| `m.pair()[0]`, `m.word()[2]`, every result kind | empty field; `let v: int = m.pair()[1]` bound 0 |

The last row is a lowering defect of its own: `buchar_lower_subscript_impl`
typed the object through its symbol, and a qualified call's MemberExpr carries
its callee's symbol, so the function type matched no arm. It was found by this
phase's passing case, and the maintainer chose to fix it here.

## Decision gate

**DG-1-90-A - how far the fix reaches.** Options: the subscript alone with a
separate phase for the rest; retype the name; a refusal at each consumer.
Resolved: retype the name (B). The analysis is in
`docs/languages/buchar/design_visions_and_plans.md`.

## What changed

Class H (semantics), with one lowering fix.

- `languages/buchar/sem/src/json_hooks.cpp`:
  `hook_buchar_type_function_name_as_value` gives a non-callee identifier
  bound to a Function or Procedure symbol that symbol's type; the qualified
  export path in `hook_buchar_resolve_member_expr_type` does the same for an
  uncalled `alias.f`, and refuses `alias.f[i]` as B0067.
  `buchar_subscript_object_is_function` and `buchar_reject_function_subscript`
  refuse a subscript of a function name or of any function-typed object - a
  variable, a parameter, a list element - at the object, before the kind arms;
  the assignment-target validator returns for such a target, so a write is
  reported once. Named forms share `buchar_function_subscript_message`.
- `languages/buchar/sem/buchar_sem.json`: the hook runs in
  `identifier_type_from_symbol` right after the core typing step; declared in
  `json_hooks.hpp`. `bucle gen --language buchar` and `bucle submit` moved
  `languages/buchar/sem/src/passes.cpp` and `package.cpp` by that one step.
- `languages/buchar/lowering/src/lower_ops.cpp`: `buchar_lower_subscript_impl`
  skips the symbol's type when the object is a qualified call
  (`bracket_kind == "()"`) and reads its resolved type, as `f()` already did.

No core, generator or runtime source changed.

## Cases

All three passed parity before their goldens were written.

- `t1383_function_subscript_errors`: B0067 for a bare name over `array`,
  `string`, `list` and `assoc` results, a function taking arguments, one with
  no result, inside its own body, a variable and a parameter holding a
  function, an element of a list of functions, and a write.
- `t1384_function_call_subscript` (heap-balanced): the call form of each, for
  `array`, `string`, `string[N]`, `list`, `dynarray` and `assoc` results,
  through a declared function, one taking arguments, a variable, a parameter,
  and a qualified module export, including a `let` bound from `m.pair()[1]`.
- `t1385_function_name_value_errors`: B0015 for an operator and a comparison
  on a bare and a qualified name, B0057 for `print`, B0002 for an initializer,
  and B0067 for a qualified export's subscript.

One existing golden moved, audited: `t1323_variant_parameter_boxes_argument`'s
`expected.sem.txt`, one line - the initializer of `let sink: Sink = describe`
from `void` to `def(variant) -> void`, the type of the binding it
initialises. Its BIR, LLVM IR and stdout did not move. No other golden in the
corpus moved.

## Documentation

- `docs/languages/buchar/authoring/errors/B0067_master.md`: *Why* names the
  function form; `B0067.md` regenerated with `render_snippet_docs.py`, the only
  page that moved.
- `docs/languages/buchar/implementation_constraints.md`: a function's name has
  the function's type, and a qualified call carries the callee's symbol.
- `docs/languages/buchar/design_visions_and_plans.md`: DG-1-90-A.
- `docs/todo.md`: the entry removed; a new entry records that an `if`
  condition is not type-checked (`BUCHAR/CODE-UNASSIGNED-D`).

## Validation

Dev regenerated for all three languages and built before the first Dev build;
Dev and Stable warning-free after the change.

- BUCHAR compile `--strategy parity --deep --build dev`: 1815 passed and 1
  failed, `t1323` on `expected.sem.txt` alone, the audited line above. After
  its update, on the final binary: 1817 passed, 0 failed.
- `test.py diagnose --build dev`: PASCALLI frontend 85, PASCALLI compile 321,
  BUBAS frontend 32, BUBAS compile 150, BUCHAR frontend 203 and BUCHAR compile
  1817, all passed. A first `diagnose` failed 7 PASCALLI cases from
  `PASCALLI/SEM-FIX-2`, hardcoded only: the phase-start regeneration had used
  a `bucle.exe` predating that merge's generator change. Regenerated with the
  current binary, all 321 passed; nothing of this phase was involved.
- `test.py idempotence --build dev` for PASCALLI, BUBAS and BUCHAR, and for
  BUCHAR on Stable: OK.
- BUCHAR compile `--strategy parity --build stable`: 1817 passed.
- `check_diagnostic_codes.py`, `check_license_headers.py`,
  `validate_agent_docs.py` and `git diff --check`: OK.
- The probes behind the table, by hand under the JIT, hardcoded and dynamic at
  `-O 0` and `-O 2`; the call forms under `--heaptrc`, balanced.

## Remaining risk

- **An `if` condition is not type-checked.** `if n:` over an `int` takes the
  branch; over a `float`, a `string` or a function the condition still reaches
  LLVM verification. Whether `int` is accepted is a language decision, so it is
  its own entry, not part of DG-1-90-A.
- **The compensating sites remain.** The `:=` refusal (B0013), the typed
  initializer and the assignment check still read a function symbol's declared
  type for themselves; with the name retyped they are redundant but agree, and
  were left as they are.
- **The other consumers' error pages were not revised.** B0015, B0057 and
  B0002 now also report a function, which their pages do not mention; each
  message names the function type, so none is misleading.
