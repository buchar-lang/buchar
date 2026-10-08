<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

```buchar
# The ground software of the spacecraft team, imported by `main.bu` beside it.
#
# In 1999 this program was SM_FORCES ("small forces"). It modelled the push the
# thrusters left behind each time they unloaded the reaction wheels - an angular
# momentum desaturation, AMD - and wrote one impulse per event into the AMD
# file, which the navigation team read. Its engineers worked in US customary
# units, and so does this module: everything below is measured against
# `GravFPS`, the gravitational foot-pound-second system, whose base units are
# the foot, the slug and the second and whose coherent force is the pound-force.
#
# Inside `using GravFPS:` an impulse is a `pound_force * second`, and the
# compiler holds it as `foot second^-1 slug`. It is not interchangeable with a
# `newton * second`: the two have the same physical dimension but are measured
# against different base units, so handing one where the other is declared is a
# compile error, not a silent factor of 4.45.
#
# The interface agreement - the Software Interface Specification - required the
# AMD file in newton seconds. The two writers below differ in exactly one
# block, and that block is the whole story of the example.

module sm_forces;

import physics.units.conv.grav_fps_si_conv;
import io.text.format;

# The desaturation schedule: one event every two days of the 286-day cruise.
let amd_count: int = 142;
let amd_interval_days: float = 2.;

# The cruise day on which event `k` (counted from 0) fired.
def amd_fired_on(k: int) -> float:
    return amd_interval_days * float(k + 1);
::

# The net impulse one desaturation leaves on the trajectory: the part of the
# thrusters' push that does not cancel, as a thrust held for an on-time. Both
# numbers are a model, not flight data, and the on-time is the one number this
# example is fitted with - chosen so that the 1999 run arrives where the
# investigation board placed the spacecraft. A quantity is declared only inside
# a `using` block, so each number is a private function whose return type gives
# it its unit.
def _net_thrust() -> quantity[pound_force]:
    return 0.1;
::

def _on_time() -> quantity[second]:
    return 0.23;
::

def _desaturation_impulse() -> quantity[pound_force * second]:
    return _net_thrust() * _on_time();
::

# THE AMD FILE AS IT WAS WRITTEN. `.basemag` is the magnitude in the base units
# of the system in force where it is read, and here that is GravFPS - so every
# row is a number of pound-force seconds. Nothing in the row says so.
def small_forces_1999(ref rows: vector[float, 1]) -> void:
    using GravFPS:
        let impulse: pound_force * second = _desaturation_impulse();
        for k in range(amd_count):
            rows[k] = impulse.basemag;
        ::
    ::
::

# THE AMD FILE AS THE SPECIFICATION REQUIRED IT. The same impulse, the same
# loop, inside `rebase SI:`. In that block the quantity is stored in SI and
# `.basemag` reads newton seconds; the factor comes from the bridge module's
# rules for the foot and the slug, so nobody typed 4.44822 and nobody can
# mistype it. On the way out of the block the impulse is carried back to GravFPS
# untouched, so the rest of the ground software never noticed.
def small_forces_sis(ref rows: vector[float, 1]) -> void:
    using GravFPS:
        let impulse: pound_force * second = _desaturation_impulse();
        rebase SI:
            for k in range(amd_count):
                rows[k] = impulse.basemag;
            ::
        ::
    ::
::

# One row of the review table: the leading columns, then `print` appends the
# quantity itself, so its unit is the one in force where the row is printed.
def _review_cells(label: string, magnitude: float) -> string:
    return "  " + fmt_left(label, 30) + fmt_right(fmt_fixed(magnitude, 6), 10)
           + "   ";
::

# What a review of the ground software would have printed. `show SI:` reads the
# same storage in SI without changing it - a second pair of eyes that costs one
# block. The last rows read one foot, one slug and one pound-force second in
# SI, and the third is the product of the first two: a pound-force second is a
# foot slug per second, and the second maps onto itself.
def review() -> void:
    using GravFPS:
        let net_thrust: pound_force = 0.1;
        let on_time: second = 0.23;
        let impulse: pound_force * second = _desaturation_impulse();
        let one_foot: foot = 1.;
        let one_slug: slug = 1.;
        let one_lbf_s: pound_force * second = 1.;

        print("  " + fmt_left("", 30) + fmt_right(".basemag", 10)
              + "   as printed");
        print("  " + fmt_repeat("-", 76));
        print(_review_cells("net thrust", net_thrust.basemag), net_thrust);
        print(_review_cells("on-time", on_time.basemag), on_time);
        print(_review_cells("impulse = thrust * on-time", impulse.basemag),
              impulse);
        show SI:
            print(_review_cells("the impulse, read in show SI:",
                                impulse.basemag), impulse);
            print(_review_cells("1 foot, read in SI", one_foot.basemag),
                  one_foot);
            print(_review_cells("1 slug, read in SI", one_slug.basemag),
                  one_slug);
            print(_review_cells("1 lbf s, read in SI", one_lbf_s.basemag),
                  one_lbf_s);
            print("  " + fmt_left("foot rule * slug rule", 30)
                  + fmt_right(fmt_fixed(one_foot.basemag * one_slug.basemag,
                                        6), 10));
        ::
    ::
::
```

The navigation software, `navigation.bu`:

```buchar
# The navigation software, imported by `main.bu` beside it.
#
# Navigation worked in SI, and so does this module: it imports the SI system
# and nothing else, and every quantity in it is measured against `SI`. It reads
# the AMD file the way the interface specification said to read it - every row
# a number of newton seconds - and that line is correct. What it cannot do is
# know which program wrote the number.
#
# THE MODEL. Navigation aims every trajectory correction at a 226 km periapsis,
# using its own model of the small forces. Whatever impulse that model leaves
# out, it cannot correct. An unmodelled velocity change dv, picked up on day t
# of a cruise ending on day T, moves the arrival point by dv * (T - t) - the
# first-order drift, with the Sun's and Mars's pull on the difference left out.
# The model takes that drift to lie along the B-plane aim, towards the planet.
#
# The B-plane aim b is how far the incoming asymptote passes from the centre of
# Mars, and a hyperbola with excess speed v_inf around a planet of
# gravitational parameter gm reaches its periapsis radius r_p at
#
#     l   = gm / v_inf^2
#     r_p = l * (sqrt(1 + (b / l)^2) - 1)
#
# and conversely b = r_p * sqrt(1 + 2 l / r_p). Each is written once below, as
# an `expr`: it carries no annotation, and its dimension is worked out under
# the arguments it is given. `l` is a length and `b / l` is dimensionless, and
# the two functions that call the formulas are checked to return a metre.
#
# THE SENSITIVITY. `@d` differentiates the first formula in b while compiling,
# and the derivative, dimensionless, is how many kilometres of periapsis one
# kilometre of B-plane miss costs. Evaluated at the planned aim, it turns the
# miss into the altitude lost without solving the hyperbola again.

module navigation;

import physics.units.si_units;

# The unit the unmodelled velocity change is reported in.
unit millimeter_per_second = millimeter / second;

let cruise_days: float = 286.;
let target_altitude_km: float = 226.;
let survival_altitude_km: float = 85.;

# The four numbers navigation needs. The spacecraft's mass is its launch mass,
# Mars's gravitational parameter and mean radius are published values, and the
# excess speed is assumed for the model - the fit to the 1999 outcome absorbs
# it. A quantity is declared only inside a `using` block and a module's top
# level is not one, so each is a private function returning one: the declared
# return type is what gives the bare number its unit.
def _spacecraft_mass() -> quantity[kilogram]:
    return 638.;
::

def _mars_gm() -> quantity[meter^3 / second^2]:
    return 4.282837e13;
::

def _mars_radius() -> quantity[meter]:
    return 3389.5e3;
::

def _arrival_speed() -> quantity[meter / second]:
    return 2.65e3;
::

# The length every hyperbola past Mars is scaled by, l = gm / v_inf^2.
def _hyperbola_scale() -> quantity[meter]:
    return _mars_gm() / (_arrival_speed() * _arrival_speed());
::

# The hyperbola past Mars, both ways round, and the periapsis radius's
# derivative in the aim.
expr _periapsis_from_aim(b, l) = l * (sqrt(1 + (b / l)^2) - 1);
expr _aim_from_periapsis(r_p, l) = r_p * sqrt(1 + 2 * l / r_p);
expr _periapsis_slope(b, l) = @simplify(@d[b](_periapsis_from_aim(b, l)));

# The periapsis radius a hyperbola reaches from B-plane aim `b`.
def _periapsis_radius(b: quantity[meter]) -> quantity[meter]:
    return _periapsis_from_aim(b, _hyperbola_scale());
::

# The B-plane aim that reaches periapsis radius `r_p`.
def _aim_for(r_p: quantity[meter]) -> quantity[meter]:
    return _aim_from_periapsis(r_p, _hyperbola_scale());
::

# The derivative navigation's model is linear in, as the compiler wrote it.
def periapsis_slope_formula() -> string:
    return @text(_periapsis_slope(b, l));
::

# Kilometres of periapsis lost per kilometre of B-plane miss, at the planned
# aim.
def periapsis_slope() -> float:
    var slope: float = 0.;
    using SI:
        let v_inf: meter / second = _arrival_speed();
        let l: meter = _mars_gm() / (v_inf * v_inf);
        let target: meter = target_altitude_km in kilometer;
        let at_aim := _periapsis_slope(_aim_for(_mars_radius() + target), l);
        slope = at_aim.basemag;
    ::
    return slope;
::

# The velocity change, in mm/s, navigation infers from one row of the AMD file.
def delta_v_of_row(row: float) -> float:
    var dv_mm_s: float = 0.;
    using SI:
        let mass: kilogram = _spacecraft_mass();
        let impulse: newton * second = row;
        let dv: meter / second = impulse / mass;
        dv_mm_s = dv.mag[millimeter_per_second];
    ::
    return dv_mm_s;
::

# The arrival as it happens, given what navigation believed each desaturation
# delivered and what it actually delivered. Only the events with index a
# multiple of `stride`, fired by `upto_day`, are counted, so the same function
# draws the arrival as it stood on any day of the cruise and at another
# desaturation rate. Returns the unmodelled velocity change in mm/s, the
# B-plane miss in km and the periapsis altitude in km.
def arrival(believed: vector[float, 1], delivered: vector[float, 1],
            days: vector[float, 1], count: int, stride: int,
            upto_day: float) -> tuple[float, float, float]:
    var unmodelled_mm_s: float = 0.;
    var miss_km: float = 0.;
    var altitude_km: float = 0.;
    using SI:
        let mass: kilogram = _spacecraft_mass();
        let cruise: second = cruise_days in day;
        let target: meter = target_altitude_km in kilometer;
        let aim: meter = _aim_for(_mars_radius() + target);
        var miss: meter = 0.;
        var unmodelled_total: meter / second = 0.;
        for k in range(count):
            if (k % stride == 0) and (days[k] <= upto_day):
                # The interface specification says newton seconds, so both
                # rows are read as newton seconds. The bug is not on this line.
                let modelled: newton * second = believed[k];
                let actual: newton * second = delivered[k];
                let unmodelled: meter / second = (actual - modelled) / mass;
                let fired: second = days[k] in day;
                miss = miss + unmodelled * (cruise - fired);
                unmodelled_total = unmodelled_total + unmodelled;
            ::
        ::
        let r_p: meter = _periapsis_radius(aim - miss);
        unmodelled_mm_s = unmodelled_total.mag[millimeter_per_second];
        miss_km = miss.mag[kilometer];
        altitude_km = (r_p - _mars_radius()).mag[kilometer];
    ::
    return unmodelled_mm_s, miss_km, altitude_km;
::

# The approach hyperbola reaching periapsis altitude `altitude_km`, sampled into
# `xs` and `ys` in kilometres from the centre of Mars. Each is drawn from true
# anomaly -1.2 to 1.2 rad, then turned so that its incoming asymptote is
# parallel to the planned one's: both arrive from the same direction, and the
# lower one simply passes closer.
def approach_track(altitude_km: float, ref xs: vector[float, 1],
                   ref ys: vector[float, 1]) -> void:
    using SI:
        let gm: meter^3 / second^2 = _mars_gm();
        let v_inf: meter / second = _arrival_speed();
        let altitude: meter = altitude_km in kilometer;
        let target: meter = target_altitude_km in kilometer;
        let r_p: meter = _mars_radius() + altitude;
        let r_planned: meter = _mars_radius() + target;
        let ecc := 1. + r_p * v_inf * v_inf / gm;
        let ecc_planned := 1. + r_planned * v_inf * v_inf / gm;
        let turn: float = acos(-1. / ecc) - acos(-1. / ecc_planned);
        let semi_latus: meter = r_p * (1. + ecc);
        let n: int = xs.dimensions(0);
        for k in range(n):
            let nu: float = -1.2 + 2.4 * float(k) / float(n - 1);
            let r: meter = semi_latus / (1. + ecc * cos(nu));
            xs[k] = r.mag[kilometer] * cos(nu + turn);
            ys[k] = r.mag[kilometer] * sin(nu + turn);
        ::
    ::
::
```

The program that runs the cruise and passes the AMD file between them:

```buchar
# Mars Climate Orbiter: one impulse, two systems of units, and the file between
# them.
#
# Demonstrates: two modules written against two unit systems - `using GravFPS:`
# in one, `using SI:` in the other - the standard library's SI <-> GravFPS
# bridge, `show SI:` as a review that changes nothing, `rebase SI:` as the one
# block that makes a file honour its specification, and `.basemag` as the exact
# place a quantity stops carrying its unit.
#
# WHAT HAPPENED. Mars Climate Orbiter was launched on 11 December 1998 and lost
# on 23 September 1999, as it fired its engine to enter orbit. Throughout the
# cruise the thrusters unloaded the reaction wheels - angular momentum
# desaturations, AMD - and every one left a small push on the trajectory. The
# spacecraft team's ground software, SM_FORCES, computed those impulses and
# wrote them into the AMD file; the navigation team read the file and folded
# the pushes into its trajectory model. The interface specification required
# newton seconds. SM_FORCES wrote pound-force seconds. Navigation therefore
# credited each desaturation with 1 / 4.45 of what it delivered, and because
# the spacecraft's single, asymmetric solar array made desaturations 10 to 14
# times more frequent than expected, the small errors added up. The Mishap
# Investigation Board (Phase I report, 10 November 1999) placed the arrival
# about 170 km lower than planned: a periapsis near 57 km instead of 226 km,
# when the lowest survivable altitude was about 85 km.
#
# THE TWO PROGRAMS. `sm_forces.bu` is the ground software, written entirely in
# GravFPS - foot, slug, second, pound-force - and `navigation.bu` is the
# navigation software, written entirely in SI. Inside each, the compiler checks
# every quantity against its system: an impulse in the first is a
# `pound_force * second`, held as foot second^-1 slug, and in the second a
# `newton * second`, held as kilogram meter second^-1. They have the same
# physical dimension, and they are still different types. Handing one where the
# other is declared,
#
#     def apply_desaturation(impulse: quantity[newton * second]) -> void
#     using GravFPS:
#         let from_ground: quantity[pound_force * second] = 0.023;
#         apply_desaturation(from_ground);
#     ::
#
# is refused before anything runs, with
#
#     error: argument 1 to 'apply_desaturation': cannot pass
#     'quantity[foot*second^-1*slug]' where
#     'quantity[kilogram*meter*second^-1]' is expected
#
# and `tests/buchar/cases/compile/t1161_grav_fps_impulse_for_si/` pins that
# refusal down, golden and all. The 1999 failure is that call, made through a
# file.
#
# THE FILE IS WHERE THE UNIT DIED. Between the two programs there is only a
# column of numbers, here a `vector[float, n]` and, given a prefix, a text file.
# A number leaves the type system through `.basemag`, the magnitude in the base
# units of the system in force where it is read. In `small_forces_1999` that is
# GravFPS, so the file holds pound-force seconds. `small_forces_sis` is the same
# loop inside `rebase SI:`, where the system in force is SI, so the file holds
# newton seconds. The factor between them, 4.448222, is not written anywhere in
# this example: it is the bridge's rule for the foot times its rule for the
# slug, applied by the compiler to a quantity whose base units it knows. Both
# files are read by the same, correct navigation code.
#
# `show SI:` is the review the ground team could have run: it reads the same
# storage in SI and changes nothing. `rebase SI:` is the fix: it changes what
# `.basemag` means for the length of one block, then carries the quantity back.
#
# THE MODEL. Navigation aims at a 226 km periapsis and cannot correct for an
# impulse it does not know about. Each unmodelled velocity change dv, picked up
# on day t of the 286-day cruise, drifts the arrival by dv * (286 days - t)
# along the aim, and the hyperbola past Mars turns that miss into a periapsis
# altitude. That is first-order - no gravity acts on the difference and the
# drift is taken to point at the planet - and the per-event impulse is the one
# number fitted, so that the 1999 file reproduces the board's 57 km. The rest
# follows: the same bug at the planned desaturation rate costs 15 km, which is
# why it could hide, and the rebased file costs nothing. Navigation writes the
# hyperbola as an `expr`, and the compiler differentiates it in the aim: at
# the planned aim each kilometre of miss costs 0.778 km of periapsis, which
# turns the 1999 miss into the board's "about 170 km lower" without solving
# the hyperbola again.
#
# THE FIGURES. Run with one argument, a prefix, and the program also writes
# both AMD files as `<prefix>.amd_1999.txt` and `<prefix>.amd_sis.txt` - open
# them: nothing in either says what unit it is in - and draws
# `<prefix>.periapsis.svg`, the arrival altitude as it stood on each day of the
# cruise, and `<prefix>.approach.svg`, the planned and the 1999 approach past
# Mars.

import sm_forces;
import navigation;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# One row of the AMD file table.
def file_row(event: int, day: float, as_1999: float, as_sis: float) -> void:
    print("  " + fmt_right(str(event), 5) + fmt_right(fmt_fixed(day, 0), 6)
          + fmt_right(fmt_fixed(as_1999, 6), 18)
          + fmt_right(fmt_fixed(as_sis, 6), 23)
          + fmt_right(fmt_fixed(as_sis / as_1999, 6), 11));
::

# One row of the navigation table.
def reading_row(name: string, row: float) -> void:
    print("  " + fmt_left(name, 26) + fmt_right(fmt_fixed(row, 6), 10)
          + " N s" + fmt_right(fmt_fixed(delta_v_of_row(row), 6), 14)
          + " mm/s");
::

# One row of the arrival table, with its verdict.
def arrival_row(name: string, dv: float, miss: float, altitude: float) -> void:
    var verdict: string = "survives";
    if altitude < survival_altitude_km:
        verdict = "lost";
    ::
    if abs(altitude - target_altitude_km) < 0.05:
        verdict = "on target";
    ::
    print("  " + fmt_left(name, 32) + fmt_right(fmt_fixed(dv, 2), 9) + " mm/s"
          + fmt_right(fmt_fixed(miss, 1), 12) + " km"
          + fmt_right(fmt_fixed(altitude, 1), 9) + " km   " + verdict);
::

print("Example 09 - Mars Climate Orbiter: one impulse, two systems of units");
print(fmt_repeat("=", 78));
print("");

print("Denver - one desaturation, as the ground software holds it");
print("  (sm_forces.bu, written in `using GravFPS:`)");
review();
print("");

# The AMD file, twice. The two writers differ only in the `rebase SI:` block,
# and the program that calls them sees only numbers.
var file_1999: vector[float, amd_count];
var file_sis: vector[float, amd_count];
var days: vector[float, amd_count];
for k in range(amd_count):
    days[k] = amd_fired_on(k);
::
small_forces_1999(ref file_1999);
small_forces_sis(ref file_sis);

var lowest_ratio: float = file_sis[0] / file_1999[0];
var highest_ratio: float = lowest_ratio;
for k in range(amd_count):
    lowest_ratio = min(lowest_ratio, file_sis[k] / file_1999[k]);
    highest_ratio = max(highest_ratio, file_sis[k] / file_1999[k]);
::

print("The AMD file  (one number per desaturation, and no unit anywhere in it)");
print("  " + fmt_right("event", 5) + fmt_right("day", 6)
      + fmt_right("written in 1999", 18)
      + fmt_right("written in rebase SI:", 23) + fmt_right("ratio", 11));
print("  " + fmt_repeat("-", 63));
for k in range(3):
    file_row(k + 1, days[k], file_1999[k], file_sis[k]);
::
print("  " + fmt_right("...", 5));
file_row(amd_count, days[amd_count - 1], file_1999[amd_count - 1],
         file_sis[amd_count - 1]);
if lowest_ratio == highest_ratio:
    print("  all " + str(amd_count) + " rows in one ratio, "
          + fmt_fixed(lowest_ratio, 6) + " = one lbf s in N s");
::
print("");

print("Pasadena - navigation reads every row as newton seconds");
print("  (navigation.bu, written in `using SI:`)");
print("  " + fmt_left("row", 26) + fmt_right("read as", 14)
      + fmt_right("velocity change", 19));
print("  " + fmt_repeat("-", 59));
reading_row("written in 1999", file_1999[0]);
reading_row("written in rebase SI:", file_sis[0]);
print("  the thrusters delivered the second; the 1999 file credited the first");
print("");

# The arrival, for each file. Every event counted, then every twelfth: one
# twelfth as many desaturations is the rate the cruise was planned around.
let whole_cruise: float = cruise_days;
var dv: float = 0.;
var miss: float = 0.;
var miss_1999: float = 0.;
var altitude_1999: float = 0.;
var altitude_sis: float = 0.;
var altitude_planned: float = 0.;

print("Arrival at Mars, 23 September 1999  (the model)");
print("  aimed at a " + fmt_fixed(target_altitude_km, 0)
      + " km periapsis; the lowest survivable was about "
      + fmt_fixed(survival_altitude_km, 0) + " km");
print("  " + fmt_left("AMD file", 32) + fmt_right("unmodelled dv", 14)
      + fmt_right("B-plane miss", 15) + fmt_right("periapsis", 12)
      + "   outcome");
print("  " + fmt_repeat("-", 86));
dv, miss_1999, altitude_1999 = arrival(file_1999, file_sis, days, amd_count,
                                       1, whole_cruise);
arrival_row("written in 1999", dv, miss_1999, altitude_1999);
dv, miss, altitude_sis = arrival(file_sis, file_sis, days, amd_count, 1,
                                 whole_cruise);
arrival_row("written in rebase SI:", dv, miss, altitude_sis);
dv, miss, altitude_planned = arrival(file_1999, file_sis, days, amd_count, 12,
                                     whole_cruise);
arrival_row("1999, at the planned AMD rate", dv, miss, altitude_planned);
print("  the investigation board placed the real arrival near 57 km");
print("");

# The same loss to first order: navigation's periapsis formula differentiated
# in the aim by the compiler, evaluated at the planned aim, times the miss.
let slope: float = periapsis_slope();
print("To first order  (navigation's periapsis formula, differentiated by @d)");
print("  dr_p/db = " + periapsis_slope_formula());
print("  at the aim, " + fmt_fixed(slope, 3)
      + " km of periapsis per km of B-plane miss");
print("  " + fmt_fixed(miss_1999, 1) + " km of miss loses "
      + fmt_fixed(slope * miss_1999, 1) + " km to first order, "
      + fmt_fixed(target_altitude_km - altitude_1999, 1) + " km in full");

# THE FILES, named from the prefix in the first argument.
if argc() >= 1:
    let stem: string = argv(1);

    # The two AMD files, exactly as the navigation program would receive them.
    let w1 := savetxt(stem + ".amd_1999.txt", file_1999);
    let w2 := savetxt(stem + ".amd_sis.txt", file_sis);

    # The arrival altitude as it stood on each day of the cruise: on day d,
    # only the desaturations fired by then have pushed the spacecraft off.
    let samples: int = 144;
    var xs: vector[float, samples];
    var a_1999: vector[float, samples];
    var a_sis: vector[float, samples];
    var a_planned: vector[float, samples];
    for k in range(samples):
        let day: float = 2. * float(k);
        var ignored_dv: float = 0.;
        var ignored_miss: float = 0.;
        var reached: float = 0.;
        xs[k] = day;
        ignored_dv, ignored_miss, reached = arrival(file_1999, file_sis, days,
                                                    amd_count, 1, day);
        a_1999[k] = reached;
        ignored_dv, ignored_miss, reached = arrival(file_sis, file_sis, days,
                                                    amd_count, 1, day);
        a_sis[k] = reached;
        ignored_dv, ignored_miss, reached = arrival(file_1999, file_sis, days,
                                                    amd_count, 12, day);
        a_planned[k] = reached;
    ::
    var p: plot = plot_new(plot_options(
        width = 760., height = 460.,
        title = "periapsis altitude at Mars, as the trajectory stood on each day",
        xlabel = "day of the cruise  (11 December 1998 = 0)",
        ylabel = "periapsis altitude  (km)",
        xmin = 0., xmax = whole_cruise, ymin = 0., ymax = 320.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, xs, a_sis,
             curve_style(colour = "#3b6ea5", width = 2.),
             "AMD file written inside rebase SI:");
    plot_add(ref p, xs, a_planned,
             curve_style(colour = "#888888", width = 1.5, dash = "6,3"),
             "1999 file, desaturating at the planned rate");
    plot_add(ref p, xs, a_1999,
             curve_style(colour = "#c0392b", width = 2.),
             "AMD file as written in 1999");
    plot_epilog_line(ref p, 0., survival_altitude_km, whole_cruise,
                     survival_altitude_km, "#d68910", 1.);
    plot_epilog_text(ref p, 105., survival_altitude_km - 10.,
                     "about 85 km: the lowest survivable periapsis",
                     "#d68910", 11.);
    plot_epilog_text(ref p, 60., target_altitude_km + 8.,
                     "aimed at 226 km", "#3b6ea5", 11.);
    plot_epilog_point(ref p, whole_cruise, altitude_1999, 4.5, "#c0392b");
    plot_epilog_text(ref p, whole_cruise - 22., altitude_1999 - 12.,
                     fmt_fixed(altitude_1999, 0) + " km", "#c0392b", 12.);
    let s1: canvas_status = plot_write_svg(p, stem + ".periapsis.svg");

    # The two approaches past Mars, the planned one and the 1999 one, turned so
    # that the spacecraft comes in from the left over the top of the planet.
    let track_points: int = 241;
    var px: vector[float, track_points];
    var py: vector[float, track_points];
    var planned_x: vector[float, track_points];
    var planned_y: vector[float, track_points];
    var lost_x: vector[float, track_points];
    var lost_y: vector[float, track_points];
    approach_track(target_altitude_km, ref px, ref py);
    for k in range(track_points):
        planned_x[k] = py[k];
        planned_y[k] = px[k];
    ::
    approach_track(altitude_1999, ref px, ref py);
    for k in range(track_points):
        lost_x[k] = py[k];
        lost_y[k] = px[k];
    ::

    # Two arcs of the planet: its surface, and the lowest survivable altitude.
    let arc_points: int = 181;
    var surface_x: vector[float, arc_points];
    var surface_y: vector[float, arc_points];
    var floor_x: vector[float, arc_points];
    var floor_y: vector[float, arc_points];
    let mars_radius_km: float = 3389.5;
    for k in range(arc_points):
        let angle: float = pi * float(k) / float(arc_points - 1);
        surface_x[k] = mars_radius_km * cos(angle);
        surface_y[k] = mars_radius_km * sin(angle);
        floor_x[k] = (mars_radius_km + survival_altitude_km) * cos(angle);
        floor_y[k] = (mars_radius_km + survival_altitude_km) * sin(angle);
    ::
    var q: plot = plot_new(plot_options(
        width = 760., height = 460.,
        title = "the approach past Mars  (vertical scale stretched)",
        xlabel = "km along the approach", ylabel = "km from the centre of Mars",
        xmin = -2500., xmax = 2500., ymin = 3000., ymax = 4000.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, surface_x, surface_y,
             curve_style(colour = "#8e5b3a", width = 2.), "surface of Mars");
    plot_add(ref q, floor_x, floor_y,
             curve_style(colour = "#d68910", width = 1., dash = "4,3"),
             "85 km above it");
    plot_add(ref q, planned_x, planned_y,
             curve_style(colour = "#3b6ea5", width = 2.),
             "planned: periapsis 226 km");
    plot_add(ref q, lost_x, lost_y,
             curve_style(colour = "#c0392b", width = 2.),
             "with the 1999 AMD file: periapsis "
             + fmt_fixed(altitude_1999, 0) + " km");
    let s2: canvas_status = plot_write_svg(q, stem + ".approach.svg");

    print("");
    print("Files");
    if w1 == io_success:
        print("  " + fmt_left(stem + ".amd_1999.txt", 40)
              + "the AMD file as written in 1999");
    ::
    if w2 == io_success:
        print("  " + fmt_left(stem + ".amd_sis.txt", 40)
              + "the AMD file written inside rebase SI:");
    ::
    if plot_ok(s1):
        print("  " + fmt_left(stem + ".periapsis.svg", 40)
              + "the arrival altitude, day by day");
    ::
    if plot_ok(s2):
        print("  " + fmt_left(stem + ".approach.svg", 40)
              + "the two approaches past Mars");
    ::
::

# Output:
#
#   Example 09 - Mars Climate Orbiter: one impulse, two systems of units
#   ==============================================================================
#
#   Denver - one desaturation, as the ground software holds it
#     (sm_forces.bu, written in `using GravFPS:`)
#                                     .basemag   as printed
#     ----------------------------------------------------------------------------
#     net thrust                      0.100000    0.1 [pound_force]
#     on-time                         0.230000    0.23 [second]
#     impulse = thrust * on-time      0.023000    0.023 [foot*second^-1*slug]
#     the impulse, read in show SI:   0.102309    0.102309 [meter*kilogram*second^-1]
#     1 foot, read in SI              0.304800    0.3048 [meter]
#     1 slug, read in SI             14.593903    14.5939 [kilogram]
#     1 lbf s, read in SI             4.448222    4.44822 [meter*kilogram*second^-1]
#     foot rule * slug rule           4.448222
#
#   The AMD file  (one number per desaturation, and no unit anywhere in it)
#     event   day   written in 1999  written in rebase SI:      ratio
#     ---------------------------------------------------------------
#         1     2          0.023000               0.102309   4.448222
#         2     4          0.023000               0.102309   4.448222
#         3     6          0.023000               0.102309   4.448222
#       ...
#       142   284          0.023000               0.102309   4.448222
#     all 142 rows in one ratio, 4.448222 = one lbf s in N s
#
#   Pasadena - navigation reads every row as newton seconds
#     (navigation.bu, written in `using SI:`)
#     row                              read as    velocity change
#     -----------------------------------------------------------
#     written in 1999             0.023000 N s      0.036050 mm/s
#     written in rebase SI:       0.102309 N s      0.160359 mm/s
#     the thrusters delivered the second; the 1999 file credited the first
#
#   Arrival at Mars, 23 September 1999  (the model)
#     aimed at a 226 km periapsis; the lowest survivable was about 85 km
#     AMD file                         unmodelled dv   B-plane miss   periapsis   outcome
#     --------------------------------------------------------------------------------------
#     written in 1999                     17.65 mm/s       218.1 km     57.2 km   lost
#     written in rebase SI:                0.00 mm/s         0.0 km    226.0 km   on target
#     1999, at the planned AMD rate        1.49 mm/s        19.6 km    210.8 km   survives
#     the investigation board placed the real arrival near 57 km
#
#   To first order  (navigation's periapsis formula, differentiated by @d)
#     dr_p/db = b / (sqrt(b * b / (l * l) + 1) * l)
#     at the aim, 0.778 km of periapsis per km of B-plane miss
#     218.1 km of miss loses 169.8 km to first order, 168.8 km in full
#
# The first table is the ground software checking itself. Its impulse is a
# pound-force second, held as foot second^-1 slug, and `show SI:` reads the
# same storage as 0.102309 newton seconds without moving it. The last three
# rows are where that factor comes from: the bridge maps the foot to 0.3048 m
# and the slug to 14.5939 kg, and a pound-force second is one of each per
# second, so it is 0.3048 * 14.5939 = 4.448222 N s.
#
# Navigation's code is the same for both files and correct for both: it reads
# each row as the specification says. From the 1999 row it infers 0.036 mm/s
# per desaturation, where the thrusters delivered 0.160 mm/s. The missing
# 0.124 mm/s, 142 times over and drifting for the rest of the cruise, moves the
# aim 218 km towards the planet, and the hyperbola past Mars turns that into a
# periapsis of 57 km. One twelfth as many desaturations - the rate the cruise
# was planned for - would have cost 15 km, which a later correction absorbs.
#
# The last table checks that answer a second way. The compiler differentiates
# navigation's periapsis formula in the aim, and at the planned aim the
# derivative is 0.778: 218.1 km of miss times 0.778 is 169.8 km lower, against
# 168.8 km from the full hyperbola - the board's "about 170 km". The two differ
# by a kilometre because the slope eases as the aim falls.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the files are named from; without it the program
prints its tables and writes nothing. It prints:

```text
Example 09 - Mars Climate Orbiter: one impulse, two systems of units
==============================================================================

Denver - one desaturation, as the ground software holds it
  (sm_forces.bu, written in `using GravFPS:`)
                                  .basemag   as printed
  ----------------------------------------------------------------------------
  net thrust                      0.100000    0.1 [pound_force]
  on-time                         0.230000    0.23 [second]
  impulse = thrust * on-time      0.023000    0.023 [foot*second^-1*slug]
  the impulse, read in show SI:   0.102309    0.102309 [meter*kilogram*second^-1]
  1 foot, read in SI              0.304800    0.3048 [meter]
  1 slug, read in SI             14.593903    14.5939 [kilogram]
  1 lbf s, read in SI             4.448222    4.44822 [meter*kilogram*second^-1]
  foot rule * slug rule           4.448222

The AMD file  (one number per desaturation, and no unit anywhere in it)
  event   day   written in 1999  written in rebase SI:      ratio
  ---------------------------------------------------------------
      1     2          0.023000               0.102309   4.448222
      2     4          0.023000               0.102309   4.448222
      3     6          0.023000               0.102309   4.448222
    ...
    142   284          0.023000               0.102309   4.448222
  all 142 rows in one ratio, 4.448222 = one lbf s in N s

Pasadena - navigation reads every row as newton seconds
  (navigation.bu, written in `using SI:`)
  row                              read as    velocity change
  -----------------------------------------------------------
  written in 1999             0.023000 N s      0.036050 mm/s
  written in rebase SI:       0.102309 N s      0.160359 mm/s
  the thrusters delivered the second; the 1999 file credited the first

Arrival at Mars, 23 September 1999  (the model)
  aimed at a 226 km periapsis; the lowest survivable was about 85 km
  AMD file                         unmodelled dv   B-plane miss   periapsis   outcome
  --------------------------------------------------------------------------------------
  written in 1999                     17.65 mm/s       218.1 km     57.2 km   lost
  written in rebase SI:                0.00 mm/s         0.0 km    226.0 km   on target
  1999, at the planned AMD rate        1.49 mm/s        19.6 km    210.8 km   survives
  the investigation board placed the real arrival near 57 km

To first order  (navigation's periapsis formula, differentiated by @d)
  dr_p/db = b / (sqrt(b * b / (l * l) + 1) * l)
  at the aim, 0.778 km of periapsis per km of B-plane miss
  218.1 km of miss loses 169.8 km to first order, 168.8 km in full

Files
  results/main.amd_1999.txt               the AMD file as written in 1999
  results/main.amd_sis.txt                the AMD file written inside rebase SI:
  results/main.periapsis.svg              the arrival altitude, day by day
  results/main.approach.svg               the two approaches past Mars
```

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

![The periapsis altitude at Mars as the trajectory stood on each day of the cruise: the rebased file stays on the 226 km aim, the 1999 file falls through the 85 km survival line around day 170 and arrives at 57 km, and the same file at the planned desaturation rate drifts only to 211 km.](../../../../../examples/buchar/physics/09_mars_climate_orbiter/results/main.periapsis.svg)

*Figure 1.* The periapsis altitude at Mars as the trajectory stood on each day of the cruise: the rebased file stays on the 226 km aim, the 1999 file falls through the 85 km survival line around day 170 and arrives at 57 km, and the same file at the planned desaturation rate drifts only to 211 km.

![The planned approach and the 1999 approach past Mars, each arriving from the same direction; the 1999 track passes below the 85 km line. The vertical scale is stretched so that the 170 km between the two periapses is visible.](../../../../../examples/buchar/physics/09_mars_climate_orbiter/results/main.approach.svg)

*Figure 2.* The planned approach and the 1999 approach past Mars, each arriving from the same direction; the 1999 track passes below the 85 km line. The vertical scale is stretched so that the 170 km between the two periapses is visible.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
