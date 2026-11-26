<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/13_fve_two_temperature.md","example":"examples/buchar/pde/13_fve_two_temperature"} -->
# A laser pulse in a buried metal film

A femtosecond laser pulse is absorbed by the electrons of a titanium film
between two layers of silicon nitride. The electrons heat within a tenth of a
picosecond, hand their heat to the lattice over a few picoseconds, and the
lattice spreads it through the stack over nanoseconds. Two coupled, nonlinear
heat equations - one of them living in the film alone - are solved from 10 fs
to 30 ns, and the energy the stack gains is checked against the fluence.

## What it demonstrates

- Two coupled fields in `pde.fve`, with a source that couples them and a
  Jacobian block derived by `fve_model_node`.
- A field confined to some elements with `fve_set_present`: the electrons
  stop at the edge of the metal, and no boundary condition is written for it.
- A source that depends on time, the laser pulse.
- A step controller ranging over nine orders of magnitude, from 1e-5 ps to
  1e4 ps.
- An energy balance and an equilibrium temperature as checks.

## The problem

```text
two-temperature model (Te electrons, in Ti only; Tl lattice, everywhere)
  d/dt (gamma Te^2 / 2) = d/dx (ke0 Te/Tl dTe/dx) - g (Te - Tl) + p(x, t)
  d/dt (rho c Tl)       = d/dx (kl dTl/dx)        + g (Te - Tl)

stack     SiN 10 nm / Ti 12 nm / SiN 18 nm,   insulated ends,   300 K at t = 0
pulse     p = F exp(-s/delta) exp(-((t - 4 tau)/tau)^2) / norm
          s the depth into the film, F the absorbed fluence
```

The electron heat capacity `gamma Te` and the electron conductivity
`ke0 Te/Tl` depend on the temperatures, so both equations are nonlinear. The
pulse is normalised so that the energy it deposits per unit area is `F`.

## The program

The model is three listings over the two fields in `config.bu`, with the
material constants of titanium and silicon nitride:

<!-- example-source {"file":"config.bu"} -->

The main program confines the electron field to the titanium, fills both
fields element by element, and steps in time to five output times:

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_nominal.txt results/config_001_nominal.solution.txt results/config_001_nominal
```

The settings file holds the absorbed fluence, the pulse duration, the optical
penetration depth, the cell size at the interfaces, the growth factor, the
local-error tolerance and the end time. A pulse of 100 fs depositing 1 J/m^2
prints:

<!-- example-console {"file":"results/config_001_nominal.console.txt"} -->

## Results

<!-- example-figure {"file":"results/config_001_nominal.temperatures.svg","caption":"The electron and lattice temperatures at the top of the titanium film, on a logarithmic time axis."} -->

<!-- example-figure {"file":"results/config_001_nominal.profiles.svg","caption":"The lattice temperature across the stack at the five output times. The grey lines are the titanium's two interfaces."} -->

<!-- example-figure {"file":"results/config_001_nominal.steps.svg","caption":"The accepted time steps, from 1e-5 ps during the pulse to 1e4 ps at the end."} -->

The electrons stay above the lattice at the top of the film for tens of
picoseconds, although the coupling evens the two out within a tenth of one in
the middle of the film. The nitride cools the lattice at the interface, and
the electrons cannot follow the heat out of the metal, so within a few
nanometres of the edge, `sqrt(ke0 / g)`, the two temperatures stay apart while
the heat flows.

## Energy

The fluxes telescope and the coupling only moves heat between the fields, so
the stack gains exactly what the pulse puts in, up to how precisely the time
steps integrate a pulse 0.1 ps wide. At the end the whole stack sits at the
one temperature that holds that energy.

| Config | Steps | Electron peak | Energy gained | Equilibrium |
| --- | --- | --- | --- | --- |
| 001 nominal | 174 | 575.8 K | 1.00087 J/m^2 | 309.488 K |
| 002 tolerance 1e-4 K | 424 | 576.0 K | 1.00014 J/m^2 | 309.482 K |
| 003 ten times the fluence | 281 | 1888.3 K | 10.0029 J/m^2 | 394.678 K |
| 004 absorbed over 100 nm | 173 | 547.8 K | 1.00085 J/m^2 | 309.488 K |
| 005 55 nodes, not 100 | 173 | 575.7 K | 1.00090 J/m^2 | 309.489 K |

The excess over the fluence is the time integration of the pulse: at a
tolerance a hundred times tighter it falls six-fold, from 9e-4 to 1.4e-4 of
the fluence, for two and a half times the steps. A coarser mesh moves the
peaks by a fraction of a kelvin.

<!-- example-figure {"file":"results/config_003_strong_pulse.temperatures.svg","caption":"Ten times the fluence: the electrons pass 1800 K, and their heat capacity grows with them."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
