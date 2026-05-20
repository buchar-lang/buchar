// =============================================
// File: languages\bubas\ast\src\registry.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS’s Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/ast/registry.hpp>
#include <bucle/langs/bubas/ast/bubas_values.hpp>
#include <bucle/langs/bubas/ast/bubas_arithmetics.hpp>
#include <bucle/langs/bubas/ast/bubas_strings.hpp>
#include <bucle/langs/bubas/ast/bubas_statements.hpp>

namespace bucle::langs::bubas::ast {

void register_bubas_nodes(::bucle::ast::LangRegistrar* reg) {
    registerValuesNodes(reg);
    registerArithmeticsNodes(reg);
    registerStringsNodes(reg);
    registerStatementsNodes(reg);
}

} // namespace bucle::langs::bubas::ast
