// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\postorder.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_POSTORDER_HPP
#define BUCLE_LANGUAGES_PASCALLI_POSTORDER_HPP

#include <bucle/ast/ast_kernel.hpp>

#include <vector>

namespace bucle::langs::pascalli::lowering {

inline std::vector<const ::bucle::ast::BaseASTNode*>
collectPostOrder(const ::bucle::ast::BaseASTNode& root) {
  struct PO : ::bucle::ast::BaseASTNode::IVisitor {
    std::vector<const ::bucle::ast::BaseASTNode*> out;
    void post (const ::bucle::ast::BaseASTNode& n, int) override { out.push_back(&n); }
  } vis;
  ::bucle::ast::BaseASTNode::TraversalOptions opt;
  root.traverse(vis, opt);             // uses descriptors to walk children
  return std::move(vis.out);           // post-order by construction
}

} // namespace bucle::langs::pascalli::lowering

#endif // BUCLE_LANGUAGES_PASCALLI_POSTORDER_HPP
