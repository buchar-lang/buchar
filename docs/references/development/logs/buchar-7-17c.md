<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-17C - one second for the checker, `--wait` for a person

**Commit:** `6bb501ae` (2026-09-26)

`examples/buchar/pde/11_fdm_evolution_served` waited ten seconds for a first
request on every run, attended or not. It now waits one, takes `--wait` to
raise that to thirty, and says so on the console when it is running without the
flag. Unattended wall time falls from 10.08 s to 1.08 s, which is what
`tests/examples/check_examples.py` pays on every invocation.

## One number, two readers

The ten seconds were never a measurement. They were the author's guess at how
long a person needs to read a URL off a console and get it into a browser -
and that guess is charged, in full, to a checker that has no browser anywhere
on the machine and will never send the request the wait exists for.

So the number is split rather than tuned. The default is the shortest wait a
request can plausibly win, which serves a reader whose tab is already open and
who only has to paste; `--wait` is the flag a person passes when they mean to
start a browser cold. The option changes how long the program is prepared to
wait and nothing else - the pacing and the held last frame are still switched
on by the ARRIVAL of a request, wherever in the run it turns up, so a watched
run behaves identically either way. That is what makes the split safe: the flag
makes room for a request, it does not assert one.

## What the example gained, structurally

`argc()` and `argv(i)` were already the corpus's argument idiom - examples 1
through 9 read a config path and an output path through them - and example 11
took no positional arguments, so the whole option surface was free.

**One fact, derived once.** The loop sets a `patient` bool and `watch_seconds`
is computed from it afterwards, rather than each option writing the seconds
directly. Two variables holding one fact is how an option and its consequence
drift apart, and the hint printed later needs the fact rather than the number:
`if not patient` says what it means, where a float comparison against
`brief_seconds` would only look like it did.

**An unrecognised argument is named, not ignored.** Silence would hand an
operator who typed `--waitt` the unattended run with no way to tell it apart
from the one they asked for. It is reported and the run continues rather than
failing, for two reasons that agree: `check_examples.py` asserts a zero exit
status, and the corpus has no negative examples by decision (DG-EX-C), so an
example that exits non-zero on a typo is indistinguishable from a broken one.
The report is printed before the banner, because an invocation mistake belongs
at the top of the output rather than buried in it.

## `--launch-browser` was asked for and is not here

The session's request was for two flags. The second cannot be written in an
example, and the reason is worth recording where the next reader of this file
will find it.

BUCHAR has no way to start a process. Core does - `BUCLE/SYSTEM` shipped
`bucle_proc_run` and six siblings in
`src/compiler/backend/runtime/fragments/bucle_proc_rt.c` - but that phase
deliberately shipped a fragment no language can call, exactly as
`BUCLE/DYNLOAD-1` and `BUCLE/NETWORKING` did. Nothing in `languages/buchar/`
references a `bucle_proc_*` symbol, and `buchar_abi.json` carries no `proc`
domain, so the mechanism is unreachable from BUCHAR source by construction
rather than by oversight.

The maintainer took the gate on the alternatives - land a minimal `run` surface
first, or fake it with a URL file and a companion launcher script - and chose
to ship `--wait` alone and schedule the surface properly. It is now
`BUCHAR/1-43`, specified in `docs/references/phases/buchar-1-43.md`.

One constraint found here and carried there: `bucle_proc_run` does no PATH
search and takes no shell line (DG-SYS-D), so opening a URL means spawning
`cmd.exe` with four arguments. A surface with a bare path and no argument
vector would not answer this use, which is the smallest concrete evidence the
repository has that `args: list[string]` is load-bearing rather than
convenient.

## `examples/README.md` pinned the number

It said "Run unattended it waits ten seconds for one". An example's trailing
`# Output:` comment is the thing a reader trusts without running anything, and
the corpus README is the other - both are now correct, and both state the flag.

**Files changed**

* `examples/buchar/pde/11_fdm_evolution_served/main.bu` - the `argc`/`argv`
  loop, `brief_seconds` and `patient_seconds` in place of `watch_seconds`, the
  conditional hint, and the header and `# Output:` prose that described the old
  wait.
* `examples/README.md` - the "waits ten seconds" sentence, and a paragraph on
  what the flag does and does not change.
* `docs/references/phases/buchar-1-43.md` - new; the surface specification the
  declined half of this session's request needed.
* `docs/todo.md` - the `1-43` queue entry, and the sequencing paragraph that
  said the surface "is specified nowhere" now that it is.

**Generated files regenerated**

None. No canonical grammar, AST, semantic or lowering input was touched, and no
emitter or template. This phase is BUCHAR example source and prose, so nothing
below a canonical authority is derived from it.

**Validated** (Dev tree, `bucle.exe` of 2026-09-25 22:39)

* No options - 1.076 s wall, exit 0, `waiting up to 1 s` and the hint. Against
  10.08 s before the change.
* `--wait` - 30.102 s wall, exit 0, `waiting up to 30 s`, hint suppressed.
* `--waitt` - exit 0, `ignoring unknown option: --waitt`, then the brief wait.
  A typo cannot silently buy the long one.
* `--launch-browser --wait` - exit 0, names the unknown argument and still
  honours `--wait`.
* `--heaptrc`, plain and typo paths - `allocs=357133 frees=357133 live=0` and
  `352848/352848/0`. The `argv` strings leak nothing.
* `python tests/examples/check_examples.py --build dev --filter 11_fdm_evolution_served` - ok, 13.6 s for the whole compile-and-run.
* `python tests/examples/check_examples.py --build dev` - **all 55 passed**,
  and the tracked `results/` trees came back byte-identical.
* `python tests/docs/check_doc_closure.py`, `check_license_headers.py`,
  `validate_agent_docs.py` - all OK.
* Worktree after the full run carried only the intended files; `git diff
  --check` clean, both edited files still pure ASCII and LF.

**Remaining risk**

* The attended path was not driven from a real browser in this session.
  `--wait` was verified as a bounded 30.1 s wait that expires and exits 0; the
  pacing and the hold behind it are `7-17B`'s and are untouched, because
  `--wait` feeds only the existing `await_viewer` deadline.
* One second is a judgement, not a measurement. It is enough for a request
  already in flight or a tab that only needs a paste, and not enough to start a
  browser cold - which is what the flag and the printed hint exist for. No
  attempt was made to find the smallest wait that still works, because the
  answer would be a property of the machine rather than of the example.
* An unknown option is reported and the run continues. If a mistyped
  invocation should be fatal instead, that is a one-line change and a decision
  about the corpus rather than about this example.
* `--launch-browser` is not implemented; see above and `BUCHAR/1-43`.
