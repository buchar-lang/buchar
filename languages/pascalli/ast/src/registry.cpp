// =============================================
// File: languages/buchar/ast/src/registry.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/pascalli/ast/registry.hpp>
#include <bucle/langs/pascalli/ast/pascalli_arithmetic.hpp>
#include <bucle/langs/pascalli/ast/pascalli_constants.hpp>
#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>
#include <bucle/langs/pascalli/ast/pascalli_parameters.hpp>
#include <bucle/langs/pascalli/ast/pascalli_procedures.hpp>
#include <bucle/langs/pascalli/ast/pascalli_statements.hpp>
#include <bucle/langs/pascalli/ast/pascalli_types.hpp>
#include <bucle/langs/pascalli/ast/pascalli_values.hpp>
#include <bucle/langs/pascalli/ast/pascalli_variables.hpp>


namespace bucle::langs::pascalli::ast {

// New entry point (preferred by provider adapters)
void register_pascalli_nodes(::bucle::ast::LangRegistrar* reg) {
    registerArithmeticNodes(reg);
    registerConstantsNodes(reg);
    registerDeclarationsNodes(reg);
    registerParametersNodes(reg);
    registerProceduresNodes(reg);
    registerStatementsNodes(reg);
    registerTypesNodes(reg);
    registerValuesNodes(reg);
    registerVariablesNodes(reg);
}

} // namespace bucle::langs::pascalli::ast
