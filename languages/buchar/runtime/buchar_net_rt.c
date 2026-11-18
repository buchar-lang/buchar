/* =============================================
 * File: languages\buchar\runtime\buchar_net_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR's Universal Computational Hammer for Analysis and Research
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCHAR/1-39 - the loopback socket surface's runtime half.
 *
 * WHY THERE IS A FRAGMENT HERE AT ALL. BUCLE/NETWORKING hands out a bare
 * uint64_t and holds no state; core's TypeKind::Resource is an ARC-managed
 * opaque pointer and its scope-exit release is what closes a handle the program
 * forgot. Those two facts do not meet by themselves - something has to box the
 * descriptor - and LA4 says where: a language's runtime materialization lives
 * in the language. So this file exists for the same reason bucle_io_rt.c's
 * BucleFile payload does, one level further out, and it is the whole of what
 * BUCHAR adds to the mechanism.
 *
 * WHAT IT DELIBERATELY IS NOT. It makes no platform call, names no interface,
 * parses no protocol and invents no ninth category. Every line below either
 * boxes one of BUCLE/NETWORKING's eleven entry points or answers a question
 * about a box. A surface that needed a twelfth entry point would have found a
 * gap in that phase and should say so rather than open one here.
 *
 * ONE PAYLOAD, TWO TYPE IDS (DG-1-39-A). `listener` and `connection` are two
 * BUCHAR types because the operations differ - only a listener accepts, only a
 * connection transfers - and the semantic pass is where that is enforced. The
 * runtime has no opinion about it: both are one descriptor and a latched
 * status, so there are two ARC descriptors differing in their name alone and
 * one set of accessors serving both. Duplicating the accessors to match the
 * surface would state one layout twice with nothing keeping the two equal.
 *
 * THE INITIALISATION PAIRING (DG-1-39-B). WSAStartup and WSACleanup are
 * refcounted by the platform and BUCLE/NETWORKING deliberately keeps no flag of
 * its own beside that count (DG-1-18-D). This file needs no flag either,
 * because the ARC graph already is one: every constructor here takes exactly
 * one initialisation and every box drops exactly one when it dies, so the
 * platform's count equals the number of live boxes. It can therefore only
 * reach zero after the last box's destructor has closed the last socket - on
 * the line above the cleanup call - which is precisely the ordering a
 * hand-written flag would have had to get right, obtained by construction
 * instead. The one per-box bit, `started`, records whether THIS box's
 * initialisation actually succeeded, and it is per-box state rather than
 * process-wide: without it a failed WSAStartup would still be cleaned up.
 */

/* Two generated ABI headers, on buchar_direct_provider_rt.c's precedent: this
 * fragment's own, and BUCLE's, where the bucle_net_* entry points are declared.
 * That is a cross-owner runtime call of exactly the kind the ARC allocator
 * already is, and the loader's fragment reaches DYNLOAD-1 the same way. */
#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_alloc.h"
#include "bucle_rt_abi.h"
#include "buchar_rt_abi.h"

#include <stdint.h>

/* ── the payload ────────────────────────────────────────────────────────────
 *
 * `socket` is the invalid sentinel exactly when there is nothing to close:
 * before a successful listen or accept, and after any close. Every operation
 * tests it first, so a closed or never-opened box answers BUCLE_NET_CLOSED and
 * does nothing - which is what makes the destructor safe on a box whose listen
 * never succeeded.
 *
 * `port` is the port a listener bound, and is 0 on a connection. It is here
 * rather than derived because an ephemeral port is the supported way to listen
 * and the platform chose it inside a call the program cannot repeat.
 */
struct BucharNetSocket {
  uint64_t socket;
  int32_t  status;    /* a BUCLE_NET_* category */
  int32_t  port;
  uint32_t os_error;
  int32_t  started;   /* 1 when this box owns one platform initialisation */
};

static inline struct BucharNetSocket* payload_of(BucharNetSocket* s) {
  return (struct BucharNetSocket*)s;
}

/* ── the status rule ────────────────────────────────────────────────────────
 *
 * bucle_file_status latches the FIRST failure and never lets a later success
 * clear it, which is what makes a write-many-check-once loop honest. That rule
 * is right here too, and it needs one amendment that is the whole reason this
 * domain has a vocabulary of its own rather than reusing io_status.
 *
 * BUCLE_NET_WOULD_BLOCK is not a failure - it is the ordinary answer to "is
 * there a connection waiting" and "has anything arrived", read many times a
 * second by a polling caller. Latching it would make a box report would_block
 * forever after its first empty poll, and folding it into a failure category
 * would make the normal case indistinguishable from a defect.
 *
 * So OK and WOULD_BLOCK are TRANSIENT and overwrite each other, while anything
 * else LATCHES and is never overwritten. A program polling in a loop reads the
 * current answer; a program checking once after a long transfer reads the
 * failure that actually broke it. BUCLE_NET_CLOSED latches with the failures
 * although it is not one either, and that is deliberate: it is terminal, and a
 * connection that reported it will never report anything else worth reading.
 */
static void record(struct BucharNetSocket* s, int category, uint32_t os_error) {
  if (!s) return;
  if (s->status != BUCLE_NET_OK && s->status != BUCLE_NET_WOULD_BLOCK) return;
  s->status   = (int32_t)category;
  s->os_error = (category == BUCLE_NET_OK) ? 0u : os_error;
}

/* ── ARC type registration ──────────────────────────────────────────────────
 *
 * Two descriptors, one destructor. RUNTIME-1 gave the program one runtime
 * module, so these file-scope caches are filled once and name one registry slot
 * each - the arrangement bucle_io_rt.c records at length and this file
 * inherits without restating.
 */

static const BucleArcTypeDesc kBucharNetListenerDesc = {
  "listener",
  sizeof(struct BucharNetSocket),
  buchar_net_socket_arc_destructor,
  0, 0, 0
};

static const BucleArcTypeDesc kBucharNetConnectionDesc = {
  "connection",
  sizeof(struct BucharNetSocket),
  buchar_net_socket_arc_destructor,
  0, 0, 0
};

static uint32_t kBucharNetListenerTypeId   = BUCLE_RT_ARC_UNREGISTERED;
static uint32_t kBucharNetConnectionTypeId = BUCLE_RT_ARC_UNREGISTERED;

void buchar_net_init(void) {
  if (kBucharNetListenerTypeId == BUCLE_RT_ARC_UNREGISTERED)
    kBucharNetListenerTypeId =
        bucle_arc_register_type((void*)&kBucharNetListenerDesc);
  if (kBucharNetConnectionTypeId == BUCLE_RT_ARC_UNREGISTERED)
    kBucharNetConnectionTypeId =
        bucle_arc_register_type((void*)&kBucharNetConnectionDesc);
}

/* The half of the pairing that gives the design its name. The socket is closed
 * BEFORE the initialisation is dropped, and the ordering is load-bearing: if
 * this is the last live box the platform tears its library down on the cleanup
 * call, at which point every socket still open becomes invalid. Closing first
 * means there are none. */
void buchar_net_socket_arc_destructor(void* payload) {
  struct BucharNetSocket* s = (struct BucharNetSocket*)payload;
  uint32_t err = 0;
  if (s->socket != bucle_net_invalid_socket()) {
    (void)bucle_net_close(s->socket, &err);
    s->socket = bucle_net_invalid_socket();
  }
  if (s->started) {
    (void)bucle_net_cleanup(&err);
    s->started = 0;
  }
}

/* A box, with its one initialisation taken. A failure to initialise is carried
 * on the box as a value, exactly as a failed open is: there is a handle either
 * way, and the program asks it what happened. */
static struct BucharNetSocket* box_socket(uint32_t type_id, const char* site) {
  struct BucharNetSocket* s = bucle_arc_alloc_checked(type_id, site);
  uint32_t err = 0;
  int category;

  s->socket   = bucle_net_invalid_socket();
  s->status   = BUCLE_NET_OK;
  s->port     = 0;
  s->os_error = 0;
  s->started  = 0;

  category = bucle_net_init(&err);
  if (category == BUCLE_NET_OK) s->started = 1;
  else record(s, category, err);
  return s;
}

/* ── constructors ───────────────────────────────────────────────────────────*/

/* A port outside the 16-bit range is refused here rather than passed down,
 * because BUCHAR's `int` is 64 bits and the runtime's parameter is 32: without
 * this, `listen(70000, 8)` would truncate to a port the program did not ask
 * for and succeed. Semantics cannot catch it - the port is an ordinary runtime
 * value - so the refusal belongs at the boundary that narrows it. */
BucharNetSocket* buchar_net_listen(int64_t port, int64_t backlog) {
  struct BucharNetSocket* s;
  uint64_t sock = 0;
  int32_t  bound = 0;
  uint32_t err = 0;
  int      category;

  buchar_net_init();
  s = box_socket(kBucharNetListenerTypeId, "listen");
  if (s->status != BUCLE_NET_OK) return (BucharNetSocket*)s;

  if (port < 0 || port > 65535 || backlog > 2147483647) {
    record(s, BUCLE_NET_INVALID, 0);
    return (BucharNetSocket*)s;
  }

  category = bucle_net_listen((int32_t)port, (int32_t)backlog,
                              &sock, &bound, &err);
  record(s, category, err);
  if (category == BUCLE_NET_OK) {
    s->socket = sock;
    s->port   = bound;
  }
  return (BucharNetSocket*)s;
}

/* An empty poll and a connection are the SAME SHAPE of answer, and that is the
 * point: the caller reads `status` on the box it got back either way, and never
 * has to tell a handle apart from a non-handle. The listener does not latch an
 * empty poll, because nothing failed; a real failure latches on both, so a
 * program that keeps the listener and discards the boxes still learns about it.
 */
BucharNetSocket* buchar_net_accept(BucharNetSocket* listener) {
  struct BucharNetSocket* l = payload_of(listener);
  struct BucharNetSocket* c;
  uint64_t sock = 0;
  uint32_t err = 0;
  int      category;

  buchar_net_init();
  c = box_socket(kBucharNetConnectionTypeId, "accept");
  if (c->status != BUCLE_NET_OK) return (BucharNetSocket*)c;

  if (!l || l->socket == bucle_net_invalid_socket()) {
    record(c, BUCLE_NET_CLOSED, 0);
    record(l, BUCLE_NET_CLOSED, 0);
    return (BucharNetSocket*)c;
  }

  category = bucle_net_accept(l->socket, &sock, &err);
  record(c, category, err);
  if (category == BUCLE_NET_OK) c->socket = sock;
  else if (category != BUCLE_NET_WOULD_BLOCK) record(l, category, err);
  return (BucharNetSocket*)c;
}

/* ── properties ─────────────────────────────────────────────────────────────*/

int64_t buchar_net_status(BucharNetSocket* self) {
  struct BucharNetSocket* s = payload_of(self);
  return s ? (int64_t)s->status : (int64_t)BUCLE_NET_INVALID;
}

int64_t buchar_net_port(BucharNetSocket* self) {
  struct BucharNetSocket* s = payload_of(self);
  return s ? (int64_t)s->port : 0;
}

int64_t buchar_net_is_open(BucharNetSocket* self) {
  struct BucharNetSocket* s = payload_of(self);
  if (!s) return 0;
  return s->socket != bucle_net_invalid_socket() ? 1 : 0;
}

int64_t buchar_net_os_error(BucharNetSocket* self) {
  struct BucharNetSocket* s = payload_of(self);
  return s ? (int64_t)s->os_error : 0;
}

void buchar_net_clear_status(BucharNetSocket* self) {
  struct BucharNetSocket* s = payload_of(self);
  if (!s) return;
  s->status   = BUCLE_NET_OK;
  s->os_error = 0;
}

/* ── lifecycle ──────────────────────────────────────────────────────────────*/

/* Idempotent, and the status survives it - bucle_file_close's contract, and
 * the one operation that reports CLOSED without recording it. Closing twice is
 * idempotence working; recording it would fabricate a fault where none
 * occurred, and would tell a program that closed carefully that its bytes had
 * not arrived.
 *
 * The initialisation is NOT dropped here. It belongs to the box, not to the
 * socket, so an explicit close and a scope-exit release reach the same refcount
 * by the same route - and a program that closed and then kept the handle in
 * scope has not silently invalidated every other socket it owns. */
int64_t buchar_net_close(BucharNetSocket* self) {
  struct BucharNetSocket* s = payload_of(self);
  uint32_t err = 0;
  int      category;

  if (!s) return BUCLE_NET_INVALID;
  if (s->socket == bucle_net_invalid_socket()) return BUCLE_NET_CLOSED;

  category  = bucle_net_close(s->socket, &err);
  s->socket = bucle_net_invalid_socket();
  record(s, category, err);
  return (int64_t)category;
}

int64_t buchar_net_shutdown(BucharNetSocket* self) {
  struct BucharNetSocket* s = payload_of(self);
  uint32_t err = 0;
  int      category;

  if (!s) return BUCLE_NET_INVALID;
  if (s->socket == bucle_net_invalid_socket()) {
    record(s, BUCLE_NET_CLOSED, 0);
    return BUCLE_NET_CLOSED;
  }
  category = bucle_net_shutdown_send(s->socket, &err);
  record(s, category, err);
  return (int64_t)category;
}

int64_t buchar_net_set_blocking(BucharNetSocket* self, int64_t blocking) {
  struct BucharNetSocket* s = payload_of(self);
  uint32_t err = 0;
  int      category;

  if (!s) return BUCLE_NET_INVALID;
  if (s->socket == bucle_net_invalid_socket()) {
    record(s, BUCLE_NET_CLOSED, 0);
    return BUCLE_NET_CLOSED;
  }
  /* The runtime's argument asks for NON-blocking; the surface's asks for
   * blocking, because that is the unusual thing a caller wants and a parameter
   * reads better in the affirmative. The inversion is here, once. */
  category = bucle_net_set_non_blocking(s->socket, blocking != 0 ? 0 : 1, &err);
  record(s, category, err);
  return (int64_t)category;
}

/* ── transfers ──────────────────────────────────────────────────────────────*/

int64_t buchar_net_receive(BucharNetSocket* self, uint8_t* buffer,
                           int64_t capacity) {
  struct BucharNetSocket* s = payload_of(self);
  int64_t  got = 0;
  uint32_t err = 0;
  int      category;

  if (!s) return 0;
  if (s->socket == bucle_net_invalid_socket()) {
    record(s, BUCLE_NET_CLOSED, 0);
    return 0;
  }
  if (!buffer || capacity <= 0) {
    record(s, BUCLE_NET_INVALID, 0);
    return 0;
  }
  category = bucle_net_receive(s->socket, buffer, capacity, &got, &err);
  record(s, category, err);
  return category == BUCLE_NET_OK ? got : 0;
}

/* A zero-length send is a successful no-op, and the divergence from the
 * runtime - which refuses it - is deliberate. It is what makes the natural
 * loop terminate: `while off < n: off := off + c.send(b, off, n - off)` asks
 * for zero bytes on the round after the last one, and a caller that had to
 * guard against its own arithmetic would write the guard wrong once per
 * program. The runtime refuses it because down there a zero-length recv is
 * indistinguishable from an orderly shutdown; up here there is no ambiguity,
 * because nothing was asked for. */
int64_t buchar_net_send(BucharNetSocket* self, const uint8_t* buffer,
                        int64_t offset, int64_t length) {
  struct BucharNetSocket* s = payload_of(self);
  int64_t  sent = 0;
  uint32_t err = 0;
  int      category;

  if (!s) return 0;
  if (s->socket == bucle_net_invalid_socket()) {
    record(s, BUCLE_NET_CLOSED, 0);
    return 0;
  }
  if (!buffer || offset < 0 || length < 0) {
    record(s, BUCLE_NET_INVALID, 0);
    return 0;
  }
  if (length == 0) {
    record(s, BUCLE_NET_OK, 0);
    return 0;
  }
  category = bucle_net_send(s->socket, buffer + offset, length, &sent, &err);
  record(s, category, err);
  return category == BUCLE_NET_OK ? sent : 0;
}

/* ── the text pair ──────────────────────────────────────────────────────────
 *
 * They exist because BUCHAR has no conversion from a string to a byte buffer,
 * so without them this surface's own first caller - an HTTP response - would
 * have to be assembled a character at a time. Neither adds a framing decision:
 * a BUCHAR string is a byte run rather than a character sequence, so a resumed
 * send never splits anything the language believes is indivisible, and neither
 * of these looks at what the bytes mean.
 */

BucharString* buchar_net_receive_text(BucharNetSocket* self, int64_t capacity) {
  struct BucharNetSocket* s = payload_of(self);
  uint8_t* scratch;
  int64_t  got;

  if (!s) return (BucharString*)bucle_string_arc_from_bytes("", 0);
  if (capacity <= 0) {
    record(s, BUCLE_NET_INVALID, 0);
    return (BucharString*)bucle_string_arc_from_bytes("", 0);
  }

  /* The checked door, because there is no status channel this could fail
   * into that the caller would read as an allocation failure rather than as a
   * network one - the box's status means the network, and overloading it here
   * would report a full heap as a closed connection. */
  scratch = (uint8_t*)bucle_rt_alloc_checked(capacity, "receivetext");
  got = buchar_net_receive(self, scratch, capacity);
  {
    BucharString* text =
        (BucharString*)bucle_string_arc_from_bytes((const char*)scratch, got);
    bucle_rt_free(scratch);
    return text;
  }
}

int64_t buchar_net_send_text(BucharNetSocket* self, BucharString* text,
                             int64_t offset) {
  struct BucharNetSocket* s = payload_of(self);
  const char* data;
  int64_t     length;

  if (!s) return 0;
  if (!text) {
    record(s, BUCLE_NET_INVALID, 0);
    return 0;
  }
  data   = (const char*)bucle_string_arc_data((void*)text);
  length = bucle_string_arc_length((void*)text);
  if (offset < 0 || offset > length) {
    record(s, BUCLE_NET_INVALID, 0);
    return 0;
  }
  return buchar_net_send(self, (const uint8_t*)data, offset, length - offset);
}

/* The words are BUCLE's and this only carries them into a BUCHAR value.
 * bucle_rt_length rather than a stored length because the runtime hands back a
 * static literal it did not measure, which is exactly the case that door
 * documents. */
BucharString* buchar_net_status_text(int64_t category) {
  const char* text = bucle_net_category_text((int32_t)category);
  if (!text) return (BucharString*)bucle_string_arc_from_bytes("", 0);
  return (BucharString*)bucle_string_arc_from_bytes(
      text, (int64_t)bucle_rt_length(text));
}
