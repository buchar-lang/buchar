// BUCHAR/1-96 (DG-1-96-A): a short-circuit right operand is left out of the
// list; its binary op lowers it inside the operand's own block.
static void collect_post_order_impl(
    ::bucle::lower::LoweringContext& C,
    const ::bucle::ast::BaseASTNode* node,
    std::vector<const ::bucle::ast::BaseASTNode*>& result,
    std::unordered_set<const ::bucle::ast::BaseASTNode*>& seen) {
  if (!node || !seen.insert(node).second) return;
  const ::bucle::ast::BaseASTNode* deferred=
      ::bucle::lower::ops::defer_logical_operand(C,*node);
  for (const auto& fd : node->getFieldDescriptors()) {
    ::bucle::ast::FieldRole role = fd.role;
    if (role==::bucle::ast::FieldRole::Auto && fd.getterAny)
      role = ::bucle::ast::FieldRole::Child;
    if (role!=::bucle::ast::FieldRole::Child || !fd.getterAny) continue;
    void* raw = nullptr;
    if (!fd.getterAny(const_cast<::bucle::ast::BaseASTNode*>(node),raw)||!raw) continue;
    const auto* child=static_cast<const ::bucle::ast::BaseASTNode*>(raw);
    if (child==deferred) continue;
    collect_post_order_impl(C,child,result,seen);
  }
  result.push_back(node);
}

static std::vector<const ::bucle::ast::BaseASTNode*>
collect_post_order(::bucle::lower::LoweringContext& C,
                   const ::bucle::ast::BaseASTNode& root) {
  std::vector<const ::bucle::ast::BaseASTNode*> result;
  std::unordered_set<const ::bucle::ast::BaseASTNode*> seen;
  collect_post_order_impl(C,&root,result,seen);
  return result;
}

static bool block_has_terminator(const ::bucle::bir::BasicBlock* BB) {
  if (!BB || BB->insts.empty()) return false;
  const auto op = BB->insts.back().op;
  return op==::bucle::bir::Op::Ret||op==::bucle::bir::Op::Br||op==::bucle::bir::Op::CondBr;
}

static bool node_type_matches(
    const ::bucle::ast::BaseASTNode& node, const std::string& key) {
  std::string actual;
  if (!::bucle::ast::ASTNodeFactory::tryGetTypeNameById(node.nodeTypeId(),actual)) return false;
  if (actual==key) return true;
  const std::string suffix="::"+key;
  if (actual.size()>suffix.size())
    return actual.compare(actual.size()-suffix.size(),suffix.size(),suffix)==0;
  return false;
}

