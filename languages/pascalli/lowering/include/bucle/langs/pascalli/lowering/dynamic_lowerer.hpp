// =============================================
// File: languages/pascalli/lowering/include/bucle/langs/pascalli/lowering/dynamic_lowerer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_LOWERING_DYNAMIC_LOWERER_HPP
#define BUCLE_LANGS_PASCALLI_LOWERING_DYNAMIC_LOWERER_HPP

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>

namespace bucle::langs::pascalli::lowering {

bool pascalli_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                            const ::bucle::sem::Context& sem,
                            ::bucle::bir::Module& out,
                            const ::bucle::lower::LoweringPackage& package,
                            std::string& err);

} // namespace bucle::langs::pascalli::lowering

#endif // BUCLE_LANGS_PASCALLI_LOWERING_DYNAMIC_LOWERER_HPP
