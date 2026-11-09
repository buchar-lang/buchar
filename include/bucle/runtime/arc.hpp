// =============================================
// File: include/bucle/runtime/arc.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_RUNTIME_ARC_HPP
#define BUCLE_RUNTIME_ARC_HPP

#include <cstddef>
#include <cstdint>

// ---- Object layout ----
//
// Every ARC-managed heap allocation is laid out as:
//
//   [ BucleArcHeader (16 bytes) ][ payload (payloadSize bytes) ]
//
// User code and language runtimes hold a pointer to the payload.
// The ARC runtime steps back sizeof(BucleArcHeader) bytes to reach the header.

struct BucleArcHeader {
  std::uint64_t refcount; // reference count; managed exclusively by retain/release
  std::uint32_t type_id;  // index into the type registry; set at alloc time
  std::uint32_t flags;    // reserved: bit 0 = weak-ref anchor, bit 1 = pinned
};

// ---- Type descriptor ----
//
// Each ARC-managed type registers one descriptor. All function-pointer slots are
// optional; null means "not implemented" (destructor null = no cleanup needed,
// copy null = raw memcpy, trace/repr null = not supported by this type).

struct BucleArcTypeDesc {
  const char* typeName;
  std::size_t payloadSize;

  // Called when refcount reaches zero, before the allocation is freed.
  // payload points to the first byte after the header.
  // Null = no per-object cleanup required.
  void (*destructor)(void* payload);

  // Deep-copy payload from src into dst (both are valid payload pointers).
  // If null, the runtime uses raw memcpy for explicit copy operations.
  void (*copy)(void* dst, const void* src);

  // Called by a future tracing GC or symbolic engine heap walker to enumerate
  // ARC-managed references reachable from this payload.
  // tracer is an opaque handle provided by the caller.
  // Null = this type holds no ARC-managed children.
  void (*trace)(void* payload, void* tracer);

  // Produce a human-readable representation of the payload into buf.
  // buf is an opaque handle provided by the caller (e.g. a string builder).
  // Null = not representable through the ARC introspection API.
  void (*repr)(void* payload, void* buf);
};

// ---- Runtime API ----

// Register a type and return its stable type_id.
// desc must remain valid for the lifetime of the program.
// Returns the assigned type_id (>= 1; 0 is reserved as "unregistered").
std::uint32_t bucle_arc_register_type(const BucleArcTypeDesc* desc);

// Allocate a new ARC-managed object of the given type.
// Returns a pointer to the payload (not the header); refcount = 1.
// Returns null if type_id is out of range or malloc fails.
void* bucle_arc_alloc(std::uint32_t type_id);

// Allocate a zero-filled ARC-managed object whose payload is `payload_size`
// bytes rather than the descriptor's payloadSize, for a payload with a
// variable-length tail. Returns the payload pointer; refcount = 1.
// Returns null if type_id is out of range, payload_size is negative or too
// large for the header to be added, or calloc fails.
void* bucle_arc_alloc_zeroed(std::uint32_t type_id, std::int64_t payload_size);

// The same object, uninitialized past the header (BUCLE/ARC-UPGRADE-1): for a
// payload its constructor fills at once, as a one-block heap string does.
// Returns null under the same conditions, with malloc in place of calloc.
void* bucle_arc_alloc_sized(std::uint32_t type_id, std::int64_t payload_size);

// Increment the reference count of userPtr.
// Null-safe: if userPtr is null, returns null immediately.
// Returns userPtr for assignment chaining.
void* bucle_arc_retain(void* userPtr);

// Decrement the reference count of userPtr.
// Null-safe: if userPtr is null, returns immediately.
// When refcount reaches zero: calls destructor (if registered), then frees the
// entire allocation (header + payload).
void bucle_arc_release(void* userPtr);

// ---- Introspection ----

// Return the type_id embedded in the header of userPtr.
// Behaviour is undefined if userPtr is null or was not allocated via bucle_arc_alloc.
std::uint32_t bucle_arc_type_id(void* userPtr);

// Return the current refcount of userPtr.
// Behaviour is undefined if userPtr is null or was not allocated via bucle_arc_alloc.
std::uint64_t bucle_arc_refcount(void* userPtr);

// Return the registered descriptor for a given type_id.
// Returns null if type_id is 0 or has not been registered.
const BucleArcTypeDesc* bucle_arc_type_desc(std::uint32_t type_id);

#endif // BUCLE_RUNTIME_ARC_HPP
