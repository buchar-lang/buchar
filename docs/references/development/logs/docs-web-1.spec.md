<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-1 - the project website

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed (2026-10-01); see `docs-web-1.md` beside this file.**
DG-WEB-1-A and -I through -N were resolved and are recorded in
`docs/visions.md`, *The website publishes what the compiler produces and owns
only its own words*. E1 to E4 were built here. W1 to W6 and DG-WEB-1-B through
-H passed to `buchar-lang`, restated there in
`docs/references/inherited_site_specification.md`. The version defect listed
under *Remaining risk* was fixed in this phase.

**This phase is not on the release path.** No `INSTALL` stage waits on it, and
the installer ships a rendered corpus whether or not a site exists. The reverse
is not true: the site's download page describes a release, so its *useful* form
follows the first one.

## What is asked

The project's public presence on the web. It is not a documentation site with
extra pages; documentation is one of five jobs it does.

1. **Presentation.** What BUCHAR is, who it is for, and why it exists - stated
   for someone who has never heard of it and owes it no attention. This is the
   job a repository front page does badly, because a reader who arrives there
   has already decided to look.
2. **Discovery.** The page a search engine returns for the language's name and
   for the problems it solves, and the source an AI assistant reads when it is
   asked about the language. Both audiences arrive with no prior knowledge and
   neither will clone a repository to get an answer.
3. **Documentation.** The corpus `BUCLE/HELP-1` renders, published unchanged,
   including the example pages this phase adds.
4. **Download.** Where a release is obtained, what its checksum is, and what
   its signature does and does not promise.
5. **News.** Releases, development notes, and enough visible activity that a
   reader can tell the project is alive - which is among the first things
   anyone evaluating a language checks.

It is **complementary to the repository, not a copy of it.** The repository
serves someone who has decided to read the source; the site serves everyone
before that point.

## Two repositories, one hand-off

DG-WEB-1-I splits the work. **This repository produces everything that states a
fact about the compiler or changes with a release; the site repository holds
everything else.** The two meet at one place, the export folder of DG-WEB-1-J.

| | This repository | The site repository |
| --- | --- | --- |
| Documentation | `BUCLE/HELP-1`'s corpus, unchanged | publishes it inside the site shell |
| Example pages | masters, the renderer extension, the generated pages | publishes them |
| AI guide and agent bundle | generated, already shipped | exposes them per DG-WEB-1-G |
| Release data | `release.json`, `SHA256SUMS.txt`, winget manifest | the download page's text over that data |
| Identity | `graphics/web/`, `TRADEMARKS.md`, licence texts | uses them from the export, holds no copy |
| Landing, about, audience pages, news, privacy | nothing | authored here |
| Shell, build, checks, deployment, domain | nothing | all of it |

The site repository needs its own short agent policy, including this
repository's Git safety rules, before an agent works in it. Its own work
tracking replaces this phase's stages W1 to W6 once it exists.

### The export folder

`out/web-export/<version>/`, written by
`src/scripts/windows/packaging/web_export.py --build <dev|stable>
[--release-record <path>]`, never committed:

```
out/web-export/<version>/
  docs/                 BUCLE/HELP-1's corpus, rendered by the command itself
  examples/buchar/      the shipped bundles, sources and results
  release/              <name>-release.json, <name>-SHA256SUMS.txt, and the
                        publishable winget manifest - only with a record
  identity/             graphics/web/*
  identity/licenses/    the licence set the build stages, TRADEMARKS.md included
  manifest.json         format, product, version, commit, dirty, trust,
                        publishable, and every other file's sha256 and size
```

- **The corpus is rendered into the export, not copied** from `out/docs/html/`,
  which could be older than the pages beside it.
- **`docs/` and `examples/` sit side by side**, as in the install image, so a
  page reaches an example's figures by the same relative path on the site.
- **One export describes one tree.** A release record cut from another commit
  is refused.
- **Before any release** the export still carries the documentation, the
  examples and the identity, with no `release/`, `trust: none` and
  `publishable: false`.
- **The version and the licence set come from the named build tree**, as
  `release.py` takes them, so the export says what that build ships.

The installer binaries are not in it: they exceed a static host's per-file
limit and are published over `DG-SIGN-1-D`'s channel.

### The example pages

Each published example gets a page generated from an authoring master - what
the example is for, what it demonstrates, its highlighted source, its console
output, and selected figures with captions. `BUCHAR/7-18` and `BUCHAR/7-20`
made every example leave presentable results behind for exactly this.

- **Masters** live at
  `docs/languages/buchar/authoring/examples/<bundle>/<nn>_master.md` and
  generate `docs/languages/buchar/examples/<bundle>/<nn>.md` (DG-WEB-1-L).
- **The renderer is `render_snippet_docs.py`, extended** with an example source
  kind (DG-WEB-1-K). The master's header names the example once, and
  `example-source` (optionally `file` for an imported module),
  `example-console` and `example-figure` take paths relative to it. An SVG
  figure is embedded; a film or a PDF is linked. `--self-test` runs the
  refusals as negative controls.
- **The pages ship** in the installer as well as on the site (DG-WEB-1-M).
- **Six first**, one per bundle (DG-WEB-1-N).

## What the repository already settles

- **The renderer and the documentation corpus are `BUCLE/HELP-1`'s.** The site
  publishes that output. It does not render, restyle or re-link it, and a site
  that built its own copy would reintroduce the drift DG-INSTALL-1-I's reversal
  removed - which is why *one generator, two destinations* is a constraint there
  rather than advice here. The site wraps those pages in its own shell at the
  `bucle:shell-head`, `bucle:shell-header` and `bucle:shell-footer` markers in
  `docs/authoring/page.html` (DG-HELP-1-K).
- **An artefact written for a reader with no repository access already
  exists.** `docs/references/development/language_ai_guide_authoring.md`
  requires a language AI guide to serve a reader "with no access to this
  repository", and `CLAUDE.md`'s LA7 keeps it offline, snippet-first, and free
  of phase codes, roadmap sentences and compiler internals. That is precisely
  the shape an assistant ingests well, it is generated from live harness cases
  rather than written by hand, and the project already produces one. The site
  does not need to author a machine-readable description of the language; it
  needs to decide how to expose the one it has, which is DG-WEB-1-G.
- **The visual identity exists.** `graphics/web/` carries `favicon.ico`,
  `social_card_1280x640.png`, and mark variants at 400 and 800 pixels for light
  and dark grounds, from `OTHER/LICENCE-6`. A site needs no new artwork.
- **The marks are separately licensed and the policy is written.** They are
  `LicenseRef-BUCHAR-marks` under `graphics/LICENSE`, and `TRADEMARKS.md`
  governs the names and the marks together. A public site is the most visible
  use either will have, so it follows that policy exactly rather than
  approximately.
- **The download channel is already decided, and it is not this phase's.**
  `OTHER/SIGN-1`'s DG-SIGN-1-D chooses a direct download with a published
  SHA-256 plus a winget manifest; `BUCHAR/INSTALL-4` produces the manifest and
  the checksums. The site presents that channel and must not invent a second
  one. DG-SIGN-1-E also requires a published route for a user who hits an
  anti-malware detection, and the site is where that route lives.
- **`README.md` is 253 lines and already does part of job 1.** Two texts
  introducing one language is the drift problem in prose, so DG-WEB-1-F decides
  whether there is one source or two. Its snippet runs `bucle run`; the shipped
  binary is `buchar`, so a landing page cannot copy it as it stands.
- **There is no CI in this repository.** `.github/workflows/` does not exist
  and every check in `tests/` is run by hand or from `src/scripts/windows/`.
  DG-WEB-1-D is now the site repository's to answer, and whatever it chooses
  does not become this repository's first CI.

## Constraints on this phase

- **The documentation on the site is `BUCLE/HELP-1`'s output, byte for byte.**
  If the site needs a different shape, the renderer changes and both
  destinations get it.
- **An example snippet is never evidence of a compiler outcome.** Harness cases
  carry goldens; examples carry none (`DG-EX-C`), and `check_examples.py`
  asserts only that each compiles and exits zero. The extended renderer keeps
  the two source kinds and their validation contracts distinct.
- **An example page is reader-facing shipped documentation.** It carries no
  phase code, decision-gate code or compiler internal, and every fenced command
  in it passes `check_shipped_commands.py` - `buchar`, never `bucle`.
- **A page joins the shipped set only once it exists**, and `DG-INSTALL-1-H` is
  amended before `shipped_docs.py`, in that order.
- **The site states nothing about the compiler that the compiler does not do.**
  A landing page is marketing in form and a factual claim in substance;
  `docs/languages/buchar/user/current_limits.md` exists, ships, and is what the
  site's claims are checked against.
- **No development-signed release is published.** The export records the trust
  level and `publishable` from the release record; the site refuses to publish
  download data from an export whose release is not publishable (DG-SIGN-1-F).
- **A page's licence position is visible.** Pages are Apache-2.0 with the LLVM
  exception; the marks on them are not. The footer states both rather than
  leaving a reader to infer one. Example figures, films and PDFs come from
  `examples/**/results/` and are CC-BY-4.0 (`DG-LICENCE-I`), and each carries
  its own SPDX tags.
- **No tracking beyond what a host gives for free**, and whatever is collected
  is stated on the site. A scientific audience reads privacy policies.

## Stages

This repository's stages:

| Stage | Concept | Deliverable |
| --- | --- | --- |
| **E1 - The example source kind** | `render_snippet_docs.py` accepts an example under `examples/buchar/<bundle>/` beside its harness cases, embeds its console output and selected figures with captions, and finds masters under `authoring/examples/` | The renderer extended, with negative controls (`--self-test`) for the example kind |
| **E2 - Six example pages** | One master per bundle, written as a brief paper | Six generated pages under `docs/languages/buchar/examples/` |
| **E3 - Shipping them** | `DG-INSTALL-1-H` amended, then `shipped_docs.py`; `BUCLE/HELP-1` renders them, its renderer and closure check accepting links to any shipped example file, not only sources | The pages in `out/docs/html/` and in the staged image, under an *Examples* sidebar group |
| **E4 - The export** | A command that writes `out/web-export/<version>/` from the rendered corpus, the examples, the release record and the identity files | The folder, and a manifest whose hashes the site repository checks |

Handed to the site repository, and recorded here until it exists:

| Stage | Concept | Deliverable |
| --- | --- | --- |
| **W1 - The landing page** | What BUCHAR is, who it is for, one snippet that shows why, and the two next steps: read, or download | The one page that is authored rather than rendered |
| **W2 - Publication** | The publish mechanism DG-WEB-1-D decides, over the export and the authored pages together | A command or workflow that puts the site live |
| **W3 - Identity and metadata** | Favicon, social card, page titles and descriptions, the licence footer, and the shell the documentation is wrapped in | A site that a link preview and a search result both show correctly |
| **W4 - Download and provenance** | The download page over DG-SIGN-1-D's channel: the artefact, its SHA-256, what the signature means, and DG-SIGN-1-E's detection route | The page a reader is sent to from anywhere |
| **W5 - The machine-readable surface** | Whatever DG-WEB-1-G decides, over the AI guide the project already generates | The answer an assistant gives about the language |
| **W6 - News** | Whatever DG-WEB-1-H decides, and the first entries | Evidence the project is alive |

E2, W1 and W5 are writing rather than mechanism. W1 has no existing draft, no
golden and no validator, and it decides whether a reader who has never heard of
the language reads a second page.

## Decision gates

DG-WEB-1-A and -I through -N are resolved; see `docs/visions.md`. The gates below
are open and belong to the site repository.

### DG-WEB-1-B - what the site carries

| Option | Scope | Trade-off |
| --- | --- | --- |
| B1 | The authored pages plus exactly the documentation set DG-INSTALL-1-H fixes | Site and installed corpus are the same pages, so a reader moving between them is never told two different things, and one closure check guards both |
| B2 | B1 plus reference material the image has no room for | A site has no size constraint, so it could carry more. But DG-INSTALL-1-H curated that set for the reader, not for disk space - it excludes design documents, harness internals, and pages describing features that do not exist |
| B3 | B1 plus a version of the repository's own development documentation | Serves a contributor, which is an audience the site does not otherwise have. It also publishes phase codes, decision gates and internal vocabulary to readers evaluating the language, which is the opposite of job 1 |

The export carries exactly B1's documentation, example pages included by
DG-WEB-1-M. B2 or B3 would widen the export first.

### DG-WEB-1-C - versioning

| Option | Model | Trade-off |
| --- | --- | --- |
| C1 | Latest only | One address, nothing to navigate, the simplest thing that works. A reader running last release's compiler is shown pages describing one they do not have |
| C2 | A version per release, `latest` pointing at the newest | Correct for anyone not on the newest release, and the installed corpus is already version-pinned so the two agree. Costs a path layout, a switcher, and old versions that stay published |

Worth deciding before the first publish rather than after: moving from C1 to C2
later changes every URL the site has handed out, including the ones a search
engine has already indexed and an assistant has already learned. The export is
per version under either.

### DG-WEB-1-D - how a publish happens

| Option | Mechanism | Trade-off |
| --- | --- | --- |
| D1 | A documented manual command the maintainer runs | A release is already a sequence of deliberate steps. It can be forgotten, and then the site describes an older release than the one being downloaded from it |
| D2 | A workflow in the site repository, triggered by a new export or a push | Cannot be forgotten. It is CI with credentials and a runner, but in the site repository, so it does not become the compiler's first CI |

Job 5 raises the stakes on this gate. News published by hand is published when
someone remembers; a site whose newest entry is eight months old says something
about the project that no landing page can unsay.

### DG-WEB-1-E - site search

| Option | Mechanism | Trade-off |
| --- | --- | --- |
| E1 | Whatever DG-HELP-1-D chose for the corpus, unchanged | One search surface for both destinations and nothing extra to build |
| E2 | A client-side index on the site only | Real ranked search where the cost of shipping JavaScript does not apply, while the installed corpus keeps its offline mechanism. Two implementations over one corpus |
| E3 | None; rely on the reader's search engine | A site that is indexed is searchable from outside it, which is most of the value. A reader already on the site then has nothing to search with |

### DG-WEB-1-F - the landing page and the repository front page

Two texts introducing one language drift exactly as two copies of a document
do, and this one cannot be solved by generating one from the other without
deciding which is canonical. It is the one open gate with a half in each
repository: the landing page is the site's, `README.md` is this one's.

| Option | Relationship | Trade-off |
| --- | --- | --- |
| F1 | One canonical introduction, rendered into both | No drift, by construction. The two places have genuinely different readers - one is deciding whether to care, the other has already cloned - so a text that serves both serves neither especially well |
| F2 | Two texts, deliberately different, with the factual claims shared | Each is written for its reader. The shared claims - what it does, what it does not do yet, what it costs - are the ones that can drift, and nothing mechanical prevents it |
| F3 | The site is the introduction; the README shrinks to a pointer plus build instructions | One introduction and one audience for it, and the repository front page becomes what a contributor actually needs. A reader who finds the repository first gets less than they do today |

### DG-WEB-1-G - the machine-readable surface

Job 2 names an audience that did not exist when most documentation conventions
were set: an assistant asked about the language, answering from whatever it can
retrieve. The project is unusually well placed here, because LA7 already
requires a guide that is self-contained, offline, snippet-first, and generated
from cases that pass.

| Option | Surface | Trade-off |
| --- | --- | --- |
| G1 | Publish the AI guide as one plain document at a stable, advertised address, and nothing else | Cheapest, and it exposes an artefact that already exists and is already validated. A stable address is the part that matters: it is what gets cited and re-fetched |
| G2 | G1 plus a site-level index of plain-text sources at a conventional location | Follows the emerging convention for pointing an assistant at a site's own text. The convention is young and may not last, and an unmaintained file is worse than none |
| G3 | G1 plus structured metadata in the pages themselves | Helps search engines present the pages richly and costs a template change. It says nothing to a retrieval system that reads the text anyway |
| G4 | Nothing beyond ordinary semantic HTML | Assistants read HTML perfectly well and this costs no maintenance. It gives up a stable citable address for the one document written precisely for this reader |

The gate is worth resolving with job 2 in mind rather than as a technical
detail: a physicist who asks an assistant "what compiles units natively?" is a
reader this project can reach at no marginal cost, and the guide is already the
answer.

### DG-WEB-1-H - news, and the boundary with the download page

| Option | Mechanism | Trade-off |
| --- | --- | --- |
| H1 | Authored pages on the site, newest first, with a feed | Fully owned, works with no account anywhere, and the feed is what a reader follows without visiting. Every entry is hand-written and the site goes quiet when the maintainer is busy - which is honest but visible |
| H2 | The site links to the forge's releases and shows the newest | Nothing to write twice, and release notes are already written for each tag. It covers only releases, so development between them is invisible, and it makes the site a frame around a forge page |
| H3 | H1 for development notes, H2 for releases | Each kind of news where it belongs, and the download page then presents DG-SIGN-1-D's channel rather than restating it. Two mechanisms to maintain |

The download page is the boundary case. `OTHER/SIGN-1` owns the *channel* -
what is published, with what checksum, over which package manager - and
`BUCHAR/INSTALL-4` produces the artefacts. The site owns only the *page*: it
presents what those two decide, links the manifest rather than copying its
hashes, and carries DG-SIGN-1-E's detection route. A download page that
restates a checksum is a second copy of a number that must not drift.

## Validation

This repository's half:

- `python tests/docs/render_snippet_docs.py --self-test` passes: every
  refusal of the example kind is a negative control.
- `python tests/docs/render_snippet_docs.py --check` passes over every master,
  harness-case and example kinds alike, and rejects an example master whose
  source, console file or figure is missing.
- `python tests/examples/check_examples.py` passes for every example a page
  shows, so no page presents a program that does not compile and run.
- `BUCLE/HELP-1`'s four checks pass with the example pages in the shipped set:
  `check_doc_closure.py`, `check_shipped_commands.py`,
  `scan_doc_constructs.py`, then the render and
  `check_rendered_image.py --stage`.
- Every file in the export matches the hash its manifest records, and its
  `docs/` is byte-identical to the corpus staged in the image for the same
  release - which is what proves *one generator, two destinations* held.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`.

The site repository's half, restated there when it exists:

- The published site serves every page in the chosen set, and every link,
  anchor, stylesheet and image resolves - the closure check `BUCLE/HELP-1` H5
  runs, executed against the deployed tree.
- A link preview renders the social card, the title and the description.
- The landing page's factual claims are checked against
  `docs/languages/buchar/user/current_limits.md` rather than against
  enthusiasm.
- The download page's artefact names and hashes resolve to what
  `BUCHAR/INSTALL-4` actually published for that release, and an export that is
  not publishable is refused.
- The machine-readable surface DG-WEB-1-G chose is fetched from the live site
  and is the current release's text.
- Light and dark rendering checked as `BUCLE/HELP-1` requires, marks included.
- `TRADEMARKS.md`'s policy is satisfied by the site's own use of the names and
  the marks, checked by reading it rather than by assuming it.

## Remaining risk

- **A site is a published surface with no uninstall.** A page that is wrong is
  wrong in public until it is republished, and search engines and assistants
  keep it longer than that. An assistant that learned a wrong claim may repeat
  it after the page is fixed, which is a failure mode documentation has not had
  before.
- **Example figures are links from `docs/` into `examples/`.** The shipped
  documentation pipeline has already met one defect in exactly that mapping - a
  link into `examples/` that the closure check passed and the renderer could
  not rewrite. A film is an HTML page with a script, so it is linked rather than
  embedded.
- **Every rendered page says "for BUCHAR development".**
  `render_html_docs.py`'s `version_string()` reads `project(... VERSION ...)`
  one line at a time, and `CMakeLists.txt` spreads that call over four lines,
  so the version is never found. The installed corpus has always carried it;
  the export makes it visible, because its manifest says `0.1.0` beside pages
  that do not.
- **The export's licence set is the build tree's.** Both build trees on the
  machine that wrote E4 predate `LICENSES/CC-BY-4.0.txt`, so an export from them
  lacks the text the example figures are licensed under. Rebuilding the preset
  corrects it; the export is right by construction for a current build.
- **Six pages, then 39.** The format is proved on six; the remaining examples
  are a writing commitment of the same size as the AI guide's master, and a
  half-covered gallery is visible.
- **News is a commitment, not a page.** Job 5 is the only one that needs doing
  again next month. A site with a news section that stopped is worse evidence
  than a site with none, so DG-WEB-1-H should be answered with an honest
  estimate of what will actually be written.
- **The landing page is the piece with no existing draft, no golden and no
  validator**, and it is the page that decides whether anyone reads a second
  one. It is also the easiest place to write a claim the compiler does not
  support.
- **The domain is a lead-time item, not an engineering one**, like
  `DG-SIGN-1-A`, and publishing on a temporary address before it is settled
  hands that address to every index that reads the site.
- **The site repository can be public before this one is.** Its links to the
  source repository resolve only after `OTHER/IP-1`, and until then nothing on
  the site may depend on them.
