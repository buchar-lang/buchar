class GeneratedLowerer {
public:
  explicit GeneratedLowerer(::bucle::lower::LoweringContext& C) : C_(C) {
    C_.lowerExprCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerExprTree(n);};
    C_.lowerStmtCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerStatement(n);};
  }
  ~GeneratedLowerer() {
    C_.lowerExprCallback=nullptr; C_.lowerStmtCallback=nullptr;
  }

  void lowerExprTree(const ::bucle::ast::BaseASTNode* root) {
    if (!root) return;
    auto nodes=collect_post_order(*root);
    for (const auto* n:nodes) dispatchExpr(*n);
  }

  void lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {
    if (!stmt) return;
    if (block_has_terminator(C_.B.BB)) {
      if (!node_type_matches(*stmt,"LabelEntryPointASTNode")) return;
    }
    dispatchStmt(*stmt);
  }

