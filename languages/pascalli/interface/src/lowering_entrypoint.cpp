// =============================================
// File: languages\pascalli\interface\src\lowering_entrypoint.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

// creates `Context`, `BirLowererVisitor`, does the post-order walk, ensures `ret 0`

#include <bucle/langs/pascalli/interface/lowering_entrypoint.hpp>

#include <bucle/langs/pascalli/lowering/bir_lowerer.hpp>
#include <bucle/langs/pascalli/lowering/postorder.hpp>

using namespace bucle::langs::pascalli::lowering;
using bucle::bir::ValueId;
using bucle::bir::kNoValue;

namespace bucle::langs::pascalli::lowering {

void lower_ast_to_bir_entrypoint(const ::bucle::ast::BaseASTNode& root,
                                 ::bucle::bir::Module& mod,
                                 const ::bucle::lowering::ASTLoweringOptions&) {
  Context C(mod);
  BirLowererVisitor V(C);

  // Ensure main & entry block exist and are current (so stmt visitors can emit).
  (void)V; // ensureMain() is called in ProgramDeclaration visitor; but programs can be a sequence.
  // Strategy: we walk whole AST post-order, letting visitors emit as needed.
  auto order = collectPostOrder(root);
  for (const auto* n : order) {
    // Dispatch typed visit via virtual accept
    const_cast<::bucle::ast::BaseASTNode*>(n)->accept(V);
  }

  // If main exists and we’re at end without an explicit return, append `ret_i32 0`.
  for (auto& f : mod.funcs) if (f.name == "main") {
    // naive: always emit return 0 at end of current block if no explicit ret was added
    auto v0 = C.B.const_i64(0);
    C.B.ret_i32(v0);
    break;
  }
}

} // namespace
