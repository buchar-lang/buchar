<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-6 - `physics/`, where dimensions earn their keep

**Commit:** `6f49b815` (2026-09-12)

Eight programs under `examples/buchar/physics/`, each computing a number a
reader can check against a reference and asserting nothing about its own
output. The bundle is the answer to "why not write this in Python": every
example is a calculation a reader has done before in a language that could not
check it, and the checking is visible from the side that runs.

**The specification's spelling for `physics/02` does not parse, and it is stale
documentation rather than a finding.** The row specified
`expr power(f: newton, v: meter/second) = f * v;`, which
`expr_formals_opt` rejects. That an `expr` formal carries no type is designed
and deliberate: physical units on a symbolic formal are obsolete and unwanted,
each formal takes the dimension of the argument supplied at the call site, and
the result follows from the body. `language_ai_guide.md` says so plainly -
*formals are bare untyped names* - and lists `expr bad(l: meter) = l - L0;` as
an error. The row was written from the retired
`let ke(m: kilogram, ...) -> joule =` spelling that `7-5` itself measured as
dead, and is corrected here.

**A second site still documented the obsolete form, and that one mattered.**
`docs/languages/buchar/language_contract.md` asserted that "symbolic formals
also use `type_expr`, so physical quantity types are accepted there" and carried
`expr kinetic_energy(m: mass, v: length / time) -> energy = ...` as a valid
example - a canonical design document contradicting both the grammar and the AI
guide. It is rewritten: function signatures take `type_expr`, an `expr` does
not, with a runnable bare-formal example and the two spellings that are errors.

The example is `expr mechanical(f, v) = f * v;`, bound once at a thrust and a
speed and again at a drag and a cruise, which demonstrates the inference rather
than working around it.

**`06_unit_conversion` needed a tuple, not a single-target rewrite.** The
specification called for rewriting `mass, dist = 1.5 * mass, 1.5 * dist;` into
two assignments "so it compiles". The real problem is one pair of parentheses:
a bare comma list is not a tuple expression, and
`payload, reach = (1.5 * payload, 1.5 * reach);` compiles with everything else
unchanged. So `physics/03` restores the retired example with the line it was
written with, and its header states the rule. Multiple-target assignment exists
in BUCHAR; the right-hand side has to be a tuple.

**Four constraints the bundle met, which `7-7` and `7-8` inherit.**

- A `def` cannot be declared inside a `using` block. A dimensioned function is
  written at the top level and spells its types `quantity[meter/second]` rather
  than through the abstract `length`/`time` names, which exist only inside a
  system scope.
- **A top-level constant whose type is a quantity cannot be read from inside a
  `def`**, though a `float` global can. The compiler refuses it and names the
  remedy - *pass it as a parameter* - so this is a documented restriction rather
  than a silent wrong answer, and `07_blackbody` passes `sigma` in and quotes
  the diagnostic in its header. It reproduces in five lines and was checked
  against a `float` global to be sure the quantity type is what makes the
  difference.
- `view[...]` and `mag[...]` take a simple unit name, which is the one
  restriction in this list that is not a defect.
  There is no `flux.mag[watt/meter^2]`; a compound dimension is printed through
  `.basemag`, or given a name of its own with `dim`, which is what
  `07_blackbody` does to turn `[kilogram*second^-3]` into `[irradiance]`.

## The `exp` argument check was wrong, and is fixed here

`06_rc_circuit` was written around a restriction that turned out to be a defect,
and the phase took the compiler fix rather than teaching the workaround.

`exp(elapsed / tau)` was refused. A ratio of two times cancels to a
`PhysicalQuantity` carrying an empty dimension vector, and
`hook_buchar_math_fn_dimensionless_check` branched on the type's **kind** alone
and never reached its dimension. The diagnostic was its own evidence: it
interpolated `dimStr(dimVec)`, which renders `dimensionless`, and rejected it
anyway - *argument to 'exp' must be dimensionless; quantity [dimensionless] is
not allowed*.

**The compiler already disagreed with itself.** The `^` operator has always
accepted exactly this value as an exponent; the dimensionless-base branch of the
`"^"` case permits `e^(x/lambda)` by testing `rv.empty()`. So `base^ratio`
evaluated to 7.38906 and `exp(ratio)` was a compile error, for one value. That
`^` evaluated it also proves a dimensionless quantity is already a plain `f64`
at the value level, so nothing below semantics was in the way.

The fix is one arm in that hook: an empty dimension vector is accepted and the
call keeps the result type the builtin table gave it. It is a language-owned
sem hook shared by both modes, so no registration changed and no canonical JSON
moved. `sqrt` keeps its separate contract - it accepts a dimensioned argument
and halves the exponents - and a genuinely dimensioned argument is still
refused, which is the check's actual purpose.

**This is C++, which `7-6`'s contract excluded.** The phase was specified to add
none, and adding it was the maintainer's call, taken when the inconsistency was
put to them rather than assumed. `06_rc_circuit` now reads `exp(-(elapsed / tau))`
with no cast, and its header teaches the rule that survives - the requirement is
on the dimension, not on the spelling of the type - quoting the refusal of
`exp(-elapsed)` instead, which is the mistake worth catching.

**Every quoted diagnostic was produced, not remembered.** Five examples quote in
their header the message the compiler gives when the calculation is written
wrongly. Each was obtained by making that exact edit to that exact file and
running it: the dropped square in `04` (`cannot initialize 'meter' from
'quantity[second]'`), the mistyped exponent in `05`
(`'quantity[meter^(-1/2)*second]'`), the dimensioned `exp` argument in `06`,
the quantity global in `07`, the joule-for-watt annotation in `02`,
`load / store` in `06`, and `span^2` for `span^3` in `08`.

A review pass re-derived every header claim against the compiler and corrected
six that had been written from expectation. `sqrt` does take a dimensioned
argument and halves its exponents, so `05` uses it and drops the claim that it
would refuse one. BUCHAR does have multiple-target assignment. A `quantity`
global is not readable inside a `def`. `06` had said the annotation on `tau`
catches the resistor and capacitor being "the wrong way round" - multiplication
is commutative, so that is the one variation which is not a mistake, and the
text now names `load / store` and quotes what it gives. `01` had said a
dimensioned value exists only inside a `using` block, which the top-level
constants in `05` and `07` disprove, and had called the standard library's unit
count "several hundred" against an actual 137 units and 25 dimension names.
`08` had claimed three exponents would have to be wrong together; one is
enough, and the file now shows which.

## Files changed

- `examples/buchar/physics/` - eight new example directories: `01_units_tour`,
  `02_dimension_safety`, `03_si_to_cgs`, `04_projectile`, `05_orbital_period`,
  `06_rc_circuit`, `07_blackbody`, and `08_beam_deflection`. Each is one
  `main.bu`; none needs a second file or a `stdin.txt`.
- `examples/README.md` - `physics/` added to the tree; the bundle's question
  stated; a paragraph on the quoted diagnostics and where the refusal is
  actually proved.
- `languages/buchar/sem/src/json_hooks.cpp` -
  `hook_buchar_math_fn_dimensionless_check` accepts an argument whose dimension
  vector is empty, instead of rejecting every `PhysicalQuantity` on kind alone.
  One arm; no new hook, so no `json_hooks.hpp` declaration and no pass-plan or
  `buchar_sem.json` change.
- `tests/buchar/cases/compile/t1062_math_fn_dimensionless_quantity_arg/` - new;
  `exp`, `sin`, `ln` and `sqrt` on a cancelled ratio, asserting `base^ratio` and
  `exp(ratio)` agree, which is the invariant the defect broke.
- `tests/buchar/cases/compile/t1063_math_fn_dimensioned_arg_still_refused/` -
  new; `expect_error`, proving a length is still refused.
- `docs/languages/buchar/language_contract.md` - the symbolic-formal passage
  rewritten; it documented the retired typed-`expr` spelling as valid.
- `docs/references/phases/buchar-examples.md` - status; `7-6` marked landed
  with the four inherited constraints; rows 01, 02, 03, 06, and 08 corrected
  where the phase found the specification wrong or incomplete.
- `docs/todo.md` - the queue entry rewritten for `7-7` .. `7-8`, with the
  `expr`-formal and tuple-assignment rules added as carried-forward
  constraints; `7-6` removed from the wave table, the release-path table, and
  the parallel-worktree note.

## Generated files regenerated

None. The compiler change is a handwritten language sem hook; no canonical
grammar or JSON moved, so nothing under `out/generated/` is derived from it and
no `bucle submit` is implicated. `idempotence --language buchar --build dev`
confirms the 66 indexed files still match the stable tree.

Both build trees were nevertheless rebuilt before any authoring, and this is
worth recording rather than passing over. Both predated the `3-12` merge this
branch is based on, so neither parsed a dotted `import physics.units.si_units;`
- the first probe failed at the `.`, on Dev and on Stable alike. `out/generated/`
is untracked and per-worktree, so a clean branch routinely carries products from
an older baseline. Stable was rebuilt first (it compiles from the submitted
`languages/` tree and needs no generated input), then `bucle gen` was run for
`buchar`, `pascalli`, and `bubas`, then Dev. Both rebuilt without warnings. The
phase required no build; authoring against a compiler that predates the branch
would have measured the wrong language.

## Validated

- `python tests/examples/check_examples.py --build dev`: **26 of 26 passed**
  (16 BUCHAR, 5 PASCALLI, 5 BUBAS), up from 18 before the phase.
- `python tests/examples/check_examples.py --build stable`: 26 of 26 passed.
- **The checker was shown failing on the new bundle, not only passing.** With
  `a^3` changed to `a^2` in `05_orbital_period`, the run reported
  `FAILED (1 of 8)` and quoted the dimension error, which is also the claim that
  example's header makes; the file was then restored and re-verified. A checker
  that has only ever passed has not been shown to gate anything.
- **Every example's printed output was compared with the trailing comment it
  promises**, for both trees, running the native executable the checker built
  rather than the JIT: 8 of 8 match line for line, exit 0. The checker asserts
  nothing about output, so this is a separate check and had to be made one.
- All eight executables were also run directly from a shell, each exiting 0.
  `bucle run` reports a teardown crash to a parent process as a clean exit, so a
  result collected only through `subprocess` would not have ruled one out.
- Every printed number checked against its reference: Mercury 87.97 d, Venus
  224.70 d, Earth 365.26 d, Mars 686.96 d; the Sun's photosphere at 6.294e7
  W/m^2 and a luminosity of 3.828e26 W; a 20 m/s launch reaching 40.79 m at 45
  degrees and 246.9 m on the Moon; an RC curve at 63.21%, 95.02% and 99.33% of
  supply after one, three and five time constants; a 6.25 mm beam tip
  deflection and a side-laid ratio of exactly 2.25; and `T^2/a^3` agreeing to
  six digits with `4*pi^2/GM`.
- **BUCHAR compile parity, Dev: 1043 of 1043, 0 failed** - the full suite, both
  modes, after the `exp` fix. Stable hardcoded: 1043 of 1043. BUCHAR frontend
  parity 2 of 2.
- PASCALLI compile parity 104 of 104; BUBAS compile parity 18 of 18 and frontend
  parity 16 of 16 - unchanged, as expected, since the edit is inside
  `languages/buchar/`.
- `python tests/harness/test.py idempotence --language buchar --build dev`: OK,
  66 indexed files Dev/Stable-equivalent.
- The two new cases were written before the goldens and accepted through
  `test.py update --case ... --write-missing`, which is parity-gated, so neither
  golden records a dynamic/hardcoded disagreement.
- The fix was checked against what it must NOT change: `sqrt` still halves a
  dimensioned argument (`sqrt(16 meter^2)` is `4 [meter]`), a dimensioned
  argument to `exp` or `sin` is still refused, and a plain `float` argument is
  unaffected.
- `python tests/docs/validate_agent_docs.py` OK;
  `python tests/docs/generate_phase_index.py` regenerated; `git diff --check`
  clean.

## Remaining risk

**Jupiter's period is 0.08% above its published value, and the file says so.**
`gm_sun` is the Sun's gravitational parameter alone, while the two-body period
depends on `G(M + m)`; Jupiter is about a thousandth of a solar mass, which is
the size of the discrepancy. The prose states this rather than choosing a
lighter planet, because a reader comparing against a fact sheet will find it
either way and the explanation is the interesting part. The other four planets
are light enough for it not to show at six digits.

**`physics/01` does not demonstrate `show`**, which its specification row named.
`show` needs a second system and a complete `rules` set, and declaring one in
`01` would have duplicated the whole of `03`, which exists to contrast `show`
with `rebase`. `01`'s header points at `03` instead, and the specification row
is amended to record the move. This is a deviation from the specification as
written.

**Numeric columns in three tables are ragged.** `print` separates its arguments
with one space and does not format columns, so a one-character number sits left
of a two-character one. `04` and `07` were adjusted to avoid it - two-digit
angles, names padded to a common width - and `08`'s span column still shows it.
Fixing it properly needs formatted output, which the language does not yet have
and this phase should not invent.

**The `exp` fix widened the phase past its contract, on instruction.** `7-6` was
specified to add no C++, and it now carries a sem-hook change and two test
cases. The alternative was to file the defect and ship an example teaching a
workaround for it, which would have put a wrong lesson in the corpus for as long
as the fix waited. The blast radius is one `else if` arm and the full BUCHAR
suite passes in both modes, but the phase is no longer the collision-free
example-only column the wave plan classifies it as - a later phase touching
`json_hooks.cpp` would have collided with it.

**The `mathFnsRequiringDimensionless` set carries only three members into
standing coverage.** The fix corrects all 14 at once, and `t1062` exercises
`exp`, `sin` and `ln`. The remaining eight callable members - `cos`, `tan`,
`asin`, `acos`, `atan`, `log10`, `expm1`, `log1p` - were each run once on a
cancelled ratio and all returned the right number, so no defect is outstanding,
but a hand check from a shell is not coverage. Filed as `BUCHAR/TESTS-1`.

That audit also turned up two things it did not fix. **Three names in the set
are not callable builtins at all** - `log`, `log2` and `atan2` each answer
`is not callable` - so the set names checks that reach no call site. And **the
hook reads only the first `ARGS` entry**, while the Symbolic VM's path in
`symbolic_pass.cpp` loops over every argument; that asymmetry is unreachable
while `atan2` is unbound and becomes a silent gap the moment it is bound. Both
are carried by `BUCHAR/TESTS-1` rather than resolved here, because binding a
builtin or changing an arity contract is not example work.

**The wave table was re-shuffled, which is a maintainer's call.** `7-6` held
column B of wave 1; with it landed, `7-7` and `7-8` were moved up one wave each
and column B empties from wave 4. DT1 required removing the landed phase from
those tables, and leaving wave 1's column B empty would have wasted the column
the plan exists to fill. The ordering constraint the plan turns on - the two
class-B phases in separate waves - is untouched.

**One defect remains open and the corpus depends on it staying visible** -
`BUCLE/CALLBIND-1`, the forward-call miscompilation. Every `def` in this bundle
is declared before its callers, so no example is affected, but a reader who
writes the natural shape will meet it. `basic/08_modules/stats.bu` remains the
one place in the tree that documents it.
