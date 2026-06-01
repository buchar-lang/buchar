// =============================================
// File: languages/buchar/lowering/include/bucle/langs/buchar/lowering/dynamic_lowerer.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef BUCLE_LANGS_BUCHAR_LOWERING_DYNAMIC_LOWERER_HPP
#define BUCLE_LANGS_BUCHAR_LOWERING_DYNAMIC_LOWERER_HPP

#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>

namespace bucle::langs::buchar::lowering {

bool buchar_stmt_dispatcher(const std::string& op,
                            ::bucle::lower::LoweringContext& ctx,
                            const ::bucle::ast::BaseASTNode& node,
                            const ::bucle::lower::LoweringInstruction& step);

bool buchar_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                          const ::bucle::sem::Context& sem,
                          ::bucle::bir::Module& out,
                          const ::bucle::lower::LoweringPackage& package,
                          std::string& err);

} // namespace bucle::langs::buchar::lowering

#endif // BUCLE_LANGS_BUCHAR_LOWERING_DYNAMIC_LOWERER_HPP
