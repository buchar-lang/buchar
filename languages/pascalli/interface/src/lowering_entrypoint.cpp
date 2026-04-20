// =============================================
// File: languages\pascalli\interface\src\lowering_entrypoint.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

// creates `Context`, `BirLowererVisitor`, does the post-order walk, ensures `ret 0`

#include <bucle/langs/pascalli/interface/lowering_entrypoint.hpp>

#include <bucle/langs/pascalli/lowering/bir_lowerer.hpp>
#include <bucle/langs/pascalli/lowering/postorder.hpp>

#include <bucle/langs/pascalli/ast/pascalli_declarations.hpp>


using namespace bucle::langs::pascalli::lowering;
using bucle::bir::ValueId;
using bucle::bir::kNoValue;

namespace bucle::langs::pascalli::lowering {

void lower_ast_to_bir_entrypoint(const ::bucle::ast::BaseASTNode& root,
                                 ::bucle::bir::Module& mod,
                                 const ::bucle::lowering::ASTLoweringOptions& opts) {
  Context C(mod, opts.sem);
  BirLowererVisitor V(C);

  // If this is a Pascalli program, let its visitor orchestrate declarations + MAIN.
  if (auto* prog = dynamic_cast<const ::bucle::langs::pascalli::ast::ProgramDeclarationASTNode*>(&root)) {
    const_cast<::bucle::langs::pascalli::ast::ProgramDeclarationASTNode*>(prog)->accept(V);
    return;
  }

  // Fallback: generic post-order for non-program roots (useful for unit tests)
  auto order = collectPostOrder(root);
  for (const auto* n : order) {
    const_cast<::bucle::ast::BaseASTNode*>(n)->accept(V);
  }

  // Final safety: if a main was created implicitly, ensure it returns
  for (auto& f : mod.funcs) if (f.name == "main") {
    if (!C.B.BB || !C.B.BB->insts.size()
        || (C.B.BB->insts.back().op != ::bucle::bir::Op::Ret
            && C.B.BB->insts.back().op != ::bucle::bir::Op::Br
            && C.B.BB->insts.back().op != ::bucle::bir::Op::CondBr)) {
      auto z = C.B.const_i64(0);
      C.B.ret_i32(z);
    }
    break;
  }
}

} // namespace
