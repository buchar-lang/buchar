<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-8 - `symbolic/` and `data/`, and the corpus closes

**Commit:** `fda1a532` (2026-09-13)

Twelve programs: eight under `examples/buchar/symbolic/` where every answer
is computed while the compiler runs, and four under `examples/buchar/data/`
where values go out to files and come back. The corpus is now 33 BUCHAR
examples across five bundles and the campaign is complete. No compiler source
changed, as the phase contract said it would not.

`symbolic` had to answer *what can the compiler work out before the program
runs*, so each example prints both a symbolic result and a number derived from
it: a derivative as text, as LaTeX and as a folded constant; a Taylor series
run against the library `exp`; Bonnet's recurrence replayed four times into
straight-line polynomials; the quadratic formula specialised to two equations;
four antiderivatives differentiated back; and a binomial table built by
`@table` and `@product`.

**Two of the eight are `math/` examples rewritten to derive what they had
written by hand**, and carry `_symbolic` in their names. `07` is
`math/01_newton_raphson` with the derivative parameter removed: the caller
supplies f, `@d` supplies f', and the two cannot disagree - which answers the
weakness `math/01` states about itself, that nothing can check a supplied
derivative "short of the symbolic machinery `examples/buchar/symbolic/` uses".
It also measures what a wrong derivative costs, since that is now demonstrable
rather than hypothetical: one mistyped digit demotes Newton's method from
quadratic to linear convergence at rate |1 - f'(r)/g'(r)| = 0.098, reaching the
same root in 15 steps instead of 5.

`08` is `math/02_quadrature_compare`, whose header derives a third derivative
by hand across three lines of comment to explain why Simpson's rule converges
at sixth order on 4/(1+x^2). `@d[x:3]` reaches the same expression -
`-192x^3/(x^2+1)^4 + 96x/(x^2+1)^3`, character for character - and `@init`
folds its boundary difference to exactly 0. Taken further than the sibling
does, the Euler-Maclaurin leading term built from those folded constants
predicts the errors the quadrature has not yet made: 4.06901e-05 against a
measured 4.06901e-05, 3.49585e-05 against 3.49584e-05, and 5.68987e-10 against
5.6897e-10 - agreeing to 7e-10, 4e-06 and 3e-05 relative. The measurements
themselves reproduce `math/02`'s numbers exactly, the rules being copied
unchanged.

`data` had to answer *how do I get values in and out*,
which meant `savetxt`/`loadtxt`, `savebin`/`loadbin`, `binwriter`/`binreader`
and `textreader`, with every `io_status` bound and tested rather than dropped.

**One limitation shaped the whole symbolic bundle, and it was found by writing
it.** A symbolic formal cannot be handed to a call. `expr g(x) = sin(x);`
declares, differentiates and renders correctly, but evaluating `g(0.5)` is
refused with *'x' has a type that cannot be given program-lifetime storage*;
passing the formal to a user `def` instead answers *'expr_var' cannot be passed
as 'float'*, which names the mechanism - at the expansion site the formal is
still a symbol, not a value. A polynomial body has no call in it and evaluates
normally, so `02`, `03`, `04` and `06` run their results at run time while `01`
folds its derivative at compile time through `@init`.

That turned out to suit the bundle rather than damage it. `01`'s thesis is that
the work leaves no run-time cost, and `@init[x = 0.5](df)` emitting the constant
0.6988211790767962 demonstrates it better than a run-time call would have. But
the constraint is real, it is not written down anywhere, and it is now a finding
in `todo.md` with no phase code. Its natural spelling - differentiate a function
and call the derivative - does not work, and an author who does not know that
loses an hour to a diagnostic about storage lifetimes.

**Three smaller findings, each of which changed a file.**

- **`savebin` and `loadbin` refuse an `enum`**, and a record holding one with
  it, at compile time and from both directions. `02_binary_roundtrip` was
  written with a `quality` enum field and had to store the ordinal as an `int`
  instead. Every other field kind round-tripped - `string`, `bool`, `int`,
  `float`, `complex`, a nested `array` - so the gap is exactly one type wide.
- **BUCHAR cannot write a `string` to a file.** `print` goes to the console,
  `savetxt` and `textwriter` take numbers, and `writebytes` takes a
  `dynarray[uint8, n]`; `writeraw` on a `string` is refused by name and on a
  `string[n]` writes the length field beside the payload. `04_text_rows` needs a
  file "something else wrote", so it manufactures one: eight bytes of comment
  header through `writebytes`, then `savetxt`'s own bytes read back through
  `readbytes` and appended. That is a fair demonstration of the raw byte door,
  but it is a workaround for a missing one.
- **`file.size` on a closed handle does not report the file.** Asking for it
  after `close()` gave -1, which silently made a byte count come out at 7
  instead of 31. Consistent with *every call on a closed handle answers
  io_closed and does nothing*, and worth knowing because `size` reads as a
  property rather than a call.

**`@select` is lazy, which is what makes a compile-time table practical.**
`06_compile_time_table` needs `C(n, 0)`, whose factorial is an empty product,
and an empty range is refused outright - *'step' runs away from the end of the
range*. `@select(k == 0, 1, @product[i = 1..k](i))` works because the unchosen
branch is never formed, not merely never used. The guide says an unchosen branch
may hold a listing; it may also hold an expression that would not compile.

## Files changed

- `examples/buchar/symbolic/` - eight new example directories:
  `01_differentiate`, `02_taylor_series`, `03_legendre_recurrence`,
  `04_solve_and_substitute`, `05_integrate`, `06_compile_time_table`,
  `07_newton_raphson_symbolic`, `08_quadrature_compare_symbolic`. The last two
  are `math/01` and `math/02` rewritten around `@d`; they continue the bundle's
  numbering rather than repeating the `math/` numbers, since a bundle's numbers
  are its own reading order.
- `examples/buchar/data/` - four new example directories: `01_text_table`,
  `02_binary_roundtrip`, `03_record_stream`, `04_text_rows`.
- Each is one `main.bu`; none needs a second file or a `stdin.txt`, and each
  writes only into the working directory it is run from and removes what it
  wrote.
- `examples/README.md` - `symbolic/` and `data/` added to the tree, the
  question each bundle answers stated beside the other three, and the
  `_symbolic` naming explained.
- `docs/todo.md` - the `7-8` queue entry removed, with the release-path row, the
  examples-scheduling paragraph, the third-worktree note and the wave narrative
  updated for a corpus that is now complete; the symbolic-formal and `enum`
  findings added under *findings with no phase code*.
- `docs/references/phases/buchar-examples.md` - deleted. The campaign is
  complete and no successor inherits it; what survives is this entry and the
  corpus itself.

## Generated files regenerated

None. The phase adds no C++, no canonical grammar or JSON, and nothing under
`out/generated/` is derived from an example, so no `bucle gen` and no
`bucle submit` is implicated. Both release trees were already built at this
branch's baseline and were used as they stood. `phase_index.md` regenerated.

## Validated

- `python tests/examples/check_examples.py --build dev`: **43 of 43 passed**
  (33 BUCHAR, 5 PASCALLI, 5 BUBAS), up from 31 before the phase.
- `--build stable`, filtered to each new bundle: 8 of 8 and 4 of 4, so neither
  is Dev-only.
- **The checker was shown failing on this bundle, on both of its arms.**
  Replacing an integrand in `05` with `@integrate[x](sin(x)*cos(x))` reported
  `FAILED (1 of 1)` and quoted the decline - which also confirms that file's
  claim about the integrator's scope. Adding an out-of-range read to `03`
  reported the run-time arm, *dynarray index 99 out of range [0, 3)*. Both files
  were restored and re-verified.
- **Every example's printed output was compared line for line with its
  `# Output:` block by a script**, which extracts the block, runs the built
  executable and diffs: 12 of 12 match exactly, exit 0, 14 to 54 lines each. The
  checker asserts nothing about output, so this is a separate check, and it is
  mechanical rather than by eye.
- All twelve executables were also run directly from a shell, each exiting 0
  with the same line counts. `bucle run` reports a teardown crash to a parent
  process as a clean exit, so a result collected only through `subprocess` would
  not have ruled one out.
- **All twelve run leak-free under `--heaptrc`**: 49, 50, 86, 80, 96, 152, 174,
  164, 157, 121, 501 and 8211 allocations, every one freed, `live=0` throughout.
  `data/04` streams 2000 rows through a `textreader` and is where a per-row leak
  would have shown.
- Every printed number checked against its reference: the derivative
  2x sin x + x^2 cos x folded at four points and agreeing bit for bit with the
  hand-written run-time transcription; the order-8 Taylor error 3.05862e-6 at
  x = 1 against the tail sum, and its ratio to 1/9! at 1.10991 against the exact
  1 + 1/10 + 1/110; Legendre P_2..P_5 matching the textbook coefficients with
  P_n(1) = 1 and P_n(-1) = (-1)^n exactly and the normalisations 2/5, 2/7, 2/9,
  2/11; the golden ratio 1.618033988749895 with phi^2 - phi - 1 = 0 and all four
  quadratic residuals zero; four antiderivatives recovered and four definite
  integrals exact with total error 0; the binomial row {1,6,15,20,15,6,1}
  summing to 64 with (1+x)^6 agreeing at seven points; a 12-value float matrix
  round-tripping through text with every value identical; a record round-tripping
  across six field types; 100 stream records with |x - cos t| = 0 and energy
  drift one ulp; and a streamed sum of squares equal to
  (n-1)n(2n-1)/6 = 2664667000 and to what `loadtxt` computes over the same
  file. For the two derived examples: three roots reached with error 0 against
  sixteen-digit references, including 3 exactly from a factored cubic never
  expanded by hand; and three Euler-Maclaurin error predictions matching
  `math/02`'s own measured errors to between 7e-10 and 3e-05 relative, with
  the fourth bracket exactly 0.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`.
- No compiler build and no language harness run: the phase adds no C++ and
  touches no language tree, which is what the specification says these phases
  cost.

## Remaining risk

None to the compiler, which is unchanged.

The symbolic-formal limitation above is the one thing a reader of this phase
should carry forward. It is recorded in `todo.md` because it has no phase code
and is a genuine defect in the natural spelling of a common operation, not
merely an authoring preference; a fix is BUCHAR-3 work and would make
`01_differentiate`'s compile-time framing a choice rather than the only route.

`02_taylor_series`, `03_legendre_recurrence` and `06_compile_time_table` print
floating-point measurements to six figures, so a future change to the symbolic
simplifier's ranking could alter a printed spelling - `@simplify` returned
Horner form for the Legendre polynomials without being asked, and it is not
contractually obliged to keep doing so - and make a trailing comment stale
without making any example wrong. The output-comparison script above is how that
is caught, and it has to be re-run rather than assumed.

The `data` examples write files into whatever directory they are run from and
remove them at the end. Run from the repository root by hand rather than through
the checker, they would leave `table.txt`, `measurement.bud` and the rest
between the write and the remove, and would leave them permanently if killed
in between. The checker runs each example in its own output directory, so this
costs nothing there.
