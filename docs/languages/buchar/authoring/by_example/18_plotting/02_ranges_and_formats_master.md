<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/18_plotting/02_ranges_and_formats.md"} -->
# Ranges, annotations and formats

A plot with no range named takes one from its data, annotations are placed in
data coordinates, an axis can be logarithmic, and one plot can be written as
an SVG, a PDF or an HTML page.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_18_ranges_and_formats/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_18_ranges_and_formats/main.bu"} -->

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

<!-- activity {"source":"tests/buchar/cases/compile/rbe_18_ranges_and_formats_activity/main.bu"} -->

## See also

- [A first plot](01_first_plot.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - `fmt_fixed`.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - plotting computed
  data.
