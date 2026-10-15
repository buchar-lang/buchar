// =============================================
// File: languages\pascalli\ast\src\registry.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/registry.hpp>
#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/langs/pascalli/ast/pascalli_arithmetic.hpp>
#include <bucle/langs/pascalli/ast/pascalli_conditionals.hpp>
#include <bucle/langs/pascalli/ast/pascalli_constants.hpp>
#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/langs/pascalli/ast/pascalli_labels.hpp>
#include <bucle/langs/pascalli/ast/pascalli_loops.hpp>
#include <bucle/langs/pascalli/ast/pascalli_parameters.hpp>
#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/langs/pascalli/ast/pascalli_types.hpp>
#include <bucle/langs/pascalli/ast/pascalli_variables.hpp>

namespace bucle::langs::pascalli::ast {

void register_pascalli_nodes(::bucle::ast::LangRegistrar* reg) {
    registerValuesNodes(reg);
    registerArithmeticNodes(reg);
    registerConditionalNodes(reg);
    registerConstantsNodes(reg);
    registerDeclarationsNodes(reg);
    registerLabelNodes(reg);
    registerLoopNodes(reg);
    registerParametersNodes(reg);
    registerProceduresNodes(reg);
    registerStatementsNodes(reg);
    registerTypesNodes(reg);
    registerVariablesNodes(reg);
}

} // namespace bucle::langs::pascalli::ast
