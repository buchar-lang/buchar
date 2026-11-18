/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_net_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime over the platform's
 * documented API and the C runtime; no other implementation was a source.
 *
 * BUCLE/NETWORKING - loopback TCP sockets.
 *
 * WHAT IT IS. Eleven entry points: initialise and shut down the platform's
 * socket library, open a listener on the loopback interface and report the port
 * it actually got, take a waiting connection without blocking, move bytes in
 * either direction, half-close the sending side, close a socket, change a
 * socket's blocking mode, name the invalid-socket sentinel, and name a failure
 * category. That is the whole mechanism.
 *
 * WHAT IT DELIBERATELY IS NOT, and this is the load-bearing half of the phase.
 *
 * There is NO PROTOCOL here (DG-NET-A, option A1). No request line is parsed,
 * no response is composed, no header is read or written, no route is matched.
 * A byte stream is what this offers and a byte stream is all it offers.
 * Framing HTTP is generic string handling with no platform in it - exactly the
 * kind of thing the repository keeps out of core by policy - so it belongs to
 * whichever language acquires the surface, where the harness can reach it, a
 * golden can pin it and a reader can see it. A text protocol compiled into the
 * runtime would be logic no language can inspect and no test can exercise.
 *
 * There is NO OUTBOUND CONNECTION, no name resolution, no TLS, no IPv6 beyond
 * what loopback needs, and no datagram. Each is excluded by name in the phase
 * specification, and each would be a mechanism of its own rather than a
 * parameter on one of these.
 *
 * There is NO INTERFACE CHOICE. Every listener binds 127.0.0.1, and the door
 * it binds through takes no address - see bucle_rt_sock_bind_loopback. A
 * numerical program should not be able to become a network service on a shared
 * machine, and the way to guarantee that is to have no argument that could ask
 * for it rather than a check that could be relaxed later.
 *
 * WHY IT IS BUCLE'S, AND WHY IT IS A RUNTIME FRAGMENT. LA4 puts the target
 * platform's own entry points in bucle_rt_platform.h "always", and a socket is
 * one. It carries no language name on LA1's own test: a byte stream is not a
 * BUCHAR idea, and accepting a connection contains no language decision. The
 * split it inherits is the one the file surface already demonstrates -
 * bucle_io_rt.c is the neutral fragment, the language's runtime .cpp is the
 * caller, and the language's semantic JSON carries the surface. This phase
 * writes the first of those three and none of the others, which is why nothing
 * in any language can reach it when it lands. BUCLE/DYNLOAD-1 shipped the same
 * way and for the same reason.
 *
 * WHY IT IS A FRAGMENT OF ITS OWN. DG-RT-B's whole-cluster rule, read the way
 * bucle_arith_rt.c and bucle_dynlib_rt.c read it: a cluster is linked whole,
 * and practically no program opens a socket. Folding these eleven symbols into
 * bucle_io_rt.c would tie every program that opens a FILE to Winsock, and this
 * fragment carries more than bitcode with it - DG-NET-C makes it the first
 * fragment that contributes an entry to the program's LINK LINE, so a program
 * that acquired it by accident would acquire a ws2_32 import with it. The
 * closure has to be exactly these eleven symbols, and it is: nothing here calls
 * a symbol of any other fragment, and every platform call goes through an
 * always_inline door in bucle_rt_platform.h's `loopback sockets` block.
 *
 * It registers in registerCoreRuntimeFragments beside the string, math, arith,
 * bud, text, io, oom, dynlib, time and args fragments, for their reason: no
 * language adapter owns it, and requiring one would put a neutral primitive
 * behind a language provider that may not be in the picture.
 *
 * NO ALLOCATION, ANYWHERE. Deliberate, and it is what keeps this file out of
 * BUCLE/RUNTIME-8's two-answer rule entirely: a mechanism that never allocates
 * needs neither a workspace to abort nor a checked door to trap through. Every
 * buffer these entry points touch is the caller's, and the two structures the
 * platform block needs are stack locals of a stated size.
 *
 * NO PROCESS-WIDE STATE. DG-1-18-D, applied here as it was to the file handle
 * and to the loader. There is in particular no "is Winsock started" flag: the
 * platform keeps that reference count itself, so bucle_net_init and
 * bucle_net_cleanup pass the pairing through and hold nothing. A flag here
 * would be wrong in the one case that matters - two independent parts of one
 * program each initialising and each cleaning up - and it would be the
 * process-wide mutable state the whole runtime refuses.
 *
 * NOTHING HERE TERMINATES A PROGRAM. DG-1-18-C, and the io fragment's rule
 * restated: every entry point returns a BUCLE_NET_* category and hands the
 * platform's own number back through an `os_error` out-parameter. A failed
 * accept is a value, never an abort.
 *
 * BLOCKING. Every socket this file produces is non-blocking by the time the
 * caller sees it (DG-NET-B, option B1). bucle_net_listen sets the mode on the
 * listener and bucle_net_accept sets it again on the accepted socket rather
 * than relying on Windows' inheritance rule, so the property is established by
 * this file rather than by a platform behaviour a port might not share. The
 * mode door stays exposed because a mode that cannot be observed cannot be
 * tested, and tests/runtime/check_loopback_socket.py observes it.
 *
 * PLATFORM. Windows only, which is what the whole build targets
 * (x86_64-w64-mingw32). There is no #if here and none is wanted: every
 * platform-specific line lives in bucle_rt_platform.h's `loopback sockets`
 * block, which a port replaces, and adding a second branch this repository
 * cannot build or test would be the speculative infrastructure the change
 * discipline forbids.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_abi.h"

#include <stdint.h>

/* The largest transfer one recv or send call is asked for.
 *
 * Winsock's lengths are `int`, and the ABI above this file speaks in int64_t
 * because every other BUCLE length does. A caller asking for more than fits is
 * clamped rather than refused: a stream transfer is already partial by nature
 * and the caller is already reading how many bytes moved, so a clamp costs one
 * extra iteration of a loop that had to exist anyway, while a refusal would
 * cost a special case in every caller.
 *
 * INT32_MAX rather than a smaller round number because the clamp is a ceiling
 * on what the platform can express, not a buffering policy this file has an
 * opinion about. */
#define BUCLE_NET_MAX_TRANSFER 2147483647LL

/* Report a category and, where the caller asked for it, the platform's own
 * number. Every exit from every entry point below goes through this or through
 * bucle_net_ok, so an out-parameter is never left holding a previous call's
 * value - the discipline bucle_dynlib_fail established. */
static int32_t bucle_net_fail(uint32_t* os_error, int32_t category,
                              int32_t code) {
  if (os_error) *os_error = (uint32_t)code;
  return category;
}

/* Report the platform's current failure, normalized. Reached only once a call
 * has already failed. */
static int32_t bucle_net_failed(uint32_t* os_error) {
  const int32_t code = bucle_rt_sock_error();
  return bucle_net_fail(os_error, bucle_rt_sock_category(code), code);
}

static int32_t bucle_net_ok(uint32_t* os_error) {
  if (os_error) *os_error = 0;
  return BUCLE_NET_OK;
}

/* The all-ones sentinel, as a value rather than as a constant every caller
 * restates.
 *
 * This exists because the sentinel is the one part of the socket's
 * representation a caller cannot avoid knowing, and because it is exactly the
 * kind of number a language surface would otherwise hard-code into its own
 * lowering table - where it would be a second statement of a platform fact with
 * nothing keeping the two equal. A language asks this file instead, and the
 * width question stays inside the platform door where it belongs: the ABI says
 * uint64_t, the platform says UINT_PTR, and the cast happens here.
 *
 * It takes no `os_error` because it cannot fail, and it is the only entry point
 * in this file of which that is true. */
uint64_t bucle_net_invalid_socket(void) {
  return (uint64_t)BUCLE_RT_SOCK_INVALID;
}

/* Initialise the platform's socket library.
 *
 * Every other entry point in this file except bucle_net_invalid_socket and
 * bucle_net_category_text requires this to have succeeded, and each pairs with
 * exactly one bucle_net_cleanup. The pairing is the CALLER's to keep, and this
 * file keeps no count of its own beside the platform's - see the file comment
 * on DG-1-18-D.
 *
 * WSAStartup reports its failure as the return value rather than through the
 * last-error channel, because there is no initialised library for a last error
 * to live in yet. It is the one call in this mechanism whose code is read
 * directly rather than through bucle_rt_sock_error. */
int32_t bucle_net_init(uint32_t* os_error) {
  const int32_t code = bucle_rt_sock_startup();
  if (code != 0)
    return bucle_net_fail(os_error, bucle_rt_sock_category(code), code);
  return bucle_net_ok(os_error);
}

/* Drop one initialisation. The platform tears the library down on the last one,
 * at which point every socket still open becomes invalid - which is why a
 * caller closes its sockets before it cleans up, and why this file cannot do
 * that for it: it holds no registry of what is open, by design. */
int32_t bucle_net_cleanup(uint32_t* os_error) {
  if (bucle_rt_sock_cleanup() == BUCLE_RT_SOCK_ERROR)
    return bucle_net_failed(os_error);
  return bucle_net_ok(os_error);
}

/* Open a non-blocking listener on 127.0.0.1 and report the port it bound.
 *
 * `port` may be 0, which asks the platform for an ephemeral one; `*port_out`
 * then receives what it chose. That is the supported way to use this, and
 * DG-NET-D's test depends on it: a fixed port fails on a machine already using
 * it and collides with itself under --jobs auto. A caller that names a port
 * gets that port or BUCLE_NET_IN_USE.
 *
 * `backlog` is the number of connections the platform may queue before it
 * starts refusing them. Zero or less asks for the platform's own default, which
 * is what a caller with no opinion should want.
 *
 * THE INTERFACE IS NOT A PARAMETER. There is no argument here that names an
 * address, because bucle_rt_sock_bind_loopback takes none - the loopback
 * restriction is the shape of the call rather than a check inside it.
 *
 * On any failure the socket is closed before returning, so a partial listener
 * never escapes: there are four platform calls between `socket` and success and
 * each of them can fail, which without this would leave a descriptor the caller
 * never learned about and therefore can never close. `*socket_out` is the
 * invalid sentinel and `*port_out` is 0 on every failing path. */
int32_t bucle_net_listen(int32_t port, int32_t backlog, uint64_t* socket_out,
                         int32_t* port_out, uint32_t* os_error) {
  BucleRtSocket listener;
  int32_t bound;

  if (!socket_out || !port_out) return bucle_net_fail(os_error, BUCLE_NET_INVALID, 0);
  *socket_out = (uint64_t)BUCLE_RT_SOCK_INVALID;
  *port_out = 0;
  if (port < 0 || port > 65535) return bucle_net_fail(os_error, BUCLE_NET_INVALID, 0);

  listener = bucle_rt_sock_open();
  if (listener == BUCLE_RT_SOCK_INVALID) return bucle_net_failed(os_error);

  if (bucle_rt_sock_bind_loopback(listener, (uint16_t)port) == BUCLE_RT_SOCK_ERROR) {
    const int32_t category = bucle_net_failed(os_error);
    bucle_rt_sock_close(listener);
    return category;
  }

  /* Before listen, deliberately. A listener that is already accepting while
     still in blocking mode could hand out a blocking connection to a caller
     that is polling, which is the one state B1 must never produce. */
  if (bucle_rt_sock_set_non_blocking(listener, 1) == BUCLE_RT_SOCK_ERROR) {
    const int32_t category = bucle_net_failed(os_error);
    bucle_rt_sock_close(listener);
    return category;
  }

  if (bucle_rt_sock_listen(listener, backlog > 0 ? backlog : 0) == BUCLE_RT_SOCK_ERROR) {
    const int32_t category = bucle_net_failed(os_error);
    bucle_rt_sock_close(listener);
    return category;
  }

  /* Read back what was actually bound. For an ephemeral request this is the
     only way the caller learns the port at all; for a named one it is a
     confirmation that costs one call and removes a whole class of caller
     assumption. */
  bound = bucle_rt_sock_port(listener);
  if (bound <= 0) {
    const int32_t category = bucle_net_failed(os_error);
    bucle_rt_sock_close(listener);
    return category;
  }

  *socket_out = (uint64_t)listener;
  *port_out = bound;
  return bucle_net_ok(os_error);
}

/* Take one waiting connection, or report that none is waiting.
 *
 * BUCLE_NET_WOULD_BLOCK is the ORDINARY answer and not a failure: under B1 a
 * caller polls this once per iteration of its own loop and will see it far more
 * often than it sees a connection. `*socket_out` is the invalid sentinel in
 * that case, exactly as it is on a real failure, so a caller distinguishes the
 * two by the category rather than by the handle.
 *
 * The accepted socket is set non-blocking here rather than relying on Windows'
 * rule that it inherits the listener's mode. The rule is real, but a port to a
 * platform that does not share it would silently produce a blocking connection
 * from a non-blocking listener - the exact state B1 exists to prevent - and the
 * cost of not relying on it is one call per connection.
 *
 * A failure to set the mode closes the accepted socket rather than handing back
 * a connection whose blocking behaviour this file cannot vouch for. */
int32_t bucle_net_accept(uint64_t listener, uint64_t* socket_out,
                         uint32_t* os_error) {
  BucleRtSocket accepted;

  if (!socket_out) return bucle_net_fail(os_error, BUCLE_NET_INVALID, 0);
  *socket_out = (uint64_t)BUCLE_RT_SOCK_INVALID;

  accepted = bucle_rt_sock_accept((BucleRtSocket)listener);
  if (accepted == BUCLE_RT_SOCK_INVALID) return bucle_net_failed(os_error);

  if (bucle_rt_sock_set_non_blocking(accepted, 1) == BUCLE_RT_SOCK_ERROR) {
    const int32_t category = bucle_net_failed(os_error);
    bucle_rt_sock_close(accepted);
    return category;
  }

  *socket_out = (uint64_t)accepted;
  return bucle_net_ok(os_error);
}

/* Read up to `capacity` bytes into `buffer`, reporting how many arrived.
 *
 * Three outcomes a caller must tell apart, and the category is what tells them:
 *
 *   BUCLE_NET_OK          bytes arrived; `*received` is how many, always > 0
 *   BUCLE_NET_WOULD_BLOCK nothing has arrived YET; `*received` is 0 and the
 *                         connection is still open
 *   BUCLE_NET_CLOSED      the peer closed its sending side; `*received` is 0
 *                         and nothing more will ever arrive
 *
 * The second and third are the pair that a stream API gets wrong most often,
 * because both present as "zero bytes" at the platform. recv returning 0 means
 * orderly shutdown and recv failing with WSAEWOULDBLOCK means try again, and a
 * caller that conflated them would either spin forever on a closed connection
 * or drop a live one. They are separate categories here for that reason.
 *
 * A capacity of 0 is a caller defect rather than a no-op: recv with a zero
 * length returns 0 on Windows, which this file would then have to report as
 * CLOSED on a connection that is fine. Refusing it keeps that reading true. */
int32_t bucle_net_receive(uint64_t handle, uint8_t* buffer, int64_t capacity,
                          int64_t* received, uint32_t* os_error) {
  int32_t moved;
  int32_t request;

  if (!received) return bucle_net_fail(os_error, BUCLE_NET_INVALID, 0);
  *received = 0;
  if (!buffer || capacity <= 0) return bucle_net_fail(os_error, BUCLE_NET_INVALID, 0);

  request = (int32_t)(capacity > BUCLE_NET_MAX_TRANSFER ? BUCLE_NET_MAX_TRANSFER
                                                        : capacity);
  moved = bucle_rt_sock_receive((BucleRtSocket)handle, buffer, request);
  if (moved == BUCLE_RT_SOCK_ERROR) return bucle_net_failed(os_error);
  if (moved == 0) return bucle_net_fail(os_error, BUCLE_NET_CLOSED, 0);

  *received = (int64_t)moved;
  return bucle_net_ok(os_error);
}

/* Write up to `length` bytes from `buffer`, reporting how many left.
 *
 * A PARTIAL SEND IS SUCCESS, and this is the half of a stream API a caller most
 * often forgets. `*sent` less than `length` with a category of BUCLE_NET_OK
 * means the platform's send buffer filled: the caller advances by `*sent` and
 * calls again, and nothing is lost. Reporting a short send as a failure would
 * be wrong, and looping here until everything moved would be a blocking write
 * in a non-blocking mechanism - which is B2 smuggled in through the back door.
 *
 * BUCLE_NET_WOULD_BLOCK with `*sent` at 0 is the same situation with nothing
 * having moved at all, and is likewise not a failure.
 *
 * A length of 0 is refused for bucle_net_receive's reason: send with a zero
 * length succeeds having done nothing, which is indistinguishable from a caller
 * bug and worth naming as one. */
int32_t bucle_net_send(uint64_t handle, const uint8_t* buffer, int64_t length,
                       int64_t* sent, uint32_t* os_error) {
  int32_t moved;
  int32_t request;

  if (!sent) return bucle_net_fail(os_error, BUCLE_NET_INVALID, 0);
  *sent = 0;
  if (!buffer || length <= 0) return bucle_net_fail(os_error, BUCLE_NET_INVALID, 0);

  request = (int32_t)(length > BUCLE_NET_MAX_TRANSFER ? BUCLE_NET_MAX_TRANSFER
                                                      : length);
  moved = bucle_rt_sock_send((BucleRtSocket)handle, buffer, request);
  if (moved == BUCLE_RT_SOCK_ERROR) return bucle_net_failed(os_error);

  *sent = (int64_t)moved;
  return bucle_net_ok(os_error);
}

/* Close the sending side, leaving the receiving side open.
 *
 * This is what tells a peer that a response is complete without tearing the
 * connection down under it, which for the phase's first caller is the
 * difference between a browser rendering a page and a browser waiting for more
 * of it. The receiving side stays open on purpose: a caller may still have to
 * drain what the peer sent before it noticed.
 *
 * Only the sending direction is offered. Closing the socket says everything a
 * both-directions shutdown would, and refusing to read what a peer is still
 * sending is not something this mechanism has a reason to do. */
int32_t bucle_net_shutdown_send(uint64_t handle, uint32_t* os_error) {
  if (bucle_rt_sock_shutdown_send((BucleRtSocket)handle) == BUCLE_RT_SOCK_ERROR)
    return bucle_net_failed(os_error);
  return bucle_net_ok(os_error);
}

/* Close a socket, listener or connection alike.
 *
 * Closing the invalid sentinel is a caller defect rather than a no-op, and is
 * reported as one, for the reason bucle_dynlib_close refuses a null module: a
 * mechanism that quietly accepted it would make a double close -
 * the thing that shuts down a connection another part of the program is still
 * using, once the platform has reused the descriptor number - indistinguishable
 * from correct code. */
int32_t bucle_net_close(uint64_t handle, uint32_t* os_error) {
  if ((BucleRtSocket)handle == BUCLE_RT_SOCK_INVALID)
    return bucle_net_fail(os_error, BUCLE_NET_INVALID, 0);
  if (bucle_rt_sock_close((BucleRtSocket)handle) == BUCLE_RT_SOCK_ERROR)
    return bucle_net_failed(os_error);
  return bucle_net_ok(os_error);
}

/* Change a socket's blocking mode. Non-zero asks for non-blocking.
 *
 * Every socket this file hands out is ALREADY non-blocking, so this exists for
 * two reasons rather than as the normal way to reach that state. It makes the
 * mode observable, which is what lets check_loopback_socket.py demonstrate that
 * a blocking accept and a non-blocking one differ - a property no test could
 * otherwise reach. And it leaves the door open for a caller that has a reason
 * to block on one specific socket, which is a decision belonging to a caller
 * with its own control flow rather than to this file.
 *
 * It is not a way to reach DG-NET-B's option B2. Nothing in this mechanism
 * waits, whatever mode a socket is in: a blocking socket makes the CALLER's
 * next receive wait, inside the caller's own loop, where it can see it. */
int32_t bucle_net_set_non_blocking(uint64_t handle, int32_t non_blocking,
                                   uint32_t* os_error) {
  if (bucle_rt_sock_set_non_blocking((BucleRtSocket)handle, non_blocking)
      == BUCLE_RT_SOCK_ERROR)
    return bucle_net_failed(os_error);
  return bucle_net_ok(os_error);
}

/* The category's own name, for a caller composing a diagnostic.
 *
 * Neutral English naming no operating system, which is what makes it BUCLE's to
 * state: it is this mechanism's vocabulary rather than any language's wording,
 * the same way bucle_dynlib_category_text owns the loader's. A language that
 * wants its own phrasing maps the category itself; what it must not do is
 * invent a ninth category, because the vocabulary is closed here.
 *
 * WOULD_BLOCK's text says what it is rather than what went wrong, because
 * nothing did. A caller that puts this string in front of a user on every poll
 * has misread the category, and a wording that called it an error would be the
 * reason it did.
 *
 * The platform's number is deliberately not part of the text. A caller that
 * wants it has it, from the same call that produced the category, and only the
 * caller knows whether its reader is a developer or a program user. */
const char* bucle_net_category_text(int32_t category) {
  switch (category) {
    case BUCLE_NET_OK:          return "ok";
    case BUCLE_NET_INVALID:     return "the socket request was not usable";
    case BUCLE_NET_WOULD_BLOCK: return "nothing is ready yet";
    case BUCLE_NET_CLOSED:      return "the connection is closed";
    case BUCLE_NET_IN_USE:      return "the address is already in use";
    case BUCLE_NET_REFUSED:     return "the connection was refused or reset";
    case BUCLE_NET_UNAVAILABLE: return "the network service is unavailable";
    case BUCLE_NET_PLATFORM:    return "the operating system refused the request";
    default:                    return "unknown socket status";
  }
}
