// =============================================
// File: languages/buchar/ast/src/buchar_arithmetic.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/pascalli/ast/pascalli_modules.hpp>
#include <buchar/ast/ast_registry.hpp>
#include <algorithm>
#include <cstdlib>
#include <memory>

namespace buchar::langs::pascalli::ast {

// IdentifierASTNode
IdentifierASTNode::IdentifierASTNode(const std::string& id, const std::string& r) : identifier(id), role(r) {}

void IdentifierASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "identifier",
        [](void* obj, const std::string& txt) {
            static_cast<IdentifierASTNode*>(obj)->identifier = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<IdentifierASTNode*>(obj)->identifier;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<IdentifierASTNode*>(obj)->identifier = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<IdentifierASTNode*>(obj)->identifier;
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Scalar;

    _fields.push_back({
        "role",
        [](void* obj, const std::string& txt) {
            static_cast<IdentifierASTNode*>(obj)->role = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<IdentifierASTNode*>(obj)->role;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<IdentifierASTNode*>(obj)->role = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<IdentifierASTNode*>(obj)->role;
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Scalar;
}


// NumberASTNode
NumberASTNode::NumberASTNode(double V) : value(V) {}

void NumberASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "value",
        [](void* obj, const std::string& txt) {
            static_cast<NumberASTNode*>(obj)->value = std::stod(txt);
        },
        [](void* obj, std::string& out) -> bool {
            out = std::to_string(static_cast<NumberASTNode*>(obj)->value);
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<NumberASTNode*>(obj)->value = *static_cast<double*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<NumberASTNode*>(obj)->value;
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Scalar;
}

// StringASTNode
StringASTNode::StringASTNode(const std::string& txt) : text(txt) {}

void StringASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "text",
        [](void* obj, const std::string& txt) {
            static_cast<StringASTNode*>(obj)->text = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<StringASTNode*>(obj)->text;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<StringASTNode*>(obj)->text = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<StringASTNode*>(obj)->text;
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Scalar;
}

// ConstDeclarationItemASTNode
ConstDeclarationItemASTNode::ConstDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> val)
    : IDENT(std::move(ident)), VALUE(std::move(val)) {}

void ConstDeclarationItemASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // IDENT (child)
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ConstDeclarationItemASTNode*>(obj)->IDENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ConstDeclarationItemASTNode*>(obj)->IDENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;

    // VALUE (child)
    _fields.push_back({
        "VALUE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ConstDeclarationItemASTNode*>(obj)->VALUE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ConstDeclarationItemASTNode*>(obj)->VALUE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// TypeSpecificationItemASTNode
TypeSpecificationItemASTNode::TypeSpecificationItemASTNode(const std::string& tn) : tname(tn) {}

void TypeSpecificationItemASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "tname",
        [](void* obj, const std::string& txt) {
            static_cast<TypeSpecificationItemASTNode*>(obj)->tname = txt;
        },
        [](void* obj, std::string& out) -> bool {
            out = static_cast<TypeSpecificationItemASTNode*>(obj)->tname;
            return true;
        },
        [](void* obj, void* vptr) {
            static_cast<TypeSpecificationItemASTNode*>(obj)->tname = *static_cast<std::string*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &static_cast<TypeSpecificationItemASTNode*>(obj)->tname;
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Scalar;
}

// ConstDeclarationBlockASTNode
void ConstDeclarationBlockASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // CONSTANTS (child)
    _fields.push_back({
        "CONSTANTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ConstDeclarationBlockASTNode*>(obj)->CONSTANTS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ConstDeclarationBlockASTNode*>(obj)->CONSTANTS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}


// SequenceItemASTNode
SequenceItemASTNode::SequenceItemASTNode(std::unique_ptr<BaseASTNode> item, std::unique_ptr<BaseASTNode> next)
    : ITEM(std::move(item)), NEXT(std::move(next)) {}

void SequenceItemASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // ITEM (child)
    _fields.push_back({
        "ITEM",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->ITEM;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->ITEM;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;

    // NEXT (child)
    _fields.push_back({
        "NEXT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->NEXT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SequenceItemASTNode*>(obj)->NEXT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// VarDeclarationItemASTNode
VarDeclarationItemASTNode::VarDeclarationItemASTNode(std::unique_ptr<BaseASTNode> ident, std::unique_ptr<BaseASTNode> type)
    : IDENTIFIERS(std::move(ident)), TYPE(std::move(type)) {}

void VarDeclarationItemASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // IDENTIFIERS (child)
    _fields.push_back({
        "IDENTIFIERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<VarDeclarationItemASTNode*>(obj)->IDENTIFIERS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<VarDeclarationItemASTNode*>(obj)->IDENTIFIERS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;

    // TYPE (child)
    _fields.push_back({
        "TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<VarDeclarationItemASTNode*>(obj)->TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<VarDeclarationItemASTNode*>(obj)->TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}

// VarDeclarationBlockASTNode
VarDeclarationBlockASTNode::VarDeclarationBlockASTNode(std::unique_ptr<BaseASTNode> variables)
    : VARIABLES(std::move(variables)) {}

void VarDeclarationBlockASTNode::initFieldDescriptors(std::vector<::buchar::ast::FieldDescriptor>& _fields) {
    // VARIABLES (child)
    _fields.push_back({
        "VARIABLES",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<VarDeclarationBlockASTNode*>(obj)->VARIABLES;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<VarDeclarationBlockASTNode*>(obj)->VARIABLES;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::buchar::ast::FieldRole::Child;
}


/// --- Registration helpers ---
void registerModulesNodes(::buchar::ast::LangRegistrar* reg) {
    if (reg) {
        reg->add<IdentifierASTNode>("IdentifierASTNode");
        reg->add<NumberASTNode>("NumberASTNode");
        reg->add<StringASTNode>("StringASTNode");
        reg->add<ConstDeclarationItemASTNode>("ConstDeclarationItemASTNode");
        reg->add<TypeSpecificationItemASTNode>("TypeSpecificationItemASTNode");        
        reg->add<ConstDeclarationBlockASTNode>("ConstDeclarationBlockASTNode");
        reg->add<SequenceItemASTNode>("SequenceItemASTNode");
        reg->add<VarDeclarationItemASTNode>("VarDeclarationItemASTNode");
        reg->add<VarDeclarationBlockASTNode>("VarDeclarationBlockASTNode");
    }
}

} // namespace buchar::langs::buchar::ast
