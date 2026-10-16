<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-8..15 - learning material: the AI bundle, Learn, BUCHAR by Example, the error index

Specification for one campaign. Queue entries: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.
The compiler half of the error index is `bucle-diag-code.md`.

**Status: every phase delivered** - `DOCS/WEB-8`, `DOCS/WEB-9` and
`DOCS/WEB-10` 2026-10-14, `DOCS/WEB-11` and `DOCS/WEB-12` 2026-10-15,
`DOCS/WEB-13`, `DOCS/WEB-14` and `DOCS/WEB-15` 2026-10-16
(`docs/references/development/logs/docs-web-8.md` to `docs-web-15.md`);
DG-WEB-9-A, -B, DG-WEB-10-A, DG-WEB-11-A..D, DG-WEB-13-A, DG-WEB-14-A and
DG-WEB-15-A, -B are resolved in `docs/visions.md`. What remains is the site's
share, listed at the end and scheduled in `buchar-lang`'s queue.

The campaign answers four requests, modelled on the Rust project's learning
material: a *For AI* offer that demonstrably works, a documentation structure
shaped like `rust-lang.org/learn`, a concept-ordered *BUCHAR by Example* book,
and an error index like `doc.rust-lang.org/error_codes/error-index.html`.
Everything here states facts about the compiler, so under `DG-WEB-1-I` it is
built in this repository and published by the site byte for byte (the site's
SB1). The site's own share is listed at the end and is not scheduled here.

## Measured before planning (2026-10-14)

**A fresh agent writes working BUCHAR from `for-ai/` alone.** Four Claude
subagents, each confined to a project folder holding only `CLAUDE.md`,
`index.md` and `buchar-for-ai.md` and given a copy of the 0.1.0 image, each
produced a program that compiles and prints the right answer: primes (first
attempt), a projectile with units and quadratic drag, Newton's method with `@d`
and `@integrate`, and a word count with `assoc` and a record (second attempt
each). They read 13k-25k tokens of the bundle by grep. The programs, outputs
and protocol are kept untracked in `local/playground/buchar/web-8/`.

**They succeeded despite the bundle, not because of it.** Defects every agent
hit, all in `tests/docs/render_html_docs.py` `build_bundle`, all mechanical:

- The link-stripping regex runs inside code fences, so every
  `name[params](operands)` loses its operands: `@d[x](f)` becomes `@dx`,
  `string[0..4](s)` becomes `string0..4`, `sparsematrix[float, 2, 3](...)`
  loses everything. **317 code lines across the bundle**, 162 of them in the
  language guide - every symbolic operator call and every typed constructor.
- The heading-demotion regex also runs inside fences, so **6,194 BUCHAR `#`
  comments** become `##`. Harmless to the compiler, but every agent built its
  table of contents with `grep '^#'`, which now returns code comments.
- `index.md` routes every row to `../markdown/...` and `G#anchor`, which do not
  exist in the copy workflow `README.md` prescribes. Agents mapped anchors to
  headings by hand.
- `README.md` says "three files" and omits `index.md`, which `AGENTS.md` calls
  "the fastest way in". `AGENTS.md` says the bundle's last section is the
  command reference; 62 example and benchmark pages follow it.
- `AGENTS.md` says every snippet "comes from a test that passes"; 199 of the
  guide's 335 snippets are `frontend-pass`, a parse, not a compile.

**Bundle composition.** 1.66 MB. The 46 example pages are 1.24 MB of it (75%),
benchmarks 129 KB; the language itself - guide, limits, diagnostics, reference
- is under 400 KB.

**Content gaps the agents reported**, each confirmed by a compiler diagnostic:
strings have no `<` and no page says so; there is no case conversion and no
sort, and `current_limits.md` names neither; `<value> in <unit>` is accepted as
an initializer and refused inside an expression, undocumented; no snippet
declares a reciprocal unit (`quantity[1 / meter]` works); a closed `expr` is
already a value and `@init` refuses it, undocumented; the builtin table says
`ord` takes an enum while the guide applies it to a `char`; the guide's
`ref p.a` region shows a `p` declared outside the region.

**The documentation's navigation.** `NAV_GROUPS` is Start, Guide, Reference,
Commands, Going further and How BUCHAR is built, plus generated Examples and
Benchmarks groups. Commands names four stems that do not ship;
`installed_editor_support` falls into "More" and has no card on `index.html`.
There is no book, no course and no error index.

## The model, and what BUCHAR has for each slot

| `rust-lang.org/learn` | BUCHAR today | Gap |
| --- | --- | --- |
| Get started | `getting_started`, `coming_from_python_matlab_fortran` | - |
| The Book | `buchar_ai_guide` - a dense reference held to 23% prose by AG2 | a narrative book; deliberately **not** scheduled, see below |
| Rust by Example | - | **WEB-11, WEB-12** |
| Rustlings | - | exercises at the end of each by-Example page |
| Grow: std docs, rustc, cargo books | `reference/*`, `cli/buchar`, style contract, performance | - |
| Grow: error index | `diagnostics_and_pitfalls` - 7 bad/good pairs, no codes | **WEB-13**, after `bucle-diag-code.md` |
| Master: Reference, Nomicon | `technology/*`, benchmarks, providers how-to | - |
| Domain books | the six example bundles | - |
| - | `for-ai/` | **WEB-8, WEB-9** - BUCHAR's own slot |

A narrative Book is left out on purpose. By Example plus the guide covers the
same ground at a fraction of the authoring cost, and every by-Example page is
proven by a case where Book prose would not be. Revisit after WEB-12.

## One pipeline, extended rather than doubled

```
authoring masters (Markdown + <!-- directive {json} -->)      harness cases + goldens
              \                                                   /
               render_snippet_docs.py  (stdlib; checks every directive
               |                        against the case and its golden)
               v
   generated Markdown corpus, tracked under docs/   --> --check staleness gate
               |
               render_html_docs.py  (markdown-it-py + Pygments, pinned venv)
               |-- out/docs/html/          -> install image  (install_set.py)
               |-- markdown/ + for-ai/     -> install image, web export
               v
   web_export.py -> out/web-export/<version>/ -> site import, wrapped at the shell markers
```

Every new kind of page in this campaign is a new master directory, one or two
new directives, and a navigation entry - never a second renderer, per
`DG-WEB-1-K`. Rejected for the whole campaign: **mdBook**, which is what Rust
uses, but adds a Rust toolchain to the release machine, a second Markdown
dialect, and a second renderer whose output the site's SB1 would have to
publish beside this one's; **Sphinx or MkDocs**, the same objection with a
theme layer on top. Both would also lose the case-backed directive checks,
which are the reason a BUCHAR snippet can be trusted.

## Phases

| Phase | Subject | Gates | Depends on |
| --- | --- | --- | --- |
| `DOCS/WEB-8` | The bundle carries code intact; the for-ai workflow resolves; the gaps the agents hit are documented - **delivered** | none | - |
| `DOCS/WEB-9` | The *For AI* page and a recorded agent evaluation - **delivered** | DG-WEB-9-A, -B (resolved) | - |
| `DOCS/WEB-10` | The Learn structure of the shipped documentation - **delivered** | DG-WEB-10-A (resolved) | - |
| `DOCS/WEB-11` | BUCHAR by Example: the tooling and three pilot chapters - **delivered** | DG-WEB-11-A..D (resolved) | WEB-10's group names |
| `DOCS/WEB-12` | BUCHAR by Example: the remaining chapters - **delivered** | - | WEB-11 |
| `DOCS/WEB-13` | The error index pages and the `explain` lookup - **delivered** | DG-WEB-13-A (resolved) | `BUCHAR/8-2` |
| `DOCS/WEB-14` | BUCHAR by Example follow-ups: a module beside the program, Activities proven by cases, the evaluation re-run - **delivered** | DG-WEB-14-A (resolved) | WEB-12 |
| `DOCS/WEB-15` | The remaining 102 error pages - **delivered** | DG-WEB-15-A, -B (resolved) | WEB-13 |

None writes build wiring or a class-listed file, so each fits beside any
compiler phase. WEB-8, -11, -12 and -13 add BUCHAR harness cases, so their test
numbers come from the maintainer's block.

### DOCS/WEB-8 - the bundle carries code intact

1. `build_bundle` applies link stripping and heading demotion to prose only,
   never inside a fence. A new property, checked by `render_html_docs.py
   --self-test` and by `check_rendered_image.py`: every fenced block in
   `buchar-for-ai.md` is byte-identical to the block in its source page.
2. `index.md` names bundle sections by their heading text, which is what an
   agent greps for, instead of `../markdown/` paths; `check_rendered_image.py`
   checks each named heading exists in the bundle, as it now checks each path.
3. `README.md` lists `index.md`; `AGENTS.md` states what the bundle holds and
   in which order, and the outcome claim says what is true: compile-error and
   compile-pass snippets compile as marked, `frontend-pass` ones parse.
4. The confirmed content gaps above become guide snippets or
   `current_limits.md` lines, each backed by a case. The `ord` row and the
   `ref p.a` region are corrected at their masters.

Validation: `render_html_docs.py --self-test`, a re-render, the image check,
`render_snippet_docs.py --check`, `validate_agent_docs.py`, the new cases under
`parity`, and the four evaluation tasks re-run against the new bundle.

### DOCS/WEB-9 - the For AI page and a recorded evaluation

A shipped page, rendered from a master, that tells a user how to give an agent
BUCHAR: the three files and where they go, the `AGENTS.md` template shown
verbatim from `docs/authoring/for-ai/AGENTS.md` (so there is no second copy),
the bundle's contents, and what the evaluation measured. Joining the shipped
set amends `DG-INSTALL-1-H` first, as every new page has.

The evaluation becomes a maintained asset: `tests/ai_eval/` holding each
task's prompt and a checker of its output, the isolation protocol, and a record
per release - model, date, compiler version and commit, attempts, verdict,
tokens read - in the shape `DG-WEB-3-C` gave benchmark records. A run needs an
agent and is the maintainer's, like a benchmark recording; nothing in the
harness calls a model.

**Resolved 2026-10-14: A2 and B1** (`docs/visions.md`). The page does not
state what the evaluation measured; the spec's sentence above saying it does
is superseded by A2.

- **DG-WEB-9-A - what the page claims.** (A1) the record published with the
  model named, its date and its tasks (recommended: the claim is the point,
  and a dated record cannot overstate); (A2) the evaluation kept internal and
  the page only instructs; (A3) results stated without naming a model.
- **DG-WEB-9-B - the bundle's shape.** (B1) split into `buchar-for-ai.md`, the
  language only, under 400 KB, and `buchar-examples-for-ai.md`, examples and
  benchmarks (recommended: one file an agent can mostly read, and examples
  still one copy away); (B2) one file, unchanged; (B3) the examples left out,
  since `markdown/` carries them.

### DOCS/WEB-10 - the Learn structure

The documentation's own index and sidebar take the Learn shape: **Get
started**, **Learn** (the guide, BUCHAR by Example, the examples), **Use**
(references, units, the CLI, style, performance, the error index), **Go
deeper** (how BUCHAR is built, benchmarks, external solvers), and **For AI**.
`build_index` writes one card per page, so every shipped page has one, and the
Commands group names only pages that ship. The site's Learn hub links into
these groups, so their names and anchors are part of the export contract.

**Resolved 2026-10-14: A1** (`docs/visions.md`), with the index cards
carrying each page's lead sentence rather than its `shipped_docs.REASON`.

- **DG-WEB-10-A - the groups.** (A1) the five groups above (recommended); (A2)
  Rust's own names, Get started / Read / Grow / Master, which a Rust reader
  recognises and a physicist does not; (A3) today's groups, reordered only.

### DOCS/WEB-11 - BUCHAR by Example, tooling and pilot

A page is one concept, one complete program, its output, a short explanation,
an *Activity* and *See also* links - Rust by Example's form. The page states
nothing a case does not prove.

Tooling, all in `render_snippet_docs.py`:

- Masters at `docs/languages/buchar/authoring/by_example/<nn>_<chapter>/<nn>_<topic>_master.md`,
  generating `docs/languages/buchar/by_example/...`; master discovery widens
  to that pattern. Order comes from the numbering, as example bundles' does,
  so no separate order file.
- `case-source {"source": ...}` renders a whole compile-pass program minus its
  banner. `case-output {"source": ...}` renders the case's
  `expected.stdout.txt` and refuses a case with no run golden - so what the
  page shows as output is what the harness compared.
- `render_html_docs.py` gains a book navigation kind: a chapter list and
  previous/next links. Since WEB-10 the examples are an entry of the *Learn*
  group (`EXAMPLES_GROUP`), so the book joins *Learn* the same way, and
  `nav_problems` must accept its pages as the example pages are accepted.
- The AG checks the example pages carry apply to book pages too.

Pilot: three chapters, chosen to prove the format - *Hello world and formatted
output*, *Units and dimensions*, *Symbolic computation at compile time*.

**Resolved 2026-10-15: A1, B1, C1, and D as proposed** (`docs/visions.md`).
The pilot built chapters 1, 11 and 12, two pages each. WEB-12 writes the rest
on the same terms: a chapter's folder name and title are fixed by
`BOOK_CHAPTER_TITLES` in `render_html_docs.py`, a page's program is an `rbe_`
case, and a compile-error a page shows is a `snippet` from its own `rbe_..._bad`
case.

- **DG-WEB-11-A - the unit of a page.** (A1) a whole program (recommended: an
  agent or a reader can copy it and it runs, which is the property the `ref
  p.a` fragment lacks); (A2) a region of a larger case, as the guide does.
- **DG-WEB-11-B - where its cases live.** (B1) `tests/buchar/cases/compile/rbe_<chapter>_<topic>/`,
  descriptive names, as the `guide_diag_*` cases are (recommended); (B2)
  numbered cases from the maintainer's block.
- **DG-WEB-11-C - the book and `buchar-for-ai.md`.** (C1) the book joins the
  language bundle after the guide (recommended: whole programs are what an
  agent copies); (C2) the book replaces the guide in the bundle; (C3) the book
  stays out.
- **DG-WEB-11-D - the chapter list.** Proposed, for the maintainer's
  feedback: 1 Hello world and formatted output; 2 Primitives (integer widths,
  `2.` against `2`, `bool`, `char`, `complex`); 3 Bindings (`let`, `var`, scope,
  `ref`); 4 Custom types (`record`, `enum`, `variant`); 5 Conversions; 6 Flow of
  control (`if`, `while`, `for`, `for ... where`, `match`); 7 Functions (`def`,
  tuple returns, `ref` and `own`, function values); 8 Strings; 9 Collections
  (`list`, `dynarray`, `array`, `set`, `assoc`, `view`); 10 Vectors and
  matrices; 11 Units and dimensions; 12 Symbolic computation at compile time;
  13 Linear systems and sparse matrices; 14 Finite differences; 15 Modules and
  the standard library; 16 Status values instead of exceptions; 17 Files and
  data; 18 Plotting; 19 The command line and the outside world; 20 Using the
  `buchar` tool.

### DOCS/WEB-12 - the remaining chapters

Content only, on WEB-11's format: the chapters DG-WEB-11-D keeps beyond the
pilot, each page a new case under `parity`. The maintainer may split it by
chapter range.

### DOCS/WEB-13 - the error index

One page per documented code and one index page, in the shape
`diagnostics_and_pitfalls.md` already has: the erroneous program, the
compiler's message, why, and the corrected program. The diagnostic text comes
from the case's golden, so a page cannot quote a message the compiler no
longer prints.

Tooling: masters at `docs/languages/buchar/authoring/errors/B<nnnn>_master.md`;
the `snippet` directive gains a `"code"` key, and a `compile-error` snippet
carrying one fails unless its golden's located diagnostic carries that code;
`case-diagnostic` renders that golden line. A checker reads the language's
registry (`bucle-diag-code.md`) and refuses a page for a code not in it, and a
registry code marked documented with no page. The seven existing pitfall pairs
become the first pages.

**Resolved 2026-10-16: A1** (`docs/visions.md`). The seven pitfall pairs are
the first seven pages, `diagnostics_and_pitfalls.md` became their index
rendered from the registry, and the other codes stay `documented: false`.
A page's quoted diagnostic is located in the program as the page shows it,
without the repository banner.

- **DG-WEB-13-A - how a user reaches a page.** (A1) the index pages, plus
  `buchar explain <code>`, which prints the shipped Markdown page from the
  installation (recommended: the compiler's message names a code, and the
  explanation is one command away offline, as `rustc --explain` does); (A2)
  the index pages only. A1 is a CLI addition under the cut-CLI rules.

### DOCS/WEB-15 - the remaining error pages

**Resolved 2026-10-16: A1 and B1** (`docs/visions.md`), with a page that may
show a module of its case, and B0030's message made ASCII so that every code
has a page.

Content on WEB-13's format, for every code the registry still marks
`documented: false` - 102 of 109 on 2026-10-16. Each page is a master
`authoring/errors/<code>_master.md`: a refused program carrying its code, the
`case-diagnostic` quoting its golden, why, and a compile-pass repair; the
registry flag flips with it, the page joins `shipped_docs.py` and
`image_baseline.txt`, and the index row renders itself. One page per rule
(DG-DIAG-CODE-C), so a page whose rule several messages report says so and
shows the commonest. The maintainer may split the phase by code range.

**Measured (2026-10-16).** Every undocumented code is reported by some
compile-error case, as `BUCHAR/8-2` required. 93 of them are the first located
diagnostic of at least one case; 9 - `B0006`, `B0020`, `B0035`, `B0036`,
`B0055`, `B0066`, `B0075`, `B0076`, `B0077` - only ever follow another error,
so no existing case can back their page under WEB-13's rule that the page's
code is the first one reported. The seven pages average 1.1 KB, so 102 more
add about 116 KB to `buchar-for-ai.md`, which is 443 KB against its 500 KB
budget (`DG-WEB-9-B` as amended).

- **DG-WEB-15-A - where the programs come from.** (A1) a new pair per code,
  `tests/buchar/cases/compile/err_<code>_bad` and `_good`, short programs
  written to be read, as the `guide_diag_*` pairs were (recommended: a
  regression case is shaped by the defect it pins, not by a reader, and nine
  codes have none that could serve); (A2) the existing coded cases, each with
  a new `_good` repair beside it - fewer cases, but a page then shows whatever
  a regression test happened to need, and the nine still need new ones.
  Under A1 the names are descriptive, as `DG-WEB-11-B` gave the book's, so no
  numbers are needed from the maintainer's block.
- **DG-WEB-15-B - the bundle budget.** (B1) the error pages leave
  `buchar-for-ai.md` for the examples file, `buchar-examples-for-ai.md`, and
  the language file keeps the index, whose table names every page and whose
  text names `buchar explain` (recommended: an agent that hits a code has the
  compiler, and `explain` prints the page; the language file stays one an
  agent can read); (B2) the budget moves again, to about 600 KB, as WEB-12
  moved it; (B3) a third file, `buchar-errors-for-ai.md`.

## The site's share - not scheduled here

Under `DG-WEB-1-I` these belong to `buchar-lang`'s own queue:

- `SITE/DOCBRAND-1` first: its `check_wrap.py` still looks for the single
  `bucle:shell-header` marker that `DG-WEB-5-A` replaced, so the next import of
  a current export fails the site build.
- A Learn hub page linking into WEB-10's groups, and the header entry for it.
  Learn is not one of the ten sections of its `web_content_architecture.md`,
  and its address is open in its DG-NAV-1-A.
- A For AI section linking WEB-9's page and the export's `docs/for-ai/` files.
