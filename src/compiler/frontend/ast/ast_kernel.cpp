// =============================================
// File: src\core\ast\ast_kernel.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <algorithm>
#include <atomic>
#include <utility> // std::move
 
namespace bucle::ast {
   
// global id allocator (simple, thread-safe)
unsigned _ast_impl_nextTypeId() {
    static std::atomic<unsigned> counter{1}; // 0 is "unknown"
    return counter.fetch_add(1, std::memory_order_relaxed);
}

void BaseASTNode::setToken(const bucle::lex::Token& t) {
     token_ = t;
     tokenSet_ = true;
 }

 void BaseASTNode::setTokenId(bucle::lex::TokenId id) noexcept {
     token_.id = id;
     tokenSet_ = true;
 }
 
 void BaseASTNode::setTokenKind(bucle::lex::TokenKind k) noexcept {
     token_.kind = k;
     tokenSet_ = true;
 }
 
 void BaseASTNode::setSourceLoc(const bucle::lex::SourceLocation& loc) noexcept {
     token_.loc = loc;
     tokenSet_ = true;
 }

void BaseASTNode::setLexeme(std::string s) {
    // Move in if caller passed an rvalue; copy otherwise.
    token_.lexeme = std::move(s);
    tokenSet_ = true;
}

void BaseASTNode::adoptToken(bucle::lex::Token&& t) noexcept {
    token_ = std::move(t);
    tokenSet_ = true;
}

void BaseASTNode::setEndLoc(const bucle::lex::SourceLocation& loc) noexcept {
    endLoc_ = loc;
    endLocSet_ = true;
}

bool BaseASTNode::setFieldStr(const std::string& key, const std::string& text) {
    for (auto& f : getFieldDescriptors()) {
        if (f.name == key) {
            f.setterStr((void*)this, text);
            return true;
        }
    }
    return false;
}

bool BaseASTNode::getFieldStr(const std::string& key, std::string& out) const {
    for (auto& f : getFieldDescriptors()) {
        if (f.name == key) {
            return f.getterStr((void*)const_cast<BaseASTNode*>(this), out);
        }
    }
    return false;
}

void BaseASTNode::traverse(IVisitor& v, const TraversalOptions& opt) const {
    std::function<void(const BaseASTNode*, int)> walk =
        [&](const BaseASTNode* node, int depth)
    {
        if (!node) return;
        if (opt.maxDepth >= 0 && depth > opt.maxDepth) return;

        auto action = v.pre(*node, depth);
        if (action == VisitCtl::Stop) return;

        const auto& desc = node->getFieldDescriptors();
        std::vector<std::reference_wrapper<const FieldDescriptor>> fields;
        fields.reserve(desc.size());
        for (auto& f : desc) fields.emplace_back(f);

        if (opt.stableFieldOrder) {
            std::sort(fields.begin(), fields.end(),
                [](const FieldDescriptor& a, const FieldDescriptor& b){
                    return a.name < b.name;
                });
        }

        const bool skipChildren = (action == VisitCtl::SkipChildren);

        for (const FieldDescriptor& f : fields) {
            if (opt.fieldFilter && !opt.fieldFilter(*node, f)) continue;

            FieldRole role = f.role;

            // Heuristic only if Auto:
            if (role == FieldRole::Auto) {
                if (f.getterAny) {
                    void* raw = nullptr;
                    if (f.getterAny(const_cast<BaseASTNode*>(node), raw) && raw) {
                        role = FieldRole::Child;  // assume child pointer
                    }
                }
                if (role == FieldRole::Auto && f.getterStr) {
                    role = FieldRole::Scalar;
                }
            }

            if (role == FieldRole::Child) {
                if (skipChildren || !f.getterAny) continue;
                void* raw = nullptr;
                if (!f.getterAny(const_cast<BaseASTNode*>(node), raw) || !raw) continue;
                auto* child = static_cast<BaseASTNode*>(raw); // descriptors ensure type
                v.edge(*node, f.name, *child, depth);
                walk(child, depth + 1);
                continue;
            }

            if (role == FieldRole::Scalar) {
                if (!f.getterStr) continue;
                std::string value;
                if (f.getterStr(const_cast<BaseASTNode*>(node), value)) {
                    v.scalar(*node, f.name, value, depth);
                }
                continue;
            }

            // If still Auto with no usable getter, skip.
        }

        v.post(*node, depth);
    };

    walk(this, 0);
}

} // namespace bucle::ast