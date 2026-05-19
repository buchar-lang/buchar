#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/lowering/ast_to_bir.hpp>

namespace bucle::langs::{{LANG}}::lowering {

void lower_ast_to_bir_entrypoint(const ::bucle::ast::BaseASTNode& root,
                                 ::bucle::bir::Module& mod,
                                 const ::bucle::lowering::ASTLoweringOptions& opts);

} // namespace bucle::langs::{{LANG}}::lowering
