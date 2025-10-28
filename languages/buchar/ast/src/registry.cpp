// =============================================
// File: languages/buchar/ast/src/registry.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/ast/registry.hpp>
#include <bucle/langs/buchar/ast/buchar_arithmetic.hpp>

namespace bucle::langs::buchar::ast {

// New entry point (preferred by provider adapters)
void register_buchar_nodes(::bucle::ast::LangRegistrar* reg) {
    registerArithmeticNodes(reg);
}

} // namespace bucle::langs::buchar::ast
