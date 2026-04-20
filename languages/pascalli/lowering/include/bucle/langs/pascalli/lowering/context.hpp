// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_CONTEXT_HPP
#define BUCLE_LANGUAGES_PASCALLI_CONTEXT_HPP

#include <bucle/ast/ast_kernel.hpp>     // BaseASTNode

#include <bucle/bir/module.hpp>
#include <bucle/bir/builder.hpp>
#include <bucle/sem/context.hpp>

#include <unordered_map>


namespace bucle::langs::pascalli::lowering {

struct Hooks {
  // lazily create or find "writeln_i64"
  ::bucle::bir::Function* ensure_writeln_i64(::bucle::bir::Builder& B) {
    for (auto& f : B.M->funcs) if (f.name == "writeln_i64") return &f;
    auto* i64 = B.typeI64();
    auto* v   = B.typeVoid();
    auto* fnT = B.typeFn(v, {i64});
    return &B.createFunction("writeln_i64", fnT);
  }
};

struct Context {
  ::bucle::bir::Module& M;
  ::bucle::bir::Builder B;
  const ::bucle::sem::Context* S = nullptr;
  Hooks hooks;
  // per-node value cache for expressions
  std::unordered_map<const ::bucle::ast::BaseASTNode*, ::bucle::bir::ValueId> val;

  explicit Context(::bucle::bir::Module& m, const ::bucle::sem::Context* sem = nullptr)
      : M(m), B(&m), S(sem) {}
};

} // namespace bucle::langs::pascalli::lowering

#endif // BUCLE_LANGUAGES_PASCALLI_CONTEXT_HPP
