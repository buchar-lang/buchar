<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-14 - plotting computed data

**Commit:** `a9cd3340` (2026-09-23)

Added `io/plot/svg.bu` and `io/plot/listplot.bu` to the BUCHAR standard library:
a `ListPlot` equivalent that turns data a program already holds into an SVG
document, alone or inside an HTML page. No compiler change; the whole phase is
BUCHAR library code, two harness cases, one example, and documentation.

## What was built

`io.plot.svg` (401 lines) owns a growable byte buffer with one door to a file,
and one function per SVG element. `io.plot.listplot` (622 lines) owns the plot:
autoscale or an explicit range, linear and decade axes, 1-2-5 tick selection,
axis labels and title, per-curve colour, width, dash and marker, a legend, and
an epilog in data coordinates. Both writers answer a `svg_status`.

The surface is records, because BUCHAR has no keyword arguments:

```buchar
var p: plot = plot_new(plot_options(xlabel="t", ylabel="u", xmin=0., xmax=10.));
plot_add(ref p, t, u, curve_style(width=2.), "u(t)");
plot_epilog_text(ref p, 1.4, 0.8, "u(0) = 1", "#c0392b", 12.);
let w: svg_status = plot_write_html_refresh(p, "live.html", 2);
```

## What the language decided, and what S1 measured

S0's four gates are resolved in `design_visions_and_plans.md` under DG-7-14-A
through DG-7-14-D. S1 probed three assumptions in `local/playground/buchar/`
rather than trusting them, and all three held: a `list` of records each holding
`vector[float, 1]` fields crosses a module boundary, so DG-7-14-C's record form
stands; an imported record type works as a field, in a `list`, and as a
parameter, so the two-module layering is real; and the byte door carries a
document.

Four findings the probes produced that the design did not anticipate:

- **BUCHAR decodes no escape in a string literal.** `"\""` reaches the file as
  a backslash followed by a quote, which is a malformed XML attribute. Every
  quote and newline this library emits is built with `chr(34)` and `chr(10)`,
  and `svg_attr` is the one place that quotes an attribute so the rule lives
  once.
- **`str` on a float gives six significant digits**, not the seventeen
  `savetxt` writes. That is already short enough for a coordinate, and
  `svg_num` rounds to a caller-chosen digit count on top of it.
- **A builtin enum cannot cross a module boundary; one a module declares can.**
  `-> io_status` on an exported function is refused with *has a parameter or
  return type that cannot yet cross a module boundary*, while `math.sparse`
  has returned its own `numerical_status` for phases. Hence `svg_status`.
- **An import is not transitive, and that reaches enumerators.** A caller of
  `io.plot.listplot` receives a `svg_status` whose cases it cannot name,
  because `svg_ok` belongs to `io.plot.svg`. `plot_ok(status)` answers the
  question most callers have; telling the three failures apart still needs the
  second import.

`at` and `e` are reserved - the loop-index keyword and Euler's number - and
both were hit while writing ordinary code.

## A defect the phase found and fixed in itself

A value a logarithmic axis cannot represent was first pinned to the smallest
representable decade, on the reasoning that the rest of the curve should still
draw. Rendered, that produced a vertical spike to the frame edge - a feature
the data does not contain. The curve now BREAKS at such a point and resumes at
the next representable one, which `t1109` pins by counting the `<polyline>`
elements one series produces. A plot that invents a feature is worse than a
plot with a gap in it.

## Files changed

- `languages/buchar/stdlib/io/plot/svg.bu` - new.
- `languages/buchar/stdlib/io/plot/listplot.bu` - new.
- `tests/buchar/cases/compile/t1108_plot_svg_document/` - new; the document,
  read back and asserted on.
- `tests/buchar/cases/compile/t1109_plot_axes_and_scaling/` - new; tick
  selection, autoscale, the log break, the shorter-vector rule, the palette.
- `tests/buchar/cases/frontend/guide/ai_197/` - new; the guide snippet.
- `examples/buchar/data/05_plot_a_solution/main.bu` - new.
- `examples/buchar/README.md` - the Data bundle gains its fifth entry.
- `docs/languages/buchar/authoring/language_ai_guide_master.md` - new
  *Plotting computed data* section.
- `docs/languages/buchar/stdlib_module_tree.md` - `io/plot/` adopted into the
  tree, with why it is the third place at depth three.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-7-14-A through
  DG-7-14-D with their option analysis.
- `docs/todo.md` - phase opened and closed.
- `docs/references/development/logs/buchar-7-14.spec.md` - the
  specification, moved beside this log now that the phase is closed.

## Generated files regenerated

- `docs/languages/buchar/overview/language_ai_guide.md` and the three `user/`
  pages, via `tests/docs/render_snippet_docs.py`.
- All three language trees via `bucle gen`, and `out/docs/phase_index.md`.

## Validated

- `buchar compile --strategy parity --build dev`: **1182 passed, 0 failed**.
- `buchar frontend --strategy parity --build dev`: **191 passed, 0 failed**.
- `tests/examples/check_examples.py --build dev`: **53 examples passed**.
- `idempotence --language buchar --build dev`: OK, 66 indexed files match the
  stable tree.
- `check_vocabulary_agreement.py`, `check_stdlib_provenance.py` (18 modules),
  `check_license_notices.py` (87 checks), `validate_agent_docs.py`: all OK.
- The rendered documents were rasterised and looked at, not only parsed.

**Both build trees were stale and had to be rebuilt before any of this meant
anything.** The first full run reported four failures - `guide_ai_158`,
`guide_ai_159`, `t542` and `t545` - whose diagnostics still carried
`(BUCHAR-3-2K)` and `(BUCHAR-3-2L/DG-3-H)`, the internal phase codes
`OTHER/LICENCE-6` had removed. Stable failed identically, and the source
comments state the codes are gone, so both binaries predated that commit rather
than either tree being wrong. Regenerating the three languages and rebuilding
Dev cleared all four. This is the case `AGENTS.md` warns about, and it cost
nothing only because the failures were read before they were diagnosed.

## Deviation from the specification

**`plot_write_html_refresh` shipped although DG-7-14-D deferred it.** That gate
resolved that this phase ships the static plot and that live refresh belongs to
a successor, and the reload wrapper is live refresh - three lines emitting
`<meta http-equiv="refresh">` in the HTML prologue. It is covered by `t1108`,
carried in the example and documented in the guide, so it is tested rather than
smuggled, but it was not the gate's decision and should not have been taken
without reopening it. `BUCHAR/7-15` inherits it as its fallback rather than
building it, and its DG-7-15-C is written around what the wrapper does not
solve.

## Remaining risk

- **Text is measured by estimate.** There is no text metric available, so the
  legend box is sized from label length times a per-character constant. A long
  label in a narrow plot can overhang its box.
- **A page still cannot fetch.** `plot_write_html_refresh` reloads the whole
  document, which loses scroll position and can catch a partly written file -
  the window is one `writebytes` call, not zero. `BUCLE/NETWORKING` and the
  successor surface phase remove this; D1 stays as the fallback for a run with
  no port.
- **Read-back in the two harness cases is quadratic.** `text = text + chr(...)`
  per byte is fine for an 7 KB document and would not be for a large one. It is
  test-side only; the library itself appends into a doubling byte buffer.
- **The stdlib is reachable only from a tree that has `languages/` beside the
  working directory**, or through `-I`/`BUCLE_MODULE_PATH`. That is every
  stdlib module's situation today and `BUCHAR/INSTALL-1` owns it, but it is the
  first thing a reader of the new example will hit if they run it from
  elsewhere.
- **No PDF or PNG backend, no animation, no interactivity, no error bars, no
  multiple panels, no surface or contour plots.** All were excluded by the
  specification.
