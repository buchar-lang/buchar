// =============================================
// File: languages\bubas\lowering\include\bucle\langs\bubas\lowering\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP

#include <bucle/compiler/dyn-lower/context.hpp>

namespace bucle::langs::bubas::lowering {

// Add language-specific runtime shim handles (see lower_hooks.cpp).
struct Hooks {
};

// Language lowering context: extends the BUCLE shared LoweringContext.
// Add language-specific runtime shim handles to Hooks above and cache them here.
struct Context : public ::bucle::lower::LoweringContext {
  Hooks hooks;

  explicit Context(::bucle::bir::Module& m,
                   const ::bucle::sem::Context* sem = nullptr)
      : LoweringContext(m, sem) {}
};

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_LOWERING_CONTEXT_HPP
