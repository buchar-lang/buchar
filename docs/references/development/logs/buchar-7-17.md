<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-17 - the served plot

**Commit:** `4f7c71a2` (2026-09-25)

`io.plot.serve` answers a browser over the loopback interface while a solve
runs. An update now replaces the drawing rather than the page, so scroll
position and zoom survive one - which is the only thing `plot_write_html_refresh`
could not offer and the whole reason the phase existed.

**The phase shipped read-only GET and nothing else, by decision.** The
specification's S1 called for "a server object, the poll call, and the HTTP
framing"; the surface as built answers three GET endpoints and refuses every
other method before looking at its target. A control plane - a POST that stops
the solve or changes a setting - was raised, costed, and deliberately not built:
it is a different threat model, since any page the user has open can issue a
cross-origin POST that CORS delivers and only prevents reading the answer to.
The maintainer's decision was read-only now and a separate gate for control
later. The token and `Host` checks are in place from the start regardless,
because they are painful to retrofit once a page exists that does not send them.

## What the surface is

Three GET endpoints, one request per connection, `Connection: close`:

- `/` - the shell page: one element for the drawing, one status line, and the
  script that asks.
- `/rev` - two words, a revision and `running` or `done`. Asked several times a
  second; the drawing is not.
- `/plot.svg` - the document `plot_display_list` produced, rendered at the
  moment it is asked for rather than cached.

`serve_start` / `serve_poll` / `serve_finish` / `serve_linger` / `serve_stop`,
with `serve_ok`, `serve_why`, `serve_url` and five counters. The `server` record
carries the `listener`, so the caller owns the handle and the module owns the
logic.

**The inherited gates were applied rather than reopened.** `DG-7-15-A`: the page
draws nothing - it assigns the library's own SVG into an element, and the audit
asserts the shell carries none of `createElement`, `setAttribute`, `appendChild`
or `Math.`, and that the polyline it fetches carries exactly as many coordinate
pairs as the program plotted. `DG-7-15-B`: `film` and `serve` are peers; this
module holds no frames and has no budget. `DG-7-15-C`: `serve_ok` answers false
and the caller branches - there is no silent fallback.

**The revision advances once per `serve_poll`, and that is the surface's one
real limitation.** The natural loop is one step, one poll, so one poll means one
new state. It also means the page updates no faster than the solve polls: a step
that takes a minute is a page that updates once a minute. Stated in the guide,
the reference and the module.

## What guards a port that every local process can reach

The socket is loopback by construction - `bucle_rt_sock_bind_loopback` takes no
address - and the surface has no `connect`, so nothing off the machine can reach
it and no program built on it can dial out. Neither fact depends on a firewall.
What that leaves is a local threat model, and four defaults answer it:

- **The port is ephemeral.** A fixed port is findable by a page that scans and
  collides with a second copy of the program.
- **Every request carries a token minted for this run.** A page in another tab
  can send a request here but cannot read the answer without it.
- **`Host` must name this address**, or 421. Without it a remote site can
  re-point its own name at 127.0.0.1 after its page has loaded - DNS rebinding -
  and the browser then treats the answer as same-origin and lets the site read
  it. The audit sends the header lowercase, in a spelling the module never
  writes, because a check that matched one case would be bypassed by the other.
- **Only GET is answered**, and no request changes anything, so a request forged
  by another page has nothing to forge.

**What the token is worth, said rather than implied.** There is no cryptographic
random source on this surface, so it is derived from `unix_ms`, `cycles` and the
bound port through MINSTD - real unpredictability in the low bits of a cycle
counter, and far less than the 64 bits it is written in. Against the threat it
answers - a page that must guess blind, in a browser - that is ample. Against a
local attacker who can read this program's stdout it is nothing, and that is not
a boundary a plot of a running computation is worth building.

## Two defects found on the way, one of them the compiler's

**A `ref string` parameter loses its bytes, and it is not this module's.** The
first working server answered `405` to an ordinary `GET` about one time in four,
because the request reader accumulated into a `ref string` out-parameter. A
`ref string` PARAMETER written by the callee hands the caller a string whose
LENGTH is right and whose BYTES are someone else's; one append is correct and
corruption begins at the second, which reads like the referent being released
once too often after the first store.

Measured, because the shape decides what a library author must avoid:

| Shape | Bad |
| --- | --- |
| `t = "xyz";` - a plain assignment through the `ref` | 0 / 5000 |
| `t = t + "cd";` - one append | 0 / 5000 |
| `t = t + "ab"; t = t + "cd";` - two | 579 / 5000 |
| built in a local, `t = s;` once at the end | 0 / 5000 |
| a `ref` record's string field, appended | 0 / 2000 |
| `ref list[int]`, `ref list[string]`, `ref dynarray[uint8]` | 0 / 2000 each |
| the same appends in a plain local | 0 / 2000 |

Identical rates on the submitted and the generated trees, so it is standing
rather than a regression, and the bare `ref string` parameter is the whole of
it. It is silent - the string parses, compares and prints - which is why it
reached a wire format rather than a diagnostic. `_read_head` returns a record
instead, the workaround is a standing library constraint, and the defect is
`BUCHAR/5-33` in `docs/todo.md`.

**A wait on a peer must be measured in seconds, never in polls.** The budgets
were counted in polls first, on the reasoning that a poll count is the stronger
guarantee - a bound a slow machine cannot stretch. It is the opposite. A poll of
a non-blocking socket costs a syscall, so a poll budget is a wall-clock bound
that *shrinks* as the machine gets faster; and a solve that busy-waits between
polls holds the very core the peer needs in order to send anything. Measured:
about one request in three hundred dropped unanswered under a four-thousand-poll
budget, in single-digit milliseconds, purely because the client thread had not
been scheduled yet. With a 0.25 s grace and the poll count kept as a syscall
ceiling on one quiet stretch, 1200 consecutive requests were answered with zero
refusals and zero truncations.

## Files changed

* `languages/buchar/stdlib/io/plot/serve.bu` - new; the module.
* `tests/runtime/check_buchar_serve.py` - new; the standalone audit.
* `tests/buchar/cases/frontend/guide/ai263_a_run_you_can_watch/main.bu` - new.
* `tests/buchar/cases/frontend/guide/ai264_when_the_port_is_refused/main.bu` -
  new.
* `docs/languages/buchar/authoring/buchar_ai_guide_master.md` - the section and
  its two snippet directives.
* `docs/languages/buchar/reference/plotting.md` - the serving half, the
  `serve_options` table, and what guards the port.
* `docs/languages/buchar/stdlib_module_tree.md` - `film.bu` and `serve.bu` in
  the tree; the `ref string` constraint and the seconds-not-polls constraint
  added; the resource-in-a-record constraint corrected, since `BUCHAR/5-31`
  superseded it.
* `docs/todo.md` - `7-17` removed, `5-33` opened, the wave table and the
  exclusion classes updated.

## Generated files regenerated

* The three language trees were regenerated before the first Dev build, per the
  stale-tree rule.
* `docs/languages/buchar/overview/buchar_ai_guide.md` and the four other
  snippet-rendered documents, via `render_snippet_docs.py`.
* `out/docs/phase_index.md`, which is untracked.
* Nothing needed submitting: the change adds no generator input and no
  handwritten compiler source. `idempotence --language buchar --build dev`
  reports the 66 indexed files already matching the stable tree.

## Validated

* `cmake --build --preset build-llvm-mingw-release-dev`: clean.
* `test.py run buchar compile --strategy parity --build dev`: **1202/1202**.
* `test.py run buchar frontend --strategy parity --build dev`: **198/198** - two
  more than before, which are the two new guide cases.
* `pascalli compile` 259/259; `pascalli frontend` 79/79; `bubas compile`
  142/142; `bubas frontend` 30/30.
* `check_examples.py --build dev`: all 54.
* `test.py idempotence --language buchar --build dev`: idempotent.
* `check_buchar_serve.py --build dev`: **all twelve properties**, four
  consecutive runs. The counters are asserted exactly - 9 answered, 7 refused -
  rather than against a floor, because a threshold would pass a server that
  answered one request twice or quietly refused one it should have answered.
* **Verified from a shell, not only through the harness.** The serving loop was
  driven under `--heaptrc` through every success and every refusal path - the
  shell, the drawing, the status, a wrong token, a forged `Host`, a
  cross-origin request, a POST, an oversized request and a silent peer -
  and reports `allocs=1043451 frees=1043451 live=0`.
* A separate 1200-request stress run: 1200 answered, 0 refused, 0 truncated,
  `Content-Length` agreeing with the bytes delivered every time.
* `check_buchar_socket.py` (all six), `check_loopback_socket.py`,
  `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_vocabulary_agreement.py`, `check_runtime_abi.py` (537 symbols),
  `check_license_notices.py` (89), `check_license_headers.py` (3696),
  `check_stdlib_provenance.py` (`serve.bu` carries its derivation record),
  `check_child_process.py`,
  `check_dynamic_loader.py`, `check_reproducible_paths.py`: OK.
* `validate_agent_docs.py` OK; `git diff --check` clean.
* `check_license_headers.py` reports 3696 files carrying their header and one
  problem that is not one: it walks the Git INDEX rather than the filesystem,
  so `docs/references/phases/buchar-7-17.md` - moved to
  `logs/buchar-7-17.spec.md` in the working tree per step 6 of the phase
  lifecycle - is still listed and cannot be read. Staging the deletion is a
  maintainer operation; the check passes once the commit lands.

**Failure carried forward.** `check_program_target.py` reports mnemonics outside
the pinned `x86-64-v3` vocabulary - the seven `pascalli-sem-fix-1b` recorded
(`fldl`, `fstp`, `fstpl`, `fxch`, `movbeq`, `shrxl`, `vpcmpeqb`) plus `notb`,
`orw`, `rolw` and `xorw`. It fails identically on the Stable tree, and the audit
sweeps `tests/*/cases/compile/*` alone, which this phase does not touch: the two
cases it adds are frontend guide cases. It is not this phase's to re-record.

## Remaining risk

* **The token's entropy is a clock, and its strength is unmeasured.** MINSTD
  over `unix_ms + cycles + port` is a barrier against a blind guess, not a
  secret. Nothing here establishes how many bits of real unpredictability the
  seed carries, and the honest answer is fewer than the sixteen digits suggest.
  A real source means a new runtime door, which was out of this phase's write
  set.
* **A local peer can slow a solve and nothing stops it.** Connecting and saying
  nothing costs `poll_batch * read_grace` per poll; asking for the drawing in a
  loop costs a rendering each time. Neither reads anything and neither changes
  anything, so this is a performance boundary rather than a security one - but
  it is a boundary the module does not hold, and it is stated rather than
  hidden.
* **`serve_linger` restores the revision after `serve_poll` advanced it**, which
  is a correction rather than a separate path. A future `serve_poll` that
  changed anything else derived from the revision would have to be restored
  there too, and nothing enforces that.
* **The 0.25 s read grace is a measurement on one machine.** It is four hundred
  times a loopback round trip and survived 1200 requests and four audit runs,
  but a heavily loaded machine could still starve a client past it; the failure
  is one dropped request counted in `serve_refused`, not a wrong answer.
* **No browser was driven.** Every property is asserted by a hand-built HTTP
  client, so what is proven is the wire behaviour. That the page itself renders,
  polls and preserves scroll position under a real browser is untested here.
* **`BUCHAR/5-33` is open and this module is written around it.** Any future
  edit that "simplifies" `_read_head` back into a `ref string` parameter
  reintroduces an intermittent wrong answer, and no test outside
  `check_buchar_serve.py` would catch it.
