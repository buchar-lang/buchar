// =============================================
// File: languages\buchar\sem\src\symbolic_ops.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_ops.hpp>

#include <bucle/langs/buchar/symbolic/symbolic_rewrite.hpp>

#include <algorithm>
#include <cstddef>
#include <string>
#include <vector>

namespace bucle::langs::buchar::symbolic {

namespace {

// Positional slot: the key the user writes *is* the payload.
ParamSlot positional(BinderRule binder, bool required, bool repeatable,
                     RangeRule range = RangeRule::Forbidden) {
    ParamSlot s;
    s.name       = "";
    s.binder     = binder;
    s.range      = range;
    s.required   = required;
    s.repeatable = repeatable;
    return s;
}

// Named slot: the key must be spelled exactly.
ParamSlot named(const std::string& name, BinderRule binder, bool required,
                RangeRule range = RangeRule::Forbidden,
                std::vector<std::string> identifierEnumValues = {}) {
    ParamSlot s;
    s.name       = name;
    s.binder     = binder;
    s.range      = range;
    s.required   = required;
    s.repeatable = false;
    s.identifierEnumValues = std::move(identifierEnumValues);
    return s;
}

OperatorSig op(const std::string& name,
               ResultContract result,
               std::size_t minOperands,
               std::size_t maxOperands,
               std::vector<ParamSlot> slots,
               const std::string& summary) {
    OperatorSig o;
    o.name        = name;
    o.minOperands = minOperands;
    o.maxOperands = maxOperands;
    o.slots       = std::move(slots);
    o.result      = result;
    o.summary     = summary;
    return o;
}

constexpr ResultContract algebraicResult() {
    return {ResultDomain::ValueExpression, ResultRule::AlgebraicExpression};
}

constexpr ResultContract stringResult() {
    return {ResultDomain::ValueExpression, ResultRule::StringValue};
}

constexpr ResultContract dimensionResult() {
    return {ResultDomain::TypeExpression, ResultRule::DimensionType};
}

constexpr ResultContract voidResult() {
    return {ResultDomain::Effect, ResultRule::VoidEffect};
}

// Attach a position rule to a row. Written as a modifier rather than two more
// parameters on op() so the common case — an operator with no position rule at
// all — stays exactly as short as it was.
OperatorSig placed(OperatorSig o, Placement p, const std::string& sibling = {}) {
    o.placement = p;
    o.placementSibling = sibling;
    return o;
}

// The parameter slots `@snapshot` and `@save` share. They are the same operator
// in everything but what they do with the result, so their surface must not
// drift apart: one function, two callers.
std::vector<ParamSlot> persistenceSlots() {
    return { named("file",       BinderRule::RequireEq,   /*required*/true),
             named("name",       BinderRule::RequireEq,   false),
             named("provenance", BinderRule::RequireNone, false) };
}

// ─────────────────────────────────────────────────────────────────────────────
// THE OPERATOR SET.
//
// Adding a symbolic operator means adding a row here and teaching the Symbolic
// VM to evaluate it (BUCHAR-3-1). It requires no lexer terminal, no grammar
// rule, no AST node, and no regeneration.
//
// Operator names must be BUCHAR identifiers, so they may not collide with a
// keyword: `int`, `unit` and `dim` are keywords, which is why integration is
// spelled `@integrate`. registerOperators() asserts nothing about this — the
// grammar simply cannot produce such a name, so the collision surfaces as a
// parse error at the call site.
// ─────────────────────────────────────────────────────────────────────────────
const std::vector<OperatorSig>& table() {
    static const std::vector<OperatorSig> kOps = {
        // ── calculus ────────────────────────────────────────────────────────
        // The positional slot takes a NAME, which is what makes `@d[x]` read the
        // way the notation does — and what makes the variable unable to be
        // computed, because a parameter key is a single identifier terminal.
        //
        // `wrt` is the computed form, and it is a separate NAMED slot rather
        // than a relaxation of the positional one for two reasons. First, the
        // two want opposite evaluation times inside an `expr` body: `@d[xx]`
        // must run while `xx` is still a free symbol, and `@d[wrt = v]` must
        // wait until `v` is bound to something. Second, `@d[x = a]` on the
        // positional slot is deliberately rejected and stays rejected — a named
        // key cannot be confused with it.
        //
        // A listing value makes it the gradient. That is the whole point: it is
        // what lets `expr grad(f, v) = @d[wrt = v](f);` be written once with no
        // dimension in it, and have the dimension arrive with the argument.
        //
        // A listing OPERAND makes it elementwise, and the two combine into the
        // Jacobian under one law (BUCHAR/3-2V(a), DG-3-Q):
        // `shape(result) = shape(operand) (x) shape(wrt)`, so `J[i][j]` is
        // d(F_i)/d(V_j) — rows are functions, columns are variables.
        op("d", algebraicResult(), 1, 1,
           { positional(BinderRule::NoneOrColon, /*required*/false, /*repeatable*/true),
             named("wrt", BinderRule::RequireEq, /*required*/false) },
           "partial derivative; `@d[x]` first order, `@d[x:2]` n-th, "
           "`@d[x:2, y:3]` mixed; `@d[wrt = e]` takes the variable from an "
           "expression, a listing of variables gives the gradient, and a listing "
           "operand differentiates elementwise - the two together are the "
           "Jacobian"),

        // The only row whose parameter may carry a closed range, and therefore
        // the reason `RangeRule::Allowed` exists. The slot is repeatable for
        // `@d`'s reason: applied left to right, which is innermost first, so an
        // iterated integral needs no notation of its own. A bound may mention a
        // variable integrated later — `@integrate[y = 0. .. x, x = 0. .. 1.]` is
        // an integral over a triangle — but never one integrated earlier, and
        // the evaluator says so.
        op("integrate", algebraicResult(), 1, 1,
           { positional(BinderRule::NoneOrEq, true, true, RangeRule::Allowed) },
           "integral; `@integrate[x]` indefinite, `@integrate[x = a..b]` "
           "definite, repeated for an iterated integral; reports when it finds "
           "no antiderivative rather than approximating one"),

        op("series", algebraicResult(), 1, 1,
           { positional(BinderRule::RequireEq, true, false),
             named("order", BinderRule::RequireEq, true) },
           "Taylor expansion about a point to a given order"),

        // `@limit` exists as an operator, rather than as folding hidden inside
        // `@series`, because the two questions it answers are both first-class:
        // "what is my model's value at this point" and "does it blow up there".
        //
        // No `from = above|below` slot in this cut, deliberately (BUCHAR/3-2J
        // Stage 1). A parameter that is validated but changes no answer reads as
        // a bug; when a one-sided case arrives, this is where the named enum
        // slot goes, and that surface costs no grammar. The recorded spelling
        // `@limit[x = a..+]` was checked and does NOT parse — the range tail is
        // `'..' <expr>`, so a bare direction marker is not expressible.
        op("limit", algebraicResult(), 1, 1,
           { positional(BinderRule::RequireEq, true, false) },
           "the limit at a point; resolves '0/0' and 'infinity/infinity' by "
           "L'Hopital's rule and reports a pole rather than guessing"),

        // The unknowns take `@d`'s two-slot design verbatim, and for `@d`'s
        // reason rather than by analogy (BUCHAR/3-2X, DG-3-S): `@solve[x]` must
        // run while `x` is still a free symbol, and `@solve[wrt = V]` must wait
        // until `V` is bound to a listing. One slot cannot have both evaluation
        // times. DG-3-K's precedent — move the awkward half to operand position —
        // does NOT apply here, because it was about patterns and integers, which
        // cannot be identifier terminals; a listing of unknowns is denoted by a
        // NAME, which is exactly what a parameter key is.
        //
        // The positional slot is a SET, not an iteration. That is where `@solve`
        // parts company with `@d` and `@integrate`, whose repeated slots apply
        // left to right — solving twice has no meaning — and where it joins
        // `@collect` and `@coefficient`, which read theirs the same way.
        //
        // Neither slot is `required`, because either one satisfies the operator;
        // the evaluator reports an empty parameter list, exactly as `@d` does.
        op("solve", algebraicResult(), 1, 64,
           { positional(BinderRule::RequireNone, /*required*/false, /*repeatable*/true),
             named("wrt", BinderRule::RequireEq, /*required*/false) },
           "solve for the given unknowns; '@solve[x](e)' takes an equation as a "
           "residual or written with '==', several operands are a system, and "
           "'@solve[wrt = V](E)' takes the unknowns from a listing"),

        // ── listings (BUCHAR/3-2P) ──────────────────────────────────────────
        // A listing is a compile-time sequence of expressions, written
        // `{a, b, c}`. These five rows are its whole surface: two that build one
        // (`@table`), two that fold one back to a scalar (`@sum`, `@product`),
        // and two that read one (`@part`, `@length`).
        //
        // Why the index slot is REPEATABLE. A Jacobian is a listing of listings,
        // and nesting `@table` inside `@table` cannot express it: the rewrite
        // walk evaluates the inner operator first, while the outer index is
        // still a free symbol, so the inner result is a listing that has to
        // materialise — and a listing never materialises (DG-3-I stage (i)).
        // One operator with several indices builds the nested value directly and
        // never creates the intermediate that could not exist. This is the same
        // left-to-right, innermost-first convention `@d` and `@integrate` use.
        op("table", algebraicResult(), 1, 1,
           { positional(BinderRule::RequireEq, /*required*/true, /*repeatable*/true,
                        RangeRule::Required),
             named("step", BinderRule::RequireEq, false) },
           "build a listing by evaluating the operand at each index in a range; "
           "'@table[i = a..b](e)' is one listing, "
           "'@table[i = a..b, j = c..d](e)' a listing of listings"),

        // `@sum` and `@product` share `@table`'s parameter surface exactly,
        // because they ARE `@table` plus a fold — the relationship `@series`
        // already has to `@limit`. They also accept a listing operand with no
        // parameters at all (`@sum(L)`), which is what makes a `@table` result
        // usable without naming its index a second time.
        //
        // These exist so a weak-form functional can be ASSEMBLED at compile
        // time. That is not convenience: the assembled functional then has to be
        // differentiated to get its tangent form, and `@d` operates on the term
        // algebra — a sum accumulated by a runtime loop is code, not a term, and
        // no later symbolic step could ever see inside it.
        op("sum", algebraicResult(), 1, 1,
           { positional(BinderRule::RequireEq, /*required*/false, /*repeatable*/true,
                        RangeRule::Required),
             named("step", BinderRule::RequireEq, false) },
           "sum the operand over a range ('@sum[i = a..b](e)'), or sum the "
           "elements of a listing ('@sum(L)')"),

        op("product", algebraicResult(), 1, 1,
           { positional(BinderRule::RequireEq, /*required*/false, /*repeatable*/true,
                        RangeRule::Required),
             named("step", BinderRule::RequireEq, false) },
           "multiply the operand over a range ('@product[i = a..b](e)'), or "
           "multiply the elements of a listing ('@product(L)')"),

        // The index is an OPERAND, not a parameter, and that is forced rather
        // than chosen: a parameter key is a single identifier terminal, so
        // `@part[1]` does not parse — the same constraint DG-3-K hit with
        // `@replace`. Successive indices descend through nested listings, so
        // `@part(J, 1, 2)` is one element of a Jacobian.
        op("part", algebraicResult(), 2, 64, {},
           "select an element of a listing; '@part(L, i)' is one element, "
           "'@part(L, i, j)' descends into a nested listing"),

        // Returns an ordinary integer, which is what makes
        // `array[float, @length(F)]` work with no grammar change: `<sym_op>` is
        // already a `<primary_expr>` alternative and array extents are read with
        // `<primary_expr>`, `symbolic-eliminate` runs before `build-scopes`, and
        // an integral value materialises as `3` rather than `3.` — so by the
        // time extents are folded this is an ordinary literal. Unrelated to the
        // runtime `len` builtin, which asks a runtime question about a runtime
        // value.
        op("length", algebraicResult(), 1, 1, {},
           "the number of elements in a listing, or of characters in a "
           "compile-time string, as a compile-time integer"),

        // ── compile-time strings (BUCHAR/3-5) ───────────────────────────────
        //
        // WHY THE RANGE IS A NAMED PARAMETER AND NOT `@slice[1..3](s)`. A
        // parameter key is a single identifier terminal -- `<sym_param>` starts
        // at `$` -- so a bare range does not parse. This is the third time the
        // constraint has been met (`@part[1]`, and DG-3-K with `@replace`), and
        // the two earlier answers moved the value into an operand. That is not
        // available here: `..` is not an expression operator, so an operand
        // cannot carry a range at all, and `@slice(s, 1, 3)` would state the
        // bounds with nothing in the syntax to say whether the upper one is
        // included.
        //
        // It has to be said, because BUCHAR's `..` is CLOSED (DG-5-W): `1..3` is
        // three characters, s[1], s[2] and s[3] -- not Python's two. Keeping the
        // `..` in the surface is what makes the closed reading visible at the
        // call site rather than a fact a reader has to look up, and it costs
        // only the slot key. `@table[i = a..b]` already established the shape.
        //
        // The key is `chars` and not the shorter `at` because `at` is a BUCHAR
        // keyword, and a parameter key is an identifier terminal -- the same
        // collision rule operator NAMES obey, met one level down.
        op("slice", algebraicResult(), 1, 1,
           { named("chars", BinderRule::RequireEq, /*required*/true,
                   RangeRule::Required) },
           "a closed range of characters from a compile-time string; "
           "'@slice[chars = 1..3](s)' is three characters, s[1], s[2] and "
           "s[3], "
           "counting from 0"),

        // ── rewriting ───────────────────────────────────────────────────────
        // `@simplify` and `@canonical` share one engine and differ in what they
        // do with it: the canonical form decides equality, and `@simplify` uses
        // it as an oracle while returning whichever form evaluates cheaper.
        //
        // `goal` names the criterion, not a rewrite set (BUCHAR/3-2H, DG-3-G).
        // Two correct spellings of one expression can disagree about which is
        // better — `(x + 1) * (x - 1)` is one operation dearer than `x^2 - 1`
        // and keeps every digit at `x ≈ ±1` — and only the call site knows which
        // it wants. The enum values are taken from the rewriter rather than
        // spelled again here, so what the validator offers and what the
        // evaluator accepts cannot drift.
        op("simplify",  algebraicResult(), 1, 1,
           { named("goal", BinderRule::RequireEq, /*required*/false,
                   RangeRule::Forbidden, goalSpellings()) },
           "simplify for numerical evaluation; 'goal' is 'accuracy' (default), "
           "'speed', or 'structure' to keep the written shape"),
        // `form` follows `@simplify[goal = ...]` exactly — an enum parameter on
        // an existing operator — and so costs no new identifier (BUCHAR/3-11).
        // The default keeps the ordinary polynomial expansion; `complex` adds
        // the Cartesian normal form `a + I*b`, which is what other systems call
        // ComplexExpand and what an engineer wants before splitting a phasor
        // into two real equations.
        op("expand",    algebraicResult(), 1, 1,
           { named("form", BinderRule::RequireEq, /*required*/false,
                   RangeRule::Forbidden, expandFormSpellings()) },
           "expand products and powers over sums, leaving atoms as written; "
           "'form = complex' also gives the Cartesian normal form 'a + I*b', "
           "rewriting 'exp(I*x)' as 'cos(x) + I*sin(x)' and rationalising "
           "quotients"),

        // The one new identifier this phase adds (BUCHAR/3-11).
        //
        // `@expand[form = complex]` and `@polar` are inverses, and between them
        // they cover all four cells of {rectangular, polar} x {exponential,
        // trigonometric} for one name. It is an operator rather than a builtin
        // because it has no runtime counterpart at all: there is no `polar(z)`
        // function to collide with, which is the test DG-5-W applies and the
        // reason `@conj`, `@real` and `@abs` were rejected — those names are
        // taken by builtins that already become Call terms.
        op("polar",     algebraicResult(), 1, 1, {},
           "the polar form 'r * exp(I * theta)'; the inverse of "
           "'@expand[form = complex]', and it reports when the operand is not "
           "in a form it can invert"),
        // The one rewriting operator that can fail, and it says so rather than
        // returning its operand unchanged (BUCHAR/3-2K). The scope is stated in
        // the summary because it is not a budget but a boundary: full
        // multivariate factorisation is Hensel lifting, and a Poly's
        // coefficients are `double`, so there is no exact domain to lift in.
        op("factor",    algebraicResult(), 1, 1, {},
           "factor into a product: numeric content, a common monomial, "
           "univariate square-free and rational roots, and the two-term "
           "difference of squares and sum or difference of cubes; reports when "
           "it found none rather than returning the operand silently"),
        op("canonical", algebraicResult(), 1, 1, {},
           "expanded canonical normal form; equal expressions render alike"),

        // Reading the quotient structure, and creating one (BUCHAR/3-2S).
        //
        // `@numerator` and `@denominator` partition rather than rewrite:
        // `@numerator(e) / @denominator(e)` is `e` for every `e`. That law is
        // why `@denominator(sin(x))` is 1 and why `@denominator(1./x + 1./y)`
        // is also 1 — a sum has no common denominator until someone computes
        // one. `@together` is who computes one, and it is in the table beside
        // them for that reason: shipped apart, the pair reads as broken rather
        // than as one half of a pair.
        op("numerator",   algebraicResult(), 1, 1, {},
           "the numerator of the simplified product form; a sum and a "
           "non-quotient are each entirely their own numerator"),
        op("denominator", algebraicResult(), 1, 1, {},
           "the denominator of the simplified product form; 1 when no factor "
           "carries a negative exponent"),
        op("together",    algebraicResult(), 1, 1, {},
           "put every sum over a common denominator: '1./x + 1./y' becomes "
           "'(x + y) / (x * y)'"),

        // The two readings of the expanded form. `@collect` keeps every power
        // and groups the coefficients; `@coefficient` keeps one power and
        // discards the rest. Both reuse a parameter surface that already
        // existed: bare repeated names as for `@solve`, and `@d`'s `x:n`.
        op("collect", algebraicResult(), 1, 1,
           { positional(BinderRule::RequireNone, /*required*/true, /*repeatable*/true) },
           "group by the powers of the named symbols: "
           "`@collect[x](a*x + b*x + c)` is `(a + b) * x + c`"),

        op("coefficient", algebraicResult(), 1, 1,
           { positional(BinderRule::NoneOrColon, true, true) },
           "the coefficient of one power product; `@coefficient[x]` first "
           "power, `@coefficient[x:2]` the square, `@coefficient[x:2, y]` mixed"),

        // ── binding ─────────────────────────────────────────────────────────
        op("substitute", algebraicResult(), 1, 1,
           { positional(BinderRule::RequireEq, true, true) },
           "substitute values for the named symbols"),

        // ── selection (BUCHAR/3-3) ──────────────────────────────────────────
        // Compile-time selection between expressions. This is the ONE control
        // construct a `derive` body needs, and it is an operator rather than a
        // statement for four reasons recorded in DG-5-J(J4): the evaluator is a
        // pure fold with no statement model; a `derive` body stays closed to
        // `expr` bindings so no future BUCHAR statement can leak into a
        // compile-time body; BUCHAR's `if` takes a RUNTIME condition everywhere
        // else, and one spelling must not mean two things; and only an operator
        // composes inside an expression, which is exactly where a convention
        // selector is wanted.
        //
        // It cannot be spelled `@if`: an operator name is an ordinary identifier
        // and `if`/`else`/`for`/`while`/`match` are all keyword terminals — the
        // same constraint that made integration `@integrate`.
        //
        // N-way, with the 2-way case degenerate. Operands alternate
        // condition/value, and an ODD count means the last one is the default:
        //   @select(c, a, b)                  — c ? a : b
        //   @select(c1, v1, c2, v2, fallback) — first true wins
        //   @select(c1, v1, c2, v2)           — no default; none true is an error
        //
        // Conditions are DECIDED, not represented: `TermKind` has no boolean and
        // no comparison kind, so the condition never becomes a term. Only the
        // taken branch is evaluated, so an untaken branch may hold something the
        // evaluator would refuse.
        op("select", algebraicResult(), 3, 64, {},
           "choose between expressions at compile time; operands alternate "
           "condition and value ('@select(c, a, b)'), and an odd operand count "
           "makes the last one the default"),

        // `@replace` is `@substitute` generalised from a symbol to a shape, and
        // its surface follows `@solve`'s rather than `@substitute`'s for a
        // grammatical reason (BUCHAR/3-2I, DG-3-K): a parameter key is a single
        // identifier terminal, so a pattern cannot be written as one. What can
        // hold a pattern is an operand, and `==` is the lowest-precedence
        // expression operator, so a whole rule is one ordinary expression. The
        // brackets therefore carry the pattern variables — bare, repeatable,
        // exactly `@solve`'s slot — and the operands after the first carry the
        // rules.
        //
        // The one irregularity, stated because it is the only place the
        // operand list is not uniform: operand 1 is the expression being
        // rewritten and operands 2..n are the rules.
        op("replace", algebraicResult(), 1, 64,
           { positional(BinderRule::RequireNone, /*required*/false,
                        /*repeatable*/true) },
           "rewrite by pattern; the bracketed names are the pattern variables "
           "and the operands after the first are 'pattern == replacement' "
           "rules: '@replace[A](e, sin(A)^2. == 1. - cos(A)^2.)'"),

        op("init", algebraicResult(), 1, 1,
           { positional(BinderRule::RequireEq, true, true) },
           "substitute every free symbol and fold to a compile-time value"),

        // ── rendering and metadata ──────────────────────────────────────────
        op("text", stringResult(), 1, 1,
           { named("mode", BinderRule::RequireEq, false, RangeRule::Forbidden,
                   {"plain", "units"}) },
           "render as text; mode is 'plain' (default) or 'units'"),
        op("latex", stringResult(), 1, 1, {}, "render as a LaTeX string"),
        op("units", dimensionResult(), 1, 1, {}, "infer or check physical units"),
        op("dimension", dimensionResult(), 1, 1, {},
           "infer or check physical dimension"),

        // ── dimensional checking (BUCHAR/3-2O) ──────────────────────────────
        //
        // Verifies that a `derive` body is dimensionally consistent where it is
        // WRITTEN, under a basis of the recipe's own formals — no unit system,
        // no `using SYSTEM:`, no concrete dimension. It is an `Effect` for the
        // reason `@save` is: it produces no value, and materialising nothing is
        // success rather than failure, which is what frees it from the
        // `TypeExpression` bridge `@dimension`/`@units` still wait on.
        //
        // The operand is the recipe, read as a NAME rather than as a term, so
        // this row joins `@log`/`@load`/`@snapshot` in being answered before
        // operand conversion. One operand, because the grammar requires at
        // least one and checking two recipes at once has no shared meaning.
        //
        // The bracket carries RELATIONS and nothing else — `@dimcheck[p = U/x]`.
        // Generators are collected automatically (every formal, every body
        // `expr` name), so a bare key would be a no-op that reads like an
        // assertion; the slot therefore requires '=' and the validator rejects
        // the bare form on the programmer's behalf. With no bracket at all the
        // operator reports the signature it derived instead of checking one,
        // which is the discovery form.
        placed(op("dimcheck", voidResult(), 1, 1,
                  { positional(BinderRule::RequireEq, /*required*/false,
                               /*repeatable*/true) },
                  "check that a 'derive' body is dimensionally consistent; the "
                  "bracket states relations among its formals "
                  "('@dimcheck[p = U/x](Legendre)'), and with no bracket it "
                  "reports the relations the body requires"),
               Placement::StatementOnly),

        // ── persistence ─────────────────────────────────────────────────────
        //
        // Two operators over one implementation, split by position rather than
        // by what they do (BUCHAR/3-2D, DG-3-D1). `@snapshot` keeps the
        // expression it saves and so belongs in value position; `@save` throws
        // it away and so belongs in statement position. Giving one operator a
        // position-dependent result contract was the alternative, and it would
        // have meant a new ResultDomain for a distinction the existing two
        // contracts already express exactly.
        placed(op("snapshot", algebraicResult(), 1, 1, persistenceSlots(),
                  "save the expression to a '.buex' file and keep it, so it can "
                  "stand inside a declaration"),
               Placement::ValueOnly, "save"),

        placed(op("save", voidResult(), 1, 1, persistenceSlots(),
                  "save the expression to a '.buex' file as a statement of its "
                  "own; produces no value"),
               Placement::StatementOnly, "snapshot"),

        // The operands are not the thing being loaded — the file is. They bind
        // the *saved* declaration's formals positionally, so `@load[...](a, b)`
        // reads exactly like the call you would have written had the
        // declaration been in this file. That is why this row takes operands at
        // all rather than none (DG-3-D2): the grammar requires at least one, and
        // giving them meaning is better than working around them.
        op("load", algebraicResult(), 1, 64,
           { named("file", BinderRule::RequireEq, /*required*/true) },
           "load a saved expression; the operands bind its saved formals"),

        // ── compile-time diagnostics ────────────────────────────────────────
        //
        // The only operator with an Effect result, and the only one whose slots
        // are *all* named with no positional slot among them. That is what makes
        // a misspelled switch (`@log[dat]`) an error: with no positional slot to
        // fall back on, the generic validator has nowhere to put an unmatched
        // key, and reports it. An operator that accepts arbitrary bare names
        // could not tell a switch from a typo.
        placed(op("log", voidResult(), 1, 1,
                  { named("date",    BinderRule::RequireNone, false),
                    named("time",    BinderRule::RequireNone, false),
                    named("elapsed", BinderRule::RequireNone, false),
                    named("rewrite", BinderRule::RequireNone, false),
                    named("tag",     BinderRule::RequireEq,   false),
                    named("file",    BinderRule::RequireEq,   false),
                    named("when",    BinderRule::RequireEq,   false,
                          RangeRule::Forbidden,
                          {"declaration", "replay", "both"}) },
                  "print a message while compiling; switches 'date', 'time', "
                  "'elapsed' and 'rewrite', values 'tag = \"...\"' and "
                  "'file = \"...\"', and timing 'when = declaration', "
                  "'when = replay' or 'when = both'"),
               Placement::StatementOnly),
    };
    return kOps;
}

std::size_t editDistance(const std::string& a, const std::string& b) {
    const std::size_t n = a.size();
    const std::size_t m = b.size();
    if (n == 0) return m;
    if (m == 0) return n;

    std::vector<std::size_t> prev(m + 1);
    std::vector<std::size_t> cur(m + 1);
    for (std::size_t j = 0; j <= m; ++j) prev[j] = j;

    for (std::size_t i = 1; i <= n; ++i) {
        cur[0] = i;
        for (std::size_t j = 1; j <= m; ++j) {
            const std::size_t cost = (a[i - 1] == b[j - 1]) ? 0u : 1u;
            cur[j] = std::min({ prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost });
        }
        prev = cur;
    }
    return prev[m];
}

} // namespace

const OperatorSig* findOperator(const std::string& name) {
    const auto& ops = table();
    const auto it = std::find_if(ops.begin(), ops.end(),
                                 [&](const OperatorSig& o) { return o.name == name; });
    return (it == ops.end()) ? nullptr : &*it;
}

const std::vector<OperatorSig>& allOperators() {
    return table();
}

std::string closestOperatorName(const std::string& name) {
    // Only suggest when the name is close enough that a typo is plausible;
    // otherwise the suggestion is noise.
    const std::size_t limit = (name.size() <= 4) ? 1u : 3u;

    std::string best;
    std::size_t bestDist = limit + 1;
    for (const auto& o : table()) {
        const std::size_t d = editDistance(name, o.name);
        if (d < bestDist) {
            bestDist = d;
            best = o.name;
        }
    }
    return (bestDist <= limit) ? best : std::string();
}

} // namespace bucle::langs::buchar::symbolic
