// =============================================
// File: languages\pascalli\ast\src\pascalli_types.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/ast/pascalli_types.hpp>
#include <bucle/compiler/frontend/ast/ast_registry.hpp>

#include <charconv>
#include <cstdlib>
#include <memory>
#include <string>
#include <utility>

namespace bucle::langs::pascalli::ast {

TypeSpecificationItemASTNode::TypeSpecificationItemASTNode(const std::string& tname)
    : tname(tname) {}

void TypeSpecificationItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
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
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;

}

FixedStringTypeASTNode::FixedStringTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> CAPACITY)
    : CAPACITY(std::move(CAPACITY)) {}

void FixedStringTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "CAPACITY",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FixedStringTypeASTNode*>(obj)->CAPACITY;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FixedStringTypeASTNode*>(obj)->CAPACITY;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ArrayTypeSpecificationASTNode::ArrayTypeSpecificationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LOW, std::unique_ptr<::bucle::ast::BaseASTNode> HIGH, std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE)
    : LOW(std::move(LOW)), HIGH(std::move(HIGH)), ELEMENT_TYPE(std::move(ELEMENT_TYPE)) {}

void ArrayTypeSpecificationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "LOW",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->LOW;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->LOW;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "HIGH",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->HIGH;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->HIGH;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ArrayTypeSpecificationASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

TypeAliasDeclarationItemASTNode::TypeAliasDeclarationItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE)
    : IDENT(std::move(IDENT)), TYPE(std::move(TYPE)) {}

void TypeAliasDeclarationItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<TypeAliasDeclarationItemASTNode*>(obj)->IDENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<TypeAliasDeclarationItemASTNode*>(obj)->IDENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<TypeAliasDeclarationItemASTNode*>(obj)->TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<TypeAliasDeclarationItemASTNode*>(obj)->TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

TypeAliasDeclarationBlockASTNode::TypeAliasDeclarationBlockASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ALIASES)
    : ALIASES(std::move(ALIASES)) {}

void TypeAliasDeclarationBlockASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ALIASES",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<TypeAliasDeclarationBlockASTNode*>(obj)->ALIASES;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<TypeAliasDeclarationBlockASTNode*>(obj)->ALIASES;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

RecordTypeSpecificationASTNode::RecordTypeSpecificationASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> FIELDS)
    : FIELDS(std::move(FIELDS)) {}

void RecordTypeSpecificationASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "FIELDS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<RecordTypeSpecificationASTNode*>(obj)->FIELDS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<RecordTypeSpecificationASTNode*>(obj)->FIELDS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

FieldDeclarationItemASTNode::FieldDeclarationItemASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT, std::unique_ptr<::bucle::ast::BaseASTNode> TYPE)
    : IDENT(std::move(IDENT)), TYPE(std::move(TYPE)) {}

void FieldDeclarationItemASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FieldDeclarationItemASTNode*>(obj)->IDENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FieldDeclarationItemASTNode*>(obj)->IDENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FieldDeclarationItemASTNode*>(obj)->TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FieldDeclarationItemASTNode*>(obj)->TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

PointerTypeASTNode::PointerTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)) {}

void PointerTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<PointerTypeASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<PointerTypeASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

EnumTypeASTNode::EnumTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> VALUES)
    : VALUES(std::move(VALUES)) {}

void EnumTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "VALUES",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<EnumTypeASTNode*>(obj)->VALUES;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<EnumTypeASTNode*>(obj)->VALUES;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

EnumValueASTNode::EnumValueASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> IDENT)
    : IDENT(std::move(IDENT)) {}

void EnumValueASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "IDENT",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<EnumValueASTNode*>(obj)->IDENT;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<EnumValueASTNode*>(obj)->IDENT;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SubrangeTypeASTNode::SubrangeTypeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LOW, std::unique_ptr<::bucle::ast::BaseASTNode> HIGH)
    : LOW(std::move(LOW)), HIGH(std::move(HIGH)) {}

void SubrangeTypeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "LOW",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SubrangeTypeASTNode*>(obj)->LOW;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SubrangeTypeASTNode*>(obj)->LOW;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "HIGH",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SubrangeTypeASTNode*>(obj)->HIGH;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SubrangeTypeASTNode*>(obj)->HIGH;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

ProcedureTypeSpecASTNode::ProcedureTypeSpecASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS)
    : PARAMETERS(std::move(PARAMETERS)) {}

void ProcedureTypeSpecASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "PARAMETERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<ProcedureTypeSpecASTNode*>(obj)->PARAMETERS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<ProcedureTypeSpecASTNode*>(obj)->PARAMETERS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

FunctionTypeSpecASTNode::FunctionTypeSpecASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> PARAMETERS, std::unique_ptr<::bucle::ast::BaseASTNode> RETURN_TYPE)
    : PARAMETERS(std::move(PARAMETERS)), RETURN_TYPE(std::move(RETURN_TYPE)) {}

void FunctionTypeSpecASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "PARAMETERS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionTypeSpecASTNode*>(obj)->PARAMETERS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionTypeSpecASTNode*>(obj)->PARAMETERS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "RETURN_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<FunctionTypeSpecASTNode*>(obj)->RETURN_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<FunctionTypeSpecASTNode*>(obj)->RETURN_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SetTypeSpecASTNode::SetTypeSpecASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENT_TYPE)
    : ELEMENT_TYPE(std::move(ELEMENT_TYPE)) {}

void SetTypeSpecASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENT_TYPE",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SetTypeSpecASTNode*>(obj)->ELEMENT_TYPE;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SetTypeSpecASTNode*>(obj)->ELEMENT_TYPE;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SetLiteralASTNode::SetLiteralASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> ELEMENTS)
    : ELEMENTS(std::move(ELEMENTS)) {}

void SetLiteralASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "ELEMENTS",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SetLiteralASTNode*>(obj)->ELEMENTS;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SetLiteralASTNode*>(obj)->ELEMENTS;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

SetElementRangeASTNode::SetElementRangeASTNode(std::unique_ptr<::bucle::ast::BaseASTNode> LOW, std::unique_ptr<::bucle::ast::BaseASTNode> HIGH)
    : LOW(std::move(LOW)), HIGH(std::move(HIGH)) {}

void SetElementRangeASTNode::initFieldDescriptors(std::vector<::bucle::ast::FieldDescriptor>& _fields) {
    _fields.push_back({
        "LOW",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SetElementRangeASTNode*>(obj)->LOW;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SetElementRangeASTNode*>(obj)->LOW;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

    _fields.push_back({
        "HIGH",
        {}, {},
        [](void* obj, void* ValuePtr) {
            auto& incoming = *static_cast<std::unique_ptr<::bucle::ast::BaseASTNode>*>(ValuePtr);
            auto& fieldPtr = static_cast<SetElementRangeASTNode*>(obj)->HIGH;
            fieldPtr = std::move(incoming);
        },
        [](void* obj, void*& out) {
            auto& fieldPtr = static_cast<SetElementRangeASTNode*>(obj)->HIGH;
            if (!fieldPtr) return false;
            out = fieldPtr.get();
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Child;

}

void registerTypesNodes(::bucle::ast::LangRegistrar* reg) {
    if (!reg) return;
    reg->add<TypeSpecificationItemASTNode>("TypeSpecificationItemASTNode");
    reg->add<FixedStringTypeASTNode>("FixedStringTypeASTNode");
    reg->add<ArrayTypeSpecificationASTNode>("ArrayTypeSpecificationASTNode");
    reg->add<TypeAliasDeclarationItemASTNode>("TypeAliasDeclarationItemASTNode");
    reg->add<TypeAliasDeclarationBlockASTNode>("TypeAliasDeclarationBlockASTNode");
    reg->add<RecordTypeSpecificationASTNode>("RecordTypeSpecificationASTNode");
    reg->add<FieldDeclarationItemASTNode>("FieldDeclarationItemASTNode");
    reg->add<PointerTypeASTNode>("PointerTypeASTNode");
    reg->add<EnumTypeASTNode>("EnumTypeASTNode");
    reg->add<EnumValueASTNode>("EnumValueASTNode");
    reg->add<SubrangeTypeASTNode>("SubrangeTypeASTNode");
    reg->add<ProcedureTypeSpecASTNode>("ProcedureTypeSpecASTNode");
    reg->add<FunctionTypeSpecASTNode>("FunctionTypeSpecASTNode");
    reg->add<SetTypeSpecASTNode>("SetTypeSpecASTNode");
    reg->add<SetLiteralASTNode>("SetLiteralASTNode");
    reg->add<SetElementRangeASTNode>("SetElementRangeASTNode");
}

} // namespace bucle::langs::pascalli::ast
