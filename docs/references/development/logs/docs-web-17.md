<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-17 - linear systems solved while compiling, in the examples and the book

**Commit:** `c9955035` (2026-11-11)

**Kind:** other-maintenance

**Features:** none

The published *Symbolic computation* examples and *BUCHAR by Example* showed
`@solve` only on one variable and on 2x2 systems. A new symbolic example now
solves two resistor networks while compiling, one with 26 unknowns, and a new
book page in chapter 13 solves a linear system with `@solve`. No gate was
needed: DG-INSTALL-1-H already ships one page per published example and every
generated book page, so the shipped set grew without amending it.

## What was added

- **`examples/buchar/symbolic/09_resistor_networks`.** Two circuits written
  as one equation per resistor and one per node. A Wheatstone bridge with every
  resistance a symbol has seven unknowns. `@part`, `@factor` and
  `@coefficient` present the detector current as
  `u (r1 r4 - r2 r3) / -(r5 a + b)`, and the substitution `r4 = r2 r3 / r1`
  folds it to 0. That numerator is the balance condition. An R-2R ladder of
  eight sections has 26 unknowns, of which 25 form one coupled block. Its answer
  is `u / 2^k` exactly, and it initialises a run-time `array`. At run time the
  derived bridge formula is compared with nodal analysis; the two differ by at
  most 2.1e-17 A. Every node of the ladder balances its currents exactly. Two
  figures: the ladder's node voltages on a log axis, and the detector current as
  `r4` sweeps through the balance. The example compiles and runs in about 4 s.
- **Its page**, from
  `docs/languages/buchar/authoring/examples/symbolic/09_resistor_networks_master.md`,
  with both circuits drawn, the numbers to check, and the limit stated: the
  same ladder with every resistance a symbol is refused, because its 25 coupled
  unknowns exceed the work budget (measured on Dev).
- **Book page `13_linear_systems/04_solve_while_compiling`.** It solves the
  3x3 system of page 01 with `@solve` into an `array`, then with one
  right-hand side left as a symbol, giving a formula that is evaluated at run
  time. Cases `rbe_13_solve_while_compiling` and its activity. Page 01 links
  to it.
- **Wiring.** Both pages are in `tests/docs/shipped_docs.py`, and their eight
  install paths are in `tests/packaging/image_baseline_buchar.txt`. The
  examples README lists the example. The *Symbolic computation* bundle summary
  in `tests/docs/render_html_docs.py` now names linear systems.

## Validation

`check_examples.py --build dev` wrote the example's results, and the same run
over every example passed. The two book cases pass parity on Dev and on Stable;
their goldens were written by `test.py update` under parity and converted to
LF. Both figures were rendered and inspected. `render_snippet_docs.py --check`,
`check_doc_closure.py` (262 pages), `check_shipped_commands.py`,
`render_html_docs.py --check` (529 BUCHAR pages) and its `--self-test`,
`check_license_headers.py` and `check_reproducible_paths.py --tracked` pass.

Two checks fail, and neither failure comes from this phase.
`scan_doc_constructs.py` refuses a raw `<grammar>` in
`docs/howto/learn_grammars_with_bglab.md`, which this phase did not touch.
`validate_agent_docs.py` stops at DT5: the `DOCS/UPDATE-43` log still reads
`pending` now that its commit exists. Recording that hash is the maintainer's
step on integration.

## Remaining risk

- **The export was not previewed.** `web_export.py` was not run, so the
  published layout of the two pages is proven only by `render_html_docs.py`.
- **The image baseline was edited by hand**, as tooling sheet 4 allows for an
  added example. It has not been compared with a staged image.
