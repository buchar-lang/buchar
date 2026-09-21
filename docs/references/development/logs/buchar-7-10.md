<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-10 - coupled fields and internal interface conditions in the finite-difference module

**Commit:** `9714f862` (2026-09-16)

`pde/fdm.bu` solved for one unknown field, from that field's own window at every
point. It now solves for `k` coupled fields, and any point may say which window
each of its two derivative channels reads - which is what an internal interface
condition needs. DG-7-10-A, DG-7-10-B and DG-7-10-D were resolved on their
recommended options; DG-7-10-C was reversed against the specification's own
recommendation on the maintainer's requirement, and all four are recorded in
`docs/languages/buchar/design_visions_and_plans.md`. The example corpus also
takes its run-time settings file from the command line, which BUCLE/CMDLN-ARGS-1
made possible the day before.

**The spike came first, as the specification demanded.** 7-9 never exercised
`@d[wrt = V](R)` with a listing on both sides and the whole stage rested on it.
It gives `shape(operand)` by `shape(wrt)` with equations down the rows and
fields across the columns; a `k` by `k` nested listing materialises into
`matrix[float, k, k]`; rank-3 and rank-4 `dynarray` both work; and a six-output
`derive` crosses a module boundary under a group binding. Nothing had to be
worked around.

**Coupled fields.** The unknown is `matrix[float, n, k]` and enters the linear
system node-major at row `i*k + a`, so a field's neighbours stay contiguous in a
window. `fdm_model_system(R, U, D1, D2)` returns the `k` residuals and three `k`
by `k` blocks from the residual vector alone. This surface imposes no
placeholder names at all - `@d[wrt = ...]` computes the variable rather than
naming it - so 7-9's worry that the `uu`/`du`/`d2u` convention would multiply
under BUCHAR/3-14 turned out backwards: it disappears.

**The window as a per-point choice.** `fdm_side` names `fs_none`, `fs_slid`,
`fs_minus` and `fs_plus`; each point has two channels and each channel names a
window. `fdm_window_start_sided` and `fdm_derivatives_system(order, side, ...)`
supply the one-sided expansions, and `fdm_sided_fits` reports whether a
requested one-sided window fits without sliding back inside - because a slid
window standing in for a one-sided one is a plausible wrong answer that nothing
downstream would notice. `fdm_model_interface(R, U, D1M, D2M, D1P, D2P)` returns
six results, so a node can carry
`F(k_L, u'(x-), k_R, u'(x+), u(x-), u(x+)) = 0` in full generality.

The mechanism cost almost nothing because the module already derived the
one-sided stencils: row 0 of its weight table is the fully forward window and
the last row the fully backward one. What was missing was the choice, not the
weights.

**Absent fields.** `fdm_absent(i, f, value, ...)` writes the trivial equation
`u_f = 0` as an identity row, so the matrix stays square where a field does not
live; `fdm_dirichlet_at` is the same writer with a target. Four more writers -
`fdm_clear_system`, `fdm_set_point`, `fdm_set_channel`, `fdm_clear_channel` -
let a fill loop state what it means rather than copy blocks by index, and each
refuses a shape or range mismatch by returning `false` and writing nothing.

**One assembler, not two.** `fdm_step` builds the `k = 1` collections and
forwards to `fdm_step_system`, so the module holds one chain rule rather than
two that could drift. The value block is folded into the first active channel's
own column exactly where the one-field assembler always put it, which makes the
forwarding bit-identical by construction rather than by care.

**One build, many computations.** BUCLE/CMDLN-ARGS-1 landed the day before this
phase, and it changes what the example corpus can be: `fdm_settings_path`
returns the settings file named on the command line and the caller's default
when none was given, so a compiled solver reads `fdm_run.txt`, `coarse.txt` or
`stiff_case.txt` from one build. A file that does not exist yet is seeded with
the defaults, so starting a case is choosing a name and editing what the run
leaves behind - which is how the Wolfram demo corpus's parameter families are
reproduced without a demo per parameter. All four `examples/buchar/pde` programs
take it. An empty first argument falls back rather than opening `""`, because a
shell variable expanding to nothing should not quietly redirect a run.

**A corpus of configurations, with its answers kept.** One build serving many
settings files is only useful if the settings files exist, so each PDE example
ships a `configs/` directory - eighteen in all - and
`tests/examples/check_examples.py` runs the built executable once per config,
from the example's own directory:

    main.exe configs/<name>.txt results/<name>.solution.txt

`results/` is part of the example and is tracked, which is the requirement that
shaped everything else: a reader should be able to see what a stiff parameter
does without building anything. That makes re-runnability a contract rather than
a convenience, and two measured facts had to be handled for it to hold. A
Windows executable prints CRLF while `savetxt` writes LF, so the captured
console is normalised; and `fdm_settings` rewrites a settings file it cannot
parse, so each config is compared before and after its run and a run that
modified its own input fails the example. Both paths passed to the program are
relative, so nothing recorded names a machine.

Each config explains itself in `#` lines that `loadtxt` skips, and every claim
in one was checked against the run it produces rather than asserted. Three did
not survive that check and were changed, not reworded: `b = 80` does not make
Newton's steps grow - it converges monotonically in six - so the stiff example
is `b = 200`, where the first steps fall by only a factor of three and the
iteration turns quadratic over the last three; damping 0.1 at `b = 80` does not
converge inside any reasonable cap, so the damped case is `b = 1000` at damping
0.3, which converges in eighty; and strong coupling at `a = 20` converges in
seven undamped steps, so the config that claimed damping was needed there was
wrong about its own subject. The same audit found a claim in example 02's
header, inherited from 7-9, that said the same false thing about `b = 80`; it
is corrected.

The compile-time line is unmoved and worth restating: a different equation, a
different scheme order or a different field count is still a `config.bu` edit
and a rebuild. Only the numbers travel on the command line.

**The solver became a caller choice, on measurement.** An interface row mixes a
one-sided row into an otherwise near-symmetric discretisation, and BiCGStab
breaks down on the result at every tolerance rather than converging slowly. The
matrix was dumped and confirmed correct before the solver was blamed. GMRES
starved at the hardcoded `restart` of 30. So `fdm_control` gained `method`
(`fdm_method`, seven unpreconditioned solvers) and `restart`, defaulting to
`fm_bicgstab` and 30 - what the module always did. `restart = 0` asks for the
full system size. The same measurement showed `tolerance` is a *relative*
residual against a matrix whose norm grows as `1/h^2`, so the module's own
`1.e-14` default is unreachable on a fine grid and reports `ns_iteration_limit`
forever; that is now stated in the reference rather than discovered.

**Files changed**

- `languages/buchar/stdlib/pde/fdm.bu` - 359 to 887 lines.
- `examples/buchar/pde/03_fdm_coupled_fields/{config.bu,main.bu}` - new.
- `examples/buchar/pde/04_fdm_internal_interface/{config.bu,main.bu}` - new.
- `tests/buchar/cases/compile/t1083..t1092` - ten new cases, goldens written
  through the parity-gated `test.py update`; t1091 and t1092 carry an
  `args.json`.
- `examples/buchar/pde/*/main.bu` - all four revised to take the settings file
  and a solution-file path from the command line.
- `examples/buchar/pde/*/configs/**` - 18 new configuration files.
- `examples/buchar/pde/*/results/**` - 36 new tracked result files, 145 KB.
- `tests/examples/check_examples.py` - config-driven runs, the LF
  normalisation, and the config-unchanged check.
- `examples/README.md` - the new corpus convention.
- `docs/languages/buchar/reference/finite_differences.md` - the third mechanism,
  a two-surfaces table, and four new sections; the *quantity on part of the
  domain* section replaced with what the code does; function reference and
  limits rewritten.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-7-10-A..D.
- `docs/languages/buchar/stdlib_module_tree.md` - the `fdm.bu` entry.
- `docs/todo.md`, `docs/done.md`,
  `docs/references/development/phase_index.md`.
- `docs/references/phases/buchar-7-10.md` - deleted, the phase being closed.

**Generated files regenerated**

None. No canonical grammar, AST, semantic or lowering input changed; this phase
is BUCHAR source and documentation. `out/generated/` was regenerated for all
three languages before the first Dev build of the phase, as policy requires.

**Validated**

- `cmake --build --preset build-llvm-mingw-release-dev` after regeneration - ok.
- `test.py run buchar compile --strategy parity --jobs auto --build dev` -
  **1075 passed, 0 failed**, the complete suite, because the module is shared
  infrastructure.
- The one-field path is unchanged: t1075-t1082 pass with their existing goldens
  untouched, and example 02 still prints `1.38778e-16` and `3.83487e-17`.
  t1090 additionally demands the narrow and general surfaces agree bit for bit.
- `python tests/examples/check_examples.py --build dev` - **all 47 passed**,
  including 18 config-driven runs.
- The checker was run twice and `results/` diffed byte for byte across the two
  runs: identical, which is the contract tracking them depends on.
- The coupled pair converges quadratically (0.98, 1.4e-1, 9.4e-4, 5.5e-8,
  7.7e-17 in five steps); with the off-diagonal blocks zeroed it reaches the
  same answer linearly in fifteen. That is the check that the coupling terms are
  exact, and nothing else in the suite would notice their absence.
- The coupled error refines exactly fourth at order 2 (1.35e-4 to 3.39e-5) and
  sixteenth at order 4.
- One build of example 02, run three times from a shell against `fdm_run.txt`,
  a seeded `soft.txt` and an edited `stiff.txt`, honoured each file: `b = 80`,
  damping `0.1` and 81 points came from the third with no recompilation.
- Example 04's piecewise-linear answer is reproduced to 1.4e-12 at order 4, and
  its flux balance closes to 1e-12; deleting the one-sided bulk window rule
  raises the error to 0.18, which is the measurement that justifies the rule.

**Remaining risk**

- `fm_bicgstab` remains the default, so a caller who assembles an interface and
  does not name `fm_gmres` gets `ns_breakdown` rather than an answer. It is
  reported, not silent, and both the module and the reference say why - but it
  is a trap a first-time caller can fall into.
- The side is per point and per channel rather than per field. Two fields at one
  node needing different windows must take one channel each, which exhausts the
  channels; three such fields at one node cannot be expressed. No
  one-dimensional problem in the demo corpus needs it.
- A node carrying a two-sided condition must sit at least `order` points from
  either end. `fdm_sided_fits` reports it, but nothing forces a caller to ask,
  and a window that does not fit slides inside and quietly stops being
  one-sided.
- The `restart = 30` default is preserved for bit-identity, not because it is a
  good value for a `k`-field system; a caller who wants GMRES almost always
  wants `restart = 0` as well.
- PASCALLI and BUBAS were not run. No core C++, generator input or shared
  runtime changed, so neither language can observe this phase.
