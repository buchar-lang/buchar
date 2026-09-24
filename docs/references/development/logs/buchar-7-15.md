<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-15 - a run you can step through

**Commit:** `4abfd584` (2026-09-25)

Added `io/plot/film.bu`: every frame of an evolving solve in one self-contained
page with play, pause and a slider. No compiler change; the phase is BUCHAR
library code, two compile cases, one guide case, one example, and the `io.plot`
reference page the distribution campaign was owed.

The serving half is deferred rather than built, and not for scheduling reasons.
See *What was found*.

## What was built

`io.plot.film` accumulates frames and writes the page. A film owns one
`plot_options` and one `film_options`; `film_plot` hands back a plot already
carrying the former, so a frame never restates it. `film_frame` records one and
answers whether the budget allowed it; `film_count`, `film_points` and
`film_dropped` report what happened; `film_write` produces the page.

`io.plot.listplot` gained the seam the film needs. `plot_display_list` was one
function emitting background, axes, clipped data, clipped epilog and legend in
that order; it is now `plot_underlay`, `plot_layer` and `plot_overlay` over a
public `plot_frame` from `plot_make_frame`, with `plot_display_list` their
concatenation. The private `_frame` and `_make_frame` were renamed rather than
duplicated. `io.plot.svg` gained `svg_list`, the display list with no root
element around it, and `svg_group_begin_styled`.

**The split was chosen, not invented.** `DG-7-16-B` had already bracketed data
and epilog between a clip push and its pop, so the seam was structural. The
refactor is behaviour-preserving and was verified as such: all six documents
the plotting example writes are byte-identical before and after, and the six
pre-existing plot cases pass unchanged.

## What the gates decided

`DG-7-15-A` through `-C` are resolved in `design_visions_and_plans.md` with
their option analysis, per DT4. In outcome: a frame is its data layer and the
furniture is drawn once (A); recording and serving are two objects, so the
player ships without the other half (B); and a program that cannot serve
branches to the refresh wrapper itself rather than being silently given it (C).

The measurement behind A is worth keeping: a 200-point two-curve frame is
11.5 KB, of which 6.1 KB is furniture that does not vary between frames and
13.5 bytes per point is data that does. Repeating the furniture is most of what
a naive film costs at the sizes a solve actually produces.

## What was found

**A BUCHAR library module cannot hold or receive a socket handle**, which is
why the serving half is deferred. A bare `listener` as a module parameter or
return is correctly refused. A *record containing* one passes the signature
check and then miscompiles: the guard in `module_resolution_pass.cpp` inspects
the signature's type spec, and nothing walks record fields. Measured on the Dev
tree: `BIR->LLVM: missing SSA value %19` with a garbage value printed, a leaked
handle under `--heaptrc`, and - with `file` in place of `listener` - a field
whose type is lost entirely (`cannot compare enum types '<unknown>' and
'io_status'`).

It is general to `TypeKind::Resource` rather than specific to sockets, so it
reaches any module exposing a record with an open file, reader or writer in it.
`BUCHAR/1-39` recorded that `BUCHAR/1-18A` added `Resource` to `isArcOwning`
and to the release side while "every list of kinds that TAKES ownership was
left as it was", and fixed two such omissions; this is a third, in a file that
phase never touched.

**The phase specification's S3 test plan was infeasible as written.** It said
the served-plot case would drive the poll call "against a client written in the
same program". The fragment exposes `listen`, `accept`, `receive`, `send`,
`shutdown_send` and `close`, and no `connect` at all, deliberately - so a
BUCHAR program cannot originate a connection and cannot be its own peer. The
arrangement that does work already exists as
`tests/runtime/check_buchar_socket.py`: a Python client thread driving a
compiled program. The successor inherits that, not the specification's
sentence.

**`at` is reserved**, and cost one parse error in a test loop counter. The
library constraint list already says so.

**A top-level call to an imported `expr` is refused** where an inline copy of
its body is accepted. `truth[i] = exact(grid[i], t);` reports that `x` - the
recipe's own formal - "has a type that cannot be given program-lifetime
storage", at a source location inside an unrelated comment. Example 05 declares
`exact` and inlines its body rather than calling it, which reads as taste and
is not; the new example follows it for the same unstated reason.

## Files changed

- `languages/buchar/stdlib/io/plot/film.bu` (new)
- `languages/buchar/stdlib/io/plot/listplot.bu` - the three-layer split, and
  `_frame`/`_make_frame` renamed to `plot_frame`/`plot_make_frame`
- `languages/buchar/stdlib/io/plot/svg.bu` - `svg_list`,
  `svg_group_begin_styled`
- `tests/buchar/cases/compile/t1121_film_layers_and_player/` (new)
- `tests/buchar/cases/compile/t1122_film_one_range_and_budget/` (new)
- `tests/buchar/cases/frontend/guide/ai262_a_run_you_can_step_through/` (new)
- `examples/buchar/pde/10_fdm_evolution_film/` (new: `main.bu`, `config.bu`)
- `examples/buchar/README.md` - the new example
- `docs/languages/buchar/reference/plotting.md` (new) - the `io.plot` reference
  page owed by `BUCHAR/INSTALL-2`, covering SVG, PDF, the page wrapper and the
  film
- `docs/languages/buchar/readme.md` - indexes it
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md` - the new section
- `docs/languages/buchar/design_visions_and_plans.md` - `DG-7-15-A` .. `-C`
- `docs/languages/buchar/stdlib_module_tree.md` - the `Resource` constraint
- `docs/todo.md` - `7-15` removed, successor opened

## Generated files regenerated

- `docs/languages/buchar/overview/buchar_ai_guide.md` and the three other
  rendered pages, by `python tests/docs/render_snippet_docs.py`
- `out/docs/phase_index.md`, by `python tests/docs/generate_phase_index.py`
  (untracked)

No `bucle gen` product changed: the phase touches no canonical grammar, AST,
semantic or lowering input.

## Validated

- `python tests/harness/test.py run buchar compile --strategy parity --jobs auto
  --build dev` - **1196 passed, 0 failed** (1194 before, plus `t1121` and
  `t1122`).
- `python tests/harness/test.py run buchar frontend --strategy parity --jobs
  auto --build dev` - **196 passed, 0 failed** (195 before, plus `ai262`). The
  four `[SKIP]` lines on `ai262` are token and AST goldens no guide case
  carries; `ai259` reports the same four.
- `python tests/examples/check_examples.py --build dev` - **54 of 54 passed**
  (53 before, plus `pde/10_fdm_evolution_film`).
- `python tests/harness/test.py idempotence --language buchar --build dev` -
  OK, 66 indexed files match the stable tree.
- `python tests/runtime/check_vocabulary_agreement.py --build dev` - OK.
- `python tests/docs/validate_agent_docs.py` - OK.
  `python tests/docs/check_stdlib_provenance.py` - 21 modules carry a
  derivation record. `git diff --check` - clean.
- Both compile goldens were written through
  `test.py update --case ... --write-missing --build dev`, so each is
  parity-gated rather than hand-authored.

**The refactor is byte-identical.** The six documents
`examples/buchar/data/05_plot_a_solution` writes were captured before the layer
split and compared after it; all six match. That is the evidence the split
changed nothing, and `t1121` is the assertion that keeps it true.

**The player was driven, not assumed.** The page's script was extracted,
accepted by `node --check`, and run against a stub DOM: thirteen assertions
covering load state, play, pause, one tick advancing exactly one frame, the
label and slider following it, scrubbing, wrap-around leaving exactly one frame
visible, and the arrow keys stepping by one.

**Heap balance was read from the shell**, not from the harness, because a
teardown fault is invisible to a subprocess return code. `--heaptrc` reports
`live=0` on the film probes, on both new cases, and on the example.

## Remaining risk

- **The serving half is not built.** `BUCHAR/7-17` owns it and carries the
  analysis. `DG-7-15-A` .. `-C` are resolved for it as well as for the player,
  so it inherits decisions rather than gates, but nothing about serving is
  validated here.
- **The `Resource` cross-module defect is recorded and not fixed.** It is a
  live correctness hole for any library module exposing a record with a file
  handle in it, and it miscompiles rather than diagnosing. The minimal fix -
  refuse instead of miscompile - is worth more to other library authors than to
  `7-17`, and is that phase's S0 floor.
- **The page was never opened in a browser.** Its script is valid JavaScript
  and its logic was driven against a stub DOM, but no real renderer laid a film
  out. The SVG it wraps is markup the existing plot cases already cover.
- **The frame budget's defaults rest on one measurement** - 13.5 bytes per
  point on a 200-point curve - rather than a survey of shapes. A film of many
  short series will be smaller than the budget predicts, so the cap is
  conservative in the direction that matters and imprecise in the other.
- **The example's `worst error` is printed, not asserted.** It is 1.7e-4 at
  `dt = 0.004` under Crank-Nicolson, consistent with example 05's published
  table, but the corpus checks console output rather than a tolerance.
- **`film_frame` answers a `bool` a caller may drop.** That is deliberate - a
  status enum would force ceremony on every step - but a caller who ignores it
  and never calls `film_dropped` learns of a truncated film only from the page.
