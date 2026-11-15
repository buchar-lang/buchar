<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Cross-language benchmarks

`benchmarks/buchar/` asks how fast BUCHAR does something. This directory asks
how fast BUCHAR runs a program that another language also runs: one algorithm,
written as the same program in BUCHAR, C++ and Python, timed on one machine.

| Benchmark | What it exercises in BUCHAR | Reference row |
| --- | --- | --- |
| [`chudnovsky/`](chudnovsky/README.md) | 64-bit integer arithmetic over `dynarray[int, ..]`, recursion, `ref` results - pi to 100 000 digits on a hand-written bignum | Python `int`, and BUCHAR's `bigint` |
| [`dijkstra/`](dijkstra/README.md) | a hand-written binary heap over `dynarray[int, ..]`, and a `list[int]` grown by `append` as a breadth-first queue | `heapq` |
| [`heat2d/`](heat2d/README.md) | floating-point loops over `dynarray[float, 2]`, and the run-time cost of units | NumPy |
| [`interpreter/`](interpreter/README.md) | a `match` over an `enum` of opcodes in a bytecode interpreter; `dynarray` indexing in its handlers | none - C++ is the oracle |
| [`knucleotide/`](knucleotide/README.md) | `assoc[string, int]`, string slicing, ARC strings | `collections.Counter` |
| [`lu/`](lu/README.md) | a triangular loop nest over `matrix[float, n, n]`: LU factorisation without pivoting | NumPy |
| [`mandelbrot/`](mandelbrot/README.md) | `complex` arithmetic in a hot loop, against C++ with and without the guards `std::complex` carries | NumPy |
| [`matmul/`](matmul/README.md) | a triple loop over `matrix[float, n, n]`, against BUCHAR's own `a * b` | NumPy |
| [`spectralnorm/`](spectralnorm/README.md) | floating-point arithmetic over `dynarray[float, ..]` behind a call per element | NumPy |
| [`symbolic_jacobian/`](symbolic_jacobian/README.md) | Newton's method over `array[float, 3, 3]` with a Jacobian that `@d` derives while compiling, against the same Jacobian written by hand | none - C++ is the oracle |
| [`nbody/`](nbody/README.md) | `record` fields through an `array` of records, `sqrt`, a loop that allocates nothing | none - C++ is the oracle |

```powershell
python benchmarks/cross_language/chudnovsky/run.py --build dev
python benchmarks/cross_language/dijkstra/run.py --build dev
python benchmarks/cross_language/heat2d/run.py --build dev
python benchmarks/cross_language/interpreter/run.py --build dev
python benchmarks/cross_language/knucleotide/run.py --build dev
python benchmarks/cross_language/lu/run.py --build dev
python benchmarks/cross_language/mandelbrot/run.py --build dev
python benchmarks/cross_language/matmul/run.py --build dev
python benchmarks/cross_language/spectralnorm/run.py --build dev
python benchmarks/cross_language/symbolic_jacobian/run.py --build dev
python benchmarks/cross_language/nbody/run.py --build dev
```

## The rules every benchmark keeps

They are stated once, for a reader outside this repository, on the generated
page [How the cross-language benchmarks are measured](../../docs/languages/buchar/benchmarks/cross_language/method.md),
whose master is
`docs/languages/buchar/authoring/benchmarks/cross_language/00_method_master.md`:
one program per lane, written as a programmer would write it; a reference row
that is a tuned library and is never ranked, or a C++ oracle where none exists;
the clock inside each program and the smallest of `--trials`; one LLVM for both
compiled lanes, with `-ffp-contract=off` for C++; and every answer checked. A
change to a rule is made there. A lane routes around a BUCHAR defect only when
the natural form would not compile or would compute the wrong answer, saying so
in its source; a defect that only costs time stays in, and is recorded in
`docs/todo.md`.

## Recorded results and their pages

A run's results are kept only as a record. `--record <machine>` writes
`<benchmark>/results/<machine>.json` - the results with the commit and whether
the tree was dirty, the BUCHAR tree and the C++ compiler with versions and
flags, Python's version and NumPy's where a reference needs it, the CPU, the
OS, the date, the trials and the sizes - and refuses a run in which a lane
failed or disagreed. The records are tracked, and they are the only source of
a published number. A record is made with `--trials 10`: on a processor whose
clock and cores vary under load, three trials leave a small size's ratio to
C++ moving by a tenth or more from one run to the next.

```powershell
python benchmarks/cross_language/heat2d/run.py --build stable --trials 10 --record <machine>
python benchmarks/generate_content.py           # draw content/ from the records
python tests/docs/render_snippet_docs.py        # render the pages
```

`benchmarks/generate_content.py` draws each benchmark's `content/` - the SVG
figures and the Markdown tables - from its record, byte for byte, and
`--check` refuses content that no longer matches. Each benchmark's page is
generated from a master under
`docs/languages/buchar/authoring/benchmarks/cross_language/`, and quotes that
content. One reference machine records every benchmark, again for each release
(DG-WEB-3-C); a benchmark holding two records is refused rather than drawn.

## The shared driver

`driver.py` holds what every `run.py` would otherwise repeat: the common
options, locating `bucle` and the tree's C++ compiler, building the BUCHAR and
C++ lanes, running a program with an optional stdin file, the sweep over sizes,
the table, the JSON and the record. A benchmark's `run.py` supplies its sizes, its lanes,
its reference - or the lane that is its oracle - its check, and where it
needs one, its input.

Every program follows one protocol: arguments `<size> <trials>`, a first line
`seconds <smallest trial>`, then whitespace-separated result tokens that the
benchmark's check compares with the reference's.

Options every `run.py` accepts:

| Option | Meaning |
| --- | --- |
| `--build dev\|stable` | the BUCHAR tree; required when both exist |
| `--trials N` | in-process repetitions, default 3; the smallest is reported |
| `-O N` | BUCHAR optimisation level, default 2 |
| `--cxx PATH` | the C++ compiler, when the tree's `CMakeCache.txt` cannot name it |
| `--timeout S` | seconds allowed to one program run, default 1800 |
| `--json PATH` | also write every result, with the C++ flags, to this file |
| `--record MACHINE` | keep the run and its provenance as the tracked record `results/MACHINE.json` |

Everything built or written goes under `local/tmp/benchmarks/<benchmark>/`.

## Adding a benchmark

A new directory holds the programs - one per lane, plus a reference - a
`run.py` built on `driver.py`, and a README in the shape of the existing ones:
what is measured, why the comparison is fair, how it is checked and what the
gap is made of. Its lanes name their sources, so a record can say which
program each lane ran. Once it has a record, it joins the pages with a master
beside the others and an entry in `tests/docs/shipped_docs.py`. The Python lane is the readable statement
of the algorithm; the other lanes follow it line for line.
