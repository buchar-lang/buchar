<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-6 - technology pages for a reader outside the repository

Specification. Queue entry: `docs/todo.md`.

## Why

`buchar-lang.org` presents how the compiler is built - the front end, the
semantic layer and BIR, the LLVM back end, and the JIT - and states nothing
about the compiler that a page in its import does not (its SB3). The shipped
corpus says nothing about the compiler's insides today, so the site has no
source for any of it. These pages are the source. They are not language AI
guides, so LA7's offline, snippet-first rules do not bind them, but its
spirit does: describe what the code does, in the present tense, with no phase
or gate codes and no roadmap.

## Content, verified at `d03e1c75`

The substance, with the corrections to the first draft, is `buchar-lang`'s
`docs/concepts/web_content_architecture.md`, *Technology*. It must say:

- BIR is BUCLE's *Internal* Representation, language-neutral and
  machine-shaped, and "not a portability layer";
- the parsers are backtracking recursive descent with LL(1)-checked prediction;
- the grammar carries syntax and AST construction, and semantics are the
  semantic JSON's;
- the Symbolic VM runs before the scopes are built (the code; `visions.md`
  says after).

It must not claim TBAA, debug information, a BIR interpreter, a JIT start-up
time, or a harness case count it does not compute when rendered.

## Gate DG-WEB-6-A - where the pages live

| Option | Shape | Trade-off |
| --- | --- | --- |
| T1 | A section of the shipped corpus, *How BUCHAR is built*, in `RENDERED_PAGES` | Offline and on the site alike - the site carries the installer's set (DG-WEB-1-B, B1) - and the renderer, validator and export need no new kind |
| T2 | Pages in the web export only | The installer stays as it is. It breaks B1, and needs a second page set in the export and on the site |

**Recommendation: T1.** A reader of the installed documentation is as entitled
to it, and it costs nothing new.

## Gate DG-WEB-6-B - what is described before `OTHER/IP-1`

| Option | Scope | Trade-off |
| --- | --- | --- |
| P1 | Architecture only: no source excerpts, no file paths, nothing DG-IP-B withholds | Safe whatever DG-IP-B decides. The pages are less concrete |
| P2 | Architecture with source excerpts and paths | More convincing to a technical reader. It publishes parts of a tree whose publication has not been decided |

**Recommendation: P1, revisited when `OTHER/IP-1` lands.**

## Scope

- Four Markdown pages and their place in `shipped_docs.py` and the sidebar.
- The documentation validator's checks, as for any shipped page.
- A re-export for `buchar-lang`'s `CONTENT/TECH-1` and `CONTENT/AUDIENCE-1`.
