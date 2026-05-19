// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\postorder.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_LOWERING_POSTORDER_HPP
#define BUCLE_LANGS_PASCALLI_LOWERING_POSTORDER_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <vector>

namespace bucle::langs::pascalli::lowering {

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

} // namespace bucle::langs::pascalli::lowering
#endif // BUCLE_LANGS_PASCALLI_LOWERING_POSTORDER_HPP
