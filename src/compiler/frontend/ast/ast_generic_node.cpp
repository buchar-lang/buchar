// =============================================
// File: src\compiler\frontend\ast\ast_generic_node.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/ast/ast_generic_node.hpp>

#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>

#include <utility>

namespace bucle::ast {
namespace {

// The kernel hands a descriptor the node as a BaseASTNode address.
GenericASTNode& as_generic(void* self) {
    return *static_cast<GenericASTNode*>(static_cast<BaseASTNode*>(self));
}

FieldDescriptor make_descriptor(const std::string& name) {
    FieldDescriptor d;
    d.name = ast_lower_copy(name);
    const std::string key = d.name;
    d.setterStr = [key](void* self, const std::string& value) {
        as_generic(self).setScalar(key, value);
    };
    d.getterStr = [key](void* self, std::string& out) {
        const GenericASTNode::Field* f = as_generic(self).find(key);
        if (!f || f->child) return false;
        out = f->scalar;
        return true;
    };
    d.setterAny = [key](void* self, void* value) {
        auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(value);
        as_generic(self).setChild(key, std::move(incoming));
    };
    d.getterAny = [key](void* self, void*& out) {
        const GenericASTNode::Field* f = as_generic(self).find(key);
        if (!f || !f->child) return false;
        out = f->child.get();
        return true;
    };
    // Auto, so traversal asks each instance whether the field holds a node.
    d.role = FieldRole::Auto;
    return d;
}

} // namespace

GenericASTNode::GenericASTNode(std::string typeName, unsigned typeId,
                               std::shared_ptr<const std::vector<FieldDescriptor>> descriptors)
    : typeName_(std::move(typeName)), typeId_(typeId), descriptors_(std::move(descriptors)) {}

const std::vector<FieldDescriptor>& GenericASTNode::getFieldDescriptors() const {
    return *descriptors_;
}

unsigned GenericASTNode::nodeTypeId() const { return typeId_; }

void GenericASTNode::accept(IAstVisitor& v) const { v.visit(*this); }

const std::string& GenericASTNode::typeName() const noexcept { return typeName_; }

const std::vector<GenericASTNode::Field>& GenericASTNode::fields() const noexcept {
    return fields_;
}

void GenericASTNode::setScalar(const std::string& name, const std::string& value) {
    Field& f = slot(name);
    f.child.reset();
    f.scalar = value;
}

void GenericASTNode::setChild(const std::string& name, std::unique_ptr<BaseASTNode> child) {
    Field& f = slot(name);
    f.scalar.clear();
    f.child = std::move(child);
}

const GenericASTNode::Field* GenericASTNode::find(const std::string& name) const noexcept {
    for (const Field& f : fields_)
        if (f.name == name) return &f;
    return nullptr;
}

GenericASTNode::Field& GenericASTNode::slot(const std::string& name) {
    for (Field& f : fields_)
        if (f.name == name) return f;
    fields_.push_back(Field{name, {}, nullptr});
    return fields_.back();
}

GenericNodeSet::GenericNodeSet(const LangRegistrar& registrar,
                               const std::vector<std::string>& typeNames,
                               const std::vector<std::string>& fieldNames) {
    auto descriptors = std::make_shared<std::vector<FieldDescriptor>>();
    std::unordered_set<std::string> seen;
    for (const std::string& n : fieldNames) {
        if (seen.insert(ast_lower_copy(n)).second)
            descriptors->push_back(make_descriptor(n));
    }
    std::shared_ptr<const std::vector<FieldDescriptor>> shared = std::move(descriptors);

    for (const std::string& type : typeNames) {
        const unsigned id = _ast_impl_nextTypeId();
        typeIds_.insert(id);
        registrar.addFactory(type, [type, id, shared]() -> std::unique_ptr<BaseASTNode> {
            return std::make_unique<GenericASTNode>(type, id, shared);
        });
    }
}

bool GenericNodeSet::contains(const BaseASTNode& node) const noexcept {
    return typeIds_.count(node.nodeTypeId()) != 0;
}

} // namespace bucle::ast
