<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-17B - the reader 5-33 un-blocked, and a served run to watch

**Commit:** `6cf84df3` (2026-09-26)

`io.plot.serve`'s request reader fills a `ref string` out-parameter again, which
is what it wanted to be before `BUCHAR/5-33` existed to be worked around; and
`examples/buchar/pde/11_fdm_evolution_served` is the corpus's demonstration of
what the module is for - a solve watched in a browser while it runs.

## The simplification, and why it is one

`7-17` could not write `_read_head` in its plain form. A `ref string`
out-parameter appended to by the callee handed the caller a string whose length
was right and whose bytes were someone else's, so the reader returned a `_head`
record instead and carried fifteen lines explaining why. `5-33` repaired the
write-through and explicitly lifted the rule.

What came out: the `_head` type, its two field assignments, the local `buffer`
the record was assembled from, the `outcome` accumulator, the `reading` flag,
and the paragraph. What went in: three guard clauses returning out of a
`while true:`. The nesting drops from five levels to two, `serve.bu` loses 25
lines net, and the result matches `canvas_colour_rgb` - the library's own
existing `ref`-out-parameter shape, which never had the defect because a
`ref float` is not ARC-owning.

## The measurement, and the control it needed

**The restored shape is the one that was silently wrong**, so its correctness is
measured rather than argued. The control is the stable tree's own `bucle.exe`,
dated 2026-09-24 and therefore predating `5-33` by a day.

It cannot compile `serve.bu`. That binary also predates the socket surface, so
it refuses `net_ok`, `net_would_block` and `net_closed`, and there is no binary
anywhere in the tree that has sockets and lacks the fix. The control is
therefore built at the reader's SHAPE instead: `_read_head`'s loop with the
socket replaced by a list of 64-byte fragments, the same reset-then-append into
a `ref string`, the same guard clauses, the same terminator search.

| Probe, 2000 runs each | pre-`5-33` compiler | fixed compiler |
| --- | --- | --- |
| `t = ""; t = t + "ab"; t = t + "cd";` through a `ref string` | 2000 wrong | 0 wrong |
| `_read_head`'s shape over 28 fragments | 2000 wrong | 0 wrong |

**The failure signature is the one `7-17` described**, and reading it is what
makes the measurement worth having: the broken build answers `outcome = 2` with
`1733 == 1733`. The right number of bytes arrived and none of them were the
right bytes, so the terminator was never found and the loop ran out of input -
which upstream is a request that parses as a method that is not GET, and a
browser told 405 about one time in four.

**Deterministic rather than intermittent, and the reset is why.** `7-17`
measured 579 in 5000 for two appends. Adding the `text = "";` that makes the
parameter unambiguously an out-parameter adds a third write-through, and the
failure goes to 2000 in 2000. That is worth stating: the rate a defect of this
shape shows at is a property of how many times the reference is written, not a
property of the defect.

**Then the module itself, 4000 requests.** Every request is padded past the
1024-byte read chunk - 0, 700, 1500, 3000 and 6000 bytes of filler in rotation -
and sent in 64-, 300- and 1024-byte fragments with a pause between each, so the
reader's append loop runs many times per request. A request that arrives in one
`recv` appends once and could not see this defect at all.

**0 wrong answers in 4000.** Four requests were refused, and the server counted
all four: `served=3996 refused=4`, summing to exactly 4000. That is `7-17`'s
stated read-grace boundary under a client built to provoke it - a dropped
request that is counted, never a wrong answer - and not a new failure.

## The example

`examples/buchar/pde/11_fdm_evolution_served` is `10_fdm_evolution_film`'s
problem unchanged, down to sharing its `config.bu`: the same heat equation, the
same manufactured solution, the same check against it. Example 10 keeps every
level and writes one page you can send to somebody. This one keeps nothing and
answers a browser while the arithmetic is still going.

**Every wait is bounded and the two long ones are conditional.** The corpus
contract is that an example compiles, runs unattended and exits 0, and a program
that waits for a human does not obviously belong in it. The resolution is that
the waiting is governed by whether anyone came: the program polls up to ten
seconds for a first request, and if none arrives it runs the solve at full speed
and exits. Only once a request has arrived does it pace the run at 60 ms a frame
and hold the last frame for thirty seconds afterwards. A reader who arrives late
still gets a movie, because the pace is switched on by the first request
wherever in the run it turns up.

**The pause IS the serving loop**, and that is the one piece of technique the
example exists to teach. `serve_poll` advances the revision once per step, so a
step is what a reader sees; but the browser must be answered BETWEEN steps too,
or it waits on a socket nobody is reading. `pace` spends its wall clock calling
`serve_linger`, which answers without advancing anything. `7-17` recorded "the
page updates no faster than the solve polls" as the surface's one real
limitation; this is where a caller answers it, and it is a caller's business
rather than the module's.

**`print` reaches a console immediately and a pipe only at exit.** This was
found by the example failing to be drivable, and it is a fact about every
BUCHAR program rather than about this one: neither `print` nor `input` calls
`fflush`, so a URL printed before a wait is on screen at once in a terminal and
absent until the program ends if its output is redirected. Established rather
than assumed - a program printing `early`, busy-waiting four seconds, then
printing `late` was given a real Windows console and its screen buffer read from
outside at 1.5 s, where `early` was already present; through a pipe both lines
arrive together at exit. It is why `check_buchar_serve.py` passes its port and
token through files, and it is now stated in `examples/README.md`, because an
example that prints something a reader must act on DURING the run depends on it.

**The attended path is measured, not assumed.** A driver gives the unmodified
example a real console, reads the URL off the console's screen buffer the way a
human reads it, and then behaves as the shipped page does - fetch `/`, poll
`/rev`, re-fetch `/plot.svg` whenever the revision moves.

| | |
| --- | --- |
| revisions seen | 200 of 200, none missed |
| drawings fetched | 200, each carrying exactly 61 plotted points |
| distinct drawings | 200 of 200 - no frame repeated |
| clock in the title | 0.01 -> 2.00, monotone |
| pace | 12.3 s, 16.3 frames a second |
| requests | 565 answered, 0 refused |
| shell page | carries no `<svg>` and none of `createElement`, `setAttribute`, `appendChild`, `Math.` |

**`t1129` already pins the shape** and is named `read_head` after this very
reader, so the compile suite detects the defect's return without a new case. The
loop-and-reset form this module uses is one step past what that case states; the
probe above covers it, and a case for it is offered rather than taken, because
test numbers are assigned rather than inferred.

## Files changed

* `languages/buchar/stdlib/io/plot/serve.bu` - `_read_head` fills a
  `ref string` and answers the outcome; `_head` and its call site go. -25 lines.
* `examples/buchar/pde/11_fdm_evolution_served/main.bu` - new.
* `examples/buchar/pde/11_fdm_evolution_served/config.bu` - new; example 10's
  model, unchanged.
* `examples/README.md` - the section on an example that waits for a reader, the
  console-versus-pipe fact, and the `data` and `pde` bundle counts, which had
  drifted and which this change would otherwise have made further wrong.
* `docs/languages/buchar/reference/plotting.md` - the new example in *See also*.
* `docs/languages/buchar/stdlib_module_tree.md` - the `ref[T]` constraint says
  the reader is back in its plain form rather than that it needs no change.
* `docs/todo.md` - `7-17B` opened and removed.

## Generated files regenerated

* The three language trees were regenerated and Dev rebuilt before the first
  build of this phase, per the stale-products rule. Nothing this phase writes is
  generated input: `serve.bu` is stdlib BUCHAR source read at compile time, and
  an example is not indexed. `idempotence --language buchar --build dev` is OK.
* `out/docs/phase_index.md`, which is untracked.

## Validated

* **Six suites, `--strategy parity --jobs auto --build dev`.** buchar compile
  1209/1209, buchar frontend 198/198, pascalli compile 259/259, pascalli
  frontend 79/79, bubas compile 142/142, bubas frontend 30/30.
* **Examples corpus 55/55**, one more than before.
* `check_buchar_serve.py --build dev`: **all twelve properties, four
  consecutive runs.**
* **The paired control measurement above**, 2000 runs per arm per probe, and the
  4000-request stress run through the module itself.
* **Verified from a shell, not only through the harness.** The example built
  `--emit exe --heaptrc` and driven through its whole attended path - 565
  requests, 200 renderings, the finish, the hold and the close - reports
  `allocs=16666702 frees=16666702 live=0`. The harness cannot see a teardown
  fault and a premature release is one.
* Unattended, the example runs in 10.6 s and exits 0, well inside the checker's
  60 s.
* `check_buchar_socket.py` (all six), `check_vocabulary_agreement.py`,
  `check_stdlib_provenance.py` (22 modules), `check_license_headers.py` (3727),
  `check_license_notices.py` (89), `validate_agent_docs.py`, `git diff --check`.

## Remaining risk

* **No browser was driven, and this phase does not discharge that.** `7-17`
  recorded it and the position is unchanged: every property here is asserted by
  a hand-built HTTP client that behaves as the page does, so what is proven is
  the wire behaviour and the geometry. That a real browser renders it, polls it,
  and keeps its scroll position across an update is still untested.
* **The serve-level control is at the reader's shape, not the reader.** No
  binary exists that can compile `serve.bu` and lacks `5-33`, so nothing here
  demonstrates the defect through the module itself. Building one is a
  maintainer checkout of a pre-`5-33` commit; the shape probe is the closest an
  agent can get, and it is a reconstruction.
* **Ten seconds of every unattended checker run are now spent waiting for a
  reader who is not there**, and they are spent busy-polling, because BUCHAR has
  no `sleep`. It is one example in 55 and it is bounded, but it is a real cost
  and it would grow if a second example took the same shape.
* **Nothing enforces that the reader keeps resetting `text`.** The out-parameter
  contract - the callee clears it, the caller need not - is stated in a comment
  and held by one line. A future edit that drops it makes the reader append to
  whatever the caller happened to pass, which `t1129` would not catch.
* **The four refusals in 4000 are the read grace, and it is still a measurement
  on one machine.** A client that fragments deliberately can walk a request past
  0.25 s; the failure is a counted refusal rather than a wrong answer, but on a
  loaded machine a browser could meet it without trying.
* **`docs/todo.md`'s Sequencing prose still says the corpus holds 33 programs.**
  It holds 44 BUCHAR and 55 in all. The router forbids copying live counts into
  prose, so the line is a standing defect rather than one this phase created,
  and correcting it by hand would only restate the problem.
