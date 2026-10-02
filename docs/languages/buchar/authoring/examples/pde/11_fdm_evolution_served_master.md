<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/11_fdm_evolution_served.md","example":"examples/buchar/pde/11_fdm_evolution_served"} -->
# Watching a solve while it runs

The heat equation of [the film example](10_fdm_evolution_film.md) is solved once
more, with the same model. This time the program keeps nothing: it answers a
browser on the same machine while the arithmetic is still going, and the page
redraws the curve after every step. A film is a record of a run; a served run is
a window into one.

## What it demonstrates

- `io.plot.serve`, with `serve_poll`, `serve_linger` and `serve_finish`.
- A caller loop that polls the browser faster than it steps the solution.
- A program that adapts its own pace to whether anyone is looking.
- Command-line options read before anything is printed: `--wait` and
  `--launch-browser`.

## Why the page stays put

A page reloaded by a refresh is a new page every time, so its scroll position and
zoom go with it - exactly what a reader watching a boundary layer form cannot
afford to lose. Here the page stays put and only the drawing inside it is
replaced, so a reader who has zoomed into one boundary keeps that view for the
whole run.

The page draws nothing itself. What crosses the socket is the same SVG
`io.plot.listplot` writes to a file, and the script in the page only puts it in
place.

## One revision per step, many polls per step

`serve_poll` advances the revision, and the page fetches a new drawing when it
moves, so one step is one thing the reader sees. The browser also has to be
answered between steps, or it waits on a socket nobody is reading; `serve_linger`
answers without advancing anything. The run therefore plays at a pace the program
chooses rather than at whatever speed the arithmetic happens to take.

## Every wait is bounded

Nothing here may wait on a person who is not there. The program waits one second
for a first request. If none arrives it runs the solve flat out and exits; if one
does, it paces the run at about sixteen frames a second and holds the last frame
for half a minute afterwards. A reader who arrives late still gets a movie,
because the pacing is switched on by the first request wherever in the run it
turns up.

`--wait` raises the first wait to thirty seconds, long enough to copy the printed
address into a browser by hand, and changes nothing else. `--launch-browser`
opens the page itself through the Windows command processor, and implies the long
wait.

## Who can reach the port

The socket is bound to `127.0.0.1`, so nothing off the machine can reach it - but
every process on the machine can, including every browser tab already open. So
the port is chosen afresh on each run, every request must carry the token this
run minted, a request whose `Host` does not name this address is refused, and
only GET is answered. Nothing a browser can send changes anything in the program.

## The model and the program

<!-- example-source {"file":"config.bu"} -->

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- --launch-browser
```

The program prints the problem settings and then the address to open, in the
form `http://127.0.0.1:<port>/?t=<token>`, and the page plays the 200 steps to
`t = 2` with the exact solution dashed underneath. Run with no option, it waits
one second, finds nobody watching, runs flat out and reports a worst error of
3.4e-5 against the manufactured solution, the number of requests it answered and
refused, and 200 revisions.

Because every run serves on a different port behind a different token, no two
consoles are the same, and this example keeps no recorded console or figure: a
kept one would be an address nobody can open. [The film
example](10_fdm_evolution_film.md) is the same computation written to a file,
with its results kept.
