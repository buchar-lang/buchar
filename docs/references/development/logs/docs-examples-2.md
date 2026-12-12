<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/EXAMPLES-2 - Mars Climate Orbiter case study

**Commit:** `ecfec211` (2026-10-02)

## What was built

- **`examples/buchar/physics/09_mars_climate_orbiter`**, a three-file example
  reproducing the 1999 loss. `sm_forces.bu` is the ground software, written in
  `using GravFPS:`. `navigation.bu` is the navigation software, written in
  `using SI:` and importing nothing else. `main.bu` passes the AMD file between
  them as a `vector[float, n]`. The two AMD writers differ in one `rebase SI:`
  block: outside it `.basemag` reads pound-force seconds, inside it newton
  seconds, with the factor 4.448222 taken from the bridge's foot and slug rules.
  `show SI:` is the ground team's review. A first-order drift model and the
  hyperbolic periapsis formula reproduce the board's 57 km against the 226 km
  aim; the rebased file arrives on the aim, and the 1999 file at the planned
  desaturation rate arrives at 211 km. One number is fitted: the per-event net
  impulse, through its on-time. Results: console, both AMD files, and two
  figures - the arrival altitude day by day, and the two approaches past Mars.
- **Two compile cases.** `t1161_grav_fps_impulse_for_si` pins the refusal the
  example's header quotes: a `pound_force * second` refused for a
  `newton * second` at a call argument, a record field and a declaration.
  `t1162_grav_fps_si_impulse_rebase` pins the conversion the example relies on:
  10 lbf s is 44.4822 N s under `show SI:` and `rebase SI:`, arithmetic inside
  `rebase` comes back, and `.basemag` follows the system in force.
- **Its page**, master and generated page, registered in `shipped_docs.py`; an
  entry and a figure sentence in `examples/buchar/README.md`; ten insertions in
  `tests/packaging/image_baseline.txt`.

## Decisions taken without a gate

- **The interface is a vector of floats, not a quantity.** A quantity cannot
  yet cross a module boundary - an exported signature and a module global are
  both refused - which is also the historical shape: the AMD file was a file.
- **Navigation's constants are private functions returning quantities**, for
  the same reason: a module global cannot hold one.
- **No `expr` in navigation.** The periapsis formula was meant to be an `expr`
  with an `@d` sensitivity. Defects 4 and 5 below made it a plain dimensioned
  `def`.
- **Imports are unaliased** in `main.bu`, avoiding defect 6.
- **Hand-edited baseline.** `--write-baseline` drops absent conditional
  components (`BUCHAR/INSTALL-5`), so the ten paths were inserted in sorted
  order, insertions only.

## Defects found, not fixed

Out of this phase's scope. Defects 4 and 5 were re-measured across contexts
and modes and became `BUCHAR/3-16`; the rest form an unowned entry in
`docs/todo.md`. All reproduce on the 2026-10-02 Stable build:

1. **A compound `in` unit crosses systems unchecked.** With
   `import physics.units.conv.grav_fps_si_conv;`, in `using SI:`,
   `let k: force * time = 10. in newton * second;` prints
   `10 [foot*second^-1*slug]` - the 1999 error inside the type system. A simple
   `let n: force = 1. in newton;` is refused.
2. **Unit and dim names are global, last import wins.** After that import, or
   any module importing it, aliased or not, `let m: kilogram = 630.;` in
   `using SI:` is refused as non-coherent: `kilogram` is GravFPS's
   0.0685-slug unit. Collisions: `kilogram`, `gram`, `minute`, `hour`, `day`,
   `week`, `millisecond`, `microsecond`, `atmosphere`, `bar`, `torr`,
   `kilopascal`, and the dims `length`, `mass`, `time`, `force`, `energy`,
   `pressure`.
3. **`rebase`/`show` convert the wrong inventory.** In one file, `using GravFPS:`
   with `rebase SI:` followed by a second `using SI:` block: the rebase prints
   the GravFPS value unconverted. With the blocks swapped, it fails with
   `cannot fully convert 'k' to 'SI'`, `k` being the other block's. In a `def`,
   a quantity declared before the `using` block is converted too.
4. **`x^(1/2)` in an `expr` evaluates as `x^0`.** `expr h(x) = x^(1/2);`
   gives `h(4.) = 1`, and `h(area)` of 16 m^2 is `1 [meter]`. The dimension is
   halved, the value is not. `x^0.5` evaluates correctly on a float, but has no
   compile-time type rule on a quantity.
5. **An `expr` calling a builtin fails inside a `def` or a nested block.**
   `expr g(x) = sqrt(x);` used in a `def` reports `'x' has a type that cannot be
   given program-lifetime storage`. With `abs` it reports `no compile-time type
   rule`. It fails in every context, straight-line top level included.
6. **An alias-qualified call in a nested top-level block is typed
   `function`.** `import m1 as g;` then `let f: float = g.twice(k);` in a `for`
   or `if` at top level is refused; the same call inside a `def`, or unaliased,
   works.

## Files changed

- **Example:** `examples/buchar/physics/09_mars_climate_orbiter/` - `main.bu`,
  `sm_forces.bu`, `navigation.bu`, and `results/` (console, two AMD files, two
  SVGs); `examples/buchar/README.md`.
- **Tests:** `tests/buchar/cases/compile/t1161_grav_fps_impulse_for_si/`,
  `tests/buchar/cases/compile/t1162_grav_fps_si_impulse_rebase/`.
- **Documentation:** the master
  `docs/languages/buchar/authoring/examples/physics/09_mars_climate_orbiter_master.md`
  and its page `docs/languages/buchar/examples/physics/09_mars_climate_orbiter.md`;
  `docs/todo.md`; this log.
- **Tooling:** `tests/docs/shipped_docs.py`; `tests/packaging/image_baseline.txt`.
- **Generated, untracked:** `out/docs/html/`, `out/docs/preview/`,
  `out/docs/phase_index.md`.

## Validated

On the Stable tree (`llvm-mingw-release-stable`, built 2026-10-02; no compiler
source changed, so no build and no regeneration):

- `test.py update buchar compile` for both new cases wrote their goldens under
  parity; `test.py run buchar compile --strategy parity --filter t116` passes
  4 of 4.
- `check_examples.py --filter physics` passes all 9. Examples 01-08 reproduced
  their recorded results byte for byte. The checker writes LF over CRLF
  working copies, so those 25 files were converted back to CRLF; Git shows no
  change in them.
- `render_snippet_docs.py` (render, `--check`, `--self-test`),
  `check_doc_closure.py` (63 pages) and `--self-test`,
  `check_shipped_commands.py`, `scan_doc_constructs.py`,
  `render_html_docs.py --self-test` (31 assertions) and the full render
  (138 files), `check_rendered_image.py --preview` (66 pages, 4213
  references), `check_license_headers.py`, `validate_agent_docs.py` and
  `git diff --check` - all pass.
- Both figures were rasterised and inspected.

## Remaining risk

- **The model is first-order and fitted**, and the page and header say so. The
  per-event impulse (0.023 lbf s) and the excess speed (2.65 km/s) are not
  flight data; the historical numbers quoted are the board's.
- **No installer run.** The ten baseline lines are hand-inserted; the
  maintainer's next staged image should confirm them.
- **No Dev-tree validation.** The Dev tree predates the branch and was not
  regenerated or rebuilt, because nothing it compiles changed.
- **The six defects above stand**, 4 and 5 now specified as `BUCHAR/3-16`. The example routes around each rather than
  depending on one, and the page claims nothing they contradict.
