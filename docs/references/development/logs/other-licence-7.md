<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/LICENCE-7 - the contribution regime, and a check that keeps the licence map true

**Commit:** `e0b866cf` (2026-09-23)

Stage L7, the last stage of the `OTHER/LICENCE` campaign. It resolves
`DG-LICENCE-H`, writes the three documents a public repository is asked for
about contribution and provenance, and adds the checker that stops the licence
map going quietly out of date.

## The gate

`DG-LICENCE-H` is resolved in favour of **a contributor licence agreement, in
an individual and a corporate form, carrying a written undertaking that every
contribution stays available under an OSI-approved licence.** Issues, questions
and design discussion need no agreement of any kind; code does. The reasoning,
the rejected options and the GitLab hybrid that was considered are in
`docs/visions.md` per DT4.

The gate is usually framed as three instruments, and that framing hides where
the decision sits. Apache-2.0 section 5 already makes a submitted contribution
inbound-equal-to-outbound with the section 3 patent grant, so the tree has had
an inbound licence since L4. The question was what to add: a DCO adds an
attestation, a CLA adds the right to sublicense. Only the second is needed, and
only for one thing - offering the same code commercially - which the maintainer
holds as a plan rather than as a listed alternative, and which cannot be
retrofitted over contributions already merged.

Two things decided it beyond that. The friction argument against a CLA is about
drive-by contributions, which this repository is not seeking; for the
substantial contribution it does want, a signature is an ordinary professional
step, so the effect the objection describes is a filter here rather than a loss.
And the strongest argument for the CLA turned out to have nothing to do with
relicensing: Czech law places the exercise of economic rights in an employee
work with the employer, so an employed contributor may grant a licence they do
not hold, in good faith. A DCO obtains that person's certification and cannot
make a void grant good; a corporate CLA obtains the grant from the party that
actually holds the rights. That is the same rule `DG-LICENCE-A`'s fourth rider
already applies to the maintainer's own position, seen from the other side.

The undertaking in clause 6 was the condition on adopting the instrument, and
it is what separates this agreement from the ones that earned the suspicion. It
reserves the commercial offer and forbids the move to a non-OSI licence, so
doing what Elastic, MongoDB and HashiCorp did would breach the project's own
agreement. `CONTRIBUTING.md` states its limit rather than glossing it: it does
not promise Apache-2.0 in perpetuity, only an OSI-approved licence.

## The documents

`CONTRIBUTING.md` leads with what needs no paperwork, because that list is
longer and more wanted than the other one, and because a page that opens with a
legal requirement is a page nobody reads twice. It then says plainly what code
contributions the project is looking for - few, substantial, discussed in an
issue first - and gives both reasons for the agreement, including the
commercial one, which is the reason usually left unsaid.

`AI_USAGE.md` carries the policy and one thing the concept document did not
anticipate. 182 of the 1,013 commits carry a `Co-Authored-By` trailer naming an
assistant, and the trailer's ordinary meaning is a second human author who
shares the copyright. Under `DG-LICENCE-B` those commits are published. Left
unexplained, the record would appear to contradict the authorship claim the
same repository makes elsewhere, so the page states what the trailer records
and why it is kept rather than stripped.

`PROVENANCE.md` cites the record instead of asserting a posture, which is
correction 6's instruction. Findings D and I are its sections 4 and 6, with
every number re-measured against the tree rather than copied from L1: 28 C
runtime fragments against an `ALLOWED_CRT` allowlist of 66 names, and 92,064
submitted generated lines deriving from 42 templates, 6,302 lines of emitters
and the canonical inputs, with no emitter holding more than six raw string
literals. Section 8 says what is *not* closed, because a provenance page
claiming to have closed everything is the one not to believe.

The two agreements ship as drafts that say so on their face. Legal drafting is
out of scope for this campaign, and a form nobody has reviewed should not look
ready to sign. Publishing them in that state is deliberate: the terms can be
argued with before anybody is asked to accept them.

## The checker

`tests/docs/check_license_headers.py` verifies what the source tree *says*,
where `check_license_notices.py` verifies what a built tree *ships*. Three
rules: the two tags are present within the first 40 lines, the identifier is
the one the directory takes under `DG-LICENCE-D` and `DG-LICENCE-E`, and
anything not named by the exemption allowlist must carry a header. The third is
the direction that matters - a file kind nobody has classified fails, and is
then classified by someone who had to decide what it is.

It reads `git ls-files --cached --others --exclude-standard`, so a source file
written five minutes ago fails before it is staged rather than after, which is
the only moment its author still has it in mind.

Three things were learned by writing it, and each is a correction to something
this campaign had previously recorded:

**The four exempt categories were ten.** The queue entry anticipated JSON, test
case sources, `.tpl` templates and `.claude/`. Measured against the tree, the
exemptions are third-party, agent-config, licence-text, json, template, golden,
fixture, example-data, binary and repo-config, covering 2,898 files.

**One of the four was wrong, and `COPYRIGHT` said it too.** A test case source
*does* carry the tags - inside the project banner it already had, which is why
adding them shifted no golden. What carries none is the expected output: the
goldens, the markers that select a case's expectations, and the data files a
case reads while it runs. `COPYRIGHT` is corrected in place.

**L4 missed ten files.** Seven were hand-fixed: the root `CMakeLists.txt`,
`TRADEMARKS.md`, two phase logs, the two `graphics/logos/*/readme.md` files -
which take `LicenseRef-BUCHAR-marks`, not the repository licence - and
`src/gen/gen_runtime_abi.py`. The other three are the generated
`languages/<lang>/cmake/<lang>_init.cmake` products, and those were fixed at
the canonical authority: `emit_init_wiring.cpp` now emits the two SPDX lines at
both of its emission sites, and the files were regenerated and submitted rather
than edited in place.

## Files changed

**Added.** `CONTRIBUTING.md`, `AI_USAGE.md`, `PROVENANCE.md`,
`docs/legal/cla-individual.md`, `docs/legal/cla-corporate.md`,
`tests/docs/check_license_headers.py`,
`docs/references/development/logs/other-licence-7.md`.

**Changed.** `docs/visions.md` (the `DG-LICENCE-H` record), `docs/todo.md` (the
campaign entry rewritten: no phase remains, two maintainer-owned acts do),
`docs/references/phases/other-licence.md` (status, gate, stage),
`README.md` (a Contributing section, and links to the two new pages),
`docs/readme.md` (the two agreements in the Legal map), `COPYRIGHT` (the
test-case correction and the checker), `src/gen/emit_init_wiring.cpp` (the SPDX
lines at both cmake emission sites), plus the seven files that gained tags:
`CMakeLists.txt`, `TRADEMARKS.md`, `docs/references/development/logs/bucle-harn-13.md`,
`docs/references/development/logs/other-editors-4.md`,
`graphics/logos/buchar/readme.md`, `graphics/logos/bucle/readme.md`,
`src/gen/gen_runtime_abi.py`.

## Generated files regenerated

All three languages regenerated and submitted. Three products changed:
`languages/{buchar,pascalli,bubas}/cmake/<lang>_init.cmake`, two inserted lines
each. Every other submitted product is byte-identical, which is what confirms
the emitter change reached only what it was aimed at.

## Validated

- **Builds.** `cmake --build --preset build-llvm-mingw-release-dev` and
  `build-llvm-mingw-release-stable`, both clean.
- **The new checker**, passing over the whole tree: 3,260 files carry the header
  their directory takes, 2,898 exempt across ten categories.
- **Its negative controls**, all four failing as designed and leaving the tree
  clean: a new source file with no header, a file under `editors/` carrying the
  repository licence instead of MIT, a binary file of an unclassified kind, and
  a correct pair of tags over a drifted copyright text.
- **All six language suites** and the rest of the battery, recorded below.
- `python tests/docs/validate_agent_docs.py`: OK.
- `python tests/docs/check_stdlib_provenance.py`: 16 modules carry a record.
- `python tests/runtime/check_license_notices.py` on both trees.
- `python tests/examples/check_examples.py`: all 52 examples.
- `python tests/harness/test.py idempotence` for all three languages.
- `git diff --check`: clean.

## Remaining risk

**The agreements are unreviewed drafts.** They say so, and `CONTRIBUTING.md`
says so, but a reader could still take a draft for an instrument. Three points
inside them need a qualified reviewer rather than an author: the governing-law
clause, deliberately left unfilled; the assignability clause, which is where a
CLA naming a natural person becomes an obstacle in the transaction it was meant
to enable; and whether clause 6's undertaking is enforceable as drafted, since
it is the clause the whole design rests on.

**A Czech translation is not written.** The agreement's central argument is a
point of Czech law put to a largely Czech contributor population, in English.

**The signing mechanism does not exist.** `CONTRIBUTING.md` describes an
email-based procedure as provisional. A process that is not live on the day the
repository becomes public cannot gate a contribution that arrives that day;
whether to stand the mechanism up first or to open code contributions at a
stated later point is a publication-sequencing decision, and it belongs with
the filtered-history push that `DG-LICENCE-B` owns.

**The exemption allowlist is a judgement, not a proof.** Ten categories each
carry a reason, and a reader may disagree with any of them - `repo-config` and
`example-data` are the two most arguable. The check fails closed, so the cost
of a wrong call is a file that must be classified rather than one that slips
through.
