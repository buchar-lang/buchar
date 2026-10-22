<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-20 - the examples call an `expr` that applies `sin` to its formal

**Commit:** `9aee611c` (2026-10-22)

Seven examples told the reader that an `expr` applying a function to its
formal cannot run: `expr g(x) = sin(x); print(g(0.5));` "is refused". It is
not, and has not been since BUCHAR/3-16 typed and expanded the math builtins
on an `expr`'s actuals: it prints `0.479426`. The rule also shaped four of the
programs, which worked around a restriction that no longer exists. Every
statement of it is corrected, and where it shaped a program, the program now
uses the capability.

## Scope

The queue entry named three examples. A sweep for every phrasing of the rule
found seven, in four of which the rule was a design reason rather than a
remark. Three options were put to the maintainer: correct the prose only;
correct it and use the capability where the rule shaped a program; or the
same, but leave `07` solving polynomials only. The maintainer chose the
second.

| Example | What it said | What changed |
| --- | --- | --- |
| `symbolic/01_differentiate` | "A CONSTRAINT WORTH KNOWING": `print(g(0.5))` is refused | prose; `@init` stays, now as the example's own choice |
| `symbolic/02_taylor_series` | runs "because a polynomial applies no function to its formal" | prose |
| `symbolic/04_solve_and_substitute` | `sqrt` runs because its argument is "not a bare formal" | prose |
| `symbolic/05_integrate` | the integrands "cannot be called", so `@init` samples them | the four integrands are `expr`s written once, used by `@integrate`, `@canonical` and the run-time samples |
| `symbolic/07_newton_raphson_symbolic` | "why every equation here is a polynomial"; two printed lines | solves `cos(x) = x` with `@d`'s `-sin(x) - 1`, as a fourth row |
| `symbolic/08_quadrature_compare_symbolic` | `exp_integrand` "restates the body" | `exp_integrand` calls `g_exp` |
| `pde/07_fdm_nonlinear_wave` | an `expr` holding `sin` "does not become a float" | `standing` calls the module's `standing_wave` |

The four authoring masters that repeated the rule (`01`, `02`, `07`, `08`)
were corrected with their programs, and the seven example pages regenerated.

## What the programs now compute

- `07`: the fourth row, `cos(x) - x` from 1.0, reaches `0.739085133215161` in
  5 steps with residual and error `0.00e+00` against `0.7390851332151607` -
  the five steps `math/01` takes with its hand-written derivative. The
  console's `# Output:` block and the commentary under it ("All four errors
  are 0") were updated to match; the two figures use only the cubic and did
  not change.
- `05`, `08`, `pde/07`: every result file reproduced byte for byte, figures
  included. The run-time calls compute exactly what the `@init` tables and the
  restated formulas did, so nothing a reader sees moved but the prose.

## Validation

`tests/examples/check_examples.py --build dev` over the eight symbolic examples
and `pde/07`: all compile and run. The only result file it changed beyond
`07`'s console was `pde/07`'s `config_003_strongly_nonlinear.solution.txt`,
whose last boundary value flips between `2.32826390431e-16` and
`2.32826390437e-16` from one recording to the next - it did so on the three
recordings before this phase, with no change to the example - so it was
restored and is recorded as its own open entry. `render_snippet_docs.py`
regenerated the seven pages and `--check` passes; `validate_agent_docs.py`
passes apart from the 3-19 log's `pending` commit, which is the maintainer's
recording step on `integration`; `git diff --check` is clean. No compiler,
grammar, JSON or generator input changed, so no build, harness run,
regeneration or submission was needed.

## Remaining risk

- `pde/07`'s `config_003` boundary value is not reproducible across machines,
  so the next recording will flip it again until that entry is fixed.
