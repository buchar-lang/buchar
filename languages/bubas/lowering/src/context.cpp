// =============================================
// File: languages\bubas\lowering\src\context.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/lowering/context.hpp>

namespace bucle::langs::bubas::lowering {

namespace {
static ::bucle::bir::Function* find_fn(::bucle::bir::Builder& B, const char* name) {
  for (auto& f : B.M->funcs) if (f.name == name) return &f;
  return nullptr;
}
} // namespace

::bucle::bir::Function* Hooks::ensure_print_number(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_print_number")) return f;
  return &B.createFunction("bubas_print_number",
                           B.typeFn(B.typeVoid(), {B.typeF64()}));
}

::bucle::bir::Function* Hooks::ensure_print_string(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_print_string")) return f;
  return &B.createFunction("bubas_print_string",
                           B.typeFn(B.typeVoid(), {B.typePtr(B.typeI8())}));
}

::bucle::bir::Function* Hooks::ensure_print_newline(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_print_newline")) return f;
  return &B.createFunction("bubas_print_newline",
                           B.typeFn(B.typeVoid(), {}));
}

::bucle::bir::Function* Hooks::ensure_print_tab(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_print_tab")) return f;
  return &B.createFunction("bubas_print_tab",
                           B.typeFn(B.typeVoid(), {}));
}

::bucle::bir::Function* Hooks::ensure_string_from_cstr(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_string_from_cstr")) return f;
  auto* ptrI8 = B.typePtr(B.typeI8());
  return &B.createFunction("bubas_string_from_cstr",
                           B.typeFn(ptrI8, {ptrI8, B.typeI64()}));
}

::bucle::bir::Function* Hooks::ensure_string_concat(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_string_concat")) return f;
  auto* ptrI8 = B.typePtr(B.typeI8());
  return &B.createFunction("bubas_string_concat",
                           B.typeFn(ptrI8, {ptrI8, ptrI8}));
}

::bucle::bir::Function* Hooks::ensure_chr(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_chr")) return f;
  return &B.createFunction("bubas_chr",
                           B.typeFn(B.typePtr(B.typeI8()), {B.typeF64()}));
}

::bucle::bir::Function* Hooks::ensure_str_fn(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_str_fn")) return f;
  return &B.createFunction("bubas_str_fn",
                           B.typeFn(B.typePtr(B.typeI8()), {B.typeF64()}));
}

::bucle::bir::Function* Hooks::ensure_code(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_code")) return f;
  return &B.createFunction("bubas_code",
                           B.typeFn(B.typeF64(), {B.typePtr(B.typeI8())}));
}

::bucle::bir::Function* Hooks::ensure_val(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_val")) return f;
  return &B.createFunction("bubas_val",
                           B.typeFn(B.typeF64(), {B.typePtr(B.typeI8())}));
}

::bucle::bir::Function* Hooks::ensure_string_cmp(::bucle::bir::Builder& B) {
  if (auto* f = find_fn(B, "bubas_string_cmp")) return f;
  auto* ptrI8 = B.typePtr(B.typeI8());
  return &B.createFunction("bubas_string_cmp",
                           B.typeFn(B.typeF64(), {ptrI8, ptrI8}));
}

} // namespace bucle::langs::bubas::lowering
