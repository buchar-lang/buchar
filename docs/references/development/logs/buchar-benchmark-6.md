<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-6 - matmul and lu, and three costs the loops do not show

**Commit:** `06afaa0d` (2026-10-13)

The sixth phase of `benchmarks/cross_language/`. It adds `matmul`, the dense
product as an `i-k-j` triple loop with a second BUCHAR lane that writes
`a * b`, and `lu`, elimination without pivoting, records both on the reference
machine, and publishes their pages through `DOCS/WEB-3`'s pipeline. The
specification asked why the loop's ranking against C++ inverts between
`n = 300` and 1000; the answer is noise at 1000 and three effects outside code
generation at the smaller sizes, each measured and queued as a phase. No
compiler source, no canonical language input, no generated product, no change
to the driver or the content generator. The specification sits beside this
log as `buchar-benchmark-6.spec.md`.

## The gates

`DG-BENCHMARK-6-A` and `-6-B`, resolved by the maintainer as recommended: NumPy's
rank-1 updates are `lu`'s reference, bit-identical to the loops, and the two
benchmarks are two directories delivered in one phase. The reasoning is in
`docs/languages/buchar/design_visions_and_plans.md`, *Cross-language
benchmarks*.

## `matmul` and `lu`

Both on the Dev tree at `b2401d56`, whose compiler sources `8bfcfede` did not
change. The lanes keep their natural forms: `matrix[float, n, n]` in BUCHAR, a
flat `std::vector<double>` in C++, lists of lists in Python; `C` allocated in
the call in every `matmul` lane, as the runtime's product allocates its
result; `factors = a;` then a `ref` or reference parameter in `lu`. Every lane
equals NumPy's checksum exactly at every size, as the specification predicted.
The `lu` reference writes each outer product into one buffer through
`numpy.outer`'s `out`, 1.3-1.4x faster than a new array per step at 300 and
1000; `a @ b` keeps OpenBLAS's default eight threads, which a NumPy user gets.

Recorded at 100, 300 and 1000 on the i5-8350U: `matmul` BUCHAR 1.25x, 1.27x and
0.94x C++, the operator lane 0.98x, 1.26x and 0.94x; `lu` BUCHAR 1.77x, 1.11x and
0.98x; Python 315-515x.

## The inversion, from the IR

The three compiled `matmul` inner loops - BUCHAR's, the runtime's
`buchar_linalg_matmul_f64` fragment and clang's - are the same machine code:
four `<4 x double>` multiplies and adds, 16 elements an iteration, one runtime
overlap check, a 4-wide epilogue. So the gaps are not code generation.

- **`n = 1000` is memory-bound.** `B` is 8 MB against a 6 MB L3; every
  variant of every lane fell in one band, 0.42-0.62 s at three trials and
  0.43-0.48 s at eight. The probe's inversion was this noise.
- **Alignment, about 15% at `n = 300`.** A rank-2 `dynarray` stores its
  elements inline at `round16(40 + 16) = 64` bytes past a 16-byte ARC header,
  80 bytes into its `calloc` block, which Windows returns 32-byte aligned for
  blocks this large; the data is always 16 bytes past a 32-byte boundary.
  Smallest of 50 at 300: C++ with its data at offset 0 or 32, 4.25-4.32 ms; at
  8 or 16, 4.95-5.05 ms; the operator lane 4.94-5.01 ms.
- **Placement, 8% at `n = 300` and 25% at `n = 100`, loop lane only.** The
  recorded binary's back-edge `cmp`/`jne` spans `0x...15e-0x...162`, across a
  32-byte boundary, which the JCC-erratum microcode penalises on this CPU.
  clang codegen-only (`-Xclang -disable-llvm-optzns`) of the lane's own
  optimised IR gave the identical 858 instructions 16 bytes later, at 5.05-5.27
  ms and 0.172-0.175 ms - C++'s speed.

`lu` differs. Its alignment costs nothing - each step starts at a new column -
and its row update keeps the bounds check on `j` as a second exit, so the
vector body covers the trip count both exits allow and leaves 1-16 checked
elements per row to a scalar loop, with no 4-wide epilogue. IRCE constrained
none of `factor_inplace`'s loops (no `loop_constrainer` clone; `multiply` has
seven). Minimal probes under `local/playground/buchar/bench6/irce/`: `for k:
for j in range(k + 1, n)` is never split; `range(n)`, or `range(k + 1, n)` with
`k` a parameter, is. C++ written with BUCHAR's trapping checks reproduces the
loop and its time: 11, 14 and 15 us at `n = 50` for C++, checked C++ and
BUCHAR; 536, 570 and 575 us at 200.

At `n = 100` `lu` has one more cost: `factors = a;` allocates a new store and
frees the old. At `n = 100` each trial takes 20 page faults -
`GetProcessMemoryInfo` over 10 and 1010 trials: 1242 and 20243 at `n = 100`,
1052 and 1050 at 80, 1076 and 1076 at 104 - and the copy 45 us instead of 4;
a timing sweep puts the slow band at `n = 88` to 101.
C++ written to allocate a new copy per trial took the same faults. With the
copy outside the bracket BUCHAR's factorisation equals the checked C++'s at
every size. `matmul`'s lanes all take the 20 faults at `n = 100`, since every
lane allocates `C` per call.

## Phases queued

- `BUCHAR/6-11` - align a `dynarray`'s inline store for 32-byte access
  (`DG-6-11-A`).
- `BUCHAR/6-12` - an assignment between arrays of one shape copies into a
  uniquely owned target (`DG-6-12-A`).
- `BUCLE/OPT-5` - IRCE keeps the checks of a loop whose start is an enclosing
  loop's variable.

## Files changed

- `benchmarks/cross_language/matmul/` - `matmul.bu`, `matmul_operator.bu`,
  `matmul.cpp`, `matmul.py`, `matmul_reference.py`, `run.py`, `README.md`,
  `results/i5-8350u.json`, and `content/` (two tables, two figures), new.
- `benchmarks/cross_language/lu/` - `lu.bu`, `lu.cpp`, `lu.py`,
  `lu_reference.py`, `run.py`, `README.md`, `results/i5-8350u.json`, and
  `content/`, new.
- `benchmarks/cross_language/README.md` - the two benchmarks and commands.
- `docs/languages/buchar/authoring/benchmarks/cross_language/08_matmul_master.md`
  and `09_lu_master.md`, new, and `00_method_master.md` - two table rows; the
  generated `matmul.md` and `lu.md`, new, and `method.md`.
- `docs/languages/buchar/design_visions_and_plans.md` - `DG-BENCHMARK-6-A`
  and `-6-B`.
- `tests/docs/shipped_docs.py` - two pages; `tests/docs/render_html_docs.py` -
  the set's summary names dense linear algebra;
  `tests/packaging/image_baseline.txt` - eight paths.
- `docs/references/development/python_tooling_reference.md` - two rows.
- `docs/references/phases/buchar-benchmark.md` - status, five constraints, the
  delivered table, the specified intro and the recommendation; the entry moved
  to `docs/references/development/logs/buchar-benchmark-6.spec.md`, new.
- `docs/todo.md` - the campaign entry lists the two that remain;
  `BUCHAR/6-11`, `BUCHAR/6-12` and `BUCLE/OPT-5` queued, two gate rows.
- `docs/references/development/logs/buchar-benchmark-5.md` - its Commit line,
  `pending` to `b2401d56`, by `sync_log_metadata.py`.
- `docs/references/development/logs/buchar-benchmark-6.md` - this log.

## Generated files regenerated

`benchmarks/cross_language/{matmul,lu}/content/` by `generate_content.py`
(every other benchmark's unchanged); the three pages by
`render_snippet_docs.py`; `out/docs/phase_index.md` and `out/docs/html`,
untracked.

## Validated

- `matmul/run.py` and `lu/run.py --build dev --record i5-8350u` at 100, 300
  and 1000: every lane equal to NumPy, exit 0.
- `--build stable --sizes 100,300`: agreeing, exit 0.
- `matmul.cpp` and `lu.cpp` under `-Wall -Wextra`: no warning.
- `generate_content.py --check`; `render_snippet_docs.py`, `--check` and
  `--self-test`; `test_render_snippet_docs.py` (4 tests);
  `render_html_docs.py --self-test` (35 assertions), a render (194 files) and
  `--check` (190 pages); `shipped_docs.py` (79 pages), `scan_doc_constructs.py`,
  `check_doc_closure.py`, `check_shipped_commands.py`,
  `check_license_headers.py`: pass.
- `check_rendered_image.py --stage` after the fresh render: 83 pages, every
  reference resolves.
- `web_export.py --build dev` into `local/tmp/benchmark6/web-export/`: 799
  files. `check_release_current.py`: the export matches its manifest, 23
  exported figures equal their content, and a one-byte edit to
  `matmul/ratio.svg` is caught by both checks; the record, release and
  editor-download checks fail as in `BENCHMARK-5`, for a dirty tree and no
  release.
- Headless Edge screenshots of both pages at 1280 px, light and dark, under
  `local/tmp/benchmark6/shots/`: tables and figures legible.
- `sync_log_metadata.py`, `validate_agent_docs.py`, `generate_phase_index.py`,
  `git diff --check`.

No harness run is owed: no compiler, generator or language input changed.

## Remaining risk

- The recorded ratios at `n = 100` and 300 carry the placement and the heap's
  alignment of that run's blocks; `matmul`'s loop lane moved between 1.06x and
  1.27x at 300 across runs. The page explains them; a re-record after
  `BUCHAR/6-11` will not remove the placement term.
- The JCC-erratum mechanism is inferred - identical code 16 bytes apart, a
  branch across a 32-byte boundary - not read from a performance counter.
- The heap's decommit of 60-82 KB blocks is inferred from page-fault counts and
  is Windows' policy; its edges, `n = 88` to 101, were found by sweep, not by
  documentation.
- `BUCLE/OPT-5`'s cause is unknown: the probes locate the shape, not which IRCE
  precondition fails.
- Probe timings are in the READMEs and this log, not on the pages; the probe
  sources are untracked under `local/playground/buchar/bench6/`.
