class GeneratedLowerer {
public:
  explicit GeneratedLowerer({{CONTEXT_TYPE}}& C) : C_(C) {
{{CONTEXT_SETTINGS}}    C_.lowerExprCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerExprTree(n);};
    C_.lowerStmtCallback=[this](const ::bucle::ast::BaseASTNode* n){lowerStatement(n);};
  }
  ~GeneratedLowerer() {
    C_.lowerExprCallback=nullptr; C_.lowerStmtCallback=nullptr;
  }

  // BUCHAR/1-11 R1: an outermost expression tree opens its own ARC-temporary
  // frame only when the caller marked it a CONTROL-FLOW TEST, and then drains it
  // into the block that produced it, before any branch is emitted. Every other
  // root leaves its temporaries in the statement frame, so a statement op can
  // still withdraw what it takes ownership of.
  void lowerExprTree(const ::bucle::ast::BaseASTNode* root) {
    if (!root) return;
    const bool isRoot = (exprDepth_++ == 0);
    const bool ownFrame = isRoot && C_.consumeReleaseExprRootTemps();
    if (ownFrame) C_.pushArcTempFrame();
    auto nodes=collect_post_order(C_,*root);
    for (const auto* n:nodes) dispatchExpr(*n);
    if (ownFrame) ::bucle::lower::ops::emit_arc_temp_frame_release(C_);
    --exprDepth_;
  }

  void lowerStatement(const ::bucle::ast::BaseASTNode* stmt) {
    if (!stmt) return;
    if (block_has_terminator(C_.B.BB)) {
      if (!node_type_matches(*stmt,"LabelEntryPointASTNode")) return;
    }
    // The statement frame is the reparent target for a value a construct borrows
    // across its own control flow (the `match` subject, a for-in collection).
    C_.pushArcTempFrame();
    dispatchStmt(*stmt);
    ::bucle::lower::ops::emit_arc_temp_frame_release(C_);
  }

