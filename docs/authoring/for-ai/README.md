<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Using BUCHAR with an AI coding agent

Five files here, for one workflow.

| File | What to do with it |
| --- | --- |
| `buchar-for-ai.md` | Copy into your project. The whole language reference in one document, ordered for an agent. |
| `index.md` | Copy beside `buchar-for-ai.md`. It maps what an agent searches for - `dictionary`, `lambda`, `derivative` - onto BUCHAR's names and the section of the bundle that explains each. |
| `buchar-examples-for-ai.md` | Copy beside them if you want the agent to have whole programs to start from. The worked examples and the benchmarks, each with its output. |
| `AGENTS.md` | Copy into your project root. Most agents read it automatically. |
| `CLAUDE.md` | An identical mirror of `AGENTS.md`, for Claude Code. Keep one or both. |

## The workflow

```
your-project/
  AGENTS.md                   <- copied from here, edit freely
  buchar-for-ai.md            <- copied from here, replace at each upgrade
  index.md                    <- copied from here, replace at each upgrade
  buchar-examples-for-ai.md   <- optional; replace at each upgrade
  src/main.bu
```

`AGENTS.md` tells the agent that `index.md` and `buchar-for-ai.md` exist and
must be read before it writes BUCHAR. That is the whole mechanism: an agent
that has read the bundle writes BUCHAR that compiles, because every snippet in
the bundle comes from a test that passes.

## Why Markdown rather than the HTML pages

The same documentation is in `../` as HTML for you to read in a browser. This
copy is Markdown because that is what a language model reads most reliably,
and because you are expected to copy it into your own repository rather than
browse it.

## Keeping it current

Every file states the BUCHAR version it was generated for. When you upgrade
the compiler, copy them again - the language moves, and an agent working from
last release's bundle will write constructs this one has changed. `AGENTS.md`
is yours to edit once copied; the bundles and the index are not, and are
regenerated wholesale.
