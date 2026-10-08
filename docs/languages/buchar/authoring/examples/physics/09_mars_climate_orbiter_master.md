<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/physics/09_mars_climate_orbiter.md","example":"examples/buchar/physics/09_mars_climate_orbiter"} -->
# Mars Climate Orbiter: one impulse, two systems of units

In 1999 a spacecraft was lost at Mars because one program wrote impulses in
pound-force seconds and another read them as newton seconds. This example
rebuilds that interface from two modules written against two unit systems,
reproduces the arrival at 57 km instead of 226 km, and shows the one block
that makes the same file correct: `rebase SI:`, with the conversion factor
supplied by the compiler rather than by a person.

## What happened

Mars Climate Orbiter was launched on 11 December 1998 and lost on 23 September
1999, as it fired its engine to enter orbit. Throughout the cruise its thrusters
unloaded the reaction wheels, in events called angular momentum desaturations
(AMD), and every one left a small push on the trajectory. The spacecraft team's
ground software, SM_FORCES, computed those impulses and wrote them into the AMD
file. The navigation team read the file and folded the pushes into its
trajectory model.

The interface specification required newton seconds. SM_FORCES wrote
pound-force seconds, so navigation credited each desaturation with 1/4.45 of
what it delivered. The single, asymmetric solar array made desaturations 10 to
14 times more frequent than expected, and the small errors added up. The Mishap
Investigation Board's Phase I report (10 November 1999) placed the arrival about
170 km lower than planned: a periapsis near 57 km instead of 226 km, when the
lowest survivable altitude was about 85 km.

## What it demonstrates

- Two modules written against two unit systems. `sm_forces.bu` is the ground
  software, written in `using GravFPS:` (foot, slug, second, pound-force).
  `navigation.bu` is the navigation software, written in `using SI:`.
- The standard library's bridge `physics.units.conv.grav_fps_si_conv`, whose
  rules map the foot and the slug onto SI. Nothing else in the example states a
  conversion factor.
- `.basemag` as the exact place a quantity stops carrying its unit. It is the
  magnitude in the base units of the system in force where it is read.
- `show SI:` as a review: it reads the ground software's storage in SI and
  changes nothing.
- `rebase SI:` as the fix: inside the block `.basemag` reads newton seconds, and
  on the way out the quantity is carried back to GravFPS.
- A program that imports two modules and passes only numbers between them, as
  the two 1999 programs did.
- Navigation's hyperbola as an `expr` with `sqrt` in it, evaluated on
  quantities inside a `def` and differentiated with `@d` while compiling.

## Same dimension, different type

Inside each module the compiler checks every quantity against its system. An
impulse in the ground software is a `pound_force * second`, held as foot
second^-1 slug. In navigation it is a `newton * second`, held as kilogram meter
second^-1. Both are impulses, but they are measured against different base
units, so they are different types. Handing one where the other is declared:

```text
def apply_desaturation(impulse: quantity[newton * second]) -> void:
    print(impulse);
::
using GravFPS:
    let from_ground: quantity[pound_force * second] = 0.023;
    apply_desaturation(from_ground);
::
```

is refused before anything runs:

```text
error: argument 1 to 'apply_desaturation': cannot pass
'quantity[foot*second^-1*slug]' where 'quantity[kilogram*meter*second^-1]' is
expected
```

A record field or a declaration of the other type is refused the same way. The
1999 failure is that call, made through a file.

## The file is where the unit died

Between the two programs there is only a column of numbers: here a
`vector[float, n]`, and given a prefix, a text file. The two writers in
`sm_forces.bu` run the same loop over the same impulse:

```text
rows[k] = impulse.basemag;
```

In `small_forces_1999` the system in force is GravFPS, so every row is a number
of pound-force seconds. In `small_forces_sis` the loop sits inside
`rebase SI:`, so every row is a number of newton seconds. The factor between the
two files, 4.448222, is written nowhere in the example. A pound-force second is
one foot times one slug per second, and the bridge maps the foot to 0.3048 m and
the slug to 14.5939 kg, so the compiler multiplies the two rules together.

Navigation reads both files with the same code, and that code is correct for
both: it reads each row as the specification says, as newton seconds. It cannot
know which program wrote the number.

## The model

Navigation aims every trajectory correction at a 226 km periapsis, and it cannot
correct for an impulse it does not know about. An unmodelled velocity change dv,
picked up on day t of the 286-day cruise, drifts the arrival by dv (286 days -
t) along the aim. The hyperbola past Mars then turns the aim b into a periapsis
radius:

```text
l   = gm / v_inf^2
r_p = l (sqrt(1 + (b / l)^2) - 1)
```

where gm is Mars's gravitational parameter and v_inf the excess speed.
`navigation.bu` writes this formula and its inverse once each, as an `expr` that
carries no annotation, and the two functions calling them are checked to return
a metre. The compiler also differentiates the first in b with `@d`: the
derivative is dimensionless, the kilometres of periapsis one kilometre of miss
costs.

The model is first-order. No gravity acts on the difference between the two
trajectories, and the drift is taken to point at the planet. The net impulse of
one desaturation is the one number fitted, so that the 1999 file reproduces the
board's 57 km. The excess speed of 2.65 km/s is assumed, and the fit absorbs it.
The rest follows from the model: the same bug at the planned desaturation rate
costs 15 km, and the rebased file costs nothing.

## The program

The ground software, `sm_forces.bu`:

<!-- example-source {"file":"sm_forces.bu"} -->

The navigation software, `navigation.bu`:

<!-- example-source {"file":"navigation.bu"} -->

The program that runs the cruise and passes the AMD file between them:

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the files are named from; without it the program
prints its tables and writes nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

The first table is the ground software checking itself. Its impulse is a
pound-force second, and `show SI:` reads the same storage as 0.102309 newton
seconds without moving it. The last rows show where the factor comes from: one
foot is 0.3048 m and one slug 14.5939 kg, and their product is 4.448222.

From the 1999 row navigation infers 0.036 mm/s per desaturation, where the
thrusters delivered 0.160 mm/s. The missing 0.124 mm/s, 142 times over and
drifting for the rest of the cruise, moves the aim 218 km towards the planet,
and the hyperbola turns that into a periapsis of 57 km. One twelfth as many
desaturations, the rate the cruise was planned for, would have cost 15 km,
which a later correction absorbs.

The last table checks that answer a second way. At the planned aim the derivative
is 0.778, so 218.1 km of miss is 169.8 km lower to first order, against 168.8 km
from the full hyperbola - the board's "about 170 km". The two differ by a
kilometre because the slope eases as the aim falls.

The run also writes both AMD files, `results/main.amd_1999.txt` and
`results/main.amd_sis.txt`. Each holds one number per line, and neither says
what unit it is in.

## Results

<!-- example-figure {"file":"results/main.periapsis.svg","caption":"The periapsis altitude at Mars as the trajectory stood on each day of the cruise: the rebased file stays on the 226 km aim, the 1999 file falls through the 85 km survival line around day 170 and arrives at 57 km, and the same file at the planned desaturation rate drifts only to 211 km."} -->

<!-- example-figure {"file":"results/main.approach.svg","caption":"The planned approach and the 1999 approach past Mars, each arriving from the same direction; the 1999 track passes below the 85 km line. The vertical scale is stretched so that the 170 km between the two periapses is visible."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
