<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Using BUCHAR with an AI coding agent

Seven files here, for one workflow.

| File | What to do with it |
| --- | --- |
| `buchar_ai_essentials.md` | Copy into your project. What most programs need, read whole before the agent writes one: the rules, whole programs with their output, the mistakes the compiler refuses, the comparison with Python and the limits of this release. |
| `buchar_ai_index.md` | Copy beside it. Where everything else is: a table from what an agent searches for - `dictionary`, `lambda`, `derivative` - to BUCHAR's names, and every section of the two files below, each with its lines. |
| `buchar_ai_reference.md` | Copy beside the index. The whole language reference in one document, read by the ranges the index names. |
| `buchar_ai_anthology.md` | Copy beside them if you want the agent to have whole programs to start from. The worked examples, the benchmarks and the error pages, each program with its output. |
| `AGENTS.md` | Copy into your project root. Most agents read it automatically. |
| `CLAUDE.md` | An identical mirror of `AGENTS.md`, for Claude Code. |
| `GEMINI.md` | An identical mirror of `AGENTS.md`, for Gemini CLI. Keep whichever of the three your tooling reads. |

## The workflow

```
your-project/
  AGENTS.md                   <- copied from here, edit freely
  buchar_ai_essentials.md     <- copied from here, replace at each upgrade
  buchar_ai_index.md          <- copied from here, replace at each upgrade
  buchar_ai_reference.md      <- copied from here, replace at each upgrade
  buchar_ai_anthology.md      <- optional; replace at each upgrade
  src/main.bu
```

`AGENTS.md` tells the agent to read the essentials whole, then search the
index for everything else and read the sections it names. That is the whole
mechanism: an agent that reads them writes BUCHAR that compiles, because
every program and snippet in them comes from a test that passes.

## Why Markdown rather than the HTML pages

The same documentation is in `../` as HTML for you to read in a browser. This
copy is Markdown because that is what a language model reads most reliably,
and because you are expected to copy it into your own repository rather than
browse it.

## Keeping it current

Every file states the BUCHAR version it was generated for. When you upgrade
the compiler, copy them again - the language moves, and an agent working from
last release's bundle will write constructs this one has changed. `AGENTS.md`
is yours to edit once copied; the other files are not, and are regenerated
wholesale. The index names lines of the files it was generated with, so
replace them together.
