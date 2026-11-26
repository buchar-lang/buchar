<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/12_fve_layered_contact.md","example":"examples/buchar/pde/12_fve_layered_contact"} -->
# Heat across the contact of two solids

Two solids at different temperatures are pressed together, and heat flows from
the warmer into the cooler across their contact. The finite-volume-element
library solves it on a mesh graded toward the contact, with a time step that
grows as the heat slows down. The answer is known in closed form, so the
printed error is the method's own, and five runs separate the error the mesh
makes from the error the time steps make.

## What it demonstrates

- `pde.fve`: the box method, in which a node on the contact is the whole
  interface condition.
- `fve_mesh_graded`: cells of a chosen size at the contact, growing away from
  it.
- The model written once as three listings, density, conductivity and source,
  and differentiated by `fve_model_element` and `fve_model_node`.
- Variable-step BDF2 with local-error control: `fve_step_for`, `fve_predict`
  and `fve_accept`, landing on chosen output times.
- The heat content, conserved to rounding by construction.

## The problem

```text
d/dt (C T) = d/dx (k dT/dx)     on 0 < x < 200 nm,   insulated ends
A, x < 100 nm:   k = 2.9 W/(m K),     C = 2.67e6 J/(m^3 K),   T = 400 K
B, x > 100 nm:   k = 1.366 W/(m K),   C = 1.64e6 J/(m^3 K),   T = 300 K

exact, while the ends feel nothing:
  T = Tc + (T_A - Tc) erf((a - x) / (2 sqrt(D_A t)))    for x < a
  T = Tc + (T_B - Tc) erf((x - a) / (2 sqrt(D_B t)))    for x > a
  Tc = (e_A T_A + e_B T_B) / (e_A + e_B),   e = sqrt(k C),   D = k / C
```

The contact temperature `Tc` is fixed by the two effusivities and does not
change in time: the solid with the larger effusivity holds the contact nearer
its own temperature. The run starts from the closed form at 10 ps and stops at
100 ps, before the heat reaches either end.

## The program

The model lives in `config.bu`, three listings over the one field `T`.
Replacing a listing changes the physics without changing `main.bu`:

<!-- example-source {"file":"config.bu"} -->

The main program builds the mesh, fills the model element by element, and
steps in time with Newton's method at each step:

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_graded.txt results/config_001_graded.solution.txt results/config_001_graded
```

The settings file holds the cell size at the contact, the growth factor, the
largest cell, the local-error tolerance (0 for a fixed step), the fixed step
and the end time. The second argument names the solution table and the third
the prefix of the figures. The graded mesh of 65 nodes prints:

<!-- example-console {"file":"results/config_001_graded.console.txt"} -->

## Results

<!-- example-figure {"file":"results/config_001_graded.profiles.svg","caption":"The temperature at the five output times, computed at the nodes (markers) and in closed form (dashed). The contact is at 100 nm."} -->

<!-- example-figure {"file":"results/config_001_graded.mesh.svg","caption":"The cell sizes of the graded mesh: 0.2 nm at the contact, growing by 1.2 per cell up to 5 nm."} -->

<!-- example-figure {"file":"results/config_001_graded.steps.svg","caption":"The accepted time steps: from 1 fs to about 5 ps. The dips follow each landing on an output time."} -->

## The error in space and the error in time

Five runs to 100 ps:

| Config | Nodes | Steps | Largest error | Contact node |
| --- | --- | --- | --- | --- |
| 001 graded | 65 | 51 | 0.15 K | 2e-4 K |
| 002 every cell a quarter | 253 | 181 | 0.0099 K | below 1e-4 K |
| 003 uniform | 65 | 43 | 0.11 K | 0.056 K |
| 004 a fixed 1 ps step | 65 | 91 | 0.15 K | 2e-4 K |
| 005 a tolerance 100 times tighter | 65 | 181 | 0.15 K | 2e-4 K |

Quartering every cell divides the error by 15, which is second order in the
cell size. The uniform mesh of config 003 has the same nodes as the graded one
and a largest error no worse, but it misses the contact temperature by 0.06 K:
the grading spends its nodes where the profile bends at the contact. The
largest error of the graded mesh sits about 15 nm into the cooler solid,
where the profile still bends and the cells have already grown.

Configs 004 and 005 change only the time steps. A fixed step of 1 ps needs
about twice as many steps as the controller for the same answer. A tolerance a
hundred times tighter takes more than three times the steps and changes
nothing, because the error left is the mesh's: once the time error is below
it, only a finer mesh helps.

<!-- example-figure {"file":"results/config_003_uniform.profiles.svg","caption":"The same run on a uniform mesh of 65 nodes."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
