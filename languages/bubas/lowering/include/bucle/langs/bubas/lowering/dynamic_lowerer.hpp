// =============================================
// File: languages/bubas/lowering/include/bucle/langs/bubas/lowering/dynamic_lowerer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_LOWERING_DYNAMIC_LOWERER_HPP
#define BUCLE_LANGS_BUBAS_LOWERING_DYNAMIC_LOWERER_HPP

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>

namespace bucle::langs::bubas::lowering {

bool bubas_dispatcher(const std::string& op,
                      ::bucle::lower::LoweringContext& ctx,
                      const ::bucle::ast::BaseASTNode& node,
                      const ::bucle::lower::LoweringInstruction& step);

bool bubas_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                         const ::bucle::sem::Context& sem,
                         ::bucle::bir::Module& out,
                         const ::bucle::lower::LoweringPackage& package,
                         std::string& err);

} // namespace bucle::langs::bubas::lowering

#endif // BUCLE_LANGS_BUBAS_LOWERING_DYNAMIC_LOWERER_HPP
