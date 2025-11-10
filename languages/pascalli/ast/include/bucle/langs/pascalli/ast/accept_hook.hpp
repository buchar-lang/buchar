// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\accept_hook.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_AST_ACCEPT_HOOK_HPP
#define BUCLE_LANGS_PASCALLI_AST_ACCEPT_HOOK_HPP

#include <bucle/ast/ast_kernel.hpp> // bucle::ast::IAstVisitor
// We must have a **complete** IPascalliVisitor for dynamic_cast.
// This header only forward-declares node classes, so no include cycle.
#include <bucle/langs/pascalli/lowering/visitor_api.hpp> // IPascalliVisitor definition

// Single-line hook to route Accept -> IPascalliVisitor (if available).
// Put this inside each Pascalli AST node class body (usually in `public:`).
#define PASCALLI_ACCEPT()                                                      \
  void accept(::bucle::ast::IAstVisitor& v) const override {                   \
    if (auto* pv = dynamic_cast< ::bucle::langs::pascalli::lowering::IPascalliVisitor* >(&v)) { \
      pv->visit(*this); /* typed dispatch */                                   \
    } else {                                                                   \
      /* Optional fallback: call a generic hook if you add one later. */       \
      /* Currently a no-op to keep core clean. */                              \
    }                                                                          \
  }

#endif // BUCLE_LANGS_PASCALLI_AST_ACCEPT_HOOK_HPP
