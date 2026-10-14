<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# The semantic layer and BIR

Between the syntax tree and LLVM, a program passes through two stages. The
semantic layer decides what the program means and whether it is correct. The
lowering turns the checked program into BIR, BUCLE's Internal Representation,
which the LLVM back end then realises as machine code.

```text
syntax tree -> semantic analysis -> checked context -> lowering -> BIR -> LLVM IR
```

## Language rules as data

A language states its semantic rules in a semantic description written in
JSON: an ordered list of passes, each declaring what it reads and what it
writes, and each made of instructions from a shared vocabulary - declare a
symbol, open a scope, resolve a name, check a type. Where a rule needs more
than the vocabulary can say, the description names a hook, a C++ function the
language registers. A few passes are written entirely in C++ and run beside
the described ones.

The lowering is described the same way: a JSON description maps each kind of
syntax-tree node to the operations that produce its BIR.

Both descriptions run in two forms. During language development the compiler
interprets them, so a change takes effect on the next run. For a release, C++
is generated from them and compiled in, and that generated form is what a
shipped compiler runs. The test suite runs every program both ways and refuses
a result on which the two disagree.

## A checked context, not a rewritten tree

Most semantic passes do not change the syntax tree. They fill a checked
context beside it: tables keyed by tree node that record which declaration a
name resolves to, what type an expression has, and what constant value it
folds to. Lowering reads the tree and those tables together. The tree stays
the shape of the source, so a diagnostic always points at what the programmer
wrote.

In BUCHAR the checks run in a fixed order. First come the program's structure
and the modules it imports. Then the **Symbolic VM** runs. Then scopes,
declarations and names are resolved, then types, units and dimensions. Last,
the few symbolic results that needed a resolved type are written out. PASCALLI
and BUBAS need fewer steps of the same kind.

## The Symbolic VM runs first

BUCHAR's symbolic operators - `@d` for derivatives, `@integrate`, `@series`,
`@solve`, `@simplify`, `@table` and others - are evaluated by the Symbolic VM,
a symbolic engine inside the compiler. It runs before the scopes are built,
and it is the only part of the semantic layer that rewrites the syntax tree:
each operator it evaluates is replaced by the ordinary expression it produced,
written as if the programmer had typed it. Everything after it sees a program
with no symbolic operators in it, so derivatives and tables cost nothing at run
time. Imported modules are rewritten the same way before their own scopes are
built.

It runs first for a reason. The passes that resolve names and types record
their results as they go, and running them twice over a rewritten tree would
apply some work twice - a unit conversion, for instance. So the rewrite happens
once, before any of them. The one exception is an operator whose result
depends on a resolved type, such as rendering a quantity's unit as text. That
is left as a marked placeholder and rendered by the last pass.

## Units and dimensions are types

Physical dimensions are checked while types are resolved, not by a separate
pass. Base dimensions and units are recorded when they are declared. Adding
two quantities requires identical dimensions, a function such as `sin` or
`exp` requires a dimensionless argument, as does an exponent, and conversion
factors between units are computed at compile time.

Semantic errors are reported here, with their source location, before
anything is lowered. A type or dimension mismatch is the semantic layer's to
find. If one ever surfaced as an LLVM error instead, that would be a defect in
the semantic layer.

```text
main.bu:14:25: error: cannot add/subtract quantity[meter] and quantity[second]: dimensions must be identical
    let bad := distance + duration;
------------------------^
```

## BIR, BUCLE's Internal Representation

BIR is the representation every BUCLE language lowers to. Two properties
define it:

- **Language-neutral.** No operation names a language, a language's type or a
  language's runtime function. Above BIR the vocabulary is language-shaped:
  resolved types, dimension algebra, record layouts. Below it the vocabulary is
  machine-shaped.
- **Machine-shaped.** Its types are integers, floating-point numbers,
  pointers, arrays, structures and functions, and it measures sizes with the
  target's data layout. Records, tuples and arrays live in memory and are
  passed by pointer. BIR is not a portability layer and does not try to be
  one: it sits just above LLVM IR, with fewer operations.

It is small - a few dozen operations, in SSA form: arithmetic and comparison,
memory and heap access, calls, branches, and conversions between types.

**Reference counting is part of BIR.** Strings, lists and other shared values
are reference counted: each holds a count of its users and is destroyed when
the last one lets go. BIR has one operation to take a reference and one to drop
it. Reference counting belongs to the chassis, not to any language, so every
language that needs it uses the same two operations.

**The runtime is called, not inlined, at this level.** When a program needs a
runtime function - to concatenate strings, say - BIR only names the function
and calls it. Which definition answers the call is decided below BIR, in the
back end.

## Three tiers of lowering operations

The operations a lowering description can use come in three tiers:

- **Generic operations** live in the chassis and mean the same in every
  language.
- **Shared operations** live in the chassis too, but each language supplies
  the names of the runtime functions they call, so two languages can share the
  logic and differ only in names.
- **Language-only operations** live with the language that needs them, never in
  the chassis.

A new language pays only for what is new about it. PASCALLI needs no
language-only operation at all.

## Checked on every compile

A verifier checks the structure of BIR on every compile - that addresses,
sizes and calls are consistent. It catches a mistake in the lowering before
LLVM turns it into a crash or a misleading error, and LLVM's own verifier
checks the result after it.

The compiler's test suite records the BIR of its test programs in all three
languages. In its deeper mode it compares against that record, and compares
the BIR the interpreted and the generated lowering produce. A difference in
BIR is always a difference in the lowering, which LLVM IR, with its optimiser
and target detail, cannot promise.

BIR is not interpreted and not optimised. It exists to be checked and to be
translated. Optimisation is LLVM's job.
