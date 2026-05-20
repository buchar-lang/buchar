// =============================================
// File: languages\bubas\lowering\src\context.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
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

} // namespace bucle::langs::bubas::lowering
