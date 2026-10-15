<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Ranges, annotations and formats

A plot with no range named takes one from its data, annotations are placed in
data coordinates, an axis can be logarithmic, and one plot can be written as
an SVG, a PDF or an HTML page.

## The program

```buchar
import io.plot.listplot;
import io.text.format;

# Radioactive decay with a half-life of 2 time units.
let samples: int = 41;
var t: vector[float, samples];
var amount: vector[float, samples];
for i in range(samples):
    t[i] = float(i) * 0.25;
    amount[i] = 100. * exp(-ln(2.) * t[i] / 2.);
::

# No range is named, so it is taken from the data and padded.
var linear: plot = plot_new(plot_options(title="decay", xlabel="t",
                                         ylabel="amount"));
plot_add(ref linear, t, amount, curve_style(width=2.), "N(t)");
let frame: plot_frame = plot_make_frame(linear);
print("x window", fmt_fixed(frame.xmin, 2), "..", fmt_fixed(frame.xmax, 2));
print("y window", fmt_fixed(frame.ymin, 2), "..", fmt_fixed(frame.ymax, 2));

# Annotations are placed in data coordinates.
plot_epilog_line(ref linear, 2., 0., 2., 50., "#999999", 1.);
plot_epilog_point(ref linear, 2., 50., 4., "#c0392b");
plot_epilog_text(ref linear, 2.3, 55., "half-life", "#c0392b", 12.);

# On a logarithmic axis an exponential decay is a straight line.
var logarithmic: plot = plot_new(plot_options(title="decay, log axis",
                                              xlabel="t", ylabel="amount",
                                              logy=true));
plot_add(ref logarithmic, t, amount, curve_style(colour="#2e8b57"), "N(t)");

# One plot, three documents.
print("svg ", plot_ok(plot_write_svg(linear, "decay.svg")));
print("pdf ", plot_ok(plot_write_pdf(linear, "decay.pdf")));
print("html", plot_ok(plot_write_html(linear, "decay.html")));
print("log ", plot_ok(plot_write_svg(logarithmic, "decay_log.svg")));
```

It prints:

```text
x window -0.50 .. 10.50
y window -1.72 .. 104.84
svg  true
pdf  true
html true
log  true
```

## How it works

- `plot_options` names no `xmin`, `xmax`, `ymin` or `ymax`, so the range is
  taken from the data and padded, so that no point sits on the frame.
- `plot_make_frame(linear)` answers a `plot_frame` record: the window the plot
  is drawn in. The data run from 0 to 10 in `t`, and the window from -0.5 to
  10.5.
- `plot_epilog_line(ref p, x0, y0, x1, y1, colour, width)`,
  `plot_epilog_point(ref p, x, y, size, colour)` and
  `plot_epilog_text(ref p, x, y, text, colour, size)` draw over the plot.
  Their positions are data coordinates, so the mark at `(2, 50)` sits on the
  curve at the half-life whatever the window is.
- `logy=true` makes the vertical axis logarithmic, on which an exponential
  decay is a straight line. `curve_style(colour="#2e8b57")` names a colour
  instead of taking one from the palette.
- `plot_write_svg`, `plot_write_pdf` and `plot_write_html` write the same plot
  as a vector image, a PDF and a web page that shows it. Each answers a
  `canvas_status`, which `plot_ok` checks.

## Activity

Give the logarithmic plot `ymin=1., ymax=100.` and print the `ymin` and `ymax`
of its `plot_make_frame`. On a logarithmic axis the frame holds base-ten
logarithms, so they are `0` and `2`.

## See also

- [A first plot](01_first_plot.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - `fmt_fixed`.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - plotting computed
  data.
