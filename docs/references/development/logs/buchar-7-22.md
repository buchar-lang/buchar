<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-22 - a decoupled row lands exactly on its value

**Commit:** `e01a3151` (2026-10-31)

`pde/07`'s `config_003` printed its boundary value at `x = 1` as
`2.32826390431e-16` on one machine and `2.32826390437e-16` on another, and every
re-recording flipped it. The value was never a result: it was rounding noise at
a Dirichlet boundary. `fdm_step_system` now solves every row whose Jacobian is
its own nonzero diagonal alone exactly, so that endpoint prints `0` on every
machine, and the same holds in every example that shared the defect.

## Measurement

- **Where the noise came from.** `u = A sin(pi x)` is exactly `0` at `x = 0` but
  `A * 1.2e-16` at `x = 1`, because the sine of the double nearest pi is not
  zero. The Dirichlet row asked the unpreconditioned GMRES solve for a
  correction of that size, far below a tolerance relative to the whole
  right-hand side, so the endpoint was never corrected and the remainder rode
  through 800 steps of about three Newton solves each. `savetxt` printed all
  twelve digits of it.
- **Why the machine mattered.** The executable takes three numeric functions
  from outside: UCRT `sin`, `cos` and `pow`. Code generation is pinned to
  `x86-64-v3` and the fragments build with `-ffp-contract=off`. A C probe that
  toggles UCRT's FMA3 dispatch changed 1.15% of `sin` and 1.28% of `cos` results
  by one ulp, `pow(x, 3)` not at all, and 2 of this example's 161 initial
  values.
- **One machine is deterministic.** On a Core Ultra 5 238V, Dev and Stable
  each ran the five configs three times with byte-identical output that matched
  the tracked files, and the checker over all eleven PDE examples changed
  nothing on either build. The three flipping commits alternate between exactly
  two 23-file states, one per machine, and they flip `pde/02` and `pde/09` too.
- **Sensitivity.** One ulp added to a single interior initial value changed
  3, 1, 50, 0 and 4 of the 161 printed rows of the five configs; in `config_003`
  it moved the boundary to `-1.5e-13`. One ulp at `u(1)` changed nothing.

## Decisions

Two gates went to the maintainer. On scope, three options were put: pin the
initial field in `pde/07` alone, pin it across the five examples that shared
the defect (`05`, `06`, `07`, `10`, `11`), or give `pde.fdm` a mechanism. The
maintainer chose the mechanism. On its form, a caller-side helper, an overwrite
of the decoupled rows' step after the solve, and an elimination of those rows
were put; the maintainer chose elimination. The reasoning is recorded as
DG-7-22-A in `docs/languages/buchar/design_visions_and_plans.md`.

## What changed

- `languages/buchar/stdlib/pde/fdm.bu`: `fdm_step_system` marks each row whose
  Jacobian is its own nonzero diagonal alone, takes its update `-R/(dR/du)`
  exactly, lifts it into the right-hand side of every row reaching its column,
  sends it to the method as a zero row with a diagonal-only column, and writes
  the exact update into the step afterwards. Assembly and damping are
  unchanged. `_fdm_steepest` answers a zero right-hand side with the zero step
  instead of a 0/0 `ns_breakdown`, which a wholly decoupled system now reaches.
- `t1100`: the identity system no longer reaches the method, so it now pins
  that both methods give the answer bit for bit. The descent step's
  exact-in-one-step property moved to a two-field swap system, on which it is
  still bit for bit while GMRES is right only to rounding. The Laplacian's ends
  are now exactly zero, and the steps beside them are symmetric. `t1102`'s
  comment names the route by which its infinite step now reaches the guard.
- Re-recorded example results: `pde/04` 15 files, `05` 8, `06` 13, `07` 9 and
  `09` 7. `01`, `02`, `03`, `08`, `10` and `11` reproduced byte for byte. Every
  endpoint the change reaches now prints its value: `pde/04`'s interface error
  fell from about `1e-12` to about `1e-13`, with `0` at `x = 1`. `pde/09`'s
  descent run converges in 59 iterations rather than 60, to `4.7e-11` rather
  than `1.9e-9`, because its fifty descent steps no longer spend effort on the
  boundary rows. In `05`, `06` and `07` the printed error at `x = 1` is now
  `0 - exact`, the exact formula's own rounding of `sin(pi)`. `06`'s unstable
  config still diverges at step 28. Prose quoting the moved numbers was
  updated in `pde/04`, `05` and `06`, in `04`'s `config_005`, and in the `04`
  and `09` masters; the example pages were re-rendered.
- `docs/languages/buchar/reference/finite_differences.md` states the
  elimination and the descent step's zero right-hand side. The resolved gate is
  recorded as DG-7-22-A, and `stdlib_module_tree.md` gains a constraint: a
  tracked result may print only what the computation resolves.
- `docs/todo.md`: the open machine dependence of `pde/02` and `pde/09` is
  `BUCHAR/7-23`.

## Validation

- Stable built, all three languages regenerated with it, Dev built: no
  warnings.
- `test.py run buchar compile --strategy parity --build dev`: 1812 passed, 0
  failed. Before the case updates, the 27 cases importing `pde.fdm` gave 25
  passes and the two failures `t1100` and `t1102`, both from the zero
  right-hand side. `t1100`'s golden was written through the parity gate and
  kept LF.
- `check_examples.py --filter pde`, Dev then Stable then Dev again: the second
  and third runs left the re-recorded tree byte-identical to the first.
  `check_examples.py --build dev` over all 56 examples passed and changed
  nothing further.
- `render_snippet_docs.py --check`, `validate_agent_docs.py` and
  `git diff --check` all pass.

## Remaining risk

- The fix is verified on one machine. The other machine's `pde/07` state was
  never reproduced here; that `config_003` is now byte-identical across
  machines is inferred from the history, in which only its boundary line ever
  flipped.
- `config_003`'s interior is still ulp-sensitive at the printed precision, and
  so are `pde/02` and `pde/09`: a CRT that rounds one grid value differently
  would change dozens of rows. That is `BUCHAR/7-23`, a gate on printing only
  resolved digits, tightening the solves, or making the CRT math deterministic.
