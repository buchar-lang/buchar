#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <vector>

namespace bucle::langs::{{LANG}}::lowering {

// Collect all nodes in post-order traversal.
inline std::vector<const ::bucle::ast::BaseASTNode*>
collectPostOrder(const ::bucle::ast::BaseASTNode& root) {
  struct PO : ::bucle::ast::BaseASTNode::IVisitor {
    std::vector<const ::bucle::ast::BaseASTNode*> out;
    void post(const ::bucle::ast::BaseASTNode& n, int) override { out.push_back(&n); }
  } vis;
  ::bucle::ast::BaseASTNode::TraversalOptions opt;
  root.traverse(vis, opt);
  return std::move(vis.out);
}

} // namespace bucle::langs::{{LANG}}::lowering
