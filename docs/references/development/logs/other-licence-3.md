<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/LICENCE-3 - provenance closure

**Commit:** `9f14c11d` (2026-09-21)

Stage L3 of the `OTHER/LICENCE` campaign. It resolves `DG-LICENCE-C`, closes the
three smaller provenance items the L1 audit raised, and leaves behind the rule
that would have prevented the gate in the first place. Reasoning for the gate is
in `docs/visions.md` under DT4; this log records what was built.

## `DG-LICENCE-C` - the native sparse Cholesky

The finding was one comment line. `buchar_direct_chol_rt.c` said its two
algorithms were up-looking, *"Davis's `cs_chol` and `LDL`"* - two LGPL-2.1+
packages, one-way incompatible with the Apache-2.0 grant the campaign plans, and
named in a way that reads as an acknowledgement of them.

The code neither confirmed nor refuted it, which is why this needed a gate
rather than a reading. Two places corresponded structurally - the row pattern
computed as a reach in the elimination tree, and the tree built by
path-compressed union-find - while everything else diverged the way an
independent implementation does: epoch marking rather than sign-flipping, the
project's workspace-and-status allocation model, a structural-symmetry test with
no counterpart, and column counts obtained by running the row-pattern walk twice
instead of by the near-linear skeleton-matrix algorithm. The algorithms are
published mathematics and mathematics is not protected, but Davis's book prints
CSparse's source, so "implemented from the book" and "adapted from LGPL source"
are indistinguishable from outside.

**The question was never about the code. It was about how the file was written,
and no record of that survived.** Asked, the maintainer could not say with
confidence, two years and several hundred phases later. So the file was not left
resting on a claim nobody could check.

Two routines were rewritten from the published descriptions:

- **`chol_ereach` became `chol_row_pattern`.** It walks each tree path twice -
  once to measure it, which reserves the block it will occupy, and once to fill
  that block front to back while marking as it goes - and needs no buffer of its
  own. That removes the double-ended single buffer, and the "they cannot
  collide" argument about it, which was the clearest piece of shared expression
  in the file. The second walk needs no stopping test, because it takes exactly
  the number of steps the first one counted and nothing marks between the two.

- **The elimination tree became an explicit union-find.** `chol_etree_root`
  searches to the representative and compresses the chain onto it; the caller
  links that representative under `k`. The two steps are written out separately
  over a dedicated `ancestor` array rather than fused into one walk that reused
  the marking array, which is the form the published description states. The
  analysis block is sliced in four instead of three; one extra O(n) slice of a
  block already allocated is the whole cost.

**The output of both is bit-identical to what it replaced.** Each path still
occupies `[top, top+length-1]` with the deepest node at the low end, blocks are
still placed downward in processing order, and `parent` is still assigned only
at the current representative - so the change is expression, not behaviour, and
the suite is a regression check rather than a re-derivation of the goldens.

The file header now names publications - Davis (SIAM, 2006, ch. 4), Davis
(Algorithm 849, ACM TOMS 31(4), 2005), Liu (SIAM J. Matrix Anal. Appl. 11(1),
1990) - says which properties of the code carry the derivation, and records why
it is shaped that way, so the next reader does not have to reconstruct this.

## The three smaller items

**CRC-32.** `src/compiler/backend/runtime/fragments/bucle_bud_rt.c` now names RFC
1952 section 8 and the PNG specification's Annex D, both of which place their
sample code in the public domain, as the source of the lazy table build and the
byte-at-a-time loop. This is the case the Cholesky is not: the reference is
public-domain, so naming it converts a resemblance into a documented derivation
and closes the question outright.

**cxxopts.** `third_party/cxxopts/licence.mit` now sits beside `cxxopts.hpp`,
carrying the MIT text and `Copyright (c) 2014-2022 Jarryd Beck`, matching
`third_party/nlohmann/licence.mit`.

**The derivation record, and finding K.** Finding K's premise did not survive
the gate. There is no Wolfram *port path*: those packages are the maintainer's
own, are not published and are not destined for publication, and they settle
what a BUCHAR module must accept rather than how it works. The `:Author: Roman
E. Maeder` line is a 2001 copy-paste artefact from learning to write Wolfram
packages, in an autoloader with no BUCHAR counterpart, outside this repository
and outside the release. It is deliberately **not** relabelled - if that skeleton
did come from a third party, rewriting the author line to the maintainer's own
name is the one edit that would create an exposure where none exists.

The real exposure ran the other way, and was already in the published tree.
`stdlib/pde/fdm.bu` opened *"A port of the Wolfram packages
FDM/LinearParametric.wl and FDM/NonlinearParametric.wl"* - a shipped file
asserting derivation from sources no reader can inspect, and not what happened.
`BUCHAR/7-9`'s own log argues the opposite in detail, so the module's header was
contradicting the best independence evidence the repository holds about it. It
now states the relation instead.

That generalises into the rule `DG-LICENCE-C` paid for: **a file states its
derivation while it is being written**, because an author's account is evidence
only while it is contemporaneous. `tests/docs/check_stdlib_provenance.py`
enforces it over `languages/buchar/stdlib/**/*.bu` - the part of the tree most
likely to restate work that exists elsewhere, and the part whose inputs are
private to the author. Every module carries a `# Derivation:` line in its
leading comment block, opening with one of three relations - `original.`,
`derived from ...`, `independent of ...` - and the two that point outward must
name what they point at. It is an allowlist, not a heuristic, so an unforeseen
relation fails and gets added by someone who had to think about it. Sixteen
modules carry a record; the three failure modes were exercised against a
temporarily broken module and each produced its own diagnostic.

## Files changed

- `languages/buchar/lowering/runtime/buchar_direct_chol_rt.c` - the citation,
  `chol_row_pattern`, `chol_etree_root`, the four-way block slice, and the two
  comments that named CSparse routines.
- `src/compiler/backend/runtime/fragments/bucle_bud_rt.c` - the CRC-32
  public-domain reference.
- `third_party/cxxopts/licence.mit` - new.
- `tests/docs/check_stdlib_provenance.py` - new.
- `languages/buchar/stdlib/**/*.bu` - 16 derivation records; `pde/fdm.bu` also
  loses the "a port of" claim.
- `docs/visions.md` - `DG-LICENCE-C` resolved, per DT4.
- `docs/todo.md` - the campaign entry: gate list, stage list, and the new
  standing constraint.
- `docs/references/phases/other-licence.md` - status, gate C, stage L3, and
  finding K's correction.

## Generated files regenerated

`bucle gen --language buchar|pascalli|bubas`, and `out/docs/phase_index.md`. No
generated product changed as a consequence of this phase: the Cholesky fragment
is hand-wired in `CMakeLists.txt` and appears in no manifest, and the standard
library is compile-time data the generator does not read.

The regeneration was still required, and its first attempt failed in a way worth
recording. Both installed `bucle.exe` binaries predated a grammar change on this
baseline and refused `languages/buchar/grammar/modules/buchar_expressions.bgsyn`
at its `&` production, so `gen --language buchar` could not run from either
tree. The policy's own escape applies and was taken: build
`llvm-mingw-release-stable` first, which compiles from the submitted tree and
needs no generated input, then generate, then build Dev.

## Validated

Dev tree, after the regeneration above:

- `buchar compile --strategy parity` - **1175 passed, 0 failed**, both modes.
- `buchar frontend --strategy parity` - 190 passed, 0 failed.
- `pascalli compile --strategy parity` - 109 passed, 0 failed.
- `bubas all --strategy parity` - 19 passed, 0 failed.
- `tests/runtime/check_runtime_fragments.py` - the fragment mechanism holds.
- `tests/runtime/check_runtime_abi.py` - 501 described symbols agree with the
  499-symbol baseline, unchanged.
- `tests/runtime/check_runtime_ownership.py` - the ownership invariant holds.
- `tests/runtime/check_vocabulary_agreement.py` - 480 provided symbols across 28
  fragments are defined, claimed and described.
- `tests/providers/check_direct_providers.py` - all provider lanes passed.
- `tests/docs/check_stdlib_provenance.py` - 16 modules carry a record; its three
  failure modes were each exercised against a temporarily broken module and each
  produced its own diagnostic.
- `python tests/docs/validate_agent_docs.py` and `git diff --check` - clean.

Stable tree: `cmake --preset llvm-mingw-release-stable` rebuilt with the changed
fragment, then `buchar compile --strategy hardcoded --build stable` -
**1175 passed, 0 failed**, so the fragment behaves identically compiled against
the submitted frontends.

## Remaining risk

**The Cholesky rewrite removes an uncertainty; it does not prove a negative.**
Nothing here establishes that the previous text was or was not derived - it
establishes that the current text was written from the cited descriptions, and
that the expression which most resembled another implementation is gone. The L1
audit's owed side-by-side reading against upstream `cs_chol.c`, `cs_ereach.c`,
`cs_etree.c` and `ldl.c` is no longer load-bearing for the grant, but it is also
still not done: this repository holds no copy of them and the audit runs
offline. A reviewer with the sources to hand would close it in an afternoon.

**The derivation record is a presence check, not a truth check.** It can refuse
to let a module ship without a statement; it cannot know whether the statement
is right. That is the whole of what a gate does, and it is worth saying plainly
so nobody later reads a passing run as clearance.

**It covers the standard library and nothing else.** The compiler's own tree -
where the gate's original defect was found - has no equivalent, because its
files carry the repository banner rather than a per-file record and L4 rewrites
every one of them. The natural home for the check is L7's
`tests/docs/check_license_headers.py`, and L7 should widen it there rather than
add a second mechanism.

**An unrelated harness observation, recorded because it was seen here.** A
`--jobs auto` BUCHAR compile run leaves `energy.buex` and `force.buex` in the
repository root; `t483_save_standalone` run alone does not, so a save lane is
writing relative to the process working directory under parallel execution. It
is pre-existing, it affects no verdict, and nothing in this phase touches it.
