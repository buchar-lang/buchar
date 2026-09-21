// =============================================
// File: languages\buchar\ast\include\bucle\langs\buchar\ast\accept_hook.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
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
