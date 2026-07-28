// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_pass.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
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
// genuinely need them — `@units`, `@dimension`, and `@eval`'s numeric-versus-
// symbolic rule — are therefore not implementable in this slot; they belong to
// a later post-typing invocation. Everything algebraic needs only structure.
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

    static void registerFactory();
};

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_PASS_HPP
