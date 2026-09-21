// =============================================
// File: include\bucle\bir\module.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_MODULE_HPP
#define BUCLE_BIR_MODULE_HPP

#include <string>
#include <deque>
#include <unordered_set>
#include <vector>
#include <bucle/compiler/bir/function.hpp>
#include <bucle/compiler/bir/types.hpp>

namespace bucle::bir {

// Optional scalar constant initializer for a Global, materialized directly
// into the LLVM data section (no runtime code). Kind::None means the storage
// is zero-initialized; non-trivial initializers (strings, arrays, calls,
// ARC-managed values) are constructed at runtime in the unit's init function
// instead and never populate this field. Tier A (LA2): purely structural,
// the kinds are generic scalar primitives with no language policy encoded.
// FixedString folds a string literal into an inline `{ i32 length, [N+1 x i8]
// data }` static initializer (FS-6 / DG-FS6-C): no runtime construction code.
// `strValue` holds the payload bytes; the capacity (N) is derived from the
// global's value type, so length = strValue.size() and the data array is the
// payload followed by a terminator and zero padding.
enum class GlobalInitKind { None, I64, F64, Bool, CString, FixedString };

struct GlobalInit {
  GlobalInitKind kind = GlobalInitKind::None;
  long long i64Value = 0;
  double f64Value = 0.0;
  bool boolValue = false;
  std::string strValue;
};

// A named, typed, linkable storage location — BUCLE's equivalent of an LLVM
// global variable. `type` is the storage's pointee (value) type, not a
// pointer type. `isConst` distinguishes immutable (`let`) from mutable
// (`var`) storage; LLVM materialization and cross-module reference linkage
// follow from this plus the module's `exportedFunctions`-style export set.
struct Global {
  std::string name;
  Type* type = nullptr;
  bool isConst = false;
  GlobalInit init;
  // True for a reference to another module's global (no definition emitted
  // here — ExternalLinkage declaration only, mirrors how predeclared external
  // function stubs are realized as bodiless Functions). `init`/`isConst` are
  // ignored when set.
  bool isExternalDecl = false;
};

// funcs/globals are std::deque so that push_back (e.g. adding runtime-hook
// stubs) never invalidates existing Function*/Global* pointers held by
// Builder::F or the lowering context's currentFn.
struct Module {
  std::string name = "bucle-module";
  bool isUnit = false;
  std::unordered_set<std::string> exportedFunctions;
  std::unordered_set<std::string> exportedGlobals;
  std::vector<Type*> types;     // optional; for uniqueing later
  std::deque<Function> funcs;
  std::deque<Global> globals;
  // TODO: data layout, attrs
};

} // namespace bucle::bir

#endif // BUCLE_BIR_MODULE_HPP
