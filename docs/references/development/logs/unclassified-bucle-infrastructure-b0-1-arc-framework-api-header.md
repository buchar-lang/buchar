<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE infrastructure — B0-1: ARC framework API header

New file: `include/bucle/runtime/arc.hpp`.

Declares `BucleArcHeader { uint64_t refcount; uint32_t type_id; uint32_t flags; }` (16 bytes),
`BucleArcTypeDesc` (typeName, payloadSize, plus four optional function-pointer slots:
destructor, copy, trace, repr; null = not implemented), and six runtime functions:
`bucle_arc_register_type`, `bucle_arc_alloc`, `bucle_arc_retain`, `bucle_arc_release`,
`bucle_arc_type_id`, `bucle_arc_refcount`, `bucle_arc_type_desc`.

Header is pure C-compatible: only `<cstddef>` and `<cstdint>`; no LLVM, no STL containers,
no project-specific types. `static_assert` checks confirm struct size (16 bytes) and field
offsets on 64-bit. Guard: `BUCLE_RUNTIME_ARC_HPP`.

---
