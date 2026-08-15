private:
  {{CONTEXT_TYPE}}& C_;
  // BUCHAR/1-11 R1: expression-tree nesting depth; 0 marks an expression root.
  unsigned exprDepth_ = 0;
};

} // namespace

void generated_lower_entry(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem) {
  {{CONTEXT_TYPE}} C(mod, sem);
  GeneratedLowerer lowerer(C);
  lowerer.lowerStatement(&root);
}

std::string generated_lower_entry_checked(
    const ::bucle::ast::BaseASTNode& root,
    ::bucle::bir::Module& mod,
    const ::bucle::sem::Context* sem,
    const std::string& sourcePath) {
  {{CONTEXT_TYPE}} C(mod, sem);
  C.sourcePath = sourcePath;
  GeneratedLowerer lowerer(C);
  lowerer.lowerStatement(&root);
  return C.lowerError;
}

