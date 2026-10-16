// =============================================
// File: languages\pascalli\ast\include\bucle\langs\pascalli\ast\accept_hook.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_ACCEPT_HOOK_HPP
#define LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_ACCEPT_HOOK_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/langs/pascalli/lowering/visitor_api.hpp>

#define PASCALLI_ACCEPT()                                                      \
  void accept(::bucle::ast::IAstVisitor& v) const override {                   \
    if (auto* pv = dynamic_cast< ::bucle::langs::pascalli::lowering::IPascalliVisitor* >(&v)) { \
      pv->visit(*this);                                                         \
    } else {                                                                    \
    }                                                                           \
  }

#endif // LANGUAGES_PASCALLI_AST_INCLUDE_BUCLE_LANGS_PASCALLI_AST_ACCEPT_HOOK_HPP
