<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Using BUCHAR with an AI coding agent

An AI coding agent knows Python well and has seen little or no BUCHAR. Left to
itself it writes Python's library calls in BUCHAR's syntax, confidently, and
the compiler refuses them. The installation carries what changes that: the
language documentation as Markdown written for an agent to read, and an
instruction file that tells the agent to read it before it writes a `.bu`
file.

## The files, and where they go

They are in the `docs\for-ai` folder of the installation, beside
`buchar.exe`. Copy them into the root of the project the agent works in.

| File | What it is |
| --- | --- |
| `AGENTS.md` | The instruction file. Most agents read a file of this name on their own when they open a project. |
| `CLAUDE.md` | The same text under the name Claude Code looks for. Keep one or both. |
| `buchar-for-ai.md` | The language: the comparison with Python, MATLAB and Fortran, the syntax guide, what this release does not do, the diagnostics, the references and the command reference. |
| `index.md` | A table from what an agent searches for - `dictionary`, `lambda`, `derivative` - to what BUCHAR calls it and the heading of `buchar-for-ai.md` that explains it. |
| `buchar-examples-for-ai.md` | Optional. The worked example programs and the benchmarks, each a whole program with the output it printed. |
| `README.md` | What this page says, for the folder itself. It need not be copied. |

```text
your-project/
  AGENTS.md                   <- edit freely once copied
  buchar-for-ai.md            <- replace at each upgrade
  index.md                    <- replace at each upgrade
  buchar-examples-for-ai.md   <- optional; replace at each upgrade
  src/main.bu
```

Then ask for the program you want, and ask the agent to compile and run it
before it reports that it works.

## The instruction file

This is the whole mechanism. The template below is the `AGENTS.md` the
installation ships, shown as it is; the installed copy states its release on
the line that names the BUCHAR version. Once copied it is yours: add your
project's own conventions to it, and keep the parts that send the agent to
the bundle and to the list of limits.

~~~markdown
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
~~~

## What the agent reads

**`buchar-for-ai.md` is the language, in the order an agent needs it.** The
comparison with Python comes first, because that is the knowledge an agent
arrives with; the syntax guide follows, and then *Current BUCHAR limits* - the
list of what does not exist, which stops an agent writing a construct that
looks as if it should work. A contents list at the top names every section.
Every snippet in it is taken from a test that passes: most are compiled, the
rest parsed, and one whose trailing comment says `error:` is refused with that
message.

**`index.md` is the bridge between the two vocabularies.** Searching the guide
for `hash map` or `list comprehension` finds nothing, because BUCHAR calls
them `assoc` and `for ... where`. Each row of the index names the heading to
search for instead.

**`buchar-examples-for-ai.md` is for copying from.** The example programs are
several times the size of the language file, so they are a second file: an
agent can read most of `buchar-for-ai.md` and search the examples for a
program close to the one it is writing. Leave the file out if the agent's
context is small, or if your project is far from what the examples do.

## Keeping the files current

Every file states the BUCHAR version it was made for. When you upgrade the
compiler, copy `buchar-for-ai.md`, `index.md` and `buchar-examples-for-ai.md`
again: the language moves between releases, and an agent working from the last
release's files writes constructs this one has changed. Compare your edited
`AGENTS.md` with the new template rather than replacing it.

## Checking what the agent wrote

A program that compiles has passed BUCHAR's type and dimension checks. Three
things are still yours to check:

- **It ran and printed what you expected.** Ask for the output, or run it
  yourself with `buchar run main.bu`.
- **Its quantities have the units you meant.** The compiler proves that the
  dimensions agree with one another; it cannot know that a length written as
  `12.5` was meant in kilometres rather than metres.
- **The agent quoted the compiler.** A BUCHAR diagnostic names a file, a line
  and a column. An agent that reports a refusal in its own words has often
  misread it; the [diagnostics page](diagnostics_and_pitfalls.md) explains the
  common ones and their repairs.
