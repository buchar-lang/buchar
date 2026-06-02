#include <bucle/langs/{{LANG}}/interface/lowering_entrypoint.hpp>
#include <bucle/langs/{{LANG}}/lowering/lowering_engine.hpp>

namespace bucle::langs::{{LANG}}::lowering {

void lower_ast_to_bir_entrypoint(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::lowering::ASTLoweringOptions& opts) {
  std::string err = generated_lower_entry_checked(root, mod, opts.sem, opts.sourcePath);
  if (!err.empty() && opts.lowerErrorOut)
    *opts.lowerErrorOut = std::move(err);
}

} // namespace bucle::langs::{{LANG}}::lowering
