// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP

#include <bucle/compiler/dyn-lower/context.hpp>

#include <unordered_map>

namespace bucle::langs::bubas::lowering {

// Runtime shim handles for the BUBAS print/newline/tab runtime functions.
// Cached on first use so the function is only looked up once per module.
struct Hooks {
  ::bucle::bir::Function* ensure_print_number(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_print_string(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_print_newline(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_print_tab    (::bucle::bir::Builder& B);
};

// BUBAS lowering context: extends LoweringContext with print hooks and a
// per-node string-type flag (true = expression produced an i8* string value).
struct Context : public ::bucle::lower::LoweringContext {
  Hooks hooks;
  // Per-node string flag: set by visit(StringASTNode) and cleared by numeric
  // visitors so that PrintStatementASTNode can dispatch the right print call.
  std::unordered_map<const ::bucle::ast::BaseASTNode*, bool> isStr;

  explicit Context(::bucle::bir::Module& m,
                   const ::bucle::sem::Context* sem = nullptr)
      : LoweringContext(m, sem) {}
};

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP
