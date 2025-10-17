// =============================================
// File: languages/buchar/ast/src/registry.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/pascalli/ast/registry.hpp>
#include <buchar/langs/pascalli/ast/pascalli_modules.hpp>

namespace buchar::langs::pascalli::ast {

// New entry point (preferred by provider adapters)
void register_pascalli_nodes(::buchar::ast::LangRegistrar* reg) {
    registerModulesNodes(reg);
}

} // namespace buchar::langs::pascalli::ast
