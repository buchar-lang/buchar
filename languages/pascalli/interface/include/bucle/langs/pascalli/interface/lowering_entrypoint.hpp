// =============================================
// File: languages\pascalli\interface\include\bucle\langs\pascalli\interface\lowering_entrypoint.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_INTERFACE_LOWERING_ENTRYPOINT_HPP
#define BUCLE_LANGS_PASCALLI_INTERFACE_LOWERING_ENTRYPOINT_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/lowering/ast_to_bir.hpp>

namespace bucle::langs::pascalli::lowering {

void lower_ast_to_bir_entrypoint(const ::bucle::ast::BaseASTNode& root,
                                 ::bucle::bir::Module& mod,
                                 const ::bucle::lowering::ASTLoweringOptions& opts);

} // namespace bucle::langs::pascalli::lowering
#endif // BUCLE_LANGS_PASCALLI_INTERFACE_LOWERING_ENTRYPOINT_HPP
