<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Writing BUCHAR in this project

Copy this file into your project and keep it beside your source. An agent
reads it before writing BUCHAR. The two other files beside this one,
`CLAUDE.md` and `GEMINI.md`, are identical mirrors under the names Claude Code
and Gemini CLI look for; keep whichever your tooling reads.

BUCHAR {{VERSION}}.

## Read this first

**Read `buchar_ai_essentials.md` whole before writing or changing a `.bu`
file.** It is short, and it holds what most programs need: the rules every
line obeys, whole programs with the output each printed, the mistakes the
compiler refuses, the comparison with Python and what this release does not
have.

**For anything else, search `buchar_ai_index.md`; do not read it whole.** Its
tables map what you would search for - `dictionary`, `lambda`, `derivative`,
`sparse matrix` - onto what BUCHAR calls it, and its listing names every
section, one line each. Every place it names is `file:first-last`, the lines
of one section of a file beside it: read exactly those lines, and read several
in one step when you need several. Searching the reference with Python
vocabulary returns nothing, because the names differ even where the ideas do
not; the index is the bridge.

`buchar_ai_reference.md` is the whole language reference: the comparison with
Python, the full syntax guide, what the release cannot do, the diagnostics,
the standard-library references and the command reference. Read it by the
ranges the index gives. Every snippet in it comes from a test that passes:
most are compiled, the rest parsed, and one whose trailing comment says
`error:` is refused with that message. A construct spelled as the reference
spells it is accepted; a short snippet may lean on a declaration it does not
show.

`buchar_ai_anthology.md`, when it sits beside this file, holds the worked
example programs, the benchmarks and the page of each error code: whole
programs, each with the output it printed. The index lists its sections too.
For what a construct is guaranteed to do, `buchar_ai_reference.md` is the
authority.

## BUCHAR is close to Python, and the gaps are the point

BUCHAR reads like Python on purpose: indentation-friendly blocks, `let`/`var`
declarations, familiar control flow, familiar expressions. That resemblance is
what lets an agent transfer what it knows. It is also the trap.

**Write Python's logic, not Python's library.** Where BUCHAR differs it
differs deliberately, and the differences are stated in the first section of
the reference. The ones that catch a Python author most often:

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

***Current BUCHAR limits*, which closes the essentials, is the list of what
does not exist.** If a construct is not in the reference, it is not in the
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

The reference's section *buchar - BUCHAR language CLI* is the full command
reference.

## What to check before saying a change works

1. It compiles: `buchar compile <file> --emit exe -o build`.
2. It runs and prints what you expected: `buchar run <file>`.
3. The dimensions are what you meant. A program that compiles can still be
   wrong about units if a quantity was declared with the wrong one.

Report what the compiler actually said. A BUCHAR diagnostic carries a file,
line and column, and quoting it is more useful than describing it.
