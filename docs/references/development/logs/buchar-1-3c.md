<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-3C - complex scalar algebra and `I`

**Commit:** `036dbb64` (2026-08-18)

Complex values now compute. Unary `+`/`-`; binary `+`, `-`, `*`, `/` with the
domain join across every mixed pairing in both operand orders; `==` and `!=`;
`z ^ n` for every integer `n`; and the augmented forms `+=`, `-=`, `*=`, `/=`.
`I` is the imaginary unit as a value builtin beside `pi` and `e`, so all four
initializer forms in the phase contract work, including `1. + 2. * I`.

The algebra is expanded into component operations in BUCHAR's Tier-C lowering
and never reaches a generic BIR arithmetic op. That is not a stylistic
preference: `add_i64` and `add_f64` are the same opcode, and `bir_to_llvm.cpp`
selects `fadd` over `add` by asking the LLVM *operand* type
`isFloatingPointTy()`. A `{ f64, f64 }` struct is not floating-point by that
test, so a complex operand reaching a generic op emits integer arithmetic over
an aggregate. The 1-3A guard stated that rule; this phase is what makes it
unnecessary rather than merely correct.

**What the stage found, and why it was two different bugs.** The guard keys on
the *result* domain, which covers arithmetic and nothing else. Arithmetic
therefore failed silently: the generic op returned without producing a value, so
`let s := z + w; print(s);` printed `0+0i` with no diagnostic, and `z ^ 2` and
`v += z` did the same. Comparison and the integer-only operators had no such
cover - their result is `bool` or `int`, so the guard never saw them - and they
sailed into the backend to fail IR verification: `icmp eq { double, double }`
for `z == z`, `sdiv` for `z // z`, `sub i64 0, { double, double }` for `-z`.
A silent wrong answer and a raw-LLVM crash from one missing feature.

**The diagnostic fix is deliberately wider than the phase.** Investigating the
IR-verification group showed the gap was never complex-specific: `1. < "x"` and
`1. and 2.` failed identically, because BUCHAR had no general report for an
operator typing row that matches no operand pair - only the linalg, string,
record, and enum hooks reported their own misses. Given the choice between a
complex-only rejection hook and a general one, the maintainer chose the general
one, so `hook_buchar_operand_type_error` reports any table miss on both the
unary and binary rules. It runs last, because the five hooks before it are
allowed to repair a miss. Its second suppression is the load-bearing one: every
reporting hook leaves the `error` type in place after reporting, so "still
`error`" does not distinguish an unreported miss from a reported one, and a
diagnostic already standing at the operator's location is what marks the node as
owned. Without that rule the phase would have double-reported every linalg,
enum, record, and string failure and churned their goldens. No existing golden
changed.

`^` needed its own hook rather than the backstop, because it is the one
operator the table gets *wrong* rather than misses: the row is spelled
`scalar`/`join`, so `z ^ 2.5` and `2 ^ z` type as plausible complex expressions.
Both are now positioned errors, and the node keeps its complex type on that path
so a declaration does not add a second message about initialising from an error.

**Two runtime helpers, both with an out-pointer ABI.** `buchar_complex_div` uses
Smith's algorithm rather than the textbook formula, whose `br*br + bi*bi`
denominator overflows to infinity above roughly 1e154 - `complex(1e200, 0.) /
complex(1e200, 0.)` would yield `nan` for operands nowhere near the edge of the
format. `buchar_complex_pow_int` is exponentiation by squaring, exact for the
small exponents that dominate real code where `exp(n * ln(z))` would round twice
through transcendentals. Its `INT64_MIN` case needs no special arm and the
reason is worth recording: the magnitude is computed as `0 - n`, which wraps
back to `INT64_MIN`, and every subsequent use is unsigned - `lshr` to halve, a
compare against zero to stop - so that bit pattern is read as exactly the 2^63
the loop wants. A signed negation would have been undefined behaviour at
precisely that input. Both bodies are IRBuilder in `buchar_runtime.cpp` under
`registerLanguageRuntime` (LA4), and the power helper is materialised before the
division helper because it *declares* the division: the reverse order leaves an
undefined symbol in a program that writes `z ^ -n` without ever writing `/`.

**Unary minus needed a new Tier-C op.** `UnaryOpASTNode` mapped straight to core
`emit_unary_op`, which picks `sub_f64` when the result kind is Real and
`sub_i64` otherwise. `buchar_lower_unary_op` was added at the LA5 three-site
rule plus the `tierCOpcodes` declaration - the fourth site, and the one the
generator's validator checks, which is what caught its omission.

**A correction to the phase specification.** It states that `let I := ...`
shadows the constant, because the value-builtin binding skips declaration roles.
That describes the binding op but not the language: a separate hook reports
`'I' is a reserved builtin constant and cannot be redeclared` first, and it does
so for `pi` and `e` identically. `I` therefore inherits its neighbours' rule
unchanged rather than being shadowable. The restriction is narrow - a parameter
named `I` is accepted - and was left alone, because changing it would change
`pi` and `e` too, well outside this stage. The design document is corrected.

**Files changed** - core `builtin.hpp` (the `ImaginaryUnit` kind),
`helpers.cpp`, and `sem_ops.cpp` (both its string tables plus the
value-builtin binding list); `buchar_sem.json` (`valueBuiltins`,
`builtinReturnTypes`, and three hook steps across the unary and binary rules);
the BUCHAR semantic hooks and their hand-written header; BUCHAR Tier-C lowering
and its header, `buchar_lower.json` (the unary node mapping and the
`tierCOpcodes` declaration), `dynamic_lowerer.cpp`, `buchar_runtime.cpp`;
`src/gen/emit_lower_package.cpp`; twenty-two new cases t763-t784; the BUCHAR AI
guide; the BUCHAR design document; `docs/todo.md`, this record, and the
generated phase index.

**Generated files regenerated** - `bucle gen --language buchar` and
`bucle submit --language buchar --what all`, 66 files promoted. The two new
hooks appear in the generated hardcoded `passes.cpp` in the same order as the
dynamic JSON - `hook_buchar_operand_type_error` last on both rules (P1/P6).
Regeneration idempotence and Dev/Stable indexed-file equivalence passed over all
66 files.

**Validated** - BUCHAR compile parity 765/765 hardcoded and dynamic, with all
twenty-two new cases passing in both modes; BUCHAR frontend parity 2/2. The
general diagnostic was run against the full suite *before* the new cases were
written, at 743/743 with zero failures and zero golden edits, which is the
measurement that mattered: the open question was whether any currently passing
program carried an error-typed operator node that lowered correctly anyway, and
none does. `t764` carries deep `expected.sem.txt`/`expected.bir`/`expected.ll`
goldens because they pin the phase's central contract - the BIR holds
`mul.f64`/`add.f64`/`sub.f64` over components and the `buchar_complex_div` call,
and contains no integer arithmetic at all. PASCALLI compile parity 99/99 with
deep sem/BIR/LLVM/stdout comparison; BUBAS frontend 15/15 and compile 15/15
parity; Dev and Stable release builds with no warnings.

Every value in the new cases was hand-verified against the algebra before its
golden was accepted, rather than recorded from the compiler's own output.
`t764` deliberately pins `w / w` as `1-0i`: the imaginary numerator cancels to a
negative zero, which `%+g` reports with its sign exactly as it does for a
`float`. That is the honest IEEE answer, and special-casing zero to hide it
would have been the actual defect.

**Remaining risk** - The backstop hook suppresses on source location rather than
node identity, so two operators sharing one token position would let the second
go unreported. No such construct exists in BUCHAR today, and the alternative
needed either a second marker hook or language state on the core `Context`.
Complex operands still reach no builtin (`real`, `imag`, `conj`, `abs`, `str`)
and no aggregate or collection; those are 1-3D through 1-3F, and DG-1-3-C must
be resolved before 1-3D. The `^` exponent is read from the operand's semantic
domain, so a future narrow-integer or subrange exponent widens through the same
`sitofp`-free path with no change; a complex exponent stays refused pending the
branch-cut contract.
