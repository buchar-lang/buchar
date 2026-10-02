<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-46 - an alias-qualified call as a whole value is typed `function`

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: implemented.** No gate was reached: the cause was a misclassified
call in four existing checks, and the fix changes no contract. The log is
`docs/references/development/logs/buchar-1-46.md`.

## What fails

A function reached through an import alias, `g.twice(x)` after
`import m1 as g;`, has the wrong type when the call is the whole right-hand
side of a binding or an assignment. It is typed `function` instead of the
function's result type:

```buchar
# m1.bu
module m1;

def twice(x: float) -> float:
    return 2. * x;
::
```

```buchar
# main.bu
import m1 as g;

let a: float = g.twice(1.);
# error: type mismatch: cannot initialize 'float' from 'function'
```

`DOCS/EXAMPLES-2` first recorded this as its defect 6. It described the
failure as limited to a nested top-level block, and said the same call worked
inside a `def`. Both statements are wrong, and the measurements below
supersede them.

## Measured

On the Dev tree built from `35302e10`, hardcoded mode (`buchar run`), on
2026-10-02:

| Form | Result |
| --- | --- |
| `let a: float = g.twice(1.);` at top level | refused, `'float' from 'function'` |
| the same, inside a top-level `for` | refused, the same |
| the same, inside a `def` | refused, the same |
| `let a: float = (g.twice(1.));` | refused, the same |
| `let a := g.twice(1.);` | refused: `'' is a function and cannot be used as a plain value` |
| `a = g.twice(1.);` with `var a: float`, top level or in a `def` | refused, `'float' from 'function'` |
| `let a: float = 1. + g.twice(1.);` | accepted, `3` |
| `print(g.twice(1.));`, top level or in an `if` | accepted, `2` |
| `return g.twice(3.);` in a `def` | accepted, `6` |
| `twice(2.)` after an unaliased `import m1;`, in a `for` | accepted, `4` |

The pattern is the alias-qualified call standing alone as the value of a
declaration or assignment. Used as an operand, an argument, or a `return`
value, the same call is typed correctly. In the `:=` diagnostic the function's
name is empty.

## Not measured

- **Dynamic mode.** `bucle run --mode dynamic` needs a syntax file and a
  language manifest, which the harness supplies. The parity run settles it.
- **The Stable tree**, and member access other than a call.
- **The cause.** Neither the AST shape of a parenthesised aliased call nor the
  semantic hook that types a declaration's initializer has been read.

## Where it is worked around

`examples/buchar/physics/09_mars_climate_orbiter/main.bu` imports `navigation`
and `sm_forces` unaliased for this reason. Once this phase lands, that example
may alias them; it is not obliged to.

## Done when

- Every refused row above is accepted with the value its accepted neighbours
  print, and the `:=` form infers the call's result type.
- A compile case covers the binding forms: `let` typed and inferred, an
  assignment, at top level, nested at top level, and in a `def`. Its golden is
  accepted under parity.
- The complete BUCHAR compile suite passes under parity on Dev.
