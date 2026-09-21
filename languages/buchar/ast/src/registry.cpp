// =============================================
// File: languages\buchar\ast\src\registry.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/registry.hpp>
#include <bucle/langs/buchar/ast/buchar_program.hpp>
#include <bucle/langs/buchar/ast/buchar_literals.hpp>
#include <bucle/langs/buchar/ast/buchar_expressions.hpp>
#include <bucle/langs/buchar/ast/buchar_types.hpp>
#include <bucle/langs/buchar/ast/buchar_dimensions.hpp>
#include <bucle/langs/buchar/ast/buchar_units.hpp>
#include <bucle/langs/buchar/ast/buchar_declarations.hpp>
#include <bucle/langs/buchar/ast/buchar_symbolic.hpp>
#include <bucle/langs/buchar/ast/buchar_record_types.hpp>
#include <bucle/langs/buchar/ast/buchar_statements.hpp>

namespace bucle::langs::buchar::ast {

void register_buchar_nodes(::bucle::ast::LangRegistrar* reg) {
    registerProgramNodes(reg);
    registerLiteralNodes(reg);
    registerExpressionNodes(reg);
    registerTypeNodes(reg);
    registerDimensionNodes(reg);
    registerUnitNodes(reg);
    registerDeclarationNodes(reg);
    registerSymbolicNodes(reg);
    registerRecordTypeNodes(reg);
    registerStatementNodes(reg);
}

} // namespace bucle::langs::buchar::ast
