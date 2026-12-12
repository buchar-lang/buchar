<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/RUNTIME-13 - prove the hand-agreed runtime facts agree

**Commit:** `cc2bb21c` (2026-09-08)

Five runtime facts were agreed by hand between two authorities and checked by
nothing. `tests/runtime/check_vocabulary_agreement.py` now checks all five from
canonical source, and the phase's only code changes are what it needed in order
to be able to: named constants where an ordinal was spelled as a literal, and
the eight `provides` omissions its first run found.

BUCHAR's `kBucharFileModes`, `kBucharStreamModes` and `kBucharTextDelimiters`
meet the ordinals `bucle_rt_file_open`, `bucle_bud_writer_open` and
`bucle_text_rt.c` act on. That duplication is LA1 working as intended rather
than a defect - the words are a language's, the fragment is core's, and a
generated header carrying `"csv"` into `bucle_text_rt.c` would be exactly the
breach LA1 exists to prevent - so the ordinal is the interface and the audit
proves agreement instead of erasing it. The correspondence between a BUCHAR word
and a BUCLE constant therefore lives in the checker and in neither tree, which
is the one hand-written fact in the file; everything else it compares is read
from the two sources. The fourth agreement, `bucle_text_rt.c`'s restatement of
nine `BUD_*` element codes, is audited rather than replaced by a shared header
because that header would widen LA4's allowlist and belongs to DG-LA4-A's
successor gate.

The fifth had a live failure mode and produced the phase's only behavioural
finding. A fragment's `provides` vector is its selection key, and the compiler
audits it for symbols a fragment claims and does not define - never for symbols
it defines and does not claim, which builds and links cleanly and surfaces as a
JIT `Symbols not found`. Eight were unclaimed: `buchar_bud_reshape_dynarray` in
the collections fragment and seven `.bud` accessors and reshape thunks in the
sparse one. All eight are reached by ADDRESS - lowering hands them to the
container runtime as callbacks rather than calling them - so none ever selected
its own fragment on its own account, and nothing observed it only because a
program that loads a dynarray also declares a dynarray constructor. That is luck,
not a property.

Three named-constant additions were needed to give the audit something to hold.
`bucle_rt_platform.h` gained `BUCLE_RT_FILE_MODE_READ` / `_TRUNCATE` / `_APPEND`
/ `_UPDATE`, named for the CRT behaviour each selects rather than for any surface
word, and `bucle_bud_rt.c` gained `BUD_STREAM_MODE_CREATE` / `_APPEND`. Both
switches and all eleven literal call sites in the three I/O fragments now read
through them, so the names are the authority rather than a decoration beside it.
No vocabulary was moved, renamed or renumbered.

**Files changed** - `tests/runtime/check_vocabulary_agreement.py` (new);
`src/compiler/backend/runtime/fragments/bucle_rt_platform.h`;
`src/compiler/backend/runtime/fragments/bucle_bud_rt.c`;
`src/compiler/backend/runtime/fragments/bucle_io_rt.c`;
`src/compiler/backend/runtime/fragments/bucle_text_rt.c`;
`languages/buchar/lowering/src/buchar_runtime.cpp`; and the phase tracking
documents. `docs/references/phases/bucle-runtime-13.md` was deleted at closure.

**Generated files regenerated** - the BUCHAR, PASCALLI and BUBAS Dev generated
trees were refreshed before the build; no tracked language product changed.
`docs/references/development/phase_index.md` was regenerated after closure.

**Validated** - `cmake --build --preset build-llvm-mingw-release-dev` builds
clean. `check_vocabulary_agreement.py` passes all five agreements: 4 file modes,
2 stream modes, 3 delimiters, 9 element codes, and 468 provided symbols across
27 fragments. Its detection was proved by perturbation rather than asserted -
eight edits, each applied once and reverted, each caught with one message naming
the agreement and the position: an ordinal renumbered in each of the three mode
and delimiter vocabularies, the language's own word order permuted, a `TEXT_*`
element code moved off its `BUD_*` twin, a symbol dropped from a language
`provides`, a macro-generated symbol dropped from one, and a core `provides`
entry misspelled (which failed in both directions at once). BUCHAR compile
parity passes 1,013/1,013; PASCALLI compile parity 102/102; BUBAS compile 18/18
and frontend 16/16. `check_runtime_fragments.py`, `check_runtime_abi.py`
(490 described symbols against the 488-symbol baseline) and
`check_runtime_ownership.py` all pass.

**Remaining risk** - the checker parses C rather than compiling it, so a
definition produced by anything other than a file-scope macro invocation is
invisible to check 5 and would be reported as a claim it could not confirm; the
compiler's own bitcode audit remains the authority for that direction. Whether
the checker joins the standing audit set in `AGENTS.md` / `CLAUDE.md` is the
maintainer's call and was deliberately not taken here - it is wired into
`docs/todo.md`'s BUCHAR validation block only. The eight `provides` additions
change fragment selection: a module that declares only one of those eight now
links its fragment where before it would not have, which is what `provides`
means and what the omission had suppressed.
