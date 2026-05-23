// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP

#include <bucle/compiler/dyn-lower/context.hpp>

namespace bucle::langs::bubas::lowering {

// Runtime shim handles for the BUBAS print/newline/tab runtime functions.
// Cached on first use so the function is only looked up once per module.
struct Hooks {
  ::bucle::bir::Function* ensure_print_number(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_print_string(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_print_newline(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_print_tab    (::bucle::bir::Builder& B);

  // String operation hooks (BIR-6).
  ::bucle::bir::Function* ensure_string_from_cstr(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_string_concat   (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_chr             (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_str_fn          (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_code            (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_val             (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_string_cmp      (::bucle::bir::Builder& B);
};

// BUBAS lowering context: extends LoweringContext with print hooks.
// isStr and strSlots are inherited from LoweringContext (promoted in BIR-6).
struct Context : public ::bucle::lower::LoweringContext {
  Hooks hooks;

  explicit Context(::bucle::bir::Module& m,
                   const ::bucle::sem::Context* sem = nullptr)
      : LoweringContext(m, sem) {}
};

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP
