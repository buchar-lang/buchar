<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-13 - a case-scoped working directory for the compiler

**Commit:** `851da452` (2026-09-21)

Running the BUCHAR compile suite left `force.buex` and `energy.buex` in the
worktree root, every time. `tests/buchar/cases/compile/guide_ai_143` names them
bare - `@snapshot[file="force.buex"]`, `@save[file="energy.buex"]` - and the
Symbolic VM resolves a relative `file=` against the compiler's working
directory, which its own diagnostic states and which the rest of the corpus
depends on: `t485`, `t492` and `t493` all name repository-root-relative fixture
paths. The harness compiles every case from `ROOT`, so those two writes landed
in the root. Neither file is ignored, so every suite run dirtied the tree.

**The containment the harness already had could not reach this case.**
`local/tmp/buchar_save_sink` is wiped per case and marks its users `exclusive`,
but `discover_cases` finds them by looking for that literal string in the
source. `guide_ai_143` is the one case in the corpus that writes and cannot
name it: its `@load` line is rendered into `language_ai_guide.md`, and LA7
gives that reader no repository against which `local/tmp/...` means anything.
So the containment moved from the path to the directory the path resolves
against, and the case keeps the bare name the guide needs.

**The marker is opt-in and per mode.** A case carrying `compile_cwd` gets
`local/tmp/unified_harness/buchar/compile/cwd/<mode>/<case>/`, made fresh, and
the compiler runs there. Per mode because parity compiles the same source
twice; one directory would have had the two runs racing over one set of names.
Under `--execution jit` one process compiles and runs, so the marker moves
both, and the `out/test` container BUCHAR/1-18A established is created wherever
that lands. This is 1-18A's run-time write container, one phase earlier in the
pipeline.

**Two lanes refuse the marker rather than half-honouring it.** The heap-balance
and allocation-fault lanes compile again through `heap.probe` and `fault.sweep`,
which are language-neutral and compile from `ROOT`; `fault.sweep` reaches its
directories through a fixed four-tuple that every language adapter builds, so
giving those two a compiler directory is not a change to the BUCHAR adapter. A
marker holding in three lanes of four would be found again by exactly the
symptom it exists to prevent, so `run_case` refuses the combination and names
what to implement on the day a case needs both. The deep lane took the
parameter instead, because `deep.collect` needed only a defaulted `cwd`.

**The dynamic lane then exposed a compiler defect, and it is the larger half of
this phase.** `resolve_manifest_link` probed `fs::exists(link)` against the
current directory first and otherwise joined the link onto the manifest's own
directory. Every manifest wrote `sem.main` and its siblings
repository-root-relative, so the probe was the only arm that ever worked, and
it worked only because every caller had always run from the root. From anywhere
else the fallback produced
`.../languages/buchar/languages/buchar/sem/buchar_sem.json`.

The manifests already disagreed with themselves about this:
`ownership.resources` lists the very same files manifest-relative -
`sem/buchar_sem.json` - while `sem.main` spelled the same file with a
`languages/buchar/` prefix. DG-HARN-13-B resolved in favour of the
`ownership.resources` spelling: the eleven input links in each of the three
manifests are now relative to the manifest that names them, and resolution no
longer consults the working directory at all. Output roots are untouched and
stay relative to the invocation root - `outRoot`, `submit.sourceRoot`,
`bootstrap.root` - because they name where a run puts things rather than what a
language is made of.

**One consumer of those links failed silently, which is why the first Dev build
caught it and nothing else would have.** `emit_init_wiring` reads `lower.main`
straight out of the manifest and degrades to a stub when `load_json_file`
returns false, so a mis-resolved link produced a lowering registry with no
wiring in it and a zero exit status; the link error surfaced four minutes later
as `undefined symbol: registerBucharLoweringExtensions` at the Dev link step.
Three emitters read these links that way. Rather than fix three call sites and
leave the fourth for the next author, `gen_command` now resolves every input
link once, in the loaded manifest object, before any emitter sees it - no
manifest link reaches generated output, so making them absolute is invisible
downstream. The silent-stub degradation itself is untouched and still silent.

**A second case was littering from the other end, and the phase's own JIT
validation is what found it.** `t1098_char_bud_roundtrip` writes
`char_array.bud` and `char_record.bud` at RUN time, named bare. Under
`--emit exe` the program runs in its own output directory and they are
contained; under `--execution jit` the program runs from `ROOT` by 1-18A's
deliberate choice, so they landed in the worktree root - the same symptom as
the `.buex` pair, one lane and one phase away, arriving with BUCHAR/1-38. It
needed no marker: the case is not rendered into the guide, so it simply names
`out/test/...`, the container 1-18A creates for exactly this. Four other cases
matched the same search and none of them writes - `guide_ai_169`, `171`, `179`
and `187` are all `expect_error` and stop before running, which is why only
this one appeared.

**Files changed**

* `tests/buchar/cases/compile/guide_ai_143/compile_cwd` (new) - the marker.
* `tests/buchar/cases/compile/t1098_char_bud_roundtrip/main.bu` - four bare
  `.bud` paths moved into `out/test/`.
* `tests/harness/bucle_harness/languages/buchar.py` - `COMPILE_CWD_MARKER`,
  the per-mode scratch directory, the compile and JIT lanes, and the
  heap/fault refusal.
* `tests/harness/bucle_harness/deep.py` - a defaulted `cwd` on `collect`.
* `src/cli/cmd/compile_engine.cpp` - `resolve_manifest_link` resolves against
  the manifest and nothing else.
* `src/tools/bucle/commands/gen_command.cpp` - `normalize_manifest_links`.
* `languages/{buchar,pascalli,bubas}/manifest.json` - eleven input links each,
  made manifest-relative.
* `docs/todo.md` - entry added at open, removed here.

**Generated files regenerated**

* `bucle gen --language buchar|pascalli|bubas`, then
  `bucle submit --language <lang> --what all`: 66, 76 and 47 records promoted,
  all byte-identical - no generated product changed.
* `python tests/docs/generate_phase_index.py`.

**Validated**

* Stable and Dev builds, both clean, no warnings.
* BUCHAR compile parity on Dev: 1175 passed, 0 failed. BUCHAR frontend parity
  190, PASCALLI compile 109, PASCALLI frontend 36, BUBAS compile 19, BUBAS
  frontend 16 - all 0 failed.
* Stable hardcoded: BUCHAR compile 1175, BUCHAR frontend 190, PASCALLI compile
  109, BUBAS compile 19 - all 0 failed.
* BUCHAR compile parity under `--execution jit`: 1165 passed, 0 failed, 10
  skipped - the lane whose working directory this phase changed.
* Generation idempotence, all three languages: the regenerated tree matches the
  stable tree byte for byte, which is the evidence that the manifest and
  generator changes altered where input is read from and nothing else.
* `tests/examples/check_examples.py --build stable`: 52 of 52.
* The marker's refusal exercised directly against a temporary case carrying
  `compile_cwd` with each of `expect_heap_balance` and `expect_alloc_fault`:
  both fail with the naming diagnostic and attempt no compile.
* The reported reproducer, end to end: `test.py diagnose --build stable
  --show-progress` (all seven suites PASS) followed by `check_examples.py
  --build stable`, after which the worktree carries no `.buex` and no
  unintended file. Both `.buex` files are present under the case's scratch
  directory, one pair per mode.
* `python tests/docs/validate_agent_docs.py` and `git diff --check`.

**Remaining risk**

* **Every BUCHAR `expected.sem.txt` is stale, and none of it is this phase's.**
  All fifteen BUCHAR cases carrying deep goldens fail `--deep` on
  `expected.sem.txt`, in both modes. The drift is one thing: BUCHAR/1-38 added
  `char` to the builtin type table at `t16`, so the file gained one row and
  every type id from the old `t16` up shifted by one. Verified mechanically -
  renumbering each golden and inserting the `char` row reproduces the current
  output byte for byte in all thirty case-mode pairs, so nothing else has
  drifted. `expected.bir` and `expected.ll` match exactly everywhere, which is
  what matters most: the claims these cases exist to pin - t583's six libm
  calls folding to two, t584's caller-provided destination ABI - are in those
  two goldens and are intact.

  PASCALLI's deep goldens are unaffected: Pascal has always had `char`, so
  theirs already carry the row.

  `--deep` is opt-in and no routine suite runs it, which is why 1-38 did not
  see this and nothing has reported it since. Re-recording is a fifteen-case
  golden change against BUCHAR and belongs to a BUCHAR phase; folding it in
  here would put an unrelated corpus change in a harness diff.
* **`gen` is not cwd-independent, only its input links are.**
  `validate_integration_contract` still builds `fs::path("languages") / lang`
  from the working directory, and the file-static `load_manifest` beside it -
  dead code, called from nowhere - does the same. Both are untouched. `bucle
  gen` is still a command to run from the repository root; what changed is that
  the links inside the manifest no longer depend on that being true.
* **The silent stub remains.** `emit_init_wiring` still answers a failed
  `load_json_file` with a wiring-free registry and a zero exit status. This
  phase removed the condition that triggered it rather than the degradation,
  and the next mis-resolved link will again surface as a link error in a build
  minutes later rather than as a generation error at its source.
* **The marker guarantees nothing about the heap and allocation-fault lanes.**
  It refuses to combine with them instead, so a case that genuinely needs a
  contained compile *and* an allocation sweep is not expressible. Reaching it
  means giving `heap.probe` a compile directory and widening `fault.sweep`'s
  four-tuple, which every language adapter builds.
* **Nothing detects the next one.** Two cases were found here by reading the
  corpus and by running the JIT lane and looking; neither the marker nor the
  `out/test` convention is enforced. A future case naming a bare path - at
  compile time without the marker, or at run time outside the container - will
  litter the worktree root exactly as these did, and the suite will pass while
  it does. A guard that fails a run which leaves a new file at the root would
  close the class rather than its two known members, and is the obvious
  successor to this phase.
