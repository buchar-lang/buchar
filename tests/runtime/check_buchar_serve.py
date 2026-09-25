#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit BUCHAR/7-17's served plot against a real HTTP client.

`io.plot.serve` answers a browser over the loopback interface while a solve
runs. Nothing about that can be tested by the compile harness: the socket
fragment offers `listen` and `accept` and no `connect` at all, so a BUCHAR
program cannot be its own peer, and the harness runs one program with no
companion process. This file is check_buchar_socket.py's arrangement applied
one layer up - a Python client drives a compiled program through an exchange
whose ordering the audit controls - and every property below is about the HTTP
surface rather than about the socket under it.

Twelve properties, in three groups.

THE TRANSPORT

 1. THE PORT IS EPHEMERAL AND THE TOKEN IS MINTED. The program asks for port 0
    and publishes what it was given, together with a 16-digit token. A fixed
    port and a constant token are the two things that would make this service
    findable by a page that scans, and neither is the default.

 2. ACCEPT DOES NOT BLOCK. The program polls a named number of times before
    this audit connects at all, and reports the count. A blocking accept stops
    the solve dead until a browser arrives, which is the state DG-NET-B's
    option B1 exists to prevent in a program that also has numerical work.

 3. A SILENT PEER DOES NOT STALL THE SOLVE. A connection that arrives and then
    says nothing is dropped after a bounded number of polls, and a normal
    request issued while it is still open is answered. Every wait in the module
    is counted in polls rather than in time for this reason.

 4. A LARGE DRAWING ARRIVES WHOLE. The plot is big enough that its document
    does not fit one socket write, so the response is delivered only if the
    send loop advances by what MOVED rather than by what was asked for. The
    audit compares the declared `Content-Length` against the bytes it actually
    read and looks for the closing tag; a response written with one call passes
    every small test and truncates exactly here.

THE GEOMETRY STAYS IN BUCHAR (DG-7-15-A)

 5. THE SHELL PAGE DRAWS NOTHING. It carries no `<svg`, no `<polyline`, and
    none of the DOM calls a page would need to build an element - so it cannot
    place anything this library would not have placed. This is t1121's
    assertion about a film's player, restated for a served page.

 6. THE DRAWING IS THE LIBRARY'S OWN. `/plot.svg` answers an SVG document whose
    polyline carries as many coordinate pairs as the program plotted, which is
    the same document `plot_write_svg` would have written to a file.

 7. THE DRAWING FOLLOWS THE REVISION. Two fetches separated by polls report
    different revisions and differ in their geometry, so the page is watching a
    solve rather than a snapshot.

 8. A FINISHED RUN STOPS ADVANCING AND KEEPS ANSWERING. After `serve_finish`
    the revision holds still and `/rev` says so, while `/plot.svg` still
    answers - which is what leaves the final state of a solve on screen.

THE CHECKS THAT MAKE A LOOPBACK PORT SAFE TO OPEN

 9. A WRONG TOKEN IS REFUSED AND REVEALS NOTHING. 404, and no geometry in the
    body. Loopback is not an authentication boundary: every process on the
    machine reaches this port, including every browser tab the user has open.

10. A FORGED `Host` IS REFUSED. 421. Without this check a remote site can
    re-point its own name at 127.0.0.1 after its page has loaded - DNS
    rebinding - and the browser then treats the answer as same-origin and lets
    the site READ it. The header name is sent in a case the module does not
    write, because HTTP header names are case-insensitive and a check that
    matched only one spelling would be bypassed by the other.

11. A CROSS-ORIGIN REQUEST IS REFUSED. 403. A same-origin GET carries no
    `Origin`, so one that is present came from another page.

12. A METHOD THAT COULD CHANGE SOMETHING IS REFUSED. 405. Nothing here changes
    anything, so a request forged by another page has nothing to forge - and a
    POST is turned away before its target is even looked at. An oversized
    request is refused with 431 for the same reason: neither is read further
    than it takes to say no.

THE HANDSHAKE IS THROUGH FILES, NOT STDOUT, for check_buchar_socket.py's
reason: BUCHAR has no flush for stdout and a pipe is block buffered, so a
marker printed by the program would not reach this file until that program had
already finished waiting for this file to act.

Usage:
    python tests/runtime/check_buchar_serve.py [--build <dev|stable>] [--keep]

Exit code 0 when all twelve hold. Artifacts are emitted under local/tmp/ per
repository artifact policy.
"""

import argparse
import pathlib
import re
import shutil
import socket
import struct
import subprocess
import sys
import threading
import time

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

OUT_ROOT = ROOT / "local" / "tmp" / "buchar_serve"

# Where the program publishes its markers, relative to its working directory.
# `out/test/` because that is the write container the BUCHAR suite already uses
# and `open` creates no directories.
MARKER_DIR = pathlib.PurePosixPath("out/test")

# How many polls the program makes before this audit is allowed to connect.
# Property 2 is that it makes all of them: a blocking accept makes the count 0
# and stops the program at the first one.
IDLE_POLLS = 400

# The curve's length. Chosen so the document is well past a socket buffer -
# about 13 bytes of coordinate text per point - because property 4 is only
# meaningful on a response that cannot go out in one write.
POINTS = 4000
MIN_DOCUMENT_BYTES = 48 * 1024

# Exactly how many requests this audit issues, and how each must be counted.
# An exact number rather than a floor: a threshold would pass a server that
# answered one request twice, or that quietly dropped one and refused it
# instead, and both are things the poll loop can do wrong.
#
#   answered: the shell, the drawing, three more in property 7, one same-origin
#             read in property 11, and three after the run is finished
#   refused:  a wrong token, an unknown path, a forged Host, a cross-origin
#             read, a POST, an oversized request, and the silent peer
EXPECT_SERVED = 9
EXPECT_REFUSED = 7

# How long the program may take overall. Every call it makes is loopback or a
# poll, so anything near this is a call that must not block having blocked.
PROGRAM_TIMEOUT_SECONDS = 180

# How long to wait for one file marker. Generous and never reached on a working
# implementation.
MARKER_TIMEOUT_SECONDS = 60

PROGRAM_SOURCE = r"""# =============================================
# File: local\tmp\buchar_serve\serve_audit.bu
# =============================================
# This file is part of the Buchar and Bucle Project.
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# BUCHAR's Universal Computational Hammer for Analysis and Research
#
# Generated by tests/runtime/check_buchar_serve.py, which drives it from the
# other end of the connection. Every marker file below is a point where the two
# sides must not race.

import io.plot.listplot;
import io.plot.serve;

def mark(path: string) -> void:
    var f: file = open(path, "write");
    let w := f.writeraw(1);
    let c := f.close();
::

# A short busy wait. BUCHAR has no sleep, and a loop with none would make
# millions of accept calls while this audit composes one request.
def pause(seconds: float) -> void:
    let t0: float = now();
    var spins: int = 0;
    while (now() - t0) < seconds:
        spins = spins + 1;
    ::
::

var o: plot_options = plot_options(width=900., height=560.,
                                   title="a served solve", xlabel="i",
                                   ylabel="u", legend=false);

var so: serve_options = serve_defaults();
so.title = "a served solve";
so.interval_ms = 120;
var sv: server = serve_start(so);

print(concat("serve_ok=", str(serve_ok(sv))));
print(concat("port_ephemeral=", str(serve_port(sv) > 1024)));
print(concat("token_len=", str(serve_token(sv).len)));

# The port first, then the token - the audit waits for the token file, so a
# token that exists implies a port that does.
var pf: file = open("out/test/serve_audit_port.bin", "write");
let pw := pf.writeraw(serve_port(sv));
let pc := pf.close();

var tb: dynarray[uint8, 16];
for ch at i in serve_token(sv):
    tb[i] = uint8(ord(ch));
::
var tf: file = open("out/test/serve_audit_token.bin", "write");
let tw := tf.writebytes(tb);
let tc := tf.close();

# 2. Accept must not block. Nobody has been told the port yet, so every one of
# these must answer net_would_block and come straight back.
var idle: int = 0;
for k in range(%(idle)d):
    idle = idle + serve_poll(ref sv, plot_new(o));
::
print(concat("idle_polls_all_empty=", str(idle == 0)));
print(concat("idle_revision=", str(serve_revision(sv) == %(idle)d)));
mark("out/test/serve_audit_listening.bin");

# The curve. Its amplitude moves with the round, so two fetches separated by
# polls differ - which is property 7.
var xs: vector[float, %(points)d];
var ys: vector[float, %(points)d];
for i in range(%(points)d):
    xs[i] = float(i);
::

var rounds: int = 0;
var stop: bool = false;
while (not stop) and (rounds < 200000):
    let amplitude: float = 1. + float(rounds %% 97);
    for i in range(%(points)d):
        ys[i] = amplitude * sin(float(i) * 0.01);
    ::
    var p: plot = plot_new(o);
    plot_add(ref p, xs, ys, curve_style(), "u");
    let answered: int = serve_poll(ref sv, p);
    rounds = rounds + 1;
    if (rounds %% 8) == 0:
        stop = exists("out/test/serve_audit_client_done.bin");
    ::
    pause(0.002);
::
print(concat("ran_to_completion=", str(stop)));

# 8. The run is over. The revision must hold still from here while the drawing
# is still answered, so the last state of the solve stays on screen.
serve_finish(ref sv);
let held: int = serve_revision(sv);
mark("out/test/serve_audit_finished.bin");

var after: int = 0;
while (after < 200000) and (not exists("out/test/serve_audit_final_done.bin")):
    let extra: int = serve_linger(ref sv, plot_new(o));
    after = after + 1;
    pause(0.002);
::
print(concat("revision_held=", str(serve_revision(sv) == held)));

# The counters last, so the three requests property 8 makes after the run is
# finished are inside them: a serve that stopped counting once `serve_finish`
# was called would still answer and would be invisible here.
print(concat("served=", str(serve_served(sv))));
print(concat("refused=", str(serve_refused(sv))));
print(concat("stopped=", str(serve_stop(ref sv))));
"""


MARKER_NAMES = (
    "serve_audit_port.bin", "serve_audit_token.bin",
    "serve_audit_listening.bin", "serve_audit_client_done.bin",
    "serve_audit_finished.bin", "serve_audit_final_done.bin",
)


def clear_markers() -> None:
    """Remove every marker, BEFORE the run as well as after it.

    `out/test/` is shared with the compile suite and a `--keep` run leaves its
    markers behind. A stale `serve_audit_client_done.bin` makes the next run's
    program leave its serving loop at the eighth round, before this audit has
    connected at all - which then fails as a connection refused and reads
    exactly like the server having crashed.
    """
    for name in MARKER_NAMES:
        target = ROOT / MARKER_DIR / name
        try:
            target.unlink()
        except FileNotFoundError:
            pass
        except OSError:                            # pragma: no cover - a race
            pass


def program_source() -> str:
    return PROGRAM_SOURCE % {"idle": IDLE_POLLS, "points": POINTS}


def wait_for_marker(path: pathlib.Path, deadline: float, size: int = 1) -> bool:
    """Poll for a marker file the program writes through its own `file` surface.

    Polling for the SIZE rather than for existence is what keeps this from
    reading a file the program has created and not yet written.
    """
    while time.time() < deadline:
        try:
            if path.is_file() and path.stat().st_size >= size:
                return True
        except OSError:                            # pragma: no cover - a race
            pass
        time.sleep(0.005)
    return False


def compile_program(compiler: pathlib.Path, source: pathlib.Path,
                    work: pathlib.Path) -> pathlib.Path:
    step = [str(compiler), "compile", "--language", "buchar",
            "--emit", "exe", "--output-dir", str(work), str(source)]
    result = subprocess.run(step, capture_output=True, text=True,
                            cwd=str(ROOT))
    if result.returncode != 0:
        raise SystemExit("compile failed:\n  " + " ".join(step) + "\n"
                         + result.stdout + result.stderr)
    executables = sorted(work.rglob("serve_audit.exe"))
    if not executables:
        raise SystemExit(f"no serve_audit.exe under {work}")
    return executables[0]


class Reply:
    """One HTTP response, split into what this audit asserts about."""

    def __init__(self, raw: bytes):
        self.raw = raw
        head, _, body = raw.partition(b"\r\n\r\n")
        self.head = head.decode("latin-1")
        self.body = body
        first = self.head.split("\r\n")[0] if self.head else ""
        parts = first.split(" ", 2)
        self.status = int(parts[1]) if len(parts) > 1 and parts[1].isdigit() else 0
        self.headers = {}
        for line in self.head.split("\r\n")[1:]:
            name, sep, value = line.partition(":")
            if sep:
                self.headers[name.strip().lower()] = value.strip()

    @property
    def declared_length(self) -> int:
        try:
            return int(self.headers.get("content-length", "-1"))
        except ValueError:                         # pragma: no cover - a fault
            return -1

    @property
    def text(self) -> str:
        return self.body.decode("utf-8", "replace")


def request(port: int, raw: bytes, timeout: float = 30.0) -> Reply:
    """Send one hand-built request and read the whole answer.

    Hand-built rather than through a client library because half of what is
    asserted here is about a header a library would insist on writing its own
    way - a `Host` in another case, an `Origin` that does not belong, a method
    that is not GET.
    """
    conn = socket.create_connection(("127.0.0.1", port), timeout=timeout)
    try:
        conn.settimeout(timeout)
        try:
            conn.sendall(raw)
        except OSError:
            # An oversized request is refused while it is still being sent,
            # which is the point of refusing it. Whatever answer arrived is
            # still worth reading.
            pass
        received = b""
        while True:
            chunk = conn.recv(1 << 16)
            if not chunk:
                break
            received += chunk
        return Reply(received)
    finally:
        conn.close()


def get(port: int, target: str, host: str = None, origin: str = None,
        method: str = "GET") -> Reply:
    host = host if host is not None else f"127.0.0.1:{port}"
    lines = [f"{method} {target} HTTP/1.1", f"Host: {host}"]
    if origin is not None:
        lines.append(f"Origin: {origin}")
    lines.append("Connection: close")
    return request(port, ("\r\n".join(lines) + "\r\n\r\n").encode("ascii"))


# What a page would need to build geometry of its own. Property 5 is that the
# shell carries none of it: this is t1121's assertion about a film's player,
# which DG-7-15-A applies to whatever serving adds.
FORBIDDEN_IN_SHELL = [
    "createElement", "createElementNS", "setAttribute", "appendChild",
    "Math.", "viewBox", "<svg", "<polyline", "<path", "<circle",
]


def audit(port: int, token: str, markers: pathlib.Path,
          failures: list, notes: list) -> None:
    """Every property that needs a client, in the order the program allows."""

    good = f"127.0.0.1:{port}"

    # ---------------------------------------------------------- property 3
    # A peer that connects and says nothing must not stall the solve. The
    # normal request below is issued while it is still open and still silent.
    silent = socket.create_connection(("127.0.0.1", port), timeout=30)
    try:
        started = time.time()
        shell = get(port, f"/?t={token}")
        elapsed = time.time() - started
        if shell.status == 200 and elapsed < 20.0:
            notes.append(f"[ok]  3. a silent peer did not stall the solve "
                         f"({elapsed:.2f}s to answer beside it)")
        else:
            failures.append(
                "3. a request issued beside a silent peer answered "
                f"{shell.status} after {elapsed:.2f}s - the read budget is not "
                "bounding the exchange, so one peer that says nothing stops "
                "the solve")
    finally:
        silent.close()

    # ---------------------------------------------------------- property 5
    if shell.status != 200:
        failures.append(f"5. the shell answered {shell.status}, not 200")
    elif "text/html" not in shell.headers.get("content-type", ""):
        failures.append("5. the shell is not served as text/html: "
                        f"{shell.headers.get('content-type')!r}")
    else:
        found = [needle for needle in FORBIDDEN_IN_SHELL
                 if needle in shell.text]
        if found:
            failures.append(
                f"5. the shell page carries {found} - DG-7-15-A says the page "
                "draws nothing, and a page that can build an element is a "
                "second implementation of the plot library that no harness can "
                "reach")
        elif "bucharplot" not in shell.text:
            failures.append("5. the shell has no element for the drawing")
        else:
            notes.append("[ok]  5. the shell page builds no geometry")

    # ---------------------------------------------------------- property 4/6
    drawing = get(port, f"/plot.svg?t={token}")
    if drawing.status != 200:
        failures.append(f"6. /plot.svg answered {drawing.status}, not 200")
    else:
        ctype = drawing.headers.get("content-type", "")
        if "image/svg+xml" not in ctype:
            failures.append(f"6. the drawing is served as {ctype!r}")
        body = drawing.body
        if len(body) < MIN_DOCUMENT_BYTES:
            failures.append(
                f"4. the document is {len(body)} bytes, under the "
                f"{MIN_DOCUMENT_BYTES} this audit needs it to exceed. A "
                "response that fits one socket write cannot show whether the "
                "send loop advances by what moved")
        elif drawing.declared_length != len(body):
            failures.append(
                f"4. the response declared {drawing.declared_length} bytes and "
                f"{len(body)} arrived - the send loop is advancing by what was "
                "asked for rather than by what moved, so a large document is "
                "truncated")
        elif not body.rstrip().endswith(b"</svg>"):
            failures.append(
                "4. the document does not end in </svg>, so it was cut short "
                f"at {len(body)} bytes")
        else:
            notes.append(f"[ok]  4. {len(body)} bytes arrived whole, "
                         f"Content-Length agreeing")

        if not body.lstrip().startswith(b"<svg"):
            failures.append("6. the body is not an SVG document")
        else:
            pairs = 0
            match = re.search(rb'<polyline[^>]*points="([^"]*)"', body)
            if match:
                pairs = len(match.group(1).split())
            if pairs != POINTS:
                failures.append(
                    f"6. the polyline carries {pairs} coordinate pairs where "
                    f"the program plotted {POINTS} - the geometry that arrived "
                    "is not the geometry the library computed")
            else:
                notes.append(f"[ok]  6. the polyline carries all {POINTS} "
                             "points the program plotted")

    # ---------------------------------------------------------- property 7
    first_rev = get(port, f"/rev?t={token}")
    if first_rev.status != 200 or not first_rev.text.split():
        failures.append(f"7. /rev answered {first_rev.status}: "
                        f"{first_rev.text!r}")
    else:
        time.sleep(0.5)
        second_rev = get(port, f"/rev?t={token}")
        second_draw = get(port, f"/plot.svg?t={token}")
        before = first_rev.text.split()[0]
        after = second_rev.text.split()[0]
        if not (before.isdigit() and after.isdigit() and int(after) > int(before)):
            failures.append(
                f"7. the revision did not advance across polls: {before!r} "
                f"then {after!r} - the page has no way to know there is "
                "anything new")
        elif second_draw.body == drawing.body:
            failures.append(
                "7. the drawing did not change while the revision did, so the "
                "page is watching a snapshot rather than a solve")
        elif "running" not in first_rev.text:
            failures.append(f"7. /rev does not report the run as running: "
                            f"{first_rev.text!r}")
        else:
            notes.append(f"[ok]  7. the revision advanced {before} -> {after} "
                         "and the drawing followed it")

    # --------------------------------------------------------- property 9
    wrong = get(port, f"/plot.svg?t={token[:-1]}x")
    if wrong.status != 404:
        failures.append(
            f"9. a wrong token answered {wrong.status}, not 404 - the token is "
            "the only thing standing between this port and every browser tab "
            "the user has open")
    elif b"<svg" in wrong.body or b"polyline" in wrong.body:
        failures.append("9. a refusal carried geometry in its body")
    else:
        notes.append("[ok]  9. a wrong token is refused with 404 and no "
                     "geometry")

    # A path that does not exist answers exactly the same, so a prober cannot
    # tell a wrong token from a wrong path.
    nowhere = get(port, f"/nowhere?t={token}")
    if nowhere.status != 404:
        failures.append(f"9. an unknown path answered {nowhere.status}, so a "
                        "wrong token is distinguishable from a wrong path")

    # -------------------------------------------------------- property 10
    # The header name is sent lowercase, which the module never writes. HTTP
    # header names are case-insensitive, so a check that matched only `Host:`
    # would be bypassed by exactly this request.
    rebound = request(port, (
        f"GET /plot.svg?t={token} HTTP/1.1\r\n"
        f"host: plot.evil.example:{port}\r\n"
        "Connection: close\r\n\r\n").encode("ascii"))
    if rebound.status != 421:
        failures.append(
            f"10. a forged Host answered {rebound.status}, not 421 - a remote "
            "site can re-point its own name at 127.0.0.1 after its page has "
            "loaded, and the browser then lets it READ the answers")
    else:
        notes.append("[ok] 10. a forged Host is refused with 421, in any case")

    # -------------------------------------------------------- property 11
    foreign = get(port, f"/plot.svg?t={token}", origin="http://plot.evil.example")
    if foreign.status != 403:
        failures.append(
            f"11. a cross-origin request answered {foreign.status}, not 403")
    else:
        notes.append("[ok] 11. a cross-origin request is refused with 403")

    same = get(port, f"/rev?t={token}", origin=f"http://{good}")
    if same.status != 200:
        failures.append(f"11. this server's own origin answered {same.status}, "
                        "so a browser that sends one for its own page is "
                        "locked out")

    # -------------------------------------------------------- property 12
    posted = get(port, f"/?t={token}", method="POST")
    if posted.status != 405:
        failures.append(
            f"12. POST answered {posted.status}, not 405 - the surface must "
            "have no request that changes anything, and must say so before it "
            "looks at the target")
    else:
        notes.append("[ok] 12. POST is refused with 405")

    huge = request(port, (
        "GET /" + "a" * 20000 + f"?t={token} HTTP/1.1\r\n"
        f"Host: {good}\r\n"
        "Connection: close\r\n\r\n").encode("ascii"))
    if huge.status != 431:
        failures.append(
            f"12. an oversized request answered {huge.status}, not 431 - a "
            "request is capped so that a peer cannot make this program hold an "
            "unbounded string")
    else:
        notes.append("[ok] 12. an oversized request is refused with 431")

    # ---------------------------------------------------------- property 8
    (markers / "serve_audit_client_done.bin").write_bytes(b"\x01")
    if not wait_for_marker(markers / "serve_audit_finished.bin",
                           time.time() + MARKER_TIMEOUT_SECONDS):
        failures.append("8. the program never reported finishing")
        return

    held = get(port, f"/rev?t={token}")
    time.sleep(0.5)
    still = get(port, f"/rev?t={token}")
    final = get(port, f"/plot.svg?t={token}")
    if held.status != 200 or "done" not in held.text:
        failures.append(f"8. after serve_finish /rev says {held.text!r}, so "
                        "the page has no way to stop asking")
    elif held.text.split()[0] != still.text.split()[0]:
        failures.append(
            f"8. the revision moved after serve_finish: {held.text!r} then "
            f"{still.text!r} - the page would keep refetching a drawing that "
            "cannot change")
    elif final.status != 200:
        failures.append(
            f"8. the drawing answered {final.status} after serve_finish, so a "
            "reader who opens the URL now gets nothing")
    else:
        notes.append("[ok]  8. a finished run holds its revision and keeps "
                     "answering")

    (markers / "serve_audit_final_done.bin").write_bytes(b"\x01")


# What the program reports, in order. A list rather than a golden file because
# every line is an assertion about one named property.
EXPECTED = [
    ("serve_ok", "true"),
    ("port_ephemeral", "true"),
    ("token_len", "16"),
    ("idle_polls_all_empty", "true"),
    ("idle_revision", "true"),
    ("ran_to_completion", "true"),
    ("revision_held", "true"),
    ("served", str(EXPECT_SERVED)),
    ("refused", str(EXPECT_REFUSED)),
    ("stopped", "true"),
]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--build", choices=("dev", "stable"),
                        help="which build tree's compiler builds the program")
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted program and its markers")
    args = parser.parse_args()

    compiler = pathlib.Path(
        bucle_locator.resolve_or_exit(root=ROOT, build=args.build))
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")

    if OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT)
    work = OUT_ROOT
    markers = work / MARKER_DIR
    markers.mkdir(parents=True, exist_ok=True)
    (ROOT / MARKER_DIR).mkdir(parents=True, exist_ok=True)
    clear_markers()
    source = work / "serve_audit.bu"
    source.write_bytes(program_source().encode("utf-8"))

    failures = []
    notes = []
    executable = compile_program(compiler, source, work)

    # The program is run from the repository root so `languages/` is on the
    # module search path, which is where io.plot.serve lives.
    log = work / "program.log"
    worker = None
    with open(log, "w", encoding="utf-8") as sink:
        process = subprocess.Popen([str(executable)], cwd=str(ROOT),
                                   stdout=sink, stderr=subprocess.STDOUT)
        try:
            tokenfile = ROOT / MARKER_DIR / "serve_audit_token.bin"
            portfile = ROOT / MARKER_DIR / "serve_audit_port.bin"
            live = ROOT / MARKER_DIR
            if not wait_for_marker(tokenfile,
                                   time.time() + MARKER_TIMEOUT_SECONDS, 16):
                process.kill()
                failures.append("1. the program never published a token")
            else:
                port = struct.unpack("<q", portfile.read_bytes()[:8])[0]
                token = tokenfile.read_bytes()[:16].decode("ascii")
                if port > 1024 and re.fullmatch(r"[0-9a-f]{16}", token):
                    notes.append(f"[ok]  1. port {port} was assigned and a "
                                 f"16-digit token was minted")
                else:
                    failures.append(
                        f"1. port {port} / token {token!r} - the default must "
                        "be an ephemeral port and a minted token, because a "
                        "fixed port and a constant token are what make a "
                        "loopback service findable by a page that scans")

                # Property 2 is asserted by waiting: the program polls
                # IDLE_POLLS times before writing this, with nobody connected.
                if not wait_for_marker(live / "serve_audit_listening.bin",
                                       time.time() + MARKER_TIMEOUT_SECONDS):
                    process.kill()
                    failures.append(
                        f"2. the program did not get through {IDLE_POLLS} "
                        "polls with no client attached - accept is blocking")
                else:
                    notes.append(f"[ok]  2. {IDLE_POLLS} polls answered "
                                 "nothing and came straight back")
                    worker = threading.Thread(
                        target=audit,
                        args=(port, token, live, failures, notes),
                        daemon=True)
                    worker.start()
            process.wait(timeout=PROGRAM_TIMEOUT_SECONDS)
        except subprocess.TimeoutExpired:
            process.kill()
            failures.append(
                "the program did not finish within "
                f"{PROGRAM_TIMEOUT_SECONDS}s - which for this mechanism means "
                "a call that must not block did, not that the machine was "
                "slow: every call it makes is loopback")
        finally:
            if worker:
                worker.join(timeout=60)

    if process.returncode not in (0, None) and not failures:
        failures.append(f"the program exited {process.returncode}")

    reported = {}
    order = []
    for line in log.read_text(encoding="utf-8").splitlines():
        if "=" not in line:
            continue
        key, _, value = line.partition("=")
        reported[key] = value
        order.append(key)

    if order != [key for key, _ in EXPECTED]:
        failures.append("the program reported a different set of properties "
                        f"than this audit asserts:\n  reported: {order}\n"
                        f"  expected: {[k for k, _ in EXPECTED]}")
    else:
        for key, value in EXPECTED:
            if reported[key] != value:
                failures.append(
                    f"{key}: expected {value}, the program reported "
                    f"{reported[key]}")

    for note in sorted(notes):
        print(note)

    clear_markers()

    if not args.keep and not failures:
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print(f"[FAIL] {failure}")
        print(f"\n{len(failures)} failure(s). Artifacts kept under "
              f"{OUT_ROOT.relative_to(ROOT).as_posix()}")
        return 1

    print("\nAll twelve properties hold.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
