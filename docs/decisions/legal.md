<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Legal and publication decisions

Resolved decision gates whose answer lives in the licence, the notices, the
marks and the contribution regime. A record is appended and never rewritten;
only its **Status** changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## A public release needs one licensor and one act of publication

**Governs:** `LICENSE` · **Status:** in force

Open-source licensing is a grant, and a grant needs a grantor who can hold
rights. The notice files, the SPDX headers, the trademark carve-out and the
contribution regime are all downstream of naming that person and of deciding
what reaches the public in the single irreversible act that publishes it.

### DG-LICENCE-A - the copyright holder

**Governs:** `LICENSE` · **Status:** in force

Resolved (2026-09-20): **Pavel Mokry, the natural person, is the sole copyright
holder of every component**, and the project names travel separately as marks
rather than as holders.

A copyright notice is declaratory, and getting one wrong forfeits nothing. A
licence grant is not. `Copyright ... North Bohemian Computing Factory` states
that the licensor is an entity that does not exist, and a review that cannot
identify the licensor treats the component as unlicensed. The tree said exactly
that in 1,068 banners and in four MIT `LICENSE` files. Trading as a sole trader
supplies no second person either, because a sole trader's business name is the
natural person's own name.

The record supports the person and nothing else: all 980 commits carry one
author at a personal address, the history begins 2025-08-05, and the Wolfram
sources the standard library is being ported from already read
`:Copyright: by Pavel Mokry`. One holder also makes L4 a single mechanical pass
over roughly 1,500 files rather than two, and it leaves a clean path to a future
company - a sole holder assigns or exclusively licenses economic rights in one
contract, and every Apache-2.0 grant already published stays valid, because an
open-source grant survives a change of owner.

Four riders travel with the decision and bind later stages:

- Source banners spell the holder without diacritics (`Pavel Mokry`); the prose
  files - `LICENSE`, `COPYRIGHT`, `README.md` - use the accented spelling. L4
  rewrites about 1,500 files by script, and non-ASCII bytes have repeatedly
  broken tooling here that opens a file in the platform's default encoding.
- The year is the years of the work in the file, so 2025-2026 for code. The
  1995 origin belongs in `README.md` as history, not in a licence line: a span
  reaching back to a student project and across 2000-2026 work that overlaps
  employment invites questions in the one place where they are most expensive.
  Narrowing the span also settles the 624/440/4 banner inconsistency.
- `North Bohemian Computing Factory`, and any successor name, are project
  identity. They belong to `DG-LICENCE-E`'s trademark policy and never to a
  copyright line.
- Publication waits on a written statement from the maintainer's employer that
  it asserts no rights in the named works. Czech law places the exercise of
  economic rights in an employee work with the employer and extends that regime
  to computer programs, so an acquirer or an enterprise review will ask whether
  any part of the compiler, or any Wolfram package feeding the standard
  library, arose in the fulfilment of duties. The evidence here is good, but a
  one-page statement is cheap before a dispute and unobtainable after one.
  Nothing recorded here is a legal opinion and the instrument needs a qualified
  reviewer.

Rejected: **North Bohemian Computing Factory as the holder now.** Making it
true means incorporating first and then assigning from the person anyway, so it
is the same decision behind a delay, with a window in which published files name
a licensor who does not exist. Rejected: **a split by component**, an entity for
the compiler and the person for the Wolfram-derived standard library. A split
earns its cost when owners or their licences genuinely differ; here one person
holds everything, and the split would double the banner rule, the SPDX map and
L4's mechanical pass while inviting the one question a provenance record exists
to prevent.

### DG-LICENCE-B - publication scope

**Governs:** `LICENSE` · **Status:** superseded by DG-IP-J

Resolved (2026-09-20): **a filtered history.** One `filter-repo` pass over the
history at publication keeps the real single-author commit record for the
published paths and removes the withheld paths and the junk blobs from every
commit. The public repository then becomes the development repository, and a
small private one holds the withheld documents.

Two facts fixed this. The first is that the choice was never between rewriting
and not rewriting: the history carries six `.git.zip` blobs - complete nested
copies of the repository's own object store - and the largest is 102.0 MiB,
above the 100 MiB per-file limit a public host enforces. A full-history push is
refused before any policy question arises, so a rewrite is mandatory under every
option. The second is that L1's premise was too broad. `docs/visions.md` carries
no commercial content and `docs/todo.md` carries one sentence of it; the
licensing and publication strategy is owned by the campaign specification
`docs/references/development/logs/other-licence.spec.md`. The withhold list is
therefore small.

Withheld to the private repository: the campaign specification
`docs/references/development/logs/other-licence.spec.md`, which states an
unresolved provenance risk in the maintainer's own words and must not precede
its own closure; and the working queue `docs/todo.md`, whose open gates and
deferred sections read to a prospective user as instability rather than as
discipline, replaced publicly by a derived `ROADMAP.md` stating what exists and
what is known missing. Purged from every commit: the six `.git.zip` blobs, every
`.claude/settings.local.json` version - they carry a host user name and local
paths - `session_claude.txt`, and a stray harness archive. Published: the phase
logs apart from that one specification, which are the provenance record
`PROVENANCE.md` will cite; this document;
the agent policy files, which are an asset rather than a liability, because a
repository whose root carries a review discipline and hundreds of logged
agent-assisted phases demonstrates the very thing the language is documented
for; and the language guides, tests and examples.

Two constraints follow. Commit messages survive a path filter, so the pass
includes a message scan: 980 subjects carry internal phase codes and one quotes
the Cholesky finding verbatim. And the push is the last act of the campaign,
after L3 closes the provenance question and L4 and L5 have written `LICENSE`,
`COPYRIGHT` and `NOTICE`, so that the first public commit already carries its
licence. The filter writes refs and is the maintainer's to run.

Rejected: **a curated public repository with a fresh initial commit.** It is the
safest to prepare and the most expensive to keep: a 150,000-line initial commit
is the shape that makes a reviewer ask where the code came from, it discards the
dated record that answers the AI-assistance question best, and it buys a
permanent two-repository synchronisation for a single maintainer, after which
the public tree slowly stops being the one that is built and tested. Rejected:
**publishing this repository with its history unchanged**, which the 102.0 MiB
blob makes impossible, and which would publish host paths, the monetization
document and an open provenance finding. Rejected: **deferring the scope
decision**, which leaves L3 through L7 blocked on the gate with the shortest
window.

### DG-LICENCE-C - the provenance of the native sparse Cholesky

**Governs:** `PROVENANCE.md` · **Status:** in force

Resolved (2026-09-21): **the two implicated routines are rewritten from the
published descriptions, and the citation names the publications rather than two
source packages.**

The finding was one comment line. `buchar_direct_chol_rt.c` opened by saying its
two algorithms were up-looking, *"Davis's `cs_chol` and `LDL`"*, which names two
LGPL-2.1+ packages and reads as an acknowledgement of them. The code below it
corresponds structurally in two places - the row pattern computed as a reach in
the elimination tree, and the tree itself built by path-compressed union-find -
and diverges in every other respect an independent implementation would: epoch
marking rather than sign-flipping, this project's workspace-and-status
allocation model, a structural-symmetry test with no counterpart, and column
counts obtained by running the row-pattern walk twice instead of by the
near-linear skeleton-matrix algorithm.

Neither set of observations settles it, and that is the point: the algorithms
are published mathematics, mathematics is not protected, but Davis's book prints
CSparse's source, so "implemented from the book" and "adapted from LGPL source"
look identical from outside. The question is therefore not about the code, it is
about how the file was written - and **no record of that survived.** The
maintainer's answer was that he could not say with confidence, two years and
several hundred phases later.

So the file was not left resting on a claim nobody could check. The row-pattern
routine now walks each tree path twice, once to measure it and once to fill the
block it reserved, and needs no buffer of its own - which removes the
double-ended single buffer and the "they cannot collide" argument that was the
clearest shared expression. The elimination tree is now a union-find with its
search and link steps written out separately over a dedicated `ancestor` array,
which is the form the published description states rather than the fused walk
that reused the marking array. The output of both is bit-identical to what they
replaced, so the change is expression and not behaviour: 1,175 BUCHAR compile
parity cases, the direct-solver provider lanes and the runtime-fragment audits
all pass unchanged.

Rejected: **rewriting the citation alone.** It is the cheaper half and it is
what the CRC-32 in `bucle_bud_rt.c` correctly gets - there the reference is a
public-domain one and naming it converts a resemblance into a documented
derivation. Here naming a publication could not do that work, because the
uncertainty was never about which algorithm it is. Rejected: **licensing the
component compatibly**, which pays a permanent architectural price in the one
file it is cheapest to rewrite, and concedes a derivation nobody established.
Rejected: **leaving it and recording the risk**, which puts an open provenance
finding under an Apache-2.0 grant and hands it to the first reviewer who opens
the file.

**The rule this leaves behind is the one worth keeping.** A file states its
derivation while it is being written, because the author's account is evidence
only while it is contemporaneous; reconstructed years later it is a guess, and a
guess costs a rewrite. `tests/docs/check_stdlib_provenance.py` enforces that for
the standard library - the part of the tree most likely to restate work that
exists elsewhere, and the part whose inputs are private to the author and so
unavailable to a reader who wants to check. Every module carries a
`# Derivation:` line opening with one of three relations - `original.`,
`derived from ...`, `independent of ...` - and an allowlist rather than a
heuristic, so an unforeseen relation fails and gets added by someone who had to
think about it.

Its first application corrected a claim already in the published tree.
`stdlib/pde/fdm.bu` opened *"A port of the Wolfram packages
FDM/LinearParametric.wl and FDM/NonlinearParametric.wl"*, and that is not what
happened: those packages are the maintainer's own, unpublished and not destined
for publication, and they settle what the module must accept rather than how it
solves anything. `BUCHAR/7-9`'s own log says as much in detail - the
Lagrange-basis stencils replaced the original's Taylor-expand-and-solve, and the
chain-rule factorisation is a departure from the specification - so the module's
header was contradicting the best independence evidence the repository holds
about it. The record now states the relation instead.

The audit's separate concern, that one file in 116 of those Wolfram sources
carries `:Author: Roman E. Maeder` over a `:Copyright:` naming the maintainer,
closes with it. The name is a 2001 copy-paste artefact from learning to write
Wolfram packages; the file is an autoloader with no BUCHAR counterpart, it is
not in this repository, and it is not published. It is deliberately **not**
relabelled: if that skeleton did come from a third party, rewriting the author
line to the maintainer's own name is the one edit that would create an exposure
where none exists. A file that is never a source for anything published needs no
repair.

### DG-LICENCE-D - the component licence map

**Governs:** `COPYRIGHT` · **Status:** in force

Resolved (2026-09-21): **one licence for the code and one for the editors.**
`Apache-2.0 WITH LLVM-exception` governs the compiler infrastructure, the three
language implementations, the runtime, the standard library, the canonical
inputs, the generated products, the tests, the examples, the build system and
the documentation; `MIT` stays on `editors/`; `graphics/` is carved out by
`DG-LICENCE-E`; `third_party/` is untouched.

**The exception is the decision, not the licence.** Apache-2.0 alone fails the
one requirement the concept document states plainly - that the runtime create
no uncertainty for someone compiling proprietary, academic, closed *or GPL*
software. It fails twice. This compiler embeds runtime code in every program it
builds, so Apache-2.0's attribution conditions would travel into that program;
and Apache-2.0 is incompatible with the GPLv2, so a GPLv2 program could not be
built with it at all. The SPDX-registered `LLVM-exception` answers both in
fifteen lines whose operative text names no project: it waives sections 4(a),
4(b) and 4(d) for portions embedded into object form *as a result of compiling*,
which is exactly this case, and it waives the conflicting sections for a
combined work with GPLv2 software. The LLVM and compiler-rt code already inside
every emitted binary carries the same words.

Choosing a *registered* exception is also what let L4 run once. An exception
drafted here would have had to be drafted before L4 stamped it into 1,492 files,
which would have pulled `DG-LICENCE-F` forward into this stage; adopting a
registered one leaves F its actual subject, which is the policy statement over
the component list finding B fixed, not the licence text.

**The exception is carried by the whole repository rather than by the runtime
alone**, and that is a deliberate departure from the concept's four-way split.
The boundary between code that reaches a user's binary and code that does not is
not where the directory tree is: `llvm_runtime.cpp` constructs runtime function
bodies in the backend with IRBuilder, a header included by a fragment is runtime
as much as the fragment is, and `finalize_program_runtime` materialises one
module out of contributions from both sides. A boundary that must be redrawn
every time a definition moves is a boundary that will eventually be wrong in a
file nobody thought to check, and the exception costs nothing where it does not
apply, because it waives only this project's own claim in a case that never
arises. This is the shape LLVM itself uses, for the same reason.

**`docs/` takes the code licence rather than CC-BY-4.0**, which is the concept's
other correction. Four documents under `docs/languages/buchar/` are *generated*
by `render_snippet_docs.py` from harness cases, so a CC-BY-4.0 stamp on them
would relicense content derived from Apache-2.0 sources - not a theoretical
mismatch but a false statement about four shipped files. The rest of `docs/` is
inseparable from the code it documents: guides carry snippets a reader copies,
and the phase logs quote source. One identifier over the pair removes the
question of which licence a copied snippet carries.

Three secondary rules follow, and each is a measurement rather than a
preference. **The holder is spelled `Pavel Mokry` in every SPDX tag**, prose
files excepted - not because a Markdown file cannot hold `ý`, but because the
tag is a machine field compared for equality across 1,492 files, and splitting
its spelling by file type would make one holder look like two to a scanner.
**The year is `2025-2026` everywhere**: deriving a range per file from the
history was implemented and measured, and it yields `2026` for 5,924 of 6,110
tracked files, which buys a header that goes stale on the next edit in exchange
for nothing. **Three categories carry no tag** and are covered by a directory
statement: JSON, which has no comment syntax; test case sources, whose goldens
pin the line and column of every diagnostic, so a header would move every one of
them; and `.tpl` templates, whose text *is* generated output, so a comment at the
top of one lands in the middle of a generated file rather than describing the
template.

Rejected: **the concept's four-way split** - plain Apache-2.0 for the compiler,
the exception for the runtime alone, CC-BY-4.0 for documentation - for the
boundary and the generated-guide reasons above. Rejected: **`MIT-0` for
`examples/`**, so that a user could paste an example with no attribution
obligation at all. The LLVM exception already removes every obligation from what
a user *builds*, the remaining case is source-level copying of files that exist
to be read, and a third identifier over 199 files is a permanent cost for it.
Rejected: **dropping MIT from `editors/`** in favour of one repository-wide
identifier. Four integrations already declare MIT, the two VS Code extensions
are packaged for a marketplace under it, and a syntax highlighter is the one
artefact whose licence should cost a distributor no thought at all.

### DG-LICENCE-E - the marks

**Governs:** `TRADEMARKS.md` · **Status:** in force

Resolved (2026-09-21): **`graphics/` is carved out of the source licence and
governed by `TRADEMARKS.md`**, under `LicenseRef-BUCHAR-marks`, which grants
named permissions and reserves the rest.

Apache-2.0 section 6 already withholds trademark rights, so the source licence
never let anyone *call* their build BUCHAR. It says nothing about the artwork,
which is copyrightable material like any other file: under a blanket source
licence a fork could lawfully recolour the mark and ship it, and only trademark
law - unregistered here - would answer. A licence that permits modification and
redistribution of a mark grants precisely the permission a trademark policy
exists to withhold, so the two cannot both be true of the same directory.

What the carve-out must *not* break is what fixed its shape. Two VS Code
extensions carry `icon.png`, a hand copy of a mark, inside an MIT package built
for a marketplace - `OTHER/EDITORS-2` packaged and validated them locally and
left publishing open; `graphics/web/` exists to be embedded in pages that are
not this project's. A carve-out that reserved everything would have made those
two packages unredistributable before they were ever published. So the permission is
an explicit list rather than a reservation with exceptions: redistribute
unmodified with an unmodified distribution, reproduce unmodified when writing
about the project, scale proportionally within the documented palette and
clear-space rules - and, reserved, modification, use as another party's
identity, and any claim to be the official implementation.

`North Bohemian Computing Factory` lands here too, because `DG-LICENCE-A` sent
it to the trademark policy - but **the policy's answer is to explain the name,
not to claim it.** It is the development initiative this work was carried out
under: an effort to build a universal compiler front-end infrastructure and the
languages that stand on it, with one member, Pavel Mokry, who wrote the code
and holds its copyright. A one-member initiative and its member are the same
rights-holder, so moving the copyright line to the person changes who is named
and nothing about who has held anything, which is the honest description and
also the one that best supports the grant. `TRADEMARKS.md` records it as
provenance and claims no trademark in it: a reader who meets the name in the
history, in an old file header or in the `nbcf` package identifier is owed an
explanation, not a restriction.

That is a correction to how this was first drafted. The first text called the
name's presence in the copyright line a mistake, which is a characterisation
rather than a fact and not one a licence file should make about its own
project's history. The licensing defect `DG-LICENCE-A` fixed was that a
*reviewer* cannot tell from outside whether a name denotes a rights-holding
entity, and the repair for that is to say what the name is - which costs
nothing and answers the question - rather than to disown it.

Rejected: **`CC-BY-ND-4.0`**, which is a registered identifier and would have
been machine-readable. ND blocks a downstream packager from resizing a mark for
a distribution's menu entry or a registry's thumbnail - a use this project would
grant on request - so it converts a rule into an email, and it still needs a
separate policy for the names. Rejected: **leaving `graphics/` under the source
licence** and relying on Apache §6, which is one identifier fewer and grants
exactly the copyright permission the policy exists to withhold.

### DG-LICENCE-F - the compiler-output policy

**Governs:** `docs/legal/compiler-output.md` · **Status:** in force

Resolved (2026-09-21): **the statement is operative in a notice and explained
in a document**, and the notice is the one that ships. `NOTICE-COMPILED-PROGRAM.txt`
sits beside the compiler, is written to be copied into a user's own package,
and states the component list and the obligation; `docs/legal/compiler-output.md`
carries the reasoning, the table and the correction below; `bucle licence`
prints the summary from a running compiler.

`DG-LICENCE-D` had already settled the exception text, so what was left was
the statement over the component list finding B fixed. Fixing that list is
what decided the shape.

**The list has exactly one obligation in it.** An `--emit exe` program
contains the user's code, this project's runtime, the LLVM Project's
compiler-rt builtins and libunwind, the mingw-w64 C runtime, and mingw-w64's
Win32 and UCRT import stubs. The LLVM Exception waives attribution for the
second and third, because embedding them *is* compiling and that is the case
the exception names. It does not reach mingw-w64, whose runtime carries a
binary-redistribution condition. So the whole policy is one sentence plus one
file name - and mingw-w64 supplies the file, `COPYING.MinGW-w64-runtime.txt`,
whose own text says a binary package may simply copy it to satisfy the
requirement.

**The asymmetry is the part worth writing down, and neither the concept
document nor L1 reaches it.** The exception covers compiling, not linking. So
the compiler's output is unencumbered while the compiler *executable* - which
links LLVM, LLD, libc++, libunwind and compiler-rt as ordinary libraries -
is subject to Apache-2.0 section 4 in full, for the LLVM Project's code and
for this project's alike. That is why there is a notice *pair* rather than one
notice, and why the stricter of the two is the one about this project's own
binary. A single document would have had to hedge every sentence about which
case it meant.

**One audit statement did not survive.** Finding B recorded that mingw-w64's
own terms are absent from the configured toolchain root and live only in the
mingw-w64 source tree llvm-mingw builds from. They are present, under
`x86_64-w64-mingw32/share/mingw32/`; the audit looked at the root only.
Staging the right one is therefore a copy from a path the build already knows,
which is what let `DG-LICENCE-G` make it mandatory rather than aspirational.
The correction is recorded in `docs/legal/compiler-output.md` rather than left
in a phase log, because the claim it replaces is the reason the gate existed.

Rejected: **the notice pair alone**, with the reasoning inline as
`providers/superlu/licenses/NOTICE-buchar-superlu-pack.txt` carries its own.
That file is the right shape for a packager, who is already reading a build
recipe. Here the second audience is someone deciding whether to adopt the
compiler at all, and "your output is unencumbered" is the answer to their
question, not a legal artefact to go looking for. Rejected: **the document
alone**, which leaves an install image carrying no statement, and
`DG-INSTALL-1-H` is explicitly a decision to ship only part of `docs/`.
Rejected: **writing a notice beside every emitted executable**, which would
make `--emit exe` produce a file the user did not ask for and perturb every
output directory in the case corpus, to say something the user only needs
once.

### DG-LICENCE-G - the notice mechanism

**Governs:** `NOTICE` · **Status:** in force

Resolved (2026-09-21): **authored notices, verified against the artefacts**,
and the sysroot's licence texts are ordinary members of the presence check
that already governs its twelve libraries.

**Authored rather than assembled**, because assembling moves the drift rather
than removing it. A build step that concatenated verbatim texts under an
authored preamble would guarantee the shipped notice matches a manifest - and
the manifest is hand-written too, so it can disagree with what is actually
linked exactly as prose can. The failure mode is identical and the machinery
is real. What closes the gap is reading the artefacts, which is what
`tests/runtime/check_license_notices.py` does: it walks the staged sysroot and
the staged `licenses/` directory and fails if a staged file is named by no
notice, if a notice names a file that is not staged, if `toolchain.json`
links a library no component group accounts for, or if a verbatim text is
present but is not the text it claims to be.

That is the discipline `tests/providers/check_direct_providers.py` already
applies to the SuperLU pack, where MC64's absence is checked against the DLL's
own symbol table rather than trusted to the packaging script - which L1 named
as the standard the rest of this campaign should be held to. The checker's
own negative controls were run: hiding a staged notice, adding an unclassified
file to the sysroot and truncating a verbatim text each fail it.

**The staging is as strict as the libraries and no stricter.** `LICENSE.TXT`
and `COPYING.MinGW-w64-runtime.txt` joined `_MG_SYSROOT_FILES`, so a toolchain
missing either sets `_MG_MISSING`, stages no sysroot, and leaves `--emit exe`
failing at run time with a diagnostic. The former `if(EXISTS ...)` copy was a
silent no-op, which is the defect; a `FATAL_ERROR` would have been the
opposite one, because a configure that dies over a text file while merely
warning about a missing `libmingwex.a` is a rule whose reason nobody will
remember. A sysroot without its notices is unusable in the same way and for
the same reason as one without `crt2.o`, and it is now treated the same way.

**The in-product surface is one shared implementation**, not three generated
ones. `licence` is the only subcommand with no language dimension, so it lives
in `bucle_cli_cmd_engines` and the fused CLI and every cut CLI register the
same factory. The alternative - emitting a per-language copy through
`emit_tools.cpp` like the other five commands - would have put three identical
licensing statements in the submitted tree with nothing to keep them equal,
which is the defect this gate exists to prevent, one level in. The template
change is fixed scaffold text and therefore belongs in `main.tpl`, which is
why no emitter variable was added.

The command is spelled `licence`, matching `third_party/*/licence.mit` and the
campaign's own name. No `license` alias is registered: change discipline rule
15 forbids a compatibility layer the phase contract does not require, and one
spelling is the choice a reader can rely on. `LICENSE` and `LICENSES/` keep
the other spelling because REUSE and SPDX fix those file names.

Rejected: **assembling the notices from a component manifest**, above.
Rejected: **authored with no checker**, which is what the SuperLU notice is
and is defensible for a file one person maintains beside one DLL; over a
thirteen-file set staged from three trees it is the shape that goes stale the
first time `defaultLibs` gains an entry, with nothing to say so.

`DG-INSTALL-1-E` is **not** closed here, which is a change from this
specification's plan. Whether provider packs are redistributed is a packaging
decision with a licence input, and the input is now delivered: the notice
obligations are written, `providers/superlu/licenses/` already reasons about
MC64, and an external provider is a DLL loaded at run time rather than a part
of any program this compiler emits. `BUCHAR/INSTALL-1` makes the call with
that in hand.

### DG-LICENCE-H - the contribution regime

**Governs:** `CONTRIBUTING.md` · **Status:** in force

Resolved (2026-09-23): **a contributor licence agreement, in an individual and
a corporate form, carrying a written undertaking that every contribution stays
available under an OSI-approved licence.** Issues, questions and design
discussion need no agreement of any kind; code does.

The gate is usually presented as a choice between three instruments, and that
framing hides where the decision actually lies. Apache-2.0 section 5 already
makes a submitted contribution inbound-equal-to-outbound, with the section 3
patent grant, and it needs no signature. So the question was never how to
obtain an inbound licence - the tree has had one since L4 - but what to add on
top of it, and there are only two candidates. A **DCO** adds an attestation
that the contributor had the right to give what they gave. A **CLA** adds
rights the outbound licence does not carry, of which exactly one matters: the
right to sublicense, and therefore to offer the same code commercially.

**The trigger is the commercial licence, and it is the only thing that could
have forced a CLA.** Every other line in the concept document's sections 2.6, 3
and 4 survives a DCO untouched: Apache-2.0 permits proprietary derivative
works, so professional tooling, premium numerical libraries and a hosted
service may all contain contributed code without any agreement beyond the
repository licence. What a permissive inbound licence cannot do is let this
project *sell* a licence over someone else's contribution, because selling a
licence requires the right to sublicense it. The maintainer holds the
dual-licensing option open as a plan rather than as a listed alternative, and
that settles it. The instrument cannot be retrofitted: a contribution merged
without it is a permanent hole in whatever commercial offering is built later,
repairable only by tracing its author, which succeeds while there are five
contributors and fails at fifty.

**The friction argument does not apply to the contributions this project
wants.** The standard case against a CLA is the drive-by fix abandoned at the
signature page, and it is a real effect. It is also an argument about a
contribution this repository is not seeking: a single-maintainer compiler with
a phase-gated process, a parity harness and 1,180 BUCHAR cases pays the same
review cost for three words as for three hundred lines, and a typo is better
reported as an issue, where the fix still lands and neither side pays for it.
For the substantial contribution the project does want - a standard-library
module, a numerical kernel, a platform port - a signature is an ordinary
professional step that its author will not notice. The effect the objection
describes is therefore a filter here rather than a loss, and it filters in the
direction the project wants.

**The strongest argument for the CLA has nothing to do with relicensing.**
Czech law places the exercise of economic rights in an employee work with the
employer and extends that regime to computer programs, which is the same rule
that binds the maintainer's own position under `DG-LICENCE-A`'s fourth rider.
Applied to contributors it means an employed engineer or academic may grant a
licence they do not hold, in good faith, and the project discovers it only when
the employer appears. A DCO obtains that person's *certification* that they had
the right, which improves the evidentiary position and cannot make a void grant
good. A corporate CLA obtains the grant from the party that actually holds the
rights. With a European and largely employed contributor population in
prospect, that is the difference between a document from the rightsholder and a
statement from someone who believed they were one - and it is why the corporate
form, not the individual one, is the one this decision is really about.

**The undertaking in clause 6 is what makes the instrument honest**, and it was
the condition on adopting it. A CLA with no explanation is read against Elastic,
MongoDB and HashiCorp, and the reader supplies the motive; silence is what
creates the suspicion, not the agreement. The clause reserves what this project
actually wants - "the Project may additionally offer the same material under
separate commercial terms" - while making it a breach of the project's own
agreement to do what those three did, because SSPL, the Elastic License and BSL
1.1 are none of them OSI-approved. Accepting a constraint in the same document
that grants the rights is a stronger answer than asking to be trusted, and it
costs nothing that was wanted. Its limit is stated in `CONTRIBUTING.md` rather
than glossed: it does not promise Apache-2.0 in perpetuity, only an
OSI-approved licence, so a later move to AGPL-3.0 remains open and would be
felt as a tightening by some users. Published versions stay under the licence
they were published with, because those grants are irrevocable.

Rejected: **the DCO.** It is the better instrument for a project seeking wide
casual contribution and no commercial licence, which describes neither half of
this one, and its attestation does not reach the employee-work case that the
corporate form answers. Its per-commit record is genuinely attractive against
this repository's other provenance machinery - the `# Derivation:` rule, the
`ALLOWED_CRT` allowlist, notices verified against artefacts - and clause 5 of
the individual form carries the same representations into the agreement, which
is where they now live. The `Signed-off-by` trailer stays welcome as a habit
and carries no rights.

Rejected: **direct contribution under Apache-2.0 section 5 alone.** It is what
the tree already had, and it leaves nothing on the record saying the
contributor was entitled to contribute - the question a diligence review asks
fourth and the one an employer's counsel asks first.

Rejected: **a relicensing sentence in `CONTRIBUTING.md` without a signed
agreement.** A CLA in substance with no signature: contributors read it as one
and object, while its formation by the act of opening a pull request is exactly
the question not worth testing. Rejected: **copyright assignment.** Continental
systems do not treat authorship as transferable the way a US-style assignment
assumes, moral rights are not assignable, and the licence form obtains
everything this project needs. Rejected: **a CLA above a size threshold.** It
makes a judgement call in the middle of every review and leaves a tree in which
some files are sublicensable and some are not, which is the state the
instrument exists to prevent.

The GitLab split - a DCO on the open tree and a CLA on the proprietary one -
was considered and is the one hybrid with a serious precedent. It is not
adopted, because it answers the relicensing question for a proprietary
repository that does not exist yet while leaving the open tree unsublicensable,
which is the half the commercial plan needs. Nothing about this decision
prevents it later for a separate product repository.

Amended (2026-10-06, `OTHER/LICENCE-8`, at the maintainer's request): **the
contributor chooses the covered scope at signature** - every contribution
(Option A), or only the contributions named in a schedule and extended by a
signed supplement (Option B). This does not reopen the rejected size
threshold. That option failed because a reviewer judged coverage per pull
request and the tree could end up with uncovered files. Here the scope is fixed
in writing before review, and the agreement binds the maintainer not to merge
material outside it, so every accepted contribution is still covered. Option B
serves the contributor - typically an organisation - who will license one
delivered feature but not a standing future.

### DG-LICENCE-I - the example results

**Governs:** `LICENSE` · **Status:** in force

Resolved (2026-10-01, `BUCHAR/7-20B`): **what an example program writes under
its `results/` is CC-BY-4.0, and BUCHAR's plot writers state it inside each
file when the program asks them to.** The program, its configs and everything
else under `examples/` stay under the source licence.

The results are made for one purpose: the *Examples* section of the project
web, where a figure, film or PDF is looked at, copied into a slide, or put into
a paper by someone who never sees the directory it came from. Apache-2.0 can
govern an image, but its conditions are written for software. Section 4 asks a
redistributor to carry the licence text and the NOTICE, which nobody does for
a figure in a slide. CC-BY-4.0 is the licence written for this case: reuse,
adaptation and redistribution with attribution, which is all the project asks
of a figure. The SPDX identifier is registered, and Creative Commons' legal
code is in `LICENSES/` beside the other texts.

The terms travel inside the file because a figure is copied without its
directory. `io.plot.listplot`'s `plot_options` carries `copyright` and
`licence`, and the SVG, HTML, film and PDF writers each turn them into the two
SPDX tags in their own comment syntax. Both are empty by default, and an empty
field writes nothing. The library states no licence of its own, because a
figure belongs to whoever wrote the program that drew it, for the same reason
`docs/legal/compiler-output.md` leaves compiled output unencumbered. A
console, a solution table, or a `.csv` or `.bud` the example reads back carries
no tag, because a comment line would change the output it demonstrates.
COPYRIGHT covers those.

Rejected: **one generic `notice` list of comment lines.** It is more general,
but it hands the correctness of the SPDX spelling to every caller, and a
checker can then no longer tell a statement from a remark. Rejected: **new
writer entry points that take a notice.** They leave the options record alone
and double the surface a caller chooses between. Rejected: **exempting
`results/` and stating the licence only in COPYRIGHT.** It costs nothing and
leaves exactly the copied figure, the case this decision is for, with no
statement. Rejected: **stamping the files after the run in the example
checker.** The tracked file would no longer be what the program writes. And
rejected, for the licence itself: **Apache-2.0 WITH LLVM-exception**, the
directory's existing licence. It would have needed no new text, but it asks
for a NOTICE no reuser of a figure carries.

## The public repository is a derived copy

**Governs:** `LICENSE` · **Status:** in force

Development stays in a private repository, and what the public sees is derived
from it mechanically at each publication. The records below follow from that
choice: what the derivation removes, what it rewrites, and what it must never
change. Each was resolved by the maintainer in `OTHER/IP-1` on the evidence of
its S1 measurement and an S2 reading list.

### DG-IP-J - the public repository is a filtered copy of the private `main`

**Governs:** `LICENSE` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **(M1) development stays in the private `pavelm75/buchar-dev`, and
the public `buchar-lang/buchar` is re-derived from its `main` at each
publication** by one deterministic filter over the whole history. The result is
pushed only if the previous public tip is an ancestor of it. This supersedes
`DG-LICENCE-B`: it keeps that record's filtered history and reverses its
premise that the public repository becomes the development repository.

The premise fell because the private tree holds more than its first audit saw.
Open plans, phase specifications, the release strategy and the provider sources
are all built and worked on there, and under the old premise each would have
had to be published or rewritten out of every commit. With a derived copy,
withholding costs the development tree nothing (`DG-IP-B`).

Determinism is what makes a single maintainer's sync safe. The same private
`main` and the same filter specification always give the same public commits,
so a sync either extends the public history or is refused. A filter changed
carelessly cannot quietly rewrite what is already public.

The public copy carries the **full** filtered history. Every commit is kept,
an empty one included, so `0.1.N`, derived from the commit count, is the same
number on both sides. Every public commit carries a `Private-Commit: <hash>`
trailer, through which the private hashes cited by the phase logs find their
public counterparts. The owner is the GitHub organisation `buchar-lang`, an
account the maintainer owns, with no legal entity behind it. Its GitHub
Releases host the direct download `DG-SIGN-1-D` chose, which stands unchanged.

Three obligations are permanent:
- **No pull request is merged on GitHub.** An accepted contribution is applied
  privately under the contributor agreement (`DG-LICENCE-H`), and the next sync
  publishes it.
- **A published file may link to a withheld one.** The public `README.md`
  explains why.
- **Every sync runs the checks `DG-IP-G` names.**

Rejected: **developing in the public repository** (`DG-LICENCE-B`'s premise),
for the reason above. Rejected: **a public history that starts from one
snapshot commit.** It is simpler to keep, but it loses `0.1.N`, the commit
hashes the logs cite, and the dated, per-commit record `DG-LICENCE-B` kept the
history for. Rejected: **a sync that replays each new private commit onto the
public tip.** It needs no full re-filter, but a mistake in one replay persists
in every later one, and nothing can check it against a recomputation.

### DG-IP-B - what the public copy withholds

**Governs:** `COPYRIGHT` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **(B4) the vendor solver-pack sources, together with open work and
seven documents, withheld from every public commit**, on top of the junk purge
(`DG-IP-C`).

- **The solver packs.** Withheld:
  - the oneMKL adapter source and `stage_pack.py`;
  - all of `providers/superlu/`;
  - the SuperLU pack build script;
  - the how-to for building the packs;
  - the two pack documents.

  The aim is to keep a premium solver pack possible. Two oneMKL files stay
  public, because configure reads both unconditionally: the opt-in hook
  `onemkl.cmake`, and `runtime_files.py`, which generates the free installer's
  oneMKL file list. The free installer still ships both adapters as binaries
  (`DG-INSTALL-1-E`), so this withholds their source, not the capability. The
  public tree configures and builds an image without the two optional provider
  components.
- **Open work is private, finished work is public.** `docs/todo.md` and
  `docs/references/phases/` are withheld. A completed phase's specification
  moves into the logs and is published with them.
- **Documents:** seven development records whose subjects the maintainer keeps
  private. The reason for each is recorded in the last of them, the phase's own
  specification.
  - the licensing concept, which left the tree on 2026-09-24 but is in three
    commits of history;
  - the licence campaign specification and the log of `OTHER/LICENCE-1`;
  - the specification of `OTHER/IP-1`, which moves into the logs with its
    phase;
  - both files of `OTHER/SETUP-PUMP-PROBE-1`;
  - the log of `DOCS/UPDATE-24`.

Everything else on the reading list is published. That includes this record's
home and `release.md`, whose commercial and employment subjects `COPYRIGHT`,
`PROVENANCE.md` and `CONTRIBUTING.md` already state. About 490 published files
then name a withheld file, almost all in passing. `COPYRIGHT`'s sentence
"Nothing in this repository is withheld" is corrected to describe the public
copy.

Rejected: **(B1) withholding no packaging.** It is the simplest, but the
solver-pack source would be public under an irrevocable grant, and a premium
pack could then only improve on it. Rejected: **(B2) the release audit
only.** Everything it hides, a release shows. Rejected: **(B3) the whole
packaging surface.** The public tree would not configure without a second
`CMakeLists.txt` maintained by the filter.

### DG-IP-C - the junk blobs are deleted by id, in both repositories

**Governs:** `LICENSE` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **(C1) every version of `.git.zip` and the harness archive is deleted
by blob id**:

- **In the private repository, once,** inside `OTHER/IP-1`'s R. The original is
  kept as the archived `pavelm75/buchar` (`DG-IP-A`).
- **In the public copy, again by M1's filter specification,** so a blob cannot
  return by either route.

The private purge keeps every commit (`--prune-empty never`), so the commit
count and every `0.1.N` stay the same. The old-to-new hash map is kept beside
the offline bundle, and a fix-up commit applies it to the files that cite a
hash. Afterwards no object over 5 MiB may survive. That size check is the
assertion that does not depend on having named every archive.

Rejected: **(C2) filtering `.git.zip` as a path.** It has the same outcome for
the known blobs, but a path filter never reaches inside an archive, and the
blob-level deletion states the intent exactly.

### DG-IP-D - host paths are published as they are

**Governs:** `PROVENANCE.md` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **(D-A) the filter only removes; it never rewrites file content.**

S1 found two things:
- **No credential shape anywhere,** and no profile path outside the purged
  `.claude/settings.local.json`.
- **498 historical blobs and ten tip files that name host paths.** They disclose
  the author's first name, public on every commit already, and a folder layout:
  the worktrees, an earlier checkout, and the toolchain location the README
  documents.

Four published logs quote such a path as the very evidence they record, and
they stay true. The committed `__pycache__/` files are removed from the public
copy as junk, which is a removal like any other.

Rejected: **(D-B) rewriting every spelling in every blob.** Public content
would diverge from private, the evidence logs would lose their evidence, and a
spelling the map missed would leak anyway. Rejected: **(D-C) neutralising the
tip only.** It needs build wiring for the presets, and it hides nothing that
the history does not publish anyway. The presets' hardcoded toolchain location
is a portability question, not a disclosure, and is queued separately.

### DG-IP-E - three commit messages are rewritten, and every phase code stays

**Governs:** `LICENSE` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **(E3) every subject and phase code is published.** The bodies of
three messages are replaced through a map keyed by private hash, kept in the
private filter specification and applied by every sync:

- `OTHER/SETUP-PUMP-PROBE-1`'s, which summarises the record withheld with its
  log;
- the first bullet of `DOCS/UPDATE-24`'s, for the same reason;
- the first bullet of `BUCHAR/7-9`'s, which calls `fdm.bu` a port of the
  maintainer's Wolfram packages, the relation `DG-LICENCE-C` corrected.

M1 rewrites every public message anyway, for the identity and the
`Private-Commit:` trailer, so this adds no new kind of divergence.

`OTHER/LICENCE-1`'s message is published as it is. Its Cholesky finding is told
by `DG-LICENCE-C` and `PROVENANCE.md`, and it carries none of the sentence
its log is withheld for.

Rejected: **(E2) stripping the phase codes**, which cuts the link between a
commit and its log, the citation mechanism of `PROVENANCE.md`. Rejected:
**(E1) rewriting nothing**, which would publish through a commit message the
very subjects `DG-IP-B` withholds.

### DG-IP-F - the public copy publishes `main` only

**Governs:** `LICENSE` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **(F2) `main` only**, which M1 makes structural. `main` is reached
only by promotion from a validated `integration`, so it is already the branch
that means "this was reviewed". The first release tag is cut on the public
`main` after the first publication, never on a commit the purge rewrites.

Rejected: **(F1) publishing `integration` and the phase branches.** It would
publish unreviewed work in flight, and their history before a promotion is
not the record.

### DG-IP-H - commit dates are published as they were made

**Governs:** `LICENSE` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **(H1) author and committer dates pass through every filter
unchanged.** The maintainer decided this with legal counsel. The dated record
is the history, and a normalised time would be a published claim about when
work was done that the private record contradicts.

Rejected: **(H2) normalising both dates to the start of the day.** Rejected:
**(H3) a single snapshot commit**, which `DG-IP-J` rejects for its own
reasons.

### DG-IP-I - the identity a public commit carries

**Governs:** `LICENSE` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **`pavel@buchar-lang.org` as author and committer of every public
commit**, written by M1's identity map into the public copy only. The private
history keeps the original. `contact@buchar-lang.org` is the role address for
the website, `SECURITY.md` and the return of signed contributor agreements, and
appears in no commit. Both forward to the maintainer's mailbox. Setting them up
is a phase of the website repository, done before the first publication.

The personal address appears in no file, only in commit identities, so the map
removes it from the public copy completely. A role address can later be
pointed at someone else without touching a commit.

Rejected: **GitHub's `noreply` address**, which hides the mailbox but cannot be
written to. Rejected: **the personal address**, permanent in every public
commit once published.

### DG-IP-K - the copyright year is never bumped

**Governs:** `COPYRIGHT` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **an existing `2025-2026` line stays as it is, and a file created
later carries its own first year.** This revises `DG-LICENCE-A`'s rider "the
year is the years of the work in the file". The rest of that record stands,
and its condition on publication is met: the employer statements it
requires are signed. `check_license_headers.py`, which today pins exactly
`2025-2026 Pavel Mokry`, is changed to accept both forms.

A copyright notice is declaratory, and its first year is what it states. A
yearly pass would touch some 12,600 files every January, in a commit every
sync then carries.

Rejected: **bumping every file each January.** Rejected: **bumping a file's
range when it changes in a new year**, which is precise but needs a checker
for no gain the notice provides.

### DG-IP-L - every runtime fragment states its derivation

**Governs:** `PROVENANCE.md` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **each runtime fragment's header carries a `Derivation:` line**,
opening with one of the standard library's three relations (`original.`,
`derived from ...`, `independent of ...`), enforced by a check as
`check_stdlib_provenance.py` enforces it for the standard library. The
fragments added after the 2026-09 audit are re-audited:
- `bucle_net_rt.c`, `buchar_net_rt.c` and `bucle_proc_rt.c`;
- `bucle_console_rt.c` and `bucle_pool_rt.c`;
- `buchar_bigint_rt.c` and `bucle_digest_rt.c`, which are read side by side
  against the obvious public implementations.

This extends `DG-LICENCE-C`'s rule, which bound the standard library alone, to
the code every compiled program embeds.

What is known today:
- **One fragment wraps third-party code.** `bucle_libm_rt.cpp` wraps the
  vendored LLVM libc, pinned, under the runtime's own licence (`DG-7-23-B`).
- **The rest were written in this repository, in AI-assisted phases,** from
  published algorithms and specifications.

The rule exists because an author's account is evidence only while it is
contemporaneous.

Rejected: **a private provenance table only.** It is never published and
enforced at no moment of writing, so it is a reconstruction by the time anyone
asks.

### DG-UPDATE-47-A - compact contributor agreements preserve the reciprocal bargain

**Governs:** `docs/legal/` · **Phase:** `DOCS/UPDATE-47` · **Resolved:** 2026-11-19 · **Status:** in force

Resolved: **use compact, self-contained individual and corporate forms with
the grant structure and minimum identification informed by the JetBrains
Czech-law CLA, while retaining this project's reciprocal safeguards.** The
maintainer explicitly approved this direction after reviewing the threat
model and the comparison, then authorised revision of both forms. This status
records the drafting direction: version 0.3 remains a draft pending qualified
legal review, not an agreement in force.

Preserve DG-LICENCE-H's non-exclusive commercial grant and OSI undertaking,
actual rights-holder authorisation, general or specified scope, and express
opt-in for identified earlier submissions. Both Parties sign and date the
instrument. Individual identification is legal name, notice email and GitHub
account, without routine birth date, residential address or identity-document
collection. Corporate identity, signing authority and an authorised roster
remain; private employment alone no longer demands an employer signature.
The signed record links the person and account; account control does not
establish intellectual-property authority.

The open-source promise follows released Project versions and their renamed
derivatives, including paid or private customer delivery and public hosted
access. Private unreleased development and independent products merely using
interfaces are outside that trigger. A breach has a 90-day cure period, then
suspends new non-OSI sublicensing, including new authorisations through earlier
arrangements, until remedied. Valid recipient licences are preserved. An
assignee must assume all obligations, including publication and attribution;
moral rights and the necessary-claims patent boundary remain protected.

Separate the shared privacy notice and counsel questions from the licensing
terms. AI review and understanding stay in CONTRIBUTING.md. Non-software
directory terms do not silently override the OSI promise: accepted material
needs a qualifying additional source licence or a separate written arrangement.
No new signing infrastructure or mandatory DCO is introduced.

This also corrects the legal explanation in DG-LICENCE-H's historical reasoning,
without rewriting that record: Apache-2.0 section 2 already permits sublicensing,
and sections 4-5 govern redistribution and contributions. The additional grant
seeks alternate licensing without relying on those permissions; commercial use
alone does not require this CLA. Third-party licence conditions remain unless
the actual rights-holder supplies additional permissions.
[Apache-2.0](https://www.apache.org/licenses/LICENSE-2.0)

Rejected: **adopting JetBrains' agreement unchanged**, because it omits the
project's continuing OSI promise, scope choices and conditional succession,
and uses submission-based acceptance inconsistent with the approved signatures.

Rejected: **retaining the version 0.2 paperwork**, because repeated schedules,
unnecessary identity data and routine employer statements for private work
increase friction without resolving the actual rights-holder question better.

Rejected: **protecting only the original contribution snapshot**, because it
would allow later released Project derivatives to become proprietary-only,
contrary to the protection the maintainer agreed to give contributors.

### DG-LICENCE-9-A - the contributor agreements are withheld until reviewed

**Governs:** `CONTRIBUTING.md` · **Phase:** `OTHER/LICENCE-9` · **Resolved:** 2026-11-19 · **Status:** in force

Resolved: **(A) the five `docs/legal/cla-*.md` files are withheld from every
public commit, and the agreement is sent on request.** They are the two forms,
the privacy notice and the two review notes. `CONTRIBUTING.md` keeps why the
agreement exists and the principles of its reciprocal undertaking, and states
that a pull request is accepted only after signing, with the agreement asked
for at `contact@buchar-lang.org`. The privacy notice travels with the form,
because it must reach a contributor before their details are collected. This
adds a group to `DG-IP-B`'s withhold list and leaves that record as it is;
`DG-LICENCE-H` and `DG-UPDATE-47-A` stand.

The maintainer judged version 0.3 not ready to publish, and its legal review
needs more time than the first publication should wait. Earlier versions of
`CONTRIBUTING.md`, which quote and summarise the drafts, stay in the published
history, as do the records and logs that describe their direction.

The filter withholds a path from every public commit, so withdrawing a path
from the list later rewrites the public commits that carried it, and the
sync's ancestor guard refuses that. The reviewed agreement is therefore
published under a new file name, and these five paths stay withheld. Each is
named exactly, so no rule can catch the new file.

Rejected: **(B) deleting the drafts from the tree without withholding them.**
Every earlier version would still be published through the history. Rejected:
**(C) publishing them as drafts**, as `CONTRIBUTING.md` did, because the
maintainer does not want unreviewed terms read as the project's offer.
