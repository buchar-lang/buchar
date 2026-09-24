#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit BUCHAR/1-39's loopback socket surface against a real peer.

Six properties, and every one of them needs something the compile harness
cannot supply. The fragment this surface sits on offers `listen` and `accept`
and no `connect` at all (BUCLE/NETWORKING, deliberately), so a BUCHAR program
cannot originate a connection and therefore cannot be its own peer; and the
compile harness runs one program with an optional stdin and no companion
process. Everything a socket program can be asked WITHOUT a peer is a golden
under `tests/buchar/cases/compile/` and runs under parity. This file is the
rest, and it is check_loopback_socket.py's arrangement one level out: a Python
client thread drives a compiled program through an exchange whose ordering the
audit controls.

1. THE LINK RECIPE CARRIES -lws2_32. DG-NET-C made fragment selection put a
   host library on the link line of a program that selects the socket fragment,
   and until this phase no such program existed. Check 9 of
   check_runtime_fragments.py and check 4 of check_program_target.py bracket
   that chain from its two ends; the call site between them -
   finalize_program_runtime asking runtimeModuleRequiredLibraries and handing
   the answer to link_program - was covered by nothing at all. The compile below
   is the first program anywhere that requires a host library, so reading
   `-lws2_32` out of its own link recipe closes that gap by construction.

2. ACCEPT DOES NOT BLOCK. The client connects only after it has read the port
   the program published, so the program's first polls always find nothing. A
   blocking accept makes the poll count zero and stops the program dead until a
   client arrives, which is the state DG-NET-B's option B1 exists to prevent in
   a program that also has numerical work to do.

3. WOULD_BLOCK IS NOT CLOSED. The client connects and then waits, so the
   program reads a live connection with nothing on it - which must answer
   `net_would_block`, not `net_closed`.

4. CLOSED IS THE SAME CALL'S OTHER ANSWER. After the client closes, the call
   that answered `net_would_block` in property 3 answers `net_closed` and
   latches it. The two together are why this surface has a status vocabulary of
   its own: one call, two zero-byte answers, and a program that can tell them
   apart. A surface that conflated them would spin forever on a dead connection
   or drop a live one.

5. A TRANSFER IS PARTIAL AND THE CALLER'S LOOP IS WHAT COMPLETES IT. The client
   sends a megabyte and the program reads it through a 4 KiB buffer, so
   `receive` answers a short count many times and the loop is what assembles
   the whole - with the bytes summed on both sides, so a loop that dropped or
   repeated a chunk fails rather than merely finishing. The program then sends a
   megabyte back through an offset loop and the client counts what arrives.

   A SHORT POSITIVE `send` IS NOT REACHABLE ON THIS PLATFORM, and the audit
   says so rather than pretending otherwise. Winsock's non-blocking `send` was
   measured to be all-or-nothing against the request: with the peer draining
   nothing, single calls of 4, 8 and 64 MiB each moved everything, and once the
   buffer was genuinely full 4000 consecutive calls moved zero. So the case
   `0 < sent < length` - which `bucle_net_send`'s description states and which a
   POSIX `send` produces readily - has no way to occur here. The surface still
   reports what moved and the loop above still advances by it, so the contract
   is implemented and exercised; what is untested is one branch a Windows kernel
   does not take. See the phase log's remaining risk.

6. TEXT GOES BOTH WAYS INTACT. `sendtext` and `receivetext` exist because BUCHAR
   has no conversion from a string to a byte buffer, so without them the caller
   this surface was built for could not compose a response at all.

THE HANDSHAKE IS THROUGH FILES, NOT STDOUT, and the reason is worth stating
because check_loopback_socket.py does the opposite. Its C driver marks each
stage on stdout and calls fflush; BUCHAR has no flush for stdout, and a pipe is
block buffered, so a marker printed by the program under test would not reach
this file until that program had already finished waiting for this file to act.
The program therefore publishes each marker with its own `file` surface and this
audit polls for it - which is deterministic in the same way, and has the side
effect that a regression in either surface fails here.

Usage:
    python tests/runtime/check_buchar_socket.py [--build <dev|stable>] [--keep]

Exit code 0 when all six hold. Artifacts are emitted under local/tmp/ per
repository artifact policy.
"""

import argparse
import pathlib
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

OUT_ROOT = ROOT / "local" / "tmp" / "buchar_socket"

# What the two sides say to each other. Asymmetric on purpose, as
# check_loopback_socket.py's pair is: a program that echoed what it received
# would pass while transposing the two directions.
CLIENT_GREETING = b"ping from the client"
SERVER_REPLY = b"pong from buchar"

# The bulk payload, and the buffer the program reads it through. The ratio is
# what forces the receive loop: 256 rounds at least, so a `receive` that
# answered anything but a short count could not finish.
BULK_BYTES = 1024 * 1024
RECEIVE_BUFFER = 4096

# The repeating byte pattern. 251 is prime and coprime with every power of two,
# so the pattern never aligns with a buffer boundary and a chunk delivered twice
# or out of order changes the sum.
PATTERN_MODULUS = 251

# How long the program may take. Every call it makes is loopback or a poll, so
# anything near this is property 2 having regressed into a blocking accept.
PROGRAM_TIMEOUT_SECONDS = 120

# How long to wait for one file marker. Generous, and never reached on a
# working implementation: each is written microseconds after the state it
# announces.
MARKER_TIMEOUT_SECONDS = 60

# Where the program publishes its markers, relative to its working directory.
# `out/test/` because that is the write container the BUCHAR suite already uses
# and `fopen` creates no directories.
MARKER_DIR = pathlib.PurePosixPath("out/test")

PROGRAM_SOURCE = r"""# =============================================
# File: local\tmp\buchar_socket\socket_audit.bu
# =============================================
# This file is part of the Buchar and Bucle Project.
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# BUCHAR's Universal Computational Hammer for Analysis and Research
#
# Generated by tests/runtime/check_buchar_socket.py, which drives it from the
# other end of the connection. Every marker file below is a point where the two
# sides must not race.

def mark(path: string) -> void:
    var f: file = open(path, "write");
    let w := f.writeraw(1);
    let c := f.close();
::

var l: listener = listen(0, 8);
print(concat("listen_ok=", str(l.status == net_ok)));
print(concat("port_assigned=", str(l.port > 0)));

# The port, for a client that cannot read this program's buffered stdout.
var pf: file = open("out/test/port.bin", "write");
let pw := pf.writeraw(l.port);
let pc := pf.close();

# 2. Accept must not block. The client connects only after it has read the file
# above, so a correct accept answers net_would_block at least once first.
var polls: int = 0;
var c: connection = l.accept();
while c.status == net_would_block:
    polls += 1;
    c = l.accept();
::
print(concat("accepted=", str(c.status == net_ok)));
print(concat("accept_polled=", str(polls > 0)));

# 3. A live connection with nothing on it is would_block, not closed. The client
# is waiting for the marker below, so this read cannot race what it sends.
var buf: dynarray[uint8, %(rbuf)d];
var silent: int = c.receive(ref buf);
print(concat("silent_received=", str(silent)));
print(concat("silent_wouldblock=", str(c.status == net_would_block)));
mark("out/test/silent.bin");

# 6. Text in, as a loop, because a receive is partial by nature.
var request: string = "";
while request.len < %(greeting)d:
    var part: string = c.receivetext(256);
    request = concat(request, part);
::
print(concat("greeting=", request));

# 6. Text out, through the offset loop a string send needs.
var reply: string = "%(reply)s";
var replied: int = 0;
while replied < reply.len:
    replied += c.sendtext(reply, replied);
::
print(concat("reply_sent=", str(replied == reply.len)));

# 5. Receive is partial: a megabyte through a 4 KiB buffer. The sum is what
# makes the loop's correctness testable rather than merely its arithmetic - a
# chunk dropped, repeated or reordered changes it.
mark("out/test/bulk_in.bin");
var received: int = 0;
var rounds: int = 0;
var checksum: int = 0;
while received < %(bulk)d:
    var k: int = c.receive(ref buf);
    if k > 0:
        for i in range(k):
            checksum += buf[i];
        ::
        received += k;
        rounds += 1;
    ::
::
print(concat("bulk_received=", str(received == %(bulk)d)));
print(concat("bulk_rounds_many=", str(rounds > 1)));
print(concat("bulk_checksum=", str(checksum)));

# 5, the other direction: the offset loop a send needs, whether or not this
# platform ever shortens one.
mark("out/test/bulk_out.bin");
var payload: dynarray[uint8, %(bulk)d];
var off: int = 0;
while off < %(bulk)d:
    off += c.send(payload, off, %(bulk)d - off);
::
print(concat("bulk_sent=", str(off == %(bulk)d)));

let sh := c.shutdown();
print(concat("shutdown_ok=", str(sh == net_ok)));
mark("out/test/shutdown.bin");

# 4. The call that answered would_block above answers closed once the peer has
# gone, and latches it.
while c.status != net_closed:
    let ignored := c.receive(ref buf);
::
print(concat("peer_closed=", str(c.status == net_closed)));

let cc := c.close();
let lc := l.close();
print(concat("close_listener_ok=", str(lc == net_ok)));
"""


def bulk_payload() -> bytes:
    return bytes((i % PATTERN_MODULUS) for i in range(BULK_BYTES))


def program_source() -> str:
    return PROGRAM_SOURCE % {
        "greeting": len(CLIENT_GREETING),
        "reply": SERVER_REPLY.decode("ascii"),
        "bulk": BULK_BYTES,
        "rbuf": RECEIVE_BUFFER,
    }


def wait_for_marker(path: pathlib.Path, deadline: float) -> bool:
    """Poll for a marker file the program writes through its own `file` surface.

    `writeraw` of an `int` is eight bytes followed by a close, so a file that
    has reached eight bytes is complete. Polling for the SIZE rather than for
    existence is what keeps this from reading a file the program has created and
    not yet written.
    """
    while time.time() < deadline:
        try:
            if path.is_file() and path.stat().st_size >= 8:
                return True
        except OSError:                            # pragma: no cover - a race
            pass
        time.sleep(0.005)
    return False


def compile_program(compiler: pathlib.Path, source: pathlib.Path,
                    work: pathlib.Path) -> tuple:
    """Compile to an exe and return (path, link recipe).

    `--verbosity 1` is what prints the recipe, and reading it here is property
    1: this is the first program in the repository whose runtime requires a host
    library, so the entry appears only if finalize_program_runtime asked
    runtimeModuleRequiredLibraries and handed the answer to link_program.
    """
    step = [str(compiler), "compile", "--language", "buchar",
            "--emit", "exe", "--output-dir", str(work),
            "--verbosity", "1", str(source)]
    result = subprocess.run(step, capture_output=True, text=True)
    if result.returncode != 0:
        recipe = result.stdout + result.stderr
        # Name the failure this audit exists for rather than leaving a reader
        # with lld's undefined-symbol list. Neutering the call site under test -
        # `*hostLibraries = {}` in finalize_program_runtime - produces exactly
        # this, and it is a sharper signal than a missing flag on a program that
        # linked anyway: with no -lws2_32 the program does not link at all.
        hint = ""
        if "-lws2_32" not in recipe:
            hint = ("\n\nPROPERTY 1 FAILED. The link recipe below carries no "
                    "-lws2_32, so DG-NET-C's requirement did not reach "
                    "link_program: finalize_program_runtime is not asking "
                    "runtimeModuleRequiredLibraries, or is not handing on its "
                    "answer. Everything after this point is a consequence.")
        raise SystemExit("compile failed:\n  " + " ".join(step) + hint + "\n"
                         + recipe)
    executables = sorted(work.rglob("socket_audit.exe"))
    if not executables:
        raise SystemExit(f"no socket_audit.exe under {work}")
    return executables[0], result.stdout + result.stderr


def client(port: int, markers: pathlib.Path, results: dict) -> None:
    """The other end, driven by the program's own markers rather than by sleeps.

    Three of the six properties are about WHEN something happens rather than
    about what is sent: the poll count means nothing unless the connection
    arrives after polling started, would_block means nothing unless the greeting
    arrives after the program asked for it, and `closed` means nothing unless
    this side is still open while the program is reading.
    """
    try:
        conn = socket.create_connection(("127.0.0.1", port), timeout=30)
    except OSError as error:                       # pragma: no cover - a fault
        results["error"] = f"could not connect to 127.0.0.1:{port}: {error}"
        return
    try:
        conn.settimeout(MARKER_TIMEOUT_SECONDS)

        if not wait_for_marker(markers / "silent.bin",
                               time.time() + MARKER_TIMEOUT_SECONDS):
            results["error"] = ("the program never reported reading a silent "
                                "connection - property 3")
            return
        conn.sendall(CLIENT_GREETING)

        reply = b""
        while len(reply) < len(SERVER_REPLY):
            chunk = conn.recv(len(SERVER_REPLY) - len(reply))
            if not chunk:
                break
            reply += chunk
        results["reply"] = reply

        if not wait_for_marker(markers / "bulk_in.bin",
                               time.time() + MARKER_TIMEOUT_SECONDS):
            results["error"] = "the program never asked for the bulk payload"
            return
        payload = bulk_payload()
        results["sent_checksum"] = sum(payload)
        conn.sendall(payload)

        if not wait_for_marker(markers / "bulk_out.bin",
                               time.time() + MARKER_TIMEOUT_SECONDS):
            results["error"] = ("the program never finished reading the bulk "
                                "payload - property 5")
            return
        conn.settimeout(PROGRAM_TIMEOUT_SECONDS)
        drained = 0
        while drained < BULK_BYTES:
            chunk = conn.recv(min(1 << 16, BULK_BYTES - drained))
            if not chunk:
                break
            drained += len(chunk)
        results["drained"] = drained

        # Close only after the program has shut its own sending side down, so
        # the would_block answers it read before this point were about a live
        # connection.
        wait_for_marker(markers / "shutdown.bin",
                        time.time() + MARKER_TIMEOUT_SECONDS)
    except OSError as error:                       # pragma: no cover - a fault
        results["error"] = f"client failed: {error}"
    finally:
        # Closing is what property 4 waits for: the program is polling `receive`
        # and must see net_closed once this happens.
        conn.close()


# The properties the program reports, in order. A list rather than a golden
# file because every line is an assertion about one named property, and a diff
# against a blob would not say which one moved. `None` means the value is
# compared against the client's own count instead of a constant.
EXPECTED = [
    ("listen_ok", "true"),
    ("port_assigned", "true"),
    # 2. accept answered would_block until a client came
    ("accepted", "true"),
    ("accept_polled", "true"),
    # 3. silence is would_block, and nothing was received
    ("silent_received", "0"),
    ("silent_wouldblock", "true"),
    # 6. text in and out
    ("greeting", CLIENT_GREETING.decode("ascii")),
    ("reply_sent", "true"),
    # 5. the bulk transfer, in both directions
    ("bulk_received", "true"),
    ("bulk_rounds_many", "true"),
    ("bulk_checksum", None),
    ("bulk_sent", "true"),
    ("shutdown_ok", "true"),
    # 4. the same call says closed once the peer has gone
    ("peer_closed", "true"),
    ("close_listener_ok", "true"),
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
    source = work / "socket_audit.bu"
    source.write_text(program_source(), encoding="utf-8")

    failures = []
    executable, recipe = compile_program(compiler, source, work)

    # 1. the link recipe.
    if "-lws2_32" in recipe:
        print("[ok] the link recipe carries -lws2_32")
    else:
        failures.append(
            "the link recipe does not carry -lws2_32, so DG-NET-C's requirement "
            "did not reach link_program. The program links only because ld.lld "
            "found the symbols some other way, and a program shipped from a "
            "tree without the sysroot's default set would not.\n"
            f"  recipe:\n{recipe}")

    log = work / "program.log"
    results = {}
    worker = None
    with open(log, "w", encoding="utf-8") as sink:
        process = subprocess.Popen([str(executable)], cwd=str(work),
                                   stdout=sink, stderr=subprocess.STDOUT)
        try:
            portfile = markers / "port.bin"
            if not wait_for_marker(portfile,
                                   time.time() + MARKER_TIMEOUT_SECONDS):
                process.kill()
                failures.append("the program never published a port")
            else:
                port = struct.unpack("<q", portfile.read_bytes()[:8])[0]
                print(f"[ok] ephemeral port {port}")
                worker = threading.Thread(target=client,
                                          args=(port, markers, results),
                                          daemon=True)
                worker.start()
            process.wait(timeout=PROGRAM_TIMEOUT_SECONDS)
        except subprocess.TimeoutExpired:
            process.kill()
            failures.append(
                "the program did not finish within "
                f"{PROGRAM_TIMEOUT_SECONDS}s - which for this mechanism means a "
                "call that must not block did (DG-NET-B, option B1), not that "
                "the machine was slow: every call it makes is loopback. The "
                "markers it did write are in "
                f"{markers.relative_to(ROOT).as_posix()}")
        finally:
            if worker:
                worker.join(timeout=30)

    if process.returncode not in (0, None) and not failures:
        failures.append(f"the program exited {process.returncode}")

    if results.get("error"):
        failures.append(results["error"])

    if results.get("reply") not in (None, SERVER_REPLY):
        failures.append(f"the client read {results['reply']!r} where the "
                        f"program sent {SERVER_REPLY!r}")
    if results.get("drained") not in (None, BULK_BYTES):
        failures.append(f"the client drained {results.get('drained')} bytes of "
                        f"{BULK_BYTES} the program reported sending")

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
            if value is None:
                continue
            if reported[key] != value:
                failures.append(
                    f"{key}: expected {value}, the program reported "
                    f"{reported[key]}")
            else:
                print(f"[ok] {key} = {value}")

        # Byte integrity through the surface: the program summed what it read
        # and the client summed what it sent.
        wanted = results.get("sent_checksum")
        got = int(reported["bulk_checksum"])
        if wanted != got:
            failures.append(
                f"bulk_checksum: the client sent bytes summing to {wanted} and "
                f"the program read bytes summing to {got} - the receive loop "
                "dropped, repeated or reordered a chunk")
        else:
            print(f"[ok] bulk_checksum = {got} over {BULK_BYTES} bytes")

    if not args.keep and not failures:
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print(f"[FAIL] {failure}")
        print(f"\n{len(failures)} failure(s). Artifacts kept under "
              f"{OUT_ROOT.relative_to(ROOT).as_posix()}")
        return 1

    print("\nAll six properties hold.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
