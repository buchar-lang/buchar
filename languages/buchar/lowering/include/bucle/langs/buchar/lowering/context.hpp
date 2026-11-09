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

#include <cstddef>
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
    //
    // BUCHAR/6-6 (DG-6-6-A): what the extent of one axis of a dynarray is known
    // to be at the current statement, from the statement that last established
    // it - a declaration that created the array, or `let n = a.dimensions(k)`.
    // Exactly one of `let`, `expr` and `isConstant` describes it. `expr` is pure:
    // integer literals and local `let` names under `+`, `-` and `*`, so it has
    // the same value wherever its names are in scope.
    struct ExtentFact {
        const ::bucle::bir::Function* fn = nullptr;
        const ::bucle::sem::Symbol* array = nullptr;
        std::size_t axis = 0;
        const ::bucle::sem::Symbol* let = nullptr;
        const ::bucle::ast::BaseASTNode* expr = nullptr;
        bool isConstant = false;
        long long constant = 0;
    };

    struct HoistedDynArray {
        const ::bucle::bir::Function* fn = nullptr;
        ::bucle::bir::ValueId data = ::bucle::bir::kNoValue;
        std::vector<::bucle::bir::ValueId> extents;
        // BUCHAR/6-6: per axis, the fact the extent equalled on loop entry, or
        // one with a null `array` when none was known.
        std::vector<ExtentFact> known;
    };

    // One frame per enclosing loop that hoisted anything, innermost last.
    std::vector<std::unordered_map<const ::bucle::sem::Symbol*, HoistedDynArray>>
        hoistedDynArrays;

    // BUCHAR/6-6: the facts that hold at the statement being lowered, oldest
    // first. A statement that could change any header clears them, and those a
    // statement's nested blocks add are dropped when it ends, since they
    // dominate nothing after it.
    std::vector<ExtentFact> extentFacts;

    // BUCHAR/6-6: the local `int` lets a statement list has bound. The symbol
    // alone cannot say it: a `let` is declared as a Variable whose declNode is
    // its name, exactly like a `var` save for mutability, and so is a loop
    // variable. Sound only because the semantics refuse assigning to a let.
    std::unordered_set<const ::bucle::sem::Symbol*> intLets;

    // BUCHAR/6-6: the enclosing `for v in range(...)` loops, innermost last. `v`
    // lies in [0, upper) throughout the body. `hoistDepth` is the size of
    // `hoistedDynArrays` once the loop's own frame was pushed, so the loop runs
    // inside hoist frame f exactly when hoistDepth > f.
    struct RangeLoop {
        const ::bucle::sem::Symbol* var = nullptr;
        const ::bucle::ast::BaseASTNode* upper = nullptr;
        std::size_t hoistDepth = 0;
    };
    std::vector<RangeLoop> rangeLoops;

    // BUCHAR/1-58 (DG-1-58-A): the ARC handles the enclosing `for` loops of the
    // current function retained on entry, innermost last. A loop over a borrowed
    // source holds its own reference, so a body that reassigns the source cannot
    // free what the loop still reads. The loop's exit block releases its entry,
    // which `break` reaches too; a `return` leaves every loop at once and
    // releases them all.
    std::vector<::bucle::bir::ValueId> heldLoopSources;

    // BUCHAR/5-41 (DG-5-41-A): the string `let`s lowered as key views - a stack
    // payload pointing into the bytes of the string they slice, with no heap
    // block of their own. Every use of one borrows it as an assoc key or reads
    // its length; the uses that retain a key (`insert`, `put`) consult this set
    // and materialise a real string first. A symbol names one declaration, so
    // the set needs no per-function save and restore.
    std::unordered_set<const ::bucle::sem::Symbol*> keyViews;

    // BUCHAR/5-42 (DG-5-42-A): child-to-parent edges of the subtree a scope
    // owner roots, built on the first `m[k]` whose key that scope declares and
    // kept for the rest of the lowering - the AST does not change under it.
    // `m[k]` walks them up to the `if m.contains(k):` it may pair with.
    std::unordered_map<const ::bucle::ast::BaseASTNode*,
        std::unordered_map<const ::bucle::ast::BaseASTNode*,
                           const ::bucle::ast::BaseASTNode*>> scopeParents;
};

// Map a BUCHAR type name to its BIR type.
// Returns nullptr for unknown types (treated as f64 fallback).
::bucle::bir::Type* buchar_bir_type(Context& C, const std::string& typeName);

} // namespace bucle::langs::buchar::lowering

#endif // LANGUAGES_BUCHAR_LOWERING_INCLUDE_BUCLE_LANGS_BUCHAR_LOWERING_CONTEXT_HPP
