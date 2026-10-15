<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A first plot

The standard module `io.plot.listplot` draws curves through points the
program has computed and writes the plot to an SVG file, a vector image that a
web browser displays.

## The program

```buchar
import io.plot.listplot;

# The program samples the curves itself: point i is (t[i], y[i]).
let samples: int = 60;
var t: vector[float, samples];
var sine: vector[float, samples];
var cosine: vector[float, samples];
for i in range(samples):
    t[i] = float(i) * 2. * pi / float(samples - 1);
    sine[i] = sin(t[i]);
    cosine[i] = cos(t[i]);
::

# Options and styles are records: name only the fields you change.
var p: plot = plot_new(plot_options(title="sine and cosine", xlabel="t",
                                    ylabel="value", xmin=0., xmax=2. * pi,
                                    ymin=-1.2, ymax=1.2));
plot_add(ref p, t, sine, curve_style(width=2.), "sin t");
plot_add(ref p, t, cosine, curve_style(dash="6,3"), "cos t");

# Writing answers a canvas_status; plot_ok says whether the file arrived.
let path: string = "sine_and_cosine.svg";
let written: canvas_status = plot_write_svg(p, path);
print("wrote", path, plot_ok(written));
print("exists:", exists(path));

# A folder that does not exist is a status too.
let nowhere: canvas_status = plot_write_svg(p, "no_such_folder/plot.svg");
print("missing folder:", plot_ok(nowhere));
```

It prints:

```text
wrote sine_and_cosine.svg true
exists: true
missing folder: false
```

## How it works

- `import io.plot.listplot;` brings in the plot type and the functions that
  build and write it.
- The program samples the curves itself, into vectors. There is no form that
  takes a function and samples it for you.
- `plot_new(plot_options(...))` starts a plot. `plot_options` is a record
  whose every field has a default, so the call names only the title, the axis
  labels and the range. Construct it like this: a record declared with
  `var o: plot_options;` is zeroed instead, and a zero width draws nothing.
- `plot_add(ref p, t, sine, style, "sin t")` adds a curve: point `i` is
  `(t[i], sine[i])`, and the last argument is its label in the legend.
- `curve_style(width=2.)` draws a thicker line and `curve_style(dash="6,3")`
  a dashed one. A style that names no `colour` takes the next colour of a
  built-in palette, so the two curves differ.
- `plot_write_svg(p, path)` writes the file and answers a `canvas_status`;
  `plot_ok` turns it into a `bool`. `exists(path)` asks whether a file is
  there.
- The writer does not create folders: a path into one that does not exist
  answers a status that is not `ok`, as `no_such_folder/plot.svg` shows.

## Activity

Add a third curve, `sin(2. * t[i])`, with `curve_style(marker=3.)`, which
draws a dot of radius 3 at every point, and give `plot_options` the field
`legend=false`. Open the SVG in a browser: the dots are there and the legend
is gone.

## See also

- [Ranges, annotations and formats](02_ranges_and_formats.md)
- [Numbers in a text file](../17_files_and_data/01_numbers_as_text.md) -
  paths and statuses.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - plotting computed
  data.
