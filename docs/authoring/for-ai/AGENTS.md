<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Writing BUCHAR in this project

Copy this file into your project and keep it beside your source. An agent
reads it before writing BUCHAR. The other file beside this one is an identical
mirror under the name a different tool looks for; keep whichever your tooling
reads, or both.

BUCHAR {{VERSION}}.

## Read this first

**`index.md` sits beside this file and is the fastest way in.** It maps what
you would search for - `dictionary`, `lambda`, `derivative`, `sparse matrix` -
onto what BUCHAR calls it and the section that explains it. Searching the guide
with Python vocabulary returns nothing, because the names differ even where the
ideas do not; the index is the bridge. Read it before searching.

`buchar-for-ai.md` carries the whole language reference in one document: the
comparison with Python, the full syntax guide, what the release cannot do, the
diagnostics, the standard-library references and the command reference. The
contents list at its top names every section in order. **Read it before
writing or changing a `.bu` file.** Every snippet in it comes from a test that
passes: most are compiled, the rest parsed, and one whose trailing comment
says `error:` is refused with that message. A construct spelled as the guide
spells it is accepted; a short snippet may lean on a declaration it does not
show.

`buchar-examples-for-ai.md`, when it sits beside this file, holds the worked
example programs and the benchmarks: whole programs, each with the output it
printed. Search it for a program close to the one you are writing. For what a
construct is guaranteed to do, `buchar-for-ai.md` is the authority.

## BUCHAR is close to Python, and the gaps are the point

BUCHAR reads like Python on purpose: indentation-friendly blocks, `let`/`var`
declarations, familiar control flow, familiar expressions. That resemblance is
what lets an agent transfer what it knows. It is also the trap.

**Write Python's logic, not Python's library.** Where BUCHAR differs it
differs deliberately, and the differences are stated in the first section of
the bundle. The ones that catch a Python author most often:

* A block opens with `:` and closes with `::`. Indentation is conventional
  only; the `::` is what ends the block.
* `let` is immutable, `var` is mutable, and mutation through a call needs
  `ref` at both the parameter and the argument.
* A trailing dot makes a float: `2.` is a float, `2` is an integer, and the
  two do not silently convert.
* Physical dimensions are part of the type. `quantity[m]` and `quantity[s]`
  do not add, and that is checked while compiling, not at run time.
* Symbolic work - `@d`, `@solve`, `@series` and the rest - happens **while the
  program compiles**. The executable contains the resulting arithmetic, not a
  symbolic engine.

## Do not invent features

This is the single most useful instruction in this file. An agent fluent in
Python will reach for a construct BUCHAR does not have and write it
confidently, because it looks like it should work.

**The bundle's section *Current BUCHAR limits* is the list of what does not
exist.** Read it. If a construct is not in the guide, it is not in the
language - do not infer it from Python, and do not write it hoping it
compiles. When the compiler refuses something, its message names a code
such as `B0023`, and `buchar explain B0023` prints that code's page: a refused
program, why it is refused, and the repair. Start there rather than guessing.

## Building and running

The installed compiler is `buchar`. It is the only executable this
installation provides.

```powershell
buchar compile main.bu --emit exe -O 2 -o build
buchar run main.bu
buchar fmt main.bu
```

`buchar compile --emit ll` emits LLVM IR and `--emit obj` an object file;
`-O 0` through `-O 3` select optimization. For an extra module search root,
set `BUCLE_MODULE_PATH` - the command line does not take `-I`.

The bundle's section *buchar - BUCHAR language CLI* is the full command
reference.

## What to check before saying a change works

1. It compiles: `buchar compile <file> --emit exe -o build`.
2. It runs and prints what you expected: `buchar run <file>`.
3. The dimensions are what you meant. A program that compiles can still be
   wrong about units if a quantity was declared with the wrong one.

Report what the compiler actually said. A BUCHAR diagnostic carries a file,
line and column, and quoting it is more useful than describing it.
