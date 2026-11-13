<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Plotting Reference

This page is the reader's guide to `io/plot/`, the standard-library modules
that turn computed data into a document. It expands what the examples under
`examples/buchar/data/` and `examples/buchar/pde/` demonstrate into the full
surface, and says where the boundaries are.

Import `io.plot.listplot;` for plots, `io.plot.film;` for a run of them as one
page, and `io.plot.serve;` to answer a browser while the run is still going.
The writers answer a `canvas_status`, and telling its failures apart needs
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
| `io.plot.serve` | A loopback HTTP server that answers a browser while the solve runs. |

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
| `copyright`, `licence` | `""` | The terms the written document states, as the SPDX tags `SPDX-FileCopyrightText` and `SPDX-License-Identifier`. Empty writes no tag. |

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

**A document states its terms when the options carry them.** Every writer
(SVG, HTML, the film page and PDF) puts `copyright` and `licence` near the top
of the file as the two SPDX tags, in the format's own comment syntax: an XML
comment before the SVG root or after the HTML doctype, and a `%` line after
the PDF header. A licence identifier such as `"CC-BY-4.0"` names the terms
without restating them. No licence is assumed, because a figure belongs to
whoever wrote the program that drew it.

```buchar
var p: plot = plot_new(plot_options(title = "decay",
    copyright = "2026 A. Author", licence = "CC-BY-4.0"));
# the SVG then begins:
# <!-- SPDX-FileCopyrightText: 2026 A. Author -->
# <!-- SPDX-License-Identifier: CC-BY-4.0 -->
```

`svg_notice(ref s, copyright, licence)` writes the two comments into a sink,
for a page that is assembled by hand. `pdf_document_with_notice` is
`pdf_document` with the two values as its last parameters.

**`plot_write_html_refresh` is how a running solve is watched today.** A solve
that rewrites the same file every few steps is watched by a page that reloads
itself. Its costs are real and worth knowing: a reloading page loses scroll
position and zoom on every update, it rewrites the whole document however
little changed, and - since `rename` never replaces an existing file and there
is no `flush` - it can be read while it is being written, a window one write call wide rather than zero.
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

## A run you can watch

A film is a page that can be emailed; it is written when the run is over. The
other case is a run still going, watched from a browser on the same machine -
and there the page must not be *replaced*, because a replaced page has lost
its scroll position and its zoom. `io.plot.serve` answers that browser.

```buchar
import io.plot.listplot;
import io.plot.serve;

var watch: server = serve_start(serve_options(title = "u_t = u_xx"));
if serve_ok(watch):
    print(serve_url(watch));      # http://127.0.0.1:<port>/?t=<token>
else:
    print(serve_why(watch));
::

for step in range(nsteps):
    # ... advance the solve, leaving the level in `u` ...
    var frame: plot = plot_new(style);
    plot_add(ref frame, grid, u, curve_style(width = 2.), "computed");
    let answered: int = serve_poll(ref watch, frame);
::

serve_finish(ref watch);          # the page says the run is over
for k in range(2000):
    let extra: int = serve_linger(ref watch, frame);
::
let closed: bool = serve_stop(ref watch);
```

**One poll per step, and it never waits.** `accept` answers immediately and
"nothing there" is its ordinary answer, so a poll with no browser attached
costs one call and renders nothing. The drawing is produced only when something
asks for it, so a served solve that nobody is watching pays almost nothing.

**The revision is what the page watches.** It advances once per `serve_poll`,
and the page fetches the drawing only when it has moved. The consequence is
worth stating plainly: **the page updates no faster than the solve polls.** A
step that takes a minute is a page that updates once a minute, and there is no
arrangement here that changes that - this server speaks only when it is called.

**The page draws nothing**, exactly as a film's page does not. It fetches the
SVG this library produced and puts it into one element. There is no scale, no
tick rule and no path builder in its script, so it cannot place anything
`io.plot.listplot` would not have placed, and a test reads the geometry out of
the response as it reads it out of a file.

**Recording and serving are two objects.** A caller that wants both writes two
lines per step. A film has a budget and a server runs unbounded, so a
film-backed server would be bounded by nothing.

**The fallback is asked for, not automatic.** If the port does not open,
`serve_ok` answers `false` and the caller branches - to
`plot_write_html_refresh` or to nothing. There is no silent substitution,
because the two regimes need different loops: one polls, one rewrites a file,
and a substitution made behind the caller's back leaves the loop wrong in
whichever case it did not get.

### `serve_options`

| Field | Default | Meaning |
| --- | --- | --- |
| `port` | `0` | `0` asks the platform for a free port. A named port is answered or refused. |
| `backlog` | `8` | Connections the platform may queue. |
| `token` | `""` | Empty mints one for this run. |
| `poll_batch` | `2` | Waiting connections one `serve_poll` answers before returning. |
| `read_grace` | `0.25` | Seconds one exchange may wait for its request. |
| `send_grace` | `5.` | Seconds one response may take to go out. |
| `read_rounds` | `200000` | Syscall ceiling on one quiet stretch of a read. |
| `send_rounds` | `2000000` | The same for a send. |
| `drain_rounds` | `400` | Polls spent waiting for the peer to close. |
| `max_request` | `8192` | Bytes of request head accepted before 431. |
| `interval_ms` | `400` | How often the page asks whether anything changed. |
| `title` | `""` | The page's heading. |

`serve_port`, `serve_token`, `serve_revision`, `serve_served` and
`serve_refused` report what happened. A `serve_refused` above zero means
something asked and was turned away.

### What the port is, and what guards it

This is the only part of the standard library that opens a port, so the
reasoning is set out rather than assumed.

**Nothing off the machine can reach it.** The runtime's listen door takes no
address argument at all, so `127.0.0.1` is the shape of the call rather than a
check inside it and no BUCHAR program can bind another interface. A loopback
bind raises no firewall prompt, and the socket surface has no `connect`, so a
program built on it cannot originate a connection anywhere.

**Loopback is not an authentication boundary.** Every process on the machine
reaches the port, including every browser tab the user has open, and on a
machine several people are logged into that includes another user's processes.
Four things follow, and all four are defaults:

- **The port is ephemeral.** A fixed port is findable by a page that scans, and
  collides with a second copy of the program.
- **Every request carries the run's token.** A page in another tab can send a
  request to this port but cannot read the answer without it.
- **The `Host` header must name this address.** Without that check a remote
  site can re-point its own name at `127.0.0.1` after its page has loaded -
  DNS rebinding - and the browser then treats the answer as same-origin and
  lets the site read it. A request carrying an `Origin` from anywhere else is
  refused too.
- **Only `GET` is answered.** No request changes anything: a browser cannot
  stop the solve, set an option or write a file, so a request forged by another
  page has nothing to forge.

**What it does not defend.** Anything that can already run code as this user can
read the token out of the program's own output. A local process can also make
the solve slower, by connecting and saying nothing or by asking for the drawing
in a loop - neither reads anything and neither changes anything, and a peer
that can already run code on the machine has cheaper ways to slow it down.
Asking for a fixed `port` or a constant `token` gives up the first two defences
above; do it only when a bookmark is worth it.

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
- **A served page has no hover readout and no zoom control.** It has the
  transport those would need; the readout itself is not built.
- **A server answers one request per connection** and closes it. There is no
  keep-alive, no compression and no HTTPS, and none is reachable over loopback
  from a page this library wrote.

## See also

- [Language guide](../overview/buchar_ai_guide.md) - plotting and films in the
  guide's own form.
- `examples/buchar/data/05_plot_a_solution` - the three documents from one
  drawing.
- `examples/buchar/pde/10_fdm_evolution_film` - a solve filmed step by step.
- `examples/buchar/pde/11_fdm_evolution_served` - the same solve watched
  live instead, paced for a reader and holding its last frame afterwards.
