#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit BUCLE/NETWORKING: loopback TCP sockets, behaviourally.

The socket fragment is runtime C with no language surface. No program compiles
to a call into it yet - BUCHAR live plotting is its first caller - so no
language harness can reach it, and `--check-runtime-fragments` proves only that
its thirteen platform externals resolve and are attributable to ws2_32.dll. That
is the JIT and link-line risk answered, not the mechanism verified.

This closes the rest by linking the fragment's own bitcode into a small C driver
and running it against a Python client in this process. It needs no compiler
front end, no language and no lowering: the eleven entry points are C, so they
can be exercised as C, which is also how a language surface will reach them.

Seven properties, and the third and fourth are the phase's reason for existing.

1. An ephemeral bind reports a usable port. bucle_net_listen(0, ...) binds and
   hands back the port the platform chose, and a client can connect to it. This
   is DG-NET-D's whole answer to "how do you test a socket under --jobs auto":
   a fixed port collides with itself in parallel and fails outright on a machine
   already using it, and there is no third option that has neither property.

2. The listener is on LOOPBACK and nowhere else. Connecting to the reported port
   through 127.0.0.1 succeeds; the same port on this machine's own LAN address
   is refused. That is the security property of the phase - a numerical program
   must not become a network service on a shared machine - and it is the one
   that cannot be argued from a successful connection, because a listener bound
   to 0.0.0.0 passes every other check here.

3. ACCEPT DOES NOT BLOCK. With no client waiting, bucle_net_accept returns
   BUCLE_NET_WOULD_BLOCK immediately rather than parking the caller. This is
   DG-NET-B's option B1 - the reason the runtime needs no threads - and a
   regression in it would not fail any other check: it would HANG, so the driver
   is run under a timeout and a hang is reported as this property failing rather
   than as an infrastructure flake.

4. WOULD_BLOCK AND CLOSED ARE DIFFERENT ANSWERS. A connected socket with nothing
   sent yet reports WOULD_BLOCK; the same socket after the peer closes reports
   CLOSED. Both are zero bytes at the platform, and a stream API that conflates
   them either spins forever on a dead connection or drops a live one. Nothing
   else in this file would notice if they were merged.

5. Bytes arrive intact and in order, both directions, including a payload larger
   than one send call moves - which is what exercises the partial-send contract
   rather than asserting it.

6. The failure vocabulary is a closed set of distinguishable answers: a closed
   socket, a double close and a zero-length transfer each report their own
   category, and every category has text.

7. The blocking mode is observable. bucle_net_set_non_blocking(0) makes the next
   receive on a silent socket block rather than return WOULD_BLOCK, which is the
   only way to demonstrate that the non-blocking mode the other properties rely
   on is being SET rather than merely being the platform's default.

Usage:
    python tests/runtime/check_loopback_socket.py [--build <dev|stable>] [--keep]

Exit code 0 when all seven hold. Artifacts are emitted under local/tmp/ per
repository artifact policy.
"""

import argparse
import pathlib
import shutil
import socket
import subprocess
import sys
import threading

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

OUT_ROOT = ROOT / "local" / "tmp" / "loopback_socket"

# The BUCLE_NET_* vocabulary, mirrored from the `loopback sockets` block of
# src/compiler/backend/runtime/fragments/bucle_rt_platform.h. Restated here
# rather than parsed out of it on purpose, exactly as check_dynamic_loader.py
# restates BUCLE_DL_*: an audit that read the values from the file under test
# would agree with a renumbering that broke every caller.
OK, INVALID, WOULD_BLOCK, CLOSED, IN_USE, REFUSED, UNAVAILABLE, PLATFORM = range(8)

# What the two sides say to each other. Asymmetric on purpose: a driver that
# echoed what it received would pass this check while transposing the two
# directions, because both halves would then carry the same bytes.
CLIENT_GREETING = b"ping from the client"
SERVER_REPLY = b"pong from the fragment"

# Larger than a loopback send buffer will move in one call on any realistic
# Windows, so the driver's send loop has to iterate and the partial-send
# contract is exercised rather than asserted. 4 MiB, in a repeating pattern a
# misordered or duplicated chunk cannot survive.
BULK_BYTES = 4 * 1024 * 1024

# How long the driver may take. It is doing no work that can be slow - every
# call is loopback or a poll - so anything near this is property 3 having
# regressed into a blocking accept.
DRIVER_TIMEOUT_SECONDS = 60

DRIVER_SOURCE = r"""
#include <stdint.h>
#include <stdio.h>

/* The driver declares the eleven entry points itself rather than including the
   generated bucle_rt_abi.h. That is deliberate, and it is check_dynamic_loader's
   argument repeated: a language surface reaches this ABI by declaring it, so
   declaring it here is the same act, and a signature that drifted from the
   description would fail to LINK rather than quietly agreeing with a header both
   sides generated from the same file. */
uint64_t    bucle_net_invalid_socket(void);
int32_t     bucle_net_init(uint32_t* os_error);
int32_t     bucle_net_cleanup(uint32_t* os_error);
int32_t     bucle_net_listen(int32_t port, int32_t backlog, uint64_t* socket_out,
                             int32_t* port_out, uint32_t* os_error);
int32_t     bucle_net_accept(uint64_t listener, uint64_t* socket_out,
                             uint32_t* os_error);
int32_t     bucle_net_receive(uint64_t handle, uint8_t* buffer, int64_t capacity,
                              int64_t* received, uint32_t* os_error);
int32_t     bucle_net_send(uint64_t handle, const uint8_t* buffer, int64_t length,
                           int64_t* sent, uint32_t* os_error);
int32_t     bucle_net_shutdown_send(uint64_t handle, uint32_t* os_error);
int32_t     bucle_net_close(uint64_t handle, uint32_t* os_error);
int32_t     bucle_net_set_non_blocking(uint64_t handle, int32_t non_blocking,
                                       uint32_t* os_error);
const char* bucle_net_category_text(int32_t category);

#define GREETING_BYTES %d
#define REPLY   "%s"
#define REPLY_BYTES %d
#define BULK_BYTES %dLL

static uint8_t scratch[65536];

/* Poll until a connection arrives, counting how many times the answer was
   "not yet". The count is what proves accept did not block: a blocking accept
   would return on the first call having waited, so a count of zero with a
   client that connects later is the regression this exists to catch.

   The loop is bounded. A caller that polled forever would turn a broken accept
   into a hung test, and the point of B1 is that the caller keeps its own
   control flow - including its own idea of when to give up. */
static int32_t poll_accept(uint64_t listener, uint64_t* accepted,
                           int64_t* polls, uint32_t* os_error) {
  int64_t attempts = 0;
  for (; attempts < 200000000LL; ++attempts) {
    const int32_t category = bucle_net_accept(listener, accepted, os_error);
    if (category != %d) { *polls = attempts; return category; }
  }
  *polls = attempts;
  return %d;
}

/* Receive exactly `wanted` bytes, checking the repeating pattern as they
   arrive rather than buffering four megabytes to compare at the end. Returns
   the category that ended the loop. */
static int32_t drain_pattern(uint64_t handle, int64_t wanted, int64_t* got,
                             int32_t* pattern_ok, uint32_t* os_error) {
  int64_t total = 0;
  *pattern_ok = 1;
  while (total < wanted) {
    int64_t received = 0;
    const int32_t category =
        bucle_net_receive(handle, scratch, (int64_t)sizeof scratch, &received,
                          os_error);
    if (category == %d) continue;          /* WOULD_BLOCK: poll again */
    if (category != 0) { *got = total; return category; }
    for (int64_t i = 0; i < received; ++i)
      if (scratch[i] != (uint8_t)((total + i) %% 251)) *pattern_ok = 0;
    total += received;
  }
  *got = total;
  return 0;
}

/* Send `length` bytes of the same pattern, honouring partial sends. A send loop
   that assumed one call moved everything would silently truncate here, which is
   why the payload is larger than a send buffer. */
static int32_t push_pattern(uint64_t handle, int64_t length, int64_t* moved,
                            uint32_t* os_error) {
  int64_t total = 0;
  while (total < length) {
    int64_t chunk = length - total;
    int64_t sent = 0;
    int32_t category;
    if (chunk > (int64_t)sizeof scratch) chunk = (int64_t)sizeof scratch;
    for (int64_t i = 0; i < chunk; ++i)
      scratch[i] = (uint8_t)((total + i) %% 251);
    category = bucle_net_send(handle, scratch, chunk, &sent, os_error);
    if (category == %d) continue;          /* WOULD_BLOCK: nothing moved yet */
    if (category != 0) { *moved = total; return category; }
    total += sent;
  }
  *moved = length;
  return 0;
}

int main(void) {
  uint64_t listener = 0;
  uint64_t connection = 0;
  uint64_t invalid = bucle_net_invalid_socket();
  uint32_t os_error = 12345;
  int32_t port = 0;
  int32_t category;
  int64_t polls = 0;
  int64_t moved = 0;
  int32_t pattern_ok = 0;

  printf("init=%%d\n", bucle_net_init(&os_error));
  printf("init_os_error=%%u\n", os_error);

  /* Argument checking, before anything is open. Each of these must be refused
     without reaching the platform. */
  printf("listen_null_socket=%%d\n",
         bucle_net_listen(0, 0, 0, &port, &os_error));
  printf("listen_null_port=%%d\n",
         bucle_net_listen(0, 0, &listener, 0, &os_error));
  printf("listen_port_too_large=%%d\n",
         bucle_net_listen(65536, 0, &listener, &port, &os_error));
  printf("listen_port_negative=%%d\n",
         bucle_net_listen(-1, 0, &listener, &port, &os_error));
  printf("accept_null_socket=%%d\n", bucle_net_accept(0, 0, &os_error));
  printf("close_invalid=%%d\n", bucle_net_close(invalid, &os_error));

  /* 1. an ephemeral bind reports a usable port */
  os_error = 12345;
  listener = invalid;
  port = 0;
  category = bucle_net_listen(0, 16, &listener, &port, &os_error);
  printf("listen=%%d\n", category);
  printf("listen_os_error=%%u\n", os_error);
  printf("listener_valid=%%d\n", listener != invalid);
  printf("port_assigned=%%d\n", port > 0 && port <= 65535);
  if (category != 0) return 3;

  /* The port is the only thing the client cannot guess, so it goes out on its
     own line and the harness reads it before it connects. Flushed because the
     reader is a pipe, which is block buffered. */
  printf("PORT %%d\n", port);
  fflush(stdout);

  /* 3. accept does not block: the client is told the port only now, so every
     poll before it connects must answer WOULD_BLOCK rather than wait. */
  category = poll_accept(listener, &connection, &polls, &os_error);
  printf("accept=%%d\n", category);
  printf("accept_polled=%%d\n", polls > 0);
  printf("connection_valid=%%d\n", connection != invalid);
  if (category != 0) return 4;

  /* 4. nothing sent yet is WOULD_BLOCK, not CLOSED. The client is holding the
     connection open and deliberately silent at this point. */
  {
    int64_t received = 12345;
    printf("silent=%%d\n",
           bucle_net_receive(connection, scratch, (int64_t)sizeof scratch,
                             &received, &os_error));
    printf("silent_received=%%d\n", (int)received);
  }

  /* 7. the mode is observable: blocking, the same silent socket waits for the
     greeting instead of answering WOULD_BLOCK. The client sends it a moment
     after seeing this line, so a receive that returned immediately would report
     WOULD_BLOCK and fail the check. */
  printf("SILENT_DONE\n");
  fflush(stdout);
  printf("set_blocking=%%d\n",
         bucle_net_set_non_blocking(connection, 0, &os_error));
  {
    int64_t received = 0;
    category = bucle_net_receive(connection, scratch, (int64_t)sizeof scratch,
                                 &received, &os_error);
    printf("blocking_receive=%%d\n", category);
    printf("greeting_bytes=%%d\n", (int)received);
    printf("greeting_ok=%%d\n", received == GREETING_BYTES);
  }
  printf("set_non_blocking=%%d\n",
         bucle_net_set_non_blocking(connection, 1, &os_error));

  /* 5. bytes go back out intact */
  {
    int64_t sent = 0;
    const uint8_t* reply = (const uint8_t*)REPLY;
    int64_t total = 0;
    while (total < REPLY_BYTES) {
      category = bucle_net_send(connection, reply + total,
                                (int64_t)REPLY_BYTES - total, &sent, &os_error);
      if (category == %d) continue;
      if (category != 0) break;
      total += sent;
    }
    printf("reply=%%d\n", category);
    printf("reply_bytes=%%d\n", (int)total == REPLY_BYTES);
  }

  /* zero-length transfers are caller defects, not no-ops */
  {
    int64_t moved_zero = 12345;
    printf("receive_zero=%%d\n",
           bucle_net_receive(connection, scratch, 0, &moved_zero, &os_error));
    printf("send_zero=%%d\n",
           bucle_net_send(connection, scratch, 0, &moved_zero, &os_error));
    printf("receive_null_buffer=%%d\n",
           bucle_net_receive(connection, 0, 16, &moved_zero, &os_error));
    printf("receive_null_out=%%d\n",
           bucle_net_receive(connection, scratch, 16, 0, &os_error));
  }

  /* 5, continued: a payload no single send moves, in both directions. */
  printf("bulk_send=%%d\n", push_pattern(connection, BULK_BYTES, &moved,
                                         &os_error));
  printf("bulk_sent_all=%%d\n", moved == BULK_BYTES);
  printf("bulk_receive=%%d\n", drain_pattern(connection, BULK_BYTES, &moved,
                                             &pattern_ok, &os_error));
  printf("bulk_received_all=%%d\n", moved == BULK_BYTES);
  printf("bulk_pattern_ok=%%d\n", pattern_ok);

  /* the half-close a response ends with */
  printf("shutdown_send=%%d\n", bucle_net_shutdown_send(connection, &os_error));

  /* 4, the other half: once the client has closed, the SAME socket that
     answered WOULD_BLOCK answers CLOSED. */
  printf("SHUTDOWN_DONE\n");
  fflush(stdout);
  {
    int64_t received = 12345;
    int64_t attempts = 0;
    for (; attempts < 200000000LL; ++attempts) {
      category = bucle_net_receive(connection, scratch,
                                   (int64_t)sizeof scratch, &received,
                                   &os_error);
      if (category != %d) break;
    }
    printf("peer_closed=%%d\n", category);
    printf("peer_closed_received=%%d\n", (int)received);
  }

  printf("close_connection=%%d\n", bucle_net_close(connection, &os_error));
  printf("receive_after_close=%%d\n",
         bucle_net_receive(connection, scratch, 16, &moved, &os_error));
  printf("close_listener=%%d\n", bucle_net_close(listener, &os_error));

  printf("text_ok=%%d\n", bucle_net_category_text(0) != 0
                          && bucle_net_category_text(2) != 0
                          && bucle_net_category_text(99) != 0);

  printf("cleanup=%%d\n", bucle_net_cleanup(&os_error));
  return 0;
}
""" % (len(CLIENT_GREETING), SERVER_REPLY.decode("ascii"), len(SERVER_REPLY),
       BULK_BYTES, WOULD_BLOCK, UNAVAILABLE, WOULD_BLOCK, WOULD_BLOCK,
       WOULD_BLOCK, WOULD_BLOCK)


def find_clang() -> str:
    found = shutil.which("clang") or shutil.which("clang.exe")
    if found:
        return found
    raise SystemExit("clang not found on PATH; it links the fragment bitcode "
                     "into the driver")


def fragment_bitcode(compiler: pathlib.Path) -> pathlib.Path:
    # <build>/bin/Release/bucle.exe -> <build>/gen/runtime_fragments
    path = compiler.parents[2] / "gen" / "runtime_fragments" / "bucle_net_rt.bc"
    if not path.is_file():
        raise SystemExit(f"socket fragment bitcode not found: {path}")
    return path


def build_driver(clang: str, bitcode: pathlib.Path) -> pathlib.Path:
    """Link the fragment's own bitcode into a C driver.

    `-lws2_32` is on this command line because the driver is an ordinary C
    program rather than a BUCLE-compiled one: DG-NET-C carries the requirement
    onto a compiled program's link line through fragment selection, and nothing
    of that mechanism is in play here. That is worth stating plainly, because it
    means this file does NOT test the link-line half of DG-NET-C - the BUCHAR
    suite does, by linking programs.
    """
    if OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT)
    OUT_ROOT.mkdir(parents=True, exist_ok=True)
    source = OUT_ROOT / "driver.c"
    source.write_text(DRIVER_SOURCE, encoding="utf-8")
    driver = OUT_ROOT / "driver.exe"
    step = [clang, "-O1", "-o", str(driver), str(source), str(bitcode),
            "-lws2_32"]
    result = subprocess.run([str(c) for c in step], capture_output=True,
                            text=True)
    if result.returncode != 0:
        raise SystemExit("driver build failed:\n  " + " ".join(step) + "\n"
                         + result.stdout + result.stderr)
    return driver


def lan_address() -> str:
    """This machine's own non-loopback IPv4 address, or "" if it has none.

    Obtained by asking the routing table which local address a UDP socket would
    use to reach a public address. The datagram socket is never sent on, so
    nothing leaves the machine and the address does not have to be reachable -
    connect() on UDP only selects a route.
    """
    probe = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        probe.connect(("203.0.113.1", 9))   # TEST-NET-3, routed nowhere
        address = probe.getsockname()[0]
    except OSError:
        return ""
    finally:
        probe.close()
    return "" if address.startswith("127.") else address


def client(port: int, stage, results: dict) -> None:
    """The other end of the connection, driven by the driver's own progress.

    It waits for each stage marker before acting, because three of the seven
    properties are about WHEN something happens rather than about what is sent:
    the accept poll count is only meaningful if the client connects after the
    driver started polling, the blocking receive only proves anything if the
    greeting arrives after the driver has already asked for it, and CLOSED only
    follows WOULD_BLOCK if the close comes after the driver saw the silence.
    """
    try:
        conn = socket.create_connection(("127.0.0.1", port), timeout=30)
    except OSError as error:                       # pragma: no cover - a fault
        results["error"] = f"client could not connect to 127.0.0.1:{port}: {error}"
        return
    try:
        conn.settimeout(30)
        # 2. the same port on the LAN address must NOT be reachable.
        external = lan_address()
        if not external:
            results["loopback_only"] = "skip"
        else:
            probe = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            probe.settimeout(5)
            try:
                probe.connect((external, port))
                results["loopback_only"] = "connected"
                probe.close()
            except OSError:
                results["loopback_only"] = "refused"
            finally:
                probe.close()

        stage["silent"].wait(30)
        conn.sendall(CLIENT_GREETING)

        reply = b""
        while len(reply) < len(SERVER_REPLY):
            chunk = conn.recv(len(SERVER_REPLY) - len(reply))
            if not chunk:
                break
            reply += chunk
        results["reply"] = reply

        # The driver sends four megabytes and expects them back. Reading and
        # echoing in one loop keeps both send buffers moving; doing the read
        # first and the write after would deadlock once both filled, which is
        # the standard trap and is worth not falling into in the test either.
        echoed = 0
        conn.settimeout(60)
        while echoed < BULK_BYTES:
            chunk = conn.recv(min(1 << 16, BULK_BYTES - echoed))
            if not chunk:
                break
            conn.sendall(chunk)
            echoed += len(chunk)
        results["echoed"] = echoed

        stage["shutdown"].wait(60)
        conn.shutdown(socket.SHUT_WR)
    except OSError as error:                       # pragma: no cover - a fault
        results["error"] = f"client failed: {error}"
    finally:
        conn.close()


def expected() -> list:
    """What the driver must print, in order.

    Stated as a list rather than a golden file because every line is an
    assertion about one named property, and a diff against a blob would not say
    which one moved.
    """
    return [
        ("init", OK),
        ("init_os_error", 0),
        # argument checking, before the platform is reached
        ("listen_null_socket", INVALID),
        ("listen_null_port", INVALID),
        ("listen_port_too_large", INVALID),
        ("listen_port_negative", INVALID),
        ("accept_null_socket", INVALID),
        ("close_invalid", INVALID),
        # 1. an ephemeral bind reports a usable port
        ("listen", OK),
        ("listen_os_error", 0),
        ("listener_valid", 1),
        ("port_assigned", 1),
        # 3. accept did not block - it answered WOULD_BLOCK until a client came
        ("accept", OK),
        ("accept_polled", 1),
        ("connection_valid", 1),
        # 4. silence is WOULD_BLOCK, and nothing was received
        ("silent", WOULD_BLOCK),
        ("silent_received", 0),
        # 7. the mode is observable: blocking, the same socket waits
        ("set_blocking", OK),
        ("blocking_receive", OK),
        ("greeting_bytes", len(CLIENT_GREETING)),
        ("greeting_ok", 1),
        ("set_non_blocking", OK),
        # 5. bytes go back out intact
        ("reply", OK),
        ("reply_bytes", 1),
        # 6. zero-length and null transfers are caller defects
        ("receive_zero", INVALID),
        ("send_zero", INVALID),
        ("receive_null_buffer", INVALID),
        ("receive_null_out", INVALID),
        # 5, continued: more than one send call moves, both directions
        ("bulk_send", OK),
        ("bulk_sent_all", 1),
        ("bulk_receive", OK),
        ("bulk_received_all", 1),
        ("bulk_pattern_ok", 1),
        ("shutdown_send", OK),
        # 4, the other half: after the peer closes, the same call says CLOSED
        ("peer_closed", CLOSED),
        ("peer_closed_received", 0),
        ("close_connection", OK),
        ("receive_after_close", CLOSED),
        ("close_listener", OK),
        ("text_ok", 1),
        ("cleanup", OK),
    ]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--build", choices=("dev", "stable"),
                        help="which build tree's compiler locates the fragment")
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted driver")
    args = parser.parse_args()

    compiler = pathlib.Path(
        bucle_locator.resolve_or_exit(root=ROOT, build=args.build))
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")
    clang = find_clang()
    bitcode = fragment_bitcode(compiler)
    print(f"fragment: {bitcode.name}")

    driver = build_driver(clang, bitcode)

    failures = []
    reported = {}
    order = []
    results = {}
    stage = {"silent": threading.Event(), "shutdown": threading.Event()}

    process = subprocess.Popen([str(driver)], stdout=subprocess.PIPE,
                               stderr=subprocess.PIPE, text=True,
                               bufsize=1)
    worker = None
    try:
        # The driver's stdout drives the whole exchange: it names the port it
        # got, and then marks the two points where the client must act rather
        # than race. Reading it line by line is what makes those orderings
        # deterministic instead of timing-dependent.
        for line in process.stdout:
            line = line.rstrip("\n")
            if line.startswith("PORT "):
                port = int(line.split()[1])
                print(f"[ok] ephemeral port {port}")
                worker = threading.Thread(target=client,
                                          args=(port, stage, results),
                                          daemon=True)
                worker.start()
                continue
            if line == "SILENT_DONE":
                stage["silent"].set()
                continue
            if line == "SHUTDOWN_DONE":
                stage["shutdown"].set()
                continue
            if "=" not in line:
                failures.append(f"driver printed an unparsable line: {line!r}")
                continue
            key, _, value = line.partition("=")
            reported[key] = value
            order.append(key)
        process.wait(timeout=DRIVER_TIMEOUT_SECONDS)
    except subprocess.TimeoutExpired:
        process.kill()
        failures.append(
            "the driver did not finish within "
            f"{DRIVER_TIMEOUT_SECONDS}s - which for this mechanism means a call "
            "that must not block did (BUCLE/NETWORKING, DG-NET-B option B1), "
            "not that the machine was slow: every call it makes is loopback")
    finally:
        # The events are set unconditionally so a client thread waiting on a
        # marker the driver never printed exits rather than holding the run.
        stage["silent"].set()
        stage["shutdown"].set()
        if worker:
            worker.join(timeout=30)

    if process.returncode not in (0, None) and not failures:
        failures.append(f"driver exited {process.returncode}: "
                        f"{process.stderr.read()}")

    if results.get("error"):
        failures.append(results["error"])

    wanted = expected()
    if order != [key for key, _ in wanted]:
        failures.append("driver reported a different set of properties than "
                        f"this audit asserts:\n  reported: {order}\n"
                        f"  expected: {[k for k, _ in wanted]}")
    else:
        for key, value in wanted:
            if reported[key] != str(value):
                failures.append(
                    f"{key}: expected {value}, driver reported {reported[key]}")
            else:
                print(f"[ok] {key} = {value}")

    # 2. the listener answered on loopback and refused the LAN address.
    reachability = results.get("loopback_only")
    if reachability == "connected":
        failures.append(
            "the listener accepted a connection on this machine's own LAN "
            "address - it is bound to 0.0.0.0 rather than to 127.0.0.1, which "
            "makes any program using it a network service on a shared machine "
            "(BUCLE/NETWORKING, the loopback-only rule)")
    elif reachability == "refused":
        print("[ok] the LAN address refused the same port")
    else:
        print("[skip] this machine has no non-loopback IPv4 address, so the "
              "loopback-only property could not be measured here")

    if results.get("reply") not in (None, SERVER_REPLY):
        failures.append(f"the client received {results['reply']!r} rather than "
                        f"{SERVER_REPLY!r}")
    elif results.get("reply") == SERVER_REPLY:
        print("[ok] the client received the fragment's reply intact")

    if results.get("echoed") not in (None, BULK_BYTES):
        failures.append(f"the client echoed {results.get('echoed')} bytes of "
                        f"{BULK_BYTES}")

    if not args.keep and OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print("FAIL: " + failure)
        return 1
    print("\nloopback TCP sockets hold")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
