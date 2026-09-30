<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-18 - presentable PDE examples

Specification for BUCHAR/7-18, closed; its record is [buchar-7-18.md](buchar-7-18.md).
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, gates resolved with the maintainer on 2026-09-30.** The
examples are to be presented on the project's web pages - coloured source,
captured console, and the graphical results - so every config run must leave
behind something worth looking at. `DOCS/WEB-1` owns the site; this phase owns
only what the examples produce.

## What is asked

For `examples/buchar/pde/01`-`09`, every config run:

1. writes its own graphical output beside its console and solution files;
2. plots every numerical solution - an iterate or a time level - with markers
   and lines, and every exact solution as a coloured dashed line without
   markers;
3. for a nonlinear run, writes a film of the iterates, one figure holding the
   iterates as marked curves, and one figure of the error decrease and the
   observed speed of convergence;
4. prints the equation it solves with its boundary conditions, and the
   intermediate symbolic results the compiler derived for the matrices - the
   partial derivatives of the residual, the stencil weights, the manufactured
   solution's check - each with a one-line explanation;
5. prints a console transcript that is brief, aligned and readable, because it
   is reproduced on the web verbatim.

`10` and `11` carry no `configs/` and are out of scope; `11`'s transcript
carries a per-run URL and token and cannot be reproduced.

## Resolved gates

- **Where figures go: tracked, under `results/`.** The checker passes a third
  argument, `results/<config>`, and the program writes `<config>.<figure>.svg`
  and `<config>.film.html` from it. They are part of the example exactly as the
  console and solution files are, and the same byte-for-byte re-run contract
  applies.
- **Where the formatting lives: a new stdlib module, `io.text.format`.** `str`
  on a float is `%g` with no digit count, so an aligned table needs fixed,
  scientific and padded spellings. They are general, not PDE-specific.
- **Phase code.** The queued "fill-reducing ordering" entry that also said
  `7-18` is renumbered `7-19`.

## Constraints

- Plotting code stays in each `main.bu`: showing `io.plot` is part of what the
  examples teach, and a shared recipe module would need `-I` on every compile.
- A film honours `film_options`' budget; long runs keep a subsampled set of
  levels and say so.
- Every run stays inside the checker's 60 s budget.

## Validation

- `python tests/examples/check_examples.py --build dev --filter pde` twice, the
  second run leaving `git status` unchanged.
- The `io.text.format` cases `t1156`-`t1157` under
  `python tests/harness/test.py run buchar compile --strategy parity`.
- `python tests/docs/check_stdlib_provenance.py`,
  `python tests/docs/validate_agent_docs.py`, `git diff --check`.
