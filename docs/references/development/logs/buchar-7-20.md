<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-20 - presentable examples outside `pde/`: narrated console, figures, configs

**Commit:** `207aa44a` (2026-09-30)

`examples/buchar/basic/`, `data/`, `math/`, `physics/` and `symbolic/` - 34
examples - now meet the `BUCHAR/7-18` presentation standard for the *Examples*
section of the BUCHAR web pages: an aligned console that says what is computed
and what checks it, figures of accuracy, error and convergence, and `configs/`
where a run-time parameter is the subject. Specification:
[buchar-7-20.md](../../phases/buchar-7-20.md).

## Resolved gates (maintainer, 2026-09-30)

- **An example without configs gains a checker present run**, rather than a
  comment-only config per example or an opt-in marker: `main.exe results/main`
  from its own directory, console kept as `results/main.console.txt`, figures
  as `results/main.<figure>.svg`.
- **The present run covers the BUCHAR corpus only**, the one the web shows and
  the install image ships; PASCALLI and BUBAS examples keep their no-argument
  run. `pde/11` opts out through `unpresented.txt`, whose reason the checker
  prints; `pde/10` takes the prefix, so its film is `results/main.heat.html`.
- **Textual `basic/` examples: figures wherever possible**, inside what each
  already teaches. `01_hello` stays one line, the smallest program.
- **Configs where natural**: `basic/03` (accuracy), `math/01` (start points, a
  deliberately wrong slope), `math/03` (n = 5, 50, 500), `math/04` (grid and
  jump factor), `physics/04`, `06`, `08` (launch, circuit, beam).

## What was built

- `tests/examples/check_examples.py`: the present run; a third marker,
  `unpresented.txt`; and a rule for every run inside the example tree - present
  or config - that fails it when a file appears outside `results/`. The rule
  caught `data/05` writing six figures beside `main.bu` and `pde/10` writing
  `heat.html`.
- 34 `main.bu` rewritten to one console layout (title and rule, titled
  sections, `io.text.format` tables, one line of explanation per result, a
  `Files` section only when a prefix is given) and plotting code kept in each
  file. `physics/` prints what the type checker reduced a product to through
  `.dim`/`.baseunit`; `symbolic/` prints each derivation through `@text` and
  checks it at run time. `data/` keeps the files it demonstrates under
  `results/main.*`, `.bud` included (largest 6.1 KB).
- 219 new tracked files: in the five directories 22 configs and 194 results
  (110 SVG, 3 HTML, 1 PDF, 4 `.bud`, 76 consoles, solution files and text
  tables); `pde/10`'s console and film; `pde/11/unpresented.txt`. `tests/packaging/image_baseline.txt`'s examples block is regenerated
  from `install_set.py --list --component examples` rather than by hand.
- `examples/buchar/README.md` describes the `results/` layout and, per
  section, what the figures show.

## Corrections the figures forced

- `math/03` claimed the residual stays at the rounding floor; at n = 500
  `relresidual` is 4.4e-12 against an error of 1.7e-13, and only the backward
  error stays near 5e-17.
- `symbolic/08`'s header had the sign of the Simpson term wrong:
  `S - I = +(h^4/180) [f'''(1) - f'''(0)] + O(h^6)`.
- `symbolic/03`-`05`'s `# Output:` blocks predated exact-rational rendering.
- `data/03` said a 17-digit text log takes four times the space of the binary
  stream; for 60-byte records it does not.
- `physics/05` moved to Standish J2000 axes, NASA fact-sheet periods and IAU
  2009 mass ratios (checked, Neptune corrected to 19412.26) and eight planets.

## Findings - open, not queued

Each has a reducer under `local/playground/buchar/<category>_probe/`.

1. **`float ^ int` with a non-constant or negative `int` exponent fails IR
   verification** (`call double @bucle_math_pow(double, i64)`), an SG1 defect:
   `2. ^ n` with `let n: int`, and `2. ^ (-52)`.
2. **A module-alias call as a declaration initializer is typed `function`**:
   `let x: float = summary.stddev(r);` is refused; as an operand or argument it
   works.
3. **`or` evaluates both operands.** `(xs.len == 0) or (xs[xs.len - 1] > 0)`
   traps on an empty list. The guide does not say which is intended.
4. **`.baseunit` and `.unit` ignore `show`/`rebase`** while `.basemag` and
   `print` follow it: `kilogram` beside 5000 [gram].
5. **`fmt_sci` is not correctly rounded at 15-16 digits** - `fmt_sci(1/3, 16)`
   ends `...32`, not `...31` - against its own header's claim.
6. **A named listing cannot initialise an array**
   (`expr row = {1., 2., 3.}; var a: array[float, 3] = row;`), and
   `list[vector[float, 1]].append` refuses a run-time-sized vector.
7. Smaller: `.mag[u]` takes only a simple unit name; `in` is legal only in a
   declaration initializer; `"\""` keeps its backslash; no `cosh`;
   `si_units` has no `milliampere`; `listplot` has no filled rectangle in its
   epilog API, no category axis and a fixed legend corner (`basic/` fills bars
   through `io.plot.canvas`'s `graphic_panel`).

## Validation

- `python tests/examples/check_examples.py --build dev` twice and
  `--build stable` once: 55 of 55 each; all 447 `results/` files byte-identical
  across the three runs.
- Each reworked example's `# Output:` block equals its no-argument stdout
  (per category, compiled to `local/tmp/p7_20/`).
- Every new console is ASCII, at most 80 columns, no trailing spaces; the
  largest new figure is 89 KB (`math/05`'s film).
- `python tests/packaging/install_set.py`,
  `python tests/docs/validate_agent_docs.py`, `git diff --check`: clean.

## Remaining risk

- The staged-image audit (`check_install_image.py`) was not run; the baseline
  was regenerated from the declared set, which is what the audit compares.
- `pde/10`'s console predates the 7-18 style; only its film path changed.
- `data/05/results/main.live.html` reloads itself every 2 s - that is its
  lesson - so the site should link it, not embed it.
- SVG and HTML are `text=auto`, as 7-18 recorded: a site copying from a
  Windows checkout copies CRLF.
