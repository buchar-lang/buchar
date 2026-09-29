<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/REPRO-2 - the scan was narrower than the claim it was being read as

**Commit:** `0983d79f` (2026-09-29)

`check_reproducible_paths.py` refused the repository root inside a binary that
reached a staged image. Three things fell outside that and each of them was
read as covered: a library staged for a benchmark lane, a payload inside a zip,
and a path typed into a document rather than emitted by a compiler. The rule
did not change; what it is applied to did.

## `out/package/` - a green result over an absent directory

The stated hole was a SuperLU built for a benchmark lane and never staged into
an image, which nothing scanned. `out/package/` is where it lands, along with
the packs `build_superlu_provider.ps1` stages and everything CPack writes, so
it is now a third group in the `--build` scan beside `shipped` and `fragment
bitcode`. It is repository-relative rather than preset-relative because that is
where it sits; naming it against a build tree printed a member as two levels of
`..` and told the reader where it is not.

**A group that is not there is now said to be not there.** That is not cosmetic
here. The whole defect class this phase closes is a clean line read as an answer
about something nobody looked at, and an absent `out/package/` with a silent
"0 carrying a build path" is exactly that shape one level up. The report names
each group and its root, and marks an absent one `(absent)`.

## The zip, and why the container's own bytes prove the point

`BUCHAR/INSTALL-2B` decompressed the shipped `.vsix` by hand for its widened
audit and recorded that a container hides its payload from a byte search. That
is now in the checker: a zip is opened and every member scanned, recursively,
because the release archive carries the `.vsix` inside it.

Measured on the real shipped package rather than a synthetic one. Taking a
string that exists only inside `extension/package.json` - `"displayName"` - it
is present in that member and **absent from the container's own bytes**, and
the widened scan finds it. Deflate is the whole reason: the container states
almost nothing about what it holds.

A staged negative control says the same from the other side. A zip written with
a refused root in one member and nowhere else fails the scan, while a byte
search over the container is clean; the probe script asserts that second half
rather than assuming it.

**The Inno Setup installer is the one this cannot answer for**, and it is the
single file a user downloads. Its payload is LZMA and nothing here opens it, so
a clean line over it would be a false negative on the most important artefact
in the release. It is detected - by the `Inno Setup Setup Data` marker, looked
for only inside a PE, because the marker is a plain string and the checker's own
source contains it - and **reported rather than counted clean**. Not a failure:
its payload is the image, which `--image` scans before packaging. The report
exists so nobody reads the absence of a failure as an answer. Seven other
compressed forms are detected the same way, by magic bytes.

## The second route: a path typed into a document

DG-IP-G asked what stops a host path coming back and named this checker as the
right home. DG-IP-D had found the leak: three published phase logs carrying the
maintainer's absolute paths, arriving by a route that `BUCLE/REPRO-1` and
`BUCHAR/INSTALL-2B` never scanned because neither was about text.

`--tracked` scans every file Git tracks - not only text, because a path inside
a tracked icon or fixture is worth hearing about and reading them costs nothing
beside the archives. 7662 files.

**The narrow rule survives, and the wide rule fails for the same reason it
fails over binaries.** Fifty tracked files name a drive-rooted path and almost
all of them mean it: `C:\Windows\System32` is what a child-process test spawns,
`C:/Program Files/...` is where a how-to sends a reader, and the sandbox lane
names `C:\Users\WDAGUtilityAccount` because that is the fixed account Windows
Sandbox runs as. None is anybody's private layout.

**But the roots had to grow, and that is the part the binary half did not
need.** A binary can only carry the root of the tree that built it. A document
can carry a *sibling worktree's* root, or a path under the author's profile
directory that no compiler ever wrote. So `--tracked` refuses every worktree
`git worktree list` reports, the directory holding them all, and the user
profile directory. The common-ancestor root is what catches a sibling worktree
that has since been removed; it is taken only when it is at least one component
below a drive root, because refusing a bare drive is the wide rule again.

**The roots are read from the environment and never written down.** Putting a
host path into a tracked checker would be the disclosure the checker exists to
prevent - and it would have failed the checker. The cost is a machine-specific
answer, recorded below.

### Re-measuring DG-IP-D moved the set in both directions

The gate named `.claude/settings.json` and three logs, found with a `git grep`
alternation of three hand-written prefixes - two spellings of the maintainer's
own directory and the profile root, quoted literally in the specification.
Derived needles disagree with that pattern twice, and both disagreements
matter:

* **`logs/bucle-repro-1.md` is not one of them.** It says
  `C:/Users/.../buchar-elsewhere` - already elided. It matched the gate's
  pattern on `C:/Users` and carries no private path at all.
* **Two more are.** `logs/buchar-install-2b.spec.md` carries three measured
  `__FILE__` stems, and `logs/docs-update-17.md` carries a link written as an
  absolute path into the **codex** worktree - which a pattern anchored on this
  worktree could never have found, and which is why the needle set is the
  whole worktree list rather than this tree's root.

So the population is five, not four: four DT5 logs and one agent settings file.

### None of the five could be edited, and the exclusion is by name

DT5 makes a log's narrative immutable - "its value is that an old one says what
was believed at the time" - and three of the four carry the path *as evidence*:
`buchar-install-2b.md` quotes the prefix-map negative control's own output,
which is the string the flag removes, and `bucle-harn-6.md` quotes a verbatim
`!DIFile` line, which is the record `REPRO-1` exists to remove. Paraphrasing
either destroys the measurement. `.claude/settings.json` is agent safety
configuration the policy forbids editing unless asked, and whose subject *is*
paths on this machine.

Redaction is therefore not available to any phase, which is consistent with
DG-IP-D's own resolution: (D1), redacting in place, was declined on DT5
grounds, and the recommendation is (D3), a content replacement applied by
`OTHER/IP-1`'s filter to every version of every file. These five entries drop
out when that runs.

`TRACKED_EXCEPTIONS` excuses each **by name and with its reason, never by
pattern**, on `BUCLE/ABI-2`'s precedent one week earlier: a pattern would
excuse the next file too, and the point of the scan is that the next file
fails. The report prints the whole list with its reasons and marks any entry
that no longer matches.

### One real failure, and it was IP-1's own specification

The first green-field run failed on `docs/references/phases/other-ip-1.md`,
which quoted the host root twice - once in prose and once in the `git grep`
its *Validation* section prescribes. It is an open specification and not a DT5
log, so it was editable, and the fix is the one DG-IP-G asked for: the
validation command is now `check_reproducible_paths.py --tracked`. The gate's
sub-question is marked answered, the measured set is corrected, and the phase's
own text no longer carries what its phase exists to remove.

**What was deliberately not touched**: the acceptance line requiring zero
matches *over every blob, not only the tip*. A checker over the working tree
cannot see a path that only an old commit carries, so that half stays `IP-1`'s
and is now stated as such rather than implied.

## Files changed

* `tests/runtime/check_reproducible_paths.py` - the three widenings.
  `scanned_groups`/`scanned_files` split so a group carries its own root;
  `scan_bytes` descends into zips and names what it cannot open;
  `refused_roots` derives the needle set, with `worktree_roots` and
  `common_ancestor`; `--tracked` with `TRACKED_EXCEPTIONS` and its report.
  The docstring records what the scan does *not* answer for, since that is the
  half a clean line hides.
* `docs/references/phases/other-ip-1.md` - DG-IP-G's sub-question answered and
  the guard inherited; DG-IP-D's measured set corrected in both directions and
  pointed at `TRACKED_EXCEPTIONS` rather than restated; the *Validation*
  command replaced, with the blob-level half left explicitly owed.
* `docs/todo.md` - the phase entry removed; the `INSTALL-4` inheritance
  paragraph now states the closed property and names the installer as what
  still answers for nothing; the standing constraint widened from "a built
  binary" to the three modes; the wave table's column B freed at wave 2 and its
  ordering note rewritten around what `IP-1` still owes.
* `docs/visions.md` - DG-REPRO-A keeps its resolution and gains what changed:
  the three widenings, why the roots had to grow for text when they did not for
  binaries, and why they are derived rather than written down.

## Generated files regenerated

`out/docs/phase_index.md`. Nothing else: the change is Python and prose, with
no canonical language input, no template and no CMake, so no language product
is derived from it and none was regenerated.

## Validated

| Check | Result |
| --- | --- |
| `--tracked`, before the `other-ip-1.md` fix | correctly **fails**, 1 of 7662 files, both spellings reported |
| `--tracked`, after | **OK**, 7662 files, 0 carrying a refused root, 5 of 5 exceptions matching |
| `--build dev` | **OK**, 98 files, 0 |
| `--build stable` | **OK**, 98 files, 0 |
| `--image out/vsix` | **OK**, 5 files, 0 - five real `.vsix` packages through the image path |
| `out/package/` staged with a probe | correctly **fails**, 101 files, 2 - the plain file and the zip member |
| the same after removing the probe | **OK**, 98 files, group reported `(absent)` |
| zip member found, container clean | measured on the shipped `.vsix`: `"displayName"` present in `extension/package.json`, absent from the container's bytes, found by the scan |
| self-match control | the `Inno Setup` marker no longer fires on the checker's own source; PE-gated |
| `python -W error -c "import check_reproducible_paths"` | clean, no `SyntaxWarning` |
| `--tracked` over this log, before it was tracked | correctly **fails** - the first draft quoted DG-IP-D's literal pattern |
| `validate_agent_docs.py` | OK |
| `git diff --check` | clean |

No language harness run, and no build. The change is a Python checker and four
documents; it compiles nothing, is not on any language's path, and the existing
Dev and Stable trees were read rather than rebuilt. Both were scanned and both
are clean.

**The Dev tree read was at commit `3dc5925b93`**, older than this branch's tip.
That is stated rather than corrected because it cannot affect the answer: the
question is whether a binary carries a path, `REPRO-1`'s remedy lives in CMake
and is unchanged on this branch, and a rebuild would re-measure the same
property of the same recipe.

## Remaining risk

* *The Inno Setup installer is still unscanned, and now says so.* Its payload
  is LZMA and the report names it rather than passing it, but naming is not
  scanning. What answers for it is `--image` run before packaging, which is a
  different artefact at a different moment; nothing checks that the installer
  was built from the image that was scanned.
* *The refused roots are this machine's.* They come from `git worktree list`
  and the user profile, so a checkout elsewhere refuses that machine's roots
  and cannot see a path this one left behind. That is why a stale
  `TRACKED_EXCEPTIONS` entry is reported and not failed - on a checkout with
  fewer worktrees, an entry legitimately stops matching. The consequence is
  that `--tracked` is an author's guard at the moment of writing and not a
  property of the repository that any clone can re-derive.
* *A worktree that has been removed is covered only by the common ancestor.*
  That root catches a sibling under the same parent, which is the case that
  occurred. A worktree that once lived on another drive or under another parent
  leaves a path nothing here refuses.
* *An excused file can grow a second occurrence silently.* The exception is
  keyed on the path, not on a count. For the four DT5 logs that cannot happen -
  they are immutable - but `.claude/settings.json` is edited routinely, and a
  new permission rule naming a new private path would be excused without
  comment.
* *The report prints the refused roots, which is the disclosure itself.* It has
  to: a checker that will not say what it refuses cannot be read. The
  consequence is that its output must not be pasted into a tracked file - which
  would fail the checker on the next run, so the guard closes its own loop, but
  only after the fact.
* *`--tracked` is a command nobody is obliged to run.* It is not wired into
  `validate_agent_docs.py` or any gate, because it answers a publication
  question rather than a documentation one, and `OTHER/IP-1` S3 is where the
  guards become a regime. Until then it is a command a session must remember,
  which is the failure mode DG-IP-G opened with.
* *The `out/package/` group was measured with a staged probe, not with a real
  provider pack.* Building SuperLU was out of proportion to a scan change, so
  what is proved is that the group is walked, that a plain file in it fails,
  and that a zip member in it fails. That a real `libsuperlu.dll` is clean was
  measured by `BUCHAR/INSTALL-2B` and is not re-measured here.
