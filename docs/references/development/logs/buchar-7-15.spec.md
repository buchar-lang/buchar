<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-15 - the live and animated plot

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, gated.** DG-7-15-A through DG-7-15-C are unresolved.

## What is asked

`BUCHAR/7-14` made a plot of data a program already holds. This phase makes a
*running* program watchable and a *finished* run sendable - the two halves of
what an evolutionary solve needs and a static document cannot give it.

## What 7-14 leaves in place

The geometry is a BUCHAR value rather than a rendered artefact, so nothing here
revisits scales, ticks, styles or the epilog. A frame is a `plot`; this phase
decides only how frames are stored, transported and stepped through.

**One piece of this phase landed early and should be read as inherited rather
than planned.** `plot_write_html_refresh(p, path, seconds)` emits a page
carrying `<meta http-equiv="refresh">`, so a solve that rewrites the same file
is already watchable today. It shipped inside `7-14` although DG-7-14-D had
deferred it - three lines in the HTML prologue, covered by `t1108` and the
language guide, but not what that gate decided. What it does *not* solve is
listed under DG-7-15-C, and is the reason the phase exists anyway.

## The two halves

**Serving.** The program answers the page over a loopback port, so an update
carries new points rather than a whole document. This is the only route by
which scroll position, zoom, and a hover readout survive an update, because a
page reloaded by `<meta refresh>` is a new page. It needs `BUCLE/NETWORKING`,
which supplies the socket fragment, plus a BUCHAR surface over it. The HTTP
framing itself is string work and belongs here rather than in the fragment.

**The player.** Every frame's geometry in one self-contained page, with play,
pause, and a slider. It needs nothing that does not exist: a frame is already a
document this library can produce, and the page is the same HTML wrapper with
an array of them. A server cannot be emailed, and a result that cannot be sent
is not finished - so this half is the deliverable even though the other half is
the more interesting engineering.

The player half can land first and independently. If it does, the phase has a
shippable result before `BUCLE/NETWORKING` is anywhere.

## Decision gates

### DG-7-15-A - what a frame is, and how many a page may hold

A frame stored as rendered SVG is simple and large; a frame stored as its
coordinate arrays is compact and needs the page to draw. The second reopens the
question `DG-7-14-A` settled against JavaScript, and the answer may legitimately
differ here, because a player without a renderer in the page cannot interpolate,
scrub smoothly, or hold a long run. Whichever is chosen, a frame budget belongs
in the options record: a thousand frames of a thousand points is not a page.

### DG-7-15-B - what the caller's loop looks like

A solve calls something once per step. `plot_frame(ref film, p)` accumulating
into a film, and `film_write(film, path)` at the end, is one shape;
`plot_serve_poll(ref server)` answering whatever is pending is the other, and
the serving half needs the second regardless. The gate is whether one surface
covers both, or whether recording and serving are two objects a caller may use
together.

### DG-7-15-C - what happens when there is no port

Serving can fail for reasons a numerical program should not care about: a port
in use, a firewall, a machine with no loopback configured. The refresh wrapper
inherited from `7-14` is the obvious fallback, and the gate is whether it is
automatic or asked for. Stating the defects it has is the point of the gate:
a reloading page loses scroll position and zoom on every update, rewrites the
whole document however little changed, and - since there is no `rename` and no
`flush` - can be read while it is being written, a window one `writebytes` call
wide rather than zero.

## Stages

- **S0 - decisions.** DG-7-15-A through DG-7-15-C.
- **S1 - the player.** Frame accumulation, the self-contained page, and its
  controls. Independent of everything below.
- **S2 - the surface over the socket fragment.** Blocked on
  `BUCLE/NETWORKING`.
- **S3 - serving a plot.** HTTP framing, the poll call, the page that asks.
- **S4 - corpus.** A harness case per half, one example built on `pde.fdm`'s
  time evolution, and the guide section.

Excluded: a real `.mp4` or `.gif`, which is `ffmpeg` over frame files and is a
documented recipe rather than module code; and any interactivity beyond what
serving makes free.

## Validation

```powershell
cmake --build --preset build-llvm-mingw-release-dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
python tests/examples/check_examples.py --build dev
```

A served page cannot be asserted from stdout. The harness case for S3 drives
the program's own poll call against a client written in the same program, so
the test needs no browser and no second process.
