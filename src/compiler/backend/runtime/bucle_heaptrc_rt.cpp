// =============================================
// File: src/compiler/backend/runtime/bucle_heaptrc_rt.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering
//
// HEAPTRC Tier B native runtime.
//
// IMPORTANT: this translation unit is NOT compiled into the compiler. It is a
// standalone object linked into a *target program* only when it is built with
// `--heaptrc-trace`. The LLVM-synthesized allocation wrappers
// (`installHeapTracking`, trace mode) call the `bucle_heaptrc_*` entry points
// below; the compiler additionally emits, per module, a `{function-address,
// name}` table and a startup constructor that registers it via
// `bucle_heaptrc_register_functions`. At program exit the report resolves each
// captured return address against those tables — so leak traces are labelled
// with our own function names, needing no OS symbolizer (DbgHelp/DWARF) and no
// debug info. Only the stack *capture* is platform-specific; everything else is
// portable. Written in a C-compatible style (extern "C", static storage, no C++
// runtime, no exceptions) so it links into the otherwise minimal, printf-only
// programs the backend emits.

#include <cstdint>
#include <cstdio>
#include <cstring>

// ---- Platform stack capture (the only OS-specific piece) --------------------

#if defined(_WIN32)
// Exported by kernel32/ntdll; flat signature, no struct arguments. On x64 the
// __stdcall decoration collapses, so a plain extern "C" declaration resolves
// against kernel32 (added to the link line under --heaptrc-trace).
extern "C" unsigned short RtlCaptureStackBackTrace(unsigned long FramesToSkip,
                                                   unsigned long FramesToCapture,
                                                   void** BackTrace,
                                                   unsigned long* BackTraceHash);
static int heaptrc_capture(void** frames, int maxFrames) {
  // Skip the two innermost captured return addresses (into bucle_heaptrc_record
  // and into the alloc wrapper) so the first recorded frame is the code that
  // actually requested the allocation.
  return (int)RtlCaptureStackBackTrace(2, (unsigned long)maxFrames, frames, nullptr);
}
#elif defined(__linux__) || defined(__APPLE__)
#include <execinfo.h>
static int heaptrc_capture(void** frames, int maxFrames) {
  // backtrace() cannot skip inner frames; the report tolerates a few leading
  // runtime frames (they resolve to the heaptrc/runtime helpers by name).
  return backtrace(frames, maxFrames);
}
#else
static int heaptrc_capture(void**, int) { return 0; }
#endif

namespace {

// ---- Per-module function-address tables (compiler-emitted, registered) ------

struct FnTable {
  void* const* addrs;
  const char* const* names;
  long long n;
};
constexpr int kMaxTables = 256;
FnTable g_tables[kMaxTables];
int g_numTables = 0;

// ---- Live-block table: fixed open-addressing map ptr -> captured frames ------
//
// Fixed static storage (BSS) so the bookkeeping itself never touches the heap.
// (The wrappers only redirect the target program's own malloc/free; this object
// is compiled separately, so even if it did allocate it would not be counted.)

constexpr int kMaxFrames = 16;
constexpr unsigned kCap = 1u << 16;      // 65536 slots
constexpr unsigned kMask = kCap - 1;

struct Block {
  void* ptr;                 // nullptr = empty, kTomb = deleted
  int nframes;
  void* frames[kMaxFrames];
};
Block g_blocks[kCap];
unsigned g_live = 0;
unsigned g_used = 0;         // live + tombstones (probe-length bound)
int g_overflow = 0;

// BUCLE/HARN-6 findings. Neither is a leak, and neither is visible to the
// balance counters: an over-free and an over-release both leave allocs equal to
// frees. They are counted here because this is the only place that holds block
// identity, which is what tells a second disposal from a first.
unsigned g_overfree = 0;     // free() of a block that was not live
unsigned g_overrelease = 0;  // bucle_arc_release of a block already retired

// BUCLE/HARN-10 census. `g_live` is a population, not a history: it says what is
// still held, and says the same nothing about a balanced program as about one
// that never allocated. These two are the history, and they are what tells the
// difference.
unsigned g_allocs = 0;
unsigned g_frees = 0;

void* const kTomb = reinterpret_cast<void*>(static_cast<uintptr_t>(1));

inline unsigned mix(void* p) {
  uint64_t x = reinterpret_cast<uintptr_t>(p);
  x ^= x >> 33; x *= 0xff51afd7ed558ccdULL; x ^= x >> 33;
  return static_cast<unsigned>(x) & kMask;
}

const char* resolve(void* addr) {
  // Nearest function whose start address is <= addr, across all registered
  // modules (O(frames * functions), at exit only). Without emitted function
  // sizes the *last* function is unbounded above, so a return address past all
  // of our code (CRT/system frames) would otherwise be misattributed to it;
  // guard that case with a generous per-function size cap and leave it
  // unresolved (printed as a raw address). Interior frames are bounded by the
  // next function's start.
  void* best = nullptr;
  const char* bestName = nullptr;
  void* gmax = nullptr;
  for (int t = 0; t < g_numTables; ++t) {
    const FnTable& tb = g_tables[t];
    for (long long k = 0; k < tb.n; ++k) {
      void* a = tb.addrs[k];
      if (gmax == nullptr || a > gmax) gmax = a;
      if (a <= addr && (best == nullptr || a > best)) { best = a; bestName = tb.names[k]; }
    }
  }
  if (!best) return nullptr;
  if (best == gmax) {
    constexpr uintptr_t kMaxFnSize = 0x10000;  // 64 KiB
    if (reinterpret_cast<uintptr_t>(addr) - reinterpret_cast<uintptr_t>(best) > kMaxFnSize)
      return nullptr;
  }
  return bestName;
}

} // namespace

// ---- Entry points called from the LLVM-synthesized wrappers/ctors -----------

extern "C" void bucle_heaptrc_register_functions(void* const* addrs,
                                                 const char* const* names,
                                                 long long n) {
  if (g_numTables >= kMaxTables) return;
  g_tables[g_numTables].addrs = addrs;
  g_tables[g_numTables].names = names;
  g_tables[g_numTables].n = n;
  ++g_numTables;
}

extern "C" void bucle_heaptrc_record(void* p) {
  if (!p) return;
  if (g_used * 4u >= kCap * 3u) { g_overflow = 1; return; }  // keep probes short
  unsigned i = mix(p);
  int firstTomb = -1;
  while (g_blocks[i].ptr) {
    if (g_blocks[i].ptr == p) break;               // overwrite stale entry
    if (g_blocks[i].ptr == kTomb && firstTomb < 0) firstTomb = static_cast<int>(i);
    i = (i + 1) & kMask;
  }
  if (!g_blocks[i].ptr) {
    if (firstTomb >= 0) i = static_cast<unsigned>(firstTomb);
    else ++g_used;
    ++g_live;
  }
  ++g_allocs;
  g_blocks[i].ptr = p;
  g_blocks[i].nframes = heaptrc_capture(g_blocks[i].frames, kMaxFrames);
}

extern "C" void bucle_heaptrc_forget(void* p) {
  if (!p) return;
  unsigned i = mix(p);
  while (g_blocks[i].ptr) {
    if (g_blocks[i].ptr == p) {
      g_blocks[i].ptr = kTomb;                     // tombstone; slot reusable
      --g_live;
      ++g_frees;
      return;
    }
    i = (i + 1) & kMask;
  }
  // Not live, and the probe is exhaustive: tombstones do not break the chain
  // and the load factor is capped, so an empty slot always terminates a walk
  // that has seen every candidate. Disposing of a block that is not live is a
  // double free, or a free of memory this program never allocated - a finding,
  // not bookkeeping noise.
  //
  // Unless the table overflowed. Then `record` dropped allocations on the
  // floor, and their perfectly ordinary frees would arrive here looking like
  // findings. An overflow already reports itself; it must not also manufacture
  // a second, wrong report.
  if (!g_overflow) ++g_overfree;
}

// Called by the synthesized ARC guard when a release finds a header already
// stamped dead. The counter lives here so trace mode reports through one
// function; balance mode has no native object and keeps its own counter in IR.
extern "C" void bucle_heaptrc_over_release() { ++g_overrelease; }

extern "C" void bucle_heaptrc_report() {
  // The census first, and unconditionally: it is what the program did, not a
  // claim about it, and a reader cannot otherwise tell a balanced program from
  // one that never touched the heap. Its prefix is deliberately not `HEAPTRC:`,
  // which stays reserved for findings (BUCLE/HARN-10).
  printf("HEAPTRC-CENSUS: allocs=%u frees=%u live=%u\n",
         g_allocs, g_frees, g_live);
  // Three independent findings; a clean program has none and stays silent.
  if (g_overrelease)
    printf("HEAPTRC: over-release: %u release(s) of an ARC block that was "
           "already freed\n", g_overrelease);
  if (g_overfree)
    printf("HEAPTRC: over-free: %u free(s) of a block that was not live\n",
           g_overfree);
  if (g_live == 0 && !g_overflow) return;          // balanced -> no leak report
  printf("HEAPTRC: memory leak: %u block(s) still allocated at exit\n", g_live);
  if (g_overflow)
    printf("HEAPTRC: (trace table overflowed; some allocations were untracked)\n");
  unsigned shown = 0;
  for (unsigned i = 0; i < kCap; ++i) {
    void* p = g_blocks[i].ptr;
    if (!p || p == kTomb) continue;
    if (shown >= 50) { printf("HEAPTRC: ... (further leak traces omitted)\n"); break; }
    ++shown;
    printf("  leaked block %p:\n", p);
    for (int f = 0; f < g_blocks[i].nframes; ++f) {
      const char* nm = resolve(g_blocks[i].frames[f]);
      if (nm) printf("    at %s\n", nm);
      else    printf("    at %p\n", g_blocks[i].frames[f]);
      // `main` is the top of user code; the frames above it are CRT startup,
      // so stop the trace here to keep it readable.
      if (nm && std::strcmp(nm, "main") == 0) break;
    }
  }
}
