<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-16 - export backends over the plot geometry

**Commit:** `067ee7d4` (2026-09-24)

Added a PDF backend to the BUCHAR standard library's plotting layer, over a
display list both writers share. No compiler change; the whole phase is BUCHAR
library code, three harness cases, one guide snippet, and documentation.

## What was built

`io/plot/canvas.bu` is new and holds what the writers have in common and
neither owns: the growable byte sink and its one door to a file, the status
enum, the device-space display list, and the Adobe Helvetica advance widths.
`io/plot/pdf.bu` is new and writes a PDF over that list. `io/plot/svg.bu` keeps
its element functions and now consumes the list instead of being called
directly. `io/plot/listplot.bu` computes geometry once into
`plot_display_list(p)` and hands the result to either writer.

```buchar
var p: plot = plot_new(plot_options(xlabel="t", ylabel="u"));
plot_add(ref p, t, u, curve_style(width=2.), "u(t)");
let paper: canvas_status = plot_write_pdf(p, "figure.pdf");
let web: canvas_status = plot_write_svg(p, "figure.svg");
```

The PDF is five objects, an uncompressed content stream, and base-14
`Helvetica`, so nothing is embedded and nothing is deflated. One display-list
pixel becomes one PDF point.

## What the language decided

S0's four gates are resolved in `design_visions_and_plans.md` under DG-7-16-A
through DG-7-16-D. Two of them were not in the phase's queue entry:

- **DG-7-16-C** was owed whatever was decided, and was missed when the phase
  was written. SVG takes `text-anchor="middle"` and lets the renderer measure;
  a PDF has no anchor at all, so every centred tick label and every
  right-anchored y label is placed by a width the writer computes or it is not
  placed correctly. The published Helvetica table costs 95 numbers and one sum,
  and is exact for the PDF because that document names Helvetica.
- **DG-7-16-D** followed from DG-7-16-B: the PDF writer needs the byte sink and
  the file door, and both lived in `io.plot.svg`, so a shared layer had to exist
  somewhere before a second writer could be a peer rather than a dependent.

DG-7-16-A rejected PNG on a measurement rather than on scope, and the decisive
one was not the arithmetic. BUCHAR has no bitwise operator and no bit builtin,
so PNG's CRC-32 would be a software exclusive-or per byte - ugly. What is fatal
is that a raster must rasterise glyphs, and the base-14 argument that makes PDF
cheap has no raster analogue: a PNG backend either ships a bitmap font in the
standard library or writes a plot with no title, tick labels or legend.

## A standing follow-up this phase closed

*The legend box is sized by estimate* was raised by `7-14` and is now false. The
box was the longest label times `0.58` per character, which charges ten `i`s and
ten `W`s the same 69.6 points against true widths of 26.6 and 113.3 - the second
overhanging its box, exactly as reported. It is now `canvas_text_width` of the
widest label, and `t1120` asserts the box holds the label for a narrow, a wide
and a mixed one.

The metric had to exist for the PDF regardless, so closing this cost nothing
beyond using it in one more place.

## Four findings the design did not anticipate

- **`str` on a float is `%g`, so it is EXPONENTIAL at or above `1e6` and below
  `1e-4`.** `str(1000000.)` is `1e+06`. SVG accepts exponent notation and a PDF
  content stream does not - a document carrying one is refused rather than
  misdrawn. `canvas_num` therefore formats from `str` on integers, which is
  exact, and `t1120` pins it at both boundaries. `7-14` recorded that `str`
  gives six significant digits; that it changes FORM was the part that mattered
  here.
- **`/Length` was one byte too long in the first working document.** The
  end-of-line before `endstream` is not part of the stream, and the content
  already ended with its own newline, so that newline was being counted as both.
  Every reader available here accepted it; a strict one would not. The writer
  now emits a second newline as the uncounted separator, and `t1118` measures
  the stream and compares rather than trusting the number.
- **`s[i]` on a string is a `char`, and `char == string` does not compile.** A
  hexadecimal colour is parsed through `ord`.
- **A `list[T]` parameter takes `ref` and crosses a module boundary**, so the
  display list needed no wrapper record. This was probed before the design
  relied on it.

## Compatibility

`svg_status` became `canvas_status` at eighteen annotation sites across
`t1108`, `t1109`, `t1110`, `ai_197` and one example. The rename was affordable
because nothing outside the library imported `io.plot.svg` at all - every caller
reaches the status through `io.plot.listplot` and answers it with `plot_ok` -
and because the enumerator order is preserved, so no golden printing
`ord(status)` moved.

`t1108`, `t1109` and `t1110` pass with their goldens untouched. `t1108`'s byte
count is unchanged at 6777, which is a coincidence of equal digit counts rather
than an unchanged document: the clip declaration moved to sit beside the group
it opens, and the legend box moved from x 290.24 width 75.76 to x 291.32 width
74.68, which is the measured width replacing the estimate. Both were confirmed
in the emitted document rather than assumed from the golden passing.

## Files changed

- `languages/buchar/stdlib/io/plot/canvas.bu` - new.
- `languages/buchar/stdlib/io/plot/pdf.bu` - new.
- `languages/buchar/stdlib/io/plot/svg.bu` - now a writer over the display
  list; the sink, status, number formatting and primitives moved to `canvas`.
- `languages/buchar/stdlib/io/plot/listplot.bu` - the five `_draw_*` functions
  build a display list instead of markup; `plot_display_list` and
  `plot_write_pdf` are new.
- `tests/buchar/cases/compile/t1118_plot_pdf_document/` - new; the PDF read
  back, including `/Length` against its stream and every cross-reference offset
  against the object it addresses.
- `tests/buchar/cases/compile/t1119_plot_one_geometry_two_writers/` - new; the
  display list counted by kind against both documents.
- `tests/buchar/cases/compile/t1120_plot_canvas_metric_and_numbers/` - new; the
  exponent-free number, the colour parse, the Helvetica widths, and the legend
  box holding its label.
- `tests/buchar/cases/compile/t1108_*`, `t1109_*`, `t1110_*` - the
  `canvas_status` rename only; goldens unchanged.
- `tests/buchar/cases/frontend/guide/ai_197/main.bu` - the rename.
- `tests/buchar/cases/frontend/guide/ai_201/` - new; the guide snippet.
- `examples/buchar/data/05_plot_a_solution/main.bu` - writes a third document.
- `examples/buchar/README.md` - the entry names PDF.
- `docs/languages/buchar/authoring/language_ai_guide_master.md` - the plotting
  section gains `plot_write_pdf` and the new snippet.
- `docs/languages/buchar/stdlib_module_tree.md` - `io/plot/` is four modules,
  with why the shape is a T; the `%g` exponent constraint added.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-7-16-A through
  DG-7-16-D with their option analysis.
- `docs/todo.md` - phase closed, wave table and class P reduced, the legend
  follow-up removed as closed, three new constraints added, and the `io.plot`
  reference page left with `7-15`.

## Generated files regenerated

- `docs/languages/buchar/overview/language_ai_guide.md` and the three `user/`
  pages, via `tests/docs/render_snippet_docs.py`.
- All three language trees via `bucle gen`, before the first Dev build.
- `out/docs/phase_index.md`.

## Validated

- `buchar compile --strategy parity --build dev`: **1194 passed, 0 failed**.
- `buchar frontend --strategy parity --build dev`: **195 passed, 0 failed**.
- The four new cases were confirmed DISCOVERED rather than inferred from those
  totals: `t1118`, `t1119`, `t1120` and `ai_201` were each re-run by filter and
  each passed under parity.
- `tests/examples/check_examples.py --build dev`: **53 examples passed**,
  including the one this phase changed.
- `idempotence --language buchar --build dev`: OK, 13 files idempotent and 66
  indexed files match the stable tree.
- `check_vocabulary_agreement.py --build dev`: OK, 509 provided symbols across
  30 fragments.
- `check_stdlib_provenance.py`: OK, 20 modules carry a derivation record - the
  two new ones included.
- `validate_agent_docs.py`: OK. It first refused the plotting follow-up entry
  at 30 and then 22 lines against DT2's 20-line cap; the entry was tightened
  rather than given a specification file, since it is not a phase.
- `check_license_headers.py`: **2 problems, both pre-existing and neither
  mine** - see *Remaining risk*.
- `git diff --check`: clean. `.bu` is `text=auto`, so the working tree keeps
  CRLF; `sed -i` silently rewrote five case files to LF and they were restored.
- The rendered PDF was rasterised with `pdftoppm` and looked at, not only
  parsed: centred title, right-anchored y ticks, the y-axis label reading
  bottom-to-top, the legend box, the clipped curve with markers, and the red
  epilog label all sit where the SVG puts them.
- The document was parsed independently of the harness to confirm every
  cross-reference offset addresses its object, that entries are exactly twenty
  bytes, and that `/Length` matches the stream it measures.
- The two documents were compared primitive by primitive outside BUCHAR as well
  as inside `t1119`: 23 lines, 16 texts, 61 circles and five rectangles in both,
  with the rectangles painted `f`, `f`, `S`, `B` and `W n` as their roles
  require.

## Remaining risk

- **The SVG and the PDF do not place text identically by construction.** The
  SVG hands the anchor to a renderer asked for `sans-serif`; the PDF measures
  Helvetica. The residual disagreement is bounded by how far a machine's
  default sans-serif sits from Helvetica, and is deliberate under DG-7-16-C -
  each backend uses the best information it has - but it means the two
  documents are equivalent rather than identical.
- **A CSS colour NAME reaches the PDF unpainted.** `canvas_colour_rgb` reads
  `#rgb` and `#rrggbb` only, so a caller passing `"crimson"` in a
  `curve_style` gets that curve in the SVG and nothing in the PDF. Every colour
  the library produces by default is hexadecimal, so this is reachable only
  from a caller's own string, and it fails silently rather than loudly.
- **Non-ASCII label text is declared `WinAnsiEncoding` and not transcoded.** A
  byte above 126 is charged the digit width by the metric and passed through to
  the content stream, so a label outside ASCII may be mismeasured and may not
  be the intended glyph.
- **The PDF is uncompressed by design**, so it is several times larger than a
  converter would produce. That is the trade DG-7-16-A accepted for needing no
  converter.
- **No PNG, no animation, no interactivity, no error bars, no multiple panels,
  no surface or contour plots.** All excluded by the specification or by
  DG-7-16-A.
- `docs/references/development/logs/pascalli-test-3.md` fails
  `check_license_headers.py` for two missing SPDX tags. It is pre-existing,
  belongs to another phase, and DT5 forbids rewriting a closed log, so it was
  left alone.
