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

