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

In BUCHAR the passes run in this order:

1. check that every block is closed and placed where it may be;
2. resolve imported modules;
3. **run the Symbolic VM**;
4. build the scopes;
5. collect the declarations;
6. reject reserved names;
7. resolve names;
8. check forward references;
9. resolve built-in functions;
10. resolve types, units and dimensions;
11. settle the types of recursive calls;
12. render the remaining symbolic results.

PASCALLI uses a shorter list of the same kind. BUBAS needs one pass written in
C++ and nothing else, which shows the range a language can take.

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

It has about 45 operations, in SSA form:

| Group | Operations |
| --- | --- |
| Constants and arguments | integer, floating-point and string constants, function arguments |
| Arithmetic | add, subtract, multiply, signed and unsigned divide and remainder, floating-point divide |
| Bits | and, or, exclusive or, shifts |
| Comparison | integer and floating-point compare |
| Memory | load, store, stack allocation, address computation for fields and elements, copy, move, fill, size of a type |
| Heap | allocate, free, null pointer |
| Reference counting | retain, release |
| Calls | direct and indirect calls, function and global addresses |
| Control flow | return, branch, conditional branch, phi |
| Other | select, cast |

Integer and floating-point addition share one operation, and the back end
chooses the instruction from the operands' type.

**Reference counting is part of BIR.** Strings, lists and other shared values
are reference counted, and BIR has a retain and a release operation for them.
Both accept a null pointer, and a release that brings the count to zero
destroys the object. Reference counting belongs to the chassis, not to any
language, so every language that needs it uses the same two operations.

**A runtime call is a declaration.** When lowering needs a runtime function, it
declares that function in BIR, with no body, and calls it. Which definition
answers the call is decided below BIR, in the back end.

## Three tiers of lowering operations

The operations a lowering description can use come in three tiers:

- **Generic operations** live in the chassis and mean the same in every
  language.
- **Shared operations** live in the chassis too, but take the names of the
  runtime functions they call from the language's lowering description, so two
  languages can share the logic and differ only in names.
- **Language-only operations** live with the language that needs them, never in
  the chassis.

A new language pays only for what is new about it. PASCALLI lowers entirely
through generic and shared operations and needs no language-only operation at
all.

## Checked on every compile

A structural verifier checks BIR on every compile by default: address
computations, bulk memory operations, call arity, function addresses and type
sizes. It catches a lowering mistake before LLVM turns it into a crash or a
misleading error, and LLVM's own verifier checks the IR after it.

BIR can be printed as text, and the compiler's test suite keeps recorded BIR
for programs in all three languages. In its deeper mode it compares that
recording and also compares the BIR the interpreted and the generated lowering
produce. A difference in BIR is always a lowering difference, which LLVM IR,
with its optimiser and target detail, cannot promise.

BIR is not interpreted and not optimised. It exists to be checked and to be
translated. Optimisation is LLVM's job.
