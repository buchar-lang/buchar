// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_LOWERING_CONTEXT_HPP
#define BUCLE_LANGS_PASCALLI_LOWERING_CONTEXT_HPP

#include <bucle/compiler/dyn-lower/context.hpp>

namespace bucle::langs::pascalli::lowering {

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

} // namespace bucle::langs::pascalli::lowering
#endif // BUCLE_LANGS_PASCALLI_LOWERING_CONTEXT_HPP
