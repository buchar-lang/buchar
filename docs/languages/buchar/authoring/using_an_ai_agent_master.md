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

<!-- for-ai-file {"file":"AGENTS.md"} -->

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
