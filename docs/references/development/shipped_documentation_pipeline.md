<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How the Shipped Documentation Is Formed

What a BUCHAR installation carries as documentation, where each piece comes
from, and what to change when you want the shipped set to differ. This is the
reader's map of a pipeline whose parts are otherwise described only inside the
phase that built them.

Related references:

* [Documentation Toolchain Setup](documentation_toolchain_setup.md) — the
  Python environment the render needs
* [Work Tracking Contract](work_tracking_contract.md)
* `docs/references/development/logs/bucle-help-1.md` — the phase record, and
  `bucle-help-1.spec.md` beside it for why each decision went the way it did

## The one-paragraph version

Markdown under `docs/` is canonical. A release runs one Python script over the
subset that ships; that script writes HTML for a human, copies the Markdown
verbatim for an AI agent, and concatenates a single-file bundle. The image
carries all three. Nothing is rendered on the reader's machine and nothing is
committed — the output lives in `out/`, which is untracked, and is rebuilt from
the pages at each release.

## The parts, in order

```
docs/**.md                     canonical text, authored or generated
   │
   ├── tests/docs/shipped_docs.py     which pages ship, and why each one does
   │
   ├── docs/authoring/               the product's hand-written parts
   │     page.html, docs.css, for-ai/AGENTS.md, for-ai/bundle_header.md
   │
   └── tests/docs/render_html_docs.py     one run, three destinations
         │
         └── out/docs/html-buchar/
               *.html            the browsable corpus, index and all.html
               markdown/**.md    the canonical text, verbatim
               for-ai/           the essentials, the reference, the anthology, their index, AGENTS.md, CLAUDE.md, GEMINI.md, README.md
```

### What decides the set

`tests/docs/shipped_docs.py` holds it as data, with a stated reason for every
page. It is **not** the authority — `DG-INSTALL-1-H` in
`docs/references/phases/buchar-install.md` is, and the module is that gate's
executable form. Changing what ships means amending the gate and then the
module, in that order.

Four things read it: the closure check, the construct scanner, the renderer,
and (through `--list`) the install rules that stage the `docs` component. That
is the reason it exists at all: the set used to be a prose table, and four
consumers reading a prose table is four hand-maintained copies whose
disagreement is silent.

### What the render produces

One command, and it is the whole build step:

```powershell
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py
```

| Output | What it is | Who reads it |
| --- | --- | --- |
| `*.html` mirroring `docs/` | The corpus, styled, with a sidebar, per-page contents and highlighted BUCHAR | a person, in a browser |
| `index.html` | A generated index, built from the shipped set: the five `NAV_GROUPS` of `DG-WEB-10-A`, *Get started*, *Learn*, *Use*, *Go deeper* and *For AI*, each an `h2` with a stable id (`get-started`, `learn`, `use`, `go-deeper`, `for-ai`), and one card per page carrying the page's own lead sentence. The ids are part of the export contract: the site's Learn hub links to them, so a label may change and an id may not | a person, and the site |
| `languages/buchar/by_example/index.html` | The contents of BUCHAR by Example: its chapters in number order, a card per page. Each book page ends with previous, contents and next links; the sidebar's *Learn* group lists the chapters beneath *BUCHAR by Example* | a person |
| `languages/buchar/examples/index.html` | A generated index of the example pages, one card per page under its bundle; the sidebar's *Learn* group lists the bundles beneath *All examples* and links into it | a person |
| `all.html` | Every page in one document | a person using the browser's find |
| `markdown/**.md` | The canonical text, byte for byte | an AI agent, and anyone copying a page into their own project |
| `for-ai/buchar_ai_reference.md` | The language as one Markdown file, Python comparison first, under a contents list; only its prose is rewritten, and every code block is a page's, byte for byte | an AI agent, dropped into a user's repository |
| `for-ai/buchar_ai_anthology.md` | The example and benchmark pages as a second file, built the same way under a header of their own (`DG-WEB-9-B`), followed by the error pages in code order (`DG-WEB-15-B`); the language file keeps their index | an AI agent that wants whole programs, optionally copied beside the first |
| `for-ai/buchar_ai_essentials.md` | What most programs need, read whole first: a page `render_snippet_docs.py` renders from `buchar_ai_essentials_master.md` for this file alone - guide snippets, book programs with their output, the book's refused programs - followed by the Python comparison and the limits pages (`DG-AIEVAL-1B-C`) | an AI agent, before it writes a program |
| `for-ai/buchar_ai_index.md` | The sections to read first, what an agent searches for mapped onto BUCHAR's names, and every section of the two files above, each as `file:first-last` computed from the files it ships with (`DG-AIEVAL-1B-A`) | an AI agent, which searches it rather than reading it |
| `for-ai/AGENTS.md`, `CLAUDE.md`, `GEMINI.md` | A drop-in that tells an agent to read the index and the bundle | an AI agent |

### Why both Markdown and HTML

They serve different readers rather than duplicating one. HTML is for a person;
Markdown is what a language model reads most reliably, and what a user copies
into their own project so their agent learns BUCHAR from documentation rather
than from guesses.

This is not two copies of one page. The Markdown *is* the canonical text,
copied unchanged, and the HTML and the bundle are derived from it in the same
run. `tests/docs/check_rendered_image.py` asserts byte-identity with the
repository source, so a packaging step that rewrote a shipped page would fail
rather than ship.

## The four checks, and what each one alone cannot see

They overlap deliberately. Each was added because the previous set passed
something a reader would have noticed.

| Check | Question | Blind to |
| --- | --- | --- |
| `check_doc_closure.py` | Does every link, anchor and image in a shipped page have a target **in the shipped set**? | anything in prose; anything about how a page renders |
| `check_shipped_commands.py` | Does every command in a fenced block name only what an installation **has** — the right binary, and no repository-only path? | prose, deliberately — a page may name `bucle` or `tests/` when stating a fact about the project |
| `scan_doc_constructs.py` | Is every Markdown construct one the renderer handles, and is every table well-formed? | whether the content is right |
| `check_rendered_image.py` | In the **image's own layout**, does every reference and anchor resolve, is the shipped Markdown unchanged, does each bundle carry every code block as a page does, and does every range `for-ai/buchar_ai_index.md` names hold the section it names, with none left out? | nothing above it; it is the end-to-end one |

Two of those exist because of defects the others passed cleanly. A link into
`examples/` satisfied the closure check and could not be rewritten by the
renderer, because the defect was in the mapping between them rather than in
either. And four pages joined the set carrying 29 `bucle` invocations for a
binary that does not ship, because every other check either ignores prose or
strips fenced blocks — so the one place a runnable command can appear was the
one place nothing looked.

That check grew a second rule for the same reason. A shipped page told the
reader to run `python benchmarks/buchar/linear_solve/run.py --build dev`: the
binary is `python`, which is fine, and the argument is a harness directory no
installation carries. The rule now flags a fenced command naming `tests/`,
`benchmarks/`, `src/`, `out/`, `third_party/`, `local/` or `graphics/`.
`providers/` is deliberately not on that list — the image carries none, but a
reader *creates* one beside their own program — and neither is `languages/`,
whose `stdlib` subtree ships.

**Run them in that order**; each is cheap, and the later ones assume the
earlier ones pass:

```powershell
python tests/docs/check_doc_closure.py
python tests/docs/check_shipped_commands.py
python tests/docs/scan_doc_constructs.py
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py
python tests/docs/check_rendered_image.py --stage
```

The first three run on a bare Python. Only the render needs the environment,
which is what keeps a documentation change checkable by anyone.

## Changing something

| You want to | Change |
| --- | --- |
| Fix a defect in a shipped page | the Markdown under `docs/` — never the HTML, which is regenerated |
| Fix a page generated from a master | the master under `docs/languages/buchar/authoring/`, then run `render_snippet_docs.py` |
| Write or fix an example page | its master under `docs/languages/buchar/authoring/examples/<bundle>/`, then run `render_snippet_docs.py`; a new page also joins `shipped_docs.py`, under the `DG-INSTALL-1-H` row that covers every example page, and reaches the sidebar through the generated examples index with no `NAV_GROUPS` entry |
| Write or fix a BUCHAR by Example page | a compile-pass case `tests/buchar/cases/compile/rbe_<nn>_<topic>/`, its goldens through `test.py update ... --write-missing` (parity-gated), then its master under `docs/languages/buchar/authoring/by_example/<nn>_<chapter>/<nn>_<topic>_master.md` drawing on it with `case-source` and `case-output` - and `case-args` or `case-stdin` when the program takes its command line or standard input - then `render_snippet_docs.py`; a new page joins `shipped_docs.py` under the `DG-INSTALL-1-H` row for book pages, and a new chapter needs its title in `BOOK_CHAPTER_TITLES`. The numbering is the order; the book reaches the sidebar through its generated contents page, with no `NAV_GROUPS` entry |
| Write or fix an error page | a pair `tests/buchar/cases/compile/err_<code>_bad/` (`expect_error`) and `err_<code>_good/` (`compile_only`), the bad one's golden through `test.py update ... --write-missing` (parity-gated), then the master `docs/languages/buchar/authoring/errors/<code>_master.md`: a `snippet` with that `code`, its `case-diagnostic`, why, and a compile-pass repair - a module of the case is shown by naming its `file` (`DG-WEB-15-A`) - then `render_snippet_docs.py`. The registry's `documented` flag flips with it, the page joins `shipped_docs.py` (one reason covers every error page) and `image_baseline_buchar.txt`, and the index row renders itself |
| Read the render with its figures, as the image will show it | `python tests/docs/check_rendered_image.py --preview` after rendering, then open `out/docs/preview-buchar/docs/index.html`; `out/docs/html-buchar` alone has no `examples/` beside it, so its figure links resolve only in the image layout |
| Hand the corpus to the website | `src/scripts/windows/packaging/web_export.py --build <dev\|stable>`, which renders it again into `out/web-export/<version>/` beside the examples, the release record, the identity and the standalone BUCHAR lexer the site highlights its own pages with |
| Add or remove a shipped page | `DG-INSTALL-1-H` first, then `tests/docs/shipped_docs.py` |
| Change how a page looks | `docs/authoring/docs.css` or `docs/authoring/page.html` |
| Add something only the offline copy shows | inside the `bucle:shell-header-begin` ... `-end` slot of `page.html`: a site wrapping the page replaces the slot whole (`DG-WEB-5-A`), and `render_html_docs.py --self-test` refuses a page whose brand sits outside it |
| Change what an agent is told | `docs/authoring/for-ai/AGENTS.md`; `CLAUDE.md` and `GEMINI.md` are generated from it |
| Change the bundle's contents or order | `BUNDLE_ORDER` in `render_html_docs.py`, and the header in `docs/authoring/for-ai/` |
| Add a Markdown construct the corpus has never used | the allowlist in `scan_doc_constructs.py`, plus a fixture in `tests/docs/fixtures/` |

**`docs/authoring/` holds the hand-written parts of the product** — the page
template, the stylesheet and the agent drop-ins — on the same principle as
`docs/languages/buchar/authoring/`, which holds the masters for generated
pages. They are shipped material rather than test material, which is why they
do not live beside the scripts that consume them.

## Two rules that are not negotiable

**A defect in a shipped page is fixed in the Markdown and never in the HTML.**
The output is derived, exactly as `out/generated/` is derived from the language
JSON, and an edit to it is lost at the next release.

**The HTML is never committed.** It goes to `out/`, which is ignored, and is
rebuilt from the then-current pages at each release. A committed HTML tree
would be a second authored copy of every page, able to go stale between an edit
and a regeneration — which is the thing the whole arrangement exists to
prevent.
