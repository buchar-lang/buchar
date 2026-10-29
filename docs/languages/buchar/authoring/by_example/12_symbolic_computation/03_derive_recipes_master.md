<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/12_symbolic_computation/03_derive_recipes.md"} -->
# Recipes while compiling

An `expr` holds one formula. A `derive` holds a way of making formulas: a
recipe of algebra and calculus steps, written once, which the compiler replays
for every expression it is given while the program compiles. Here one recipe
derives the steps of Newton's and Halley's methods, and two replays turn it
into root finders for two different equations.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_12_derive_recipes/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_12_derive_recipes/main.bu"} -->

## How it works

- `derive root_steps(f, x) -> (newton, halley):` declares a recipe with two
  formals, the equation `f` and its variable `x`, and two outputs. `::`
  closes it.
- Each line of the body is a step: `df` and `d2f` are the first and second
  derivatives, and `newton` and `halley` are the two update formulas built
  from them. `df` and `d2f` are local to the recipe; only the names after
  `->` leave it.
- `expr {sqrt2_newton(x), sqrt2_halley(x)} = root_steps(x^2. - 2., x);` is a
  binding site. The compiler puts `x^2. - 2.` in place of `f`, works every
  step, and binds the two outputs, in order, to the two names in braces. Each
  name declares its own formals, as any `expr` does.
- The second binding site replays the same recipe for Kepler's equation.
  `M` and `ecc` are not formals of the recipe, so it carries them through
  untouched, and they become formals of `kepler_newton` and `kepler_halley`.
- For `x^2 - 2` Newton's step simplifies to `x / 2 + 1 / x`, the Babylonian
  rule for square roots, and Halley's to `x (x^2 + 6) / (3 x^2 + 2)`. Nobody
  wrote either formula: they are what the recipe derives for that equation.
- `@simplify` returns the spelling it ranks best, which is not always the
  textbook one; for Kepler's equation it keeps the shape `E - f / f'`.
- The loops are ordinary run-time code calling ordinary formulas. Halley's
  step also uses the second derivative, and reaches each root a step before
  Newton's.

## What a recipe is

A `derive` is to `def` what compile time is to run time. A `def` is compiled
once and called while the program runs, with numbers. A `derive` is never
called at all: each binding site replays it before the program exists, with
formulas, and what the replay produces is a set of ordinary `expr`
declarations. The recipe leaves nothing in the executable. This program
contains four update formulas as plain arithmetic, and no trace of
`root_steps`.

That is why a recipe is the place for algebra and calculus. A derivation done
on paper is a sequence of steps you repeat for every new model: differentiate,
substitute, simplify. A recipe writes the sequence down once, and the compiler
repeats it, exactly, for each model you hand it. A run-time function could not
do the same work, because a function receives numbers and a derivative is a
property of a formula.

The body is closed. It holds `expr` bindings, and beside them only `@log` and
`@dimcheck`, which report on the recipe rather than produce a formula. There
is no `let`, `var`, `if`, `for` or `return` in a body, because there is no run
time for them to happen in, and because a replay must always finish.
Choosing is an operator, `@select`, and so is repeating: `@sum`, `@product`
and `@table`. The outputs are named in the header, so the recipe has no
`return`: `->` says which of its bindings are its result, and every other
binding is a step.

A recipe can be declared in a module and exported like any other name. It is
replayed where it is used, in the importing program, with that program's
formulas.

## The rules a recipe follows

### Differentiate by the formal, and pass the expression

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_12_derive_wrt/main.bu","outcome":"compile-pass"} -->

`@d[wrt = x]` differentiates by whatever expression the binding site gave
for `x`, here `t`. `@d[x]` differentiates by a symbol spelled `x`, and the
formula `t^3` holds no such symbol, so its derivative is `0`. Inside a recipe,
take the variable through `wrt =`.

The last binding passes the bare name `g` where the formula belongs. A bare
name is a formula too: the opaque symbol `g`, whose derivative by `t` is `0`.
That is the correct answer for the formula that was passed, so the compiler
cannot tell it from a mistake and accepts it. A recipe works on the formula at
its binding site, so that is where the model has to be written out,
`slopes(t^3., t)` rather than `slopes(g, t)`.

### Arguments pass through untouched

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_12_derive_hygiene/main.bu","outcome":"compile-pass"} -->

The recipe has a local step called `a`, and the formula passed to it holds a
symbol called `a`. They never meet. An argument arrives already built, and the
recipe's own names cannot reach inside it, so `line` adds the recipe's `10`
and keeps the caller's `a` as a formal. A symbol the recipe does not name - the
caller's `a` here, `M` and `ecc` in the program above - passes through, and the
binding site decides what it is. A symbol that is still in the derived formula
must be one of the target's formals or a name the program declares; one that
is neither is reported as an unknown identifier.

### A recipe can be built on another

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_12_derive_layered/main.bu","outcome":"compile-pass"} -->

A minimum of `f` is a root of `f'`, so `minimum_step` is Newton's step for
the derivative: one recipe replaying another inside its own body. The replays
nest while compiling, and `descend` is one formula, which converges to
`ln 2`, the minimum of `exp(x) - 2 x`. Inside a body, a recipe with one
output stands where a formula stands.

### `@select` chooses while compiling, from a literal

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_12_derive_select/main.bu","outcome":"compile-pass"} -->

`@select(condition, value, default)` takes the first value whose condition
holds. `halley` and `newton` are plain names compared by spelling, so one
recipe serves both methods, and the branch not taken is never built.

The condition is decided during the replay, so what it compares must be known
then. `method` is a formal of `by_free`, still a free symbol when the recipe is
replayed. `method == halley` is then not known to hold, so `@select` takes its
default, Newton's step, and calling `by_free` with `halley` later does not
change that. A structural argument - a method, an order, a choice of formula -
is given to a recipe as a literal name or number at its binding site.

### `@log` shows what each replay derived

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_12_derive_log/main.bu","outcome":"compile-pass"} -->

Inside a recipe, `@log` runs at every replay, after the steps above it, so it
prints what that replay derived. It prints while compiling and leaves nothing
in the executable. It is how to check that a recipe did what you meant: the
placeholder `0` above, or a symbol passing through, is visible the moment it
is produced.

## What the compiler refuses

A body binds `expr` and nothing else, and a `let` in it stops the parse at the
keyword:

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_12_derive_body_bad/main.bu","outcome":"compile-error"} -->

A binding site names one target for each output, in order:

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_12_derive_targets_bad/main.bu","outcome":"compile-error","code":"B0078"} -->

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/rbe_12_derive_targets_bad/main.bu"} -->

A recipe cannot replay itself. A replay has to finish while compiling, and one
defined in terms of itself never would:

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_12_derive_recursion_bad/main.bu","outcome":"compile-error","code":"B0092"} -->

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/rbe_12_derive_recursion_bad/main.bu"} -->

An iteration that repeats a step is a run-time loop over the formula the
recipe produced, as the program above runs one.

## Activity

Add a third binding site that replays `root_steps` for `cos(x) - x`, the
equation of the Activity on the derivatives page, and iterate both of its
steps from `x = 1.`. Print the two formulas with `@text` and compare them with
the `df` that page printed. Halley's step settles on `0.739085133215161` one
step before Newton's.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_12_derive_recipes_activity/main.bu"} -->

## See also

- [Derivatives while compiling](01_derivatives.md) - `@d`, and Newton's
  method written out by hand.
- [Integrals and roots while compiling](02_integrals_and_roots.md)
- [A module of your own](../15_modules/02_your_own_module.md) - where a
  recipe a program shares can live.
- [Symbolic workflows](../../user/symbolic_workflows.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - `derive`, `@select`,
  `@log` and every other `@` operator.
