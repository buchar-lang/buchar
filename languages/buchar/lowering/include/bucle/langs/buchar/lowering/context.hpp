// =============================================
// File: languages\buchar\lowering\include\bucle\langs\buchar\lowering\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_CONTEXT_HPP
#define LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_CONTEXT_HPP

#include <bucle/compiler/lowering/context.hpp>
#include <bucle/compiler/bir/types.hpp>

#include <string>
#include <unordered_map>

namespace bucle::langs::buchar::lowering {

// BUCHAR-specific lowering execution context.
// Extends the generic LoweringContext with per-slot BIR type tracking
// so that load/store operations use the correct BIR type for each variable.
struct Context : public ::bucle::lower::LoweringContext {
    using ::bucle::lower::LoweringContext::LoweringContext;

    // Maps variable name → BIR type (for typed load/store on named slots).
    std::unordered_map<std::string, ::bucle::bir::Type*> slotTypes;
};

// Map a BUCHAR type name to its BIR type.
// Returns nullptr for unknown types (treated as f64 fallback).
::bucle::bir::Type* buchar_bir_type(Context& C, const std::string& typeName);

} // namespace bucle::langs::buchar::lowering

#endif // LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_CONTEXT_HPP
