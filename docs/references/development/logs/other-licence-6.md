<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/LICENCE-6 - release hygiene: the front matter, and the last host dependency

**Commit:** `213e2313` (2026-09-22)

Stage L6 of the `OTHER/LICENCE` campaign, and the first stage no decision gate
governed. It discharges the L1 audit's finding L: the repository gains the two
files a reader arrives at, loses two stale tracked listings, stops printing
internal phase codes at its users, and stops reading a Windows system font to
build an icon.

## The two files a public repository is read through

`README.md` and `ROADMAP.md` did not exist. Everything the campaign has written
so far - `LICENSE`, `COPYRIGHT`, `NOTICE`, `TRADEMARKS.md` - answers a question
a reader asks second. The root had no answer to the first one.

`README.md` states what BUCLE and BUCHAR are, carries one worked snippet, says
how to build and how to run an example, and then states the licence position in
the form a user needs it: **a program you compile with BUCHAR carries no
obligation from this project**, and redistributing `bucle.exe` is the other case
entirely. It closes with concept section 11's authorship description, and points
at the phase logs as the evidence for it rather than asserting a posture.

**The snippet is a compiled program, not an illustration.** It lives at
`local/playground/buchar/readme_snippet/main.bu` during the phase, and the output
block under it is what `bucle run` printed - from the Dev tree and again from
Stable. A README snippet that does not compile is worse than none, because it is
the first thing a reader tries and the only one they will conclude anything from.

`ROADMAP.md` exists because `DG-LICENCE-B` withholds `docs/todo.md`. It states
where the project is (pre-release, converging on a BUCHAR compiler release), what
works today, what is missing before the release, and what is deliberately
deferred until after it - with no phase codes, no decision-gate codes, no dates
and no commercial content. Two claims in the first draft were checked against the
queue and corrected: the compiler has eight *named* integer widths rather than
eight distinct ones, and the pass-abort parity gap has **no** test covering it,
which the queue says in as many words and the draft had asserted the opposite of.
`docs/readme.md` now names `ROADMAP.md`, because its "tracking active work"
section linked only the file that will not be published.

## The readme set says what each name is

The four project names are recursive acronyms and the tree already knew all
four - they sit in each language's `manifest.json` and reach every generated
file banner - but a reader met them only as capital letters. `BUCLE's Unified
Chassis for Language Engineering`, `BUCHAR's Universal Computational Hammer for
Analysis and Research`, `PASCALLI's Academic Study Chassis for an Applied
Learning-oriented Language Implementation` and `BUBAS's Ultrasimple BUCLE
Applied Syntax` are now stated in every readme where their subject appears.

Each is followed by three short answers rather than a paragraph: what the thing
*is*, what it is *for*, and why it *helps*. The last is the one a reader
actually arrives for and the one the tree stated nowhere - that a language on
BUCLE is described rather than implemented; that a BUCHAR dimension error is
located at compile time and a BUCHAR derivative costs the finished program
nothing; that PASCALLI is the worked reference because it is complete and
readable end to end; that BUBAS earns its place by *disagreeing* with PASCALLI
about control flow, since infrastructure that serves one shape of language is
not infrastructure.

**The marks are in the pages now, and the variant follows the reader's theme.**
`graphics/logos/buchar/readme.md` requires the variant to match the ground and
forbids guessing at one it does not control. A Markdown surface is exactly that
case, so each mark is placed as a `<picture>` whose `<source>` carries
`media="(prefers-color-scheme: dark)"`: the light variant is served on a light
ground and the dark variant on a dark one, which satisfies the rule rather than
working around it. The 400 px artefacts from `graphics/web/` are used at a
declared width, unmodified and unrecoloured, which is the use `TRADEMARKS.md`
grants without asking.

One defect surfaced on the way: `languages/buchar/readme.md`'s acronym heading
carried a stray `**`, so it rendered with two asterisks hanging off the end.

## A diagnostic that cites a phase code cites nothing

`@factor` and `@integrate` ended their decline messages with `BUCHAR-3-2K` and
`BUCHAR-3-2L/DG-3-H`. Inside this tree those resolve; to a user of a published
compiler they are noise that looks like a reference. Both parentheticals are gone
from the message and the codes stay in the comment above each site, which is
where a reader who can resolve them stands. No diagnostic in this tree ends with
a full stop, and the shortened sentences do not either.

Four goldens carried the codes, and all four went through
`test.py update --case ... --force`, which is parity-gated: a golden cannot be
written unless the two compilation modes agree on it first. Two of the four are
`guide_ai_*` cases, so the rendered guides were re-run to confirm they never
carried the codes - `render_snippet_docs.py` wrote four files and changed none,
which is the evidence that LA7 was never breached here.

Two `main.bu` comments still name `DG-3-H`. They are case sources explaining why
the case exists, not text the compiler prints, and they are left alone.

## The icon pipeline no longer reads the host

`build_icons.py` rendered the `.buex` badge's `@` from
`C:/Windows/Fonts/arialbd.ttf`. `BUCLE/GRAPHICS-2` had already measured the
consequence: of twenty-two artefacts, twenty reproduce to the byte and those two
do not. A rasterised system glyph is also a font this project does not ship and
may not redistribute, which is why the item sat in a licensing campaign.

`sigil_layer` replaces it with the letterform's own anatomy, described in
fractions of the badge side so every icon size is the same drawing: a ring left
open on the right flank, the bowl of an `a` inside it, the straight stem on the
bowl's right ending in a foot, and the counter punched out of the bowl last.
`ImageFont` is no longer imported and the `OSError` fallback that drew a plain
circle is gone with the failure it handled.

**The first attempt was wrong twice, and both faults are worth recording.** It
drew three thin strokes of equal weight and it drew them at the final size.
`ImageDraw` does not antialias - the font path did, because FreeType does - so
a shape that had been smooth came back with stepped edges, which is what a
reader sees first. And the shape itself was not an `@`: it read as a circle
inside a circle, because the weight distribution the letterform depends on was
missing. The `a` is heavier than the ring, its counter is small, its stem is a
straight bar *beside* the bowl rather than merged into it, and the ring's
opening straddles 3 o'clock rather than sitting at one. Those four facts are
what make the mark legible, and none of them is recoverable from "three
strokes".

Both are fixed at once, because the second needs the first. The sigil is drawn
into an 8-bit coverage mask at `SIGIL_SS` times the badge side and area-averaged
down with `Image.BOX`, so each output pixel is the mean of 256 samples - the
antialiasing the glyph renderer had been doing. `BOX` rather than `LANCZOS`,
whose overshoot haloes a hard white-on-dark edge. The mask is also what buys the
counter: punching `fill=0` through the bowl after it is drawn lets the bowl
carry real weight, which a stroked ellipse cannot.

**It is drawn, not traced.** The letterform was studied at 600 px and its
anatomy described in the script's own parameters. Lifting a font's outlines as
coordinates would have carried the provenance question this change exists to
remove straight back in, one representation further down.

**The reproduction claim was measured on both sides of the change.** A run
against the unmodified script dirtied exactly `buchar_buex.ico` and
`buchar_buex_256.png` and nothing else, which both confirms `GRAPHICS-2`'s
finding and establishes that the pipeline is otherwise stable in this
environment. After the change, two consecutive runs produce identical bytes and
the same two files are the only ones that differ from the committed set.

The geometry was settled by rendering candidates and reading them, not by
arithmetic - first against the glyph being replaced at 256 px, then over the
whole frame set. Every `.ico` frame was extracted and read afterwards: the mark
holds at 128, 64, 48, 32 and 24, and 16 correctly carries no badge at all.

## The two smaller items

`dirlist.txt` and `filelist.txt` were tracked directory listings from 2026-08-04
naming `.codex` and paths that have since moved. Nothing in the tree reads them.
Both are deleted, and `dirlist.txt` joins `filelist.txt` in `.gitignore` so that
a locally regenerated listing cannot become tracked again - which is how the
first one got here.

The Emacs mode's `URL: https://github.com/pavelm75/buchar` was checked rather
than assumed: the account returns 200 and the repository returns 404, so the
claim is false today. `editors/pulsar/language-buchar/package.json` makes the
same claim. The maintainer confirmed it as the intended destination, so both
stand and `README.md` uses it; it becomes true when `DG-LICENCE-B`'s filtered
push lands, which is the campaign's last act.

## What L6 did not do

`README.md` does not carry the 1995 origin, which the stage specification asked
for. The repository records only that the banner read `1995-2025 North Bohemian
Computing Factory` and that `docs/visions.md` calls the origin "a student
project"; there is no sourced account of what happened in 1995, and the
maintainer chose not to state more than the tree supports rather than have the
public front matter carry a narrative nothing backs. The date survives in
`TRADEMARKS.md`'s account of the name and in `docs/visions.md`, and the
specification records the departure.

## Files changed

- `README.md` - new. Carries both marks, all four acronyms, and a what/for/why
  block per name.
- `ROADMAP.md` - new.
- `dirlist.txt`, `filelist.txt` - deleted.
- `.gitignore` - `dirlist.txt` added beside `filelist.txt`.
- `languages/buchar/sem/src/symbolic_pass.cpp`,
  `languages/buchar/sem/src/symbolic_integral.cpp` - the phase code removed from
  each diagnostic, with a comment at each site saying why.
- `tests/buchar/cases/compile/t542_symbolic_factor_declined/expected.error.txt`,
  `.../t545_symbolic_integrate_unsupported_error/expected.error.txt`,
  `.../guide_ai_158/expected.error.txt`, `.../guide_ai_159/expected.error.txt` -
  regenerated.
- `src/scripts/windows/graphics/build_icons.py` - `sigil_layer` and the
  `SIGIL_SS` constant added, `ImageFont` dropped.
- `graphics/icons/buchar_buex.ico`, `graphics/icons/buchar_buex_256.png` -
  regenerated with the drawn badge.
- `docs/graphics.md` - the pipeline reads nothing else from the host.
- `docs/readme.md` - the two marks, the BUCLE acronym and a what/for/why
  statement for each of the three languages; names `ROADMAP.md` beside
  `todo.md`.
- `docs/languages/readme.md` - the three acronyms with a purpose line each.
- `docs/languages/buchar/readme.md` - the BUCHAR mark, the acronym, and
  what/for/why.
- `docs/languages/pascalli/readme.md`, `docs/languages/bubas/readme.md` - the
  same, and PASCALLI's title now spells the language as the rest of the tree
  does.
- `languages/buchar/readme.md` - the BUCHAR mark, the stray `**` on its acronym
  heading removed, and a pointer to the reader's documentation.
- `languages/pascalli/readme.md`, `languages/bubas/readme.md` - the same
  pointer, and a rewrapped sentence each.
- `docs/todo.md`, `docs/references/phases/other-licence.md` - L6 closed, two
  standing constraints added.

## Generated files regenerated

- All three language trees regenerated before the first Dev build of the phase,
  per the agent policy. Nothing changed: `test.py idempotence` reports 66, 76 and
  47 indexed files matching the stable tree for BUCHAR, PASCALLI and BUBAS. No
  `bucle submit` is owed - the two edited sem sources are handwritten and appear
  in no `generated_files.lock.json`.
- `render_snippet_docs.py` rewrote its four documents with no content change.
- The icon pipeline, twice; two artefacts differ from the committed set and the
  other twenty do not.

## Validated

- **Builds.** `cmake --build --preset build-llvm-mingw-release-dev` and
  `build-llvm-mingw-release-stable`, both clean. Stable was built because the two
  edited files are handwritten and compile into *both* trees, so the updated
  goldens have to hold for both.
- **All six language suites, Dev, `--strategy parity --jobs auto`:** buchar
  compile 1179 passed / 0 failed; buchar frontend 190/0; pascalli frontend 36/0;
  pascalli compile 109/0; bubas frontend 16/0; bubas compile 19/0.
- **Stable:** buchar compile `--strategy hardcoded` 1179 passed / 0 failed.
- `python tests/examples/check_examples.py --build dev`: all 52 examples compiled
  and ran.
- `python tests/harness/test.py idempotence` for all three languages: OK.
- `python tests/runtime/check_license_notices.py` on both trees: 87 checks each.
- `python tests/docs/check_stdlib_provenance.py`: 16 modules carry a record.
- `python tests/docs/validate_agent_docs.py`: OK.
- **The README snippet**, run from both trees, printing the three lines the
  README quotes.
- **The badge**, read at 256, 64, 48, 32 and 24 px against the glyph it
  replaces; then the finished `buchar_buex_256.png` read whole and every frame
  of `buchar_buex.ico` extracted and read at 128, 64, 48, 32, 24 and 16.
- **Two consecutive pipeline runs** after the change: `md5sum -c` matches on
  both artefacts, and `git status graphics/` names those two and no others.
- **Every link and every image path in the nine readmes** resolved against the
  working tree by script, and each file confirmed UTF-8 and LF.
- `git diff --check`: clean. `README.md` and `ROADMAP.md` are LF; the four
  regenerated goldens are CRLF on disk and LF in the index, which is what every
  other golden in the corpus already is.

## Remaining risk

- **The repository URL is still false.** `github.com/pavelm75/buchar` returns
  404, and three files now assert it. It is a decision recorded rather than a
  fact verified, and it stays wrong until the push. Nothing checks it.
- **`ROADMAP.md` is a hand-derived snapshot and has no checker.** It restates
  what `docs/todo.md` holds, and the two will drift the first time a phase
  changes what works without touching it. The standing constraint in `todo.md`
  says so; nothing enforces it, and after publication the file it was derived
  from will not be visible to a reader who could notice.
- **"What works today" is an assertion about a corpus, not a proof.** It is drawn
  from the generated language guide and the example corpus, both of which are
  live, but the mapping from "there are cases for this" to "this works" is the
  author's. A feature with thin coverage reads the same as one with deep coverage
  in that list.
- **The badge is drawn, not redrawn by a designer.** It is a geometric
  reconstruction of the letterform's anatomy, and it reads correctly at every
  size the badge is drawn at, but it is deliberately not the same shape as the
  glyph it replaces - tracing that would reintroduce the provenance question.
  The `.buex` icon has therefore visibly changed, reviewable in the committed
  PNG, and a designer redrawing it would still be an improvement.
- **Only this badge is supersampled.** The `.bud` bars and every rounded
  rectangle in the pipeline are still drawn by `ImageDraw` at the final size and
  are still aliased. It was not touched because it is not what this stage was
  fixing, and its straight horizontal strokes hide the fault the `@` exposed -
  but the pipeline is now inconsistent in a way a later graphics phase should
  settle in one pass rather than per badge.
- **Only the Windows-font dependency was removed, not every host dependency.**
  The pipeline still needs a specific Inkscape and Pillow to reproduce bytes;
  `docs/graphics.md` now says exactly that rather than implying more.
- **Nothing here is a legal opinion**, and `README.md`'s licence section is a
  summary of `COPYRIGHT`, `NOTICE` and `NOTICE-COMPILED-PROGRAM.txt` written for
  a reader in a hurry. A summary that is subtly wider than the document it
  summarises is a licensing defect, and this one should be read by a qualified
  person with the others before publication.
