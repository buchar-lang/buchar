// =============================================
// File: languages\bubas\ast\include\bucle\langs\bubas\ast\accept_hook.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_ACCEPT_HOOK_HPP
#define LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_ACCEPT_HOOK_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/langs/bubas/lowering/visitor_api.hpp>

#define BUBAS_ACCEPT()                                                      \
  void accept(::bucle::ast::IAstVisitor& v) const override {                   \
    if (auto* pv = dynamic_cast< ::bucle::langs::bubas::lowering::IBubasVisitor* >(&v)) { \
      pv->visit(*this);                                                         \
    } else {                                                                    \
    }                                                                           \
  }

#endif // LANGUAGES_BUBAS_AST_INCLUDE_BUCLE_LANGS_BUBAS_AST_ACCEPT_HOOK_HPP
