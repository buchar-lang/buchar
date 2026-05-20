// =============================================
// File: languages\bubas\interface\include\bucle\langs\bubas\interface\lowering_entrypoint.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_INTERFACE_LOWERING_ENTRYPOINT_HPP
#define BUCLE_LANGS_BUBAS_INTERFACE_LOWERING_ENTRYPOINT_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/lowering/ast_to_bir.hpp>

namespace bucle::langs::bubas::lowering {

void lower_ast_to_bir_entrypoint(const ::bucle::ast::BaseASTNode& root,
                                 ::bucle::bir::Module& mod,
                                 const ::bucle::lowering::ASTLoweringOptions& opts);

} // namespace bucle::langs::bubas::lowering
#endif // BUCLE_LANGS_BUBAS_INTERFACE_LOWERING_ENTRYPOINT_HPP
