// =============================================
// File: languages\pascalli\lowering\src\context.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/lowering/context.hpp>

namespace bucle::langs::pascalli::lowering {

namespace {

static ::bucle::bir::Function* find_function(::bucle::bir::Builder& B, const char* name) {
  for (auto& function : B.M->funcs) {
    if (function.name == name) return &function;
  }
  return nullptr;
}

} // namespace

::bucle::bir::Function* Hooks::ensure_write_i64(::bucle::bir::Builder& B) {
  if (auto* function = find_function(B, "write_i64")) return function;
  auto* i64 = B.typeI64();
  auto* v = B.typeVoid();
  auto* fnT = B.typeFn(v, {i64});
  return &B.createFunction("write_i64", fnT);
}

::bucle::bir::Function* Hooks::ensure_write_f64(::bucle::bir::Builder& B) {
  if (auto* function = find_function(B, "write_f64")) return function;
  auto* f64 = B.typeF64();
  auto* v = B.typeVoid();
  auto* fnT = B.typeFn(v, {f64});
  return &B.createFunction("write_f64", fnT);
}

::bucle::bir::Function* Hooks::ensure_write_bool(::bucle::bir::Builder& B) {
  if (auto* function = find_function(B, "write_bool")) return function;
  auto* i1 = B.typeI1();
  auto* v = B.typeVoid();
  auto* fnT = B.typeFn(v, {i1});
  return &B.createFunction("write_bool", fnT);
}

::bucle::bir::Function* Hooks::ensure_write_cstr(::bucle::bir::Builder& B) {
  if (auto* function = find_function(B, "write_cstr")) return function;
  auto* i8 = B.typeI8();
  auto* i8Ptr = B.typePtr(i8);
  auto* v = B.typeVoid();
  auto* fnT = B.typeFn(v, {i8Ptr});
  return &B.createFunction("write_cstr", fnT);
}

::bucle::bir::Function* Hooks::ensure_newline(::bucle::bir::Builder& B) {
  if (auto* function = find_function(B, "write_newline")) return function;
  auto* v = B.typeVoid();
  auto* fnT = B.typeFn(v, {});
  return &B.createFunction("write_newline", fnT);
}

::bucle::bir::Function* Hooks::ensure_read_i64(::bucle::bir::Builder& B) {
  if (auto* function = find_function(B, "read_i64")) return function;
  auto* i64 = B.typeI64();
  auto* fnT = B.typeFn(i64, {});
  return &B.createFunction("read_i64", fnT);
}

::bucle::bir::Function* Hooks::ensure_read_f64(::bucle::bir::Builder& B) {
  if (auto* function = find_function(B, "read_f64")) return function;
  auto* f64 = B.typeF64();
  auto* fnT = B.typeFn(f64, {});
  return &B.createFunction("read_f64", fnT);
}

::bucle::bir::Function* Hooks::ensure_read_cstr(::bucle::bir::Builder& B) {
  // Reuses read_line() — the same function used by the inputln builtin.
  if (auto* function = find_function(B, "read_line")) return function;
  auto* i8Ptr = B.typePtr(B.typeI8());
  auto* fnT = B.typeFn(i8Ptr, {});
  return &B.createFunction("read_line", fnT);
}

} // namespace bucle::langs::pascalli::lowering
