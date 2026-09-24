<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-1 - the installer campaign's decisions, and a gate whose premise was false

**Commit:** `ef1a2e70` (2026-09-24)

Stage S0 of the `BUCHAR/INSTALL` campaign, and the phase that turns one gated
specification into a campaign with a schedule. It resolves all ten
`DG-INSTALL-1-*` gates, registers the four dependency phases the resolutions
create, and corrects three sections of the deployment concept document. The
reasoning for every gate is in `docs/visions.md` under DT4; this log records
what was built and what measuring the assumptions found.

## The four that were measured rather than argued

S0 was specified as a decision stage, which usually means reading. Four of its
assertions were cheap to test against a built compiler, so they were tested,
and the results moved three gates.

A prototype image was staged at `local/tmp/install_probe/Bučhár ěščř/` - the
flat layout, the sysroot, the eleven staged licence files, and
`languages/buchar/stdlib/` copied in beside the executable - and driven from
there.

**The standard-library install lookup works with no code change.** The
specification inferred this from `module_search_roots` and
`module_resolution_pass.cpp`; nothing had ever demonstrated it, because no
build tree contains a `languages/` directory at all. Adding one made
`import physics.units.si_units` resolve on the first attempt, compile to an
executable through four object files, and run.

**The compiler writes nothing beside itself.** Recorded as "an assumption, not
a fact", with `DG-INSTALL-1-C`'s per-machine option waiting on it. The image's
47 files are identical in size and timestamp after an `--emit exe` compile and
a `run` from the image. That made per-machine a real option, which was then
declined on its merits rather than on the unknown.

**Every packaging tool the gates chose is present.** The CPack Inno Setup
generator's CMake minimum was carried as a claim from release notes: the
installed CMake is 3.31.0-rc1, `cpack --help` lists `INNOSETUP`, and Inno Setup
6 is installed. Node 24 and npx are present, so `build_vsix.ps1` runs too.

**And non-ASCII paths work, which is the one that mattered.**

## `DG-INSTALL-1-F` asked how to cope with a defect that does not exist

The gate offered two options - refuse a non-ASCII install path in the
installer, or fix the exe-path lookups first - and the specification's
constraint list stated the premise flatly: *"Non-ASCII paths fail today."*

They do not. `BUCLE/TOOLCHAIN` T4 made UTF-8 the process active code page
through a manifest applied to every shipped CLI by `bucle_add_win_manifest`,
and the comment in `CMakeLists.txt` explains both what that closes and why it
is a manifest rather than a conversion in `main()`. Running
`check_clean_machine.py` reports **both** non-ASCII checks passing. The
prototype image then compiled a standard-library importer, emitted an
executable into `local/tmp/install_probe/výstup ěščř/`, ran it, and printed its
own installation path with the diacritics intact in `buchar licence`'s presence
table.

**The false claim's only source was the checker's own prose.** Its module
docstring and the comment above `NON_ASCII_DIR` still said the non-ASCII half
fails, written before T4 and never revisited. Two later phases read the file,
believed it, and carried the claim into two specifications - where it became a
decision gate proposing to block every user whose Windows account name carries
diacritics. Under a per-user install that is not a corner: the account name is
in `%LOCALAPPDATA%`, and the first users' population is one where diacritics
are ordinary.

Prose in a test script is checked by nothing, so it outlives what it describes.
The checker's docstring now says what is true, says what happened to it, and
says plainly that the paragraph must be kept honest or deleted. The failure
message inside the check was also repaired: it diagnosed the failure as "the
narrow ANSI argv the CLI received", which stopped being the explanation when
the manifest landed, so a future failure would have been misdiagnosed by the
text meant to help.

**What replaces the gate is an obligation rather than a belief.** The two
existing checks use a non-ASCII *working* path against a compiler installed on
an ASCII one. The directory the compiler is installed in has never been
asserted by anything - which is precisely the gap that let a false claim about
it survive two phases - so the image audit gains that case at S3.

## The decisions

Six gates were open and four had been resolved in the preceding session. All
ten are now closed.

| Gate | Outcome |
| --- | --- |
| A | `buchar.exe` alone, amended to admit `bu_help.exe` |
| B | Flat layout: everything in the executable's own directory |
| C | Per-user, no elevation, `%LOCALAPPDATA%\Programs\Buchar` |
| D | CPack's Inno Setup generator |
| E | Provider packs not shipped; the how-to ships instead |
| F | Non-ASCII install paths supported; no special handling |
| G | Authenticode over every shipped PE, RFC 3161 timestamped |
| H | The fourteen-page reader's set, plus the CLI, licence and solver pages |
| I | Canonical Markdown, rendered at read time by `bu_help.exe` |
| J | A VSIX packaged at release and installed through VS Code's registry |

Three of them have consequences worth stating here because they are easy to
read as smaller than they are.

**`E` decides a documentation question.** Not shipping provider packs makes
`docs/howto/enable_external_direct_solvers.md` the only route to an external
solver, so that page joins the shipped set. A how-to nobody can read is not a
route.

**`H` ships no plotting reference, deliberately.** `io.plot` is the one
standard-library subject with no page of its own and the subject a physicist
reaches for first. `BUCHAR/7-15` and `7-16` both change what the module
contains, so a page written now would describe a surface about to move. The
maintainer chose to defer it; whoever closes those two phases owns it, and the
release ships a known gap rather than an unnoticed one.

**`I` is the gate that created a phase.** Rendering at read time rather than at
packaging time is a fourth option none of the three originally offered, and it
is not a variation on the second. The objection to packaging-time HTML was
about *copies*: a second rendered tree in the image, with rewritten links,
drifting from the canonical text. Moving the render to the reader's machine
removes the copy rather than trading against it - and costs a renderer this
project owns and a second binary to sign.

## What the campaign became

`BUCHAR/INSTALL-1` was one gated phase carrying eight stages. It is now the S0
phase of a campaign of nine, because three resolved gates hand their content to
work that is not installer work: a documentation viewer, an editor package that
does more than colour text, and a signing identity.

The specification moved from `buchar-install-1.md` to `buchar-install.md`,
following `other-licence.md`'s shape - one campaign specification, one phase
code per stage - so that `INSTALL-2`, `-3` and `-4` do not reference a file
named after a completed phase. Four mentions of the old path survive in phase
logs and are left there under DT5; none is a Markdown link, so nothing breaks.
The two live links were updated.

**`BUCLE/REPRO-1` moved onto the release path**, which it was not on before.
S3's absolute-path scan fails against today's `buchar.exe` - 69 embedded build
paths - and a signed binary stating the maintainer's directory layout is a
disclosure rather than an inconvenience.

**`OTHER/SIGN-1`'s `DG-SIGN-1-A` is the critical path and is not an engineering
decision.** Extended validation carries immediate SmartScreen reputation and is
issued to organisations; `DG-LICENCE-A` resolved the copyright holder to a
natural person, keeping the path to a company open rather than taking it. The
choice is between a standard individual certificate with a reputation-building
first release and forming an entity before the release, and identity validation
is weeks. It is scheduled out of band, starting now, rather than at the stage
that needs its output.

## Files changed

**Added.** `docs/references/phases/bucle-help-1.md`,
`docs/references/phases/msvsc-tasks-1.md`,
`docs/references/phases/other-sign-1.md`,
`docs/references/phases/docs-update-25.md`,
`docs/references/development/logs/buchar-install-1.md` (this file).

**Renamed.** `docs/references/phases/buchar-install-1.md` to
`docs/references/phases/buchar-install.md`, and rewritten: the campaign table,
the corrected facts, all ten gates as outcomes, the S3 non-ASCII obligation.

**Changed.** `docs/visions.md` - the six newly resolved gates with their
rejected options, per DT4. `docs/todo.md` - `INSTALL-1` closed and replaced by
`INSTALL-2`, `-3` and `-4`; four new queue entries; the release-path and
release-plan tables populated; exclusion class Q added; the resolved
`DG-INSTALL-1-*` rows removed from the gate table.
`docs/languages/buchar/deployment_and_runtime_ownership_concept.md` - sections
3.1, 4.2 and 14, each stating what it used to say and which phase superseded
it. `tests/runtime/check_clean_machine.py` - the stale non-ASCII prose and the
misleading failure message. `docs/editors/vscode.md` - the renamed
specification, and DG-INSTALL-1-J recorded as resolved.

## Generated files regenerated

`out/docs/phase_index.md`, by `tests/docs/generate_phase_index.py`. No
generated compiler product is touched by this phase: nothing in it reaches a
canonical language input, an emitter, or a template, so no `bucle gen` or
`bucle submit` is owed.

## Validated

- `python tests/docs/validate_agent_docs.py` - OK.
- `python tests/docs/check_stdlib_provenance.py` - 18 modules carry a record.
- `python tests/runtime/check_clean_machine.py --build dev` - unchanged after
  the prose repair: every check passes, host-tool absence skipped as always on
  a development machine.
- The prototype image, which is this phase's substantive evidence: `licence`
  reports all thirteen files from a non-ASCII installation path; `compile
  --emit exe` and `run` both succeed on a standard-library importer; emission
  into a non-ASCII output directory succeeds; the emitted program prints its
  expected output; and the image's 47 files are unchanged afterwards.
- `cmake --version`, `cpack --help`, and the presence of `ISCC.exe` and `npx` -
  the packaging prerequisites D2 and J1 depend on.
- `python -c "import ast; ast.parse(...)"` over the edited checker before
  running it.
- `git diff --check` - clean. Every new file is LF and ASCII; every line added
  to the two UTF-8 documents is ASCII.
- A Markdown scan over all seven edited documents for list items that would
  render from a line-leading `-`; the three it reports are pre-existing in
  `todo.md` and untouched.

No compiler build and no language harness run applies: this phase changes
documentation, one test script's prose, and no source, grammar, generator or
golden.

## Remaining risk

**The measurements are one machine's.** The non-ASCII result, the
no-write-beside-itself result and the tool availability were established on the
maintainer's Windows 10 development host. The UTF-8 manifest makes the code
page a property of the process rather than of the system, so the first should
hold anywhere - but "should" is the word S3's install-directory case exists to
remove, and until it exists this is a hand measurement recorded in a log.

**"Writes nothing beside itself" is weaker than "cannot write".** Comparing 47
files before and after proves the first. A directory whose ACL denies writes
proves the second, and that is S3's.

**`check_clean_machine.py`'s repaired prose has no checker either.** The same
mechanism that let the original claim go stale can do it again; the paragraph
now says so in as many words, which is the most a comment can do about itself.

**Four gates were resolved in the session before this one** - A's amendment, G,
I and J - and their option analysis was written then. This phase did not
re-derive them; it measured the facts the other six needed and left those four
as they stood.

**No stage past S0 has been started**, so every consequence recorded here is a
plan. In particular the flat layout, the per-user scope and the shipped
documentation set are decisions rather than implemented `install()` rules, and
the first thing `INSTALL-2` may discover is that a component boundary does not
fall where this phase assumed.

**Deep parity remains red for every case that imports a module** (98 of 1,023
BUCHAR cases). Behaviour agrees and non-deep parity is green, so nothing in the
shipped product is known to be wrong - but the standard library is exactly the
surface that finding covers, and this campaign ships it.
