<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-5 - interpreter, and a named type that costs a loop its hoisting

**Commit:** `65ff554d` (2026-10-13)

The fifth phase of `benchmarks/cross_language/`. It adds `interpreter`, a
stack-machine bytecode interpreter whose dispatch is a `match` over an `enum`,
records it on the reference machine, and publishes its page through
`DOCS/WEB-3`'s pipeline. The probe answered its question - the `match` is a
jump table - and found a lowering defect that costs the loop about 45%, which
the lane keeps; the phase measured its cost and reach and specified
`BUCHAR/6-10` to fix it. No compiler source, no canonical
language input, no generated product, no change to the driver or the content
generator. The specification sits beside this log as
`buchar-benchmark-5.spec.md`.

## The probe

On the Dev tree built at `8bfcfede`, whose compiler sources `b6a71a7a` did not
change:

- **No `int` to `enum` conversion exists.** `json_hooks.cpp` states that
  `ord`, `pred` and `succ` are the whole surface. The bytecode is therefore an
  array of enumerators, `dynarray[opcode, 1]`, beside an array of integer
  operands, in every lane; a `dynarray` of an enum and its bracket literal are
  accepted.
- **A `match` over every enumerator with no `else` is accepted** and lowers,
  through core `impl_lower_case`'s chain of `icmp eq`, to one `switch i64` over
  0-10 in the `-O 2` IR. A `match` on `int` literals produces the identical
  `switch`.
- **It is a jump table.** BUCHAR's `execute` and clang's `switch` disassemble
  to the same dispatch: `cmp $0xa; ja`, then one `jmpq *` through a table of
  32-bit offsets.

The probe's `int` and `enum` versions of the same program then differed by
1.5x, the `enum` one slower, with identical `switch`es. Its IR had 19 `mul` and
15 `select` against 1 and 1: every `dynarray` access in the loop - the `int`
stack and variables too - went through `buchar_dynarray_addr1`, with a stride
read from the header and a two-sided bounds check, where the `int` version's
went through `buchar_dynarray_at1`, `shl 3` and one unsigned comparison
against the constant 16. Bisected with minimal loops: only a declaration with
a named type - `let op: Op = code[pc];`, `var op: Op = ...`, even
`let op: Op = PUSH;` - turns 6-3's hoisting off; `let op := code[pc];`, `ord`,
`==` and `match` on the element do not, and a record or an alias type spelled
the same way does. The grammar parses a named type as a bare dimension
expression, so the spelling is a `DimNameASTNode`, which `LoopHeaderScan`
neither lists as inert nor skips as a `*TypeASTNode`, and the scan calls the
loop unstable.

## The gate

`DG-BENCHMARK-5-A`, resolved by the maintainer as recommended: the C++ lane is
the oracle, held to the published sums of the primes below 10^4, 10^5 and 10^6
(OEIS A046731), with no reference row. The specification predated
`DG-BENCHMARK-3-A` and named a reference row that was the same sum in plain
Python, not a library. The reasoning is in
`docs/languages/buchar/design_visions_and_plans.md`, *Cross-language
benchmarks*.

## `interpreter`

Eleven opcodes, a stack of 16 and 8 variables; 37 instructions sum the primes
below `n` by trial division: 2.1 x 10^6 instructions executed at 10 000,
4.7 x 10^7 at 100 000, 1.16 x 10^9 at 1 000 000. The lanes keep their natural
forms: BUCHAR's style-contract names and the annotated `let op: opcode`, which
hits the defect; C++'s `enum class`, `switch` and unchecked `std::vector`
indexing; Python's `enum.Enum` and `match`. Two BUCHAR details route around a
refusal, each said in the source or the README: the function is `execute`
because `run` is a builtin, and it ends with an unreachable `return` because
the every-path-returns check does not know that `while true` with no `break`
never ends.

Recorded at 10 000, 100 000 and 1 000 000 on the i5-8350U: every lane equal to
the C++ oracle, the oracle to the published sums. BUCHAR 1.7-2.1x C++, Python
155-195x. At 1 000 000, smallest of three, two rounds: C++ 2.27-2.35 s; C++
with libc++ hardening, which bounds-checks every index, 2.92-3.20 s; BUCHAR with
`let op := code[pc];` 3.03-3.15 s; BUCHAR as written 4.45-4.55 s. So the gap is
bounds checks, which are BUCHAR's contract, and the defect.

## The defect, measured for `BUCHAR/6-10`

Beyond `interpreter`: a `for` kernel over a `dynarray` with one loop-local
declaration, smallest of 20 000 calls at an L2-resident 16 384 elements, runs
3.1-3.3 us with a `float` or inferred type and 16.3-23.0 us (4.9-7.0x) with an
alias, enum, record or quantity type, which leave it with no hoisted access and
no vector operation; at 10^6 elements, memory-bound, the cost is 10-35%. A
named-type declaration before the loop instead of inside it keeps the hoisting
but drops 6-6's extent fact: 3.47 s against 3.26 s on the interpreter. Of 51
loops a scan finds in tracked code, compiling each file as written and with the
declarations inferred shows the defect changes two examples' IR,
`physics/04_projectile` and `physics/06_rc_circuit`, and no standard-library
loop, all of which 6-3 refuses for a call first. The fix - `Dim*ASTNode` skipped
as a type spelling - is specified with tests and validation in
`docs/references/phases/buchar-6-10.md`.

## What interpreting costs

What interpreting costs over the same trial division written directly: 11-13x
in C++, 46x in Python. The direct C++ program reported 0 seconds until its
input and result were pinned with empty `asm` barriers; clang had moved the
whole pure computation out of the timed bracket.

## Files changed

- `benchmarks/cross_language/interpreter/` - `interpreter.bu`,
  `interpreter.cpp`, `interpreter.py`, `run.py`, `README.md`,
  `results/i5-8350u.json`, and `content/` (two tables, two figures), new.
- `benchmarks/cross_language/README.md` - the benchmark and its command.
- `docs/languages/buchar/authoring/benchmarks/cross_language/07_interpreter_master.md`,
  new, and `00_method_master.md` - the table row; the generated
  `interpreter.md`, new, and `method.md`.
- `docs/languages/buchar/design_visions_and_plans.md` - `DG-BENCHMARK-5-A`.
- `tests/docs/shipped_docs.py` - the page; `tests/docs/render_html_docs.py` -
  the set's summary names dispatch; `tests/packaging/image_baseline.txt` - four
  paths.
- `docs/references/development/python_tooling_reference.md` - a row for
  `interpreter/run.py`.
- `docs/references/phases/buchar-benchmark.md` - status, two constraints, the
  delivered table and the recommendation; the `interpreter` entry moved to
  `docs/references/development/logs/buchar-benchmark-5.spec.md`.
- `docs/todo.md` - the campaign entry lists the three that remain, and
  `BUCHAR/6-10` is queued for the hoisting defect.
- `docs/references/phases/buchar-6-10.md` - its specification, with the
  measurements below, new.
- `docs/references/development/logs/buchar-benchmark-4.md` - its Commit line,
  `pending` to `b6a71a7a`, by `sync_log_metadata.py`.
- `docs/references/development/logs/buchar-benchmark-5.md` - this log.

## Generated files regenerated

`benchmarks/cross_language/interpreter/content/` by `generate_content.py`; the
two pages by `render_snippet_docs.py`; `out/docs/phase_index.md` and
`out/docs/html`, untracked.

## Validated

- `interpreter/run.py --build dev --record i5-8350u` at 10 000, 100 000 and
  1 000 000: the oracle equal to the published sums, every lane equal to the
  oracle, exit 0. `oracle_is_published` refuses a sum off by one.
- `--build stable` at 10 000 and 100 000: agreeing, exit 0, BUCHAR 2.1-2.3x.
- `interpreter.cpp` under `-Wall -Wextra`: no warning.
- `generate_content.py --check`: eight benchmarks current, the others'
  `content/` unchanged.
- `render_snippet_docs.py`, `--check` and `--self-test`;
  `test_render_snippet_docs.py`; `render_html_docs.py --self-test` (35
  assertions) and `--check` (182 pages); `shipped_docs.py`,
  `scan_doc_constructs.py`, `check_doc_closure.py`, `check_shipped_commands.py`,
  `check_license_headers.py`: pass.
- `check_rendered_image.py --stage` after a fresh render: 81 pages, every
  reference resolves.
- `web_export.py --build dev` into `local/tmp/benchmark5/web-export/`: 791
  files. `check_release_current.py`: the export matches its manifest, 19
  exported figures equal their content, and a one-byte edit to
  `interpreter/ratio.svg` is caught; the record and release checks fail as in
  `BENCHMARK-4`, for a dirty tree and no release.
- Headless Edge screenshots of the page at 1280 px, light and dark, under
  `local/tmp/benchmark5/shots/`: both figures legible.
- `sync_log_metadata.py`, `validate_agent_docs.py`, `generate_phase_index.py`,
  `git diff --check`.

No harness run is owed: no compiler, generator or language input changed.

## Remaining risk

- The ratio moved between 1.7x and 2.4x across runs at the same size; the
  record's 1.7-2.1x is one run, as every record is.
- The reach count is a counterfactual over tracked code, not a fixed
  compiler's output: three examples could not be rewritten to the inferred
  form without changing meaning, so whether the defect touches them is
  unknown until `BUCHAR/6-10` lands.
- The variant timings and the direct programs are from the probe, not from a
  record, so they are in the README and this log, not on the page; the direct
  programs and the probe sources are untracked under `local/playground/`.
