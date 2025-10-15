// =============================================
// File: languages/buchar/ast/src/registry.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/buchar/ast/registry.hpp>
#include <buchar/langs/buchar/ast/buchar_arithmetic.hpp>

namespace buchar::langs::buchar::ast {

// New entry point (preferred by provider adapters)
void register_buchar_nodes(::buchar::ast::LangRegistrar* reg) {
    registerArithmeticNodes(reg);
}

} // namespace buchar::langs::buchar::ast
