<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-5 - the example corpus, a checker, and `basic`

**Commit:** `519d86f7` (2026-09-11)

`examples/buchar/` was eight flat directories of which **three did not
compile**, each for a reason unrelated to what it taught: `06_unit_conversion`
broke on a multi-target assignment incidental to the `rebase` it demonstrates,
and both dimension examples opened with the retired `let ke(...) -> joule =`
spelling and a `setbase(SI)` the grammar no longer has - so each **failed to
parse rather than failing the dimension check it existed to show**. That is the
finding the phase is built around: an example that does not compile teaches a
reader the wrong thing about the language, and cannot be told apart, by reading
it, from a language defect.

The tree is now `examples/buchar/basic/` with eight programs, and every example
in the repository - BUCHAR, PASCALLI and BUBAS - is compiled and run by
`tests/examples/check_examples.py`.

**No example fails on purpose, and that is the one gate decision that changed
during the phase.** DG-EX-C was resolved as specified - compile and run, assert
nothing, with an `expect_error` marker for an intentionally-failing example -
and the marker was then withdrawn on the maintainer's instruction. The reasoning
holds up: an example that fails by design reads exactly like one that is simply
broken, which is the confusion the checker exists to remove and would merely
relocate from the tree into the reader's head. A diagnostic worth demonstrating
is demonstrated by a case under `tests/buchar/cases/`, where a golden states
what the compiler must print. So the checker carries no marker at all - within
`examples/`, a failure is a failure - and `physics/02` is re-specified for `7-6`
as a program that computes a power and prints it, with the annotation that would
be rejected described in its header rather than compiled.

**The checker asserts two things and no more.** An example compiles; it then
runs to a zero exit status. There are no goldens, so an author may improve the
wording of a message without an `update` step, and expected output lives in the
file as a trailing comment - the convention `language_ai_guide.md` already uses
- so a reader sees what a program should print without running it and no second
file has to be kept in step. Discovery is by `main.<ext>` rather than a
manifest, so adding an example is adding a directory.

It compiles with `--emit exe` and runs the executable as its own process,
deliberately: the JIT reports a teardown crash to a parent process as a clean
exit, so a checker built on `bucle run` would pass an example that segfaulted on
the way out. Standard input is fed from `stdin.txt` when one is present and from
an empty pipe otherwise - never inherited, so a run cannot block on a program
waiting for a person. Build selection goes through `tests/harness/bucle_locator`,
so the checker refuses to guess between two built trees rather than answering for
a stale one.

**Four examples were retired, not three.** `err01`/`err02` go outright, since
nothing replaces a negative example now. `04_compute_pi_nmax` is subsumed by
`basic/03_machin_pi`, which computes the same two series to a stated accuracy
and reports what each cost, so the fixed-term version taught a strict subset.
`06_unit_conversion` returns as `physics/03` in `7-6`. All four are recoverable
from `16fabd17`.

**A silent wrong-answer defect was found and is not fixed here.** A `def` that
calls a `def` declared further down the same file compiles clean, exits 0, and
computes nothing: at `-O0` the call is simply absent from the caller's body,
which returns an uninitialised `alloca`. It was found by writing `08_modules`
with its private helper below its caller - the first shape a reader would write
- and it reproduces on Stable in a plain program as readily as in a module, so it
predates these phases. `func_callee` is in the unknown-identifier check's
exclusion set, which is why nothing refuses the call. It is filed as
`BUCLE/CALLBIND-1`, scheduled into wave 1 and gated on DG-CALLBIND-A; these
phases add no C++, so fixing it here was out of scope. PASCALLI reproduces it
too, and additionally accepts a program without the `forward` Pascal requires,
so the fix site is core lowering and the phase is class K.

## Files changed

- `examples/buchar/basic/` - eight new example directories: `01_hello`,
  `02_read_and_answer` (with `stdin.txt`), `03_machin_pi`,
  `04_records_and_enums`, `05_collections_tour`, `06_match_and_variants`,
  `07_functions_and_refs`, and `08_modules` (`main.bu` plus `stats.bu`).
  `03_machin_pi` is `05_compute_pi_with_accuracy` restyled to the house
  contract - `arctan_to_accuracy` rather than `ArcTanTaylorAccuracy` - since an
  example is copied and therefore models the style it is written in.
- `examples/buchar/01_hello_world`, `02_how_do_you_do`, `03_what_is_your_name`,
  `04_compute_pi_nmax`, `05_compute_pi_with_accuracy`, `06_unit_conversion`,
  `err01_dim_def_error`, `err02_dim_sum_error` - removed.
- `tests/examples/check_examples.py` - new; the C2 checker.
- `examples/README.md` - new; the tree, how to run one, the checker, and how to
  add one.
- `.vscode/launch.json` - two BUCHAR paths repointed at
  `basic/03_machin_pi`; the BUBAS entry is untouched.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-EX-A..D and their
  rationale, under *The example corpus*.
- `docs/references/phases/buchar-examples.md` - gate sections replaced by a
  pointer (DT4); the measurement dated as historical; `physics/02` re-specified;
  the phase split and validation sections brought up to date.
- `docs/todo.md` - `7-5` removed; the queue entry rewritten for `7-6` .. `7-8`
  with three carried-forward constraints; the release-path and wave tables
  reshuffled; the four resolved DG-EX rows removed from the open-gates table.

## Generated files regenerated

None, and none are implicated. The phase adds no C++, touches no canonical
grammar or JSON, and writes no file under `out/generated/`. No build was
required or performed; both release trees were used as they stood.

## Validated

- `python tests/examples/check_examples.py --build stable`: **18 of 18 passed**
  (8 BUCHAR, 5 PASCALLI, 5 BUBAS).
- `python tests/examples/check_examples.py --build dev`: 18 of 18 passed.
- **The checker was shown failing before it was shown passing.** Run against the
  unmodified tree it reported exactly the three failures the specification
  measured, with the parse diagnostics quoted. Each failure arm was then
  exercised separately on a planted example that was removed afterwards: a
  compile failure (exit 4, diagnostic quoted), a run failure (a missing `assoc`
  key, exit 1, `runtime error` line quoted), and a timeout (infinite recursion,
  tail-call optimised into a loop, so the 60s arm fired rather than the stack
  overflow arm). `describe_exit` was checked directly for the crash statuses it
  names, which no run produced.
- Every one of the eight examples was also run by hand from a shell rather than
  only through the checker, and every printed number checked against its
  reference: Machin's formula reaches six digits in 6 iterations against
  2,000,000 for `4 arctan(1)`; `abs(complex(3, 4))` is 5; the normalisation in
  `07` sends -8 to exactly -1; `08`'s eight readings sum to 170.25, giving a
  mean of 21.28125 and a population standard deviation of 0.905171.
- `python tests/examples/check_examples.py` with no `--build` and both trees
  present refuses to guess and names both, inherited from `bucle_locator`.
- `python tests/docs/validate_agent_docs.py` OK;
  `python tests/docs/generate_phase_index.py` regenerated; `git diff --check`
  clean.
- No language harness run and no compiler build: the phase adds no C++ and
  changes no canonical input, so there is nothing for either to answer.

## Remaining risk

**The checker is not wired into any aggregate entry point.** It is a standalone
script a person must remember to run, like `check_direct_providers.py` beside
it, so the corpus can still rot between releases - just no longer silently, and
no longer without a command that says so. Attaching it to whatever runs before a
release belongs with that decision rather than with this phase.

**`physics/02` is re-specified but not written.** `7-6` owns it, and the
specification now describes a program that runs; if writing it shows that the
dimension check cannot be made visible from the passing side, that is a finding
for `7-6` and not a reason to restore a failing example.

**One defect is left open deliberately** - the forward-call miscompilation
above, now `BUCLE/CALLBIND-1`. Every example here declares its helpers before
their callers, so the corpus does not depend on it being fixed, but a reader who
writes the natural shape will meet it. `08_modules/stats.bu` carries a header
note saying so, which is the one place in the tree that documents the defect to
an outside reader - and which `BUCLE/CALLBIND-1` must rewrite, since the
sentence stops being true when it lands.

Deviation from the specification: the `expect_error` marker it mandated is not
implemented, on instruction, and `04_compute_pi_nmax` was retired although the
specification named only three retirements. Both are recorded above.
