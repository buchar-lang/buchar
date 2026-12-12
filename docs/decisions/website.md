<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Website decisions

Resolved decision gates whose answer lives in what the website receives from
this repository. A record is appended and never rewritten; only its **Status**
changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## The website publishes what the compiler produces and owns only its own words

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

`DOCS/WEB-1` was raised as one phase for the whole public site. The gates below,
resolved with the maintainer on 2026-10-01, split it along a line the tree
already draws: everything a site would show *about the compiler* is already a
derived, checked artefact of this repository, and everything else is editorial
writing this repository has no source for. Measured before deciding:

- The rendered corpus is self-contained static HTML - `out/docs/html/`, 2.4 MB,
  no `<script>` in any page - and carries the `bucle:shell-*` injection points
  `DG-HELP-1-K` provided for exactly this.
- `release.py` writes `<name>-release.json`, `<name>-SHA256SUMS.txt` and the
  winget manifest, which are the download page's data.
- The examples carry their own results, 444 tracked files under CC-BY-4.0
  (`DG-LICENCE-I`), and every one of the 45 `main.bu` files opens with a
  `# Demonstrates:` header.
- No text in `docs/` or `README.md` addresses students, teachers, engineers or
  industry. The purpose and audience pages are new writing, not a rendering.
- Free GitHub Pages serves only public repositories, and `origin` is private
  until `OTHER/IP-1`.

### DG-WEB-1-I - where the site is developed

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved: **(C) a split.** This repository produces everything that states a
fact about the compiler or changes with a release; a separate site repository
holds the authored pages, the site shell, news and deployment.

The deciding requirement is the maintainer's: the compiler's development record
- `docs/todo.md`, the phase logs, the phase index - must not carry the site's
development. The evidence then removed the case for the alternative rather than
weighing against it: the built site has to leave this repository anyway, because
the HTML is never committed here, and free hosting needs a public repository
this one will not be before `OTHER/IP-1`.

Rejected: **(A) everything in this repository**, which puts templates, landing
drafts, news and deployment phases into the compiler's record and rules out free
hosting before publication. Rejected: **(B) a separate project consuming raw
inputs**, which copies the marks, the licence texts and the example results into
a second tree where they drift, and invites a second renderer. Rejected: **(D) a
submodule or subtree**, whose pin moves are ref-writing operations no agent may
perform, and which every worktree would have to initialise separately.

What the split does not change: the landing page's claims are checked against
`docs/languages/buchar/user/current_limits.md` by reading, under any of the four.
No tool performs that check, and the export carries the page's Markdown so the
site repository can read it.

### DG-WEB-1-J - how the site receives the compiler's artefacts

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved: **an export folder**, `out/web-export/<version>/`, written per release
and never committed, with a manifest naming the version, the commit and the hash
of every file it holds.

Rejected: **the site build reading a tagged checkout of this repository**. It
needs no new script here, but the site's build then has to know this
repository's layout and breaks without warning when that changes; the export is
the one place the layout is stated. Chosen on complexity as well: the export
copies files that already exist.

### DG-WEB-BUCHAR-LEXER-A - the export carries the BUCHAR lexer

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-25), with the maintainer, at `buchar-lang`'s request: the
site highlights BUCHAR it publishes itself, the study page of
`DG-AIEVAL-TRANSFER-A` first, and `DG-HELP-1-I`'s lexer stays here, the site
holding no copy. **The export writes `tools/buchar_lexer.py`, a standalone form
of the renderer's lexer**: the derived keyword sets frozen into it as literals,
the class taken from the live `BucharLexer` with `inspect.getsource`, and the
file refused unless, loaded by path in an isolated interpreter with only
Pygments, it lexes every shipped `buchar` fence and example source exactly as
the renderer does. The path, the class `BucharLexer` and the alias `buchar` are
export contract, stated in `web_export.py` and named by the site's build; a
rename is a change in both repositories. The manifest stays format 1: the file
is hashed like every other, and nothing describes it there.

Amended (2026-10-25, `DOCS/WEB-BUCHAR-LEXER-FIX`): **the file is loaded without
writing anything.** The check's importlib loader cached bytecode beside it, so
the export hashed an interpreter-specific `tools/__pycache__/*.pyc`, and a site
loading it the same way would have written one into its verified import. The
file's docstring now gives `compile` and `exec` into a fresh module as the way
to load it, the check runs that recipe verbatim, and the export is refused if
loading leaves anything beside the file.

The renderer's own file cannot be exported as it is: it reads
`buchar_lexspec.cpp` from this tree on import and exits without it. Not taken:
**the keyword set kept in the tree**, refreshed by a command and checked by a
gate, so the file could be copied byte for byte - it reverses `DG-HELP-1-I`'s *nothing
to remember*; **the renderer loading the generated file**, which makes the
documentation render produce an importable artefact; **`docs/assets/`**, which
publishes the file as a download and puts it in the installer's render too.

### DG-WEB-1-A - hosting and domain

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved at the level of the class: **a free static host behind a project
domain** - `A2`, widened from "a forge's static pages" to include a static host
that is not a forge. The host itself and the domain name stay open and belong to
the site repository; the domain keeps its registration lead time.

Every artefact is static, so nothing needs a server. GitHub Pages allows a 1 GB
site with a soft 100 GB monthly transfer; Cloudflare Pages allows 20,000 files
and 25 MiB per file on its free plan; one version of the site is about 13 MB.
**The installer does not go on the site**: `buchar.exe` alone is 92,985,064
bytes, over the 25 MiB per-file limit, and where a release is downloaded from is
`DG-SIGN-1-D`'s channel, not this gate's.

Rejected: **(A1) a host's default domain**, an address that cannot survive
moving hosts. Rejected: **(A3) a server of the maintainer's own**, including a
home computer - infrastructure to run, and a download page that is down
whenever the machine is. Rejected: **a paid shared host with a database CMS**,
which keeps editorial content in a database outside Git, brings plugins to
patch, and ships analytics defaults that must be audited against the phase's
no-tracking constraint. A Git-backed browser editor over the site repository
remains available if editing in a browser comes to matter.

### DG-WEB-1-K, -L, -M, -N - example pages

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved: every published example gets a page generated from an authoring
master, the way `buchar_ai_guide.md` is generated - what the example is for,
what it demonstrates, its highlighted source, its console output, and selected
figures with captions. A brief paper per example.

**-K: extend `render_snippet_docs.py` with an example source kind**, rather than
writing a second renderer: one master format and one staleness gate, already
wired into `validate_agent_docs.py`. The cost is stated where it is paid. The
renderer accepts only active harness cases under `tests/`, and the examples are
deliberately not cases - `DG-EX-C` gives them no goldens, and
`check_examples.py` asserts only that each compiles and exits zero. The tool
therefore gains a second validation contract beside its first, and must keep
the two apart: an example snippet is never evidence of a compiler outcome.
Rejected: **a sibling renderer**, two master formats and two staleness gates.

**-L: masters in the documentation tree**, as
`docs/languages/buchar/authoring/examples/<bundle>/<nn>_master.md` generating
`docs/languages/buchar/examples/<bundle>/<nn>.md`, mirroring the AI guide. The
renderer's master discovery is non-recursive today and has to widen. Rejected:
**masters beside each example**, because `install_set.py` installs example
directories whole, so the master would ship.

**-M: the pages ship in the installer as well as on the site.** They join the
shipped set - `DG-INSTALL-1-H` amended first, then `shipped_docs.py` - so
`BUCLE/HELP-1` renders them for both destinations and the Markdown copy reaches
an agent working in a user's own project. A page joins once it exists:
`shipped_docs.py` refuses a member absent from the tree.

**-N: one example per bundle first**, six pages, proving the format before the
remaining 39 are written. The six are the ones that prove the most of it: each
has several runs and several figures, and one has films - `basic/03_machin_pi`,
`physics/04_projectile`, `math/01_newton_raphson`, `symbolic/01_differentiate`,
`data/05_plot_a_solution`, `pde/05_fdm_parabolic_evolution`. Rejected: **the
first example of each bundle**, which reads as a progression but includes
`basic/01_hello`, one console line and no figure, so it proves nothing.

**-K's form: the header binds the example.** A master's `snippet-doc` header
names one example folder, and `example-source`, `example-console` and
`example-figure` take paths relative to it - so the renderer refuses any file
outside that example, and one master describes one example by construction.
Rejected: **extending the `snippet` directive** with an `example` outcome and
repository-relative paths on every line, which mixes the two validation
contracts in one directive and ties a page to no example in particular.

**-J's command: `src/scripts/windows/packaging/web_export.py`, beside
`release.py`.** A standalone command run after a release, writing the manifest
`buchar-lang`'s importer asks for. Before any release it still exports - the
documentation, the examples and the identity - with no `release/` and
`publishable: false`, so the site has a real export to build against. Rejected:
**a step inside `release.py`**, which cannot be forgotten but leaves no export
until a release is cut. Rejected: **beside the renderer in `tests/docs/`**,
which keeps documentation tooling together but puts release data in a
documentation tool.

### DG-WEB-3-A, -B, -C, -D - benchmark pages

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-12), with the maintainer, before `DOCS/WEB-3` was built.

**-A: (A1) pages in the shipped corpus.** Each recorded cross-language
benchmark has a page generated from a master, beside one method page per set,
and they join `shipped_docs.py`, so the installer and the site carry them alike
(`DG-WEB-1-B`, B1) and the site's build needs no new section. The figures are
the one part with no shipped home: an example page's figures resolve because
`examples/buchar/` ships beside `docs/`, and `benchmarks/` does not ship. The
renderer therefore copies each figure a page shows from the benchmark's
`content/` into the rendered tree beside the page, by one rule in
`shipped_docs.benchmark_figure_destination`, which `check_release_current.py`
reads too. Nothing new enters the install set or the export, so this is not
class Q. Rejected: **shipping `content/` as an image component beside `docs/`**,
the examples' own shape, which changes `install_set.py` and adds an export
section for files the docs component can carry. Rejected: **(A2) a web-only
export section**, which breaks B1. Rejected: **(A3) records and figures only,
pages written by the site**, which has the site state facts about the compiler
that `DG-WEB-1-I` gives to this repository.

**-B: (F1) a standard-library SVG writer** in `benchmarks/generate_content.py`.
It draws only the three kinds of figure the pages need - time relative to C++
with the reference row drawn apart, seconds against size on log-log axes, and a
paired comparison - is byte-deterministic by construction, and needs nothing
installed. Its lane colours were checked for colour-vision separation against
`docs.css`'s light and dark grounds, and an SVG carries its own
`prefers-color-scheme` block, which is the only theme rule `docs.css` has, so an
`<img>` follows its page. Rejected: **(F2) matplotlib**, a heavy dependency
styled apart from `docs.css` whose SVG must be made deterministic by hand.
**(F3) BUCHAR's `io.plot`** is reconsidered when it gains bar charts; until
then, a figure about the compiler would also be drawn by the compiler under
test.

**-C: (R1) one reference machine, re-recorded for each release.** A record is
the reproducible artefact, not the run: timings are never reproduced byte for
byte, so `--record <machine>` keeps the results with the commit, the dirty
state, the compilers, their versions and flags, Python and NumPy, the CPU, the
OS, the date, the trials and the sizes, and every page shows it. The release
routine records every benchmark on the reference machine from a clean tree
before the release commit is chosen, and `check_release_current.py` refuses a
record made from a dirty tree, older than a change to its benchmark's sources
or the set's driver, or not what its content was drawn from.
`generate_content.py` refuses a benchmark holding two records rather than
choosing between them. Rejected: **(R2) several machines side by side**, which
shows spread but doubles what must be recorded and explained. Rejected: **(R3)
a recording for every benchmark change**, always current, but a slow
recording per change.

**-D: one generated method page per set.** The rules every benchmark keeps -
one program per lane, a reference row never ranked or a C++ oracle, the
smallest of `--trials`, one LLVM with `-ffp-contract=off` for C++, every answer
checked, one machine per release - are stated once, for a reader outside the
repository, on the method page, and a benchmark's own master states only what
is particular to it. `benchmarks/cross_language/README.md` links to that page
for the rules and keeps the driver and authoring material a contributor needs.
Rejected: **the method repeated on every page**, which drifts. Rejected: **the
page pulling its rules from the README**, which keeps the README the authority
but publishes text written for a repository reader.

### DG-WEB-4-A - the oneMKL lane, and the `buchar` set's pages

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-12), with the maintainer, before `DOCS/WEB-4` was built.

**(K2) published, marked optional.** The linear-solve page shows the in-tree
solvers, the SuperLU pack every installation ships, and the oneMKL lane. That
lane is labelled *optional* in every legend and on every page that names it,
and the record carries its provider's name and version, read from the table of
the library the run loaded, and its licence, the Intel Simplified Software
License. The page links `howto/enable_external_direct_solvers.md` for how to
enable it. It is what the provider ABI is for, and showing it is the point;
the cost is a lane a reader reproduces only with Intel's library. Rejected:
**(K1) in-tree and SuperLU only**, every figure reproducible from an install,
but silent on what an external provider buys. Rejected: **(K3) everything
unmarked**, which reads as though oneMKL ships, and it does not.

**The set's pages: a method page and one page per benchmark.** `DG-WEB-3-D`'s
method page per set holds the rules - one program and several implementations,
the in-process clock, every answer's status and residual checked, one thread,
optional backends marked, one machine. `linear_solve.md` carries the speed,
accuracy and quality modes as sections of one page, because accuracy is read
against speed: a method cheaper per iteration can still be slower to an
answer. Rejected: **a page per mode**, which splits that comparison across
pages. Rejected: **one page without a method page**, which departs from
`DG-WEB-3-D` for a set of one.

### DG-WEB-5-A - the offline header is the slot the site fills

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved: **(W3) a slot with fallback content.** `bucle:shell-header`, a single
marker the site inserted its header at, became the pair
`bucle:shell-header-begin` ... `bucle:shell-header-end`. Between them is the
offline header - a top bar carrying the brand, moved out of the sidebar - and a
site that wraps the page replaces everything in the slot with its own header.
Offline the bar is the corpus's only identity; on the site it is gone, so a
documentation page shows the mark once.

The measured problem: the brand was the first child of `nav.sidebar` on every
page, so on the site it sat directly under the site header's own mark. The site
may only insert at the markers, so the fix had to be the renderer's. The rule
the pair states is general - whatever only the offline copy shows goes inside
the slot - and `render_html_docs.py --self-test` refuses a page with no slot,
two slots, the old single marker, or a brand outside the slot.

Rejected: **(W1) a web variant of every page**, a `--target web` render without
the brand. It gives up DG-HELP-1-K's *one generator, two destinations, same
bytes*, and `check_release_current.py`, which sees rendered docs only through
commit and dirty state, could not notice the two variants drifting. Rejected:
**(W2) a marked offline-only region** the site drops: the same bytes too, but a
rule for one element rather than for the relationship, which is that the site's
header replaces the offline one. The cost W3 pays is a changed offline layout,
and a site wrapper that must replace the slot rather than insert at a marker -
one still searching for the old marker by substring finds the begin marker and
keeps the offline header beside its own.

### DG-WEB-6-A - the technology pages ship

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-12): **(T1) a section of the shipped corpus.** The four pages
describing how the compiler is built - the front end, the semantic layer and
BIR, the LLVM back end, and the JIT - live in `docs/technology/`, are named in
`shipped_docs.py`, and form the sidebar group *How BUCHAR is built*.
`DG-INSTALL-1-H` was amended to admit them. The site carries the installer's
set (`DG-WEB-1-B`, B1), so shipping them is also how the site gets them, and
the renderer, the closure checks and the export needed no new kind of page.

Rejected: **(T2) pages in the web export only.** It leaves the installer as it
was, but breaks B1 - the site would carry pages the installed corpus does not -
and needs a second page set in the export and on the site. A reader of the
installed documentation is as entitled to them as a visitor.

### DG-WEB-6-B - architecture only, until the source is published

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-12): **(P1) architecture only.** The technology pages
describe mechanisms - the grammar language, the AST machine, BIR, the tiers of
lowering, the runtime model, the JIT - and carry no source excerpt and no
repository path, so nothing in them depends on what `OTHER/IP-1`'s `DG-IP-B`
withholds. They are revisited when `OTHER/IP-1` lands.

Rejected: **(P2) architecture with source excerpts and paths.** It is more
convincing to a technical reader, and it publishes parts of a tree whose
publication has not been decided.

Amended (2026-10-14, `DOCS/UPDATE-34`, at the maintainer's request): **the
reader is someone who installs BUCHAR, not someone who reads BUCLE.** Excluding
source and paths was not enough: the pages explained mechanisms in the
spelling of languages that reader cannot see - grammar markers, the AST
machine's registers, the list of semantic passes. Every term on the pages is
now either something a BUCHAR user can see or type, a public LLVM concept, or
explained in plain words where it first appears, and a mechanism is named by
what it does, never by its spelling in a BUCLE description language. For the
same reason the pages describe the compiler and not the language, so
`buchar-for-ai.md` leaves them out: an agent writing BUCHAR gains nothing from
them, and their vocabulary is not BUCHAR's.

### DG-WEB-7-A - editor downloads sit with the release record

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-12): **(E1) with the release record, and no marketplace
yet.** A release carries one download per editor adapter - the `.vsix` as it
is, and a zip each for Vim, Emacs, KSyntaxHighlighting, Notepad++ and Pulsar,
holding an installation-shaped `editors/`, its `LICENSE` and an install note -
under `editors/` beside its record. The record's artefacts and its
`SHA256SUMS.txt` list them, and the web export carries them under
`release/editors/`, the one place the site may take download data from.

`release.py` makes them, not `web_export.py`: the record and its checksums are
written once, and the export must carry that record byte for byte, so a
download added at export time could not be listed by the record that vouches
for it. They are made from the staged image's `editors/`, which is what the
installer ships, so a download says nothing the installer does not - Emacs
therefore ships as source, not as `build_package.ps1`'s `.elc`, which is tied
to the Emacs that compiled it. Two inputs are release-step products nothing
rebuilds on its own, the `.vsix` and the Pulsar package, so each download is
compared with `editors/` when the release is cut and again by
`check_release_current.py`.

Rejected: **(E2) a new export section in every export.** It is present before
a release, but the site may not publish download data from an export that is
not publishable, so it gains nothing. Deferred: **(E3) also publish the `.vsix`
to Open VSX and the VS Code Marketplace.** It makes the package installable
from inside the editor, at the cost of a publisher account each and an
outward-facing act that is the maintainer's; it is reconsidered after
`OTHER/IP-1`.

### DG-WEB-15-A, -B - the remaining error pages

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-16), each as the specification recommended:

- **(A1) Each page draws on a pair written for it**,
  `tests/buchar/cases/compile/err_<code>_bad` and `err_<code>_good`, short
  programs written to be read, as the `guide_diag_*` pairs were. A regression
  case is shaped by the defect it pins rather than by a reader, and nine codes
  had no case that reported them first. The names carry the code, so they need
  no numbers from the maintainer's block. Not taken: (A2) the existing coded
  cases, each with a new repair beside it.
- **(B1) The error pages follow the examples and benchmarks in
  `buchar-examples-for-ai.md`.** The language file keeps the index, whose
  table names every page and whose text names `buchar explain`: an agent that
  hits a code has the compiler, and the command prints the page. The language
  file stays one an agent can read, inside the 500 KB of `DG-WEB-9-B` as
  amended, and the placement `DOCS/WEB-13` gave the first seven pages - after
  their index in the language file - moves with them. Not taken: (B2) the
  budget raised to about 600 KB, and (B3) a third file of error pages.

Decided with them: **a page may show a module of its case.** Three rules are
about modules - a private name used outside its module, a module whose
declared name does not match its import path, two modules sharing a file
name - and the second is reported in the module, not in the program. A
`snippet` on an error page may name another source of its case by its path
inside the case, `"file"`; with a `code` it is held to the coded rule against
the diagnostics located in that file, and a `case-diagnostic` naming the same
file quotes one, located by that path. Not taken: the module described in
prose only, which leaves the second rule without a page.

Decided with them, too: **B0030's message is made ASCII in this phase.** It
printed `'SI' → 'CGS'`, which the console delivered to its golden as
mojibake, and a page may not quote a mangled message - the renderer now
refuses a non-ASCII diagnostic. The arrow became `->` at its two sites, so
every code has a page. The other non-ASCII messages, the dashes of the view,
`dynarray` and string-slice refusals among them, are left as they are: no
page quotes one. Not taken: the page deferred to a phase that makes every
diagnostic ASCII.

### DG-WEB-14-A - an Activity is proven, not shown

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-16): **each Activity of BUCHAR by Example is solved by a
case the harness runs, and the page does not show the solution.** A solution
is the page's program with exactly the change the Activity asks for, in a case
named for the page's own: `<case>_activity`, and `<case>_activity_<step>` for
each further state an Activity asks the reader to reach - the compiler's
refusal before a repair, a second solver, a run without arguments. A compile
error and a runtime error are outcomes as much as printed output, so a case may
be any of the three, and a compile-pass one must have a run golden. An
`activity` directive under the page's *Activity* binds each case and renders
nothing: the renderer refuses an Activity bound to no case, a case named for no
program the page shows, `case-source` on a solution, and a solution no page
binds. The page keeps the exercise, and the harness keeps the answer under
parity, so an Activity can no longer go stale unseen.

Not taken: **the solutions rendered after each task**, which proves the same
and spoils the exercise; nor **Activities left as prose**, compiled once by
their author and by nothing after.

### DG-WEB-13-A - an error page is one command away

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-16): **(A1) the index pages, and `buchar explain <code>`.**
Each documented diagnostic code has a page - the refused program, the message
quoted from its case's golden, why, and the repair - and the diagnostics page
is their index, rendered from the language's registry so it lists exactly the
codes marked documented. `buchar explain B0023` prints the page from the
canonical Markdown the installation already carries under `docs/markdown/`, so
a message's code reaches its explanation offline, as `rustc --explain` does,
and nothing is embedded in the binary a second time. The command is core and
knows no code or language: the cut CLI passes its language key, and a
manifest's `tools.explain` registers it, so PASCALLI and BUBAS, which have no
pages, do not offer it. `check_install_image.py` runs it against every page
the image carries.

Decided with it: **the seven pitfall pairs became the first seven pages**, and
`diagnostics_and_pitfalls.md` became the index rather than a second copy of
them; the other codes stay `documented: false` until a page is written.
`check_diagnostic_codes.py` holds `documented` equal to the set of page masters.

Not taken: **(A2) the index pages alone**, which leave a message naming a
code with no offline way to its page. Nor **the pages embedded in the
binary**, which would let `explain` answer from a build tree, at the cost of
rebuilding the compiler for a documentation edit and carrying each page twice
in the image.

### DG-WEB-11-A..D - BUCHAR by Example

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-15), each as the specification recommended:

- **(A1) A page is a whole program.** It shows one compile-pass program
  entire, minus the repository banner, and the output the harness compares
  it with. A reader or an agent can copy it and it runs, which a region of a
  larger case cannot promise. Not taken: (A2) a region of a case, as the guide
  does.
- **(B1) Its cases are named for the book**,
  `tests/buchar/cases/compile/rbe_<nn>_<topic>/`, as the `guide_*` cases are,
  so they need no numbers from the maintainer's block and say what they
  teach. `case-source` refuses any other case. Not taken: (B2) numbered cases.
- **(C1) The book joins `buchar-for-ai.md` after the guide.** Whole programs
  are what an agent copies. Not taken: (C2) the book replacing the guide, and
  (C3) the book left out.
- **(D) The chapter list is the proposed twenty**: hello world and formatted
  output; primitives; bindings; custom types; conversions; flow of control;
  functions; strings; collections; vectors and matrices; units and
  dimensions; symbolic computation at compile time; linear systems and sparse
  matrices; finite differences; modules and the standard library; status
  values instead of exceptions; files and data; plotting; the command line
  and the outside world; using the `buchar` tool. The pilot is chapters 1, 11
  and 12.

### DG-WEB-10-A - the documentation takes the Learn shape

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-14): **(A1) five groups - Get started, Learn, Use, Go
deeper, For AI.** The sidebar and the index of the shipped documentation are
grouped as `rust-lang.org/learn` groups its material, plus BUCHAR's own slot
for agents: *Get started* (the first steps, the comparison with Python, MATLAB
and Fortran, the limits, editor support), *Learn* (the guide, symbolic
workflows, and the examples), *Use* (the references, units, diagnostics,
style, performance, the command line), *Go deeper* (how the compiler is built,
external solvers, what a compiled program carries, and the benchmarks), *For
AI*. Each index group is an `h2` with a stable id, which the site's Learn hub
links to; a label may change, an id may not. Every shipped page is in exactly
one group, and a group names only pages that ship - the renderer refuses
either disagreement, so there is no catch-all group a forgotten page can fall
into. BUCHAR by Example and the error index join *Learn* and *Use* when they
ship, not before.

Decided with it: **an index card carries the page's own lead sentence.** It
had carried `shipped_docs.REASON`, the reason a page is in the set, so the
index of an installation showed gate and phase codes to its reader. The lead
sentence is what the examples index already used, and it cannot drift from
the page.

Not taken, as the gate stated them: **(A2) Rust's own names, Get started /
Read / Grow / Master**, which a Rust reader recognises and a physicist does
not; and **(A3) today's groups, reordered.**

### DG-WEB-9-A - the agent evaluation stays internal

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-14): **(A2) the evaluation is kept internal and the page
only instructs.** *Using BUCHAR with an AI coding agent* tells a reader which
files to copy, where they go, and what each holds, and shows the `AGENTS.md`
template as it ships; it states no result. The evaluation is a maintained
asset all the same - `tests/ai_eval/` holds the tasks, a checker of each, the
protocol and a record per release and model - so the measurement is repeated
and kept, and only its publication is withheld.

Not taken, as the gate stated them: **(A1) the record published with the
model named, its date and its tasks** - the specification's recommendation,
on the ground that a dated record cannot overstate; and **(A3) the results
stated without naming a model.** Either can be taken later without new
measurement, because the records already exist; the decision is about
publication only.

Amended (2026-10-21, `DOCS/AIEVAL-1`, at the maintainer's decision): **A1 for
a record labelled as a pilot.** `buchar-lang`'s headline beat *Code an AI can
write* needs a page to link, and the site states nothing the import does not
carry. The pilot's record is published with the agents, the models, the date
and the tasks named, under a heading and a summary that say it is a pilot;
*Using BUCHAR with an AI coding agent* still only instructs. The release
records under `tests/ai_eval/records/` stay internal. `DOCS/AIEVAL-2`'s study
takes A1 for its own record when it lands.

Amended (2026-10-22, `DOCS/AIEVAL-TRANSFER`): **A1 holds, on the website
rather than in the shipped documentation.** The evaluation left this
repository for `buchar-aieval`, the canonical checkout's sibling
(`DG-AIEVAL-TRANSFER-A`), and its results reach `buchar-lang` as that
repository's export. The installation ships no result; *Using BUCHAR with an
AI coding agent* still only instructs.

### DG-AIEVAL-1-A..F - the agent-evaluation pilot

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-21), all as recommended:

- **A - a pilot first.** `DOCS/AIEVAL-1` runs the four existing tasks once
  per cell and publishes as a pilot; the pre-registered study is
  `DOCS/AIEVAL-2`. Not taken: the study first, with nothing to link until it
  lands; one phase holding both, which merges a fast page with a long
  campaign.
- **B - publication** is `DG-WEB-9-A`'s amendment above. Not taken: A3,
  results without a model named; or building the page and keeping it
  internal.
- **C - two agent tools**: Claude Code with `claude-opus-5-5`, and Codex CLI
  with its default model, named exactly in the record. Two vendors make one
  result harder to dismiss for little more harness. Not taken: Claude Code
  alone; two Claude models.
- **D - lanes**: BUCHAR, C++, Python, Octave and Wolfram. C++, Python and
  Octave get their standard library only - a language against a language -
  and Wolfram its built-ins, which are the language. The BUCHAR lane holds the
  required for-ai files only, without `buchar-examples-for-ai.md`. Octave is
  named as Octave, never as MATLAB. Not taken: a physicist's toolset (NumPy,
  SymPy, Octave's `symbolic`); the BUCHAR examples file.
- **E - isolation**: a run folder outside every repository, a fresh headless
  session per run with the agent tool's user configuration excluded, web
  tools off, and a network scan of every transcript. Not taken for the pilot:
  Windows Sandbox, where the Wolfram activation and both agents' logins would
  have to be rebuilt inside the image; `DOCS/AIEVAL-2` may take it.
- **F - the page**: a new `ai_eval` set in `DOCS/WEB-3`'s benchmark pipeline,
  in *Go deeper*, excluded from both for-ai bundles. It reuses the record ->
  content -> master -> shipped page path and its staleness checks. Not taken:
  *For AI*, which instructs; a separate pipeline; a hand-written page, whose
  numbers could drift from the record.

Amended (2026-10-22, `DOCS/AIEVAL-TRANSFER`): **F is reversed.** The page,
its record and its content left the shipped set with the study; `buchar-aieval`
renders the same page, byte for byte, into its export (`DG-AIEVAL-TRANSFER-A`).
A-E stand as the record of how the pilot was run.

### DG-AIEVAL-1B-A..C - the for-ai set an agent reads in few requests

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-21), all as recommended. The pilot's BUCHAR sessions held
20-37k tokens of documentation but spent 8-19 requests reaching it, so the
cost is round trips, not reading.

- **A - line ranges in the index, and an essentials file read whole.** The
  index names each section's file and line range, so one grep gives a `Read`
  its offset and length; the essentials file carries what a typical program
  needs in one read. Not taken: `buchar explain <topic>`, a core CLI command
  and a generated topic table that save no more than the ranges do, and whose
  lookups the eval wrapper would count as toolchain calls.
- **B - four files named `buchar_ai_*`**: essentials, index, reference,
  anthology. The names describe their roles and sort together, and renaming
  costs least before the release. Not taken: three files with the reference
  merged into the anthology, which reverses `DG-WEB-9-B` and makes the
  required copy four times larger; the old names kept beside one new file.
- **C - the essentials file is a snippet-first master**, each snippet from a
  passing case, with the Python comparison and the limits pages appended.
  Not taken: assembling it from selected guide headings, which writes no new
  prose but lands near 25-30k tokens.

### DG-AIEVAL-TRANSFER-A - the study leaves, its results reach the site as an export

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-10-22), by the maintainer: **the agent evaluation moves to
`buchar-aieval`, a private repository beside the canonical checkout, and its
results reach `buchar-lang` as a verified export (X1).** The study is a study
of BUCHAR, not part of developing it, so it is kept internal and only its
results are published, on the website. `buchar-aieval` writes
`export/<record>/` - the page, its tables and figures, the record, the task
texts - with a `manifest.json` of each file's SHA-256, and `buchar-lang`
imports it as it imports this repository's export (its SB2). The for-ai files
stay here: they ship in the installer, and the study evaluates them as a user
receives them, from an installed image. This reverses `DG-AIEVAL-1-F`'s page
in *Go deeper*, and `DG-WEB-9-A`'s amendment of 2026-10-21 now binds that
export rather than the shipped documentation. The logs of `DOCS/AIEVAL-1` and
`-1B` stay, as records of this repository's commits.

Not taken: **(W1) `buchar-internal/`**, which has no history to carry the
study's pre-registration commit; **(W3) `buchar-lang`**, whose repository
would carry the agent drivers and transcripts; **(X2) the site reading the
record**, which duplicates the table logic and proves no record; **(X3) a
hand-written page**, whose numbers can drift from the record.

### DG-WEB-9-B - the language and its examples are two files

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force; its budget amended by DG-INSTALL-6-B

Resolved (2026-10-14): **(B1) split.** `buchar-for-ai.md` carries the
language, which is the comparison with Python, the guide, the limits, the
diagnostics, the references and the command, and nothing else, under 400 KB;
the example and
benchmark pages are `buchar-examples-for-ai.md` beside it, in the shipped
set's order, under a header of their own. The single file was 1.66 MB, three
quarters of it example pages, so an agent read the language by search rather
than as a document. `index.md` names headings of the language file only, and
`README.md` lists the examples file as an optional copy.

Amended (2026-10-15, `DOCS/WEB-12`, at the maintainer's decision): **the
language file's budget is 500 KB.** BUCHAR by Example joined it after the
guide (`DG-WEB-11-C`), and the whole book took it to 432 KB, past the 400 KB
this gate first named. The aim stands - one file an agent can mostly read, a
quarter of the single file it replaced - and whole programs are what an agent
copies, so the budget moved rather than the book. `check_rendered_image.py`
now refuses a language file past it. Not taken: the book as a third optional
file, or appended to the examples file; either would have left an agent that
copies only the required files without it.

Rejected: **(B2) one file, unchanged**, for the reason above. Rejected: **(B3)
the examples left out**, since `markdown/` carries them: an agent working in a
user's project has no `markdown/` beside it, so whole programs would be one
installation path away rather than one copy.

### DG-IP-5-C - the site composes a download's URL by a rule the export states

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Phase:** `OTHER/IP-5` · **Resolved:** 2026-12-12 · **Status:** in force

Resolved: **(C2) the URL rule is export contract.** The site hosts no download
(DG-WEB-1-A); it links the GitHub release of the public repository. It
composes every link as
`https://github.com/buchar-lang/buchar/releases/download/v<version>/<file>`,
from the manifest's `version` and the base name of a record artefact's `file`,
with the tag of DG-IP-5-A and the flat release of DG-IP-5-B. `web_export.py`
states the rule in its docstring and as `DOWNLOAD_URL`, as it states the
lexer's path, so the export's format does not change.

The rule is checked against the one URL the release already vouches for, the
winget manifest's `InstallerUrl`. The site checks the URL it composes for the
installer against the exported manifest, so a drift fails its build.
`check_release_current.py` fails first, here, when a winget manifest beside
BUCHAR's record names another URL or another installer, so a mistaken
`--installer-url` is caught before the export reaches the site. The site's
side is `SITE/DOWNLOAD-1`'s, in the website repository.

Rejected: **(C1) a URL per artefact in the record, from a new `release.py
--download-base`.** It gives one source for every link, but it changes the
record, the export's format and the site's importer to carry a value a rule
computes.

Rejected: **(C3) a link to the release page only, `.../releases/tag/<tag>`.**
There is nothing to compose, but the reader takes one more step. And the site
could not link an editor download directly, which the Development page does
(DG-WEB-7-A).

## bglab on the site

### DG-BUCLE-LAB-5-B - how the site receives `bglab`

**Governs:** `src/scripts/windows/packaging/web_export.py` · **Status:** in force

Resolved (2026-11-01): **a `bglab/` subtree in the one export.** The maintainer
plans a `bucle/bglab` section of `buchar-lang.org`, reached from the Technology
page, and a Download page offering both installers. `out/web-export/<version>/`
gains `bglab/docs/` (the `bglab` set rendered), `bglab/examples/bglab/` (the
starters, beside the docs as in the image) and `bglab/release/` (the `bglab`
release record and checksums). `web_export.py --bglab-release-record` names the
record and refuses one cut from another commit than BUCHAR's. The manifest stays
format 1 and hashes the new files like every other, as DG-WEB-BUCHAR-LEXER-A's
addition did; the subtree's path is export contract.

Amended (2026-11-03, `OTHER/OUT-LAYOUT-1`, with the maintainer): **both products
are subtrees.** BUCHAR's pages, examples and release files moved from the
export's root to `buchar/`, the same shape as `bglab/`, while `identity/`,
`tools/` and `manifest.json` stay shared at the root. The manifest became format
2 and records `trust` and `publishable` under `products.<product>`, so the
bglab release's verdict is no longer only in its record. The format bump makes
a site import written for format 1 fail rather than look for paths that are
gone. Rejected: **keeping BUCHAR at the root**, which needed no site change but
left one product a subtree of the other's export. `--bglab-release-record`
became a second `--release-record`: each record names its product, so the
flag no longer has to.

Amended (2026-11-03, `DOCS/BGLAB-1`, DG-BGLAB-1-C): bglab's record lists the
`.bg` VS Code extension as an editor download, and `bglab/release/` carries
it, as `buchar/release/` carries BUCHAR's.

Rejected: **a second export folder** per version, which makes the site track two
imports and `check_release_current.py` two manifests for one release; and
**deferring the export**, which would have dropped the `bglab` pages from the
site's import the moment they left the BUCHAR set.
