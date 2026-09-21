<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-3A - explicit numeric-domain lattice

**Commit:** `b8bfeed0` (2026-08-18)

First stage of the BUCHAR/1-3 campaign. Core gains an explicit numeric domain
(`NumericDomain { None, Integer, Real, Complex }` with `domainOf`, rank, join,
and widening) and `TypeKind::Complex`, and BUCHAR's and PASCALLI's operator
tables are re-expressed onto the lattice. No language spells `complex` yet: this
stage adds no user-visible feature and no test case, by design. Spec:
`docs/references/phases/buchar-1-3.md`.

The typing tables gained a `scalar` category and a `resultType: "join"` form, so
`{integer op integer, float op float, numeric op numeric}` triples collapse to a
single row whose result is the lattice join of the operand domains. BUCHAR's 42
binary rows became 20 and its 5 unary rows became 3; PASCALLI's 49 became 43 and
6 became 4. `numeric` deliberately stays `Integer | Real`, which is what will
make ordering, `//`, and `%` reject a complex operand by failing to match rather
than by new rejection code, and `scalar` is deliberately `Integer | Real |
Complex` rather than `domainOf(t) != None`, so `PhysicalQuantity`, `Char`, and
`Enum` keep reaching their owning hooks and ordinal rows exactly as before.

Two findings changed the plan the specification recorded.

`resultType: "join"` must read the canonical type names from the semantic
Context, not from `package.namePolicy`: the generated `package.cpp` populates
only `caseSensitive` and `canonicalization`, so the package copy keeps the
PASCALLI-shaped defaults and every BUCHAR diagnostic would have said `integer`
where it used to say `int`. One golden caught it (`t360`), and the fix follows
the existing `infer_number_type_and_const` idiom.

The lowering-side `bool fp = kind == TypeKind::Real` predicates were NOT
converted, reversing the specification's original instruction. Those booleans do
not select the machine instruction: `add_i64` and `add_f64` emit the same BIR
opcode and differ only in the result-type tag, and `bir_to_llvm.cpp` then
chooses `fadd` over `add` from the LLVM operand type. That is why a
`PhysicalQuantity` result, whose kind is not `Real`, still lowers to
floating-point arithmetic. Rewriting those predicates onto `domainOf` would have
changed the BIR result tag of every quantity expression for no behavioural gain.
What the stage installs instead is the boundary check they actually need:
`isGenericArithmeticDomain` records that a `{ f64, f64 }` struct is not
floating-point to the backend and would take the integer arm, and the generic
binary op and BUCHAR's augmented assignment both refuse a complex operand rather
than mis-lowering it. Those checks are unreachable until 1-3B, which is the
point.

**Files changed** — new `include/bucle/compiler/sem/numeric_domain.hpp` and
`src/compiler/sem/numeric_domain.cpp`; `CMakeLists.txt`;
`include/bucle/compiler/sem/type.hpp`; `src/compiler/sem/helpers.cpp`;
`src/compiler/sem/printer.cpp`; `src/compiler/lowering/ops/lower_ops.cpp`;
`languages/buchar/lowering/src/lower_ops.cpp`;
`languages/buchar/sem/buchar_sem.json`;
`languages/pascalli/sem/pascalli_sem.json`; the BUCHAR/1-3 specification;
`docs/todo.md`; the BUCHAR concept and design documents; this record.

**Generated files regenerated** — `bucle gen` plus `bucle submit --what all` for
buchar (66 files) and pascalli (76 files); only the two `sem/src/package.cpp`
embedded-table literals actually changed. `docs/references/development/phase_index.md`.

**Validated** — dev and stable release presets configured and built clean. Full
parity suites on both builds: BUCHAR 722, PASCALLI 99, BUBAS 15 compile cases and
BUCHAR 2, PASCALLI 36, BUBAS 15 frontend cases, all passing. PASCALLI `--deep`
sem/BIR/LLVM/stdout comparison: 99 passing. Regeneration idempotence and
dev/stable equivalence clean for both languages. Documentation validation and
`git diff --check` clean. **No golden file was edited**, which is this stage's
behavioural contract; `git status tests/` is empty.

**Remaining risk** — `domainOf` classifies `PhysicalQuantity` as Real and
`Char`/`Enum`/`Subrange` as Integer, which is right for representation but wrong
as a typing category; the two questions are separated by `type_matches_name`
today, and a future caller that reaches for `domainOf` to make a *typing*
decision will reintroduce the confusion. The `join` form is exercised only by
integer and real rows until 1-3B, so its complex arm is unproven. DG-1-3-C and
DG-1-3-D remain open and block 1-3D and 1-3G.
