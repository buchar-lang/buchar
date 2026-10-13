<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-7 - dijkstra, and two costs a heap and a queue expose

**Commit:** `0bf42b59` (2026-10-13)

The seventh phase of `benchmarks/cross_language/`. It adds `dijkstra`, a
lazy-deletion Dijkstra over a hand-written binary heap in two
`dynarray[int, 1]` and a breadth-first search over a `list[int]` queue, on an
`n x n` grid with fasta-generator weights; records it on the reference
machine; and publishes its page through `DOCS/WEB-3`'s pipeline. The phase had
no gate: the reference is `heapq` and `collections.deque`, under
`DG-BENCHMARK-1-A` unchanged. No compiler source, no canonical language input,
no generated product, no change to the driver or the content generator. The
specification sits beside this log as `buchar-benchmark-7.spec.md`.

## `dijkstra`

On the Dev tree at `06afaa0d`, whose compiler sources are those of `8bfcfede`.
Every lane runs one program line for line: the heap's sifts move a hole, a
sift-down takes the left child on a tie, neighbours are relaxed right, down,
left, up, and every test that guards a subscript is nested, because BUCHAR's
`and` evaluates both operands and `c < n - 1 and depth[u + 1] == -1` would read
past the last node. The heap and its size go to `heap_push` and `heap_pop` by
`ref` in BUCHAR, by reference in C++, and as a returned size in Python. The
BUCHAR lane compiled as written. Every lane equals the reference's two sums at
every size, and the reference's depth sum equals `n^2 (n - 1)`, which
`run.py`'s `validate_reference` enforces. `heapq` variants - `u // n` for
`divmod`, module lookups for local bindings - stayed within 4%, noise, so the
reference keeps its plain form.

Recorded at 100, 500 and 2000 on the i5-8350U: BUCHAR 1.72x, 1.52x and 1.47x
C++, Python 32x and 41x, `heapq` 18-19x. At `n = 100` a trial is 1-2 ms and six
repeated runs put BUCHAR at 1.42-1.92x; the page says so.

## The gap, decomposed

Dijkstra is nine tenths of a trial. Timed alone, smallest of 30 trials at 300
and of 3 at 2000, three rounds each, ratio to C++:

| Variant | 300 | 2000 |
| --- | ---: | ---: |
| C++, the heap functions `noinline` | 1.03 | 1.02 |
| C++, every subscript checked (unsigned compare, trap) | 1.26 | 1.25 |
| C++, both | 1.32 | 1.29 |
| BUCHAR, the lane | 1.51 | 1.48 |
| BUCHAR's IR, user functions `internal`, rebuilt by clang | 1.37 | 1.33 |
| the same, heap functions `alwaysinline` | 1.34 | 1.32 |

- **Range checks, 25 points**: a heap's subscripts are data-dependent, so no
  counted-loop analysis reaches them. The guarantee's price.
- **Linkage, about 10%**: `bir_to_llvm.cpp` gives a program module's functions
  external linkage (only a unit's unexported ones are internal), so
  `heap_pop`, called once, is not inlined and `size` is reloaded through its
  `ref` on every sift step. Re-optimising the unmarked IR with clang changed
  nothing (0.896-0.917 s against 0.906-0.911 codegen-only); `--lto=full` gave
  0.757 s against 0.85, as the internal variant did; thin LTO about half.
  Specified as `BUCLE/OPT-6`, gate `DG-OPT-6-A`.
- **The rest, about 5%**: BUCHAR's two-sided signed check against the
  variant's one unsigned compare. `u // n` and `u % n` lower to `sdiv`/`srem`
  with one hoisted zero check, and cost nothing.

Breadth-first search over the `list`: 1.24-1.4x C++ from `n = 250` to 2000;
over a pre-sized `dynarray` queue, 0.73-1.0x. `append` stays an out-of-line
call of `buchar_list_append`, after which the loop reloads and re-checks
`depth`'s header; `alwaysinline` on it recovered a fifth (0.087 to 0.082 s at
2000, C++ 0.064), because its `memcpy` of a run-time size may write anywhere.
Specified as `BUCHAR/6-13`, gate `DG-6-13-A`.

## Delivered

- `benchmarks/cross_language/dijkstra/`: `dijkstra.py`, `.bu`, `.cpp`,
  `dijkstra_reference.py`, `run.py`, `README.md`, `results/i5-8350u.json`,
  `content/`.
- The page: `10_dijkstra_master.md`, rendered to
  `docs/languages/buchar/benchmarks/cross_language/dijkstra.md`.
- Registration: the method table, the directory README's table and commands,
  `shipped_docs.py`, four `image_baseline.txt` paths, a
  `python_tooling_reference.md` row, and "graph search" in
  `render_html_docs.py`'s set summary.
- Records: the campaign file's status, four constraints, delivered row and
  recommendation; the spec moved here; `docs/todo.md`'s campaign entry, and
  `BUCHAR/6-13` and `BUCLE/OPT-6` with their gates. `sync_log_metadata.py`
  set `BENCHMARK-6`'s log to `06afaa0d`.

## Validation

- `run.py --build dev --record i5-8350u` at 100, 500, 2000: every lane equal
  to `heapq`, exit 0.
- `--build stable --sizes 100,500`: agreeing, exit 0. Its BUCHAR ratio read
  1.92x at 500 under load; both trees emit identical IR for the lane.
- `dijkstra.cpp` under `-Wall -Wextra`: no warning.
- `generate_content.py --check` (other benchmarks' content byte-identical);
  `render_snippet_docs.py`, `--check`, `--self-test`;
  `test_render_snippet_docs.py`; `render_html_docs.py --self-test` (35
  assertions), a render (198 files) and `--check` (194 pages);
  `shipped_docs.py` (80 pages), `scan_doc_constructs.py`,
  `check_doc_closure.py`, `check_shipped_commands.py`,
  `check_license_headers.py`: pass.
- `check_rendered_image.py --stage` after the fresh render: 84 pages, every
  reference resolves.
- `web_export.py --build dev` into `local/tmp/benchmark7/web-export/`: 803
  files. `check_release_current.py`: the export matches its manifest, 25
  exported figures equal their content, and a one-byte edit to
  `dijkstra/ratio.svg` is caught by both; the record, release and
  editor-download checks fail as in `BENCHMARK-6`, for a dirty tree and no
  release.
- Headless Edge screenshots at 1280 px, light and dark, under
  `local/tmp/benchmark7/shots/`: tables and figures legible.
- `sync_log_metadata.py`, `validate_agent_docs.py`, `generate_phase_index.py`,
  `git diff --check`.

No harness run is owed: no compiler, generator or language input changed.

## Remaining risk

- The record's `n = 100` ratio is one draw from a 1.42-1.92x band.
- The linkage and append attributions come from editing the lane's own IR and
  rebuilding with clang, not from a fixed compiler; `BUCLE/OPT-6`'s side
  effects - JIT symbol lookup, profiler names, LLVM goldens - are unexamined.
- `BUCHAR/6-13`'s option (b) is unmeasured; the pre-sized `dynarray` queue is
  its bound, not its prediction.
- Each sift moves a hole rather than swapping, which the specification's
  "swaps" did not distinguish; every lane does the same.
- Probe sources are untracked under `local/playground/buchar/bench7/` and
  `local/tmp/benchmarks/dijkstra/probe/`.
