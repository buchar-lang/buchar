<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-17 - the served plot

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open, ungated, blocked on `BUCHAR/5-31`.** `DG-7-15-A` through `-C`
are resolved in `docs/languages/buchar/design_visions_and_plans.md` and this
phase inherits them rather than reopening them.

## What is asked

`BUCHAR/7-15` shipped the player: `io.plot.film` puts a whole run in one page
that can be emailed. What it deferred is the other half - the program answering
a page over a loopback port while it runs, so an update carries new points
rather than a whole document. That is the only route by which scroll position,
zoom and a hover readout survive an update, because a page reloaded by
`<meta refresh>` is a new page.

## What blocks it

**A BUCHAR library module cannot hold or receive a socket handle**, so
`io.plot.serve` cannot exist in any shape: a bare handle as a module parameter
or return is refused, and a `server` record carrying one is accepted and then
miscompiles. This is not a missing surface - `BUCHAR/1-39` shipped `listener`,
`connection`, `net_status` and the byte and text transfers, and they work.

**That defect is `BUCHAR/5-31`, not this phase.** It is general to
`TypeKind::Resource` and reaches any module exposing a record with an open
`file`, reader or writer in it, so it is owned by a phase of its own rather
than carried as a stage of a plotting one. Its specification has the mechanism,
the measurements and the cases:
`docs/references/phases/buchar-5-31.md`.

This phase needs `5-31`'s **S1** - the descriptor materialised, so a record
carrying a handle genuinely crosses. `5-31`'s S0 alone, which converts the
miscompile into a refusal, does not unblock it; it only makes the wall visible.

## Stages

Every stage is blocked until `BUCHAR/5-31`'s S1 lands.

- **S1 - the surface.** `io.plot.serve` over the socket surface: a server
  object, the poll call, and the HTTP framing, which is string work.
- **S2 - the page that asks.** What the browser requests and what it does with
  the answer, without moving geometry into it.
- **S3 - corpus.** A standalone checker, the guide section, and the reference
  page's serving half.

## What the inherited gates already decide

**`DG-7-15-B`** - recording and serving are two objects. `io.plot.film` and
`io.plot.serve` are peers used together, not one surface; a caller wanting both
writes two lines per step.

**`DG-7-15-C`** - the fallback is asked for, not automatic. A program that
cannot serve branches to `plot_write_html_refresh` itself. A silent fallback is
refused on its own terms: the two regimes need different caller loops, one
polling and one rewriting a file, so a silent fallback leaves the loop wrong in
whichever case it did not get.

**`DG-7-15-A`** - the page draws nothing. Whatever serving adds, the geometry
stays in BUCHAR where the harness can read it.

## Contracts of the socket surface

Two shape the serve loop and are worth reading before designing one:

- **`accept` answers immediately** and `net_would_block` is its ordinary
  answer, so a solve polls once per iteration and never waits for a browser.
- **A transfer reports what moved**, not what was asked for, so every send is a
  loop over an offset. A response written with one call and no loop will
  truncate under load and pass every small test.

## Validation

```powershell
cmake --build --preset build-llvm-mingw-release-dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
python tests/examples/check_examples.py --build dev
```

**The served-plot test is a standalone checker, not a compile case.** The
fragment exposes `listen`, `accept`, `receive`, `send`, `shutdown_send` and
`close`, and no `connect` at all, deliberately - so a BUCHAR program cannot
originate a connection and cannot be its own peer. `BUCHAR/7-15`'s
specification proposed driving the poll call "against a client written in the
same program", and that is not possible. The arrangement that works already
exists: `tests/runtime/check_buchar_socket.py` compiles a BUCHAR program, runs
it as a process, and drives it from a Python client thread whose ordering the
audit controls. Copy that.

The two compile cases for the crossing itself - a record with a `file` field,
and one with a socket - are `BUCHAR/5-31`'s, not this phase's.
