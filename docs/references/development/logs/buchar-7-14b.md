<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-14B - pinning the (x, y) mapping of a plotted curve

**Commit:** `3b6f8890` (2026-09-23)

A follow-up to `BUCHAR/7-14`, opened on a suspected design flaw in `plot_add`:
that a curve carried ordinates alone and took its abscissae from the position
of each sample. It did not. `plot_add` has always taken two independent
vectors, `_series_len` pairs them element by element up to the shorter, and
`_draw_series` maps `item.x[i]` and `item.y[i]` through `_mapx` and `_mapy`
separately. Nothing in `io/plot/` ever substitutes an index for an abscissa,
so no revision to the data shape was needed and none was made.

What the suspicion did expose is that the phase's evidence could not have
refuted it. `t1108` counts the elements of the document and `t1109` counts the
pieces a broken curve splits into; neither reads a coordinate. Both would pass
unchanged against a library that plotted `y` against `0, 1, 2, …`. The two
places a reader meets the API — the `t1108` call site and the guide's example —
both sample a uniform grid into `t` or `xs`, which is exactly the shape an
index would produce, so the API's one load-bearing property was visible nowhere.

## What was built

`t1110_plot_xy_control` reads the coordinates back. It prints each curve's
`points` attribute verbatim, so the golden *is* the mapping from data to
pixels, and asserts four properties of it that an index cannot produce:

- **A closed circle**, sampled every 45 degrees. Its abscissae rise, fall,
  repeat, and return to the one they started at; the printed run begins and
  ends with `376,142`.
- **Three curves over one `y` vector** and three different `x` vectors — uneven
  spacing, a compressed shift, and a reversal. All three share the pixel column
  `244, 193, 91, 40` and differ in every row, which is the independence of the
  two vectors stated as a number.
- **Unequal steps map to unequal gaps**, in proportion: `x` steps of
  `0.5, 1.0, 0.5` give pixel gaps of `76, 152, 76`.
- **The range is in the caller's units.** Autoscaled over `x = 100, 200, 400`,
  the axis is labelled `100`..`400` and the middle sample lands one third of
  the way from the first to the last (`85.82 → 177.94 → 362.18`), not halfway.

The frame is fixed wherever a coordinate is asserted, so the numbers are
arithmetic rather than a padding rule: the default margins put the panel at
x 72..376 and y 40..244 inside a 400x300 document, and a range of -1..1 on both
axes puts the centre at `224,142`.

The min-length pairing rule is not re-asserted here; `t1109` already pins it.

The guide gained one bullet under *Plotting computed data*, stating the pairing
rule and that abscissae need not be evenly spaced, increasing, or distinct.
The section previously described what `plot_add` is given but never what it
does with it, which is the gap the whole phase came from.

## Files changed

- `tests/buchar/cases/compile/t1110_plot_xy_control/main.bu` - new.
- `tests/buchar/cases/compile/t1110_plot_xy_control/expected.stdout.txt` - new.
- `docs/languages/buchar/authoring/language_ai_guide_master.md` - one bullet.

No library, compiler, or canonical language input was touched.

## Generated files regenerated

- `docs/languages/buchar/overview/language_ai_guide.md`, via
  `python tests/docs/render_snippet_docs.py`.
- `out/docs/phase_index.md`, via `python tests/docs/generate_phase_index.py`
  (untracked).

## Validated

- `test.py update buchar compile --case t1110_plot_xy_control --write-missing
  --build dev` - golden written under parity.
- `test.py run buchar compile --strategy parity --filter t1110 --build dev` -
  1/1.
- `test.py run buchar compile --strategy parity --jobs auto --build dev` -
  1183/1183.
- `python tests/docs/validate_agent_docs.py` - pass.

## Remaining risk

The golden carries rendered pixel coordinates, so it is deliberately the most
fragile case in `io/plot/`: any change to `_make_frame`, `_mapx`, `_mapy`, the
default margins, or `svg_num`'s rounding moves it. That is the point — those
are the functions whose silent change would make a plot lie — but a phase that
edits one updates this golden by intent rather than by accident.

The diagonal samples of the circle use a literal `0.70710678` rather than a
computed root, so the case pins the library's arithmetic and not the platform's
`sqrt`.
