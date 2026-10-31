// =============================================
// File: include\bucle\compiler\frontend\ast\ast_generic_node.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_AST_GENERIC_NODE_HPP
#define BUCLE_AST_GENERIC_NODE_HPP

#include <functional>
#include <memory>
#include <string>
#include <unordered_set>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>

namespace bucle::ast {

// A node of a grammar that has no compiled AST classes (CLI/BUCLE-LAB-1,
// DG-BUCLE-LAB-B). It carries its type name as the grammar's `CREATE` wrote
// it, and the fields an assembler snippet set on it, in the order they were
// first set. Every generic type of one grammar shares one descriptor list -
// every field name the grammar's snippets use - because the kernel finds a
// field by its descriptor before setting it; a field never set on an instance
// simply has no value, and traversal skips it.
class GenericASTNode final : public BaseASTNode {
public:
    struct Field {
        std::string name;                    // lowercase, as the kernel keys it
        std::string scalar;                  // the value, when `child` is null
        std::unique_ptr<BaseASTNode> child;  // the node a SETNODE attached
    };

    GenericASTNode(std::string typeName, unsigned typeId,
                   std::shared_ptr<const std::vector<FieldDescriptor>> descriptors);

    const std::vector<FieldDescriptor>& getFieldDescriptors() const override;
    unsigned nodeTypeId() const override;
    void accept(IAstVisitor& v) const override;

    const std::string& typeName() const noexcept;
    const std::vector<Field>& fields() const noexcept;

    // A field set again keeps its place and takes the new value.
    void setScalar(const std::string& name, const std::string& value);
    void setChild(const std::string& name, std::unique_ptr<BaseASTNode> child);
    const Field* find(const std::string& name) const noexcept;

private:
    Field& slot(const std::string& name);

    std::string typeName_;
    unsigned typeId_;
    std::shared_ptr<const std::vector<FieldDescriptor>> descriptors_;
    std::vector<Field> fields_;
};

// What happens to the nodes of one set, for a caller that wants to know
// where each came from (CLI/BUCLE-LAB-4): `created` right after the factory
// built a node, `set` right after a field took a value or a child. Either may
// be empty. A node an abandoned alternative built may be freed and its address
// reused, so a caller keyed by address starts afresh on `created`.
struct GenericNodeEvents {
    std::function<void(const GenericASTNode&)> created;
    std::function<void(const GenericASTNode&, const std::string& field)> set;
};

// Registers one grammar's node vocabulary as generic nodes: every type name
// under `registrar`'s language key, each accepting every name in
// `fieldNames`. Registration is the caller's opt-in - the factory still
// refuses a type nobody registered.
class GenericNodeSet {
public:
    GenericNodeSet(const LangRegistrar& registrar,
                   const std::vector<std::string>& typeNames,
                   const std::vector<std::string>& fieldNames,
                   GenericNodeEvents events = {});

    // True for a node created from this set.
    bool contains(const BaseASTNode& node) const noexcept;

private:
    std::unordered_set<unsigned> typeIds_;
};

} // namespace bucle::ast

#endif // BUCLE_AST_GENERIC_NODE_HPP
