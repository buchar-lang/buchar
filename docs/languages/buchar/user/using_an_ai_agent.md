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
| `CLAUDE.md` | The same text under the name Claude Code looks for. |
| `GEMINI.md` | The same text under the name Gemini CLI looks for. Keep whichever of the three your tooling reads. |
| `buchar_ai_essentials.md` | What most programs need, read whole before the agent writes one: the rules, whole programs with the output each printed, the mistakes the compiler refuses, the comparison with Python, MATLAB and Fortran, and what this release does not do. |
| `buchar_ai_index.md` | Where everything else is: a table from what an agent searches for - `dictionary`, `lambda`, `derivative` - to what BUCHAR calls it, and every section of the two files below, each with its lines. |
| `buchar_ai_reference.md` | The language: the comparison with Python, MATLAB and Fortran, the syntax guide, what this release does not do, the diagnostics, the references and the command reference. |
| `buchar_ai_anthology.md` | Optional. The worked example programs, the benchmarks and the error pages, each a whole program with the output it printed. |
| `README.md` | What this page says, for the folder itself. It need not be copied. |

```text
your-project/
  AGENTS.md                   <- edit freely once copied
  buchar_ai_essentials.md     <- replace at each upgrade
  buchar_ai_index.md          <- replace at each upgrade
  buchar_ai_reference.md      <- replace at each upgrade
  buchar_ai_anthology.md      <- optional; replace at each upgrade
  src/main.bu
```

Then ask for the program you want, and ask the agent to compile and run it
before it reports that it works.

## The instruction file

This is the whole mechanism. The template below is the `AGENTS.md` the
installation ships, shown as it is; the installed copy states its release on
the line that names the BUCHAR version. Once copied it is yours: add your
project's own conventions to it, and keep the parts that send the agent to
the index and to the list of limits.

~~~markdown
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
~~~

## What the agent reads

**`buchar_ai_essentials.md` is what the agent reads first, whole.** It is
short, and every program in it is shown with the output it printed when the
test suite last ran, so an agent can copy a pattern rather than infer one.
It ends with *Current BUCHAR limits* - the list of what does not exist, which
stops an agent writing a construct that looks as if it should work.

**`buchar_ai_index.md` is where the agent finds the rest.** It names a place
as a file and a range of its lines, so the agent reads one section in one step
instead of searching a large file for it and guessing where the section ends.
Its tables are the bridge
between the two vocabularies - searching for `hash map` or `list
comprehension` finds nothing, because BUCHAR calls them `assoc` and `for ...
where` - and a listing after them names every section of the other two files,
one line each, for the agent to search.

**`buchar_ai_reference.md` is the language, in the order an agent needs it.**
The comparison with Python comes first, because that is the knowledge an agent
arrives with; the syntax guide follows, and then *Current BUCHAR limits* - the
list of what does not exist, which stops an agent writing a construct that
looks as if it should work. Every snippet in it is taken from a test that
passes: most are compiled, the rest parsed, and one whose trailing comment
says `error:` is refused with that message.

**`buchar_ai_anthology.md` is for copying from.** The example programs are
several times the size of the reference, so they are a file of their own, and
the index names the lines of each. Leave the file out if your project is far
from what the examples do.

## Keeping the files current

Every file states the BUCHAR version it was made for. When you upgrade the
compiler, copy `buchar_ai_essentials.md`, `buchar_ai_index.md`,
`buchar_ai_reference.md` and `buchar_ai_anthology.md` again, together: the language moves between releases,
an agent working from the last release's files writes constructs this one has
changed, and the index names lines of the files it was made with. Compare your edited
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
