// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\accept_hook.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_ACCEPT_HOOK_HPP
#define LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_ACCEPT_HOOK_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/langs/buchar/lowering/visitor_api.hpp>

#define BUCHAR_ACCEPT()                                                      \
  void accept(::bucle::ast::IAstVisitor& v) const override {                   \
    if (auto* pv = dynamic_cast< ::bucle::langs::buchar::lowering::IBucharVisitor* >(&v)) { \
      pv->visit(*this);                                                         \
    } else {                                                                    \
    }                                                                           \
  }

#endif // LANGUAGES_BUCHAR_AST_INCLUDE_BUCLE_LANGS_BUCHAR_AST_ACCEPT_HOOK_HPP
