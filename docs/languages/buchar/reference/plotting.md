<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Plotting Reference

This page is the reader's guide to `io/plot/`, the standard-library modules
that turn computed data into a document. It expands what the examples under
`examples/buchar/data/` and `examples/buchar/pde/` demonstrate into the full
surface, and says where the boundaries are.

Import `io.plot.listplot;` for plots and `io.plot.film;` for a run of them.
Both answer a `canvas_status`, and telling its failures apart needs
`import io.plot.canvas;` beside them for the enumerators.

## The idea in one page

**A plot is a value, not a picture.** `plot_display_list` resolves scales,
ticks, anchors, clipping and every path into a list of device-space
primitives - and that one list is what each writer renders. The drawing is
decided once, in BUCHAR, so two documents of the same plot cannot place
anything differently, and a program can inspect what it is about to draw.

**The caller samples.** There is no `plot(f, a, b)`. A function type does not
cross a module boundary in BUCHAR, so this library cannot take a callback and
own a loop. The program fills two vectors and hands them over - which is also
how plotting a solve works, since the solver already produced the samples and
nobody wants them computed twice.

**Every setting is a record field.** BUCHAR has no keyword arguments and no
default arguments, so a setting is a field with a default and a caller names
only what it changes.

> **Construct the option records; never declare one.** `plot_options()` applies
> the defaults. `var o: plot_options;` zeroes the storage instead, and a zeroed
> width draws a complete document in which every curve is invisible. This is a
> data defect, not a declaration defect, and nothing diagnoses it.

## The modules

| Module | What it owns |
| --- | --- |
| `io.plot.canvas` | The byte sink, the display list, colour, number formatting, and the Helvetica text metric. |
| `io.plot.svg` | One function per SVG element. |
| `io.plot.pdf` | A minimal PDF over the base-14 fonts. |
| `io.plot.listplot` | Scales, ticks, axes, legend, the epilog, and the plot itself. |
| `io.plot.film` | A run of frames as one page with play, pause and a slider. |

`io.plot.svg` and `io.plot.pdf` are peers: neither imports the other, and both
read the display list from `io.plot.canvas`. A third writer would cost the
geometry nothing.

## A first plot

```buchar
import io.plot.listplot;

var t: vector[float, 200];
var u: vector[float, 200];
for i in range(200):
    t[i] = float(i) * 0.05;
    u[i] = exp(-0.35 * t[i]) * cos(3. * t[i]);
::

var p: plot = plot_new(plot_options(
    title = "damped oscillator", xlabel = "t", ylabel = "u(t)",
    xmin = 0., xmax = 10., ymin = -1.1, ymax = 1.1));

plot_add(ref p, t, u, curve_style(width = 2.), "u(t)");

let written: canvas_status = plot_write_svg(p, "damped.svg");
print(plot_ok(written));                     # true
```

`plot_add(ref p, x, y, style, label)` pairs its vectors element by element:
point `i` is `(x[i], y[i])`. The abscissae are the caller's own and need not be
evenly spaced, increasing, or distinct, so a curve may double back or close on
itself. The shorter of the two vectors decides how many points are drawn.

## `plot_options`

| Field | Default | Meaning |
| --- | --- | --- |
| `width`, `height` | `800.`, `500.` | The document, in pixels. One pixel becomes one PDF point. |
| `xmin`, `xmax` | `0.`, `0.` | Equal bounds mean autoscale from the data. |
| `ymin`, `ymax` | `0.`, `0.` | The same. |
| `xlabel`, `ylabel`, `title` | `""` | Empty draws nothing. |
| `legend` | `true` | A box naming each labelled curve. |
| `grid` | `true` | Gridlines at the ticks. |
| `logx`, `logy` | `false` | Decade axes. |
| `xticks`, `yticks` | `8`, `6` | A target count; the step is rounded to a nice number. |
| `margin_left` … `margin_bottom` | `72.`, `24.`, `40.`, `56.` | Room for the labels outside the panel. |
| `font_size` | `12.` | Tick and label text. |
| `background`, `panel` | `"#ffffff"` | The page and the plot area. |
| `axis_colour`, `grid_colour`, `text_colour` | `"#333333"`, `"#dddddd"`, `"#222222"` | |

**A range whose two bounds are equal is taken from the data and padded**, so
the extremes do not sit on the frame. An explicit range **crops**: data outside
it is clipped to the panel rather than drawn across the axes.

**A logarithmic axis breaks a curve** at a value it cannot represent, rather
than drawing it somewhere it is not. A decay that reaches zero therefore stops
instead of diving, and one series becomes two polyline runs.

## `curve_style`

| Field | Default | Meaning |
| --- | --- | --- |
| `colour` | `""` | Empty takes the next entry of `plot_colour`, so consecutive curves differ without the caller choosing. |
| `width` | `1.5` | Stroke width. |
| `dash` | `""` | An SVG dash pattern such as `"6,3"`. |
| `marker` | `0.` | A point radius in pixels; 0 draws no markers. |

`plot_colour(index)` is the eight-hue palette, chosen to stay distinguishable
next to each other and on a projector.

## The epilog

```buchar
plot_epilog_line(ref p, 0., 0., 10., 0., "#999999", 1.);
plot_epilog_point(ref p, 0., 1., 4., "#c0392b");
plot_epilog_text(ref p, 1.4, 0.82, "u(0) = 1", "#c0392b", 12.);
plot_epilog_rect(ref p, 2., 0.3, 4., 0.9, "#c0392b", 1.);
```

Epilog graphics are drawn over the data **in data coordinates**, so an
annotation stays on the feature it annotates whatever the range is. They are
the same primitives the plotter draws itself with, and they are clipped to the
panel exactly as the data is.

## Writing a document

| Call | Produces |
| --- | --- |
| `plot_write_svg(p, path)` | A standalone vector document. |
| `plot_write_pdf(p, path)` | The same plot as PDF. |
| `plot_write_html(p, path)` | The drawing inside a page a browser opens by double-click. |
| `plot_write_html_refresh(p, path, seconds)` | The same page, reloading itself. |

Each answers a `canvas_status`, and `plot_ok` says whether it arrived.

**The PDF embeds no font and compresses nothing**, so it is larger than a
converter would produce and needs no converter to exist. It names the base-14
`Helvetica`, which every reader has. One pixel becomes one PDF point, so the
default 800 x 500 plot is a 11.1 x 6.9 inch figure.

**Text agrees between the backends only as closely as a machine's sans-serif
matches Helvetica.** A PDF has no `text-anchor`, so `io.plot.pdf` measures
labels itself with the exact Adobe metric; the SVG asks for `sans-serif` and
lets the renderer measure whatever that machine has.

**`plot_write_html_refresh` is how a running solve is watched today.** A solve
that rewrites the same file every few steps is watched by a page that reloads
itself. Its costs are real and worth knowing: a reloading page loses scroll
position and zoom on every update, it rewrites the whole document however
little changed, and - since there is no `rename` and no `flush` - it can be
read while it is being written, a window one write call wide rather than zero.
The whole document goes out in **one** call, which is what keeps that window
to one write.

## A run you can step through

A solve that evolves produces a plot per step. A **film** keeps them and writes
one page with play, pause and a slider.

```buchar
import io.plot.listplot;
import io.plot.film;

var reel: film = film_new(plot_options(
    title = "u_t = u_xx", xlabel = "x", ylabel = "u(x, t)",
    xmin = 0., xmax = 1., ymin = -0.05, ymax = 1.05),
    film_options(interval_ms = 60));

for step in range(nsteps):
    # ... advance the solve, leaving the level in `u` ...
    var frame: plot = film_plot(reel);
    plot_add(ref frame, grid, u, curve_style(width = 2.), "computed");
    let kept: bool = film_frame(ref reel, frame);
::

print(film_count(reel), film_dropped(reel));
let page: canvas_status = film_write(reel, "run.html");
print(film_ok(page));                        # true
```

**The film's `plot_options` govern the whole run.** The axes, grid, ticks and
legend are drawn **once**, and every frame is mapped through that one frame of
reference. A frame therefore contributes its series and its epilog and nothing
else. `film_plot(fl)` hands back a plot already carrying those options, so a
frame never has to restate them and cannot disagree with the furniture.

Two consequences follow, and both are deliberate:

- **A frame costs only its own data.** The furniture is not repeated, which is
  most of what a film would otherwise cost.
- **The range covers every frame**, taken over all of them at once. A curve
  that grows does not drag the axes about under it. Where the quantity
  *decays*, name an explicit range: an autoscaled film renormalises the peak at
  every step and shows a pulse that never shrinks.

The legend names the **first** frame's series, because it is drawn once.

### `film_options`

| Field | Default | Meaning |
| --- | --- | --- |
| `max_frames` | `600` | How many frames the page may hold. |
| `max_points` | `300000` | How many data points in total. |
| `interval_ms` | `80` | Milliseconds between frames while playing. |
| `replay` | `true` | Whether play restarts at the end. |

**The budget is not optional**: a page a browser cannot open is not a result.
A frame costs roughly 13 bytes per point as coordinate text, so the defaults
come to about four megabytes. A film at either limit keeps what it has,
answers `false` from `film_frame`, counts the refusal in `film_dropped`, and
states the count on the page itself. `film_count` and `film_points` report what
was recorded.

**The page draws nothing.** Every line, tick and curve in it was produced by
`io.plot.listplot`. The page's script sets `display` on one group at a time and
computes no geometry, so what a reader opens is the geometry the program
computed rather than a recipe a browser must run to produce one. A film with no
frames is still a document, and carries no controls.

Space plays and pauses; the arrow keys step one frame.

## The display list

`plot_display_list(p)` answers the `list[graphic]` both writers consume. Three
functions expose it in the layers a film needs, and concatenating them in order
is exactly the whole list:

| Call | Contents |
| --- | --- |
| `plot_underlay(p, f)` | Background, panel, axes, grid and their labels. |
| `plot_layer(p, f)` | The data and the epilog, bracketed by the clip. |
| `plot_overlay(p, f)` | The legend. |

`plot_make_frame(p)` answers the `plot_frame` they map through - the panel in
pixels and the data window together. A `graphic` carries a `kind` from
`g_line`, `g_point`, `g_text`, `g_rect`, `g_poly_begin`, `g_poly_point`,
`g_poly_end`, `g_clip_push` and `g_clip_pop`. A polyline is a **run** in the
list rather than one entry, because a flat record cannot carry a variable
number of vertices.

`io.plot.canvas` also exports `canvas_text_width(text, size)`, the exact Adobe
Helvetica advance metric, and `canvas_num(value, digits)`, which formats from
integers. Use the latter for any format that rejects exponent notation: `str`
on a float is `%g`, so it answers `1e+06` at and above a million, which a PDF
content stream refuses.

## Limits

- **No function may be plotted directly.** The caller samples; see *The idea in
  one page*.
- **Colours are `#rgb` or `#rrggbb`.** A CSS colour *name* is passed through to
  SVG but is not recognised by the PDF writer, which leaves such a primitive
  unpainted rather than guessing.
- **PDF labels are ASCII.** The base-14 encoding covers 32..126; the metric
  charges anything else the digit width.
- **There is no raster backend.** A PNG would have to rasterise glyphs, and the
  base-14 argument that makes PDF cheap has no raster analogue. A browser or
  Inkscape converts the SVG for everyone who needs one.
- **There is no contour, heatmap or surface.** Those need a
  scalar-to-colour map, a level-set search and a projection.
- **A film is not a video.** An `.mp4` or `.gif` is `ffmpeg` over frame files.

## See also

- [Language guide](../overview/buchar_ai_guide.md) - plotting and films in the
  guide's own form.
- `examples/buchar/data/05_plot_a_solution` - the three documents from one
  drawing.
- `examples/buchar/pde/10_fdm_evolution_film` - a solve filmed step by step.
