private:
  {{CONTEXT_TYPE}}& C_;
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

