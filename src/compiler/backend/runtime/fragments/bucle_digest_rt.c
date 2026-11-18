/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_digest_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. SHA-256 as FIPS 180-4 specifies it (sections 5.1.1
 * and 6.2); the round constants and initial state are the standard's.
 * Re-audited for OTHER/IP-1 against the familiar public-domain
 * implementations: it shares none of their names, macros or structure.
 *
 * BUCHAR/1-95 - SHA-256, as a BUCLE-owned runtime fragment.
 *
 * WHAT THIS IS FOR. A program that writes a run records the digest of every
 * input and output in its manifest, so a later reader can tell that a file is
 * the one the run used. Before this the downstream programs ran
 * `certutil.exe -hashfile` and parsed what it printed.
 *
 * WHY IN-HOUSE (DG-1-95-C). Windows CNG would answer the same question with no
 * digest code to own, but it brings `bcrypt` to the link line and the sysroot
 * staging list, and it keeps the programs Windows-shaped in the one place the
 * phase set out to make portable. SHA-256 is a page of arithmetic that
 * FIPS 180-4 specifies completely, and its test vectors pin it.
 *
 * WHY BUCLE'S, AND A FRAGMENT OF ITS OWN. Hashing bytes contains no language
 * decision, so the symbols are `bucle_*` (LA1). It is not part of the I/O
 * fragment because hashing a string touches no file, and a program that
 * hashes must not acquire a file handle's closure to do it - DG-RT-B's rule.
 * The file digest is here rather than there for the converse reason: its whole
 * body is this file's compression loop, and it reaches the file through the
 * platform's own doors, as every I/O fragment does.
 *
 * NO STATE. A digest's state lives in a stack context for the length of one
 * call; nothing is cached between calls (DG-1-18-D).
 *
 * THE RESULT IS LOWERCASE HEX, 64 characters: what sha256sum, certutil and
 * every manifest format a person is likely to compare against print.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_alloc.h"
#include "bucle_rt_abi.h"

/* ── the compression function (FIPS 180-4, section 6.2) ──────────────────── */

typedef struct DigestContext {
  uint32_t state[8];
  uint64_t length;        /* bytes absorbed                       */
  uint8_t  block[64];
  uint32_t used;          /* bytes waiting in `block`             */
} DigestContext;

static const uint32_t kDigestRound[64] = {
  0x428a2f98u, 0x71374491u, 0xb5c0fbcfu, 0xe9b5dba5u, 0x3956c25bu, 0x59f111f1u,
  0x923f82a4u, 0xab1c5ed5u, 0xd807aa98u, 0x12835b01u, 0x243185beu, 0x550c7dc3u,
  0x72be5d74u, 0x80deb1feu, 0x9bdc06a7u, 0xc19bf174u, 0xe49b69c1u, 0xefbe4786u,
  0x0fc19dc6u, 0x240ca1ccu, 0x2de92c6fu, 0x4a7484aau, 0x5cb0a9dcu, 0x76f988dau,
  0x983e5152u, 0xa831c66du, 0xb00327c8u, 0xbf597fc7u, 0xc6e00bf3u, 0xd5a79147u,
  0x06ca6351u, 0x14292967u, 0x27b70a85u, 0x2e1b2138u, 0x4d2c6dfcu, 0x53380d13u,
  0x650a7354u, 0x766a0abbu, 0x81c2c92eu, 0x92722c85u, 0xa2bfe8a1u, 0xa81a664bu,
  0xc24b8b70u, 0xc76c51a3u, 0xd192e819u, 0xd6990624u, 0xf40e3585u, 0x106aa070u,
  0x19a4c116u, 0x1e376c08u, 0x2748774cu, 0x34b0bcb5u, 0x391c0cb3u, 0x4ed8aa4au,
  0x5b9cca4fu, 0x682e6ff3u, 0x748f82eeu, 0x78a5636fu, 0x84c87814u, 0x8cc70208u,
  0x90befffau, 0xa4506cebu, 0xbef9a3f7u, 0xc67178f2u};

static uint32_t digest_rotr(uint32_t x, int n) {
  return (x >> n) | (x << (32 - n));
}

static void digest_compress(DigestContext* c, const uint8_t* p) {
  uint32_t w[64];
  uint32_t a = c->state[0], b = c->state[1], cc = c->state[2], d = c->state[3];
  uint32_t e = c->state[4], f = c->state[5], g = c->state[6], h = c->state[7];
  int i = 0;
  for (i = 0; i < 16; ++i)
    w[i] = ((uint32_t)p[4 * i] << 24) | ((uint32_t)p[4 * i + 1] << 16) |
           ((uint32_t)p[4 * i + 2] << 8) | (uint32_t)p[4 * i + 3];
  for (i = 16; i < 64; ++i) {
    const uint32_t s0 = digest_rotr(w[i - 15], 7) ^ digest_rotr(w[i - 15], 18) ^
                        (w[i - 15] >> 3);
    const uint32_t s1 = digest_rotr(w[i - 2], 17) ^ digest_rotr(w[i - 2], 19) ^
                        (w[i - 2] >> 10);
    w[i] = w[i - 16] + s0 + w[i - 7] + s1;
  }
  for (i = 0; i < 64; ++i) {
    const uint32_t s1 = digest_rotr(e, 6) ^ digest_rotr(e, 11) ^ digest_rotr(e, 25);
    const uint32_t ch = (e & f) ^ (~e & g);
    const uint32_t t1 = h + s1 + ch + kDigestRound[i] + w[i];
    const uint32_t s0 = digest_rotr(a, 2) ^ digest_rotr(a, 13) ^ digest_rotr(a, 22);
    const uint32_t maj = (a & b) ^ (a & cc) ^ (b & cc);
    const uint32_t t2 = s0 + maj;
    h = g;
    g = f;
    f = e;
    e = d + t1;
    d = cc;
    cc = b;
    b = a;
    a = t1 + t2;
  }
  c->state[0] += a;
  c->state[1] += b;
  c->state[2] += cc;
  c->state[3] += d;
  c->state[4] += e;
  c->state[5] += f;
  c->state[6] += g;
  c->state[7] += h;
}

static void digest_begin(DigestContext* c) {
  c->state[0] = 0x6a09e667u;
  c->state[1] = 0xbb67ae85u;
  c->state[2] = 0x3c6ef372u;
  c->state[3] = 0xa54ff53au;
  c->state[4] = 0x510e527fu;
  c->state[5] = 0x9b05688cu;
  c->state[6] = 0x1f83d9abu;
  c->state[7] = 0x5be0cd19u;
  c->length = 0;
  c->used = 0;
}

static void digest_absorb(DigestContext* c, const uint8_t* p, int64_t n) {
  c->length += (uint64_t)n;
  while (n > 0) {
    if (c->used == 0 && n >= 64) {
      digest_compress(c, p);
      p += 64;
      n -= 64;
      continue;
    }
    {
      const uint32_t room = 64u - c->used;
      const uint32_t take = (int64_t)room < n ? room : (uint32_t)n;
      bucle_rt_copy(c->block + c->used, p, take);
      c->used += take;
      p += take;
      n -= take;
      if (c->used == 64) {
        digest_compress(c, c->block);
        c->used = 0;
      }
    }
  }
}

/* The padding of section 5.1.1, then the state as 64 lowercase hex digits. */
static void digest_finish(DigestContext* c, char* hex) {
  static const char kHex[] = "0123456789abcdef";
  const uint64_t bits = c->length * 8u;
  int i = 0;
  c->block[c->used++] = 0x80;
  if (c->used > 56) {
    while (c->used < 64) c->block[c->used++] = 0;
    digest_compress(c, c->block);
    c->used = 0;
  }
  while (c->used < 56) c->block[c->used++] = 0;
  for (i = 0; i < 8; ++i) c->block[56 + i] = (uint8_t)(bits >> (56 - 8 * i));
  digest_compress(c, c->block);
  for (i = 0; i < 32; ++i) {
    const uint8_t byte = (uint8_t)(c->state[i / 4] >> (24 - 8 * (i % 4)));
    hex[2 * i] = kHex[byte >> 4];
    hex[2 * i + 1] = kHex[byte & 15];
  }
}

/* ── the entry points ───────────────────────────────────────────────────── */

/* The digest of `length` bytes as a fresh language string. Cannot fail: every
 * byte sequence has a digest, including the empty one. */
void* bucle_sha256_hex(const int8_t* bytes, int64_t length) {
  DigestContext c;
  char hex[64];
  digest_begin(&c);
  if (bytes && length > 0) digest_absorb(&c, (const uint8_t*)bytes, length);
  digest_finish(&c, hex);
  return bucle_string_arc_from_bytes(hex, 64);
}

/* The read size. A file is absorbed in blocks this large, so a digest of a
 * gigabyte output costs one buffer, not a gigabyte. */
#define DIGEST_CHUNK 65536

/* The digest of the file at `path`, into the language string `*hex`, and a
 * BUCLE_IO_* category. The string the slot held is released and replaced on
 * every outcome - by the digest on success, by the empty string on failure -
 * so a program that ignored a failure reads "" and never a stale digest of
 * some other file. */
int64_t bucle_sha256_file(const char* path, void** hex) {
  DigestContext c;
  char text[64];
  BucleRtFile* stream = 0;
  uint8_t* buffer = 0;
  int status = BUCLE_IO_OK;
  void* result = 0;
  if (!hex) return BUCLE_IO_INVALID;

  stream = path ? bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_READ) : 0;
  if (!stream) {
    status = path ? bucle_rt_io_category() : BUCLE_IO_INVALID;
    if (status == BUCLE_IO_OK) status = BUCLE_IO_NOT_FOUND;
  } else {
    buffer = (uint8_t*)bucle_rt_alloc_checked(DIGEST_CHUNK, "sha256_file");
    digest_begin(&c);
    for (;;) {
      const size_t got = bucle_rt_file_read(stream, buffer, DIGEST_CHUNK);
      if (got > 0) digest_absorb(&c, buffer, (int64_t)got);
      if (got < DIGEST_CHUNK) {
        if (bucle_rt_file_error(stream)) status = bucle_rt_io_category();
        if (status == BUCLE_IO_OK && bucle_rt_file_error(stream))
          status = BUCLE_IO_DEVICE;
        break;
      }
    }
    bucle_rt_free(buffer);
    (void)bucle_rt_file_close(stream);
  }

  if (status == BUCLE_IO_OK) {
    digest_finish(&c, text);
    result = bucle_string_arc_from_bytes(text, 64);
  } else {
    result = bucle_string_arc_from_bytes("", 0);
  }
  if (*hex) bucle_arc_release(*hex);
  *hex = result;
  return status;
}
