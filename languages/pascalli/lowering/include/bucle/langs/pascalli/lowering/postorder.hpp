// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\postorder.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_POSTORDER_HPP
#define BUCLE_LANGUAGES_PASCALLI_POSTORDER_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <vector>

namespace bucle::langs::pascalli::lowering {

// Collect all nodes in post-order traversal  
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

// Apply fn(BaseASTNode&) to each ITEM in a SequenceItem chain
template <class Fn>
inline void forEachSequenceItem(const ::bucle::ast::BaseASTNode* head, Fn&& fn) {
  using SI = ::bucle::langs::pascalli::ast::SequenceItemASTNode;
  const SI* p = dynamic_cast<const SI*>(head);
  while (p) {
    if (const auto* it = p->get_ITEM()) fn(*it);
    p = dynamic_cast<const SI*>(p->get_NEXT());
  }
}

} // namespace bucle::langs::pascalli::lowering

#endif // BUCLE_LANGUAGES_PASCALLI_POSTORDER_HPP
