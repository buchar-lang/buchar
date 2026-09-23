<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-14 - plotting computed data

Specification for a closed phase. Record: `buchar-7-14.md`, beside this file.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, ungated.** S0 closed on 2026-09-23: DG-7-14-A through
DG-7-14-D are resolved, their option analysis now lives in
`docs/languages/buchar/design_visions_and_plans.md` per DT4, and this file keeps
only the outcomes. S1 may start.

**Position in the queue.** Wave 1, column A of the graphics track in
`docs/todo.md`, which runs beside the release path rather than on it. The phase
enters no exclusion class: it writes `languages/buchar/stdlib/io/plot/`,
`examples/`, `tests/buchar/` and its own documentation, and nothing else. It is
therefore free to run beside any other phase, and it depends on none - which is
the point, because it is the only one of the three graphics phases that puts a
plot in front of a reader without a compiler change first.

Two phases follow it and neither blocks it. `BUCLE/NETWORKING` supplies the
socket fragment a served plot needs and runs in parallel as wave 1, column B;
the live-plot surface phase that consumes both is wave 2, column A, and its code
is drawn when it starts.

## What is asked

A BUCHAR author computes arrays and has no way to look at them. This phase adds
a standard-library module that turns computed data into a customised 1-D plot -
the `ListPlot` of the Wolfram vocabulary the library's other modules are
converted from - with a controllable plot region, per-curve style, axis labels,
a legend, and additional graphics drawn over the plot. The artefact is written
to a file and opened in a browser, so a running iteration or a time-dependent
solve can be watched while it proceeds.

## Audience

A programmer-physicist who has just computed a `vector[float, 1]` and wants to
see it. They do not write JavaScript, do not run a second toolchain, and do not
configure a plotting library. What they change between one plot and the next is
a field in a record.

## What the repository already settles

Facts checked against the tree on 2026-09-23.

**No compiler change is required.** Every facility the module needs is shipped:

| Need | Facility | Evidence |
| --- | --- | --- |
| Arbitrary text into a file | `open(path, "write")` and `writebytes`, over bytes built from `uint8(ord(s[i]))` | `examples/buchar/data/04_text_rows/main.bu` |
| Settings surface | `record` with defaulted fields and named construction | guide, *Record and constructor* |
| Series storage crossing a module | a record holding `vector[float, 1]` fields | `fdm_history`, `languages/buchar/stdlib/pde/fdm.bu` |
| Module layering | a stdlib module importing another | `pde.fdm` imports `math.sparse` |
| Import path | a languages base completes to `buchar/stdlib` | `languages/buchar/sem/src/module_resolution_pass.cpp` |

**Four language facts bound the design rather than being worked around.**

1. A function type cannot cross a module boundary, and a library module owns
   what is common while the caller drives (library authoring constraints).
   `Plot[f[x], {x, 0, 1}]` is therefore not expressible: the caller samples and
   passes data. `ListPlot` is the only available shape, which is what is asked.
2. There are no default arguments, no overloading and no variadics, so every
   optional setting travels in an options record - the surface `7-2A` already
   established for `solver_options` and `fdm_control`.
3. `variant` holds only `int`, `float`, `complex` or `string`, so an epilog
   primitive cannot be a sum type over records. It is a flat record carrying a
   `kind` enum and every field any primitive needs.
4. `str(float)` takes no digit count - only `savetxt` does - so the module
   rounds a coordinate before formatting it.

**Two absences shape the live-refresh design.** There is no `rename` builtin, so
a file cannot be replaced atomically, and no `flush`, so a handle cannot be
drained on demand. A reader can therefore observe a half-written document. The
mitigation is to build the whole document in one buffer and emit it with a
single `writebytes` call, which narrows the window to one write.

**A new stdlib file states its derivation while it is written**, which
`tests/docs/check_stdlib_provenance.py` enforces.

## Resolved decisions

All four gates were resolved on 2026-09-23. Their option analysis moved to
`docs/languages/buchar/design_visions_and_plans.md` under DG-7-14-A through
DG-7-14-D, per DT4. What follows is the outcome the implementation obeys.

**DG-7-14-A - the module computes SVG geometry in BUCHAR** and emits SVG
markup, wrapped in HTML when a page is wanted. Not a JavaScript renderer, not
PDF. The geometry therefore stays an ordinary BUCHAR value rather than a
rendered artefact, which is what keeps the loopback-server route open to the
successor phase without restating any of it.

**DG-7-14-B - two modules under `io/plot/`.** `io/plot/svg.bu` carries the
primitives: the byte buffer, colour, and line, polyline, text, circle, rect and
path. `io/plot/listplot.bu` carries scales, ticks, axis labels, title, legend
and the plot itself, and is imported as `import io.plot.listplot;`. A caller
that wants an epilog imports `io.plot.svg` as well and draws with the same
primitives the plotter uses.

**DG-7-14-C - a series is a record**, not an offset into a shared buffer. The
builder holds a `list` of per-series records, each carrying its own `x` and `y`
beside its style and legend label.

**DG-7-14-D - this phase is static.** Live refresh and the frame player belong
to the successor phase, which should serve rather than rewrite if
`BUCLE/NETWORKING` has landed by then.

### The caller's surface

A builder over records, since there are no keyword arguments:

```buchar
var p: plot = plot_new(plot_options(xlabel="t", ylabel="u", title="decay"));
plot_add(ref p, ts, us, curve_style(colour="crimson", width=2.), "numerical");
plot_add(ref p, ts, ex, curve_style(dash="6,3"), "exact");
plot_epilog_text(ref p, 0.5, 1.2, "steady state");
let w := plot_write_html(ref p, "run.html");
```

### Two constraints the implementation carries

**A record's field defaults are applied by its constructor, not by its
declaration.** Re-measured on 2026-09-23 rather than taken on trust, and both
release trees agree:

```buchar
type opts = record:
    width: float = 1.5;
    label: string = "solid";
    count: int = 7;
::
var zeroed: opts;               # 0, 0, ""      - the defaults are not applied
let built: opts = opts();       # 1.5, 7, solid - the constructor applies them
```

Defaults may be any value; the trap is that the declared form silently skips
them. For a policy record the zeroed state is plausible rather than visibly
broken: a zeroed `plot_options.width` still writes a complete, valid document,
with every curve drawn at zero width - an empty frame with correct axes, which
reads as a data defect rather than a declaration defect. The module says so in
its own comment, as `BUCHAR/7-12` required of `fdm_control`.

**A coordinate is rounded before it is formatted**, because `str(float)` takes
no digit count - only `savetxt` does - and an unrounded double reaches the
document as seventeen significant digits.

## Stages

- **S0 - decisions.** Closed 2026-09-23; see *Resolved decisions* above.
- **S1 - probe.** In `local/playground/buchar/`, confirm the byte door carries a
  document, that the chosen series representation crosses the module boundary,
  and what `str(float)` prints for a coordinate. Measure before writing library
  code, as the standing rule requires of a phase claiming a mode.
- **S2 - the primitive layer.** `io/plot/svg.bu`: the buffer, the byte door,
  colour, and line, polyline, text, circle, rect and path.
- **S3 - the plot layer.** `io/plot/listplot.bu`: autoscale and explicit region, linear
  and logarithmic axes, tick generation, axis labels and title, per-curve colour,
  width, dash and marker, legend, and the epilog in data coordinates.
- **S4 - corpus.** Harness cases, one example under `examples/buchar/`, the
  stdlib tree page, and the language guide's snippet coverage.

Excluded from this phase: animation, interactivity, a PDF or PNG backend, error
bars, multiple panels, and surface or contour plots.

## Validation

```powershell
cmake --build --preset build-llvm-mingw-release-dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
python tests/docs/check_stdlib_provenance.py
python tests/docs/validate_agent_docs.py
```

A written document is checked by reading it back and printing what identifies
it, since the harness compares stdout. The narrowest case filter comes first.
