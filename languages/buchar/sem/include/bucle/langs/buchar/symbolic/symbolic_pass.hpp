// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_pass.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_PASS_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_PASS_HPP

#include <bucle/compiler/sem/passes/ast_pass.hpp>

namespace bucle::langs::buchar::symbolic {

// ─────────────────────────────────────────────────────────────────────────────
// The Symbolic VM stage (BUCHAR-3-1).
//
// Eliminates every `@...` node by computing its result at compile time and
// replacing the node with an equivalent ordinary AST subtree. What reaches the
// rest of the pipeline contains no symbolic operators at all — the lowering
// pipeline never learns they existed.
//
// WHERE THIS RUNS, AND WHY IT MATTERS
//
// This is a *bridge* pass: it runs before the declarative semantic package, so
// before scopes, name resolution and typing. That placement is deliberate and
// was chosen against the alternative of running after typing.
//
// The synthesised subtrees are ordinary BUCHAR expressions that nothing has yet
// looked at. Running before the resolution passes means `resolve-names`,
// `resolve-builtins` and `resolve-types` see them exactly as if the programmer
// had written them out by hand: they get resolved, typed and dimension-checked
// once, by the real checker, with no special case anywhere. A stage placed
// after typing would instead have to re-establish those facts itself for every
// node it creates, because `sem::Context` is keyed by node pointer and a fresh
// node is absent from every map in it.
//
// Re-running the resolution passes to repair that is not an option, and this is
// measured rather than assumed: doubling the resolution tail makes 19 currently
// passing cases fail. `resolve_types` is a stateful accumulator, so a second
// run applies unit-conversion factors twice (`5000 [gram]` becomes
// `5e+06 [gram]`) and re-types symbolic declarations as dimensions.
//
// The price of running early is that the VM cannot see types. Operators that
// genuinely need them — `@units` and `@dimension` — are therefore not
// implementable in this slot; they belong to a later post-typing invocation.
// Everything algebraic, including `@init`, needs only structure.
//
// WHAT IT NEEDS FROM THE PROGRAM
//
// Nothing but the AST. To differentiate `@d[x](energy)` the VM needs `energy`'s
// declaration and its formal list; inside that body a name is a formal iff it
// appears in the list, and every other name is a captured constant. That is the
// language contract stated structurally, so no symbol table is involved.
// ─────────────────────────────────────────────────────────────────────────────
class SymbolicEliminatePass final : public ::bucle::passes::ASTPass {
public:
    const char* name() const override { return "BucharSymbolicEliminateAST"; }
    bool run(::bucle::ast::BaseASTNode& root,
             ::bucle::passes::ASTPassContext& ctx) override;

    // BUCHAR/3-6: the same elimination, over a RETAINED IMPORTED MODULE's AST,
    // without the `derive`-declaration sweep.
    //
    // An exported `expr` whose body contains an `@` operator must be rewritten
    // exactly as the in-module form is, or the two spellings of one declaration
    // would mean different things across a module boundary — in-module,
    // `expr slope(k, x) = @d[wrt = x](...)` is folded to `k * x` before semantics
    // ever sees it.
    //
    // What must NOT happen is the sweep. `run` above finishes by deleting every
    // `DeriveDeclASTNode` from the tree, because for a program being compiled that
    // is the last moment a recipe is reachable and none may reach BIR. A retained
    // module AST is never lowered as a program — only its `expr` bodies are
    // inlined at an importer's call sites — so the sweep has nothing to do there
    // and would destroy the imported recipes cross-module `derive` is built on.
    //
    // Recipe BODIES are already safe either way: `rewrite` declines to evaluate
    // anything under a `DeriveDeclASTNode`, so this rewrites ordinary `expr`
    // bodies and leaves recipes standing for the VM to replay on demand.
    static bool runOnRetainedModule(::bucle::ast::BaseASTNode& root,
                                    ::bucle::sem::Context& sem);

    static void registerFactory();
};

// ─────────────────────────────────────────────────────────────────────────────
// The Symbolic VM's second stage (BUCHAR-3-2A).
//
// One operator cannot be answered above: `@text[mode=units]`. Its unit suffix is
// a property of the operand's *resolved quantity type*, and the stage above has
// no types by construction. Guessing the unit from nearby declaration spelling
// would mean reimplementing name and type resolution, so the first stage
// validates such a node and deliberately leaves it standing instead.
//
// This pass runs as a `post-package` semantic bridge: after ordinary semantics
// has resolved and typed the operand, against the populated sem::Context. It
// shares this file with the first stage rather than living in its own unit
// because the two need the same declaration table and the same AST→term bridge;
// splitting them would mean either duplicating that machinery or exporting it,
// and the only difference between the stages is what they are allowed to know.
//
// Running late costs something the early stage gets for free. The subtree being
// replaced has already been visited, so its nodes are keys in the pointer-keyed
// context maps. Those entries must be erased before the subtree is freed: a
// stale key is not merely untidy, it is a dangling pointer that later lowering
// may dereference.
// ─────────────────────────────────────────────────────────────────────────────
class SymbolicRenderPass final : public ::bucle::passes::ASTPass {
public:
    const char* name() const override { return "BucharSymbolicRenderAST"; }
    bool run(::bucle::ast::BaseASTNode& root,
             ::bucle::passes::ASTPassContext& ctx) override;

    static void registerFactory();
};

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_PASS_HPP
