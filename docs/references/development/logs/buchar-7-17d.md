<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-17D - `--launch-browser`, the half of 7-17C that had no surface

**Commit:** `6cd6e864` (2026-09-29)

`BUCHAR/7-17C` was asked for two flags and shipped one. The second needed a way
to start a program, which BUCHAR did not have; `BUCHAR/1-43` gave it one, and
this phase spends it. `examples/buchar/pde/11_fdm_evolution_served` now opens
its own page.

It is one `run` call, which is what `buchar-1-43.spec.md` predicted under *What
this unblocks*, down to the four arguments. Nothing below the example changed:
no grammar, no canonical JSON, no emitter, no template, no stdlib module.

## The call is short; the three things it must not do are the content

**`run` WAITS, so what it starts must not.** This is the constraint that
decides the whole shape. `run` is synchronous - it exists to hand back an exit
code - so a program that named a browser directly would sit inside the call
until the reader closed the tab, and the solve the tab was opened to watch
would never start. `cmd /c start` returns as soon as the browser process
EXISTS, so the command processor is not in this call as a convenience or as a
way of getting a PATH search; it is in it because it is the thing that returns.
A surface offering a background child would let the browser be named directly.
This one does not, and `start` is the substitute.

**Nothing searches, and BUCHAR cannot read an environment variable.** DG-SYS-D
gave `run` a path and no lookup, which is right, and the consequence lands
here: the command processor has to be named in full, and `%SystemRoot%` is not
readable from BUCHAR, so the one place it almost always is gets hardcoded. That
would be a silent portability defect if it were left implicit, so it is probed
with `exists` and reported: a machine that keeps Windows elsewhere gets a line
saying so and the run continues, with the URL the program printed two lines
earlier still on screen. This is the corpus's first program to depend on an
absolute system path, and stating it in a diagnostic is the cheapest way to
keep that dependency from looking like a language limitation.

**The empty title is defensive rather than load-bearing, and the comment now
says which.** `start` reads a QUOTED first argument as a window title, and the
runtime quotes an operand only when it contains a separator - so for the URL
`serve_url` actually mints, `start <url>` and `start "" <url>` behave the same
and the empty argument changes nothing observable. It is kept because the
example must not depend on that: a URL that ever contained a space would be
quoted by `quote_argument`, would become a window title, and would open
nothing. The first draft of this comment claimed the empty title was what made
the call work at all; that claim was not tested and is not true of any URL this
module produces, so it was corrected before the phase closed rather than left
as a plausible-sounding invention in an example a reader is meant to copy.

## `--launch-browser` implies `--wait`, derived after the loop

7-17C's rule was one fact derived once: the loop sets `patient` and
`watch_seconds` is computed from it, so an option and its consequence cannot
drift. A second option that also wants the long deadline is the first test of
that rule, and it passes by extending the derivation rather than the loop -
`if launching: patient = true` sits between the loop and `watch_seconds`, so
neither option depends on the order the two were typed in, and the hint
`if not patient` suppresses itself without learning a second name.

The implication is not a convenience. Thirty seconds was chosen in 7-17C as the
time a person needs to start a browser cold, and `--launch-browser` starts one
cold by definition - requiring `--wait` beside it would be an option that
reliably fails without another option. A failed launch keeps the long wait too,
which is correct rather than an oversight: the operator who passed the flag is
present, has the URL, and may still paste it.

## What an unattended run pays: nothing

`check_examples.py` passes no options, so `launching` is false, `open_in_browser`
is never called and `exists` is never evaluated. The unattended path is
byte-identical to 7-17C's apart from one added hint line, and still runs in
1.08 s. That is the property the whole option surface is built around, and it
is why the launch is a call site guarded by a flag rather than anything
resembling a default.

## Files changed

* `examples/buchar/pde/11_fdm_evolution_served/main.bu` - `open_in_browser`,
  the second option in the argument loop, the `launching` implication, the
  guarded call site, the extended hint, and the header and `# Output:` prose.
* `examples/README.md` - a paragraph on the flag under *An example that waits
  for you*.
* `docs/todo.md` - the `7-17D` queue entry, added and removed with this log.

## Generated files regenerated

None. No canonical grammar, AST, semantic or lowering input was touched, and no
emitter or template. `out/docs/phase_index.md` was regenerated, as it is
untracked and generated.

## Validated

Dev tree, `bucle.exe` of `out/build/llvm-mingw-release-dev-win`. Every artifact
under `local/out/`; the negative variants built from copies under
`local/playground/buchar/7-17d/`.

* No options - 1.084 s wall, exit 0, `waiting up to 1 s`, both hint lines. The
  checker's path is unchanged.
* `--launch-browser` - **a real browser opened the page.** 42.5 s wall, exit 0,
  `a browser was asked for that page`, `a reader is watching - pacing the run
  for them`, 204 requests answered, 200 revisions, 1 refused, and the last
  frame held. The refusal is the browser's own `/favicon.ico`, which carries no
  token; `--wait` with a pasted URL produces it too.
* **Negative-tested three ways**, each built from a patched copy, run, and the
  patch discarded:
  * the probed path pointed at `absent_7_17d.exe` - `no browser started -
    C:\Windows\System32\absent_7_17d.exe is not on this machine`, then the
    **30 s** wait, then a normal solve and exit 0. Both halves matter: the
    guard fires, and the implied patience survives a failed launch.
  * the child's arguments replaced with a command that fails - `no browser
    started - the command processor answered 1`, same continuation. The
    `code != 0` arm is reachable and does not abort the run.
  * both options in both orders against the failing build - identical output,
    which is what the after-the-loop derivation exists to guarantee.
* `--waitt`, `--launch-browserr`, `--launch_browser` - each named as an unknown
  option and each followed by the 1 s wait. A typo cannot buy the long wait or
  a browser.
* `--heaptrc`: unattended `allocs=744881 frees=744881 live=0`; the failed
  launch `18249150/18249150/0`; **the real browser launch**
  `28920557/28920557/0`. The argument vector and the probed path leak nothing.
* `python tests/examples/check_examples.py --build dev --filter 11_fdm_evolution_served` - ok.
* `python tests/examples/check_examples.py --build dev` - **all 55 passed**, and
  the tracked `results/` trees came back byte-identical (`git status` shows only
  the three intended files).
* `python tests/docs/validate_agent_docs.py` - OK, with the queue entry present
  and again after it was removed for this log.
* `git diff --check` clean; both edited source files still pure ASCII, `main.bu`
  still CRLF and `README.md` still LF, as each was.

No compiler rebuild was needed or done: nothing below `examples/` changed.

## Remaining risk

* *The path to the command processor is hardcoded.* `C:\Windows\System32\cmd.exe`
  is right on almost every Windows machine and wrong on one that relocated
  `%SystemRoot%`. BUCHAR cannot read an environment variable, so there is no
  way to derive it; the probe turns the failure from a silent non-event into a
  console line, which is the whole of the mitigation. A `getenv` surface would
  fix it properly and is not this example's to add.
* *The success arm was verified on this machine only.* It opened this machine's
  default browser. Which browser, and whether a machine with no URL association
  at all reports through `start`'s exit code or silently, were not tested -
  `start` is documented to return 0 once it has handed off, so a machine with no
  association may well print `a browser was asked for that page` and show
  nothing. The URL is on screen either way.
* *The empty title is unreachable as a bug fix.* It protects against a URL
  containing a separator, and `serve_url` mints `http://127.0.0.1:<port>/?t=<16
  hex digits>`, which never does. It is kept as the correct spelling of the
  call, not as a tested path - stated here so a later reader does not go looking
  for the case it catches.
* *A console window may flash.* `cmd /c start` runs a command processor for a
  few milliseconds. Nothing appeared during this session's runs, but that is an
  observation about one machine's window manager rather than a guarantee.
* *Windows only*, as the surface it uses is. A POSIX port of this example would
  name `xdg-open` and no command processor at all, because `xdg-open` returns
  immediately and needs no `start` between it and `run`.
* *No corpus case covers the flag*, by the same rule that kept `BUCHAR/1-43`'s
  own starting cases out of the compile harness: the checker passes no options
  and there is no machine-independent browser. The three negative variants above
  are the evidence, and they were built and discarded rather than tracked.
