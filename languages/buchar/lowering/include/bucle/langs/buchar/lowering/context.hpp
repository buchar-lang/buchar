// =============================================
// File: languages\buchar\lowering\include\bucle\langs\buchar\lowering\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_CONTEXT_HPP
#define LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_CONTEXT_HPP

#include <bucle/compiler/lowering/context.hpp>
#include <bucle/compiler/bir/types.hpp>
#include <bucle/compiler/bir/value.hpp>
#include <bucle/compiler/sem/symbol.hpp>

#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace bucle::langs::buchar::lowering {

// BUCHAR-specific lowering execution context.
// Extends the generic LoweringContext with per-slot BIR type tracking
// so that load/store operations use the correct BIR type for each variable.
struct Context : public ::bucle::lower::LoweringContext {
    using ::bucle::lower::LoweringContext::LoweringContext;

    // Source-level name of the module currently being lowered. Empty for a
    // program. BUCHAR owns this discriminator because only BUCHAR maps its
    // source module namespace onto collision-free native link names.
    std::string moduleName;

    // Maps variable name → BIR type (for typed load/store on named slots).
    std::unordered_map<std::string, ::bucle::bir::Type*> slotTypes;

    // BUCHAR/1-14: array-literal nodes whose enclosing assignment materialises the
    // collection itself, so the literal op must not also build one.
    //
    // A statement op lowers its own operands, so the assignment marks its VALUE
    // child before delegating, and the literal op — which the post-order walk
    // reaches first — reads the mark and stays silent. Without it both build a
    // dynarray: the literal op sizes one from the target's declared arrayDims,
    // where a runtime extent is a negative sentinel clamped to 0, and that empty
    // array trips the 1-12 length guard before the assignment's correctly-shaped
    // replacement is ever allocated. With compile-time extents the same duplicate
    // is merely leaked, which is why it went unnoticed since 1-12 (D4/D5).
    std::unordered_set<const ::bucle::ast::BaseASTNode*> assignOwnedCollectionLiterals;

    // BUCHAR/6-3: a dynarray header a loop read once, on entry, because nothing
    // in the loop can change it - the flat store and one extent per axis. An
    // element access inside the loop addresses through these instead of
    // re-reading the header, which every element store would otherwise force.
    // `fn` is the function the values belong to; they are used nowhere else.
    struct HoistedDynArray {
        const ::bucle::bir::Function* fn = nullptr;
        ::bucle::bir::ValueId data = ::bucle::bir::kNoValue;
        std::vector<::bucle::bir::ValueId> extents;
    };

    // One frame per enclosing loop that hoisted anything, innermost last.
    std::vector<std::unordered_map<const ::bucle::sem::Symbol*, HoistedDynArray>>
        hoistedDynArrays;
};

// Map a BUCHAR type name to its BIR type.
// Returns nullptr for unknown types (treated as f64 fallback).
::bucle::bir::Type* buchar_bir_type(Context& C, const std::string& typeName);

} // namespace bucle::langs::buchar::lowering

#endif // LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_CONTEXT_HPP
