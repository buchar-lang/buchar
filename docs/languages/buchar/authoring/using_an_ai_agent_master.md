<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../user/using_an_ai_agent.md"} -->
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

<!-- for-ai-file {"file":"AGENTS.md"} -->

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
